---
name: Hereditary compactness on compact subsets of nodec spaces with finite cellularity
kind: general
concerns:
  properties: [nodec, countably-many-regular-open-sets, compact, noetherian]
status: lean
lean: TopologyByExample.NodecSpace.compact_subset
---
## Statement

Suppose a [nodec](../properties/nodec.md) space has
[countably many regular open sets](../properties/countably-many-regular-open-sets.md).
Then every subset of a [compact](../properties/compact.md) subspace
is compact.

## Proof

Let $A\subseteq K$ with $K$ compact, and cover $A$ by open sets
$U_i$ in the ambient space. The regular open sets
$\operatorname{int}\overline{U_i}$ take
[only finitely many values](finite-regular-open-algebra.md).
Choose one $U_i$ per value.

Any point of $A$ missed by the chosen members lies in the boundary
of one of them. Indeed, it belongs to some $U_j$ and hence to the
regular open set shared by $U_j$ and the corresponding chosen member.
Each boundary is nowhere dense, hence closed and
[discrete](nodec-iff-nowhere-dense-discrete.md). Its intersection
with $K$ is therefore finite. Only finitely many points of $A$
remain to be covered. $\blacksquare$
