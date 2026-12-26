---
name: 'Countable paracompactness and the size of the set of centres'
order: 11
status: lean
lean: TopologyByExample.Pruefer.countablyParacompactSpace_iff
---
## Statement

The surface $P_A$ is countably paracompact if and only if $A$ is
countable.

## Proof

*If $A$ is countable.* The surface is
[metrizable](../values/metrizable.md), hence paracompact and therefore
countably paracompact.

*If the surface is countably paracompact.* The sets
$$
F_n=\{[a,s]:a\in A,\ s\ge n+1\}
$$
are [closed](closed-portions.md), decrease and have empty intersection.
By the [closed-sequence criterion](../../../theorems/countably-paracompact-closed-sequence-criterion.md)
there are open supersets $V_n\supseteq F_n$ with
$\bigcap_n\overline{V_n}=\varnothing$. For every $a\in A$ choose $n$
with $[a,0]\notin\overline{V_n}$. For fixed $n$ the
[crossing argument](crossings.md) applied to
$P_A\setminus\overline{V_n}$ and $V_n$ with $s=n+1$ gives only
countably many such centres. Hence $A$ is countable. $\blacksquare$
