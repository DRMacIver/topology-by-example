---
name: 'Dense backward orbits bring infinitely many components nearby'
kind: general
concerns: {properties: [compact, connected, finite]}
status: lean
lean: TopologyByExample.infinite_components_near_of_backwardSaturation
---
## Statement

Let $f:X\to X$ be continuous and open. Suppose $S\subseteq K\subseteq X$,
$K$ is compact, $f^{-1}(S)=S$ and $S$ has infinitely many components.
Suppose also that $x$ lies in the closure of the full backward orbit
$\bigcup_{n\ge0} f^{-n}(\{y\})$ of every $y\in K$. Then every
neighbourhood of $x$ meets infinitely many components of $S$.

## Proof

For an open neighbourhood $V$ of $x$, the open images $f^n(V)$ cover
$K$, so finitely many cover $K$. Every point of $S\cap f^n(V)$ comes
from a point of $S\cap V$ by complete invariance. The image under $f^n$
of each component of $S$ lies in a single component. If $V$ met only
finitely many components, so would each of the chosen images. Their
union contains $S$, giving a contradiction. $\blacksquare$
