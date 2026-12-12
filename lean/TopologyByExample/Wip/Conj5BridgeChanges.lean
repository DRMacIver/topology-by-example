/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgePresentation

/-!
# Coordinate changes in words over a single fiber

Replacing one letter at a time and taking the limit relates any two words
over the same fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of
Lucas Wiman.
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Conj5Bridge

/-- A continuous binary coloring invariant under single-coordinate changes is
constant on the words over each fiber. -/
theorem constant_on_words {Z Y : Type} [TopologicalSpace Z] (p : Z → Y)
    (f : {x : ℕ → Z // ∀ i, p (x i) = p (x 0)} → Bool) (hf : Continuous f)
    (hstep : ∀ (x y : {x : ℕ → Z // ∀ i, p (x i) = p (x 0)}),
      p (x.val 0) = p (y.val 0) → ∀ i : ℕ,
        (∀ j, j ≠ i → x.val j = y.val j) → f x = f y)
    (u v : {x : ℕ → Z // ∀ i, p (x i) = p (x 0)})
    (h : p (u.val 0) = p (v.val 0)) : f u = f v := by
  let letters (n i : ℕ) : Z := if i < n then v.val i else u.val i
  have hletters (n i : ℕ) : p (letters n i) = p (u.val 0) := by
    by_cases hi : i < n
    · simpa only [letters, ite_eq_left hi] using (v.property i).trans h.symm
    · simpa only [letters, ite_eq_right hi] using u.property i
  let w (n : ℕ) : {x : ℕ → Z // ∀ i, p (x i) = p (x 0)} :=
    ⟨letters n, fun i ↦ (hletters n i).trans (hletters n 0).symm⟩
  have hzero : w 0 = u := Subtype.ext (funext fun i ↦ by simp [w, letters])
  have hsucc (n : ℕ) : f (w n) = f (w (n + 1)) := by
    apply hstep _ _ ((hletters n 0).trans (hletters (n + 1) 0).symm) n
    intro j hj
    change letters n j = letters (n + 1) j
    rcases lt_or_gt_of_ne hj with hlt | hgt
    · simp [letters, hlt, hlt.trans (Nat.lt_succ_self n)]
    · simp [letters, Nat.not_lt_of_ge hgt.le, Nat.not_lt_of_ge (Nat.succ_le_of_lt hgt)]
  have hcolor (n : ℕ) : f (w n) = f u := by
    induction n with
    | zero => rw [hzero]
    | succ n ih => exact (hsucc n).symm.trans ih
  have hlim : Tendsto w atTop (𝓝 v) := by
    refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun i ↦ ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop (i + 1)] with n hn
    change v.val i = letters n i
    simp [letters, Nat.lt_of_succ_le hn]
  exact tendsto_nhds_unique_of_forall tendsto_const_nhds ((hf.tendsto v).comp hlim)
    (fun n ↦ (hcolor n).symm)

end TopologyByExample.Conj5Bridge
