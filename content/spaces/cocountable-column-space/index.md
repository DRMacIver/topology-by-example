---
name: "Cocountable column space"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CocountableColumnSpace"
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle07
---
## Definition

Let $F = \mathbb{R}$ and $D = F \times \mathbb{N}$, and let the underlying set of the space $Y$ be
the disjoint union $F \sqcup D$. For each $b \in F$, write $D_b = \{b\} \times \mathbb{N}$ for the
column above $b$. A set $U \subseteq Y$ is open if, whenever $U \cap F \ne \emptyset$, the
complement $F \setminus U$ is countable and for every $b \in U \cap F$ there exists $N \in \mathbb{N}$
such that $\{b\} \times \{n \in \mathbb{N} : n \ge N\} \subseteq U$.

These sets form a topology: the empty set and $Y$ satisfy the condition vacuously or trivially,
unions preserve both clauses (taking any open set in the union that meets $F$ for countability of
the complement), and finite intersections preserve both clauses by taking unions of the omitted
countable sets and maxima of the tail indices. Every point $(b, n) \in D$ is isolated, since
$\{(b, n)\}$ does not meet $F$.

## Description

The space is [semiregular](semiregular.md) and has [KC square](kc-square.md), so it is KC (since
[spaces with KC square are KC](../../theorems/kc-square-implies-kc.md)), weak Hausdorff (since
[KC spaces are weak Hausdorff](../../theorems/kc-space-implies-weak-hausdorff.md)), has unique
sequential limits (since
[KC spaces have unique sequential limits](../../theorems/kc-implies-unique-sequential-limits.md)),
and is T₁ (since
[spaces with unique sequential limits are T₁](../../theorems/unique-sequential-limits-implies-t1.md)).
It is nevertheless [not sober](sober.md), because $F$ is a closed irreducible subspace with no
generic point. It also lacks [countable tightness](countable-tightness.md) and fails to have
[closed retracts](closed-retracts.md).
