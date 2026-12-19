---
name: Homeomorphism types of nonempty clopens in discrete remainders
kind: general
concerns:
  operators: [discrete-remainder]
  properties: [compact, zero-dimensional, t2]
status: lean
lean: TopologyByExample.DiscreteRemainder.patch_homeomorphic_iff
---
## Statement

Let $A\subseteq X$ and $B\subseteq Y$ be infinite. In the
[discrete remainders](../operators/discrete-remainder.md) put
$A^*=\{p\in X^*:A\in p\}$ and $B^*=\{q\in Y^*:B\in q\}$.
These clopens are homeomorphic if and only if $|A|=|B|$.

## Proof

*Equal sizes give homeomorphic clopens.* The inclusions of $A$ and
$B$ [identify their remainders](discrete-remainder-injection.md)
with the two clopens. A bijection from $A$ to $B$ induces a
homeomorphism of these remainders.

*Homeomorphic clopens give equal sizes.* Under the same identifications,
a homeomorphism of the two clopens gives one of the remainders of
the infinite discrete spaces $A$ and $B$. Apply the
[Katowice theorem](katowice-cardinality.md). $\blacksquare$
