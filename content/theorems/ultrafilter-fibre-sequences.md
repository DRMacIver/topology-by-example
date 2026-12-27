---
name: The convergent sequences of an ultrafilter extension
kind: general
concerns:
  properties: [sequential, discrete]
status: lean
lean: TopologyByExample.UltrafilterFibre.seqEquiv
---
## Statement

Let $p$ be a free ultrafilter on $\mathbb N$. For any space $X$,
the [ultrafilter extension](ultrafilter-fibre.md) $E_p(X)$ has
the same convergent sequences with the same limits as the
topological sum of $X$ and the discrete natural numbers.

## Proof

The identity from the sum is continuous. Conversely, convergence
to a natural number means eventual equality in both spaces.
For convergence to $x\in X$ it suffices to show the sequence is
eventually in $X$, since the two topologies agree there.

Otherwise take a subsequence in $\mathbb N$. Its terms must
eventually lie in each member $A$ of $p$, since $X\cup A$ is
an open neighbourhood of $x$. Freeness excludes any value
occurring infinitely often, so we can pass to an injective
subsequence. Its even and odd terms have disjoint ranges.
At least one range is outside $p$ and its complement belongs
to $p$, contradicting eventual membership. $\blacksquare$
