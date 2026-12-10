# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Feldman’s Open Problem 1 on the first two zeta-tail partial quotients at Pell indices

## Original statement

    Let $Q_0=Q_1=1$ and $Q_{j+2}=2Q_{j+1}+Q_j$ for $j\ge 0$. For an integer $k\ge 1$, set $N_k=(Q_{2k+1}-1)/2$. For each positive integer $N$, define
    $$
    S_N=\sum_{j=1}^{N}\frac{1}{j^3},\qquad R_N=\zeta(3)-S_N,\qquad
    g(N)=\sqrt{\frac{R_N}{2}}.
    $$
    
    For every $k\ge 1$, does the regular continued fraction of $g(N_k)$ have first and second positive-index partial quotients
    $$
    a_1\bigl(g(N_k)\bigr)=Q_{2k+1},\qquad a_2\bigl(g(N_k)\bigr)=2Q_{2k+1}?
    $$

## Source or original work

    David Victor Feldman, Anomalous Partial Quotients in the Continued Fraction of $\sqrt{\zeta(3)-S_N}$, arXiv:2607.04077v1, 5 July 2026. DOI 10.48550/arXiv.2607.04077. §6.3(1), Open Problem 1, pp. 9–10. The Pell sequence and indices are defined in §1.1, p. 2. The two predicted entries are in (12), §4.2, p. 6.

## Definitions and assumptions

    The companion Pell numbers $Q_j$ are odd, so $N_k$ is an integer. In $[a_0;a_1,a_2,\ldots]$, $a_0$ is the integer part, and $a_1,a_2$ are obtained by the usual reciprocal and floor steps.
