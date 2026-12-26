/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionCharts
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CompactTests
import Mathlib.Order.WellFounded
import Mathlib.Topology.Order.IntermediateValue

/-!
# Dispersion and compact tests on the rays of a poset

For a countable poset with the ascending chain condition, delete the points
at rational heights. On each nonempty connected subset of the remainder,
choose a maximal label and extend that ray's height by zero. Its image is
a real interval missing every positive rational. Hence the subset consists
of one point.

For a finite poset, testing on compact Hausdorff subspaces detects openness
both inside each ray and at the endpoints of closed half-lines. Taking the
intersection of the finitely many tail conditions recovers the topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P]

/-- The points at rational heights. -/
def rationalHeights (P : Type*) : Set (Space P) :=
  {x | ∃ r : ℚ, (r : ℝ) = x.height}

omit [PartialOrder P] in
/-- Countably many rays contribute only countably many points at rational heights. -/
theorem countable_rationalHeights [Countable P] : (rationalHeights P).Countable := by
  let e (z : P × {r : ℚ // 0 < (r : ℝ)}) : Space P := ⟨z.1, z.2, z.2.property⟩
  refine (countable_range e).mono ?_
  rintro x ⟨r, hr⟩
  have hr' : 0 < (r : ℝ) := hr.symm ▸ x.pos
  exact ⟨(x.label, ⟨r, hr'⟩), Space.ext rfl hr⟩

/-- With the ascending chain condition, deleting all rational heights leaves
a totally disconnected subspace. -/
theorem disconnected_irrationalHeights [WellFoundedGT P] :
    IsTotallyDisconnected (rationalHeights P)ᶜ := by
  intro S hs hc a ha b hb
  let x := Function.argmaxOn label S ⟨a, ha⟩
  have hx : x ∈ S := Function.argmaxOn_mem _ _ _
  have hm : ∀ y ∈ S, ¬x.label < y.label := fun _ hy ↦ Function.not_argmaxOn_lt _ _ hy
  have hcoord := continuousOn_coord_of_maximal _ hm
  have hn (y : Space P) : 0 ≤ coord x.label y := by
    unfold coord
    split
    · exact y.pos.le
    exact le_rfl
  have hle (y : Space P) (hy : y ∈ S) (z : Space P) (hz : z ∈ S) :
      coord x.label y ≤ coord x.label z := by
    by_contra! h
    obtain ⟨r, h₁, h₂⟩ := exists_rat_btwn h
    have hr : 0 < (r : ℝ) := (hn z).trans_lt h₁
    obtain ⟨u, hu, he⟩ := hc.intermediate_value hz hy hcoord ⟨h₁.le, h₂.le⟩
    by_cases heq : u.label = x.label
    · exact hs hu ⟨r, by simpa [coord, heq] using he.symm⟩
    exact hr.ne (by simpa [coord, heq] using he)
  have uniq (y : Space P) (hy : y ∈ S) : y = x := by
    have he := (hle y hy x hx).antisymm (hle x hx y hy)
    by_cases hyx : y.label = x.label
    · exact Space.ext hyx (by simpa [coord, hyx] using he)
    exact (x.pos.ne (by simpa [coord, hyx] using he)).elim
  exact (uniq a ha).trans (uniq b hb).symm

/-- Countably many rays indexed by a poset with the ascending chain condition
have a countable dispersion set. -/
theorem countableDispersion [Countable P] [WellFoundedGT P] :
    HasCountableDispersionSet (Space P) :=
  ⟨rationalHeights P, countable_rationalHeights, disconnected_irrationalHeights⟩

private theorem open_test {A : Set (Space P)}
    (h : ∀ K : Set (Space P), IsCompact K → T2Space K →
      IsClosed ((Subtype.val : K → Space P) ⁻¹' A))
    {Z : Type*} [TopologicalSpace Z] [T2Space Z] [CompactlyCoherentSpace Z]
    {f : Z → Space P} (hf : IsEmbedding f) : IsOpen (f ⁻¹' Aᶜ) := by
  rw [preimage_compl, isOpen_compl_iff, CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  exact (h _ (hk.image hf.continuous) (hf.homeomorphImage K).t2Space).preimage
    (hf.homeomorphImage K).continuous

/-- Closedness can be tested on compact Hausdorff subspaces of the rays
of a finite poset. -/
theorem kThree [Finite P] : CompactTests.KThree (Space P) := by
  constructor
  intro A h
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro x hx
  obtain ⟨V, hv, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp
    (open_test h (isEmbedding_ray x.label))
  have hm : x.height ∈ V := by
    change (⟨x.height, x.pos⟩ : Ioi (0 : ℝ)) ∈ Subtype.val ⁻¹' V
    rw [he]
    exact hx
  have hh : ∀ᶠ t : ℝ in 𝓝 0, ∀ q : P, x.label < q → rise x q t ∈ Aᶜ := by
    apply eventually_all.mpr
    intro q
    by_cases hq : x.label < q
    · obtain ⟨W, hw, he'⟩ := IsInducing.subtypeVal.isOpen_iff.mp
        (open_test h (isEmbedding_rise hq))
      have hz : (0 : ℝ) ∈ W := by
        change (⟨0, le_rfl⟩ : Ici (0 : ℝ)) ∈ Subtype.val ⁻¹' W
        rw [he']
        change rise x q 0 ∈ Aᶜ
        simpa [rise] using hx
      filter_upwards [hw.mem_nhds hz] with t ht _
      by_cases ht' : 0 ≤ t
      · have : (⟨t, ht'⟩ : Ici (0 : ℝ)) ∈ Subtype.val ⁻¹' W := ht
        rw [he'] at this
        exact this
      simpa [rise, not_lt.mpr (not_le.mp ht').le] using hx
    exact Eventually.of_forall fun _ e ↦ (hq e).elim
  obtain ⟨d, hd, hs⟩ := Metric.mem_nhds_iff.mp hh
  refine ⟨V, d, hv, hm, hd, ?_⟩
  rintro y (⟨hy, ht⟩ | ⟨hy, ht⟩)
  · have : (⟨y.height, y.pos⟩ : Ioi (0 : ℝ)) ∈ Subtype.val ⁻¹' V := ht
    rw [he] at this
    rw [← hy] at this
    exact this
  have hb : y.height ∈ Metric.ball (0 : ℝ) d := by
    simpa [Metric.mem_ball, Real.dist_eq, abs_of_pos y.pos] using ht
  simpa [rise, y.pos] using hs hb y.label hy

end TopologyByExample.RayResolution
