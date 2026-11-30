/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Metrizable.Basic
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PlankNotNormal
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct

/-!
# The product of the Franklin–Rajagopalan space with its one-point compactification

Let `FR` be the Franklin–Rajagopalan space and `FR⁺ = OnePoint FR` its one-point
compactification. The product `FR × FR⁺` is a separable, sequentially compact (so countably
compact), weakly locally compact, completely regular Hausdorff space that is **not normal**, in
ZFC.

*Non-normality.* This is the plank argument
(`TopologyByExample.not_normalSpace_prod_of_forall_exists_tendsto`) with `e : FR → FR⁺` the
inclusion and `y = ∞`: the graph of the inclusion (the diagonal) and `FR × {∞}` cannot be
separated. A neighbourhood of `∞` contains the complement of a compact set
of `FR`, and a compact set of `FR` has its indices bounded (the indices form a closed copy of
the well order `𝔱`, and a compact set of a well order is bounded). So given neighbourhoods `N x`
of `∞`, a strictly increasing sequence of indices `c n` can be chosen with `c (n + 1)` in
`N (c n)`; it converges to its supremum.

*The other values.* Both factors are separable, Hausdorff, completely regular, Urysohn, weakly
locally compact and sequentially compact. For `FR⁺` this needs that the one-point
compactification of a sequentially compact space is sequentially compact
(`TopologyByExample.seqCompactSpace_onePoint`: a sequence either is infinitely often `∞` or has a
subsequence in `X`). A product of two sequentially compact spaces is sequentially compact
(`TopologyByExample.instSeqCompactSpaceProd`). The product is not compact, since `FR` is not;
being countably compact, it is then not Lindelöf, so not σ-compact nor second countable. It is not
first countable, in ZFC (whatever `𝔱` is): if `∞` had a countable neighbourhood basis in `FR⁺`,
then `FR` would be σ-compact
(`TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty`), hence Lindelöf,
hence compact. Not being normal, it is neither completely nor perfectly normal, nor metrizable.

## Main statements

* `TopologyByExample.FranklinRajagopalan.not_normalSpace_prod_onePoint`: `FR × FR⁺` is not
  normal.
* `TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_onePoint`: `FR⁺` is not first
  countable.
* The general facts used, `TopologyByExample.seqCompactSpace_onePoint`,
  `TopologyByExample.sigmaCompactSpace_of_isCountablyGenerated_nhds_infty`
  (`TopologyByExample.Operators.OnePoint`) and `TopologyByExample.instSeqCompactSpaceProd`
  (`TopologyByExample.Theorems.SeqCompactProduct`), and the facts about `FR` itself,
  `TopologyByExample.FranklinRajagopalan.exists_forall_le_of_isCompact` (a compact set of `FR` has
  its indices bounded) and `TopologyByExample.FranklinRajagopalan.not_sigmaCompactSpace`
  (`TopologyByExample.Spaces.FranklinRajagopalan`), are in other files.
* The values of `FR × FR⁺` on the other properties, in the namespace
  `TopologyByExample.FranklinRajagopalan` (`not_compactSpace_prod_onePoint`,
  `not_lindelofSpace_prod_onePoint`, `not_firstCountableTopology_prod_onePoint`, ...).

## Tags

Franklin–Rajagopalan space, one-point compactification, product, normal space, plank

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

namespace FranklinRajagopalan

/-! ### The one-point compactification -/

/-- **The one-point compactification of the Franklin–Rajagopalan space is not first countable**,
whatever the tower number: a countable neighbourhood basis at `∞` would make the space
σ-compact. -/
theorem not_firstCountableTopology_onePoint :
    ¬FirstCountableTopology (OnePoint FranklinRajagopalan) := fun _ ↦
  not_sigmaCompactSpace sigmaCompactSpace_of_isCountablyGenerated_nhds_infty

/-- The one-point compactification of the Franklin–Rajagopalan space is compact. -/
example : CompactSpace (OnePoint FranklinRajagopalan) := inferInstance

/-- The one-point compactification of the Franklin–Rajagopalan space is Hausdorff. -/
example : T2Space (OnePoint FranklinRajagopalan) := inferInstance

/-- The one-point compactification of the Franklin–Rajagopalan space is separable. -/
example : SeparableSpace (OnePoint FranklinRajagopalan) := inferInstance

/-- The one-point compactification of the Franklin–Rajagopalan space is sequentially compact. -/
example : SeqCompactSpace (OnePoint FranklinRajagopalan) := inferInstance

/-! ### Non-normality of the product -/

