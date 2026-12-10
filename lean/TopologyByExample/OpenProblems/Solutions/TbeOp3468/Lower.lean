/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3468.GraphCover

/-!
# The two-point obstruction

An uncountable family locally finite away from one distinguished point forces the
degree of the square to exceed two. A countable basis can account for only countably
many exceptional rows and entries in any fixed row.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Topology TopologicalSpace Function
open TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3468

private def smallUnion {α ι : Type} (F : ι → Set α) := ⋃ i, ⋃ (_ : (F i).Finite), F i

private theorem countable_smallUnion {α ι : Type} [Countable ι] (F : ι → Set α) :
    (smallUnion F).Countable :=
  countable_iUnion fun _ => countable_iUnion fun h => h.countable

private theorem subset_smallUnion {α ι : Type} (F : ι → Set α) {i : ι} (hf : (F i).Finite) :
    F i ⊆ smallUnion F := fun _ hx => mem_iUnion₂.2 ⟨i, hf, hx⟩

private theorem finite_trace_nhds {X α : Type} [TopologicalSpace X] (e : α → X) (z : X)
    (h : ∀ x ≠ z, ∃ U, IsOpen U ∧ x ∈ U ∧ (e ⁻¹' U).Finite) {F : Set X}
    (hf : F.Finite) (hz : z ∉ F) :
    ∃ U, IsOpen U ∧ F ⊆ U ∧ (e ⁻¹' U).Finite := by
  choose U ho hmem hfin using fun x : F => h x (fun he => hz (he ▸ x.property))
  refine ⟨⋃ i, U i, isOpen_iUnion ho, fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, hmem _⟩, ?_⟩
  have := hf.to_subtype
  simpa only [preimage_iUnion] using finite_iUnion hfin

/-- If an uncountable family has locally finite traces away from a single point, and
that point can avoid each member, the square has no two-valued Lindelöf Σ cover. -/
theorem not_square_degree_two {X α : Type} [TopologicalSpace X] [Uncountable α]
    (e : α → X) (z : X) (hez : ∀ a, e a ≠ z)
    (hsmall : ∀ x ≠ z, ∃ U, IsOpen U ∧ x ∈ U ∧ (e ⁻¹' U).Finite)
    (havoid : ∀ a, ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ e a ∉ U) :
    ¬ IsLSigmaLeFin (X × X) 2 := by
  classical
  rintro ⟨M, tM, hM, Φ, hcov, hcard, hUsc⟩
  let B := countableBasis M
  let : Countable B := (countable_countableBasis M).to_subtype
  let N (b : B) := ⋃ m ∈ b.val, Φ m
  have net (m : M) (U : Set (X × X)) (hU : IsOpen U) (hm : Φ m ⊆ U) :
      ∃ b : B, Φ m ⊆ N b ∧ N b ⊆ U := by
    obtain ⟨b, hb, hmb, hs⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open hm
      (hUsc U hU)
    exact ⟨⟨b, hb⟩, fun _ hp => mem_iUnion₂.2 ⟨m, hmb, hp⟩, iUnion₂_subset fun i hi => hs hi⟩
  let trace (q : X × X → X) (b : B) := e ⁻¹' (q '' N b)
  have force (q : X × X → X) (hq : Continuous q) (m : M) (a : α)
      (ha : a ∉ smallUnion (trace q)) (hm : e a ∈ q '' Φ m) : z ∈ q '' Φ m := by
    by_contra hn
    obtain ⟨U, hU, hFU, hf⟩ := finite_trace_nhds e z hsmall ((hcard m).2.1.image q) hn
    obtain ⟨b, hb, hb'⟩ := net m (q ⁻¹' U) (hU.preimage hq) (image_subset_iff.1 hFU)
    have ht : (trace q b).Finite :=
      hf.subset (preimage_mono (image_subset_iff.2 hb'))
    exact ha (subset_smallUnion _ ht (image_mono hb hm))
  have outside {S : Set α} (hs : S.Countable) : ∃ a, a ∉ S := by
    by_contra! h
    exact not_countable_univ (α := α) (eq_univ_of_forall h ▸ hs)
  obtain ⟨a, ha⟩ := outside (countable_smallUnion (trace Prod.fst))
  let row (b : B) := {c : α | (e a, e c) ∈ N b}
  obtain ⟨c, hc⟩ := outside (countable_smallUnion row)
  let p := (e a, e c)
  obtain ⟨m, hm⟩ := iUnion_eq_univ_iff.1 hcov p
  obtain ⟨v, hv, hvz⟩ := force Prod.fst continuous_fst m a ha ⟨p, hm, rfl⟩
  have hvp : p ≠ v := fun he => hez a ((congrArg Prod.fst he).trans hvz)
  have heq : {p, v} = Φ m := eq_of_subset_of_ncard_le (by
    rintro _ (rfl | rfl)
    · exact hm
    · exact hv)
    (by rw [ncard_pair hvp]; exact (hcard m).2.2) (hcard m).2.1
  obtain ⟨U, hU, hzU, haU⟩ := havoid a
  obtain ⟨V, hV, hcV, hfin⟩ := hsmall (e c) (hez c)
  let O := Prod.fst ⁻¹' U ∪ Prod.snd ⁻¹' V
  have hO : IsOpen O := (hU.preimage continuous_fst).union (hV.preimage continuous_snd)
  have hmO : Φ m ⊆ O := by
    rw [← heq]
    rintro _ (rfl | rfl)
    · exact Or.inr hcV
    · exact Or.inl (show _ ∈ U from hvz ▸ hzU)
  obtain ⟨b, hb, hb'⟩ := net m O hO hmO
  have hr : (row b).Finite := hfin.subset fun j hj => (hb' hj).resolve_left haU
  exact hc (subset_smallUnion row hr (hb hm))

end TopologyByExample.OpenProblems.Solutions.TbeOp3468
