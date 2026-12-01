---
value: false
status: lean
lean: TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ
lean_proof: "fun h ↦ h TopologyByExample.FiniteSupportOrdinalPower.isMeagre_univ"
---
The [compact stages](sigma-compact.md) $K_n$ are closed because $X$ is
[Hausdorff](t2.md). Every basic neighbourhood in $X$ restricts only
finitely many coordinates. Changing an unrestricted coordinate $i\ge n$
of one of its points to $\omega_1$ leaves a point in that neighbourhood
outside $K_n$. Thus every $K_n$ has empty interior. Their countable union
is $X$. $\blacksquare$
