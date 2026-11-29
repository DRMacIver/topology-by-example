---
name: Linearly orderable spaces are Hausdorff
kind: implication
hypotheses: [linearly-orderable]
conclusion: t2
axioms: []
status: lean
lean: TopologyByExample.t2Space_of_exists_linearOrder
---
## Statement

Every space whose topology is the order topology of a linear order is
Hausdorff.

## Proof

Let $<$ be a linear order whose order topology is the topology of $X$, and let
$p \ne q$, say $p < q$. If some $r$ satisfies $p < r < q$, the open rays
$\{s : s < r\}$ and $\{s : s > r\}$ are disjoint and contain $p$ and $q$
respectively. Otherwise the open rays $\{s : s < q\}$ and $\{s : s > p\}$
contain $p$ and $q$ respectively, and they are disjoint, since a common point
would lie strictly between $p$ and $q$. $\blacksquare$
