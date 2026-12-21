---
value: true
status: lean
lean: TopologyByExample.PairCone.semiContractible
---
First find local sections of $f$. Any countable subset of $X$,
together with $o$, lies in a
[contractible open set](../hilbert-cube-pairs-countable-subsets/weakly-locally-simply-connected.md)
$T$. This set is simply connected and locally path connected,
the latter because $X$ is [locally contractible](../hilbert-cube-pairs/locally-contractible.md).
Hence the inclusion lifts through the double covering to a section
$s$ taking $o$ to $e$.

Enlarge $T$ by the points indexed by countable subsets of $T$.
On this open set extend $s$ by taking direct images of indices.
The extension is continuous. Indeed, $q$ is closed since the
saturation of a closed set is its union with the swapped copy.
Thus a closed countable exception upstairs projects to a closed
countable exception downstairs. The choice $s(o)=e$ preserves the
fixed point condition. These open sets cover $X'$.

A point $z$ specialises to $w$ if every open set containing $w$
contains $z$. For any open $V\subseteq X'$ with section $s'$ of $f$, project
$V\cup f^{-1}(V)$ onto $V$ by $f$ on the second part and the
identity on the first. This map is continuous by the definition of
the topology. As a map to the cone it is homotopic to the inclusion
since each point of $E'$ specialises to its image. Composing the
projection with $s'$ gives a map specialising both to the projection
and to the constant $a$. Pointwise specialisation between continuous
maps gives a homotopy by changing to the specialised value at the
final time. Thus the inclusion is nullhomotopic. The open set
$E'\cup\{a\}$ contracts directly to $a$ in the same way. $\blacksquare$
