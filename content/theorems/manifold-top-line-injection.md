---
name: Top homology embeds in the coefficient field
kind: general
concerns: {properties: [topological-manifold, connected, rationally-acyclic]}
status: lean
lean: TopologyByExample.LocalModels.Fundamental.top_injection
---
## Statement

Let $X$ be nonempty, connected, Hausdorff and locally homeomorphic to
$\mathbb R^d$ with $d\ge 2$. Over every field $F$ there is an injective
linear map $H_d(X;F)\to F$.

## Proof

Fix a point $x$ and a chart $U$ about $x$ homeomorphic to $\mathbb R^d$.
Both $U$ and the [punctured space](manifold-punctured-top.md)
$X\setminus\{x\}$ have zero top homology. The boundary in Mayer–Vietoris
is therefore an injection
$$
H_d(X;F)\longrightarrow H_{d-1}(U\setminus\{x\};F)\cong F,
$$
where the isomorphism is induced by radial retraction to a sphere
and a choice of generator. $\blacksquare$
