/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaProduct
public import TopologyByExample.OpenProblems.Solutions.CountableSupport.FiniteDiscreteProps
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Realcompact
public import Mathlib.Topology.Instances.ZMod

/-!
# A countably compact group that is not realcompact

`Space` is the Σ-product of copies of the two-element discrete group over the index type
`Set (Set ℝ) ⊕ ℕ`: the functions to the two-element group that are trivial off a countable set of
coordinates, as a subspace of the product. It is a Hausdorff topological group.

The index type has more than `2 ^ 𝔠` elements, so the weight of `Space` exceeds `𝔠`, and its
summand `ℕ` splits off a copy of the Cantor group, which is used for the failure of complete
normality.

`Space` is normal, sequentially compact, countably compact, Fréchet–Urysohn, countably tight and
totally separated. It is not Lindelöf. A realcompact pseudocompact space is compact, and so is a
countably compact paracompact or metacompact space, so `Space` is not realcompact, paracompact or
metacompact. It is not separable, weakly locally compact, first countable, perfectly normal or
completely normal, and has no basis of cardinality at most `𝔠`.

The general statements are in `CountableSupport.Basic`, `CountableSupport.FiniteDiscrete`,
`CountableSupport.FiniteDiscreteProps` and `SigmaGroup.SigmaProduct`. These are standard facts about
Σ-products.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.CountableSupport
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaFacts

/-- The two-element discrete group. -/
abbrev Two := Multiplicative (ZMod 2)

instance : Nontrivial Two := inferInstanceAs (Nontrivial (ZMod 2))

/-- The index type: more than `2 ^ 𝔠` coordinates, with a countably infinite block split off. -/
abbrev Index : Type := Set (Set ℝ) ⊕ ℕ

/-- The Σ-product of copies of the two-element group over `Index`. -/
abbrev Space : Type := sigmaProduct Index Two

/-- The first block of coordinates is uncountable. -/
theorem not_countable_block : ¬ Countable (Set (Set ℝ)) := fun _ =>
  have : Countable (Set ℝ) := (singleton_injective (α := Set ℝ)).countable
  have : Countable ℝ := (singleton_injective (α := ℝ)).countable
  Cardinal.not_countable_real (countable_univ_iff.2 this)

/-- The index type is uncountable. -/
theorem not_countable_index : ¬ Countable Index := fun _ =>
  not_countable_block (Sum.inl_injective (α := Set (Set ℝ)) (β := ℕ)).countable

/-- The index type has more than `2 ^ 𝔠` elements. -/
theorem two_power_continuum_lt_mk_index : 2 ^ 𝔠 < #Index :=
  calc (2 : Cardinal) ^ 𝔠 < 2 ^ (2 : Cardinal) ^ 𝔠 := Cardinal.cantor _
    _ = #(Set (Set ℝ)) := by rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]
    _ ≤ #Index := Cardinal.mk_le_of_injective Sum.inl_injective

/-- `Space` is a topological group. -/
theorem has_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Space :=
  ⟨⟨inferInstance, inferInstance⟩⟩

/-- `Space` is Hausdorff. -/
theorem has_t2 : T2Space Space :=
  inferInstance

/-- `Space` is normal. -/
theorem has_normal : NormalSpace Space :=
  inferInstance

/-- `Space` is countably compact. -/
theorem has_countablyCompact : CountablyCompactSpace Space :=
  inferInstance

/-- `Space` is sequentially compact. -/
theorem has_sequentiallyCompact : SeqCompactSpace Space :=
  inferInstance

/-- `Space` has countable tightness. -/
theorem has_countableTightness : CountablyTightSpace Space :=
  inferInstance

/-- `Space` is totally separated. -/
theorem has_totallySeparated : TotallySeparatedSpace Space :=
  inferInstance

/-- `Space` is not Lindelöf. -/
theorem no_lindelof : ¬(LindelofSpace Space) :=
  not_lindelofSpace not_countable_index

/-- `Space` is not compact. -/
theorem no_compact : ¬(CompactSpace Space) := fun _ =>
  no_lindelof inferInstance

/-- `Space` is not realcompact: it is pseudocompact and not compact. -/
theorem no_realcompact : ¬(RealcompactSpace Space) := fun _ =>
  no_compact RealcompactSpace.compactSpace

/-- `Space` is not separable. -/
theorem no_separable : ¬(SeparableSpace Space) :=
  not_separableSpace not_countable_index

/-- `Space` is not weakly locally compact. -/
theorem no_weaklyLocallyCompact : ¬(WeaklyLocallyCompactSpace Space) :=
  not_weaklyLocallyCompactSpace not_countable_index

/-- `Space` has no basis of cardinality at most `𝔠`. -/
theorem no_weightAtMostC : ¬(WeightAtMostContinuum Space) :=
  not_weightAtMostContinuum two_power_continuum_lt_mk_index

/-- `Space` is Fréchet–Urysohn. -/
theorem has_frechetUrysohn : FrechetUrysohnSpace Space :=
  inferInstance

/-- `Space` is not completely normal. -/
theorem no_completelyNormal : ¬(CompletelyNormalSpace Space) :=
  not_completelyNormalSpace_sum not_countable_block

/-- `Space` is not first countable. -/
theorem no_firstCountable : ¬(FirstCountableTopology Space) :=
  not_firstCountableTopology not_countable_index

/-- `Space` is not perfectly normal. -/
theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Space) :=
  not_perfectlyNormalSpace not_countable_index

/-- `Space` is not metacompact: it is countably compact and not compact. -/
theorem no_metacompact : ¬(MetacompactSpace Space) := fun _ =>
  no_compact compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- `Space` is not paracompact: it is countably compact and not compact. -/
theorem no_paracompact : ¬(ParacompactSpace Space) := fun _ =>
  no_compact compactSpace_of_paracompactSpace_of_countablyCompactSpace

end TopologyByExample.OpenProblems.Solutions.SigmaGroup.SigmaFacts
