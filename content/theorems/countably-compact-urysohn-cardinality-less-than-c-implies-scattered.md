---
name: Countably compact Urysohn spaces smaller than the continuum are scattered
kind: implication
hypotheses: [countably-compact, urysohn, cardinality-less-than-c]
conclusion: scattered
status: lean
lean: TopologyByExample.CompactSplitting.scattered
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[Urysohn](../properties/urysohn.md) space of
[cardinality less than the continuum](../properties/cardinality-less-than-c.md)
is [scattered](../properties/scattered.md).

## Proof

Suppose $X$ has a nonempty subset without isolated points. Its closure
$F$ is a nonempty perfect set. Choose two different points of $F$ and
open neighbourhoods $U,V$ of them with disjoint closures. Then
$\overline{U\cap F}$ and $\overline{V\cap F}$ are disjoint nonempty
perfect subsets of $F$, since relatively open subsets of $F$ have no
isolated points and taking closures preserves this property.

Repeat this splitting at each node of a binary tree. On each infinite
branch countable compactness gives a point in the intersection of the
nested nonempty closed sets. Points chosen for two distinct branches lie
in disjoint children of their last common node. Thus $X$ has at least
$2^{\aleph_0}$ points, a contradiction. $\blacksquare$
