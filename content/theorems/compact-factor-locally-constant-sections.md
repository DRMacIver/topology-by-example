---
name: 'Sections of clopen sets over a compact factor'
kind: general
concerns:
  properties: [compact, countably-many-clopen-sets]
status: lean
lean: TopologyByExample.Cardinals.locallyConstant_sections
---
## Statement

Suppose $Y$ is [compact](../properties/compact.md) and
$W\subseteq X\times Y$ is clopen. Then
$$x\longmapsto W_x=\{y\in Y:(x,y)\in W\}$$
is locally constant.

## Proof

Fix $x\in X$. The pairs $(z,y)$ for which $(z,y)\in W$ and
$(x,y)\in W$ have the same truth value form the open set
$$(W\cap(X\times W_x))\cup(W^c\cap(X\times W_x^c)).$$
It contains $\{x\}\times Y$. Compactness of $Y$ and the tube lemma
give a neighbourhood $U$ of $x$ with $U\times Y$ inside this set.
Then $W_z=W_x$ throughout $U$. $\blacksquare$
