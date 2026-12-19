---
name: The Katowice theorem for discrete spaces
kind: general
concerns:
  operators: [discrete-remainder]
  spaces: [stone-cech-remainder, omega-one-remainder]
  properties: [compact, zero-dimensional, t2]
status: lean
lean: PaperOmegaStar.katowice_general
references:
- source: rodrigues-katowice
  locator: Accompanying proof, the general cardinality theorem
---
## Statement

For infinite discrete spaces $X$ and $Y$, the
[Stone–Čech remainders](../operators/discrete-remainder.md)
$X^*=\beta X\setminus X$ and $Y^*=\beta Y\setminus Y$ are
homeomorphic if and only if $|X|=|Y|$.

## Proof

*Equal cardinalities give homeomorphic remainders.* A bijection
$X\to Y$ [induces a homeomorphism](discrete-remainder-injection.md)
of the free ultrafilter spaces, since the range is all of $Y$.

*Homeomorphic remainders give equal cardinalities.* Inverse image
under a homeomorphism gives an order isomorphism on the clopen sets.
These [clopen orders](discrete-remainder-clopen-order.md) are the
orders of subsets of the underlying sets modulo finite sets.
Since both sets are infinite,
[their cardinalities agree](katowice-orders.md). $\blacksquare$
