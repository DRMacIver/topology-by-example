---
name: 'Weak uniformity and pairs of points'
kind: general
status: lean
lean: TopologyByExample.TransversalFans.weaklyUniform_iff
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Definition 4.13, p. 10'
  - source: balogh-et-al-2000-weakly-uniform
    locator: 'Definition 3, p. 14'
---
## Statement

A family $\mathcal B$ of subsets of a set $X$ is
*weakly uniform* if every infinite subfamily all of whose
members contain a given point $x$ has intersection $\{x\}$.
This holds if and only if each pair of distinct points of
$X$ is contained in only finitely many members of $\mathcal B$.

## Proof

*Sufficiency.* A second point of the intersection would
occur together with $x$ in infinitely many members.

*Necessity.* Infinitely many members containing both $x$ and
$y\ne x$ would form a subfamily through $x$ whose intersection
also contains $y$. $\blacksquare$
