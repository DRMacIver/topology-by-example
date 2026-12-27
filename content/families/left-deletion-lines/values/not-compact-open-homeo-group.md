---
property: compact-open-homeo-group
value: false
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_compact_open
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_compact_open I'
---
Let $t_n>0$ tend to zero. The [translations](../index.md)
$x\mapsto x+t_n$ converge to the identity in the compact-open
topology. Indeed, let $K$ be compact and $U$ an open superset of
$K$. For each $x\in K$ choose $\delta_x>0$ with
$[x,x+2\delta_x)\subseteq U$. Then $K\cap[x,x+\delta_x)$ is
relatively open by the [left gap at $x$](../results/compact.md).
Take a finite subcover of $K$. When $t_n$ is below all the finitely
many radii, the translation carries $K$ into $U$.

The inverse translations send $0$ to $-t_n$, and these points
[do not converge to $0$](../results/left-sequences.md).
Evaluation at $0$ is continuous in the compact-open topology, so
inversion cannot be continuous. $\blacksquare$
