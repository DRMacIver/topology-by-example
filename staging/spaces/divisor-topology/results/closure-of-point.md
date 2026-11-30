---
name: The closure of a point is the set of its multiples
status: lean
lean: TopologyByExample.DivisorTopology.closure_singleton
order: 1
---
## Statement

For every $n \in X$, the closure of $\{n\}$ is the set $\{m \in X : n \mid m\}$ of multiples of
$n$ in $X$.

## Proof

A point $m$ lies in $\overline{\{n\}}$ if and only if every open set containing $m$ contains $n$.
Since $U_m$ is the smallest open set containing $m$, this holds if and only if $n \in U_m$, that is,
$n \mid m$. $\blacksquare$

In particular the closed sets of $X$ are the sets that contain every multiple of each of their
elements.
