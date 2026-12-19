---
name: Powersets modulo finite sets determine infinite cardinalities
kind: general
concerns:
  operators: [discrete-remainder]
  spaces: [stone-cech-remainder, omega-one-remainder]
status: lean
lean: TopologyByExample.DiscreteRemainder.modFin_iso_iff
references:
- source: rodrigues-katowice
  locator: Accompanying proof, isomorphisms modulo finite sets
---
## Statement

For infinite sets $X$ and $Y$, the orders
$\mathcal P(X)/\mathrm{Fin}$ and $\mathcal P(Y)/\mathrm{Fin}$ are
isomorphic if and only if $|X|=|Y|$. The order is given by
$[A]\le[B]$ if $A\setminus B$ is finite. Sets represent the same
class when they differ by finitely many points.

## Proof

*Equal cardinalities give isomorphic orders.* A bijection of the sets
transports subsets, preserving and reflecting finiteness of differences.

*An isomorphism forces equal cardinalities.* Otherwise
[reduction to the first two infinite cardinals](katowice-reduction.md)
gives isomorphic quotient orders on $\mathbb N$ and $\omega_1$.
Since $|\mathbb N\times\omega_1|=\aleph_1$, reindexing by a bijection
gives an isomorphism between the quotient orders on the grid
$\mathbb N\times\omega_1$ and on $\mathbb N$. This contradicts the
[Katowice grid theorem](katowice-grid.md). $\blacksquare$
