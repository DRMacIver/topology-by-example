---
name: 'Fewer than $\mathfrak a$ tips ensure strong Fréchet selection'
kind: general
concerns:
  properties: [alpha-4, frechet-urysohn, strongly-frechet-urysohn, compact, t2]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Psi.strong_of_lt_almostDisjoint
---
## Statement

If $\mathcal A$ is an almost disjoint family of infinite subsets
of $\mathbb N$ and $|\mathcal A|<\mathfrak a$, its compactified
[Ψ-space](../families/psi-spaces/index.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

Here $\mathfrak a$ is the least cardinality of an infinite maximal
almost disjoint family of infinite subsets of $\mathbb N$.

## Proof

Suppose the [infinite trace criterion](alpha-4-psi-deletions.md)
fails at $T$. There are infinitely many $a\in\mathcal A$ with
$a\cap T$ infinite, and no infinite subset of $T$ meets all the
members of $\mathcal A$ finitely.

Form the family of those infinite intersections $a\cap T$, together
with $\mathbb N\setminus T$ if that is infinite. The intersections
are distinct by almost disjointness. This gives an infinite almost
disjoint family of size at most $|\mathcal A|+1<\mathfrak a$.
It is maximal, because an infinite set meeting every member finitely
would have infinite intersection with $T$ and that intersection
would meet all members of $\mathcal A$ finitely. This contradicts
the definition of $\mathfrak a$.

Thus the trace criterion holds, giving strong Fréchet selection.
$\blacksquare$

In particular [$\alpha_4$ holds](strongly-frechet-urysohn-implies-alpha-4.md).
The bound is sharp even for this weaker conclusion. The
[countable deletion construction](alpha-4-psi-mad-deletion.md)
gives failure of $\alpha_4$ with exactly $\mathfrak a$ tips.
