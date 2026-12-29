/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.PairCheck
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Constructing oriented chambers from finite checks

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Dual.PairCheck

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open HomologyCert LinkCheck

variable {c : Code}

/-- Every vertex and edge belongs to a tetrahedron. -/
def covered (c : Code) : Bool :=
  (levelTuples c 1 ++ levelTuples c 2).all fun t ↦
    (levelTuples c 4).any fun b ↦ sub (tmask t) (tmask b)

theorem assemble {pos : List ℕ} (valid : (levelTuples c 4).all (validT c) = true)
    (checked : (triangles c).all (pair (levelTuples c 4) pos) = true)
    (cov : covered c = true) :
    ∃ D : Chambers c.Space (Chain c.Space 4) (Chain c.Space 3), D.Genuine ∧
      ∀ r, incidence r (D.left r) * colour pos (mask (D.left r)) =
        -(incidence r (D.right r) * colour pos (mask (D.right r))) := by
  classical
  choose l u sep touch opp using fun r : Chain c.Space 3 ↦
    pair_sound valid r (List.all_eq_true.mp checked _ (triangle_mem r))
  have extend (k : ℕ) (s : Chain c.Space k) (lo : 1 ≤ k) (hi : k ≤ 3) :
      ∃ t : Chain c.Space 4, s.carrier ⊆ t.carrier := by
    by_cases e : k = 3
    · subst k
      exact ⟨l s, (touch s _).mp (Or.inl rfl)⟩
    obtain ⟨a, ha, ea⟩ := represented s
    have mem : a ∈ levelTuples c 1 ++ levelTuples c 2 := by
      rcases show k = 1 ∨ k = 2 by omega with rfl | rfl
      · exact List.mem_append_left _ ha
      · exact List.mem_append_right _ ha
    unfold covered at cov
    obtain ⟨b, hb, subb⟩ := List.any_eq_true.mp (List.all_eq_true.mp cov a mem)
    obtain ⟨t, et, _⟩ := decode (List.all_eq_true.mp valid b hb) (mem_levelTuples.mp hb).2
    exact ⟨t, (sub_iff s t).mp (by rw [et, ← ea]; exact subb)⟩
  let D : Chambers c.Space (Chain c.Space 4) (Chain c.Space 3) := {
    inc := fun x t ↦ x ∈ t.carrier
    vertex := fun t ↦ Finset.card_pos.mp (by rw [t.card_eq]; decide)
    chain := fun t _ _ hx hy ↦ t.isChain.total hx hy
    extend := by
      intro x y z xy yz
      let s : Finset c.Space := {x,y,z}
      have chain : IsChain (· ≤ ·) (s : Set c.Space) := by
        intro a ha b hb _
        have xz := xy.trans yz
        simp only [s, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at ha hb
        grind
      have lo : 0 < s.card := Finset.card_pos.mpr ⟨x, by simp [s]⟩
      have hi : s.card ≤ 3 := by
        have a := Finset.card_insert_le x ({y,z} : Finset c.Space)
        have b := Finset.card_insert_le y ({z} : Finset c.Space)
        rw [Finset.card_singleton] at b
        unfold s
        omega
      obtain ⟨t, h⟩ := extend _ ⟨s, chain, rfl⟩ lo hi
      change s ⊆ t.carrier at h
      exact ⟨t, h (by simp [s]), h (by simp [s]), h (by simp [s])⟩
    left := l
    right := u
    common := by
      intro r
      obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < r.carrier.card by rw [r.card_eq]; decide)
      exact ⟨x, (touch r _).mp (Or.inl rfl) hx, (touch r _).mp (Or.inr rfl) hx⟩ }
  exact ⟨D, ⟨fun _ _ ↦ Iff.rfl, sep, fun t r ↦ touch r t⟩, opp⟩

end TopologyByExample.FinitePoset.Dual.PairCheck
