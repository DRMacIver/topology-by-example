---
name: 'Compact unions of images under compact families'
kind: general
concerns:
  properties: [compact, compact-open-homeo-group]
status: lean
lean: TopologyByExample.BranchHedgehog.compact_evaluations
---
## Statement

Give $C(X,Y)$ the compact-open topology. Let $p\mapsto f_p$
be a continuous map from a space $P$ to $C(X,Y)$. For
[compact](../properties/compact.md) subsets $A\subseteq P$
and $K\subseteq X$, the set
$$
\bigcup_{p\in A} f_p[K]
$$
is compact. No separation assumption is needed.

## Proof

Let $(U_i)_{i\in I}$ be an open cover of the union of images.
For each finite subset $J\subseteq I$ let
$$
V_J=\left\{p:f_p[K]\subseteq\bigcup_{i\in J} U_i\right\}.
$$
This is open by the compact-open topology. Each $p\in A$
belongs to some $V_J$ by compactness of $f_p[K]$. Thus
finitely many $V_J$ cover $A$, and the union of their index
sets $J$ gives the required finite subcover.
$\blacksquare$
