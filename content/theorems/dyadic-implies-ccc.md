---
name: Dyadic spaces satisfy the countable chain condition
kind: implication
hypotheses:
- dyadic
conclusion: countable-chain-condition
status: lean
lean: TopologyByExample.CompactHausdorff.dyadic_ccc
---
## Statement

Every [dyadic](../properties/dyadic.md) space satisfies the [countable chain condition](../properties/countable-chain-condition.md).

## Proof

The countable chain condition is preserved by continuous surjections, so it suffices to prove it for any Cantor cube $\{0,1\}^\kappa$. Shrinking each open set to a basic cylinder shows that it suffices to prove every pairwise disjoint family of basic cylinders of fixed finite support size $k$ is countable, which follows by induction on $k$: fixing one cylinder $C_0$, every other cylinder must share one of the finitely many coordinates of $C_0$ and take one of two values there, reducing to a finite union of pairwise disjoint families of size $k - 1$. $\blacksquare$
