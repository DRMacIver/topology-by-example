---
property: submaximal
value: true
status: lean
lean: TopologyByExample.SeparableRefinement.submaximal
lean_proof: "TopologyByExample.SeparableRefinement.submaximal X"
---
Suppose $D$ is dense in the refinement. If $X\setminus D$ were
outside the [maximal codense ideal](../../../glossary/maximal-codense-ideal.md)
$\mathcal M$, then some $E\in\mathcal M$ and nonempty original open $U$
would satisfy $U\subseteq E\cup(X\setminus D)$. But $U\setminus E$
is nonempty by codensity and is open in the refinement. It would
miss $D$. Thus $X\setminus D\in\mathcal M$, making $D$ open.
$\blacksquare$
