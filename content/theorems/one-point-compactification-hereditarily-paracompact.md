---
name: One-point compactification preserves and reflects hereditary paracompactness on weakly locally compact Hausdorff spaces
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t2, ~arg1.weakly-locally-compact, ~arg1.hereditarily-paracompact, result.hereditarily-paracompact]
  - [~result.hereditarily-paracompact, arg1.hereditarily-paracompact]
status: lean
lean: TopologyByExample.CompactHausdorff.onePoint_hereditarilyParacompact_of_locallyCompact_t2
lean_proof: "⟨fun _ _ _ ↦ TopologyByExample.CompactHausdorff.onePoint_hereditarilyParacompact_of_locallyCompact_t2, fun _ ↦ TopologyByExample.CompactHausdorff.onePoint_hereditarilyParacompact_reflection⟩"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) $\alpha(X)$ is [hereditarily paracompact](../properties/hereditarily-paracompact.md), then so is $X$; conversely, if $X$ is [Hausdorff](../properties/t2.md), [weakly locally compact](../properties/weakly-locally-compact.md), and hereditarily paracompact, then $\alpha(X)$ is hereditarily paracompact.

## Proof

Reflection holds because $X$ embeds into $\alpha(X)$. Conversely, any open subset $U \subseteq \alpha(X)$ avoiding $\infty$ is open in $X$ and hence paracompact; if $\infty \in U$, pick a cover member $V_0 \ni \infty$, shrink to a closed neighbourhood $\overline{W} \subseteq V_0$ of $\infty$, and combine $V_0$ with the traces outside $\overline{W}$ of a locally finite open refinement on $U \setminus \{\infty\}$. $\blacksquare$
