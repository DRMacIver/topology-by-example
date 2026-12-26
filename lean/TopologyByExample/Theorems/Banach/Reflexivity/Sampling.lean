/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.Projection
public import TopologyByExample.Theorems.Banach.Reflexivity.Hull

/-!
# Countably many samples for finite families of coordinates

For each finite collection of vectors, record countably many samples
of their span and countably many samples of a prescribed set K in
the corresponding norming coordinates. Any set closed under these
choices gives a norming family and allows simultaneous approximation
of each finite collection of coordinates of a point of K.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A finite list of evaluations at norming coordinates. -/
def sampleMap (f : E → StrongDual ℝ E) (T : Finset E) (x : E) (v : T) : ℝ := f v x

/-- Finite samples from `K ∩ D` approximate all finite evaluation data on `K`. -/
def SamplesOn (K : Set E) (f : E → StrongDual ℝ E) (D : Set E) : Prop :=
  ∀ T : Finset E, T.Nonempty → (T : Set E) ⊆ D →
    sampleMap f T '' K ⊆ closure (sampleMap f T '' (K ∩ D))

private theorem exists_countable_image_dense {X Y : Type*} [TopologicalSpace Y]
    [SecondCountableTopology Y] (g : X → Y) (K : Set X) :
    ∃ S : Set X, S.Countable ∧ S ⊆ K ∧ g '' K ⊆ closure (g '' S) := by
  obtain ⟨t, ht, hs, hd⟩ := exists_countable_dense_subset (g '' K)
  have := ht.to_subtype
  choose u hu he using fun y : t ↦ hs y.property
  refine ⟨range u, countable_range _, range_subset_iff.mpr hu, hd.trans (closure_mono ?_)⟩
  exact fun y hy ↦ ⟨u ⟨y, hy⟩, mem_range_self _, he ⟨y, hy⟩⟩

private theorem normingOn_of_span_subset_closure {f : E → StrongDual ℝ E}
    (hf : ∀ v, ‖f v‖ ≤ 1) (he : ∀ v, f v v = ‖v‖)
    {D : Set E} (hd : ∀ T : Finset E, T.Nonempty → (T : Set E) ⊆ D →
      (Submodule.span ℝ (T : Set E) : Set E) ⊆ closure D) : NormingOn f D := by
  intro y hy x heq
  rcases D.eq_empty_or_nonempty with rfl | ⟨z, hz⟩
  · change y ∈ closure (Submodule.span ℝ (∅ : Set E) : Set E) at hy
    simp at hy
    simp [hy]
  have hsub : (Submodule.span ℝ D : Set E) ⊆ closure D := by
    classical
    intro a ha
    obtain ⟨t, ht, h⟩ := Submodule.mem_span_finite_of_mem_span ha
    exact hd (insert z t) (Finset.insert_nonempty _ _)
      (by rw [Finset.coe_insert]; exact insert_subset hz ht)
      (Submodule.span_mono (Finset.coe_subset.mpr (Finset.subset_insert _ _)) h)
  have hb : ∀ v ∈ D, ‖v‖ ≤ ‖v - y‖ + ‖x‖ := by
    intro v hv
    have hl := (f v).le_of_opNorm_le (hf v) (v - y)
    have hr := (f v).le_of_opNorm_le (hf v) x
    rw [one_mul, Real.norm_eq_abs, map_sub, he, heq v hv] at hl
    rw [one_mul, Real.norm_eq_abs] at hr
    exact (sub_le_iff_le_add.mp ((le_abs_self _).trans hl)).trans
      (add_le_add_right ((le_abs_self _).trans hr) _)
  have hcl : y ∈ closure D := closure_minimal hsub isClosed_closure hy
  simpa using le_on_closure hb (by fun_prop) (by fun_prop) hcl

/-- For any set K one countable choice rule simultaneously provides the
norming and finite sampling properties. -/
theorem exists_sampling_rule (K : Set E) :
    ∃ (f : E → StrongDual ℝ E) (A : Finset E → Set E),
      A ∅ = ∅ ∧ (∀ T, (A T).Countable) ∧
      ∀ D, StableUnder A D → NormingOn f D ∧ SamplesOn K f D := by
  classical
  choose f hf he using fun v : E ↦ exists_dual_vector'' ℝ v
  have h (T : Finset E) : ∃ S : Set E, S.Countable ∧ (T = ∅ → S = ∅) ∧
      (T.Nonempty → (Submodule.span ℝ (T : Set E) : Set E) ⊆ closure S ∧
        sampleMap f T '' K ⊆ closure (sampleMap f T '' (K ∩ S))) := by
    rcases T.eq_empty_or_nonempty with rfl | ht
    · exact ⟨∅, countable_empty, fun _ ↦ rfl, by simp⟩
    obtain ⟨s, hs, hd⟩ := T.countable_toSet.isSeparable.span (R := ℝ)
    obtain ⟨u, hu, hk, he'⟩ := exists_countable_image_dense (sampleMap f T) K
    refine ⟨s ∪ u, hs.union hu, fun h ↦ (ht.ne_empty h).elim, fun _ ↦
      ⟨hd.trans (closure_mono subset_union_left), ?_⟩⟩
    exact he'.trans (closure_mono (image_mono (subset_inter hk subset_union_right)))
  choose A ha h₀ hA using h
  refine ⟨f, A, h₀ _ rfl, ha, fun D hD ↦ ⟨normingOn_of_span_subset_closure hf he ?_, ?_⟩⟩
  · exact fun T ht hs ↦ (hA T ht).1.trans (closure_mono (hD T hs))
  · exact fun T ht hs ↦ (hA T ht).2.trans
      (closure_mono (image_mono (inter_subset_inter_right _ (hD T hs))))

end TopologyByExample.Banach
