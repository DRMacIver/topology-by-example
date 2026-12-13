---
value: false
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.ScaleDcpo.not_hasDispersionPoint
---
## Proof

Suppose for a contradiction that $p \in X$ is a dispersion point of the scale dcpo $X$. Since $X$ is not a Baire space, it has no top point in the specialisation order (a top point would lie in every nonempty open set, forcing the intersection of any sequence of nonempty open sets to be nonempty and hence dense). Therefore there exists $x \in X$ and an open neighbourhood $U$ of $x$ with $p \notin U$. Because $X$ is hyperconnected and has no top point, $U$ cannot be the singleton $\{x\}$ (otherwise $x$ would meet every nonempty open set and hence be a top point). Thus $U$ is a nonempty open subset of $X \setminus \{p\}$ with at least two points. As an open subset of a hyperconnected space, $U$ is hyperconnected and hence connected, contradicting that $X \setminus \{p\}$ is totally disconnected. Hence $X$ has no dispersion point. $\blacksquare$
