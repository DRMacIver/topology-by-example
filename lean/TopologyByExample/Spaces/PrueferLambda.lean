/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferTapers
public import TopologyByExample.Theorems.SeparationMore

/-!
# A relative Gδ criterion for boundary separation

Sampling a vertical ray at shrinking positive heights detects the side
of a partition containing its base point. The converse uses the tapered
neighbourhoods of entire lines.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace

variable {A : Set ℝ}

/-- Every countable subset of the set of centres is relatively Gδ. -/
def Lambda (A : Set ℝ) : Prop := ∀ S : Set A, S.Countable → IsGδ S

/-- Separate the zero sections and test the open sets along vertical rays. -/
theorem isGδ_of_vertical {S : Set A}
    (h : SeparatedNhds (portion S {0}) (portion Sᶜ {0})) : IsGδ S := by
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := h
  let y (n : ℕ) : Ioi (0 : ℝ) := ⟨1 / (n + 1 : ℝ), Nat.one_div_pos_of_nat⟩
  let E (k : ℕ) := ⋃ n ∈ Ici k, (fun a : A ↦ ray a 0 (y n)) ⁻¹' U
  have he (k : ℕ) : IsOpen (E k) :=
    isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ hu.preimage (continuous_ray _ _)
  refine isGδ_iff_eq_iInter_nat.mpr ⟨E, he, Set.ext fun a ↦ ?_⟩
  constructor
  · intro ha
    obtain ⟨r, hr, h⟩ := ray_mem_of_mem hu (hU (edge_mem_portion.mpr ⟨ha, rfl⟩))
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    refine mem_iInter.mpr fun k ↦
      mem_iUnion₂.mpr ⟨max k n, mem_Ici.mpr (le_max_left _ _), h (y (max k n)) ?_⟩
    exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity)
      (add_le_add_left (Nat.cast_le.mpr (le_max_right k n)) _)) hn
  intro ha
  by_contra hn
  obtain ⟨r, hr, h⟩ := ray_mem_of_mem hv (hV (edge_mem_portion.mpr ⟨hn, rfl⟩))
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
  obtain ⟨n, hkn, hm⟩ := mem_iUnion₂.mp (show a ∈ E k from mem_iInter.mp ha k)
  apply disjoint_left.mp hd hm (h (y n) _)
  exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity)
    (add_le_add_left (Nat.cast_le.mpr hkn) _)) hk

/-- Relative Gδ tests characterise separation of complementary families of lines. -/
theorem separated_fibres_iff (S : Set A) :
    SeparatedNhds (portion S univ) (portion Sᶜ univ) ↔ IsGδ S ∧ IsGδ Sᶜ := by
  refine ⟨fun h ↦ ?_, fun h ↦ separated_fibres h.1 h.2⟩
  have sub (T : Set A) : portion T {0} ⊆ portion T univ := by
    rintro p ⟨a, ha, u, _, hp⟩
    exact ⟨a, ha, u, mem_univ _, hp⟩
  have h' : SeparatedNhds (portion S {0}) (portion Sᶜ {0}) := h.mono (sub _) (sub _)
  exact ⟨isGδ_of_vertical h', isGδ_of_vertical (by rw [compl_compl]; exact h'.symm)⟩

/-- Pseudonormality requires a λ-set of centres. -/
theorem lambda_of_pseudonormal (h : PseudonormalSpace (Space A)) : Lambda A := by
  intro S hs
  apply isGδ_of_vertical
  apply h.out (countable_portion hs _) (isClosed_portion _ isClosed_singleton)
    (isClosed_portion _ isClosed_singleton)
  apply disjoint_left.mpr
  rintro _ ⟨a, ha, _, rfl, rfl⟩ hx
  exact (edge_mem_portion.mp hx).1 ha

end TopologyByExample.Pruefer
