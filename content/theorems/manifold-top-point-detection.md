---
name: Detection of top homology by punctures
kind: general
concerns: {properties: [topological-manifold, acyclic, rationally-acyclic]}
status: lean
lean: TopologyByExample.LocalModels.Fundamental.top_detected
---
## Statement

Suppose $X$ is Hausdorff and locally homeomorphic to $\mathbb R^d$
with $d\ge 2$. Let $F$ be a field and $j\ge d$. If a class
$z\in H_j(X;F)$ lies in the image of
$H_j(X\setminus\{x\};F)\to H_j(X;F)$ for every $x\in X$, then $z=0$.

## Proof

At each point choose a representative cycle missing that point.
Its compact support misses a small closed ball about the point in
a Euclidean chart. Thus $z$ can be represented off each of a
collection of compact chart balls whose interiors cover $X$.

Choose a representative of $z$ and cover its support by finitely
many such interiors. Let $W$ be their union and let $B$ be the last
closed ball. We have lifts of $z$ to both $W$ and $V=X\setminus B$.
Their images in $H_j(W\cup V;F)$ agree, since the complement of
$W\cup V$ is closed in $B$ and
[removing it induces an injection](manifold-compact-complement-injects.md).
Mayer–Vietoris for $W,V$ now lifts the class to $W\cap V$. This set
lies in the union of the remaining interiors. Drop the balls in turn
until the class comes from the empty set. $\blacksquare$
