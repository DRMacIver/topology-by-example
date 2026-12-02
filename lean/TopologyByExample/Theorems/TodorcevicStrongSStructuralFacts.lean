/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSRealRefinement
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CountableExtent
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Submetrizable

/-!
# Structural properties of the recursive strong S-space

The ordinal carrier is uncountable and every point has a countable open
neighbourhood, so the space is not Lindelöf. Its left-separated recursive
basis makes it scattered. For an unbounded scale, continuity of its Baire
code rules out pseudocompactness. The finite-power results give hereditary
separability, countable extent and perfect normality in dimension one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TodorcevicStrongS.Space

variable (u g : OmegaOne → ℕ → ℕ)

/-- The construction retains exactly the ordinal carrier of cardinality aleph one. -/
theorem cardinality : Cardinal.mk (Space u g) = Cardinal.aleph 1 :=
  OrdinalCardinalities.omegaOne

instance : Uncountable (Space u g) := inferInstanceAs (Uncountable OmegaOne)

instance : Nonempty (Space u g) := ⟨(⊥ : OmegaOne)⟩

/-- The countable open neighbourhood cover has no countable subcover. -/
theorem not_lindelofSpace : ¬LindelofSpace (Space u g) := by
  intro h
  choose U hUc hUo hU using exists_countable_open_nhds u g
  obtain ⟨D, hDc, hD⟩ := LindelofSpace.elim_nhds_subcover U fun x ↦ (hUo x).mem_nhds (hU x)
  have hc : (⋃ x ∈ D, U x).Countable := hDc.biUnion fun x _ ↦ hUc x
  rw [hD, countable_univ_iff] at hc
  exact not_countable hc

/-- The least point of every nonempty subset is isolated within it. -/
theorem scatteredSpace : ScatteredSpace (Space u g) := by
  apply scatteredSpace_iff_exists_isolated.2
  intro S hS
  obtain ⟨a, ha, hmin⟩ :=
    (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).has_min S hS
  refine ⟨a, ha, basic u g a 0, (isOpen_basic u g a 0).mem_nhds (self_mem_basicSet u g a 0), ?_⟩
  intro x hx
  exact @le_antisymm OmegaOne inferInstance x a (recursiveSet_subset_Iic u g a hx.1.1)
    ((@not_lt OmegaOne inferInstance x a).1 (hmin x hx.2))

/-- The injective Baire code gives a coarser metrizable topology. -/
theorem submetrizableSpace (hu : Function.Injective u) : SubmetrizableSpace (Space u g) := by
  refine ⟨TopologicalSpace.induced (fun x : Space u g ↦ u x) inferInstance,
    continuous_iff_le_induced.1 (continuous_code u g), ?_⟩
  let : TopologicalSpace (Space u g) :=
    TopologicalSpace.induced (fun x : Space u g ↦ u x) inferInstance
  exact (show Topology.IsEmbedding (fun x : Space u g ↦ u x) from ⟨⟨rfl⟩, hu⟩).metrizableSpace

variable (f : OmegaOne → ℕ → ℕ) (hmono : ∀ a, StrictMono (f a))
variable (hinc : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
variable (hunbounded : CardinalCharacteristics.IsUnbounded (range f))

include hmono hinc hunbounded in
/-- The single-coordinate specialization is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace (Space f f) := by
  let : PerfectlyNormalSpace (Fin 1 → Space f f) :=
    perfectlyNormalSpace_finite_power f hmono hinc hunbounded
  exact (Homeomorph.piUnique (fun _ : Fin 1 ↦ Space f f)).symm.isInducing.perfectlyNormalSpace

include hmono hinc hunbounded in
/-- Every subspace of the constructed space is separable. -/
theorem separableSpace_subtype (S : Set (Space f f)) : SeparableSpace S := by
  let E := Homeomorph.piUnique (fun _ : Fin 1 ↦ Space f f)
  obtain ⟨D, hDS, hDc, hD⟩ := exists_countable_dense_subset_of_continuous_image
    (exists_countable_dense_finite_power_aux f f (injective_of_eventually_increasing f hinc)
      (closureStripControl_scale f hmono hinc hunbounded) 1 (Fin 1) rfl)
    E.continuous S (fun x _ ↦ ⟨E.symm x, E.apply_symm_apply x⟩)
  exact separableSpace_of_countable_dense_subset hDc hDS hD

include hmono hinc hunbounded in
/-- Hereditary separability makes every closed discrete subset countable. -/
theorem countableExtent : ∀ S : Set (Space f f), ¬S.Countable → ∃ x, AccPt x (𝓟 S) := by
  apply countableExtent_iff.2
  intro S _ hS
  let : DiscreteTopology S := isDiscrete_iff_discreteTopology.1 hS
  let : SeparableSpace S := separableSpace_subtype f hmono hinc hunbounded S
  let : Countable S := separableSpace_iff_countable.1 inferInstance
  exact Set.to_countable S

include hunbounded in
/-- An unbounded continuous Baire code prevents pseudocompactness. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace (Space f f) := by
  intro h
  have hbound : ∀ n : ℕ, ∃ k : ℕ, ∀ a : Space f f, f a n ≤ k := by
    intro n
    let F : C(Space f f, ℝ) := ⟨fun a ↦ (f a n : ℝ),
      continuous_of_discreteTopology.comp ((continuous_apply n).comp (continuous_code f f))⟩
    obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range F
    obtain ⟨k, hk⟩ := exists_nat_gt M
    refine ⟨k, fun a ↦ ?_⟩
    have ha : (f a n : ℝ) < k := (hM (mem_range_self a)).trans_lt hk
    exact (Nat.cast_lt.1 ha).le
  choose k hk using hbound
  apply hunbounded
  refine ⟨k, ?_⟩
  rintro _ ⟨a, rfl⟩
  exact Eventually.of_forall (hk · a)

end TopologyByExample.TodorcevicStrongS.Space
