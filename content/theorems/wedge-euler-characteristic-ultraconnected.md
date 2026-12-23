---
name: Euler characteristics of wedges with an ultraconnected summand
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.ultraconnected, ~arg1.euler-characteristic-zero, result.euler-characteristic-zero]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.ultraconnected, ~result.euler-characteristic-zero, arg1.euler-characteristic-zero]
exchange: true
status: lean
lean: TopologyByExample.ClosedPointWedge.eulerCharacteristicZeroSpace_iff
lean_proof: >-
  ⟨fun a b h k ↦ by
    let := a; let := b; let := h
    exact (TopologyByExample.ClosedPointWedge.eulerCharacteristicZeroSpace_iff (X := X) (Y := Y)).mpr k,
  fun a b h k ↦ by
    let := a; let := b; let := h
    exact (TopologyByExample.ClosedPointWedge.eulerCharacteristicZeroSpace_iff (X := X) (Y := Y)).mp k⟩
---
## Statement

Let $X$ and $Y$ have [closed points](../properties/has-closed-point.md), with $Y$
[ultraconnected](../properties/ultraconnected.md). Then the
[closed-point wedge](../operators/wedge.md) $X\vee Y$ has
[Euler characteristic zero](../properties/euler-characteristic-zero.md) if and only if $X$ does.

The same holds with the two summands exchanged.

## Proof

Let $y_0$ be the basepoint of $Y$. Every nonempty closed subset of $Y$ meets $\{y_0\}$, so $Y$ is the only
neighbourhood of $y_0$. Define $H\colon (X\vee Y)\times[0,1]\to X\vee Y$ to be the identity at times
$t<1$, and at time $1$ the retraction onto $X$ which collapses $Y$ to the glued point.

To see that $H$ is continuous, let $U\subseteq X\vee Y$ be open. If $U$ contains the glued point, then
$Y\subseteq U$, and $H^{-1}(U)=U\times[0,1]$. Otherwise $U\cap Y$ is an open subset of $Y$ missing
$y_0$, and $H^{-1}(U)$ is the union of $(U\cap X)\times[0,1]$ and $(U\cap Y)\times[0,1)$, both open.

So $X$ is a deformation retract of $X\vee Y$. The two spaces have
isomorphic rational homology, so one has Euler characteristic zero exactly when the other does.

Exchanging the two summands changes the wedge sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
