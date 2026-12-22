---
name: 'A closed subgroup over a group with trivial characters'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.horizontal_section
concerns:
  properties: [compact, admits-topological-group-structure]
  spaces: [circle]
---
## Statement

Let $G$ be a group with a topology such that every continuous
homomorphism from $G$ to the [circle](../spaces/circle/index.md)
is trivial. Let $K$ be a [compact](../properties/compact.md)
abelian topological group. A closed subgroup $L\subseteq G\times K$
with dense first projection contains $G\times\{1\}$.

## Proof

The projection to $G$ is closed by compactness of $K$, so $L$
projects onto $G$. Fix $g\in G$ and choose $(g,k)\in L$.
Put $H=\{z\in K:(1,z)\in L\}$. If $k\notin H$, then
[characters separate points](compact-abelian-characters-separate.md)
in the compact Hausdorff abelian group $K/H$, since $H$ is closed.
This gives a continuous character $\chi$ on $K$ trivial on $H$ with
$\chi(k)\ne1$.

By [descent of characters](compact-character-descent.md) there is
a continuous character $\psi$ of $G$ with $\psi(g)=\chi(k)\ne1$.
This contradicts the assumption on $G$. Hence $k\in H$ and dividing
$(g,k)$ by $(1,k)$ gives $(g,1)\in L$. $\blacksquare$
