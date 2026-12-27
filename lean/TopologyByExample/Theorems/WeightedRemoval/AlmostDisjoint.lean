/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeightedRemoval.Stable

/-!
# A family of almost disjoint positive sets indexed by binary sequences

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.WeightedRemoval

open Set

variable {X : Type*}

/-- Every positive target contains continuum many almost disjoint
countable positive sets. Run the splitting lemma along each binary
sequence, then take a positive pseudointersection on each branch. -/
theorem Ideal.almost_disjoint (I : Ideal X) {A : Set X} (ha : ¬I.small A) :
    ∃ B : (ℕ → Bool) → Set X, Function.Injective B ∧
      (∀ f, B f ⊆ A ∧ (B f).Countable ∧ ¬I.small (B f)) ∧
      ∀ f g, f ≠ g → (B f ∩ B g).Finite := by
  classical
  let T := {M : Set X // ¬I.small M}
  have step (M : T) : ∃ s : Bool → T, (∀ i, (s i).val ⊆ M.val) ∧
      ∀ i j, i ≠ j → Disjoint (s i).val (s j).val := by
    obtain ⟨L, hl, R, hr, hp, hq, hd⟩ := I.split M.property
    refine ⟨fun i ↦ if i then ⟨L, hp⟩ else ⟨R, hq⟩, ?_, ?_⟩
    · rintro (_ | _) <;> first | exact hl | exact hr
    · rintro (_ | _) (_ | _) ne <;> first | exact (ne rfl).elim | exact hd | exact hd.symm
  choose s hs using step
  let path (f : ℕ → Bool) : ℕ → T := Nat.rec ⟨A, ha⟩ fun n M ↦ s M (f n)
  have hm (f : ℕ → Bool) : Antitone fun n ↦ (path f n).val :=
    antitone_nat_of_succ_le fun n ↦ (hs (path f n)).1 (f n)
  choose B hb hc hi hfin using fun f ↦ I.diagonal (hm f) fun n ↦ (path f n).property
  have hd (f g : ℕ → Bool) (h : f ≠ g) : (B f ∩ B g).Finite := by
    have hne := Function.ne_iff.mp h
    let k := Nat.find hne
    have share (n : ℕ) (hn : n ≤ k) : path f n = path g n := by
      induction n with
      | zero => rfl
      | succ n ih =>
        have he : f n = g n := not_not.mp (Nat.find_min hne hn)
        change s (path f n) (f n) = s (path g n) (g n)
        rw [ih (Nat.le_of_succ_le hn), he]
    apply ((hfin f (k + 1)).union (hfin g (k + 1))).subset
    rintro x ⟨hf, hg⟩
    by_cases hx : x ∈ (path f (k + 1)).val
    · refine Or.inr ⟨hg, fun hy ↦ ?_⟩
      change x ∈ (s (path g k) (g k)).val at hy
      rw [← share k le_rfl] at hy
      exact disjoint_left.mp ((hs (path f k)).2 _ _ (Nat.find_spec hne)) hx hy
    exact Or.inl ⟨hf, hx⟩
  refine ⟨B, ?_, fun f ↦ ⟨hb f, hc f, hi f⟩, hd⟩
  intro f g he
  by_contra h
  exact hi f (I.finite (by simpa only [← he, inter_self] using hd f g h))

end TopologyByExample.WeightedRemoval
