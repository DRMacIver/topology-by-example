---
name: Infinitely many independent copies in a space with Noetherian homology
kind: general
concerns:
  properties: [finitely-generated-homology, trivial-first-homology, acyclic]
status: lean
lean: TopologyByExample.IndependentRetracts.positive
---
## Statement

Let $J$ be infinite. Suppose there are continuous maps $i_j:A\to Y$
and $p_j:Y\to A$ for $j\in J$ such that $p_j i_j$ is homotopic to
the identity on $A$ and $p_j i_k$ is homotopic to a constant whenever
$j\ne k$. Fix a commutative ring $R$ and a positive integer $n$.

If every submodule of $H_n(Y;R)$ is finitely generated, then $H_n(A;R)=0$.

## Proof

By the [finiteness theorem for independent retracts](noetherian-homology-retracts.md),
only finitely many indices can give nonzero homology in degree $n$.
Every index gives the same module $H_n(A;R)$, so it must be zero.
$\blacksquare$
