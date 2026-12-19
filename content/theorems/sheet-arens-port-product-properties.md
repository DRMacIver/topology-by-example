---
name: Products with compact labels over the Arens square blow-up of the rational sheets
kind: transfer
operator: sheet-arens-port-product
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
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.baire]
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
    (_ : BaireSpace X) ↦ TopologyByExample.LiphamPortProducts.arensProfile X a1 false
  ⟨fun a b c d ↦ (P a b c d).nt, fun a b c d ↦ (P a b c d).t1,
  fun a b c d ↦ (P a b c d).bic, fun a b c d ↦ (P a b c d).free,
  fun a b c d ↦ (P a b c d).cds, fun a b c d ↦ (P a b c d).lind,
  fun a b c d ↦ (P a b c d).para, fun a b c d ↦ (P a b c d).reg, fun a b c d h ↦ Bool.false_ne_true ((P a b c d).cat.mp h),
  fun a b c d ↦ (P a b c d).sigma, fun a b c d ↦ (P a b c d).localConn,
  fun a b c d ↦ (P a b c d).symm, fun a b c d ↦ (P a b c d).sep,
  fun a b c d ↦ ((P a b c d).first a).mp, fun a b c d ↦ ((P a b c d).first a).mpr,
  fun a b c d ↦ (P a b c d).t2.mp, fun a b c d ↦ (P a b c d).t2.mpr⟩
---
## Statement

Assume [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md).
Let $X$ be a nonempty compact [totally disconnected](../properties/totally-disconnected.md)
$T_1$ [Baire](../properties/baire.md) space. The
[port product over the Arens square blow-up of the rational sheets](../operators/sheet-arens-port-product.md)
with labels in $X$ has the following properties.

- It is a nondegenerate $T_1$ [biconnected](../properties/biconnected.md) space with
  a [countable dispersion set](../properties/has-countable-dispersion-set.md)
  and no [dispersion point](../properties/has-dispersion-point.md).
- It is Lindelöf. It fails to be regular, paracompact, Baire, $\sigma$-compact
  or locally connected.
- It is Hausdorff or first countable exactly when $X$ has the corresponding
  property. Its separability implies separability of $X$.
- If $X$ has an isolated point and the port product is homogeneous, the port product is separable.

## Proof

Apply the [argument for the Arens square blow-up of the Polish space](polish-arens-port-product-properties.md).
The [common marks of the sheets](../spaces/rational-sheet-lipham-space/biconnected.md)
again meet the intersection of every two nondegenerate connected subsets, so
their lifts to the blow-up do as well. The
[cone blow-up over the sheets](nonbaire-lipham-cone-properties.md) has the same properties
used in that argument, except that it fails to be Baire. The port product maps
continuously and openly onto this blow-up, so it too fails to be Baire by
the [dense open set argument](sheet-lipham-port-product-properties.md). $\blacksquare$
