---
name: Metrizability of the bounded subspaces
status: lean
lean: TopologyByExample.Pol.metrizable_initial
---
## Statement

For every countable ordinal $\xi$, the subspace $B_\xi$ of Pol's space is
[metrizable](../../../properties/metrizable.md).

## Proof

Every $B_\eta$ is closed in the product topology, since it is the intersection
over $n$ of the closed sets given by $x(n)<\eta$. It is therefore both open
and closed in Pol's topology.

For $x \in B_\xi$, record the sequence $x$ together with the membership of
$x$ in each $B_\eta$ for $\eta<\xi$. This gives a map
$$
x \longmapsto \bigl(x,(\mathbf{1}_{B_\eta}(x))_{\eta<\xi}\bigr)
\quad\text{into}\quad
\omega_1^{\mathbb N}\times\{0,1\}^{\xi},
$$
where both powers have the product topology of discrete factors.
The map is continuous by the preceding observation. The first component
recovers all product open sets on $B_\xi$, and the second recovers the traces
of the additional open sets $B_\eta$ with $\eta<\xi$. For $\eta\geq\xi$
the trace is the whole subspace. Thus the map is an embedding.

The target is a countable product of discrete spaces and hence is metrizable.
Its subspace $B_\xi$ is therefore metrizable as well. $\blacksquare$
