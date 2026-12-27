/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.RandomSelection.Refine

/-!
# Parameterized selection for closed values in a Polish space

For each base point, the selection is jointly continuous there for
all parameters outside a countable exceptional set. The set can depend
on the base point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter

namespace TopologyByExample.Banach.RandomSelection

universe u v w z

open TopologicalSpace Metric

variable {X : Type u} {Y : Type v} [MetricSpace X] [MetricSpace Y]

theorem countable_bad {g : ℕ → X × unitInterval → Y} (hg : ∀ n, Step (g n))
    {f : X × unitInterval → Y} (hu : TendstoUniformly g f atTop) (x : X) :
    {t | ¬ ContinuousAt f (x, t)}.Countable := by
  apply (countable_iUnion fun n ↦ hg n x).mono
  intro t ht
  by_contra hc
  apply ht
  refine Metric.continuousAt_iff.mpr fun ε he ↦ ?_
  obtain ⟨n, hn⟩ := (Metric.tendstoUniformly_iff.mp hu _ (half_pos he)).exists
  have hs : ∀ᶠ p in 𝓝 (x, t), g n p = g n (x, t) :=
    not_not.mp fun h ↦ hc (mem_iUnion.mpr ⟨n, h⟩)
  obtain ⟨δ, hd, hδ⟩ := Metric.mem_nhds_iff.mp hs
  refine ⟨δ, hd, fun {p} hp ↦ ?_⟩
  apply (dist_triangle _ (g n p) _).trans_lt
  apply (add_lt_add (hn p) _).trans_eq (add_halves ε)
  rw [show g n p = g n (x, t) from hδ hp, dist_comm]
  exact hn _

variable [SeparableSpace Y] [CompleteSpace Y] {F : X → Set Y}

/-- A closed-valued lower hemicontinuous map into a complete separable
metric space has a selection for every parameter, jointly continuous
at each base point except for countably many parameters. -/
theorem selection (hF : LowerHemicontinuous F) (hn : ∀ x, (F x).Nonempty)
    (hc : ∀ x, IsClosed (F x)) :
    ∃ f : X × unitInterval → Y, (∀ p, f p ∈ F p.1) ∧
      ∀ x, {t | ¬ ContinuousAt f (x, t)}.Countable := by
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨isEmptyElim, by simp, by simp⟩
  | inr h =>
    have : Nonempty Y := (hn (Classical.choice h)).to_subtype.map Subtype.val
    obtain ⟨g, hg, hd⟩ := sequence hF hn
    have hh : (1 / 2 : ℝ) < 1 := by norm_num
    choose f hf using fun p ↦ cauchySeq_tendsto_of_complete
      (cauchySeq_of_le_geometric (f := fun n ↦ g n p) _ _ hh (hd p))
    have hl := tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) hh
    have hu : TendstoUniformly g f atTop := by
      refine Metric.tendstoUniformly_iff.mpr fun ε he ↦ ?_
      filter_upwards [hl.eventually (gt_mem_nhds (half_pos he))] with n hn p
      rw [dist_comm]
      apply (dist_le_of_le_geometric_of_tendsto _ _ hh (hd p) (hf p) n).trans_lt
      change (1 / 2 : ℝ) ^ n < ε / 2 at hn
      rw [div_lt_iff₀ (by norm_num)]
      linarith
    refine ⟨f, fun p ↦ ?_, countable_bad (fun n ↦ (hg n).1) hu⟩
    apply (hc _).closure_subset
    rw [Metric.mem_closure_iff]
    intro ε he
    obtain ⟨n, hn, h'⟩ := ((hl.eventually (gt_mem_nhds (half_pos he))).and
      (Metric.tendstoUniformly_iff.mp hu _ (half_pos he))).exists
    obtain ⟨y, hy, hm⟩ := (hg n).2 p
    exact ⟨y, hy, (dist_triangle _ (g n p) _).trans_lt
      ((add_lt_add (h' p) ((mem_ball'.mp hm).trans hn)).trans_eq (add_halves ε))⟩

end TopologyByExample.Banach.RandomSelection
