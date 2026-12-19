---
name: Cone blow-ups of non-Baire Lipham spaces under coanalytic induction
kind: transfer
operator: nonbaire-lipham-cone
axioms: [vidnyanszky-coanalytic-induction]
clauses:
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.nondegenerate]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.t1]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.biconnected]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.has-dispersion-point]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.has-countable-dispersion-set]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, result.separable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.baire]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.sigma-compact]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.locally-connected]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.homogeneous, arg1.locally-metrizable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.t2, arg1.t2]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.t2, result.t2]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.regular, arg1.regular]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.regular, result.regular]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.completely-regular, arg1.completely-regular]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.completely-regular, result.completely-regular]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.normal, arg1.normal]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.normal, result.normal]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.perfectly-normal, arg1.perfectly-normal]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.perfectly-normal, result.perfectly-normal]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.first-countable, arg1.first-countable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.first-countable, result.first-countable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.second-countable, arg1.second-countable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.second-countable, result.second-countable]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.lindelof, arg1.lindelof]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.lindelof, result.lindelof]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~result.paracompact, arg1.paracompact]
  - [~arg1.nondegenerate, ~arg1.separable, ~arg1.t1, ~arg1.totally-disconnected, ~arg1.compact, result.paracompact]
status: lean
lean: TopologyByExample.LiphamCategoryCones.properties
lean_proof: >-
  let P := fun (_ : Nontrivial X) (_ : TopologicalSpace.SeparableSpace X)
    (_ : T1Space X) (_ : TotallyDisconnectedSpace X) ↦
    TopologyByExample.LiphamCategoryCones.properties X
      (TopologyByExample.LiphamCategoryCones.models a1 false)
  ⟨fun a b c d ↦ (P a b c d).nt, fun a b c d ↦ (P a b c d).t1,
  fun a b c d ↦ (P a b c d).bic, fun a b c d ↦ (P a b c d).free,
  fun a b c d ↦ (P a b c d).disp, fun a b c d ↦ (P a b c d).sep,
  fun a b c d ↦ fun h ↦ Bool.false_ne_true ((P a b c d).category.mp h),
  fun a b c d ↦ (P a b c d).sigma, fun a b c d ↦ (P a b c d).localConn,
  fun a b c d ↦ (P a b c d).symm,
  fun a b c d ↦ (P a b c d).t2.mp, fun a b c d ↦ (P a b c d).t2.mpr,
  fun a b c d ↦ (P a b c d).reg.mp, fun a b c d ↦ (P a b c d).reg.mpr,
  fun a b c d ↦ (P a b c d).creg.mp, fun a b c d ↦ (P a b c d).creg.mpr,
  fun a b c d ↦ (P a b c d).normal.mp, fun a b c d ↦ (P a b c d).normal.mpr,
  fun a b c d ↦ (P a b c d).perfect.mp, fun a b c d ↦ (P a b c d).perfect.mpr,
  fun a b c d ↦ (P a b c d).first.mp, fun a b c d ↦ (P a b c d).first.mpr,
  fun a b c d ↦ (P a b c d).second.mp, fun a b c d ↦ (P a b c d).second.mpr,
  fun a b c d ↦ (P a b c d).lind.mp, fun a b c d ↦ (P a b c d).lind.mpr,
  fun a b c d ↦ (P a b c d).para, fun a b c d ↦ (P a b c d).compact⟩
---
## Statement

For every nondegenerate separable totally disconnected $T_1$ space $X$,
under [Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md),
the [non-Baire cone blow-up](../operators/nonbaire-lipham-cone.md) with fibre
$X$ has the following properties.

- It is a nondegenerate separable $T_1$ [biconnected](../properties/biconnected.md)
  space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
  and no [dispersion point](../properties/has-dispersion-point.md).
- It fails to be Baire, $\sigma$-compact or locally connected.
- It is Hausdorff, regular, completely regular, normal, perfectly normal,
  first countable, second countable or Lindelöf exactly when $X$ has the corresponding property.
- Paracompactness passes from the blow-up to $X$. If $X$ is compact the blow-up is paracompact.
  Homogeneity of the blow-up implies [local metrizability](../properties/locally-metrizable.md) of $X$.

## Proof

Take the [rational sheets](../spaces/rational-sheet-lipham-space/index.md)
over the Polish biconnected space as $M$. The positive part is
[open and meagre](../spaces/rational-sheet-lipham-space/baire.md).
The common marks have the required
[intersection property](../spaces/rational-sheet-lipham-space/biconnected.md).
Removing finitely many points from the union of sheets leaves each sheet
connected, since [finite deletions preserve connectedness](../spaces/polish-biconnected-vl/biconnected.md)
in the original space. The remaining sheets still share infinitely many marks.

The [cone argument](baire-lipham-cone-properties.md) applies to this model
as well. In particular, the graph is homeomorphic to a dense open subspace
of $M$ and is dense and open in the blow-up. The failure of the Baire
property passes first to this graph and then to the blow-up. $\blacksquare$
