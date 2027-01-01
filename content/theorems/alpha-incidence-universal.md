---
name: 'A universal hereditary family for each countable incidence rank'
kind: general
status: lean
lean: TopologyByExample.Alpha.Overlap.exists_universal
---
## Statement

For each countable ordinal $\kappa$ there is a hereditary family
$\mathcal U$ of finite subsets of $\mathbb N$ containing
$\varnothing$ and having [rank](alpha-incidence-nerve.md)
exactly $\kappa$ on every infinite restriction. Call any such
family *universal at $\kappa$*.

## Proof

Choose an injection $e:\kappa\to\mathbb N$. Allow a finite set $F$
when its elements $n$ in increasing order can be assigned strictly
decreasing ordinals $a_n<\kappa$ with $e(a_n)\le n$. The resulting
family contains the empty set and is hereditary.

*Upper bound.* Take the allowed finite sets as points, with a point
$F$ in row $n$ just when $n\in F$. The nerve is precisely the
allowed family. Choose a witnessing assignment on every allowed
$F$. Only finitely many ordinals are possible at a given $n$, by
injectivity of $e$. The [nerve theorem](alpha-incidence-nerve.md)
therefore gives rank at most $\kappa$.

*Lower bound on every infinite restriction.* Suppose the restriction
to an infinite $M$ has a ranking $\rho$ with root value strictly
below $\kappa$. Begin with $F=\varnothing$. Maintain an allowed
assignment on $F\subseteq M$ with all its ordinals strictly above
$\rho(F)$. Choose a new label $n\in M$ above all of $F$ and with
$n\ge e(\rho(F))$. Assign it the ordinal $\rho(F)$. The new face
is allowed and its value under $\rho$ is strictly smaller than
$\rho(F)$. Continuing would give an infinite decreasing sequence
of ordinals. $\blacksquare$
