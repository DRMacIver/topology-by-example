---
value: true
status: lean
lean: TopologyByExample.RealsCocountablePoint.locallyConnectedSpace
---
We show that each point $x$ has a base of connected open neighbourhoods.

*Real points.* The real line is an open subspace of $X$ with its Euclidean topology, so the open
intervals around a real point $x$ are open in $X$, they form a neighbourhood base at $x$, and they
are connected.

*The point $\infty$.* We show that every open set $W$ containing $\infty$ is connected; the open
sets containing $\infty$ form a neighbourhood base at $\infty$. Let $W \subseteq G \cup H$ with
$G$, $H$ open and $W \cap G$, $W \cap H$ nonempty; say $\infty \in G$ (the other case is the
same, exchanging the roles of $G$ and $H$). Then $W \cap G$ is a neighbourhood of $\infty$, so it is
[dense](results/neighbourhoods-of-infinity-dense.md), and it meets the nonempty open set $W \cap H$.
So $W \cap G \cap H \ne \emptyset$, and $W$ is connected. $\blacksquare$
