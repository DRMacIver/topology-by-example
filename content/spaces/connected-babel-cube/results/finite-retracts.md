---
name: Every nonempty connected finite space is a retract
status: lean
lean: TopologyByExample.ConnectedBabelCube.exists_retract
order: 2
---
## Statement

For every nonempty connected finite topological space $Y$ there are continuous maps
$s : Y \to \mathcal{C}$ and $r : \mathcal{C} \to Y$ with $r(s(y)) = y$ for every $y \in Y$.

## Proof

The representative $X$ of the homeomorphism class of $Y$ is connected, since a space
homeomorphic to a connected space is connected, so $X \in \mathcal{K}$; let $e : Y \to X$ be a
homeomorphism. Fix a point $z \in \mathcal{C}$. Let $s(y)$ be the point of $\mathcal{C}$ whose
$X$-coordinate is $e(y)$ and whose other coordinates agree with $z$, and let
$r(w) = e^{-1}(w_X)$. Each coordinate of $s$ is constant or equal to $e$, so $s$ is continuous, and
$r$ is the composite of a coordinate projection with $e^{-1}$. Finally $r(s(y)) = e^{-1}(e(y)) = y$.
$\blacksquare$
