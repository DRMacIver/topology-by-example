---
property: semilocally-contractible
value: false
status: lean
lean: TopologyByExample.DirectionalInterval.not_semiContractible
lean_proof: 'TopologyByExample.DirectionalInterval.not_semiContractible ι'
---
Consider a neighbourhood of the constant point with value $R(0)$.
Its inverse image under the diagonal $D\to D^I$ contains a nonempty
open set $U$. If the neighbourhood inclusion were nullhomotopic,
restricting along the diagonal on $U$ and projecting onto one
coordinate would contract the inclusion of $U$ in $D$. This would
also contract its [inclusion in the three-labelled line](../results/open-inclusions.md),
which is impossible. $\blacksquare$
