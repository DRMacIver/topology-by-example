/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Iterand.Uniform

/-!
# The poset of targets as an iterand: the order

The names of an iterand have to be given over every forcing, also over one which collapses `ω₁`.
We use the poset of targets if a given set `w` is `ω₁`, and otherwise the poset with one condition.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit TreePoset

/-- The order of the poset of targets if `w` is `ω₁`, and otherwise of the poset with one
condition. -/
def OrderAt (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) (w x y : ZFSet.{u}) :
    Prop :=
  (w = aleph1In V ∧ (targetPoset V Q).Le x y) ∨
    (w ≠ aleph1In V ∧ x = ZFSet.pair ∅ ∅ ∧ y = ZFSet.pair ∅ ∅)

/-- The order of the iterand is uniformly definable. -/
theorem uniform_orderAt : UniformQ.{u} fun V _ Q ρ ↦ OrderAt V Q (ρ 2) (ρ 0) (ρ 1) := by
  have h1 : UniformQ.{u} fun V _ _ ρ ↦ ρ 2 = aleph1In V := uniformQ_aleph1.reindex fun _ ↦ 2
  have he (i : ℕ) : UniformQ.{u} fun _ _ _ ρ ↦ ρ i = ZFSet.pair ∅ ∅ := by
    refine (UniformQ.of_uniform (.bounded (PureDelta0.bex_pair i ((PureDelta0.isEmpty 1).and
      (PureDelta0.isEmpty 0))))).of_iff fun _ _ _ ρ _ ↦ ⟨?_, fun h ↦ ⟨∅, ∅, h, rfl, rfl⟩⟩
    rintro ⟨x, y, h, hx, hy⟩
    exact h.trans (congrArg₂ _ hx hy)
  exact (h1.and uniform_le).or (h1.not.and ((he 0).and (he 1)))

variable (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) (w : ZFSet.{u})

/-- The set of conditions of `orderPoset` is in the model. -/
theorem sep_conds_mem : ZFSet.sep (fun x ↦ OrderAt V Q w x x) (conds V Q) ∈ V := by
  by_cases h : w = aleph1In V
  · have he : ZFSet.sep (fun x ↦ OrderAt V Q w x x) (conds V Q) = conds V Q :=
      ZFSet.ext fun x ↦ by
        rw [ZFSet.mem_sep]
        exact ⟨fun hx ↦ hx.1, fun hx ↦ ⟨hx, .inl ⟨h, (targetPoset V Q).le_refl _ hx⟩⟩⟩
    rw [he]
    exact conds_mem
  · have he : ZFSet.sep (fun x ↦ OrderAt V Q w x x) (conds V Q) = {ZFSet.pair ∅ ∅} :=
      ZFSet.ext fun x ↦ by
        rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        constructor
        · rintro ⟨-, ⟨hw, -⟩ | ⟨-, hx, -⟩⟩
          exacts [(h hw).elim, hx]
        · rintro rfl
          exact ⟨one_mem_conds, .inr ⟨h, rfl, rfl⟩⟩
    rw [he]
    exact singleton_mem (trans conds_mem (one_mem_conds (Q := Q)))

/-- The order of `orderPoset` is in the model. -/
theorem sep_le_mem : ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ OrderAt V Q w x y)
    (targetPoset V Q).le ∈ V := by
  by_cases h : w = aleph1In V
  · have he : ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ OrderAt V Q w x y)
        (targetPoset V Q).le = (targetPoset V Q).le := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sep]
      refine ⟨fun hx ↦ hx.1, fun hx ↦ ⟨hx, ?_⟩⟩
      obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp ((targetPoset V Q).le_subset hx)
      exact ⟨a, b, rfl, .inl ⟨h, hx⟩⟩
    rw [he]
    exact (targetPoset V Q).le_mem
  · have h1 : ZFSet.pair ∅ ∅ ∈ V := trans conds_mem (one_mem_conds (Q := Q))
    have he : ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ OrderAt V Q w x y)
        (targetPoset V Q).le = {ZFSet.pair (ZFSet.pair ∅ ∅) (ZFSet.pair ∅ ∅)} :=
      ZFSet.ext fun x ↦ by
        rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        constructor
        · rintro ⟨-, _, _, rfl, ⟨hw, -⟩ | ⟨-, rfl, rfl⟩⟩
          exacts [(h hw).elim, rfl]
        · rintro rfl
          exact ⟨(targetPoset V Q).le_refl _ one_mem_conds, _, _, rfl, .inr ⟨h, rfl, rfl⟩⟩
    rw [he]
    exact singleton_mem (pair_mem h1 h1)

