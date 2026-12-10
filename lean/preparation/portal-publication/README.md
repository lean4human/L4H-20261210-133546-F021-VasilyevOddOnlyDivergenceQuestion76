# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vasilyev’s Question 7.6 on divergence by removing odd numbers from the Collatz set

## Original statement

    Does there exist a set $S\subseteq O$, where $O$ is the set of positive odd integers, and a positive integer $x_0$ such that $\displaystyle\lim_{n\to\infty}T_S^n(x_0)=+\infty$? Equivalently, can removing some odd numbers from the Collatz set, without adding any even numbers, give a map with a divergent orbit?

## Source or original work

    Oleg Vasilyev, Up or down at every integer: Collatz-type maps of arbitrary sets and the up-down graph, arXiv:2611.20344v2 (18 November 2026). §7, Question 7.6 under “Families,” printed and PDF p. 33. The question is also left open in §1.6, p. 5, and §6.5, p. 32. The positive integer domain and the map are defined in §1.1, pp. 1–2, and §6, p. 27, defines the removed odd numbers.

## Definitions and assumptions

    Let $P=\{1,2,3,\ldots\}$ and $O=\{x\in P:x\equiv 1\pmod{2}\}$. For $x\in P$, define the up and down steps and the map $T_S\colon P\to P$ by
    $$
    U(x)=\left\lceil\frac{3x}{2}\right\rceil,\qquad
    D(x)=\left\lceil\frac{x}{2}\right\rceil.
    $$
    $$
    T_S(x)=
    \begin{cases}
    U(x) & x\in S,\\
    D(x) & x\notin S.
    \end{cases}
    $$
    Write $T_S^n$ for the $n$-fold iterate, with $T_S^0$ the identity. The ordinary (single-division) Collatz map is $T_O$. The condition $S\subseteq O$ allows exactly the sets $S=O\setminus R$ with $R\subseteq O$ an arbitrary set of removed odd integers. Both the full and empty subsets are allowed. Divergence means that for every integer bound $B\ge 1$ there exists $N\ge 0$ such that $T_S^n(x_0)>B$ for every integer $n\ge N$.
