---
name: Products with compact labels over the Arens square blow-up of the Polish biconnected space
kind: transfer
operator: polish-arens-port-product
axioms: [vidnyanszky-coanalytic-induction]
conditions: [arg1.nonempty]
clauses:
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.nondegenerate]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.t1]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.biconnected]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.has-dispersion-point]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.has-countable-dispersion-set]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.lindelof]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.paracompact]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.regular]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.baire]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.sigma-compact]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.locally-connected]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.has-isolated-point, ~result.homogeneous, result.separable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.separable, arg1.separable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.first-countable, arg1.first-countable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.first-countable, result.first-countable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.t2, arg1.t2]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.t2, result.t2]
status: lean
lean: TopologyByExample.LiphamPortProducts.arensProfile
lean_proof: >-
  let P := fun (_ : CompactSpace X) (_ : T1Space X) (_ : TotallyDisconnectedSpace X)
    (_ : BaireSpace X) ↦ TopologyByExample.LiphamPortProducts.arensProfile X a1 true
  ⟨fun a b c d ↦ (P a b c d).nt, fun a b c d ↦ (P a b c d).t1,
  fun a b c d ↦ (P a b c d).bic, fun a b c d ↦ (P a b c d).free,
  fun a b c d ↦ (P a b c d).cds, fun a b c d ↦ (P a b c d).lind,
  fun a b c d ↦ (P a b c d).para, fun a b c d ↦ (P a b c d).reg, fun a b c d ↦ (P a b c d).cat.mpr rfl,
  fun a b c d ↦ (P a b c d).sigma, fun a b c d ↦ (P a b c d).localConn,
  fun a b c d ↦ (P a b c d).symm, fun a b c d ↦ (P a b c d).sep,
  fun a b c d ↦ ((P a b c d).first a).mp, fun a b c d ↦ ((P a b c d).first a).mpr,
  fun a b c d ↦ (P a b c d).t2.mp, fun a b c d ↦ (P a b c d).t2.mpr⟩
---
## Statement

Assume [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md).
Let $X$ be a nonempty compact [totally disconnected](../properties/totally-disconnected.md)
$T_1$ [Baire](../properties/baire.md) space. The
[port product over the Arens square blow-up of the Polish biconnected space](../operators/polish-arens-port-product.md)
with labels in $X$ has the following properties.

- It is a nondegenerate $T_1$ [biconnected](../properties/biconnected.md) space with
  a [countable dispersion set](../properties/has-countable-dispersion-set.md)
  and no [dispersion point](../properties/has-dispersion-point.md).
- It is Lindelöf and Baire. It fails to be regular, paracompact, $\sigma$-compact
  or locally connected.
- It is Hausdorff or first countable exactly when $X$ has the corresponding
  property. Its separability implies separability of $X$.
- If $X$ has an isolated point and the port product is homogeneous, the port product is separable.

## Proof

*The blow-up.* The [Arens square](../spaces/arens-square/index.md) is
[second countable](../spaces/arens-square/second-countable.md),
[Hausdorff](../spaces/arens-square/t2.md) and
[totally disconnected](../spaces/arens-square/totally-disconnected.md).
By the [properties of cone blow-ups](baire-lipham-cone-properties.md), the space $Y$
obtained by inserting it into the Polish space is a second countable Hausdorff Baire
space. It is biconnected, has no dispersion point and fails to be $\sigma$-compact.
The inverse images of the original marks are singletons, and the lifted marks
again form a closed discrete set, by continuity of the projection. Every fibre is
totally disconnected. Thus two nondegenerate connected subsets have nondegenerate
connected images, which [meet at a mark](../spaces/polish-biconnected-vl/biconnected.md).
The original sets meet at the corresponding lifted mark.

*The port product.* Apply the [port product argument](polish-lipham-port-product-properties.md)
with $Y$ as model. The arguments for connected subsets, first countability, Hausdorffness,
the Lindelöf property, category, separability and homogeneity require only the properties
of $Y$ just established. In particular the projection is closed by compactness of $X$.
It also rules out $\sigma$-compactness since it maps onto $Y$.

*Failure of regularity and paracompactness.* The Arens square is
[not Urysohn](../spaces/arens-square/urysohn.md), so it cannot be regular Hausdorff.
As it embeds in $Y$, the latter cannot be regular either. The Hausdorff space $Y$
therefore fails to be paracompact. For any fixed $x\in X$, the image of $Y\times\{x\}$
is closed since the quotient map is closed. Projection identifies this image with $Y$.
Thus the port product is neither regular nor
[paracompact](closed-subspace-paracompact.md). $\blacksquare$
