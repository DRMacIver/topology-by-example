/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LuzinBooleanBaire
public import TopologyByExample.Spaces.LuzinBooleanTests
public import TopologyByExample.Theorems.LuzinBooleanCompleteness
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# A nonseparable Baire Luzin group under CH

The group has cardinality aleph one and countable closures of countable
subsets. Its generators have zero as a closure point, while every countable
set of generators lies in a clopen set missing zero.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open Cardinal

variable (h : continuum.{0} = ℵ₁)

/-- The chosen schedule of cylinder requirements. -/
noncomputable def schedule := (exists_generators h).choose

/-- The rows of the chosen matrix. -/
noncomputable def rows := (exists_generators h).choose_spec.choose

/-- The Luzin Boolean group with its subspace topology. -/
abbrev Space := Group (rows h)

/-- Every code recurs arbitrarily late. -/
theorem repeats : Repeats (schedule h) := (exists_generators h).choose_spec.choose_spec.1

/-- The triangular constraints on the chosen matrix. -/
theorem fits : Fits (schedule h) (rows h) := (exists_generators h).choose_spec.choose_spec.2.1

/-- The extra section requirements on the chosen matrix. -/
theorem goodSections : GoodSections (rows h) := (exists_generators h).choose_spec.choose_spec.2.2

/-- Every assignment on countably many generators occurs as a column. -/
theorem allTests : AllTests (rows h) := (fits h).allTests (repeats h)

/-- The group is dense in its ambient cube and is a Luzin subset of it. -/
theorem dense_luzin : Dense (subgroup (rows h) : Set Cube) ∧
    IsLuzinSet (subgroup (rows h) : Set Cube) :=
  ⟨(fits h).dense (repeats h), (fits h).isLuzinSet (repeats h)⟩

/-- The group has cardinality aleph one. -/
theorem cardinality : #(Space h) = ℵ₁ := (allTests h).cardinality

/-- The group is infinite. -/
theorem infinite : Infinite (Space h) := by
  have : Uncountable (Space h) := (uncountable_iff_not_countable _).mpr
    (dense_luzin h).2.not_countable_type
  infer_instance

/-- The group has more than one point. -/
theorem nontrivial : Nontrivial (Space h) := by
  have := infinite h
  infer_instance

/-- The group operations are continuous in the subspace topology. -/
theorem group : AdmitsTopologicalGroupStructure (Space h) :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- Sequences can converge only by being eventually constant. -/
theorem sequentiallyDiscrete : SequentiallyDiscreteSpace (Space h) :=
  (allTests h).sequentiallyDiscrete

/-- The closure of a countable set is countable. -/
theorem countable_closure (A : Set (Space h)) (ha : A.Countable) : (closure A).Countable :=
  (allTests h).countable_closure ha

/-- No countable subset is dense. -/
theorem not_separable : ¬ SeparableSpace (Space h) := by
  intro hs
  obtain ⟨A, hc, hd⟩ := exists_countable_dense (Space h)
  have hu := countable_closure h A hc
  rw [hd.closure_eq] at hu
  exact (dense_luzin h).2.not_countable_type (countable_univ_iff.mp hu)

/-- Every nonempty open subset is uncountable. -/
theorem uncountable_open (U : Set (Space h)) (hu : IsOpen U) (hn : U.Nonempty) :
    ¬ U.Countable := (fits h).uncountable_open (repeats h) hu hn

/-- In particular, there are no isolated points. -/
theorem no_isolated : ¬ HasIsolatedPoint (Space h) := by
  rintro ⟨⟨x, hx⟩⟩
  exact uncountable_open h {x} hx (singleton_nonempty _) (countable_singleton _)

/-- Meagre subsets are countable, whereas nonempty open sets are not. -/
theorem baire : BaireSpace (Space h) := by
  refine baireSpace_iff_interior_iUnion_eq_empty.mpr fun f _ hn ↦ ?_
  have hc : (⋃ n, f n).Countable := (dense_luzin h).2.countable_of_isMeagre
    (isMeagre_iUnion fun n ↦ (hn n).isMeagre)
  exact not_nonempty_iff_eq_empty.mp fun he ↦
    uncountable_open h _ isOpen_interior he (hc.mono interior_subset)

/-- Baireness also holds in each finite power. -/
theorem baire_powers (n : ℕ) : BaireSpace (Fin n → Space h) :=
  (goodSections h).baire (fits h) (repeats h) n

/-- Some closed countable subspace is not Baire. -/
theorem not_completely_baire : ¬ CompletelyBaire (Space h) := by
  have := infinite h
  exact not_completelyBaire (subgroup (rows h)).subtype IsEmbedding.subtypeVal
    (countable_closure h)

/-- The origin is in the closure of all rows but of no countable subset of the rows. -/
theorem not_countablyTight : ¬ CountablyTightSpace (Space h) := by
  let f (i : OmegaOne) : Space h := ⟨rows h i, row_mem _ i⟩
  have hf : Function.Injective f := (allTests h).row_injective
  have hx : (0 : Space h) ∈ closure (range f) := by
    refine mem_closure_iff.mpr fun U hu hzero ↦ ?_
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨i, -, hi⟩ := (fits h).cofinal_hit (repeats h) hv ⟨_, hzero⟩ ⊥
    exact ⟨f i, hi, mem_range_self i⟩
  intro ht
  obtain ⟨A, ha, hc, hm⟩ := ht.out _ _ hx
  obtain ⟨i, hi⟩ := allTests h _ (hc.preimage hf) (fun _ ↦ 1)
  let B := {x : Space h | x.val i = 1}
  have hb : IsClosed B :=
    isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have hs : A ⊆ B := by
    intro x hxa
    obtain ⟨j, rfl⟩ := ha hxa
    exact hi j hxa
  exact (by decide : (0 : ZMod 2) ≠ 1) (closure_minimal hs hb hm)

end TopologyByExample.LuzinBoolean
