# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bhatia–Jain Conjecture One on Stolarsky mean matrices

## Original statement

    For positive real numbers $a,b$ and a real parameter $\gamma$, define the Stolarsky mean by
    
    $$
    S_\gamma(a,b)=
    \begin{cases}
    a, & a=b,\\[2pt]
    \dfrac{a-b}{\log a-\log b}, & a\ne b,\ \gamma=0,\\[6pt]
    \exp\!\left(\dfrac{a\log a-b\log b}{a-b}-1\right), & a\ne b,\ \gamma=1,\\[6pt]
    \left(\dfrac{a^\gamma-b^\gamma}{\gamma(a-b)}\right)^{1/(\gamma-1)}, & a\ne b,\ \gamma\notin\{0,1\}.
    \end{cases}
    $$
    
    For a positive integer $n$ and positive real numbers $\lambda_1,\ldots,\lambda_n$, set $M_\gamma=[S_\gamma(\lambda_i,\lambda_j)]_{i,j=1}^n$. A real symmetric matrix is in class $\mathcal{A}$ if all its entries are strictly positive and it has exactly one strictly positive eigenvalue, counted with multiplicity.
    
    1. For every real $\gamma\ge 2$, every such $M_\gamma$ belongs to class $\mathcal{A}$.
    2. For each real $\gamma$ with $0\le\gamma<2$, there exist a positive integer $n$ and positive inputs $\lambda_1,\ldots,\lambda_n$ for which $M_\gamma$ lies outside class $\mathcal{A}$.

## Source or original work

    Rajendra Bhatia and Tanvi Jain, Mean matrices and conditional negativity, Electronic Journal of Linear Algebra, volume 29, pages 206 to 222, March 2016 journal PDF. Section Two, subsection Nine, Conjecture One, printed page 216 and PDF page 11.

## Definitions and assumptions

    The inputs form a finite, nonempty family of positive real numbers. Repeated inputs are allowed. The diagonal, logarithmic and identric cases use the continuous values in the displayed definition.
