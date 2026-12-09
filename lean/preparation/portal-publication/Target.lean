import Mathlib

open scoped ComplexOrder MatrixOrder

abbrev MasiniMatrix (ι : Type) := Matrix ι ι ℂ

abbrev MasiniMatrixMap (ι κ : Type) := MasiniMatrix ι →ₗ[ℂ] MasiniMatrix κ

/-- The amplification of a matrix map by the identity on a finite-dimensional ancilla. -/
noncomputable def masiniAmplification {a b : ℕ}
    (f : MasiniMatrixMap (Fin a) (Fin b)) (k : ℕ) :
    MasiniMatrixMap (Fin a × Fin k) (Fin b × Fin k) :=
  let matrix := LinearMap.toMatrix
    (Module.Basis.tensorProduct (Matrix.stdBasis ℂ (Fin a) (Fin a))
      (Matrix.stdBasis ℂ (Fin k) (Fin k)))
    (Module.Basis.tensorProduct (Matrix.stdBasis ℂ (Fin b) (Fin b))
      (Matrix.stdBasis ℂ (Fin k) (Fin k)))
    (TensorProduct.map f (LinearMap.id : MasiniMatrixMap (Fin k) (Fin k)))
  let reordered := Matrix.reindex
    (Equiv.prodProdProdComm (Fin b) (Fin b) (Fin k) (Fin k))
    (Equiv.prodProdProdComm (Fin a) (Fin a) (Fin k) (Fin k)) matrix
  Matrix.toLin (Matrix.stdBasis ℂ (Fin a × Fin k) (Fin a × Fin k))
    (Matrix.stdBasis ℂ (Fin b × Fin k) (Fin b × Fin k)) reordered

/-- Complete positivity and trace preservation. -/
def masiniIsChannel {a b : ℕ} (f : MasiniMatrixMap (Fin a) (Fin b)) : Prop :=
  (∀ k : ℕ, ∀ ⦃X : MasiniMatrix (Fin a × Fin k)⦄,
    X.PosSemidef → (masiniAmplification f k X).PosSemidef) ∧
  ∀ X, (f X).trace = X.trace

/-- Dephasing in the coordinate basis, as in equation (2). -/
def masiniDephase {n : ℕ} : MasiniMatrixMap (Fin n) (Fin n) :=
  (Matrix.diagonalLinearMap (Fin n) ℂ ℂ).comp (Matrix.diagLinearMap (Fin n) ℂ ℂ)

/-- Maximally incoherent operations satisfy equation (5). -/
def masiniIsMIO {a b : ℕ} (ψ : MasiniMatrixMap (Fin a) (Fin b)) : Prop :=
  masiniIsChannel ψ ∧ ∀ X, ψ (masiniDephase X) = masiniDephase (ψ (masiniDephase X))

noncomputable def masiniPhaseUnitary {m : ℕ} (φ : Fin m → ℝ) : MasiniMatrix (Fin m) :=
  Matrix.diagonal (fun i => Complex.exp ((φ i : ℂ) * Complex.I))

/-- The phase channel of equation (10). -/
noncomputable def masiniPhaseChannel {m : ℕ} (φ : Fin m → ℝ) :
    MasiniMatrixMap (Fin m) (Fin m) where
  toFun X := masiniPhaseUnitary φ * X * (masiniPhaseUnitary φ).conjTranspose
  map_add' X Y := by rw [Matrix.mul_add, Matrix.add_mul]
  map_smul' r X := by rw [RingHom.id_apply, Matrix.mul_smul, Matrix.smul_mul]

noncomputable def masiniTraceNorm {n : ℕ} (X : MasiniMatrix (Fin n)) : ℝ :=
  RCLike.re (CFC.sqrt (X.conjTranspose * X)).trace

/-- The induced trace norm on the full complex matrix space. -/
noncomputable def masiniInducedTraceNorm {a b : ℕ}
    (f : MasiniMatrixMap (Fin a) (Fin b)) : ℝ :=
  sSup {r : ℝ | ∃ X, masiniTraceNorm X ≤ 1 ∧ masiniTraceNorm (f X) = r}

/-- The post-processed improvement of equation (14). -/
noncomputable def masiniPostprocessedImprovement {a b m : ℕ} (l : ℝ)
    (φ : Fin m → ℝ) (θ : MasiniMatrixMap (Fin a) (Fin b)) : ℝ :=
  sSup {r : ℝ | ∃ ψ : MasiniMatrixMap (Fin b) (Fin m), masiniIsMIO ψ ∧
    masiniInducedTraceNorm ((((l : ℂ) • LinearMap.id -
      ((1 - l : ℝ) : ℂ) • masiniPhaseChannel φ).comp ψ).comp (θ.comp masiniDephase)) = r} -
    |l - (1 - l)|

/-- For every biased prior and phase vector, a non-MIO qubit channel has zero improvement. -/
def wishpool_target_prop : Prop :=
  ∀ (l : ℝ), 0 ≤ l → l ≤ 1 → l ≠ 1 / 2 →
    ∀ (m : ℕ), 1 ≤ m → ∀ (φ : Fin m → ℝ),
      ∃ θ : MasiniMatrixMap (Fin 2) (Fin 2),
        masiniIsChannel θ ∧ ¬ masiniIsMIO θ ∧ masiniPostprocessedImprovement l φ θ = 0
