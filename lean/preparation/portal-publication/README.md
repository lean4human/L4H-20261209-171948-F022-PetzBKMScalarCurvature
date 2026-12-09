# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Petz’s conjecture on scalar curvature monotonicity of the Bogoliubov–Kubo–Mori metric

## Original statement

    For every positive integer $n$, let $\rho$ and $\sigma$ be strictly positive definite complex $n\times n$ density matrices. Write $\rho\succ\sigma$ when the eigenvalue vector of $\rho$ is more mixed than that of $\sigma$, in the convention of Gibilisco and Isola. Prove or disprove the assertion that the scalar curvature of the Bogoliubov–Kubo–Mori metric on the manifold of strictly positive density matrices satisfies
    $$
    \rho\succ\sigma \quad\Longrightarrow\quad
    \operatorname{Scal}_{\mathrm{BKM}}(\rho)\ge \operatorname{Scal}_{\mathrm{BKM}}(\sigma).
    $$

## Source or original work

    Paolo Gibilisco and Tommaso Isola, On the monotonicity of scalar curvature in classical and quantum information geometry, arXiv:math-ph/0407007v2, 8 October 2004. §8, Conjecture 8.2 (Petz conjecture), p. 15.

## Definitions and assumptions

    Both matrices are Hermitian with trace one. Write their eigenvalues, counted with multiplicity, as $x=\lambda(\rho)$ and $y=\lambda(\sigma)$ in any order. The relation $\rho\succ\sigma$ means that $x=Ty$ for an $n\times n$ doubly stochastic real matrix $T$, whose entries are nonnegative and whose rows and columns each sum to one. Equivalently, the sums of the $k$ largest entries of $x$ are at most the corresponding sums for $y$ for $1\le k<n$. Repeated eigenvalues are allowed.
    
    The metric is the normalized monotone metric associated to $f_1(t)=(t-1)/\log t$ for $t>0$, with $f_1(1)=1$. Its Chentsov–Morotzova kernel is $c(x,y)=(\log x-\log y)/(x-y)$ for distinct positive arguments, with $c(x,x)=1/x$. The Lean target uses the spectral scalar curvature formula in Theorem 5.3 and the continuous extension of the kernel combination in (5.1) at coincident arguments. Every positive probability vector occurs as the spectrum of a diagonal density matrix.