/-- **`FR × FR⁺` is not normal.** The diagonal `{(x, x)}` and `FR × {∞}` are disjoint closed
sets without disjoint neighbourhoods: given neighbourhoods `N x` of `∞`, choose a strictly
increasing sequence of indices `c n` with `c (n + 1) ∈ N (c n)` (each `N x` contains all indices
above a bound, since a compact set has bounded indices); it converges to an index. -/
theorem not_normalSpace_prod_onePoint :
    ¬NormalSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := by
  refine not_normalSpace_prod_of_forall_exists_tendsto continuous_coe (y := ∞)
    (fun x ↦ OnePoint.coe_ne_infty x) fun N hN ↦ ?_
  have hb (x : FranklinRajagopalan) : ∃ α, ∀ j, α < j → ((index j : FranklinRajagopalan) :
      OnePoint FranklinRajagopalan) ∈ N x := by
    obtain ⟨K, ⟨-, hK⟩, hKN⟩ := hasBasis_nhds_infty.mem_iff.1 (hN x)
    obtain ⟨α, hα⟩ := exists_forall_le_of_isCompact hK
    exact ⟨α, fun j hj ↦ hKN (Or.inl ⟨index j, fun h ↦ (hα j h).not_gt hj, rfl⟩)⟩
  choose b hb using hb
  choose f hf using fun i : Index ↦ exists_gt (max i (b (index i)))
  obtain ⟨i₀⟩ := (inferInstance : Nonempty Index)
  let c : ℕ → Index := fun n ↦ Nat.rec i₀ (fun _ d ↦ f d) n
  have hsucc (n : ℕ) : c (n + 1) = f (c n) := rfl
  have hc : StrictMono c := strictMono_nat_of_lt_succ fun n ↦
    (le_max_left _ _).trans_lt (hsucc n ▸ hf (c n))
  obtain ⟨s, -, hs⟩ := exists_tendsto_of_strictMono hc
  refine ⟨fun n ↦ index (c n), index s, hs, fun n ↦ ?_⟩
  simp only [hsucc]
  exact hb _ _ ((le_max_right _ _).trans_lt (hf (c n)))

/-! ### The other values of the product -/

/-- `FR × FR⁺` is Hausdorff. -/
theorem t2Space_prod_onePoint : T2Space (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is Urysohn. -/
theorem t25Space_prod_onePoint :
    T25Space (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is completely regular. -/
theorem completelyRegularSpace_prod_onePoint :
    CompletelyRegularSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is separable. -/
theorem separableSpace_prod_onePoint :
    SeparableSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is sequentially compact. -/
theorem seqCompactSpace_prod_onePoint :
    SeqCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is countably compact. -/
theorem countablyCompactSpace_prod_onePoint :
    CountablyCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is weakly locally compact. -/
theorem weaklyLocallyCompactSpace_prod_onePoint :
    WeaklyLocallyCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

/-- `FR × FR⁺` is not compact, since its continuous image `FR` is not. -/
theorem not_compactSpace_prod_onePoint :
    ¬CompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun h ↦
  not_compactSpace (compactSpace_prod_iff.1 h).1

/-- `FR × FR⁺` is not Lindelöf: it is countably compact and not compact. -/
theorem not_lindelofSpace_prod_onePoint :
    ¬LindelofSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_compactSpace_prod_onePoint LindelofSpace.compactSpace

/-- `FR × FR⁺` is not σ-compact. -/
theorem not_sigmaCompactSpace_prod_onePoint :
    ¬SigmaCompactSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_lindelofSpace_prod_onePoint inferInstance

/-- `FR × FR⁺` is not first countable, since its factor `FR⁺` is not. -/
theorem not_firstCountableTopology_prod_onePoint :
    ¬FirstCountableTopology (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_firstCountableTopology_onePoint (isEmbedding_prodMkRight (nat 0)).firstCountableTopology

/-- `FR × FR⁺` is not second countable. -/
theorem not_secondCountableTopology_prod_onePoint :
    ¬SecondCountableTopology (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_firstCountableTopology_prod_onePoint inferInstance

/-- `FR × FR⁺` is not metrizable. -/
theorem not_metrizableSpace_prod_onePoint :
    ¬MetrizableSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_normalSpace_prod_onePoint inferInstance

/-- `FR × FR⁺` is not completely normal. -/
theorem not_completelyNormalSpace_prod_onePoint :
    ¬CompletelyNormalSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun _ ↦
  not_normalSpace_prod_onePoint inferInstance

/-- `FR × FR⁺` is not perfectly normal. -/
theorem not_perfectlyNormalSpace_prod_onePoint :
    ¬PerfectlyNormalSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) := fun h ↦
  not_normalSpace_prod_onePoint h.toNormalSpace

end FranklinRajagopalan

end TopologyByExample

namespace TopologyByExample

open Set Filter Topology TopologicalSpace Order
open scoped TopologyByExample

namespace FranklinRajagopalan

/-- **The product of the Franklin–Rajagopalan space with its one-point compactification is
scattered**, as a product of two scattered spaces. -/
theorem scatteredSpace_prod_onePoint :
    ScatteredSpace (FranklinRajagopalan × OnePoint FranklinRajagopalan) :=
  inferInstance

end FranklinRajagopalan

end TopologyByExample
