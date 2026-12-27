/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LiftStages

/-!
# Recursion through the requirements

Any enumeration of the requirements by a well order with countable
initial segments suffices. The continuum hypothesis will be used only
to obtain such an enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Lift

variable {ι : Type*} [LinearOrder ι]

theorem exists_next [Countable ι] (B : ι → Stage) (d : Requirement) :
    ∃ D : Stage, Monotone (fun i ↦ (B i).val) →
      (∀ i, (B i).val ⊆ D.val) ∧ Meets D.val d := by
  by_cases hm : Monotone fun i ↦ (B i).val
  · obtain ⟨D, hD, hd⟩ := exists_step ⟨_, collect_good hm, collect_countable B⟩ d
    exact ⟨D, fun _ ↦ ⟨fun i ↦ (subset_collect B i).trans hD, hd⟩⟩
  exact ⟨⟨constants, constants_good, countable_range _⟩, fun h ↦ (hm h).elim⟩

variable [WellFoundedLT ι] (hc : ∀ a : ι, (Iio a).Countable) (d : ι → Requirement)

/-- The stage at a given index, including its own requirement. -/
def stages : ι → Stage :=
  wellFounded_lt.fix fun a old ↦
    have := (hc a).to_subtype
    (exists_next (fun b : Iio a ↦ old b b.property) (d a)).choose

theorem stages_spec (a : ι) :
    (∀ b < a, (stages hc d b).val ⊆ (stages hc d a).val) ∧ Meets (stages hc d a).val (d a) := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    let B := fun b : Iio a ↦ stages hc d b.val
    have := (hc a).to_subtype
    have he : stages hc d a = (exists_next B (d a)).choose := by
      rw [stages, WellFounded.fix_eq]
      rfl
    have hm : Monotone (fun b ↦ (B b).val) := by
      intro b c h
      rcases lt_or_eq_of_le h with h | rfl
      · exact (ih c c.property).1 b h
      exact Subset.rfl
    have hs := (exists_next B (d a)).choose_spec hm
    rw [← he] at hs
    exact ⟨fun b hb ↦ hs.1 ⟨b, hb⟩, hs.2⟩

include hc in
theorem collect_meets (hd : Surjective d) :
    ∃ B, Good B ∧ ∀ p, Meets B p := by
  have hm : Monotone (fun a ↦ (stages hc d a).val) := by
    intro a b h
    rcases lt_or_eq_of_le h with h | rfl
    · exact (stages_spec hc d b).1 a h
    exact Subset.rfl
  refine ⟨_, collect_good hm, ?_⟩
  intro p
  obtain ⟨i, rfl⟩ := hd p
  obtain ⟨ht, f, hf, hs⟩ := (stages_spec hc d i).2
  exact ⟨image_mono (subset_collect _ i) ht, f, subset_collect _ i hf, hs⟩

/-- A Boolean lift with distinct formal endpoints. -/
structure Solution (B : Set Potential) : Prop extends Good B where
  covers : (subgroup : Set Bits) ⊆ cut '' B
  separates {x y : Point} : x ≠ y → ∃ f ∈ B, f x ≠ f y

theorem solution_of_meets {B : Set Potential} (hB : Good B) (hp : ∀ p, Meets B p) :
    Solution B := by
  have h (x y : Point) (hne : x.1 ≠ y.1) : ∃ f ∈ B, f x ≠ f y := by
    obtain ⟨f, hf, hs⟩ := (hp (⟨1, one_mem_subgroup⟩, x, y)).2
    exact ⟨f, hf, hs hne⟩
  have hs : (subgroup : Set Bits) ⊆ cut '' B := by
    let x : Point := (basisPoint 0, false)
    exact fun g hg ↦ (hp (⟨g, hg⟩, x, x)).1
  refine ⟨hB, hs, ?_⟩
  rintro ⟨i, s⟩ ⟨j, t⟩ hne
  rcases eq_or_ne i j with rfl | hij
  · obtain ⟨f, hf, he⟩ := hs one_mem_subgroup
    have hn : f (i, false) ≠ f (i, true) := by
      intro h'
      have hv : f (i, false) + f (i, true) = 1 := congrFun he i
      rw [h', ZModModule.add_self] at hv
      exact zero_ne_one hv
    refine ⟨f, hf, ?_⟩
    cases s <;> cases t
    · exact (hne rfl).elim
    · exact hn
    · exact hn.symm
    · exact (hne rfl).elim
  exact h _ _ hij

end Lift

end TopologyByExample.ConnectedCuts.Boolean
