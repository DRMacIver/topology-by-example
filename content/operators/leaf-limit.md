---
name: Leaf limit extension
arity: 1
lean: TopologyByExample.LeafLimit {arg1}
notation: 'L({arg1})'
phrase: the leaf limit extension of {arg1}
---
## Definition

The **leaf limit extension** $L(X)$ consists of a copy of $X$, one
isolated leaf $x'$ for each $x\in X$, and a tip $p$. A set $U$ is open
if it satisfies the following conditions.

* The trace $U\cap X$ is open in $X$.
* For each $x\in U\cap X$ there is an open neighbourhood $V$ of $x$ in
  $X$ such that $y'\in U$ for every $y\in V\setminus\{x\}$.
* If $p\in U$, then $U$ contains all but finitely many leaves.

These conditions are preserved by arbitrary unions and finite intersections.
The original copy is closed, and any open set of $X$ extends to an open
set by adjoining all leaves.
