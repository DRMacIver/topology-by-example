---
name: 'A maximal almost-disjoint family with the thinning property in ZFC'
kind: general
concerns:
  properties: [full-transversal-dichotomy]
references:
  - source: guzman-2018-mad-families
    locator: '§5.2, pp. 74–76, proof of Theorem 168, especially Claim 169'
    note: 'Uses distinct binary sequences, shorter prefixes and first disagreements in a construction of a +-Ramsey family. These ideas are adapted here to thinning rows.'
status: lean
lean: TopologyByExample.Alpha.Transversal.Coded.exists_escaping_mad
---
## Statement

There is an infinite [maximal almost-disjoint family](../glossary/almost-disjoint-family-and-tower.md)
$\mathcal M$ on $\mathbb N$ with the following property.

Whenever $B_n\in\mathcal M$ are distinct and $R_n\subseteq B_n$
are infinite, there are infinite $T_n\subseteq R_n$ such that no
finite union of members of $\mathcal M$ meets every $T_n$.

## Proof

Choose [simultaneous splitters](transversal-coded-splitter.md)
indexed by the initial ordinal of the dominating number
$\mathfrak d$. Choose an infinite maximal almost-disjoint family
with [distinct codes](transversal-coded-mad.md) for these splitters.
Every proper initial segment of the index set has size less than
$\mathfrak d$, regardless of the size of the family. Apply the
[thinning theorem for distinct codes](transversal-coded-thin.md),
which even makes every finite union miss infinitely many $T_n$. $\blacksquare$
