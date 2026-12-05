---
name: Discrete spaces of cardinality continuum are realcompact
kind: implication
hypotheses: [discrete, cardinality-c]
conclusion: realcompact
status: lean
lean: TopologyByExample.realcompactSpace_of_discreteTopology_of_mk_eq_continuum
references:
  - {source: engelking, locator: "Example 3.11.13"}
---
## Statement

Every [discrete](../properties/discrete.md) space of
[cardinality $\mathfrak{c}$](../properties/cardinality-c.md) is
[realcompact](../properties/realcompact.md).

## Proof

The [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is completely regular,
T₀, and Lindelöf, so it is
[realcompact](completely-regular-t0-lindelof-implies-realcompact.md). Hence the
[Sorgenfrey plane](../spaces/sorgenfrey-plane/index.md) is
[realcompact](product-realcompact.md) as a product of two realcompact spaces.
The antidiagonal $A = \{(x, y) : x + y = 0\}$ is a closed discrete subspace of
the Sorgenfrey plane of cardinality $\mathfrak{c}$, so $A$ is
[realcompact](realcompact-closed-subspaces.md) as a closed subspace of a
realcompact space. Every discrete space of cardinality $\mathfrak{c}$ is
homeomorphic to $A$ and is therefore realcompact. $\blacksquare$
