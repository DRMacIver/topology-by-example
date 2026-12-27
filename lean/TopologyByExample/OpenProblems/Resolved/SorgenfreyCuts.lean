/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Instances.Irrational
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.Order.LeftRightNhds

/-!
# Irrational cuts inside a real interval

Embed Cantor space into the Polish space of irrational points of the interval.
From its image discard every point with a countable left neighbourhood in the
image. A countable cofinality argument shows that only countably many points
are discarded. For a related use of a Cantor image avoiding a countable set,
see David R. MacIver’s Conj5PerfectCoreIntervals.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts

private theorem closed_irrationals (a b : ℝ) (hab : a < b) :
    ∃ K : Set ℝ, IsClosed K ∧ ¬K.Countable ∧ K ⊆ Ioo a b ∩ {x | Irrational x} := by
  let S := Ioo a b ∩ {x | Irrational x}
  have : PolishSpace S := (isOpen_Ioo.isGδ.inter IsGδ.setOfPred_irrational).polishSpace
  have hu : ¬(univ : Set S).Countable := by
    rw [countable_univ_iff, countable_coe_iff]
    intro hc
    apply hab.not_ge (Cardinal.Real.Ioo_countable_iff.mp _)
    refine (hc.union (countable_range ((↑) : ℚ → ℝ))).mono fun x hx ↦ ?_
    by_cases h : Irrational x
    · exact .inl ⟨hx, h⟩
    · exact .inr (not_not.mp h)
  obtain ⟨f, -, hf, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu
  let g := Subtype.val ∘ f
  have hg : Continuous g := continuous_subtypeVal.comp hf
  have inj : Function.Injective g := Subtype.val_injective.comp hi
  refine ⟨range g, (isCompact_range hg).isClosed, ?_, ?_⟩
  · intro hc
    have : Countable (range g) := hc.to_subtype
    have hu : Uncountable (ℕ → Bool) := by
      refine uncountable_iff_forall_not_surjective.mpr fun u hs ↦ ?_
      obtain ⟨n, hn⟩ := hs (fun k ↦ !(u k k))
      have h := congrFun hn n
      cases h' : u n n <;> simp [h'] at h
    exact not_countable (rangeFactorization_injective.mpr inj).countable
  · rintro _ ⟨t, rfl⟩
    exact (f t).property

private theorem small_cuts (K : Set ℝ) (q : ℝ) :
    {x ∈ K | q < x ∧ (K ∩ Ioc q x).Countable}.Countable := by
  let D := {x ∈ K | q < x ∧ (K ∩ Ioc q x).Countable}
  obtain ⟨d, hd, hc, hl⟩ := exists_countable_subset_mem_closure_inter_Ici D
  have ht : (⋃ y ∈ d, K ∩ Ioc q y).Countable :=
    hc.biUnion fun y hy ↦ (hd hy).2.2
  refine ht.mono fun x hx ↦ ?_
  obtain ⟨y, hy, hxy⟩ := Set.Nonempty.of_closure ⟨x, hl x hx⟩
  exact mem_biUnion hy ⟨hx.1, hx.2.1, hxy⟩

/-- Every nondegenerate interval contains a nonempty set with no left-isolated
points whose entire closure consists of irrational points of the interval. -/
public theorem cuts (a b : ℝ) (hab : a < b) :
    ∃ E : Set ℝ, E.Nonempty ∧ closure E ⊆ Ioo a b ∧ (∀ x ∈ closure E, Irrational x) ∧
      ∀ y ∈ E, ∀ z : ℝ, z < y → ∃ w ∈ E, z < w ∧ w < y := by
  obtain ⟨K, hk, hu, hsub⟩ := closed_irrationals a b hab
  let B := ⋃ q : ℚ, {x ∈ K | (q : ℝ) < x ∧ (K ∩ Ioc (q : ℝ) x).Countable}
  have hc : B.Countable := countable_iUnion fun q ↦ small_cuts K q
  have he : (K \ B).Nonempty := Set.not_subset.mp fun h ↦ hu (hc.mono h)
  have hs := (closure_minimal (sdiff_subset : K \ B ⊆ K) hk).trans hsub
  refine ⟨K \ B, he, hs.trans inter_subset_left, fun _ hx ↦ (hs hx).2, ?_⟩
  intro y hy z hz
  obtain ⟨q, hq, hqy⟩ := exists_rat_btwn hz
  by_contra hn
  refine hy.2 (mem_iUnion.mpr ⟨q, hy.1, hqy, ?_⟩)
  refine (hc.insert y).mono fun w hw ↦ ?_
  rcases hw.2.2.eq_or_lt with rfl | hwy
  · exact mem_insert _ _
  · refine mem_insert_of_mem _ ?_
    by_contra h
    exact hn ⟨w, ⟨hw.1, h⟩, hq.trans hw.2.1, hwy⟩

end TopologyByExample.OpenProblems.Resolved.SorgenfreyCuts
