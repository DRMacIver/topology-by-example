---
name: Prescribing Euler characteristic and torsion in connected finite spaces
kind: general
concerns:
  properties: [finite, t0, path-connected, rationally-acyclic, torsion-free-homology, euler-characteristic-zero]
  operators: [two-pole-extension]
status: lean
lean: TopologyByExample.FinitePoset.Extended.Poles.equator
---
## Statement

Every integer occurs as the Euler characteristic of a
[path connected](../properties/path-connected.md) finite T₀ space
with nonzero reduced rational homology. For each integer one can
choose whether or not the space has
[torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

Start with a point for torsion-free homology, or with the
[face order of a triangulated projective plane](../spaces/projective-plane-face-order/index.md)
for [torsion](../spaces/projective-plane-face-order/torsion-free-homology.md).
Both spaces are rationally acyclic and have Euler characteristic one.

Adding $n$ isolated points by [disjoint sum](sum-euler-value.md)
adds $n$ to the Euler characteristic without affecting torsion.
Taking the [two-pole extension](../operators/two-pole-extension.md)
replaces an Euler characteristic $u$ by
[$2-u$](two-pole-euler-characteristic.md). It
[preserves](two-pole-extension-torsion-free-homology.md) and
[reflects](two-pole-extension-torsion-free-homology-reflection.md)
torsion-freeness. The extension of a nonempty space is
[path connected](two-pole-extension-path-connected.md). It is
[rationally acyclic](two-pole-extension-rationally-acyclic.md) exactly
when the original space is, so starting with a disconnected space
rules out rational acyclicity after any number of extensions.

For $z\leq 0$ add $1-z$ isolated points and take the extension.
This gives Euler characteristic $z$. For $z\geq 2$ apply the same
construction with $2-z$ and take one more extension. For $z=1$
start from the example with Euler characteristic zero, add one
isolated point and take the extension. $\blacksquare$
