---
name: Products with hereditarily Lindelöf labels over the rational sheets
kind: transfer
operator: sheet-lipham-port-product
axioms: [vidnyanszky-coanalytic-induction]
conditions: [arg1.nonempty]
clauses:
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.nondegenerate]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.t1]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.biconnected]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.has-dispersion-point]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.has-countable-dispersion-set]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.lindelof]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, result.perfectly-normal]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.baire]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.sigma-compact]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.locally-connected]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~arg1.has-isolated-point, ~result.homogeneous, result.separable]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.separable, arg1.separable]
  - [~arg1.hereditarily-lindelof, ~arg1.regular, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.baire, ~result.first-countable, arg1.countably-compact]
status: lean
lean: TopologyByExample.LiphamPortProducts.lindelofProfile
lean_proof: >-
  let P := fun (_ : HereditarilyLindelofSpace X) (_ : RegularSpace X) (_ : T1Space X) (_ : TotallyDisconnectedSpace X)
    (_ : BaireSpace X) ↦ TopologyByExample.LiphamPortProducts.lindelofProfile X a1 false
  ⟨fun a b c d e ↦ (P a b c d e).nt, fun a b c d e ↦ (P a b c d e).t1,
  fun a b c d e ↦ (P a b c d e).bic, fun a b c d e ↦ (P a b c d e).free,
  fun a b c d e ↦ (P a b c d e).cds, fun a b c d e ↦ (P a b c d e).lind,
  fun a b c d e ↦ (P a b c d e).perfect, fun a b c d e h ↦ Bool.false_ne_true ((P a b c d e).cat.mp h),
  fun a b c d e ↦ (P a b c d e).sigma, fun a b c d e ↦ (P a b c d e).localConn,
  fun a b c d e ↦ (P a b c d e).symm, fun a b c d e ↦ (P a b c d e).sep,
  fun a b c d e ↦ (P a b c d e).countablyCompact⟩
---
## Statement

Assume [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md).
Let $X$ be a nonempty [hereditarily Lindelöf](../properties/hereditarily-lindelof.md),
regular, totally disconnected $T_1$ Baire space. The
[port product of the rational sheets with $X$](../operators/sheet-lipham-port-product.md)
is a nondegenerate, biconnected $T_1$ space with no dispersion point and
a countable dispersion set. It is perfectly normal and Lindelöf, and
is neither Baire, $\sigma$-compact nor locally connected.

Separability of the port product implies separability of $X$. If $X$ has an
isolated point and the port product is homogeneous, the port product is
separable. First countability of the port product implies
[countable compactness](../properties/countably-compact.md) of $X$.

## Proof

Use the [rational sheets](../spaces/rational-sheet-lipham-space/index.md)
in place of the Polish space in the
[proof for hereditarily Lindelöf labels](polish-lipham-port-product-hereditarily-lindelof.md).
They are again second countable and metrizable without isolated points,
with the same intersection property at the marks. The connectedness,
covering, separation and symmetry arguments therefore carry over, as does
the sequence argument at a mark. For category, projection onto the sheets
is a continuous open surjection, as in the
[compact case](sheet-lipham-port-product-properties.md). If the port
product were Baire then so would be the rational sheets, a contradiction.
$\blacksquare$
