---
name: Quasi-sobriety in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: quasi-sober
status: lean
lean: TopologyByExample.PrivateExtension.quasiSober_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[quasi-sober](../properties/quasi-sober.md) if and only if $X$ is.

## Proof

If a nonempty irreducible closed set contains a leaf, then the
singleton consisting of that leaf is relatively open and hence dense
in the set. The leaf is therefore a generic point. All other nonempty
irreducible closed sets lie in $X$. Since $X$ is a closed subspace,
these are exactly its nonempty irreducible closed sets, with the same
generic points in either space. $\blacksquare$
