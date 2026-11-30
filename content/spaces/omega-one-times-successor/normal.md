---
value: false
status: lean
lean: TopologyByExample.OmegaOneTimesSuccessor.not_normalSpace
---
The space $[0, \omega_1]$ is homeomorphic to $\omega_1 + 1$, the set of ordinals at
most $\omega_1$ with its order topology, by the map that fixes every point, by
[the description of $[0, \omega_1]$ as an ordinal space](../omega-one-plus-one/results/ordinal-space.md).
So $\omega_1 \times [0, \omega_1]$ is homeomorphic to $\omega_1 \times (\omega_1 + 1)$,
and [$\omega_1 \times (\omega_1 + 1)$ is not normal](../omega-one/results/product-with-successor-not-normal.md):
the diagonal $\{(s, s) : s < \omega_1\}$ and the top edge $\omega_1 \times \{\omega_1\}$
are disjoint closed sets that have no disjoint neighbourhoods. Normality is preserved by
homeomorphisms, so $\omega_1 \times [0, \omega_1]$ is not normal. $\blacksquare$
