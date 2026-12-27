---
name: "Coherence of a two-pole extension"
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.coherent, arg1.compact]
  - [~result.coherent, arg1.coherent]
  - [~arg1.compact, ~arg1.coherent, result.coherent]
status: lean
lean: TopologyByExample.TwoPoleExtension.coherent_iff
lean_proof: "⟨fun h ↦ (TopologyByExample.TwoPoleExtension.coherent_iff.mp h).1, fun h ↦ (TopologyByExample.TwoPoleExtension.coherent_iff.mp h).2, fun h k ↦ TopologyByExample.TwoPoleExtension.coherent_iff.mpr ⟨h, k⟩⟩"
---
## Statement

The [two-pole extension](../operators/two-pole-extension.md)
of $X$ is [coherent](../properties/coherent.md) if and only if $X$
is [compact](../properties/compact.md) and coherent.

## Proof

The saturation of each pole consists of that pole and $X$.
This is compact, since every neighbourhood of the pole covers
the whole saturation. The two saturations intersect in $X$, so
coherence of the extension forces compactness of $X$.
Also, every compact saturated subset of $X$ is compact and
saturated in the extension, since $X$ is open there.
This gives coherence of $X$.

Conversely, let $X$ be compact and coherent. The trace on $X$ of
any compact saturated set is compact and saturated. Indeed, it is
the whole of $X$ if the set contains a pole, and otherwise it
equals the original set. For two such sets the traces have compact
intersection in $X$. Adding back any common poles preserves
compactness. $\blacksquare$
