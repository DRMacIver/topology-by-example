/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Coding

/-!
# Simultaneous approximations at countable limits

At a countable limit stage we work only with branches whose earlier coordinates and
restriction codes stay below the stage. Any small collection of branches has arbitrarily
late such stages in common. Under CH the set of distinct restrictions there has size at
most ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

/-- A sequence cofinal in the strict sense. -/
def Ladder (d : Stage) : Prop :=
  ∃ u : ℕ → Stage, (∀ n, u n < d) ∧ ∀ a < d, ∃ n, a < u n

namespace Coding

/-- The tests for a branch to be treated at a given stage. -/
structure Active (C : Coding) (d : Stage) (x : Branch) : Prop where
  /-- We use only stages of countable cofinality. -/
  ladder : Ladder d
  /-- The rank is small. -/
  rank : x.1 < d
  /-- The earlier coordinates are small. -/
  value : ∀ a < d, x.2 a < d
  /-- The earlier restrictions have small numbers. -/
  number : ∀ a < d, C.num a x < d

variable {C : Coding} {d : Stage} {x y : Branch}

theorem Active.congr (hx : C.Active d x) (h : cut d x = cut d y) : C.Active d y := by
  refine ⟨hx.ladder, (cut_iff.mp h).1.symm.trans_lt hx.rank, fun a ha ↦ ?_, fun a ha ↦ ?_⟩
  · exact ((cut_iff.mp h).2 a ha).symm.trans_lt (hx.value a ha)
  · exact ((C.num_eq a x y).mpr (cut_mono ha.le h)).symm.trans_lt (hx.number a ha)

/-- The restrictions actually seen at the stage. -/
def rows (C : Coding) (d : Stage) : Set Branch := {x | C.Active d x ∧ cut d x = x}

theorem Active.mem_rows (hx : C.Active d x) : cut d x ∈ C.rows d :=
  ⟨hx.congr (cut_cut le_rfl x).symm, cut_cut le_rfl x⟩

/-- A ladder of restriction codes determines the whole restriction. -/
theorem mk_rows (C : Coding) (h : (𝔠 : Cardinal.{0}) = ℵ₁) (d : Stage) :
    #(C.rows d) ≤ ℵ₁ := by
  by_cases hd : Ladder d
  · obtain ⟨u, hu, hv⟩ := hd
    let f (x : C.rows d) (n : ℕ) : Iio d :=
      ⟨C.num (u n) x, x.property.1.number _ (hu n)⟩
    have hf : Injective f := by
      intro x y he
      have ht (n) : cut (u n) x = cut (u n) y :=
        (C.num_eq _ _ _).mp (congrArg Subtype.val (congrFun he n))
      apply Subtype.ext
      refine x.property.2.symm.trans (Eq.trans ?_ y.property.2)
      refine cut_iff.mpr ⟨(cut_iff.mp (ht 0)).1, fun a ha ↦ ?_⟩
      obtain ⟨n, hn⟩ := hv a ha
      exact (cut_iff.mp (ht n)).2 a hn
    refine (mk_le_of_injective hf).trans ?_
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right ((mk_stage_Iio d).trans_eq h.symm)).trans_eq
      (continuum_power_aleph0.trans h)
  · have he : C.rows d = ∅ := eq_empty_of_forall_notMem fun _ hx ↦ hd hx.1.ladder
    simp [he]

/-- Arbitrarily late common stages for any family of size at most `ℵ₁`. -/
theorem simultaneous (C : Coding) {s : Set Branch} (hs : #s ≤ ℵ₁) (a : Stage) :
    ∃ d, a < d ∧ ∀ x ∈ s, C.Active d x := by
  have step (b : Stage) : ∃ c, b < c ∧ ∀ x ∈ s, x.1 < c ∧
      ∀ j ≤ b, x.2 j < c ∧ C.num j x < c := by
    obtain ⟨r, hr⟩ := stage_bound (mk_prod_one hs (mk_stage_Iic b))
      fun p ↦ max p.1.val.1 (max (p.1.val.2 p.2) (C.num p.2 p.1.val))
    obtain ⟨t, ht⟩ := stage_bound (X := Unit) (mk_le_aleph0.trans (aleph0_le_aleph _))
      fun _ ↦ b
    refine ⟨max r t, (ht ()).trans_le (le_max_right _ _), fun x hx ↦ ?_⟩
    have he (j) (hj : j ≤ b) : x.1 < max r t ∧ x.2 j < max r t ∧
        C.num j x < max r t := by
      have hl := (hr (⟨x, hx⟩, ⟨j, hj⟩)).trans_le (le_max_left r t)
      simpa only [max_lt_iff] using hl
    exact ⟨(he b le_rfl).1, fun j hj ↦ (he j hj).2⟩
  choose g hg hp using step
  let u (n : ℕ) := g^[n] a
  have he (n) : u (n + 1) = g (u n) := iterate_succ_apply' _ _ _
  have hn : #ℕ ≤ ℵ₁ := mk_le_aleph0.trans (aleph0_le_aleph _)
  obtain ⟨d, hd, hm⟩ := wellFounded_lt.has_min {d | ∀ n, u n < d} (stage_bound hn u)
  have hv (b) (hb : b < d) : ∃ n, b < u n := by
    have hx : ¬ ∀ n, u n < b := fun h ↦ hm _ h hb
    obtain ⟨n, hn⟩ := not_forall.mp hx
    exact ⟨n + 1, (le_of_not_gt hn).trans_lt ((hg _).trans_eq (he n).symm)⟩
  refine ⟨d, hd 0, fun x hx ↦ ⟨⟨u, hd, hv⟩, (hp a x hx).1.trans (hd 1), ?_, ?_⟩⟩
  · intro b hb
    obtain ⟨n, hn⟩ := hv b hb
    exact ((hp (u n) x hx).2 b hn.le).1.trans ((he n).symm.trans_lt (hd _))
  · intro b hb
    obtain ⟨n, hn⟩ := hv b hb
    exact ((hp (u n) x hx).2 b hn.le).2.trans ((he n).symm.trans_lt (hd _))

end Coding

end TopologyByExample.OmittingAlephTwo
