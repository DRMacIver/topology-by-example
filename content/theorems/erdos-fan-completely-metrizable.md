---
name: Erdős fans preserve complete metrizability
kind: transfer
operator: erdos-fan
conditions: [arg1.nonempty]
rule: all-implies
property: completely-metrizable
status: lean
lean: TopologyByExample.ErdosFan.completelyMetrizable
---
## Statement

The [Erdős fan](../operators/erdos-fan.md) over a nonempty
[completely metrizable](../properties/completely-metrizable.md) space
is completely metrizable.

## Proof

The chosen metric on $X$ and the [metric on $E$](../spaces/complete-erdos-dispersion-space/completely-metrizable.md)
are complete. Let $(q(u_n))$ be Cauchy for the fan metric $D$.
If some subsequence tends to the tip, the entire sequence tends there.
Otherwise $t(u_n)\ge\varepsilon$ eventually for some $\varepsilon>0$.
For large $n,m$ we have $D(q(u_n),q(u_m))<2\varepsilon$, so this distance
equals $d(u_n,u_m)$. The representatives are Cauchy for the complete
product metric and therefore converge. By [continuity of $q$](erdos-fan-metrizable.md),
their images converge too. $\blacksquare$
