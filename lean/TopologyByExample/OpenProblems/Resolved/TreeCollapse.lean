/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ClopenDispersionTree

/-!
# Relabelling the seeds of the clopen dispersion tree

The distance of any point to the set of upper ports is determined in its
own seed. Indeed, the retraction onto another seed sends that point to a
root or child port, at unit distance from every upper port. Consequently
a continuous relabelling which preserves seed coordinates descends through
the collapse and preserves distance to the apex.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Metric
open TopologyByExample.ClopenDispersionTree

namespace TopologyByExample.OpenProblems.Resolved.TreeSwap

private theorem unit_gap (j : Option ℕ) (n : ℕ) : dist (seedUpper n) (seedPort j) = 1 := by
  cases j with
  | none =>
    exact ClopenTransversalSeed.normalized_dist_eq_one (Or.inr (mem_range_self n))
      (Or.inl (Or.inl rfl)) (fun h ↦ seedUpper_ne_seedPort n none
        (congrArg ClopenTransversalSeed.normalizedHomeomorph.symm h))
  | some m =>
    exact ClopenTransversalSeed.normalized_dist_eq_one (Or.inr (mem_range_self n))
      (Or.inl (Or.inr (mem_range_self m))) (fun h ↦ seedUpper_ne_seedPort n (some m)
        (congrArg ClopenTransversalSeed.normalizedHomeomorph.symm h))

private theorem unchanged (s t : Node) (x : Seed) :
    infDist (ofSeed s x) collapseSet ≤ infDist (ofSeed t x) collapseSet := by
  apply (le_infDist collapseSet_nonempty).mpr
  intro y hy
  obtain ⟨u, _, ⟨n, rfl⟩, rfl⟩ := mem_iUnion.mp hy
  have hm : ofSeed s (seedUpper n) ∈ collapseSet :=
    (ofSeed_mem_collapseSet s _).mpr (mem_range_self n)
  refine (infDist_le_dist_of_mem hm).trans ?_
  rw [(isometry_ofSeed s).dist_eq]
  by_cases h : t = u
  · subst t
    rw [(isometry_ofSeed u).dist_eq]
  · have hl := (lipschitz_retract u).dist_le_mul (ofSeed u (seedUpper n)) (ofSeed t x)
    rw [retract_ofSeed_self, retract_ofSeed, pieceRetraction, ite_eq_right h,
      coreRetraction, unit_gap, dist_comm, NNReal.coe_one, one_mul] at hl
    exact (MetricAmalgam.BoundedMetric.dist_le_one _ _).trans hl

/-- Continuous changes of the seed address which leave the position within
the seed unchanged induce continuous self-maps of the metric collapse. -/
public theorem descend (f : Tree → Tree) (hc : Continuous f)
    (h : ∀ s y, ∃ t, f (ofSeed s y) = ofSeed t y) :
    ∃ F : Space → Space, Continuous F ∧
      ∀ x, F (ClosedSetMetricCollapse.mk collapseSet x) =
        ClosedSetMetricCollapse.mk collapseSet (f x) := by
  classical
  let q := ClosedSetMetricCollapse.mk collapseSet
  have hq := ClosedSetMetricCollapse.surjective_mk collapseSet
  have hp (x : Tree) : q x = point ↔ x ∈ collapseSet :=
    ClosedSetMetricCollapse.mk_eq_apex_iff collapseSet isClosed_collapseSet collapseSet_nonempty x
  have hm (x : Tree) (hx : x ∈ collapseSet) : q (f x) = point := by
    obtain ⟨s, y, rfl⟩ := exists_ofSeed x
    obtain ⟨t, ht⟩ := h s y
    rw [ht, hp, ofSeed_mem_collapseSet]
    exact (ofSeed_mem_collapseSet s y).mp hx
  choose r hr using ClosedSetMetricCollapse.surjective_mk collapseSet
  let F : Space → Space := fun z ↦ q (f (r z))
  have he (x : Tree) : F (q x) = q (f x) := by
    change q (f (r (q x))) = q (f x)
    by_cases hx : x ∈ collapseSet
    · exact (hm _ ((hp _).mp ((hr _).trans ((hp x).mpr hx)))).trans (hm x hx).symm
    · have hy : r (q x) ∉ collapseSet := by
        intro hy
        exact hx ((hp x).mp ((hr _).symm.trans ((hp _).mpr hy)))
      exact congrArg (fun y ↦ q (f y))
        (ClosedSetMetricCollapse.mk_injective_on_compl collapseSet isClosed_collapseSet
          collapseSet_nonempty hy hx (hr _))
  have hap : F point = point := by
    obtain ⟨x, hx⟩ := hq point
    exact (congrArg F hx.symm).trans ((he x).trans (hm x ((hp x).mp hx)))
  have hd (z : Space) : dist (F z) point ≤ dist z point := by
    obtain ⟨x, rfl⟩ := hq z
    obtain ⟨s, y, rfl⟩ := exists_ofSeed x
    obtain ⟨t, ht⟩ := h s y
    change dist (F (q (ofSeed s y))) point ≤ dist (q (ofSeed s y)) point
    rw [he, ht]
    unfold q point
    rw [ClosedSetMetricCollapse.dist_apex, ClosedSetMetricCollapse.dist_apex]
    exact unchanged t s y
  refine ⟨F, Metric.continuous_iff.mpr ?_, he⟩
  intro z ε hε
  by_cases hzp : z = point
  · subst z
    refine ⟨ε, hε, fun w hw ↦ ?_⟩
    rw [hap]
    exact (hd w).trans_lt hw
  obtain ⟨x, rfl⟩ := hq z
  have hx : 0 < infDist x collapseSet :=
    (isClosed_collapseSet.notMem_iff_infDist_pos collapseSet_nonempty).mp
      (fun h ↦ hzp ((hp x).mpr h))
  have hfc : Continuous (q ∘ f) :=
    (ClosedSetMetricCollapse.continuous_mk collapseSet).comp hc
  obtain ⟨δ, hδ, hsub⟩ := Metric.continuous_iff.mp hfc x ε hε
  refine ⟨min δ (infDist x collapseSet), lt_min hδ hx, ?_⟩
  intro z hz
  obtain ⟨y, rfl⟩ := hq z
  change dist (F (q y)) (F (q x)) < ε
  rw [he, he]
  apply hsub
  rw [dist_comm] at hz ⊢
  exact ClosedSetMetricCollapse.dist_lt_of_mk_dist_lt collapseSet hz

end TopologyByExample.OpenProblems.Resolved.TreeSwap
