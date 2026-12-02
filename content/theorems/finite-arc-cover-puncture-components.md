---
name: Finite unions of arcs meet finitely many puncture components
kind: general
status: lean
lean: TopologyByExample.DendriteTheory.HasFiniteArcCover.finite_componentTrace_image
---
## Statement

Suppose a space $X$ is covered by finitely many subsets, each of which is
the range of a continuous injective map from $I$ or is a singleton.
If $f:X\to Y$ is a continuous injection and $c\in Y$, only finitely many
components of $Y\setminus\{c\}$ meet $f(X)\setminus\{c\}$.

## Proof

Consider one parametrized arc $g:I\to Y$. If it avoids $c$, its connected
image lies in one component of the puncture. If $g(t)=c$, injectivity
makes $t$ unique. The two sets $g([0,t))$ and $g((t,1])$ are connected
and avoid $c$, so each lies in one component. Thus one arc meets at most
two components. A singleton contributes at most one. Taking the finite
union gives the assertion. $\blacksquare$
