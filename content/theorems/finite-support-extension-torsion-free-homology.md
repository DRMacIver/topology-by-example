---
name: Finite support extensions reflect torsion-free homology for normal T₁ path connected LC spaces
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.t1, ~arg1.normal, ~arg1.path-connected, ~arg1.lc, ~result.torsion-free-homology, arg1.torsion-free-homology]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.FiniteSupportExtension.torsionFree
lean_proof: "fun ht hn hp ↦ by let := ht; let := hn; let := hp; exact TopologyByExample.FiniteSupportExtension.torsionFree"
---
## Statement

Let $X$ be a nonempty path connected normal $T_1$ [$LC$](../properties/lc.md)
space. If its [finite support extension](../operators/finite-support-extension.md)
has [torsion-free homology](../properties/torsion-free-homology.md), then so does $X$.

## Proof

In each degree the integral homology of $X$
[embeds in that of the extension](finite-support-extension-homology.md).
Subgroups of torsion-free groups are torsion-free. $\blacksquare$
