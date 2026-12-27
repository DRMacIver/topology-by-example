---
name: 'The generic marked orbit is dense in the Julia set'
status: lean
lean: TopologyByExample.residual_dense_quadraticSection
order: 9
---
## Statement

Let $g$ be entire. For a residual set of parameters $c$ on the
boundary of $L_g=\{b:g(b)\in K_b\}$, the closure of the orbit of
$g(c)$ is $J_c$. In particular this holds on $\partial M_z$ for
the constant mark $z$.

## Proof

The condition $g(c)\in J_c$ is a $G_\delta$ condition by the
[Julia graph description](../../../spaces/quadratic-julia-graph/polish.md).
It holds at the [dense set of short repelling landings](short-landings.md),
so generically the whole orbit lies in $J_c$ by invariance.

For each member $V$ of a countable plane basis the set of parameters
where $J_c$ meets $V$ is [open](../../quadratic-julia-sets/results/lower-semicontinuity.md).
Inside this set the parameters where some marked iterate enters
$V$ are open and dense, in the relative topology of the boundary.
Openness follows by continuity. For density the [late visit argument](late-visits.md)
applies verbatim to $g$ since the iterates are holomorphic functions
of the parameter. Failure of this implication is nowhere dense on
the boundary. Intersect the resulting residual conditions over the
basis to obtain the other inclusion. $\blacksquare$
