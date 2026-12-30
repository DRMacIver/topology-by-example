---
name: A star covering obstruction from a nonseparable compact line
kind: general
concerns: {properties: [compact, linearly-orderable, perfectly-normal, zero-dimensional, separable, strongly-star-lindelof, ultranormal, countable-chain-condition, weakly-locally-compact]}
status: lean
lean: TopologyByExample.PrefixLayers.from_line
references:
  - {source: watson-1986-uniformization-suslin, locator: "pp. 676–680", note: "a related construction, replacing the points of a uniformizable family by Suslin lines"}
---
## Statement

Let $K$ be a nonseparable, [perfectly normal](../properties/perfectly-normal.md),
[zero-dimensional](../properties/zero-dimensional.md), [compact](../properties/compact.md)
[linearly orderable](../properties/linearly-orderable.md) space. Let $Q\subseteq 2^\omega$
have cardinality $\aleph_1$, and suppose that $\aleph_1<\mathfrak b$, where $\mathfrak b$ is
the [bounding number](../axioms/bounding-number-aleph-one.md), and that the
[Cantor-tree Mrówka space on $Q$](cantor-tree-tip-codes.md) is normal.

There is a [binary layer space](binary-layers-compact.md) based on $K$, with $\aleph_1$ tips,
in which every point has a compact neighbourhood, which is perfectly normal,
[ultranormal](../properties/ultranormal.md) and satisfies the
[countable chain condition](../properties/countable-chain-condition.md), but is not
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Every open subset of $K$ is a countable union of compact sets, so
$K$ is hereditarily Lindelöf. It therefore [satisfies the countable chain
condition](hereditarily-lindelof-implies-countable-chain-condition.md), which the
new space [inherits](binary-layers-ccc.md). Use the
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
