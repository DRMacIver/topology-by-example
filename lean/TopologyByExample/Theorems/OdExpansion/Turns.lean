/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphApproxStar

/-!
# A common straight passage in walks on an n-od

A walk alternates between origin labels and the colours 0, …, n, 0.
Only the hub can support a reversal at one of the internal colours.
The hub has too few neighbours for all the colours, so some internal
colour is always crossed straight and off the hub. This is the part
of the three-ray parity argument that depends on the number of rays.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions.IngramStar
open TopologyByExample.GraphApprox.Star

namespace TopologyByExample.OdExpansion

variable {n : ℕ}

/-- A walk in the target with the colours of Ingram's word. -/
structure Wrapping (lab : Vertex n → Option ℕ) (f : ℕ → Vertex n) : Prop where
  /-- Consecutive positions map to neighbours. -/
  step : ∀ k < 2 * n + 2, Adj (f k) (f (k + 1))
  /-- The even positions up to the final return have increasing colours. -/
  even : ∀ j ≤ n, lab (f (2 * j)) = some j
  /-- The odd positions are labelled as origins. -/
  odd : ∀ j ≤ n, lab (f (2 * j + 1)) = none
  /-- The walk ends with colour zero. -/
  last : lab (f (2 * n + 2)) = some 0

/-- A colour which is absent from the hub and cannot reverse there. -/
structure Safe (lab : Vertex n → Option ℕ) (q : ℕ) : Prop where
  /-- The colour is internal. -/
  pos : 0 < q
  /-- The colour is in the word. -/
  bound : q ≤ n
  /-- The passage is off the hub. -/
  off : lab none ≠ some q
  /-- An origin hub cannot see both this colour and its predecessor. -/
  missing : lab none = none → ∀ u v, Adj none u → Adj none v →
    lab u = some (q - 1) → lab v ≠ some q

/-- At least one safe colour exists, even when the target is a line. -/
theorem exists_safe (hn : 2 ≤ n) (lab : Vertex n → Option ℕ) : ∃ q, Safe lab q := by
  by_cases ho : lab none = none
  · obtain ⟨m, hm⟩ : ∃ m : Fin (n + 1), ∀ v, Adj none v → lab v ≠ some m.val := by
      by_contra! h
      choose v ha hc using h
      exact no_star_cover hn _ v ha fun i j he ↦
        Fin.ext (Option.some.inj ((hc i).symm.trans ((congrArg lab he).trans (hc j))))
    by_cases hz : m.val = 0
    · refine ⟨1, by decide, by omega, by simp [ho], ?_⟩
      intro _ u v hu _ he
      exact (hm u hu (by rw [hz]; exact he)).elim
    · refine ⟨m.val, by omega, by omega, by simp [ho], ?_⟩
      exact fun _ _ v _ hv _ ↦ hm v hv
  by_cases h : lab none = some 1
  · exact ⟨2, by decide, hn, by simp [h], fun ha ↦ (ho ha).elim⟩
  exact ⟨1, by decide, by omega, h, fun ha ↦ (ho ha).elim⟩

private theorem hub_of_three {a b c v : Vertex n}
    (ha : Adj v a) (hb : Adj v b) (hc : Adj v c)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : v = none := by
  by_contra hv
  obtain ⟨i, k⟩ := Option.ne_none_iff_exists'.mp hv
  obtain ⟨j, m⟩ := i
  subst v
  have either {x} (h : Adj (some (j, m)) x) :
      x = ray j m ∨ x = ray j (m + 2) := by
    obtain _ | ⟨l, p⟩ := x
    · change m = 0 at h
      exact Or.inl (by rw [h]; rfl)
    obtain ⟨rfl, rfl | rfl⟩ := h
    · exact Or.inr rfl
    · exact Or.inl rfl
  rcases either ha with rfl | rfl <;> rcases either hb with rfl | rfl <;>
    rcases either hc with rfl | rfl <;> contradiction

/-- All walks cross a safe colour straight, away from the hub. -/
theorem Safe.passage {lab : Vertex n → Option ℕ} {q : ℕ} (h : Safe lab q)
    {f : ℕ → Vertex n} (w : Wrapping lab f) (hn : 2 ≤ n) :
    f (2 * q) ≠ none ∧ f (2 * q - 1) ≠ f (2 * q + 1) := by
  have hp := h.pos
  have hb := h.bound
  have hm := w.even q hb
  refine ⟨fun he ↦ h.off (he ▸ hm), fun he ↦ ?_⟩
  have ha : Adj (f (2 * q - 1)) (f (2 * (q - 1))) := by
    rw [show 2 * q - 1 = 2 * (q - 1) + 1 by omega]
    exact adj_symm (w.step _ (by omega))
  have hc : Adj (f (2 * q - 1)) (f (2 * q)) := by
    convert w.step (2 * q - 1) (by omega) using 2
    omega
  have hd : Adj (f (2 * q - 1)) (f (2 * (q + 1))) := by
    rw [he, show 2 * (q + 1) = 2 * q + 1 + 1 by omega]
    exact w.step _ (by omega)
  have hl := w.even (q - 1) (by omega)
  have hr : lab (f (2 * (q + 1))) = some (if q = n then 0 else q + 1) := by
    split
    · subst q
      rw [show 2 * (n + 1) = 2 * n + 2 by omega]
      exact w.last
    · exact w.even _ (by omega)
  have hh := hub_of_three ha hc hd (fun e ↦ by rw [e, hm] at hl; simp at hl; omega)
    (fun e ↦ by rw [e, hr] at hl; split at hl <;> simp at hl <;> omega)
    (fun e ↦ by rw [e, hr] at hm; split at hm <;> simp at hm; omega)
  rw [hh] at ha hc
  exact h.missing (hh ▸ he.symm ▸ w.odd q hb) _ _ ha hc hl hm

end TopologyByExample.OdExpansion
