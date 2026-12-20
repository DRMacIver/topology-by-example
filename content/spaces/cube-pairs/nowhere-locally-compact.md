---
value: true
status: lean
lean: instance
---
Take any nonempty basic open set $[V]$ and choose $x\in V$.
There is a finite $F\subseteq I$ such that every $y\in C$
agreeing with $x$ on $F$ belongs to $V$.
Each $D\in F$ lies outside $\mathcal U$, so
$$
\mathbb N\setminus\bigcup_{D\in F}D\in\mathcal U.
$$
For each $n$ in this complement, $f_n(x)$ agrees with $x$ on
$F$. Hence $(x,n)\in[V]$. Since $\mathcal U$ is free, $[V]$
meets infinitely many layers.

A [compact set meets only finitely many layers](results/finite-layers.md)
and thus has empty interior. $\blacksquare$
