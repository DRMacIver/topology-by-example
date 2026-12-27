---
name: 'Convergence of marked sets determines a limiting square'
status: lean
lean: TopologyByExample.tendsto_mark_sq_of_tendsto_markedMandelbrotFamily
order: 23
---
## Statement

Suppose a net of nonempty compact plane sets $B_i$ tends to a nonempty
compact set $B$ in the Hausdorff metric, and eventually
$\partial M_{z_i}\subseteq B_i\subseteq M_{z_i}$. Then there is a
$z$ with $\partial M_z\subseteq B\subseteq M_z$ and $z_i^2\to z^2$.

## Proof

The [recovery result](recovery.md) puts $B$ in the same closed
family as the tail of the net. Apply the continuous function giving
the squared mark to this tail. $\blacksquare$
