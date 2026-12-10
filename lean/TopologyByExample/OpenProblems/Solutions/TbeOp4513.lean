/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4517

/-!
# Ball selectability depends on the compatible metric

Problem TBE-OP-4513 (V. Gutev, *Selections and hyperspaces*, Recent Progress in General Topology
III, Problem 5.30) asks for a strongly zero-dimensional metrizable space with two compatible
metrics `d` and `ρ` such that `ℱ(X)` has a `τ_{B(d)}`-continuous selection but no
`τ_{B(ρ)}`-continuous selection. On the space of `TbeOp4517.Levels`, the ordered metric admits
one (`TbeOp4517.continuous_ball`). For the plain metric, in which distinct points have distance
the sum of their heights, the Ball hyperspace does not separate a singleton on level zero from
the shrinking cylinders of level-zero points that agree with its label on an initial segment.
There are only countably many cylinders, so a continuous selection would have to take each of
the uncountably many isolated values on one of them.

The construction and proof were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4513

open TbeOp4517 Point

private abbrev X := Point false
private abbrev Hyp := VietorisHyperspace X

private def copy {b c : Bool} : Point b → Point c
  | tip => tip
  | node n a => node n a

private theorem continuous_copy (b c : Bool) : Continuous (@copy b c) := by
  apply continuous_def.mpr
  intro U hU
  apply open_iff_tip.mpr
  intro ht
  obtain ⟨r, hr, hs⟩ := open_iff_tip.mp hU ht
  refine ⟨r, hr, fun x hx ↦ hs _ ?_⟩
  cases x <;> exact hx

private def betweenMetrics : Point true ≃ₜ Point false where
  toFun := copy
  invFun := copy
  left_inv := by rintro (_ | ⟨_, _⟩) <;> rfl
  right_inv := by rintro (_ | ⟨_, _⟩) <;> rfl
  continuous_toFun := continuous_copy _ _
  continuous_invFun := continuous_copy _ _

private def bits (a : Label) : Set ℕ := a

private def pattern (a : Label) (n : ℕ) : Finset ℕ := by
  classical
  exact (Finset.range n).filter (fun k ↦ k ∈ bits a)

private theorem mem_pattern (a : Label) (n k : ℕ) :
    k ∈ pattern a n ↔ k < n ∧ k ∈ bits a := by
  classical
  simp [pattern]

private def cylinder (n : ℕ) (p : Finset ℕ) : Hyp := by
  classical
  let C : Set X := {x | ∃ a : Label, x = node 0 a ∧
    ∀ k < n, k ∈ bits a ↔ k ∈ p}
  refine ⟨C, isOpen_compl_iff.mp (open_iff_tip.mpr ?_), ?_⟩
  · intro _
    refine ⟨1, zero_lt_one, ?_⟩
    rintro _ hx ⟨a, rfl, _⟩
    simp [height, weight] at hx
  · exact ⟨node 0 (p : Set ℕ), (p : Set ℕ), rfl, fun _ _ ↦ Iff.rfl⟩

private theorem mem_own_cylinder (a : Label) (n : ℕ) :
    node 0 a ∈ (cylinder n (pattern a n)).val :=
  ⟨a, rfl, fun k hk ↦ by simp [mem_pattern, hk]⟩

private theorem eventually_omit (a : Label) {x : X} (hx : x ≠ node 0 a) :
    ∀ᶠ n : ℕ in atTop, x ∉ (cylinder n (pattern a n)).val := by
  cases x with
  | tip => exact Eventually.of_forall fun _ ⟨_, e, _⟩ ↦ by cases e
  | node m b =>
    by_cases hm : m = 0
    · subst m
      have hd : ∃ k : ℕ, ¬ (k ∈ bits b ↔ k ∈ bits a) := by
        by_contra! he
        exact hx (congrArg (node 0) (Set.ext he))
      obtain ⟨k, hk⟩ := hd
      filter_upwards [eventually_gt_atTop k] with n hkn
      rintro ⟨c, he, h⟩
      obtain rfl := (Point.node.inj he).2
      exact hk ((h k hkn).trans (by simp [mem_pattern, hkn]))
    · refine Eventually.of_forall fun _ ⟨_, he, _⟩ ↦ hm (Point.node.inj he).1

