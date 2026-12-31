/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Blocks

/-!
# Generic blocks about prescribed samples

Choose rational endpoints independently on each axis, making
all the endpoints on that axis distinct. The blocks contain
prescribed small balls and remain in their doubles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {ι κ : Type*} {U : ι → Set Pt} {A : Nerve ι} {V : ι → Set X} {i j k : ι}

variable {l m n : Axis} {p q : Bits} {σ : Signs}

variable {P : ι → Block} {R : Block}

theorem fresh_level {L : Set ℝ} (hf : L.Finite) (ht : t < r) :
    ∃ s ∉ L, Level s ∧ t < s ∧ s < r := by
  induction L, hf using Set.Finite.induction_on generalizing r with
  | empty =>
    obtain ⟨s, h₁, h₂⟩ := exists_rat_btwn ht
    exact ⟨s, notMem_empty _, ⟨_, rfl⟩, h₁, h₂⟩
  | @insert x L _ _ ih =>
    by_cases he : t < x
    · obtain ⟨s, hs, hl, h₁, h₂⟩ := ih (lt_min he ht)
      exact ⟨_, fun h ↦ h.elim (lt_min_iff.mp h₂).1.ne hs,
        hl, h₁, (lt_min_iff.mp h₂).2⟩
    obtain ⟨s, hs, hl, h₁, h₂⟩ := ih ht
    exact ⟨_, fun h ↦ h.elim (fun hh ↦ he (hh ▸ h₁)) hs, hl, h₁, h₂⟩

theorem sample_levels {u v : ι → ℝ} (h : ∀ i, u i < v i)
    (L : Set ι) (hf : L.Finite) :
    ∃ f : ι → ℝ, InjOn f L ∧ ∀ i ∈ L, Level (f i) ∧ u i < f i ∧ f i < v i := by
  classical
  induction L, hf using Set.Finite.induction_on with
  | empty => exact ⟨fun _ ↦ 0, by simp⟩
  | @insert i L hi hf ih =>
    obtain ⟨f, h₁, h₂⟩ := ih
    obtain ⟨s, hs, hl⟩ := fresh_level (hf.image f) (h i)
    have hh : EqOn (Function.update f i s) f L :=
      fun _ hj ↦ Function.update_of_ne (ne_of_mem_of_not_mem hj hi) ..
    refine ⟨Function.update f i s, (injOn_insert hi).mpr ?_, ?_⟩
    · refine ⟨fun x hx y hy he ↦ h₁ hx hy ((hh hx).symm.trans (he.trans (hh hy))), ?_⟩
      rintro ⟨j, hj, he⟩
      rw [hh hj, Function.update_self] at he
      exact hs ⟨_, hj, he⟩
    intro j hj
    rcases mem_insert_iff.mp hj with rfl | hj'
    · rwa [Function.update_self]
    rw [hh hj']
    exact h₂ _ hj'

theorem separated_levels [Finite ι] (z : ι → ℝ) (ht : 0 < t) :
    ∃ f : ι × Bool → ℝ, Function.Injective f ∧ ∀ i,
      (Level (f (i, false)) ∧ z i - 2 * t < f (i, false) ∧ f (i, false) < z i - t) ∧
      (Level (f (i, true)) ∧ z i + t < f (i, true) ∧ f (i, true) < z i + 2 * t) := by
  let u : ι × Bool → ℝ := fun i ↦ if i.2 then z i.1 + t else z i.1 - 2 * t
  let v : ι × Bool → ℝ := fun i ↦ if i.2 then z i.1 + 2 * t else z i.1 - t
  have h (i) : u i < v i := by unfold u v; split <;> linarith
  obtain ⟨f, hf, hh⟩ := sample_levels h univ (finite_univ)
  exact ⟨_, injOn_univ.mp hf, fun _ ↦ ⟨hh _ (mem_univ _), hh _ (mem_univ _)⟩⟩

theorem generic_blocks [Finite ι] (z : ι → Pt) (ht : 0 < t) :
    ∃ P : ι → Block, Generic P ∧ ∀ i, ball (z i) t ⊆ (P i).region ∧
      (P i).region ⊆ ball (z i) (2 * t) := by
  choose f hf hh using fun l ↦ separated_levels (fun i ↦ z i l) ht
  let P : ι → Block := fun i ↦
    ⟨fun l ↦ f l (i, false), fun l ↦ f l (i, true),
      fun l ↦ by linarith [(hh l i).1.2.2, (hh l i).2.2.1],
      fun l ↦ (hh l i).1.1, fun l ↦ (hh l i).2.1⟩
  refine ⟨P, ⟨fun l _ _ he ↦ congrArg Prod.fst (hf l he),
    fun l _ _ he ↦ congrArg Prod.fst (hf l he),
    fun _ _ l he ↦ Bool.false_ne_true (congrArg Prod.snd (hf l he))⟩, fun i ↦ ⟨?_, ?_⟩⟩
  · intro a ha
    have h (l) := (dist_pi_lt_iff ht).mp (mem_ball.mp ha) l
    simp only [Real.dist_eq, abs_lt] at h
    exact ⟨fun l ↦ show f l (i, false) ≤ a l by linarith [h l, (hh l i).1.2.2],
      fun l ↦ show a l ≤ f l (i, true) by linarith [h l, (hh l i).2.2.1]⟩
  intro a ha
  refine mem_ball.mpr ((dist_pi_lt_iff (by positivity : 0 < 2 * t)).mpr fun l ↦ ?_)
  rw [Real.dist_eq, abs_lt]
  constructor
  · linarith [(hh l i).1.2.1, show f l (i, false) ≤ a l from ha.1 l]
  linarith [(hh l i).2.2.2, show a l ≤ f l (i, true) from ha.2 l]

end TopologyByExample.FixedPointIndex.Cubical
