/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSpread.Order
import TopologyByExample.Theorems.TinyBundle004
import Mathlib.Tactic.TypeStar

/-!
# Ordered blocks of conditions

Thin an uncountable family to a Δ-system agreeing on its root. Its remaining
supports can be taken in increasing order and of constant finite size.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ChoquetSpread

variable {X : Type*} [TopologicalSpace X]

open Cardinal

private theorem ordered {α : Type} {B : Set α} (hb : ¬ B.Countable)
    (s : α → Finset OmegaOne) (R : Finset OmegaOne)
    (hd : B.Pairwise fun a b ↦ Disjoint (s a \ R) (s b \ R)) :
    ∃ f : OmegaOne → α, (∀ i, f i ∈ B) ∧ ∀ i j, i < j → f i ≠ f j ∧
      ∀ a ∈ s (f i), ∀ b ∈ s (f j) \ R, a < b := by
  classical
  have step (i : OmegaOne) (g : ∀ j < i, α) :
      ∃ p ∈ B, ∀ j, ∀ h : j < i, g j h ≠ p ∧
        ∀ a ∈ s (g j h), ∀ b ∈ s p \ R, a < b := by
    let T := range fun j : Iio i ↦ g j j.property
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    have ht : T.Countable := countable_range _
    let D := ⋃ q ∈ T, ⋃ a ∈ s q, Iic a
    have hc : D.Countable := ht.biUnion fun q _ ↦
      (s q).finite_toSet.countable.biUnion fun a _ ↦ OmegaOne.countable_Iic a
    let E (a : OmegaOne) := {q ∈ B | a ∈ s q \ R}
    have he (a) : (E a).Subsingleton := by
      intro q hq r hr
      by_contra hn
      exact Finset.disjoint_left.mp (hd hq.1 hr.1 hn) hq.2 hr.2
    have hn : ¬ B ⊆ T ∪ ⋃ a ∈ D, E a :=
      fun h ↦ hb ((ht.union (hc.biUnion fun a _ ↦ (he a).countable)).mono h)
    obtain ⟨p, hp, hn⟩ := not_subset.mp hn
    refine ⟨p, hp, fun j h ↦ ⟨?_, ?_⟩⟩
    · exact fun e ↦ hn (Or.inl ⟨⟨j, h⟩, e⟩)
    · intro a ha b hb'
      by_contra! hle
      exact hn (Or.inr (mem_iUnion₂.mpr ⟨b, mem_iUnion₂.mpr
        ⟨g j h, ⟨⟨j, h⟩, rfl⟩, mem_iUnion₂.mpr ⟨a, ha, hle⟩⟩, hp, hb'⟩))
  let next (i : OmegaOne) (g : ∀ j < i, α) := (step i g).choose
  let f : OmegaOne → α := wellFounded_lt.fix next
  have h (i : OmegaOne) : f i ∈ B ∧ ∀ j < i, f j ≠ f i ∧
      ∀ a ∈ s (f j), ∀ b ∈ s (f i) \ R, a < b := by
    have he : f i = next i (fun j _ ↦ f j) := wellFounded_lt.fix_eq next i
    rw [he]
    have hw := (step i (fun j _ ↦ f j)).choose_spec
    exact ⟨hw.1, fun j hj ↦ hw.2 j hj⟩
  exact ⟨f, fun i ↦ (h i).1, fun i j hlt ↦ (h j).2 i hlt⟩

/-- Thin to a sequence of ordered blocks. -/
theorem blocks {O : Set X} {P : Plan O} {A : Set (Cond P)} (ha : ¬ A.Countable) :
    ∃ (R : Finset OmegaOne) (k : ℕ) (f : OmegaOne → Cond P),
      (∀ i, f i ∈ A) ∧ (∀ i, R ⊆ (f i).s) ∧ (∀ i, ((f i).s \ R).card = k) ∧
      (∀ i j, ∀ a ∈ R, (f i).l a = (f j).l a) ∧
      ∀ i j, i < j → f i ≠ f j ∧ ∀ a ∈ (f i).s, ∀ b ∈ (f j).s \ R, a < b := by
  classical
  obtain ⟨S, hs, hc, R, hr, hd⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one (aleph_one_le_iff.mpr (not_le.mp (mt le_aleph0_iff_set_countable.mp ha)))
    Cond.s
  let key (p : Cond P) := ((p.s \ R).card, fun a : R ↦ p.l a)
  obtain ⟨⟨k, w⟩, hw⟩ := Morita.exists_fiber_card_le isRegular_aleph_one hc key
    (mk_le_aleph0.trans_lt aleph0_lt_aleph_one)
  have hb := mt le_aleph0_iff_set_countable.mpr (aleph_one_le_iff.mp hw).not_ge
  obtain ⟨f, hf, hlt⟩ := ordered hb Cond.s R (hd.mono inter_subset_left)
  have he (i) : key (f i) = (k, w) := (hf i).2
  refine ⟨R, k, f, fun i ↦ hs (hf i).1, fun i ↦ hr _ (hf i).1,
    fun i ↦ congrArg Prod.fst (he i), ?_, hlt⟩
  intro i j a ha'
  exact congrFun (congrArg Prod.snd ((he i).trans (he j).symm)) ⟨a, ha'⟩

end TopologyByExample.ChoquetSpread
