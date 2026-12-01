---
name: Identification of the complementary real subset
status: lean
lean: TopologyByExample.ClosedRealRaySums.complementInteriorHomeomorph
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\mathbb R\setminus\operatorname{int}(A)=(-\infty,2]\cup\{3\}\cup[4,5]\cup[6,\infty)$$
is homeomorphic to this topological sum.

## Proof

The displayed intervals and singleton are pairwise disjoint closed subsets, and each is open in their union.
Translations and reflections identify the two unbounded components with
$[0,\infty)$; affine maps identify each nondegenerate bounded interval with
$[0,1]$. The singleton supplies the isolated point. Combining these maps on the clopen pieces gives the homeomorphism.
$\blacksquare$
