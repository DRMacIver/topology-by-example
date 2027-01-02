/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Compact
import Mathlib.Topology.Separation.Basic

/-!
# Two colours for mutual orthogonals

An almost separator yields a bit separating the accumulation points
of two sets. Mutual orthogonality makes the resulting test for ideal
membership exact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} {p : X → (ℕ → Bool)} {I : Bool → Set (Set X)}

/-- Colour the accumulation points witnessed on one side. -/
def colour (p : X → (ℕ → Bool)) (J : Set (Set X)) : Set (ℕ → Bool) :=
  {z | ∃ A ∈ J, Acc p A z}

/-- Encode a countable family of separators by the coordinates of a map. -/
theorem CountablySeparated.exists_colours {J K : Set (Set X)}
    (hs : CountablySeparated J K) :
    ∃ p : X → (ℕ → Bool), Disjoint (colour p K) (colour p J) := by
  classical
  obtain ⟨L, hl, hw⟩ := hs
  obtain ⟨f, hf⟩ := countable_iff_exists_subset_range.mp hl
  let q (x : X) (n : ℕ) := decide (x ∈ f n)
  refine ⟨q, disjoint_left.mpr ?_⟩
  rintro z ⟨B, hb, hv⟩ ⟨A, ha, hu⟩
  obtain ⟨W, hm, hA, hB⟩ := hw A ha B hb
  obtain ⟨n, rfl⟩ := hf hm
  have hn : {y : ℕ → Bool | y n = z n} ∈ 𝓝 z :=
    ((isOpen_discrete {z n}).preimage (continuous_apply n)).mem_nhds
      (show z ∈ (fun y : ℕ → Bool ↦ y n) ⁻¹' {z n} from rfl)
  cases h : z n with
  | false =>
    refine hu _ hn (hA.subset ?_)
    rintro x ⟨hx, hy⟩
    change decide (x ∈ f n) = z n at hy
    exact ⟨hx, by simpa [h] using hy⟩
  | true =>
    refine hv _ hn (hB.subset ?_)
    rintro x ⟨hx, hy⟩
    change decide (x ∈ f n) = z n at hy
    exact ⟨hx, by simpa [h] using hy⟩

/-- A point accumulating the ground set has a colour. -/
theorem colour_cover [Countable X] (ho : ∀ i, orth (I i) = I (!i))
    (z : ℕ → Bool) (h : Acc p univ z) : ∃ i, z ∈ colour p (I i) := by
  obtain ⟨S, hs, hk⟩ := h.exists_infinite
  by_cases hS : S ∈ orth (I true)
  · rw [ho true] at hS
    exact ⟨false, S, hS, hk S Subset.rfl hs⟩
  unfold orth at hS
  simp only [mem_ofPred_eq, not_forall] at hS
  obtain ⟨T, ht, hT⟩ := hS
  exact ⟨true, T, ht, (hk _ inter_subset_left hT).mono inter_subset_right⟩

/-- The colour of every accumulation point determines membership exactly. -/
theorem colour_exact (ho : ∀ i, orth (I i) = I (!i))
    (hd : Disjoint (colour p (I true)) (colour p (I false))) (i : Bool) (A : Set X) :
    A ∈ I i ↔ ∀ z, Acc p A z → z ∈ colour p (I i) := by
  refine ⟨fun ha _ hz ↦ ⟨A, ha, hz⟩, fun h ↦ ?_⟩
  rw [← Bool.not_not i, ← ho (!i)]
  intro B hb
  by_contra hi
  obtain ⟨z, hz⟩ := exists_acc p (show (A ∩ B).Infinite from hi)
  have h1 := h z (hz.mono inter_subset_left)
  have h2 : z ∈ colour p (I (!i)) := ⟨B, hb, hz.mono inter_subset_right⟩
  cases i
  · exact disjoint_left.mp hd h2 h1
  exact disjoint_left.mp hd h1 h2

end TopologyByExample.Alpha.Transversal.Separation
