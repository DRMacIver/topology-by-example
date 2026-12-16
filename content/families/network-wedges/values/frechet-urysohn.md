---
property: frechet-urysohn
value: true
status: lean
when: [cofinite]
lean: TopologyByExample.ExceptionWedge.frechetUrysohnSpace
lean_proof: "by subst c; exact TopologyByExample.ExceptionWedge.frechetUrysohnSpace"
---
Away from $p$ use metrizability of the punctured arms. If $p$ is in
the closure of $A$ and $A$ meets infinitely many punctured arms, choose
a sequence in $A$ on distinct arms. It converges to $p$. Otherwise
$p$ must belong to the closure of the trace of $A$ on some arm, where
metrizability again gives a sequence. $\blacksquare$
