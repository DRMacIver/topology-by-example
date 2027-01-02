/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.Expanded.Columns
public import TopologyByExample.Axioms.CichonDiagram

/-!
# Escaping column restrictions using nonmeagre sets

For each column, avoidance on the entire column defines a nowhere
dense set in Baire space. This proof uses only uncountable category
uniformity at its least possible value, with no Luzin-set hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.QuasiTwins

open Cardinal hiding univ
open CardinalCharacteristics Function

/-- The cardinality of the alphabet in the indicated coordinate. -/
def number (i : ℕ) := (i + 2) ^ (i + 1) + 1

/-- Read a Baire space real modulo the alphabet sizes. -/
def labels (x : ℕ → ℕ) : Label := fun i ↦ ⟨x i % number i, Nat.mod_lt _ (by
  unfold number
  omega)⟩

theorem column_meagre {T : Box} (ht : Slim T) (j : ℕ) :
    IsMeagre {x : ℕ → ℕ | Column T j (labels x)} := by
  let F := {x : ℕ → ℕ | Column T j (labels x)}
  have hc : IsClosed F := by
    let B (i : ℕ) : Set ℕ := {a | labels (fun _ ↦ a) i ∈ T i}
    rw [show F = ⋂ i, ⋂ (_ : (Nat.unpair i).1 = j),
        (fun x : ℕ → ℕ ↦ x i) ⁻¹' B i by ext; simp [F, B, Column, labels]]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      (isClosed_discrete _).preimage (continuous_apply i)
  have hd : Dense Fᶜ := by
    intro x
    refine mem_closure_iff_nhds.mpr fun U hU ↦ ?_
    rw [nhds_pi, Filter.mem_pi'] at hU
    obtain ⟨I, V, hv, hs⟩ := hU
    obtain ⟨n, hn⟩ := (I.image (fun i ↦ (Nat.unpair i).2)).exists_notMem
    let i := Nat.pair j n
    have hi : i ∉ I := fun h ↦ hn (Finset.mem_image.mpr
      ⟨i, h, by simp [i]⟩)
    obtain ⟨a, ha⟩ : ∃ a, a ∉ T i := by
      by_contra! h
      exact ht.proper i (Finset.eq_univ_iff_forall.mpr h)
    refine ⟨update x i a.val, hs (Set.mem_pi.mpr ?_), fun h ↦ ha ?_⟩
    · intro l hl
      rw [update_of_ne (show l ≠ i from fun he ↦ hi (he ▸ hl))]
      exact mem_of_mem_nhds (hv l)
    have e : labels (update x i a.val) i = a := Fin.ext (by
      simp [labels, number, Nat.mod_eq_of_lt a.isLt])
    rw [← e]
    exact h i (by simp [i])
  exact (isClosed_isNowhereDense_iff_compl.mpr ⟨hc.isOpen_compl, hd⟩).2.isMeagre

theorem escape_nonmeagre (h : meagreUniformityNumber = ℵ₁) : ∃ z, Escapes z := by
  obtain ⟨S, hs, he⟩ : meagreUniformityNumber ∈ {c | ∃ S : Set (ℕ → ℕ), ¬IsMeagre S ∧ #S = c} :=
    csInf_mem ⟨_, univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩
  refine escapes_of_set labels (S := S) (he.trans h).le fun T ht ↦ ?_
  by_contra! hn
  exact hs ((isMeagre_iUnion (column_meagre ht)).mono fun x hx ↦ mem_iUnion.mpr (hn x hx))

end TopologyByExample.QuasiTwins
