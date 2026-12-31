/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Avoid
import Mathlib.Topology.DiscreteSubset

/-!
# Refining a family at a vD point

At a vD point some row meets each neighborhood infinitely often. One can
therefore remove finite sets from each row. Diagonally deleting the
intersections with a countable list of obstructions prevents injective
convergent sequences from returning to any one of them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open AnalyticGroups

variable {X : Type} [TopologicalSpace X] {x : X} {D : ℕ → Set X}

/-- A point at which some row meets each neighborhood infinitely often. -/
def VD (x : X) (D : ℕ → Set X) : Prop :=
  ∀ U ∈ 𝓝 x, ∃ i, (D i ∩ U).Infinite

/-- Every vD point is in the closure of the union. -/
theorem VD.mem_closure (h : VD x D) : x ∈ closure (⋃ i, D i) := by
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨i, hi⟩ := h U hu
  obtain ⟨z, hz, hz'⟩ := hi.nonempty
  exact ⟨z, hz', mem_iUnion.mpr ⟨i, hz⟩⟩

/-- One can restrict all rows to any fixed neighborhood. -/
theorem VD.restrict (h : VD x D) {W : Set X} (hw : W ∈ 𝓝 x) :
    VD x (fun i ↦ D i ∩ W) := by
  intro U hu
  obtain ⟨i, hi⟩ := h _ (inter_mem hw hu)
  exact ⟨i, by rwa [inter_assoc]⟩

/-- One may enlarge the rows. -/
theorem VD.mono (h : VD x D) {E : ℕ → Set X} (hs : ∀ i, D i ⊆ E i) : VD x E := by
  intro U hu
  obtain ⟨i, hi⟩ := h U hu
  exact ⟨i, hi.mono (inter_subset_inter (hs i) Subset.rfl)⟩

/-- Transport both the point and the family. -/
theorem VD.map (h : VD x D) (e : X ≃ₜ X) : VD (e x) (fun i ↦ e '' D i) := by
  intro U hu
  obtain ⟨i, hi⟩ := h _ (e.continuous.continuousAt hu)
  refine ⟨i, (hi.image e.injective.injOn).mono ?_⟩
  rintro _ ⟨z, ⟨hz, hz'⟩, rfl⟩
  exact ⟨mem_image_of_mem _ hz, hz'⟩

/-- Transport preserves the absence of injective convergent sequences. -/
theorem noSeq_image {B : Set X} (h : NoSeq B) (e : X ≃ₜ X) : NoSeq (e '' B) := by
  intro t z hi ht hl
  refine h (e.symm ∘ t) (e.symm z) (e.symm.injective.comp hi) ?_
    ((e.symm.continuous.tendsto _).comp hl)
  intro n
  obtain ⟨y, hy, he⟩ := ht n
  simpa only [comp_apply, ← he, Homeomorph.symm_apply_apply] using hy

/-- Remove a point and the first finitely many obstructions from each row. -/
theorem VD.trim [Countable X] (h : VD x D) (hd : ∀ i, NoSeq (D i)) (A : X → Set X)
    (hf : ∀ y i, (D i ∩ A y).Finite) :
    ∃ E : ℕ → Set X, VD x E ∧ (∀ i, NoSeq (E i)) ∧ x ∉ ⋃ i, E i ∧
      ∀ (s : ℕ → X) (z : X), Injective s → (∀ n, s n ∈ ⋃ i, E i) →
        Tendsto s atTop (𝓝 z) → ∀ᶠ n in atTop, s n ∉ A z := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let F (i : ℕ) := insert x (⋃ j ≤ i, D i ∩ A (e j))
  have hF (i : ℕ) : (F i).Finite :=
    ((finite_le_nat i).biUnion fun j _ ↦ hf (e j) i).insert _
  let E (i : ℕ) := D i \ F i
  refine ⟨E, ?_, fun i ↦ (hd i).mono sdiff_subset, ?_, fun s z hi hs ht ↦ ?_⟩
  · intro U hu
    obtain ⟨i, hi⟩ := h U hu
    refine ⟨i, (hi.sdiff (hF i)).mono ?_⟩
    exact fun _ hy ↦ ⟨⟨hy.1.1, hy.2⟩, hy.1.2⟩
  · intro hx
    obtain ⟨i, hh⟩ := mem_iUnion.mp hx
    exact hh.2 (mem_insert _ _)
  · choose r hr using fun n ↦ mem_iUnion.mp (hs n)
    have hrt := NoSeq.crosses hd hi ht (r := r) fun n ↦ (hr n).1
    obtain ⟨j, rfl⟩ := he z
    filter_upwards [hrt.eventually (eventually_ge_atTop j)] with n hn hy
    exact (hr n).2 (.inr (mem_iUnion₂.mpr ⟨j, hn, (hr n).1, hy⟩))

/-- Each closed discrete set contains no injective convergent sequence. -/
theorem noSeq_discrete {B : Set X} (hc : IsClosed B) (hd : IsDiscrete B) : NoSeq B := by
  intro s z hi hs ht
  have hz := hc.mem_of_tendsto ht (Eventually.of_forall hs)
  obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd z hz
  have hV : V ∈ 𝓝 z := hv.mem_nhds ((he.symm.subset (mem_singleton _)).1)
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht.eventually (eventually_mem_set.mpr hV))
  have h (n) (hN : N ≤ n) : s n = z := he.subset ⟨hn n hN, hs n⟩
  exact (Nat.ne_of_lt (Nat.lt_succ_self N))
    (hi ((h N le_rfl).trans (h (N + 1) (Nat.le_succ _)).symm))

end TopologyByExample.OpenProblems.Resolved.IdealGroups
