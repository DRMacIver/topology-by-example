---
value: false
status: lean
lean: TopologyByExample.PairedEuclideanPlane.not_hasCountableDispersionSet
---
Let $D\subseteq X$ be countable. We show that $X\setminus D$ is not totally disconnected. Let $S$ be the set of all points of the plane that are moved by $\sigma$ or belong to an element of $D$. It is countable. Any two points of $Z\setminus S$ lie in an open disc, so by Claim 1 in the proof on [paths in $X$](results/paths.md) they are joined by a path in $Z\setminus S$. Hence $Z\setminus S$ is connected. The map $z\mapsto\{z\}$ from $Z\setminus S$ to $X$ is injective, and it is continuous, since $\{z\}\in U^*$ if and only if $z\in U$. Its image is a connected subset of $X\setminus D$ with more than one point. $\blacksquare$
