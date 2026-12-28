/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Outer
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Project
public import Mathlib.Data.Nat.Nth
public import Mathlib.Data.Nat.Pairing

/-!
# Listing variables of large coefficients

Use the natural order of the variables to enumerate those appearing
in some term above the specified threshold. Only boundedly many entries
of the enumeration can be used at a fixed threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology

variable {α : Type*} {D : Filter α} {F : α → ℕ → Series ℕ} {d : ℕ} {C : ℝ}
  {u : α → ℕ → ℕ}

/-- Variables in terms above a threshold. -/
def Heavy (f : Series ℕ) (k i : ℕ) :=
  ∃ s, i ∈ s ∧ threshold k ≤ |f s|

/-- A uniform bound for the number of variables in large terms. -/
theorem heavy_bound (d : ℕ) (C : ℝ) (k : ℕ) :
    ∃ b : ℕ, ∀ f, Weight f d C →
      ∀ s, threshold k ≤ |f s| → ∀ i ∈ s, ∃ j < b, Nat.nth (Heavy f k) j = i := by
  obtain ⟨b, hb⟩ := exists_nat_gt (C / threshold k)
  refine ⟨b * d, fun f hf s hs i hi ↦ ?_⟩
  have h := hf.large_finite (threshold_pos k)
  let T := h.toFinset
  have he (m) : m ∈ T ↔ threshold k ≤ |f m| := h.mem_toFinset
  have ht : T.card ≤ b := by
    have hu := (hf.cost T)
    have hl : (T.card : ℝ) * threshold k ≤ C :=
      by
        simpa using (Finset.sum_le_sum (s := T) (f := fun _ ↦ threshold k)
          (g := fun m ↦ |f m|) fun m hm ↦ (he m).mp hm).trans hu
    exact_mod_cast ((le_div_iff₀ (threshold_pos k)).mpr hl).trans hb.le
  let U := T.biUnion id
  have hh : (Set.ofPred (Heavy f k)).Finite := by
    apply U.finite_toSet.subset
    rintro x ⟨m, hx, hm⟩
    exact Finset.mem_biUnion.mpr ⟨m, (he _).mpr hm, hx⟩
  have hu : hh.toFinset ⊆ U := by
    intro x hx
    obtain ⟨m, hx, hm⟩ := hh.mem_toFinset.mp hx
    exact Finset.mem_biUnion.mpr ⟨m, (he _).mpr hm, hx⟩
  have hl : ∑ m ∈ T, m.card ≤ T.card * d := by
    simpa using Finset.sum_le_sum (s := T) (f := fun m ↦ m.card) (g := fun _ ↦ d)
      fun m hm ↦ le_of_not_gt fun hx ↦ by
        have hz := (he m).mp hm
        rw [hf.degree m hx, abs_zero] at hz
        exact (threshold_pos k).not_ge hz
  obtain ⟨j, hj, hj'⟩ := Nat.exists_lt_card_finite_nth_eq hh (x := i) ⟨_, hi, hs⟩
  exact ⟨_, hj.trans_le ((Finset.card_le_card hu).trans (Finset.card_biUnion_le.trans
    (hl.trans (Nat.mul_le_mul_right _ ht)))), hj'⟩

/-- One index for all variables required by a sequence. The first
component zero is reserved for the given basic variables. -/
def selectVar (a : ℕ → ℕ) (f : ℕ → Series ℕ) (j : ℕ) : ℕ :=
  let p := Nat.unpair j
  let q := Nat.unpair p.2
  if p.1 = 0 then a p.2 else Nat.nth (Heavy (f (p.1 - 1)) q.1) q.2

@[simp] theorem selectVar_basic (a : ℕ → ℕ) (f : ℕ → Series ℕ) (i : ℕ) :
    selectVar a f (Nat.pair 0 i) = a i := by simp [selectVar]

@[simp] theorem selectVar_nth (a : ℕ → ℕ) (f : ℕ → Series ℕ) (n k i : ℕ) :
    selectVar a f (Nat.pair (n + 1) (Nat.pair k i)) = Nat.nth (Heavy (f n) k) i := by
  simp [selectVar]

/-- A finite number of the selected positions covers all large terms. -/
theorem selectVar_finite {n : ℕ} (hw : ∀ᶠ x in D, Weight (F x n) d C) (u : α → ℕ → ℕ) (ε : ℝ)
    (he : 0 < ε) :
    ∃ t : Finset ℕ, ∀ᶠ x in D, ∀ s, ε ≤ |F x n s| → s ⊆ t.image (selectVar (u x) (F x)) := by
  obtain ⟨k, hk⟩ := (threshold_zero.eventually_lt_const he).exists
  obtain ⟨b, hb⟩ := heavy_bound d C k
  refine ⟨(Finset.range b).image (fun i ↦ Nat.pair (n + 1) (Nat.pair k i)),
    hw.mono fun x hx s hs i hi ↦ ?_⟩
  obtain ⟨j, hj, rfl⟩ := hb _ hx s (hk.le.trans hs) _ hi
  exact Finset.mem_image.mpr ⟨_, Finset.mem_image.mpr ⟨_, Finset.mem_range.mpr hj, rfl⟩,
    selectVar_nth ..⟩

end Walsh

end TopologyByExample.Forcing.CaptureSmall
