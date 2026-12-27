---
name: 'The graph closure of a match'
order: 24
status: lean
lean: TopologyByExample.BernsteinGroup.graph_split
---
## Statement

Let $D,E\subseteq X$ with $D$ dense in $X$ and with
$u-v\ne q(x-y)$ whenever $u,v\in E$ are distinct, $x,y\in D$
and $q\in\mathbb Q$. If a homeomorphism $h$ of $X$ sends $D$
into $E$, the closure $R$ of its graph in $V^2$ is [eligible](../index.md).

## Proof

On $R$ consider the continuous maps
$$
(x,y)\longmapsto x,\qquad (x,y)\longmapsto y-qx\quad(q\in\mathbb Q).
$$
All are injective on the graph over $D$. Indeed, equality of
$h(x)-qx$ and $h(x')-qx'$ for $x,x'\in D$ implies $h(x)=h(x')$
by the hypothesis on differences.

The graph over $D$ is dense in $R$ by continuity. Every nonempty
relatively open subset of $R$ contains two points of this graph, since
its inverse image in $X$ under $x\mapsto(x,h(x))$ is nonempty and
open, and $X$ [has no isolated points](../values/has-isolated-point.md).
Thus none of these maps is constant on a nonempty open part of $R$.
Apply [simultaneous avoidance](avoid-tests.md) to the nonempty complete
metric space $R$. $\blacksquare$
