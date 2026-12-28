---
name: When every map into a punctured contractible space contracts
kind: general
concerns:
  properties: [contractible, weakly-contractible]
status: lean
lean: TopologyByExample.UnstablePoint.AvoidsOnCylinder.nullhomotopic
---
## Statement

Let $X$ be contractible and $P=X\setminus\{a\}$ nonempty. Suppose
every map $Y\times I\to X$ can be deformed to miss $a$ at every
positive time. Then every map $Y\to P$ is nullhomotopic.

## Proof

Choose $p\in P$. Every map $Y\to P$ is homotopic in $X$ to the
constant map at $p$, since both deform to the constant map at a
contraction point. By [injectivity on free homotopy classes](puncturing-relative-homotopy.md),
the maps are homotopic in $P$. $\blacksquare$
