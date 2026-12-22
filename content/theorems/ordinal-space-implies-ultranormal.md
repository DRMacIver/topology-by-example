---
name: 'Ordinal spaces are ultranormal'
kind: implication
hypotheses: [ordinal-space]
conclusion: ultranormal
status: lean
lean: TopologyByExample.OrdinalTopologySpace.ultranormal
---
## Statement

Ordinal spaces are ultranormal.

## Proof

For disjoint closed sets $A$ and $B$ put
$$
U=\{x:\text{ for some }a\in A,\ x\leq a\text{ and }[x,a]\cap B=\varnothing\}.
$$
This set contains $A$ and misses $B$. If $x\in U$, take a convex
neighbourhood of $x$ contained in $[0,x]$ and missing $B$. For every
point $y$ of this neighbourhood we can extend the witnessing interval
$[x,a]$ to $[y,a]$ without meeting $B$, so $U$ is open.

If $x\notin U$, take a convex neighbourhood of $x$ contained in $[0,x]$
and missing $A$. A witness for any $y$ in this neighbourhood would have
to satisfy $a>x$ and would therefore witness $x\in U$. This proves that
the complement of $U$ is open as well. $\blacksquare$
