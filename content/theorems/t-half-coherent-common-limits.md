---
name: 'A common tail for two limits in a coherent well-filtered $T_{1/2}$ space'
kind: general
concerns:
  properties: [t-half, well-filtered, coherent]
status: lean
lean: TopologyByExample.WeakLimits.common_tail
---
## Statement

In a [coherent](../properties/coherent.md)
[well-filtered](../properties/well-filtered.md)
[$T_{1/2}$](../properties/t-half.md) space let $S$ converge to distinct
points $x,y$. Then almost every element of $S$ lies in every
neighbourhood of both $x$ and $y$.

## Proof

Write $\uparrow$ for saturation. For each finite $F$ put
$$
K_F={\uparrow(\{x\}\cup(S\setminus F))}
       \cap{\uparrow(\{y\}\cup(S\setminus F))}.
$$
A converging set together with its limit is compact and so is its
saturation. By coherence the $K_F$ form a filtered family of compact
saturated sets. Their intersection equals
$H={\uparrow\{x\}}\cap{\uparrow\{y\}}$. Indeed every open neighbourhood
of either point contains the corresponding set in the intersection
defining $K_F$ for some finite $F$.

For $z\in H$, both $x$ and $y$ lie in $\overline{\{z\}}$. Thus $\{z\}$
cannot be closed, so it is open. Hence $H$ is open. By well-filteredness
some $K_F$ is contained in $H$, which gives $S\setminus F\subseteq H$.
$\blacksquare$
