---
name: The indices form a closed copy of the ordinal
status: lean
lean: TopologyByExample.FranklinRajagopalan.isClosedEmbedding_index
order: 5
---
## Statement

The set of indices is closed in $X$, and as a subspace it is homeomorphic to the
ordinal $\tau$ with its order topology, by the map sending each ordinal
$\alpha < \tau$ to the index $\alpha$.

## Proof

Its complement $\mathbb{N}$ is open. For the subspace topology, the sets
$B(\gamma, \alpha, F)$ form a neighbourhood base at an index $\alpha$, so their
traces on the indices, the sets $\{\beta : \gamma < \beta \le \alpha\}$ for
$\gamma \in \{-1\} \cup \alpha$, form a neighbourhood base at $\alpha$ in the
subspace. In the order topology of $\tau$ these sets are open, being
$\{\beta : \gamma < \beta < \alpha + 1\}$ or $\{\beta : \beta < \alpha + 1\}$, and
they form a neighbourhood base at $\alpha$: an open set containing $\alpha$
contains an interval or ray around $\alpha$, which contains
$\{\beta : \gamma < \beta \le \alpha\}$ for $\gamma$ its lower end, or $\gamma = -1$
if it has none. So the two topologies on $\tau$ have the same neighbourhoods at
every point, and agree. $\blacksquare$
