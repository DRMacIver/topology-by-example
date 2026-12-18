---
name: Finite support extensions reflect finitely generated total homology for normal T₁ path connected LC spaces
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.t1, ~arg1.normal, ~arg1.path-connected, ~arg1.lc, ~result.finitely-generated-homology, arg1.finitely-generated-homology]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.FiniteSupportExtension.fg
lean_proof: "fun ht hn hp ↦ by let := ht; let := hn; let := hp; exact TopologyByExample.FiniteSupportExtension.fg"
---
## Statement

Let $X$ be a nonempty path connected normal $T_1$ [$LC$](../properties/lc.md)
space. If its [finite support extension](../operators/finite-support-extension.md)
has [finitely generated total homology](../properties/finitely-generated-homology.md),
then so does $X$.

## Proof

In each degree the integral homology of $X$
[embeds in that of the extension](finite-support-extension-homology.md).
Subgroups of finitely generated abelian groups are finitely generated.
The same injection gives vanishing of homology for $X$ in all degrees
above the bound for the extension. $\blacksquare$
