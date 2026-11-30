---
value: true
status: lean
lean: TopologyByExample.SimplifiedArensSquare.not_isMeagre_univ
---
The set $S$ is open in $X$, since each of its points $s$ has $U_\varepsilon(s) \subseteq S$, and
dense, since every $U_\varepsilon(L)$ and $U_\varepsilon(R)$ meets $S$. As a subspace of $X$ it
carries the Euclidean topology, since the sets $U_\varepsilon(s)$, $s \in S$, are the
intersections of $S$ with open squares. With that topology $S$ is a metric space, so regular, and
weakly locally compact, since each $s \in S$ has the compact square
$[s_x - \delta, s_x + \delta] \times [s_y - \delta, s_y + \delta] \subseteq S$ as a neighbourhood
for small $\delta > 0$. So $S$ is a Baire space, since
[weakly locally compact regular spaces are Baire spaces](../../theorems/regular-weakly-locally-compact-implies-baire.md),
and so is $X$, since
[a space with a dense open Baire subspace is a Baire space](../../theorems/baire-dense-open-subspace.md).
As $X$ is nonempty, it is of second category, since
[a nonempty Baire space is of second category](../../theorems/baire-nonempty-implies-second-category.md).
$\blacksquare$
