---
name: 'Uniqueness of integer traces modulo finite sets'
kind: general
concerns:
  properties: [compact-open-basis]
status: lean
lean: TopologyByExample.CompactTraces.Labels.homeomorph_iff
---
## Statement

Take two [integer trace extensions](../families/moore-trace-extensions/index.md)
over the same compact open base $\mathcal B$ of $X$, with traces
$A_B$ and $C_B$. There is a homeomorphism fixing every point of
$X$ and every integer if and only if $A_B\mathbin{\triangle} C_B$
is finite for each $B\in\mathcal B$.

## Proof

*Sufficiency.* Beyond a cutoff depending on $B$, the two lifts
of $B$ agree. Such late lifts give the same neighbourhood base at
each point of $X$. Integers are isolated in both extensions.

*Necessity.* The first extension has the compact subset
$B\cup A_B$ by [compact lifting](../families/moore-trace-extensions/results/piece.md).
Continuity makes $B\cup C_B$ open there. Their difference
$A_B\setminus C_B$ is compact and discrete, hence finite.
Apply the same argument to the inverse. $\blacksquare$
