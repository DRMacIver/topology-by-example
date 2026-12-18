---
property: frechet-urysohn
value: true
status: lean
when: [cofinite]
lean: TopologyByExample.ExceptionWedge.frechetUrysohnSpace
lean_proof: "by subst c; exact TopologyByExample.ExceptionWedge.frechetUrysohnSpace"
---
At a point other than $p$ use the open metrizable punctured arm.
If $p$ is in the closure of a set $A$ on one arm, again use
metrizability. Otherwise choose a neighbourhood of $p$ missing $A$
in each arm. If $p$ is in the closure of $A$ in the wedge, then
$A$ meets infinitely many arms, since otherwise these neighbourhoods
on just the arms met would suffice to avoid $A$. Choose a sequence
in $A$ on distinct arms. It converges to $p$. $\blacksquare$
