---
property: compact-open-homeo-group
value: false
status: lean
lean: TopologyByExample.WideDiscrete.inversion
lean_proof: 'TopologyByExample.WideDiscrete.inversion h_standard'
when: [standard]
---
In a product of nonempty Hausdorff spaces, the homeomorphisms
acting on one factor alone carry their usual compact-open
topology as a subspace. To keep $(g\times\mathrm{id})(K)$
inside an open set $W$ containing $(h\times\mathrm{id})(K)$,
cover $K$ by finitely many $h^{-1}(A_i)\times B_i$ with
$A_i\times B_i\subseteq W$. Shrink this cover on the compact
Hausdorff space $K$ to a compact cover $K_i$. It suffices to
require $g(\pi_1(K_i))\subseteq A_i$. The converse comparison
uses a section at a fixed point of the other factor.
The group property would pass to that subgroup.

Split off a countable power for the
[discrete naturals](../../../spaces/baire-space/compact-open-homeo-group.md)
or the [reals](../../../spaces/real-power/compact-open-homeo-group.md).
For the [rationals](../../../spaces/rationals/compact-open-homeo-group.md)
one coordinate suffices. In each case the indicated factor
fails the group property. $\blacksquare$
