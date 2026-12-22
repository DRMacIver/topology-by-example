---
value: true
status: lean
lean: TopologyByExample.UniformUltrafilterOmegaOne.anticompactSpace
lean_proof: "⟨TopologyByExample.UniformUltrafilterOmegaOne.anticompactSpace⟩"
---
## Proof

Suppose $K$ is an infinite subset of the space, and choose a countably infinite subset $S = \{x_n : n \in \mathbb{N}\} \subseteq K$. Because $F$ extends the cocountable filter, $S^c \in F$, so each set $U_n = \{x_n\} \cup S^c$ belongs to $F$ and is open. The family $\{U_n : n \in \mathbb{N}\}$ covers $K$, yet $x_n$ belongs only to $U_n$, so no finite subfamily covers $K$. Thus $K$ is not compact, and every compact subset is finite. $\blacksquare$
