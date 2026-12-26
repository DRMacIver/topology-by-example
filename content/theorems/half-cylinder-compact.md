---
name: Compactness of a half-cylinder remainder
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.HalfCylinder.compactSpace
---
## Statement

Let $K$ be [compact](../properties/compact.md). For
$H(K)=[0,\infty)\times K$, the complement $R(K)$ of the canonical
image of $H(K)$ in $\beta H(K)$ is compact.

## Proof

Write $j:H(K)\to\beta H(K)$ for the
[canonical map](../glossary/stone-cech-compactification.md). We have
$$
R(K)=\bigcap_{r\ge 0}\overline{j([r,\infty)\times K)}.
$$
Indeed, each $j([0,r]\times K)$ is compact and hence closed in the
compact Hausdorff target. Every neighbourhood of a point of $R(K)$
therefore meets the dense image even after removing this initial
strip. Conversely, for $(s,x)\in H(K)$ the function
$(t,y)\mapsto\min(1,\max(0,t-s))$ extends continuously to
$\beta H(K)$. Its extension vanishes at $j(s,x)$ and is one
on the closed hull of the tail starting at $s+1$.

The intersection is closed in a compact space and therefore compact.
$\blacksquare$
