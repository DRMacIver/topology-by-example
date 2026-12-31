---
name: 'Maps from first-countable locally connected spaces into the tree are null-homotopic'
status: lean
lean: TopologyByExample.OrdinalTipTree.nullhomotopic
order: 2
---
## Statement

Let $X$ be the [binary tree with ordinal tips](../index.md) and let $Z$ be a
[first countable](../../../properties/first-countable.md)
[locally connected](../../../properties/locally-connected.md) space. Every
continuous map $g:Z\to X$ is homotopic to a constant map.

## Proof

For $x=R_\alpha(t)$ let $D(x)$ be the path $s\mapsto R_\alpha(st)$.
Any two representatives agree down to the root. On each ray $D$ is
continuous into the compact-open path space by currying the continuous
two-variable formula. Off the tips this gives continuity directly
by the final topology.

Suppose $g(z)=E(\alpha)$. Near $z$ the image must lie in the union
of $R_\alpha$ and the tips. Otherwise first countability gives a
sequence tending to $z$ with images outside that union. These images
meet each other ray only finitely often, since that ray is
[closed](closed-tips.md) and misses $E(\alpha)$. The range of the
image sequence is therefore closed by the final topology, contradicting
convergence to $E(\alpha)$.

Take a connected open neighbourhood of $z$ with image in the union.
Any other tip can be separated from $E(\alpha)$ by a clopen set of
tips. This set and the union of the remaining tips with $R_\alpha$
are disjoint closed sets. Connectedness forces the image to lie on
$R_\alpha$ itself. There $D\circ g$ is continuous by the ray formula
and continuity of height.

Evaluation of $D(g(z))$ at $s$ now gives a homotopy from the constant
root map to $g$. $\blacksquare$
