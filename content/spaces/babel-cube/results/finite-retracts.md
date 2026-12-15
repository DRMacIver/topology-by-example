---
name: Every nonempty finite space is a retract
status: lean
lean: TopologyByExample.BabelCube.exists_retract
order: 1
---
## Statement

For every nonempty finite topological space $Y$ there are continuous maps
$s : Y \to \mathcal{B}$ and $r : \mathcal{B} \to Y$ with $r(s(y)) = y$ for every $y \in Y$.

## Proof

The space $Y$ is homeomorphic to its representative $X \in \mathcal{F}$; let $e : Y \to X$ be a
homeomorphism. Fix a point $z \in \mathcal{B}$. Let $s(y)$ be the point of $\mathcal{B}$ whose
$X$-coordinate is $e(y)$ and whose other coordinates agree with $z$, and let
$r(w) = e^{-1}(w_X)$. Each coordinate of $s$ is constant or equal to $e$, so $s$ is continuous, and
$r$ is the composite of a coordinate projection with $e^{-1}$. Finally $r(s(y)) = e^{-1}(e(y)) = y$.
$\blacksquare$
