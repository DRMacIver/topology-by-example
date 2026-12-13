---
value: false
status: lean
lean: TopologyByExample.Niemytzki.not_pseudonormal
---
The rational and irrational parts of the [closed discrete axis](results/axis-closed-discrete.md) are disjoint closed sets, the first countable. Suppose $U,V$ are disjoint open neighbourhoods of these parts, respectively. For $m\in\mathbb N$ let
$$U_m=\{x\in\mathbb R:(x,1/(m+1))\in U\}.$$
The sets $U_m$ are open in the ordinary real line since the [upper half-plane is Euclidean](results/open-half-plane-euclidean.md).

The sequence $(x,1/(m+1))$ converges to $(x,0)$ because every tangent disc at $(x,0)$ contains its tail. Thus rational $x$ belongs to all sufficiently late $U_m$, while irrational $x$ belongs to only finitely many. It follows that $\mathbb Q=\bigcap_n\bigcup_{m\ge n} U_m$, a dense $G_\delta$ disjoint from the dense $G_\delta$ of irrationals. This contradicts the Baire category theorem. $\blacksquare$
