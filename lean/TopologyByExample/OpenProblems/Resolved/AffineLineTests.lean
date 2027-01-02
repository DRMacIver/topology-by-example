/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.AffineLineTests.Basic
import TopologyByExample.Spaces.AffineLineTests.Rational
import all TopologyByExample.Theorems.Consolidated.Sweep30

/-!
# Homeomorphisms and dense sets in three affine planes

In the real co-line plane every infinite subset of the parabola is dense. Adjoining
infinitely many points of the horizontal axis to a countably infinite subset changes
its orbit under homeomorphisms.

The rational and real planes with tests on each line, using the cofinite and cocountable topologies
respectively, are studied in `TopologyByExample.Spaces.AffineLineTests`. The real one is not
strongly locally homogeneous.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.AffineLineTests

open TopologyByExample.AffineLineTests

open Solutions.Sweep30DConstructions.RealCoLine

attribute [local instance] planeTopology

private def D : Set Plane := range fun n : ℕ ↦ ((n : ℝ), (n : ℝ) ^ 2)

private theorem meets {L : Set Plane} (h : IsLine L) : (D ∩ L).Finite := by
  obtain ⟨a, b, rfl⟩ := h
  refine (finite_parabola a b).subset (inter_subset_inter ?_ (Subset.refl _))
  rintro _ ⟨n, rfl⟩
  rfl

private theorem dense : Dense D := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨F, hf, hl, hc⟩ := finite_lines_at hu hx
  have hi : D.Infinite := infinite_range_of_injective fun m n h ↦ by
    exact_mod_cast (show (m : ℝ) = n from congrArg Prod.fst h)
  obtain ⟨p, hp, hp'⟩ := hi.exists_notMem_finite
    (hf.biUnion (fun L h ↦ meets (hl L h).1))
  refine ⟨p, ?_, hp⟩
  by_contra hn
  obtain ⟨L, hL, hpL⟩ := mem_sUnion.mp (hc hn)
  exact hp' (mem_iUnion₂.mpr ⟨L, hL, hp, hpL⟩)

private theorem not_cdh : ¬ CountableDenseHomogeneousSpace Plane := by
  intro h
  let A : Set Plane := range fun n : ℕ ↦ ((n : ℝ), (0 : ℝ))
  have hi : A.Infinite := infinite_range_of_injective fun m n h ↦ by
    exact_mod_cast (show (m : ℝ) = n from congrArg Prod.fst h)
  have ha : A ⊆ horizontal := range_subset_iff.mpr fun n ↦ ⟨n, rfl⟩
  obtain ⟨e, he⟩ := h.out (A ∪ D) D ((countable_range _).union (countable_range _))
    (dense.mono subset_union_right) (countable_range _) dense
  have ho : ((0, 1) : Plane) ∉ horizontal := by simp [horizontal]
  obtain ⟨L, hl, hL⟩ := image_line_subset e ⟨_, _, horizontal_line⟩ (hi.mono ha) ho
  exact hi.image e.injective.injOn ((meets hl).subset
    (subset_inter (he ▸ image_mono (subset_union_left (s := A) (t := D)))
      ((image_mono ha).trans hL)))

/-- TBE-OP-11647 holds for the real co-line plane. -/
public theorem op11647 : FrontierMined.HomeomorphismObstructionRowMUA11647 :=
  ⟨Plane, planeTopology, inferInstance,
    fun h ↦ not_countableHomeo ((Homeomorph.countableHomeomorphismGroup_iff equivPlane).mpr h),
    fun h ↦ not_torsion ((Homeomorph.torsionHomeomorphismGroup_iff equivPlane).mpr h),
    double_transitive, not_stronglyLocallyHomogeneous, not_cdh⟩

end TopologyByExample.OpenProblems.Resolved.AffineLineTests

namespace TopologyByExample.OpenProblems.Resolved.AffineLineTests.Refined

open TopologicalSpace TopologyByExample.AffineLineTests

attribute [local instance high] lineTopology

/-- TBE-OP-11552 holds in the rational plane with cofinite tests on all affine lines. -/
public theorem op11552 : FrontierMined.HomeomorphismObstructionRowMUA11552 :=
  ⟨RationalLinePlane, inferInstance, inferInstance, inferInstance,
    RationalLinePlane.not_torsionHomeomorphismGroup, inferInstance,
    RationalLinePlane.not_compactSpace⟩

private theorem not_slh : ¬ StronglyLocallyHomogeneousSpace (ℝ × ℝ) := by
  intro h
  let p : ℝ × ℝ := (1, 0)
  let q : ℝ × ℝ := (2, 0)
  have hpq : p ≠ q := by norm_num [p, q]
  have hz : (0 : ℝ × ℝ) ∈ L p q := by
    apply mem_affineSpan_pair_iff_exists_lineMap_eq.mpr
    exact ⟨-1, by ext <;> norm_num [AffineMap.lineMap_apply_module', p, q]⟩
  have hW := ((finite_singleton q).insert p).isClosed.isOpen_compl
  obtain ⟨U, hu, hx, hs, ht⟩ := h.out 0 _ hW (by norm_num [p, q, Prod.ext_iff])
  have hsub : U ⊆ L p q := by
    intro y hy
    obtain ⟨e, he, hf⟩ := ht 0 hx y hy
    have h₁ := hf p (fun hp ↦ hs hp (by simp))
    have h₂ := hf q (fun hq ↦ hs hq (by simp))
    have heq := image_line e hpq
    rw [h₁, h₂] at heq
    rw [← heq]
    exact ⟨_, hz, he⟩
  let v : ℝ × ℝ := (0, 1)
  have ht' := hu 0 v 0 (left_mem_affineSpan_pair ℝ 0 v) hx
  apply large (show (0 : ℝ × ℝ) ≠ v by simp [v, Prod.ext_iff])
  refine (ht'.union (show Thin {0} from .inl (finite_singleton _))).subset ?_
  intro y hy
  by_cases hU : y ∈ U
  · right
    obtain ⟨t, ht⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp hy
    obtain ⟨s, hq⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.mp (hsub hU)
    apply Prod.ext
    · rw [← ht]
      simp [v, AffineMap.lineMap_apply_module']
    · rw [← hq]
      simp [p, q, AffineMap.lineMap_apply_module']
  exact Or.inl ⟨hy, hU⟩

/-- TBE-OP-11529 holds in the real plane with cocountable tests on all affine lines. -/
public theorem op11529 : FrontierMined.HomeomorphismObstructionRowMUA11529 := by
  refine ⟨ℝ × ℝ, lineTopology ℝ, inferInstance, two, ?_, not_slh, ?_, connected⟩
  · intro h
    obtain ⟨x, hx⟩ := h.out shift
    have he := step x
    rw [hx] at he
    exact one_ne_zero (add_right_cancel (he.symm.trans (zero_add _).symm))
  · constructor
    intro D E hc hd _ _
    have h : IsClosed D := closed_of_thin fun _ _ ↦
      .inr ⟨inferInstance, hc.mono inter_subset_right⟩
    have he : D = univ := h.closure_eq.symm.trans hd.closure_eq
    exact (not_countable_univ (he ▸ hc)).elim

end TopologyByExample.OpenProblems.Resolved.AffineLineTests.Refined
