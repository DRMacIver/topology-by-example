---
name: A star covering obstruction from a nonseparable compact line
kind: general
concerns: {properties: [compact, linearly-orderable, perfectly-normal, zero-dimensional, separable, strongly-star-lindelof, ultranormal]}
status: lean
lean: TopologyByExample.PrefixLayers.from_line
---
## Statement

Let $K$ be a nonseparable, perfectly normal, zero-dimensional compact
line. Suppose $\aleph_1<\mathfrak b$ and that the Cantor-tree Mrówka
space on a fixed set $Q$ of $\aleph_1$ branches is normal.

There is a [binary layer space](binary-layers-compact.md) based on $K$
with compact neighbourhoods which is perfectly normal and ultranormal
but not strongly star-Lindelöf. When $K$ satisfies the countable
chain condition the new space [inherits it](binary-layers-ccc.md).

## Proof

Every open subset of $K$ is a countable union of compact sets, so
$K$ is hereditarily Lindelöf. Use the
[point-countable clopen family](point-countable-clopens-on-lines.md)
for the regions, listing the branches of $Q$ bijectively alongside
them. Take the words on each branch to be its initial segments.

The inequality for $\mathfrak b$ gives common eventual bounds, and
[normality of the tree space](cantor-tree-tip-codes.md) provides the
codes. Thus [clopen separation](binary-layers-ultranormal.md) gives
ultranormality. All closed sets are
[$G_\delta$ sets](binary-layers-gdelta.md), so this gives perfect
normality. The [cover by tip neighbourhoods](binary-layers-stars.md)
witnesses the failure of strong star-Lindelöfness. $\blacksquare$
