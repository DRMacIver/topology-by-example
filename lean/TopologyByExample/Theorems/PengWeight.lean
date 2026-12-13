/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PengWalk

/-!
# Coherence and finite fibres of the Peng–Wu weight

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

open OpenProblems.Solutions.MooreLSpace

namespace PengWu

theorem weight_lt_eq {α β : Ω} (h : α < β) :
    weight α β = max (ladder β ∩ Iio α).ncard (weight α (walk α β)) := by
  rw [weight, WellFounded.fix_eq, dite_eq_left h]
  rfl

private theorem finite_steps (β : Ω) (n : ℕ) :
    {c ∈ ladder β | c < β ∧ (ladder β ∩ Iio c).ncard ≤ n}.Finite := by
  let rank (c : Ω) := (ladder β ∩ Iio c).ncard
  have hlt {c d : Ω} (hc : c ∈ ladder β) (hd : d < β) (h : c < d) : rank c < rank d := by
    apply ncard_lt_ncard _ (finite_ladder_inter hd)
    exact ⟨inter_subset_inter_right _ (Iio_subset_Iio h.le), fun he ↦
      (lt_irrefl c) (he (show c ∈ ladder β ∩ Iio d from ⟨hc, h⟩)).2⟩
  apply Set.Finite.of_finite_image (f := rank) ((finite_Iic n).subset ?_)
  · intro c hc d hd he
    exact le_antisymm (le_of_not_gt (fun h ↦ (hlt hd.1 hc.2.1 h).ne he.symm))
      (le_of_not_gt (fun h ↦ (hlt hc.1 hd.2.1 h).ne he))
  · rintro _ ⟨c, hc, rfl⟩
    exact hc.2.2

theorem finite_weight_le (β : Ω) (n : ℕ) :
    {α | α < β ∧ weight α β ≤ n}.Finite := by
  induction β using WellFoundedLT.induction with
  | _ β ih =>
    refine ((finite_steps β n).biUnion (fun c hc ↦
      (ih c hc.2.1).insert c)).subset ?_
    rintro α ⟨h, hle⟩
    rw [weight_lt_eq h, max_le_iff] at hle
    have he : ladder β ∩ Iio (walk α β) ⊆ ladder β ∩ Iio α := by
      rintro d ⟨hd, hdw⟩
      exact ⟨hd, lt_of_not_ge fun h' ↦ hdw.not_ge (walk_le hd h')⟩
    exact mem_biUnion ⟨(walk_mem h).1, walk_lt h,
      (ncard_le_ncard he (finite_ladder_inter h)).trans hle.1⟩
      ((le_walk h).eq_or_lt.imp_right fun hlt ↦ ⟨hlt, hle.2⟩)

private theorem finite_weight_ne (β μ : Ω) (h : μ < β) :
    {α | α < μ ∧ weight α β ≠ weight α μ}.Finite := by
  induction β using WellFoundedLT.induction generalizing μ with
  | _ β ih =>
    let C := insert (walk μ β) (ladder β ∩ Iio μ)
    have hf : C.Finite := (finite_ladder_inter h).insert _
    have hdiff (c : Ω) (hc : c ∈ C) :
        {α | α < c ∧ α < μ ∧ weight α c ≠ weight α μ}.Finite := by
      have hcβ : c < β := by
        rcases hc with rfl | hc
        · exact walk_lt h
        · exact lt_trans hc.2 h
      rcases lt_trichotomy c μ with h' | rfl | h'
      · exact (ih μ h c h').subset fun _ ha ↦ ⟨ha.1, Ne.symm ha.2.2⟩
      · simp
      · exact (ih c hcβ μ h').subset fun _ ha ↦ ha.2
    refine ((finite_weight_le μ (ladder β ∩ Iio μ).ncard).union
      (hf.union (hf.biUnion hdiff))).subset ?_
    rintro α ⟨ha, hne⟩
    have hab := ha.trans h
    have hc : walk α β ∈ C := by
      rcases lt_or_ge (walk α β) μ with h' | h'
      · exact Or.inr ⟨(walk_mem hab).1, h'⟩
      · exact Or.inl (le_antisymm (walk_le (walk_mem h).1 (ha.le.trans (le_walk h)))
          (walk_le (walk_mem hab).1 h'))
    by_cases hn : weight α μ ≤ (ladder β ∩ Iio μ).ncard
    · exact Or.inl ⟨ha, hn⟩
    right
    rcases (le_walk hab).eq_or_lt with e | hlt
    · exact Or.inl (e.symm ▸ hc)
    refine Or.inr (mem_biUnion hc ⟨hlt, ha, fun he ↦ hne ?_⟩)
    rw [weight_lt_eq hab, he]
    exact max_eq_right ((ncard_le_ncard
      (inter_subset_inter_right _ (Iio_subset_Iio ha.le)) (finite_ladder_inter h)).trans
        (le_of_not_ge hn))

/-- The walk weights form a coherent family of finite-to-one maps. -/
theorem weight_coherent : CoherentFTO (fun b a ↦ weight a b) :=
  ⟨finite_weight_le, finite_weight_ne⟩

end PengWu

end TopologyByExample
