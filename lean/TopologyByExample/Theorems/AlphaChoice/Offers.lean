/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPairedFour
public import TopologyByExample.Theorems.AlphaRowBlocks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Offers and sequential neighbourhoods

An offer at x contains a sequence tending to x. A sequential neighbourhood
at x is a set which meets every offer. The points occurring in every
neighbourhood require special care when passing from convergence of a
set to convergence of a sequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Choice

variable {X : Type*} [TopologicalSpace X] {x : X} {V : Set X}

/-- The allowed moves of the first player at x. -/
abbrev Offer (x : X) := {A : Set X // x ∈ seqClosure A}

instance (x : X) : Nonempty (Offer x) :=
  ⟨⟨univ, subset_seqClosure (mem_univ x)⟩⟩

/-- A converging infinite set is an offer. -/
theorem offer_of_converges {A : Set X} (ha : Converges x A) (hi : A.Infinite) :
    x ∈ seqClosure A := by
  obtain ⟨u, -, hu, ht⟩ := tendsto_of_infinite ha hi
  exact ⟨u, hu, ht⟩

/-- Any offer avoiding the points specializing to x contains a row. -/
theorem Offer.row (A : Offer x) (h : ¬ ∃ y ∈ A.val, y ⤳ x) :
    ∃ S ⊆ A.val, S.Countable ∧ S.Infinite ∧ Converges x S := by
  obtain ⟨u, hu, ht⟩ := A.property
  refine ⟨range u, range_subset_iff.mpr hu, countable_range _, ?_,
    converges_range_of_tendsto ht⟩
  intro hf
  have hc : IsClosed (⋃ y ∈ range u, closure ({y} : Set X)) :=
    hf.isClosed_biUnion fun _ _ ↦ isClosed_closure
  obtain ⟨_, ⟨j, rfl⟩, hx⟩ := mem_iUnion₂.mp (hc.mem_of_tendsto ht
    (Eventually.of_forall fun j ↦ mem_iUnion₂.mpr ⟨_, mem_range_self j, subset_closure rfl⟩))
  exact h ⟨_, hu j, specializes_iff_mem_closure.mpr hx⟩

/-- A set meeting every offer contains all but finitely many terms of
each sequence tending to x. -/
def Meets (x : X) (V : Set X) : Prop := ∀ A : Offer x, (A.val ∩ V).Nonempty

/-- Meeting all offers is exactly the sequential neighbourhood condition. -/
theorem meets_iff :
    Meets x V ↔ ∀ u : ℕ → X, Tendsto u atTop (𝓝 x) → ∀ᶠ n in atTop, u n ∈ V := by
  constructor
  · intro h u hu
    by_contra hn
    obtain ⟨v, hv, hm⟩ := extraction_of_frequently_atTop
      (show ∃ᶠ n in atTop, u n ∉ V from not_eventually.mp hn)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := h ⟨range (u ∘ v),
      u ∘ v, fun i ↦ mem_range_self _, hu.comp hv.tendsto_atTop⟩
    exact hm i hi
  intro h A
  obtain ⟨u, hu, ht⟩ := A.property
  obtain ⟨i, hi⟩ := (h u ht).exists
  exact ⟨_, hu i, hi⟩

/-- Sequential neighbourhoods contain all unavoidable points. -/
theorem Meets.specializes (h : Meets x V) {z : X} (hz : z ⤳ x) : z ∈ V := by
  have ht : Tendsto (fun _ : ℕ ↦ z) atTop (𝓝 x) :=
    tendsto_const_nhds.mono_right hz.nhds_le_nhds
  exact (meets_iff.mp h _ ht).exists.choose_spec

/-- A sequential neighbourhood contains each convergent set modulo finite. -/
theorem Meets.cofinite (h : Meets x V) {S : Set X} (hs : Converges x S) :
    (S \ V).Finite := by
  by_contra hi
  obtain ⟨z, hz, he⟩ := h ⟨S \ V, offer_of_converges (hs.subset sdiff_subset) hi⟩
  exact hz.2 he

/-- The two requirements on converging sets and unavoidable points
suffice to recognize sequential neighbourhoods. -/
theorem meets_of_cofinite (hs : ∀ S, Converges x S → (S \ V).Finite)
    (hk : ∀ z, z ⤳ x → z ∈ V) : Meets x V := by
  intro A
  by_cases hp : ∃ z ∈ A.val, z ⤳ x
  · obtain ⟨z, hz, he⟩ := hp
    exact ⟨z, hz, hk z he⟩
  obtain ⟨S, ht, -, hi, hc⟩ := A.row hp
  obtain ⟨z, hz, hn⟩ := hi.exists_notMem_finite (hs S hc)
  exact ⟨z, ht hz, by_contra fun he ↦ hn ⟨hz, he⟩⟩

/-- Ordinary neighbourhoods meet every offer. -/
theorem meets_of_mem_nhds (hv : V ∈ 𝓝 x) : Meets x V :=
  meets_iff.mpr fun _ h ↦ h.eventually hv

/-- On Fréchet–Urysohn spaces meeting offers detects actual neighbourhoods. -/
theorem Meets.mem_nhds [FrechetUrysohnSpace X] (h : Meets x V) : V ∈ 𝓝 x := by
  by_contra hn
  have hx : x ∈ closure Vᶜ := by
    rw [closure_compl, mem_compl_iff, mem_interior_iff_mem_nhds]
    exact hn
  obtain ⟨_, hz, he⟩ := h ⟨Vᶜ, FrechetUrysohnSpace.closure_subset_seqClosure _ hx⟩
  exact hz he

end TopologyByExample.Alpha.Choice
