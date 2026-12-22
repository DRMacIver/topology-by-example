---
name: Finite support extensions reflect trivial first homology for normal T₁ path connected LC spaces
kind: transfer
operator: finite-support-extension
clauses:
  - [~arg1.t1, ~arg1.normal, ~arg1.path-connected, ~arg1.lc, ~result.trivial-first-homology, arg1.trivial-first-homology]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.FiniteSupportExtension.trivialFirst
lean_proof: "fun ht hn hp ↦ by let := ht; let := hn; let := hp; exact TopologyByExample.FiniteSupportExtension.trivialFirst"
---
## Statement

Let $X$ be a nonempty path connected normal $T_1$ [$LC$](../properties/lc.md)
space. If its [finite support extension](../operators/finite-support-extension.md)
has [trivial first homology](../properties/trivial-first-homology.md), then so does $X$.

## Proof

The first integral homology group of $X$
[embeds in that of the extension](finite-support-extension-homology.md),
which is trivial by hypothesis. $\blacksquare$
