---
name: A single point of a countable dispersion set separates two surviving points
kind: general
concerns: {properties: [completely-metrizable, locally-connected, fixed-point-property, has-countable-dispersion-set]}
status: lean
lean: TopologyByExample.FixedPointProperty.exists_separating_point
---
## Statement

Let $X$ be [locally connected](../properties/locally-connected.md)
and [completely metrizable](../properties/completely-metrizable.md)
with the [fixed-point property](../properties/fixed-point-property.md).
Let $D$ be a [countable dispersion set](../properties/has-countable-dispersion-set.md)
in $X$. For any distinct $a,b\in X$ there is a $z\in D$ such that no
path in $X\setminus\{z\}$ joins $a,b$. If $a,b$ are outside $D$, then
they lie in different components of $X\setminus\{z\}$.

## Proof

The fixed-point property gives connectedness, since a separation
would let us send each part to a constant on the other side.
Complete metrizability and local connectedness give
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Hence $a,b$ can be joined by a path. If this were possible after
each individual deletion, [countable avoidance](fixed-point-countable-avoidance.md)
would put both points in a connected subset of $X\setminus D$,
contrary to total disconnectedness. For two surviving points the
last assertion follows since the path components of the open set
$X\setminus\{z\}$ are open and hence coincide with its components.
$\blacksquare$
