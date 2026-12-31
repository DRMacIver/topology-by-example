/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrUncountable.Private
public import TopologyByExample.OpenProblems.Resolved.BohrUncountable.Rows

/-!
# Local constancy along the selected sequence

Apply the two colouring lemmas to the finite tests at the summands.
The terminal point compensates for the partner of a selected summand,
while the remaining differences lie in the common kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrUncountable

open BohrRetract BohrEmbedding

variable {A I D : Type} [AddCommGroup D] {f : D → Two I}

theorem grid [Uncountable A] (hD : ∀ x : D, 4 • x = 0) (hf : Matches f)
    (u : A → D) (t : A → I) :
    ∃ (r : A) (s : ℕ → A) (P : ℕ → AddSubgroup D), Injective s ∧ (∀ n, s n ≠ r) ∧
      (∀ n m, n ≠ m → u (s (2 * m)) - u (s (2 * m + 1)) ∈ P n) ∧
      (∀ n, u r - u (s (2 * n + 1)) ∈ P n) ∧
      ∀ n x, x ∈ P n → f (u (s (2 * n)) + x) (t (s (2 * n))) =
        f (u (s (2 * n))) (t (s (2 * n))) := by
  choose d hd using fun i ↦ hf.coordinate (u i) (t i)
  obtain ⟨B, hb, k, hk⟩ := tagged_univ d
  have h (i : B) : ∃ y : Fin k → Dual D, ∀ x ∈ K y, f (u i + x) (t i) = f (u i) (t i) := by
    rw [← hk i i.property]
    exact hd i
  choose y hy using h
  let c (i j : B) := samples hD (y i) (u j)
  obtain ⟨r, s, a, hs, hr, hc⟩ := rows c
  refine ⟨r, Subtype.val ∘ s, fun n ↦ K (y (s (2 * n))), Subtype.val_injective.comp hs,
    fun n he ↦ hr n (Subtype.ext he), fun n m hnm ↦ ?_, fun n ↦ ?_, fun n ↦ hy _⟩
  · suffices he : c (s (2 * n)) (s (2 * m)) = c (s (2 * n)) (s (2 * m + 1)) from
      same_samples he
    rcases lt_or_gt_of_ne hnm with h | h
    · exact (hc _ _ (show 2 * n < 2 * m by omega)).1.trans
        (hc _ _ (show 2 * n < 2 * m + 1 by omega)).1.symm
    exact (hc _ _ (show 2 * m < 2 * n by omega)).2.trans
      (hc _ _ (show 2 * m + 1 < 2 * n by omega)).2.symm
  exact same_samples (hc (2 * n) (2 * n + 1) (by omega)).1.symm

theorem translate (hf : Matches f) (w : D) : Matches (fun x ↦ f (w + x)) := by
  intro b v
  obtain ⟨k, y, hy⟩ := hf b (w + v)
  exact ⟨k, y, fun x hx ↦ by simpa only [add_assoc] using hy x hx⟩

end TopologyByExample.OpenProblems.Resolved.BohrUncountable
