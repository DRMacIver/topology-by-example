---
name: 'The indices form a closed copy of $\omega_1$'
status: lean
lean: TopologyByExample.FranklinRajagopalanInitial.isClosedEmbedding_indexPoint
order: 2
---
## Statement

The set of indices of $X_1$ is closed in $X_1$, and as a subspace it is homeomorphic
to $\omega_1$ with its order topology, by the map sending each countable ordinal
$\alpha$ to the index $\alpha$.

## Proof

Its complement, the set of natural numbers, is open, every natural number being
isolated. The indices of $X$ form a subspace homeomorphic to $\tau$ with its order
topology, by the result that
[the indices form a closed copy of the ordinal](../../franklin-rajagopalan-space/results/indices-closed-copy-of-ordinal.md).
The indices of $X_1$ correspond to the initial segment $\omega_1$ of $\tau$. On an
initial segment $S$ of a linear order, the subspace topology of the order topology
is the order topology of $S$: a ray $\{s : s < b\}$ or $\{s : s > a\}$ of the order
meets $S$ in $S$, in the empty set or in a ray of $S$, and every ray of $S$ arises
in this way. So the indices of $X_1$ form a subspace homeomorphic to $\omega_1$.
$\blacksquare$