/-- The poset with order `OrderAt`. -/
def orderPoset : ForcingPoset V where
  P := ZFSet.sep (fun x ↦ OrderAt V Q w x x) (conds V Q)
  le := ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ OrderAt V Q w x y) (targetPoset V Q).le
  one := ZFSet.pair ∅ ∅
  P_mem := sep_conds_mem V Q w
  le_mem := sep_le_mem V Q w
  one_mem := trans conds_mem (one_mem_conds (Q := Q))
  one_mem_P := ZFSet.mem_sep.mpr ⟨one_mem_conds, by
    by_cases h : w = aleph1In V
    exacts [.inl ⟨h, (targetPoset V Q).le_refl _ one_mem_conds⟩, .inr ⟨h, rfl, rfl⟩]⟩
  le_subset := fun z hz ↦ by
    obtain ⟨hz, a, b, rfl, h⟩ := ZFSet.mem_sep.mp hz
    have hm := ZFSet.pair_mem_prod.mp ((targetPoset V Q).le_subset hz)
    refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hm.1, ?_⟩, ZFSet.mem_sep.mpr ⟨hm.2, ?_⟩⟩
    · exact h.imp (fun h ↦ ⟨h.1, (targetPoset V Q).le_refl _ hm.1⟩) fun h ↦ ⟨h.1, h.2.1, h.2.1⟩
    · exact h.imp (fun h ↦ ⟨h.1, (targetPoset V Q).le_refl _ hm.2⟩) fun h ↦ ⟨h.1, h.2.2, h.2.2⟩
  le_refl := fun p hp ↦ by
    obtain ⟨hp, h⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨(targetPoset V Q).le_refl _ hp, _, _, rfl, h⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨h₁, _, _, he, h₂⟩ := ZFSet.mem_sep.mp h
    obtain ⟨h₃, _, _, he', h₄⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    have ht := (targetPoset V Q).le_trans h₁ h₃
    refine ZFSet.mem_sep.mpr ⟨ht, _, _, rfl, ?_⟩
    rcases h₂ with ⟨hw, -⟩ | ⟨hw, hp, -⟩
    · exact .inl ⟨hw, ht⟩
    · rcases h₄ with ⟨hw', -⟩ | ⟨-, -, hr⟩
      exacts [(hw hw').elim, .inr ⟨hw, hp, hr⟩]
  le_one := fun p hp ↦ by
    obtain ⟨hp, h⟩ := ZFSet.mem_sep.mp hp
    refine ZFSet.mem_sep.mpr ⟨(targetPoset V Q).le_one _ hp, _, _, rfl, ?_⟩
    exact h.imp (fun h ↦ ⟨h.1, (targetPoset V Q).le_one _ hp⟩) fun h ↦ ⟨h.1, h.2.1, rfl⟩

/-- The conditions of `orderPoset`. -/
theorem orderPoset_P :
    (orderPoset V Q w).P = ZFSet.sep (fun x ↦ OrderAt V Q w x x) (conds V Q) := rfl

/-- The order of `orderPoset` as a set. -/
theorem orderPoset_le : (orderPoset V Q w).le =
    ZFSet.sep (fun z ↦ ∃ x y, z = ZFSet.pair x y ∧ OrderAt V Q w x y) (targetPoset V Q).le := rfl

variable {V Q w}

/-- The order of `orderPoset` is `OrderAt`. -/
theorem orderPoset_le_iff {x y : ZFSet.{u}} : (orderPoset V Q w).Le x y ↔ OrderAt V Q w x y := by
  rw [ForcingPoset.Le, orderPoset_le, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, _, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · intro h
    refine ⟨?_, _, _, rfl, h⟩
    rcases h with ⟨-, h⟩ | ⟨-, rfl, rfl⟩
    exacts [h, (targetPoset V Q).le_refl _ one_mem_conds]

/-- Two posets with the same order and largest element are equal. -/
theorem poset_ext {A B : ForcingPoset V} (hP : A.P = B.P) (hl : A.le = B.le)
    (ho : A.one = B.one) : A = B := by
  cases A
  cases B
  simp only at hP hl ho
  subst hP hl ho
  rfl

/-- For the correct value of `ω₁`, `orderPoset` is the poset of targets. -/
theorem orderPoset_aleph1 : orderPoset V Q (aleph1In V) = targetPoset V Q := by
  refine poset_ext (ZFSet.ext fun x ↦ ?_) (ZFSet.ext fun z ↦ ?_) rfl
  · rw [orderPoset_P, ZFSet.mem_sep]
    exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, .inl ⟨rfl, (targetPoset V Q).le_refl _ h⟩⟩⟩
  · rw [orderPoset_le, ZFSet.mem_sep]
    refine ⟨fun h ↦ h.1, fun h ↦ ⟨h, ?_⟩⟩
    obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp ((targetPoset V Q).le_subset h)
    exact ⟨a, b, rfl, .inl ⟨rfl, h⟩⟩

end TopologyByExample.Forcing.EightModels.Mixed
