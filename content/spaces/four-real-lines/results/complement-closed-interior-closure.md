---
name: Complementing the closed interior of the closure gives four real lines
status: lean
lean: TopologyByExample.RealRaySums.complementClosureInteriorClosureHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving [fourteen closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
$$\mathbb R\setminus\overline{\operatorname{int}(\overline A)}
=(-\infty,2)\cup(4,5)\cup(6,7)\cup(8,\infty)$$
is homeomorphic to the sum of four real lines.

## Proof

The closed set being complemented is $[2,4]\cup[5,6]\cup[7,8]$.
Its complement has the four displayed open components. The bounded intervals
are homeomorphic to $\mathbb R$. Each open ray is also homeomorphic to
$\mathbb R$: translate or reflect it to $(0,\infty)$, then apply the logarithm.
Cuts in the omitted closed intervals separate the four components, giving the
stated topological sum. $\blacksquare$
