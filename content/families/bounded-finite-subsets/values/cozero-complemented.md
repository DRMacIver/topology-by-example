---
property: cozero-complemented
value: false
status: lean
lean: TopologyByExample.FiniteLevels.Point.not_cozero
lean_proof: 'TopologyByExample.FiniteLevels.Point.not_cozero h_several'
when: [several]
---
Choose an $(n-1)$-element set $s$. Among the isolated points
$s\cup\{i\}$ with $i\notin s$, take a countably infinite set $U$.
It is a cozero set, being a countable union of clopen singletons.
Every neighbourhood of $s$ contains all but finitely many of
these one-element extensions, so any open set disjoint from $U$
omits $s$.

If the latter set is a cozero set, its complement is a $G_\delta$
containing $s$. It therefore contains all but countably many of
the extensions. Some isolated extension lies in neither cozero
set, precluding a dense union. $\blacksquare$
