---
name: A summand of a $k_1$-space sum is a $k_1$-space
kind: transfer
operator: sum
clauses:
  - [~result.k1-space, arg1.k1-space]
  - [~result.k1-space, arg2.k1-space]
status: lean
lean: TopologyByExample.SatX2.compactlyCoherent_left_of_sum
lean_proof: "⟨fun h ↦ @TopologyByExample.SatX2.compactlyCoherent_left_of_sum X Y _ _ h, fun h ↦ @TopologyByExample.SatX2.compactlyCoherent_right_of_sum X Y _ _ h⟩"
---
## Statement

If $X \sqcup Y$ is a [$k_1$-space](../properties/k1-space.md), then so are $X$ and $Y$.

## Proof

Let $A \subseteq X$ meet every compact subset $K$ of $X$ in a set closed in $K$. We show that the image of $A$ in $X \sqcup Y$ meets every compact subset $K'$ of the sum in a closed set; since the sum is a $k_1$-space, the image of $A$ is then closed, and so is $A$ as its preimage under the inclusion. The preimage $K$ of $K'$ in $X$ is compact, because $X$ is a closed subspace, so $A \cap K$ is closed in $K$. The set $K'_X$ of points of $K'$ lying in $X$ is clopen in $K'$ and homeomorphic to $K$ by the inclusion. Under this homeomorphism the trace of the image of $A$ on $K'_X$ corresponds to $A \cap K$, so it is closed in $K'_X$, hence in $K'$; the trace of the image of $A$ on $K'$ is this set. The argument for $Y$ is symmetric. $\blacksquare$
