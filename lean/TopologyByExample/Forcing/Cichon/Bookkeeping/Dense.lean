/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.Trim
public import TopologyByExample.Forcing.Cichon.Preparation.Generic

/-!
# Dense families of refinements in a random step

One can specify a finite number of bits, include finitely many new codes
and pass an arbitrary threshold in the same strengthening. For the bit
decisions we keep a heaviest half at each position.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

open Set MeasureTheory

namespace TopologyByExample.Forcing.Preparation.Random

/-- Every bit before position m is determined throughout the set. -/
def Decides (a : Set Bits) (m : ℕ) : Prop :=
  ∀ i < m, ∀ x ∈ a, ∀ y ∈ a, x i = y i

private theorem heavy_half {a : Set Bits} (ha : IsClopen a) (m : ℕ) :
    ∃ b : Set Bits, b ⊆ a ∧ IsClopen b ∧ μ.real a / 2 ≤ μ.real b ∧
      ∀ x ∈ b, ∀ y ∈ b, x m = y m := by
  let S (z : Bool) := a ∩ {w | w m = z}
  have hc (z : Bool) : IsClopen (S z) :=
    ha.inter ((isClopen_discrete {z}).preimage (continuous_apply m))
  have e : S true ∪ S false = a := by
    ext w
    simp only [S, mem_union, mem_inter_iff, mem_ofPred]
    cases w m <;> simp
  have ht := measureReal_union_le (μ := μ) (S true) (S false)
  rw [e] at ht
  obtain ⟨z, hz⟩ : ∃ z, μ.real a / 2 ≤ μ.real (S z) := by
    by_contra! h
    linarith only [ht, h true, h false]
  exact ⟨S z, inter_subset_left, hc z, hz, fun _ hx _ hy ↦ hx.2.trans hy.2.symm⟩

private theorem heavy_part {a : Set Bits} (ha : IsClopen a) (m : ℕ) :
    ∃ b ⊆ a, IsClopen b ∧ μ.real a / 2 ^ m ≤ μ.real b ∧ Decides b m := by
  induction m with
  | zero => exact ⟨a, Subset.rfl, ha, by simp, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
  | succ m ih =>
    obtain ⟨b, hb, hc, hw, hd⟩ := ih
    obtain ⟨c, hcb, hcc, hcw, hcd⟩ := heavy_half hc m
    refine ⟨c, hcb.trans hb, hcc, ?_, ?_⟩
    · rw [pow_succ, div_mul_eq_div_div]
      exact le_trans (div_le_div_of_nonneg_right hw (by norm_num)) hcw
    · intro i hi x hx y hy
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with h | rfl
      · exact hd i h x (hcb hx) y (hcb hy)
      · exact hcd x hx y hy

variable {B : Type u} [CompleteBooleanAlgebra B] {s : Set (RealName B)}

/-- Parameters of a dense family. -/
def Ready (A : Finset s) (N m : ℕ) (p : Label s) : Prop :=
  A ⊆ p.side ∧ N ≤ p.start ∧ Decides p.base m

/-- Refine any label to meet the prescribed requirements. -/
theorem ready_dense (A : Finset s) (N m : ℕ) (p : Label s) :
    (⨆ q, ⨆ _ : Ready A N m q, (step s).rel q p) = ⊤ := by
  classical
  let u := p.side ∪ A
  have hε : 0 < (μ.real p.base / 2) / 2 ^ m := div_pos (half_pos p.pos) (by positivity)
  obtain ⟨M, hM, hm⟩ := exists_threshold (max p.start N) u.card hε
  obtain ⟨hp, hN⟩ := max_le_iff.mp hM
  apply decide_codes p.side M
  intro b g hg
  obtain ⟨c, hc, hcl, hw, hd⟩ := heavy_part (trim_clopen p g M) m
  have hl : (μ.real p.base / 2) / 2 ^ m ≤ μ.real c := by
    have ht : μ.real p.base / 2 ≤ μ.real (trim p g M) := by
      linarith only [trim_measure p g hp, p.pos]
    exact (div_le_div_of_nonneg_right ht (by positivity)).trans hw
  let q : Label s := ⟨c, hcl, u, M, hε.trans_le hl, hm.trans hl⟩
  exact le_iSup₂_of_le q ⟨Finset.subset_union_right, hN, hd⟩
    (extends_trim hg hc Finset.subset_union_left hp)

variable {C : Type v} [CompleteBooleanAlgebra C]
variable {e : CompleteLatticeHom B C} {f : Label s → C}

/-- A generic filter meets each specified family of refinements below every
condition which it contains. -/
theorem meet_ready (hf : (step s).Generic e f) (A : Finset s) (N m : ℕ) (p : Label s) :
    f p ≤ ⨆ q, ⨆ _ : Ready A N m q, f q ⊓ e ((step s).rel q p) := by
  let D (q : Label s) := ⨆ _ : Ready A N m q, (step s).rel q p
  have hd (b : Label s) : ⊤ ⊓ (step s).rel b p ≤ ⨆ q, (step s).rel q b ⊓ D q := by
    rw [← ready_dense A N m b]
    simp only [iSup_inf_eq]
    refine iSup₂_le fun q hq ↦ le_iSup_of_le q (le_inf inf_le_left ?_)
    exact le_iSup_of_le hq ((step s).trans q b p)
  have h := hf.refine D p ⊤ hd
  simpa only [map_top, inf_top_eq, D, map_iSup, inf_iSup_eq] using h

end TopologyByExample.Forcing.Preparation.Random
