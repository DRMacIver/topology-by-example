/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSparse
public import TopologyByExample.Spaces.LadderSystemOrdinalExamples

/-!
# A locally compact ladder space with a small but non-Gδ diagonal

Use cofinal sequences on the countable limit ordinals, as in
Gruenhage, *Spaces having a small diagonal*, Theorem 5.2.
Repeated pressing down produces an infinite monochromatic set
with finite coordinate images for any colouring by natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Order

namespace TopologyByExample.LadderSystems.Coordinates

open DowkerAlephTwo

/-- The nth coordinate of a cofinal sequence at each countable limit ordinal. -/
def coord (n : ℕ) (a : FirstTips) : Omega1 := (firstLadders a).rung n

private theorem large_cof : ℵ₀ < Order.cof Omega1 := by
  have hc : Order.cof Omega1 = ℵ₁ := (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord
  exact aleph0_lt_aleph_one.trans_eq hc.symm

private theorem uncountable_coordinate (H : Set FirstTips) (h : ¬ H.Countable) :
    ∃ n, ¬ (coord n '' H).Countable := by
  by_contra! hc
  obtain ⟨b, hb⟩ := bounded ((countable_iUnion hc).le_aleph0.trans_lt large_cof)
  apply h
  apply Set.Countable.mono _ (((countable_Iio_omega1 b).insert b).preimage Subtype.val_injective)
  intro a ha
  have he : a.val ≤ b := le_of_not_gt fun hgt ↦ by
    obtain ⟨n, hn⟩ := (firstLadders a).cofinal b hgt
    exact hn.not_ge (hb _ (mem_iUnion.mpr ⟨n, mem_image_of_mem _ ha⟩)).le
  exact he.eq_or_lt

private abbrev StationaryPart := {S : Set FirstTips // IsStationary (Subtype.val '' S)}

private theorem press (n : ℕ) (S : StationaryPart) :
    ∃ T : StationaryPart, T.val ⊆ S.val ∧ ∃ b, ∀ a ∈ T.val, coord n a = b := by
  classical
  have hc : Order.cof Omega1 = ℵ₁ := (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord
  have : IsRegularCardinalOrder Omega1 := ⟨by rw [hc, Ordinal.type_toType]⟩
  let f (a : Omega1) := if h : a ∈ limits Omega1 then coord n ⟨a, h⟩ else a
  have hf (a : FirstTips) : f a.val = coord n a := by simp [f, a.property]
  have hr : ∀ x ∈ Subtype.val '' S.val, f x < x := by
    rintro _ ⟨a, _, rfl⟩
    rw [hf]
    exact (firstLadders a).below n
  obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton large_cof.ne' S.property hr
  let T := {a ∈ S.val | coord n a = b}
  have ht : IsStationary (Subtype.val '' T) := by
    refine hb.mono ?_
    rintro _ ⟨⟨a, ha, rfl⟩, he⟩
    exact ⟨a, ⟨ha, (hf a).symm.trans he⟩, rfl⟩
  exact ⟨⟨T, ht⟩, fun _ ha ↦ ha.1, b, fun _ ha ↦ ha.2⟩

private theorem choose_increasing (S : ℕ → StationaryPart) :
    ∃ f : ℕ → FirstTips, StrictMono f ∧ ∀ n, f n ∈ (S n).val := by
  have := noMaxOrder_of_cof large_cof
  obtain ⟨_, a, ha, rfl⟩ := (S 0).property.nonempty
  have step (n : ℕ) (b : FirstTips) : ∃ c ∈ (S (n + 1)).val, b < c := by
    obtain ⟨d, hd⟩ := exists_gt b.val
    obtain ⟨_, ⟨c, hc, rfl⟩, he⟩ := (S (n + 1)).property.isCofinal d
    exact ⟨c, hc, hd.trans_le he⟩
  choose next hnext hlt using step
  let f : ℕ → FirstTips := Nat.rec a next
  refine ⟨f, strictMono_nat_of_lt_succ (fun n ↦ hlt n (f n)), ?_⟩
  rintro (_ | n)
  · exact ha
  exact hnext n (f n)

private theorem monochromatic (r : FirstTips → ℕ) :
    ∃ k D, D.Infinite ∧ Small coord D ∧ ∀ u ∈ D, r u = k := by
  let F (k : ℕ) := {a : FirstTips | r a = k}
  have hs : IsStationary (⋃ k, Subtype.val '' F k) := by
    refine first_limits_stationary.mono fun a ha ↦ ?_
    let b : FirstTips := ⟨a, ha⟩
    exact mem_iUnion.mpr ⟨r b, b, rfl, rfl⟩
  obtain ⟨k, hk⟩ := (isStationary_iUnion_iff_of_countable large_cof.ne').mp hs
  choose child hsub b hb using press
  let S : ℕ → StationaryPart := Nat.rec ⟨F k, hk⟩ child
  have hm : Antitone (fun n ↦ (S n).val) := antitone_nat_of_succ_le fun n ↦ hsub n (S n)
  obtain ⟨f, hf, ht⟩ := choose_increasing S
  refine ⟨k, range f, infinite_range_of_injective hf.injective, ?_, ?_⟩
  · intro n
    refine (((finite_Iic n).image (coord n ∘ f)).insert (b n (S n))).subset ?_
    rintro _ ⟨_, ⟨m, rfl⟩, rfl⟩
    rcases le_or_gt m n with h | h
    · exact .inr ⟨m, h, rfl⟩
    exact .inl (hb n (S n) _ (hm h (ht m)))
  rintro _ ⟨m, rfl⟩
  exact hm (Nat.zero_le m) (ht m)

/-- Double the nodes of the chosen maximal family with finite coordinate images. -/
abbrev exampleSystem := (system coord).doubleNodes

/-- There are uncountably many nodes. -/
theorem example_uncountable : ¬ Countable (FirstTips × Fin 2) := by
  intro _
  have : Countable FirstTips := Function.Injective.countable
    (f := fun a : FirstTips ↦ (a, (0 : Fin 2))) fun _ _ h ↦ congrArg Prod.fst h
  exact aleph0_lt_aleph_one.not_ge (first_size.symm.trans_le mk_le_aleph0)

/-- The thinning criterion for a small diagonal holds. -/
theorem example_thin : exampleSystem.Thin := thin coord uncountable_coordinate

/-- The grading needed for a Gδ diagonal fails. -/
theorem example_ungraded : ¬ exampleSystem.Graded := not_graded coord monochromatic

end TopologyByExample.LadderSystems.Coordinates
