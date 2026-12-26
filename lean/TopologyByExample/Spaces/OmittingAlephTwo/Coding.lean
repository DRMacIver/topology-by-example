/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.Cardinals

/-!
# Ranked branches and codes for their restrictions

The coding at each coordinate uses (2^{ℵ₁} = ℵ₂). The redundant codes of a given
family of restrictions may be chosen above any prescribed bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

/-- A branch, equipped with an independent rank. -/
abbrev Branch := Stage × (Stage → Stage)

/-- Restrict the coordinate function below a stage, retaining the rank.
Outside the restriction we use the rank as a fixed default value. -/
def cut (a : Stage) (x : Branch) : Branch :=
  (x.1, fun b ↦ if b < a then x.2 b else x.1)

theorem cut_iff {a : Stage} {x y : Branch} :
    cut a x = cut a y ↔ x.1 = y.1 ∧ ∀ b < a, x.2 b = y.2 b := by
  constructor
  · intro h
    have h1 := congrArg Prod.fst h
    refine ⟨h1, fun b hb ↦ ?_⟩
    simpa [cut, hb] using congrArg (fun z ↦ z.2 b) h
  · rintro ⟨h, hf⟩
    refine Prod.ext h (funext fun b ↦ ?_)
    by_cases hb : b < a
    · simp [cut, hb, hf b hb]
    · simp [cut, hb, h]

theorem cut_mono {a d : Stage} {x y : Branch} (h : a ≤ d) (he : cut d x = cut d y) :
    cut a x = cut a y :=
  cut_iff.mpr ⟨(cut_iff.mp he).1, fun b hb ↦ (cut_iff.mp he).2 b (hb.trans_le h)⟩

theorem cut_cut {a d : Stage} (h : a ≤ d) (x : Branch) : cut a (cut d x) = cut a x :=
  cut_iff.mpr ⟨rfl, fun _ hb ↦ ite_eq_left (hb.trans_le h)⟩

/-- Codes for restrictions, and a decoding of families of `ℵ₁` codes and one free bit. -/
structure Coding where
  /-- Number of a restriction. -/
  num : Stage → Branch → Stage
  /-- Exactly the restriction is recorded. -/
  num_eq : ∀ a x y, num a x = num a y ↔ cut a x = cut a y
  /-- Decoder for a family of numbers and a bit. -/
  read : Stage → (Idx → Stage) × Bool
  /-- Every message has arbitrarily large codes. -/
  high : ∀ (m : (Idx → Stage) × Bool) (b : Stage), ∃ c, b < c ∧ read c = m

private theorem mk_arrows (h : (2 : Cardinal.{0}) ^ ℵ₁ = aleph 2) {X : Type} (hx : #X ≤ ℵ₁) :
    #(X → Stage) ≤ aleph 2 := by
  rw [mk_arrow, lift_id, lift_id, mk_stage]
  exact (power_le_power_left (aleph0_pos.trans_le (aleph0_le_aleph _)).ne' hx).trans_eq (by
    rw [← h, ← power_mul, mul_eq_self (aleph0_le_aleph _)])

theorem exists_coding (h : (2 : Cardinal.{0}) ^ ℵ₁ = aleph 2) : Nonempty Coding := by
  classical
  have hm {X Y : Type} (x : #X ≤ aleph 2) (y : #Y ≤ aleph 2) : #(X × Y) ≤ aleph 2 := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le (aleph0_le_aleph _) x y
  have ho (a : Stage) : Nonempty ((Stage × (Iio a → Stage)) ↪ Stage) :=
    (Cardinal.le_def _ _).mp ((hm mk_stage.le (mk_arrows h (mk_stage_Iio a))).trans_eq
      mk_stage.symm)
  let e (a : Stage) := (ho a).some
  let f (a : Stage) (x : Branch) := e a (x.1, fun b ↦ x.2 b)
  have hc : #((Idx → Stage) × Bool) ≤ aleph 2 :=
    hm (mk_arrows h mk_idx.le) (mk_le_aleph0.trans (aleph0_le_aleph _))
  obtain ⟨p⟩ := (Cardinal.le_def _ _).mp ((hm hc mk_stage.le).trans_eq mk_stage.symm)
  have : Nonempty Stage := mk_ne_zero_iff.mp (by
    rw [mk_stage]; exact (aleph0_pos.trans_le (aleph0_le_aleph _)).ne')
  refine ⟨f, ?_, fun c ↦ (invFun p c).1, ?_⟩
  · intro a x y
    rw [cut_iff, show f a x = f a y ↔ _ from (e a).injective.eq_iff, Prod.mk.injEq]
    exact and_congr_right fun _ ↦ ⟨fun he b hb ↦ congrFun he ⟨b, hb⟩,
      fun hr ↦ funext fun b ↦ hr _ b.property⟩
  · intro m b
    have he : ∃ a, b < p (m, a) := by
      by_contra! hb
      have hl : #Stage ≤ #(Iic b) := Cardinal.mk_le_of_injective
        (f := fun a ↦ (⟨p (m, a), hb a⟩ : Iic b))
        (fun _ _ he ↦ (Prod.mk.inj (p.injective (congrArg Subtype.val he))).2)
      exact one_lt_two.not_ge (mk_stage.symm.trans_le (hl.trans (mk_stage_Iic b)))
    obtain ⟨a, ha⟩ := he
    exact ⟨p (m, a), ha, congrArg Prod.fst (leftInverse_invFun p.injective (m, a))⟩

end TopologyByExample.OmittingAlephTwo
