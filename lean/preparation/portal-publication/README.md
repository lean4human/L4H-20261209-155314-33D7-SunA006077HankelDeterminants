# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sun’s Conjecture 3.16 on Hankel determinants of OEIS A006077

## Original statement

    Prove that for every integer $n\ge 0$, if $n\equiv 1\pmod{3}$ then $W(n)=0$. If $n\equiv 0$ or $2\pmod{3}$, prove that $(-1)^{\lfloor(n+1)/3\rfloor}W(n)/6^n$ is a positive odd integer. In the latter two residue classes, this is equivalent to the existence of a positive odd integer $z$ satisfying
    
    $$
    (-1)^{\lfloor(n+1)/3\rfloor}W(n)=6^n z.
    $$

## Source or original work

    Zhi-Wei Sun, On some determinants with Legendre symbol entries, arXiv:1308.2900v5 (22 August 2013). DOI 10.48550/arXiv.1308.2900. §3, p. 17, Conjecture 3.16 (2013-08-21), including equation (3.27) and the following sentence. Remark 3.16 identifies the sequence.

## Definitions and assumptions

    For $n=0,1,2,\ldots$, define the integer sequence $(w_n)$ and its Hankel determinants by
    
    $$
    w_n=\sum_{k=0}^{\lfloor n/3\rfloor}(-1)^k 3^{n-3k}
    \binom{n}{3k}\binom{2k}{k}\binom{3k}{k},
    \qquad
    W(n)=\det\bigl[w_{i+j}\bigr]_{0\le i,j\le n}.
    $$
    
    The sum includes both endpoints. The determinant is over $\mathbb{Z}$ and has size $(n+1)\times(n+1)$.