private def singletonHyp (a : Label) : Hyp :=
  ⟨{node 0 a}, isClosed_singleton, singleton_nonempty _⟩

private theorem tendsto_singleton (a : Label) :
    Tendsto (fun n ↦ cylinder n (pattern a n)) atTop
      (@nhds Hyp (ballHyperTopology X) (singletonHyp a)) := by
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro S (⟨U, _, rfl⟩ | ⟨U, _, ⟨m, c, r, hr, hballs⟩, rfl⟩) hF
  · obtain ⟨x, rfl, hx⟩ := hF
    exact Eventually.of_forall fun n ↦ ⟨_, mem_own_cylinder a n, hx⟩
  · have ha : node 0 a ∈ U := hF rfl
    have hout (i : Fin m) : r i < dist (node 0 a) (c i) := by
      apply lt_of_not_ge
      intro h
      exact (hballs ▸ mem_iUnion.mpr ⟨i, h⟩ : node 0 a ∈ Uᶜ) ha
    have hne (i : Fin m) : c i ≠ node 0 a := by
      intro he
      have := hout i
      rw [he, dist_self] at this
      exact (hr i).not_gt this
    filter_upwards [eventually_all.mpr (fun i ↦ eventually_omit a (hne i))] with n hn
    intro x hx
    by_contra hxU
    have hxK : x ∈ Uᶜ := hxU
    rw [hballs] at hxK
    obtain ⟨i, hi⟩ := mem_iUnion.mp hxK
    have hxc : x ≠ c i := fun h ↦ hn i (h ▸ hx)
    obtain ⟨d, rfl, _⟩ := hx
    have h := hout i
    rw [dist_plain (Ne.symm (hne i))] at h
    change dist (node 0 d) (c i) ≤ r i at hi
    rw [dist_plain hxc] at hi
    exact h.not_ge hi

private theorem no_selection :
    ¬ ∃ s : Hyp → X, @Continuous Hyp X (ballHyperTopology X) _ s ∧ ∀ F, s F ∈ F.val := by
  rintro ⟨s, hs, hmem⟩
  let : TopologicalSpace Hyp := ballHyperTopology X
  have hsur (a : Label) : node 0 a ∈ range (fun p : ℕ × Finset ℕ ↦ s (cylinder p.1 p.2)) := by
    have hval : s (singletonHyp a) = node 0 a := hmem (singletonHyp a)
    have ht := (@Continuous.continuousAt _ _ (ballHyperTopology X) _ _ (singletonHyp a) hs).tendsto
    have hev : ∀ᶠ n : ℕ in atTop, s (cylinder n (pattern a n)) ∈ ({node 0 a} : Set X) :=
      (ht.comp (tendsto_singleton a)) ((isOpen_node 0 a).mem_nhds hval)
    obtain ⟨n, hn⟩ := hev.exists
    exact ⟨⟨n, pattern a n⟩, hn⟩
  let R := range (fun p : ℕ × Finset ℕ ↦ s (cylinder p.1 p.2))
  have : Countable R := (countable_range _).to_subtype
  apply not_countable (α := Label)
  exact Function.Injective.countable (f := fun a ↦ (⟨node 0 a, hsur a⟩ : R))
    (by intro a c e; simpa using congrArg Subtype.val e)

/-- The Ball hyperspaces of two compatible metrics differ in whether they admit a selector. -/
theorem proved : GutevBallSelectionDependsOnCompatibleMetric :=
  ⟨Point true, Point false, inferInstance, inferInstance, stronglyZeroDimensional true,
    ⟨betweenMetrics⟩, ⟨selectPoint, continuous_ball, selectPoint_mem⟩, no_selection⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4513
