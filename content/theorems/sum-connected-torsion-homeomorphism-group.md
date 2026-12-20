---
name: Torsion homeomorphism groups pass to sums with a connected summand
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
  - [~arg2.connected, ~arg1.torsion-homeomorphism-group, ~arg2.torsion-homeomorphism-group, result.torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.IndependentProjection.torsionHomeomorphismGroup_sum_iff_of_connected
lean_proof: >-
  ⟨fun hc hx hy ↦ (TopologyByExample.IndependentProjection.torsionHomeomorphismGroup_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inl hc)).mpr ⟨hx, hy⟩,
   fun hc hx hy ↦ (TopologyByExample.IndependentProjection.torsionHomeomorphismGroup_sum_iff_of_connected
    (X := X) (Y := Y) (Or.inr hc)).mpr ⟨hx, hy⟩⟩
---
## Statement

Suppose that $X$ and $Y$ have
[torsion homeomorphism groups](../properties/torsion-homeomorphism-group.md)
and at least one is [connected](../properties/connected.md). Then the
[sum](../operators/sum.md) $X\sqcup Y$ has a torsion homeomorphism group.

## Proof

Assume that $X$ is connected. By the [return criterion](sum-torsion-returns.md)
it suffices to show that every self-homeomorphism $h$ of the sum has a
positive power preserving $X$.

Fix $h$ and suppose no positive power of $h$ preserves $X$.
Then $X$ is nonempty, and every $h^n(X)$ for
$n>0$ lies in $Y$, since intersecting connected clopen sets coincide.
Choose $x\in X$. By [correcting the moves between summands](sum-connected-correction.md)
there is a self-homeomorphism $g$ of $Y$ agreeing with $h$ at every
$h^n(x)$ for $n>0$. Taking $m>0$ with $g^m=1$ gives
$$
h^{m+1}(x)=g^m(h(x))=h(x).
$$
Hence $h^m(x)=x$, contradicting $h^m(X)\subseteq Y$. $\blacksquare$
