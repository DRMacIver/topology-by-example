---
property: has-countable-dispersion-set
value: false
when: [no-top, countable-bounded]
status: lean
lean: TopologyByExample.FamilyMainClosures.closedRay_not_hasCountableDispersionSet
---
Since $X$ has no greatest element and every countable subset is bounded above, $X$ is uncountable.
For any countable subset $D \subseteq X$, the complement $X \setminus D$ is uncountable and hence
contains at least two points; since every subset of $X$ is connected in the closed-ray topology,
$X \setminus D$ is connected and therefore not totally disconnected. $\blacksquare$
