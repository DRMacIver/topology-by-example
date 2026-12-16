---
name: Two-pole extensions reflect torsion-free homology
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.torsion-free-homology, arg1.torsion-free-homology]
status: lean
lean: TopologyByExample.TwoPoleExtension.torsionFree
---
## Statement

If the [two-pole extension](../operators/two-pole-extension.md)
of $X$ has [torsion-free homology](../properties/torsion-free-homology.md),
then so does $X$.

## Proof

Each positive integral homology group of $X$ occurs
[one degree higher](two-pole-extension-homology.md) in the extension.
The zeroth homology is always free abelian on the path components.
$\blacksquare$
