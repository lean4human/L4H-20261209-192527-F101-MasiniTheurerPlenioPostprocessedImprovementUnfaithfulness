# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Faithfulness of post-processed interferometric improvements with biased priors

## Original statement

    For every prior $\lambda\in[0,1]$ with $\lambda\ne\tfrac12$, every integer $M\ge 1$, and every phase vector $\boldsymbol\phi\in\mathbb R^M$, does there exist a qubit-to-qubit quantum channel $\Theta$ that can create coherence and satisfies $N_{\lambda,\boldsymbol\phi}(\Theta)=0$? Here $N$ is the post-processed improvement in equation (14),
    $$
    N_{\lambda,\boldsymbol\phi}(\Theta)=
    \max_{\Psi\in\operatorname{MIO}(2,M)}
    \bigl\lVert(\lambda\,\mathrm{id}-(1-\lambda)\Lambda_{\boldsymbol\phi})
    \circ\Psi\circ\Theta\circ\Delta_2\bigr\rVert_{1\to 1}
    -|\lambda-(1-\lambda)|.
    $$
    A coherence-creating channel lies outside $\operatorname{MIO}(2,2)$. Such a zero would violate faithfulness, which requires the improvement to vanish exactly on maximally incoherent channels.

## Source or original work

    Michele Masini, Thomas Theurer and Martin B. Plenio, Coherence of operations and interferometry, Phys. Rev. A 103, 042426 (2021), arXiv:2102.04863v2. Section IV, p. 5, final paragraph beginning “Whilst we provided a method to compute the pre-processed improvements”, faithfulness subquestion. Section III B, p. 5, Eq. (14) defines the post-processed improvement.

## Definitions and assumptions

    All matrix maps are complex-linear. A quantum channel is completely positive and trace preserving. In dimension $d$, $\Delta_d$ deletes the off-diagonal entries in the chosen incoherent basis. A channel $\Psi$ from dimension $a$ to $b$ belongs to $\operatorname{MIO}(a,b)$ if $\Psi\circ\Delta_a=\Delta_b\circ\Psi\circ\Delta_a$. The phase channel is $\Lambda_{\boldsymbol\phi}(A)=UAU^\dagger$ for $U=\operatorname{diag}(e^{i\phi_j})$. The induced trace norm is $\lVert F\rVert_{1\to 1}=\sup_{\lVert A\rVert_1\le 1}\lVert F(A)\rVert_1$, where $\lVert A\rVert_1=\operatorname{tr}\sqrt{A^\dagger A}$ and the supremum runs over all complex input matrices. The quantification over phase vectors includes the paper’s setting with at least two distinct phase components.
