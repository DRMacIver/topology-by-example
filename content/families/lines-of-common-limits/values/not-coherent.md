---
property: coherent
value: false
when: [small, approached]
status: lean
lean: TopologyByExample.Alpha.LimitLine.not_coherent
lean_proof: 'h_approached.elim fun _ h => TopologyByExample.Alpha.LimitLine.not_coherent h.1 h.2'
---
Take an infinite set $A$ converging to $x$ in $X$. For each real
$r$, $A\cup\{r\}$ is compact, since any open set containing $r$
leaves only finitely many points of $A$ to cover. All subsets
are saturated since the space is
[$T_1$](../../../theorems/symmetrizable-implies-t1.md) by
[symmetrizability](symmetrizable.md). For distinct $r,s$ the
two compact saturated sets intersect in the infinite discrete
space $A$, which is noncompact. $\blacksquare$
