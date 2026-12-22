---
name: An invariant component for an infinite abelian group
kind: general
concerns: {properties: [artinian, finite-homeomorphism-group, abelian-homeomorphism-group]}
status: lean
lean: TopologyByExample.AbelianHomeomorphismGroup.invariant_piece
---
## Statement

If the homeomorphism group of an [Artinian](../properties/artinian.md)
space $X$ is infinite and [abelian](../properties/abelian-homeomorphism-group.md),
some path component of $X$ is preserved by every homeomorphism.

## Proof

There are only finitely many path components since the
[homology is finitely generated](artinian-implies-finitely-generated-homology.md)
in degree zero. Thus some nonidentity homeomorphism $g$ preserves
each path component. Choose $p$ moved by $g$, with path component $C$.

Path components are clopen by the [Alexandrov property](artinian-implies-alexandrov.md).
The map $k$ equal to $g$ on $C$ and the identity off $C$ is therefore
a homeomorphism. If some homeomorphism $f$ takes $p$ outside $C$,
then $kf(p)=f(p)$ while $fk(p)\ne f(p)$. This contradicts
commutativity, so every homeomorphism preserves $C$. $\blacksquare$
