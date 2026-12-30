---
name: Large closed discrete subsets of open sets
order: 5
status: lean
lean: TopologyByExample.LabelledCylinders.local_extent
---
## Statement

Every nonempty open set in $X$ contains a set of cardinality $|X|$
which is closed and discrete in $X$.

## Proof

By [density](dense-product.md) the open set contains a word $d$,
hence a cylinder $[d]_m$. Take all words in this cylinder which are
constant from position $m$ onwards. There is one for each letter
of $A$, giving [as many words as points of $X$](../cardinality-c.md).

At a word the enlarged cylinder of length $m+1$ meets the chosen set
in at most one point, since it fixes the constant letter. At $p_r$
let $k$ be the splitting coordinate. If $k<m$, a tail of $r$ avoids
$[d]_m$ because the centres have distinct letters at $k$.
If $k\ge m$, all the cells have their label at a position greater than
$m$, so the only possible constant letter is $\ell_r$.

Thus every point has a neighbourhood meeting the chosen set in at most
one point. Since $X$ is [Hausdorff](../t2.md), that point can be excluded
if it differs from the centre of the neighbourhood. $\blacksquare$
