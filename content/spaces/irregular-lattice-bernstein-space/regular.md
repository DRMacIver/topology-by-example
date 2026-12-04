---
value: false
status: lean
lean: TopologyByExample.IrregularLatticeBernsteinSpace.not_regularSpace
---
## Proof

Suppose $B(X)$ were regular. Because $v : X \to B(X)$ is an embedding and
[regularity passes to subspaces](../../theorems/subspace-regular.md), the
[irregular lattice topology](../irregular-lattice/index.md) would be regular, hence semiregular
(since [regular spaces are semiregular](../../theorems/regular-implies-semiregular.md)),
contradicting that the
[irregular lattice topology is not semiregular](../irregular-lattice/semiregular.md). Thus $B(X)$
is not regular. $\blacksquare$
