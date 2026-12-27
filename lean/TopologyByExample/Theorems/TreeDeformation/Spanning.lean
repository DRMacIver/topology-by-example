/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card

/-!
# Integer potentials on finite trees

A connected graph with one fewer edge than vertices admits a vertex potential
for every choice of integer differences on oriented edges. We build it one vertex
at a time. The edge count guarantees that the construction has used every edge.
Only connectivity across cuts is required, with each edge listed in one orientation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.TreeDeformation

variable {m : ℕ}

/-- A nontrivial cut is crossed by a listed edge. -/
def CrossesCuts (E : Set (Fin m × Fin m)) : Prop :=
  ∀ s : Set (Fin m), s.Nonempty → s ≠ univ →
    ∃ e ∈ E, (e.1 ∈ s ∧ e.2 ∉ s) ∨ (e.2 ∈ s ∧ e.1 ∉ s)

private lemma extend_value (a : Fin m → ℤ) (d : ℤ) (s : Set (Fin m))
    (e : Fin m × Fin m) (h : (e.1 ∈ s ∧ e.2 ∉ s) ∨ (e.2 ∈ s ∧ e.1 ∉ s)) :
    ∃ i ∉ s, ∃ b : Fin m → ℤ, EqOn b a s ∧ e.1 ∈ insert i s ∧ e.2 ∈ insert i s ∧
      b e.1 - b e.2 = d := by
  classical
  rcases h with ⟨hl, hr⟩ | ⟨hr, hl⟩
  · refine ⟨e.2, hr, update a e.2 (a e.1 - d), ?_, mem_insert_of_mem _ hl,
      mem_insert _ _, ?_⟩
    · intro j hj
      exact update_of_ne (ne_of_mem_of_not_mem hj hr) _ _
    rw [update_self, update_of_ne (ne_of_mem_of_not_mem hl hr)]
    omega
  · refine ⟨e.1, hl, update a e.1 (a e.2 + d), ?_, mem_insert _ _,
      mem_insert_of_mem _ hr, ?_⟩
    · intro j hj
      exact update_of_ne (ne_of_mem_of_not_mem hj hl) _ _
    rw [update_self, update_of_ne (ne_of_mem_of_not_mem hr hl)]
    omega

/-- Integrate differences by extending a partial potential across successive cuts. -/
theorem exists_potential {E : Set (Fin m × Fin m)} (hm : 0 < m)
    (hc : CrossesCuts E) (he : E.ncard = m - 1) (D : Fin m × Fin m → ℤ) :
    ∃ a : Fin m → ℤ, ∀ e ∈ E, a e.1 - a e.2 = D e := by
  have build (k : ℕ) (hk : k < m) :
      ∃ (s : Set (Fin m)) (F : Set (Fin m × Fin m)) (a : Fin m → ℤ),
        s.ncard = k + 1 ∧ F.ncard = k ∧ F ⊆ E ∧
        ∀ e ∈ F, e.1 ∈ s ∧ e.2 ∈ s ∧ a e.1 - a e.2 = D e := by
    induction k with
    | zero => exact ⟨{⟨0, hm⟩}, ∅, fun _ => 0, ncard_singleton _, ncard_empty _, empty_subset _,
        fun _ h => h.elim⟩
    | succ k ih =>
      obtain ⟨s, F, a, hs, hF, hsF, ha⟩ := ih (by omega)
      have hs₁ : s.Nonempty := (ncard_pos (toFinite s)).mp (by omega)
      have hs₂ : s ≠ univ := by
        rintro rfl
        rw [ncard_univ, Nat.card_fin] at hs
        omega
      obtain ⟨e, he, hc'⟩ := hc s hs₁ hs₂
      obtain ⟨i, hi, b, hb, h₁, h₂, h₃⟩ := extend_value a (D e) s e hc'
      have hn : e ∉ F := by
        intro h
        obtain ⟨hl, hr, -⟩ := ha e h
        exact hc'.elim (fun h => h.2 hr) (fun h => h.2 hl)
      refine ⟨insert i s, insert e F, b, by rw [ncard_insert_of_notMem hi, hs],
        by rw [ncard_insert_of_notMem hn, hF], insert_subset he hsF, ?_⟩
      rintro j (rfl | hj)
      · exact ⟨h₁, h₂, h₃⟩
      obtain ⟨hl, hr, heq⟩ := ha j hj
      exact ⟨mem_insert_of_mem _ hl, mem_insert_of_mem _ hr, by rw [hb hl, hb hr, heq]⟩
  obtain ⟨s, F, a, -, hF, hsub, ha⟩ := build (m - 1) (by omega)
  have h : F = E := eq_of_subset_of_ncard_le hsub (by rw [he, hF])
  exact ⟨a, fun e he => (ha e (h.symm ▸ he)).2.2⟩

end TopologyByExample.TreeDeformation
