---
name: A dense sequence for the ambient power
order: 1
status: lean
lean: TopologyByExample.OscillatingPairs.ambient_separable
---
## Statement

The power $\mathbb N^{\omega_1}$ of the discrete natural numbers
is separable.

## Proof

Inject $\omega_1$ into $2^{\mathbb N}$, which is possible since
$\aleph_1\le\mathfrak c$. Write $b_\alpha$ for the binary sequence
assigned to $\alpha$. For each $n$ and each map $g:2^n\to\mathbb N$
take the point
$$
\alpha\longmapsto g(b_\alpha|n).
$$
There are only countably many such points. Given values on a
finite set of coordinates, choose $n$ large enough to distinguish
their assigned sequences by their prefixes. We may then choose
$g$ to attain all the required values. $\blacksquare$
