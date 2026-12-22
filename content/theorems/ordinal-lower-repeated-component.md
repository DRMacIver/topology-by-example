---
name: Distinguishing repeated ordinals in the lower set topology
kind: general
concerns: {properties: [artinian, t0, hereditarily-connected, locally-finite, locally-countable]}
status: lean
lean: TopologyByExample.LowerOrdinal.repeat_order
---
## Statement

Write $L(\alpha)$ for the ordinal $\alpha$ with the
[lower set topology](ordinal-lower-topology-sizes-and-covers.md).
For infinite $\alpha$, the ordinal $\alpha+\alpha$ is strictly larger
than $\alpha$ and has the same cardinality and cofinality.
The space $L(\alpha+\alpha)$ is never locally finite. It is locally
countable exactly when $\alpha$ is countable.

Moreover, $L(\alpha)$ can be homeomorphic to $L(\beta)$ only if
$\alpha=\beta$.

## Proof

Appending a second copy strictly increases the order type. Since
the first copy is infinite, the cardinality stays the same, and the
final copy determines the cofinality. The first point in that copy
has every point of the first in each neighbourhood. Thus it has
no finite neighbourhood, and a countable one only if $\alpha$
is countable. In that case the entire sum is countable.

The specialisation order of the lower set topology is the given
well-order. A homeomorphism induces an order isomorphism, and
isomorphic ordinals are equal. $\blacksquare$
