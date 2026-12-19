---
name: Products with compact labels over the rational sheets
kind: transfer
operator: sheet-lipham-port-product
axioms: [vidnyanszky-coanalytic-induction]
conditions: [arg1.nonempty]
clauses:
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.nondegenerate]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.t1]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.biconnected]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.has-dispersion-point]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.has-countable-dispersion-set]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.lindelof]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.paracompact]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.baire]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.sigma-compact]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.locally-connected]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.has-isolated-point, ~result.homogeneous, result.separable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.separable, arg1.separable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.first-countable, arg1.first-countable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.first-countable, result.first-countable]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.t2, arg1.t2]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.t2, result.t2]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.perfectly-normal, arg1.perfectly-normal]
  - [~arg1.compact, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.perfectly-normal, result.perfectly-normal]
status: lean
lean: TopologyByExample.LiphamPortProducts.profile
lean_proof: >-
  let P := fun (_ : CompactSpace X) (_ : T1Space X) (_ : TotallyDisconnectedSpace X)
    (_ : BaireSpace X) ↦ TopologyByExample.LiphamPortProducts.profile X a1 false
  ⟨fun a b c d ↦ (P a b c d).nt, fun a b c d ↦ (P a b c d).t1,
  fun a b c d ↦ (P a b c d).bic, fun a b c d ↦ (P a b c d).free,
  fun a b c d ↦ (P a b c d).cds, fun a b c d ↦ (P a b c d).lind,
  fun a b c d ↦ (P a b c d).para, fun a b c d h ↦ Bool.false_ne_true ((P a b c d).cat.mp h),
  fun a b c d ↦ (P a b c d).sigma, fun a b c d ↦ (P a b c d).localConn,
  fun a b c d ↦ (P a b c d).symm, fun a b c d ↦ (P a b c d).sep,
  fun a b c d ↦ ((P a b c d).first a).mp, fun a b c d ↦ ((P a b c d).first a).mpr,
  fun a b c d ↦ (P a b c d).t2.mp, fun a b c d ↦ (P a b c d).t2.mpr,
  fun a b c d ↦ (P a b c d).pn.mp, fun a b c d ↦ (P a b c d).pn.mpr⟩
---
## Statement

Assume [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md).
For a nonempty compact [totally disconnected](../properties/totally-disconnected.md)
$T_1$ [Baire](../properties/baire.md) space $X$, the
[port product of the rational sheets with $X$](../operators/sheet-lipham-port-product.md)
has the following properties.

- It is a nondegenerate $T_1$ [biconnected](../properties/biconnected.md) space with
  a [countable dispersion set](../properties/has-countable-dispersion-set.md)
  and no [dispersion point](../properties/has-dispersion-point.md).
- It is Lindelöf and paracompact. It is not Baire, $\sigma$-compact or locally connected.
- It is Hausdorff, first countable or perfectly normal exactly when $X$ has the
  corresponding property. Its separability implies separability of $X$.
- If $X$ has an isolated point and the port product is homogeneous, the port product is separable.

## Proof

Use the [proof for the Polish biconnected space](polish-lipham-port-product-properties.md)
with the [rational sheets](../spaces/rational-sheet-lipham-space/index.md) in place of the
Polish model. The common points above the marks again form a countable closed discrete
set, since projection to the Polish space is continuous and the fibre of each mark is
a singleton. Two nondegenerate connected sets
[meet in this set](../spaces/rational-sheet-lipham-space/biconnected.md), and
[no point disperses the sheets](../spaces/rational-sheet-lipham-space/has-dispersion-point.md).
Together with separability and metrizability these facts suffice for every part of
that proof except category.

For category, the projection of the port product onto the rational sheets is continuous,
open and onto. Thus a sequence of dense open sets in the sheets pulls back to dense
open sets in the port product. If their intersection upstairs were dense, its image
would be dense and contained in the intersection downstairs. But the sheets
[are not Baire](../spaces/rational-sheet-lipham-space/baire.md). $\blacksquare$
