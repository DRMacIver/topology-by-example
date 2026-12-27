---
name: 'Two or countably infinitely many orbits'
order: 15
status: lean
lean: TopologyByExample.WeakProduct.Switch.orbit_counts_differ
---
## Statement

For finite $L$ each of the following orbit counts occurs with a
contractible $\sigma$-compact group $G$.

- The additive real line gives countably infinitely many orbits.
- The additive group of bounded real sequences, with the subspace
  topology from $\mathbb R^{\mathbb N}$, gives exactly two orbits.

## Proof

*The line.* If two distinct finite powers were homeomorphic, the
[power reduction](power-types.md) would put every finite power among
finitely many types. Their covering dimensions would then have a common
finite bound, since each Euclidean space is finite-dimensional. But
$\mathbb R^n$ contains the closed $n$-cube, so its dimension is at least
$n$. Thus the countably many powers give distinct orbits.

*Bounded sequences.* Both groups are contractible by scalar
multiplication and $\sigma$-compact, using the intervals $[-n,n]$
and the compact boxes $[-n,n]^{\mathbb N}$ respectively. Splitting
a bounded sequence into its even and odd coordinates gives a
homeomorphism of the second group with its square. Indeed interleaving
the two sequences preserves boundedness and both maps are continuous
coordinatewise. Hence all positive powers have one type. The zeroth
power is a singleton and gives the other [orbit](orbit-test.md). $\blacksquare$
