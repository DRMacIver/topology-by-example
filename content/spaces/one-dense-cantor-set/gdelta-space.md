---
value: true
status: lean
lean: ⟨fun _ hs ↦ TopologyByExample.OneTail.isGδ_of_isClosed (by decide) hs⟩
---
Call a set an $F_\sigma$ if it is a union of countably many closed sets. Every open set of the metrizable space $C$ is an $F_\sigma$ in $C$, and hence also in the finer topology. For $n\in\mathbb N$ the set of all $x\in C$ with $x_k=1$ for all $k\geq n$ is closed in $C$, and $D$ is the union of these sets. So $D$ is an $F_\sigma$. Every open set of the space has the form $U\cup(V\cap D)$ with $U$ and $V$ open in $C$, so it is an $F_\sigma$. By taking complements we see that every closed set is a $G_\delta$. $\blacksquare$
