/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Base

/-!
# Diagonal truncation in the discrete rows

For a countable family of null sequences, choose a single column cutoff
in each row that preserves almost all terms of every sequence. Truncation
fixes the entire first array and sends the tail of each discrete row to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

/-- A vector using no columns at or above the prescribed cutoff. -/
def Short (f : ℕ → ℕ) (x : G) : Prop := ∀ r k, f r ≤ k → x.val.2 r k = 0

theorem diagonal {S : Set (ℕ → G)} (hc : S.Countable)
    (hs : ∀ z ∈ S, Tendsto z atTop (𝓝 0)) :
    ∃ f : ℕ → ℕ, ∀ z ∈ S, ∀ᶠ n in atTop, Short f (z n) := by
  classical
  have : Countable S := hc.to_subtype
  obtain ⟨e,he⟩ := Countable.exists_injective_nat S
  have aux (r : ℕ) (z : S) : ∃ m, ∀ n k, m ≤ k → (z.val n).val.2 r k = 0 := by
    obtain ⟨N,hN⟩ := eventually_atTop.mp (row_zero (hs _ z.property) r)
    let B := ⋃ i ∈ Iio N, (↑((z.val i).val.2 r).support : Set ℕ)
    obtain ⟨m,hm⟩ :=
      ((finite_Iio N).biUnion fun i _ ↦ ((z.val i).val.2 r).support.finite_toSet).bddAbove
    refine ⟨m+1,fun n k hk ↦ ?_⟩
    rcases lt_or_ge n N with h | h
    · by_contra he
      have hb : k ∈ B := mem_iUnion₂.mpr ⟨n,h,Finsupp.mem_support_iff.mpr he⟩
      exact Nat.not_succ_le_self m (hk.trans (hm hb))
    · rw [hN n h]
      rfl
  choose b hb using aux
  have bd (r : ℕ) : ∃ m, ∀ z : S, e z ≤ r → b r z ≤ m := by
    obtain ⟨m,hm⟩ := (((finite_Iic r).preimage he.injOn).image (b r)).bddAbove
    exact ⟨m,fun z hz ↦ hm (mem_image_of_mem (b r) hz)⟩
  choose f hf using bd
  refine ⟨f,fun z hz ↦ ?_⟩
  let a : S := ⟨z,hz⟩
  filter_upwards [(eventually_all_finite (finite_Iio (e a))).mpr
    (fun r _ ↦ row_zero (hs z hz) r)] with n hn
  intro r k hk
  rcases lt_or_ge r (e a) with h | h
  · rw [hn r h]
    rfl
  exact hb r a n k ((hf r a h).trans hk)

/-- Clear the high columns of each row in the second summand. -/
def cut (f : ℕ → ℕ) : G →+ G where
  toFun x :=
    ⟨(x.val.1,fun r ↦ (x.val.2 r).filter (· < f r)),x.property.1,
      x.property.2.subset fun r hr h ↦ hr (by simp [h,Finsupp.filter_zero])⟩
  map_zero' := Subtype.ext (Prod.ext rfl (funext fun _ ↦ Finsupp.filter_zero _))
  map_add' _ _ := Subtype.ext (Prod.ext rfl (funext fun _ ↦ Finsupp.filter_add))

theorem cut_eq {f : ℕ → ℕ} {x : G} (h : Short f x) : cut f x = x := by
  refine Subtype.ext (Prod.ext rfl (funext fun r ↦ ?_))
  exact (Finsupp.filter_eq_self_iff _ _).mpr fun k hk ↦ lt_of_not_ge (fun he ↦ hk (h r k he))

theorem cut_rows (f : ℕ → ℕ) (r : ℕ) : ∀ᶠ k in atTop, cut f (d r k) = 0 := by
  filter_upwards [eventually_ge_atTop (f r)] with k hk
  refine Subtype.ext (Prod.ext rfl (funext fun i ↦ ?_))
  change ((d r k).val.2 i).filter (· < f i) = 0
  by_cases hi : i = r
  · subst i
    rw [d_coord,Finsupp.filter_single_of_neg (· < f r) (not_lt_of_ge hk)]
  · simp [d,hi,Finsupp.filter_zero]

theorem eventual_row_bound (x : G) : ∃ n, ∀ r ≥ n, x.val.2 r = 0 := by
  obtain ⟨m,hm⟩ := x.property.2.bddAbove
  exact ⟨m+1,fun r hr ↦ by_contra fun he ↦ Nat.not_succ_le_self m (hr.trans (hm he))⟩

end TopologyByExample.OpenProblems.Resolved.VanDouwen
