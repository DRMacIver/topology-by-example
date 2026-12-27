/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Transfer
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import all TopologyByExample.OpenProblems.Resolved.GenericPoints
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# Sides of a point of a dendrite and connected families of finite sets

Let `b` be a point of a dendrite. The points `y` and `z` are on the same side of `b` if the arc
from `y` to `z` does not contain `b`. Let `D` be a connected family of finite sets which either do
not contain `b` or are sets of maximal cardinality with the element `b`. If the sets lie in the
union of two disjoint open sets `U` and `U'`, then the sides of `b` which are represented by the
points in `U` are the same for all sets of the family (`exists_sameSide`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X : Type} [TopologicalSpace X] {n k : ℕ}

theorem not_mem_arcHull_trans (hX : DendriteSpace X) {b x y z : X} (h1 : b ∉ arcHull x y)
    (h2 : b ∉ arcHull y z) : b ∉ arcHull x z := by
  have := hX.1
  have := hX.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  exact fun h ↦ (arcHull_triangle_subset hX.2.2.2.2 x y z h).elim h1 h2

theorem isOpen_side (hX : DendriteSpace X) (b y : X) : IsOpen {z | b ∉ arcHull y z} := by
  have := hX.1
  have := hX.2.1
  exact (TreeMaps.isClosed_beyond hX y b).isOpen_compl

/-- The points of an injective arc between two points. -/
theorem mem_arcHull_of_injOn (hX : DendriteSpace X) {J : ℝ → X} {s t u : ℝ}
    (hJ : ContinuousOn J (Icc s t)) (hi : InjOn J (Icc s t)) (hu : u ∈ Icc s t) :
    J u ∈ arcHull (J s) (J t) := by
  have := hX.1
  have := hX.2.1
  have := TreeMaps.locPath hX
  rcases (hu.1.trans hu.2).eq_or_lt with rfl | hst
  · rw [le_antisymm hu.2 hu.1]
    exact left_mem_arcHull _ _
  have hmem : ∀ r : I, s + r * (t - s) ∈ Icc s t := fun r ↦ by
    constructor <;> nlinarith [r.property.1, r.property.2]
  let p : Path (J s) (J t) :=
    { toFun := fun r ↦ J (s + r * (t - s))
      continuous_toFun := hJ.comp_continuous (by fun_prop) hmem
      source' := by simp
      target' := by simp }
  have hp : Function.Injective p := fun r r' h ↦ by
    have h1 := hi (hmem r) (hmem r') h
    have h2 : (r : ℝ) * (t - s) = r' * (t - s) := by linarith
    exact Subtype.ext (mul_right_cancel₀ (sub_pos.2 hst).ne' h2)
  rw [← range_eq_arcHull hX.2.2.2.2 p hp]
  refine ⟨⟨(u - s) / (t - s), div_nonneg (by linarith [hu.1]) (by linarith),
    (div_le_one (by linarith)).2 (by linarith [hu.2])⟩, ?_⟩
  change J (s + (u - s) / (t - s) * (t - s)) = J u
  rw [div_mul_cancel₀ _ (sub_pos.2 hst).ne', add_sub_cancel]

/-- Points of different legs of a fan are on different sides of the centre. -/
theorem IsFan.mem_arcHull (hX : DendriteSpace X) {ℓ : Fin k → ℝ → X} {a : X} (h : IsFan ℓ a)
    {i j : Fin k} (hij : i ≠ j) {s t : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) :
    a ∈ arcHull (ℓ i s) (ℓ j t) := by
  have hJ := h.isArcAt hij
  have h1 := mem_arcHull_of_injOn hX (s := -t) (t := s) (u := 0) hJ.continuous.continuousOn
    hJ.inj.injOn ⟨by linarith, hs⟩
  rwa [hJ.zero, h.fanArc_neg ht, fanArc_of_nonneg hs, arcHull_comm] at h1

/-- Points of one leg of a fan are on the same side of the centre. -/
theorem IsFan.notMem_arcHull {ℓ : Fin k → ℝ → X} {a : X} (h : IsFan ℓ a)
    {i : Fin k} {s t : ℝ} (hs : 0 < s) (ht : 0 < t) : a ∉ arcHull (ℓ i s) (ℓ i t) := by
  intro h1
  obtain ⟨u, hu, h2⟩ := arcHull_subset
    ((isPreconnected_uIcc (a := s) (b := t)).image _ (h.continuous i).continuousOn)
    ⟨s, left_mem_uIcc, rfl⟩ ⟨t, right_mem_uIcc, rfl⟩ h1
  have hu0 : 0 < u := (lt_min hs ht).trans_le hu.1
  have h3 := (h.inj i i u 0 hu0.le le_rfl (h2.trans (h.zero i).symm)).1
  exact hu0.ne' h3

/-- Near a set of maximal cardinality with the element `b` every set of maximal cardinality with
the element `b` has no other elements near `b`. -/
theorem eventually_pts_near [T2Space X] {b : X} {G : Set X} (hG : IsOpen G)
    {B : SymmetricProductSpace X n} (hB : ∀ y ∈ pts B, y ≠ b → y ∈ G) (hb : b ∈ pts B)
    (hBn : (pts B).ncard = n) :
    ∀ᶠ B' in 𝓝 B, b ∈ pts B' → (pts B').ncard = n → ∀ y ∈ pts B', y ≠ b → y ∈ G := by
  classical
  obtain ⟨O, hO, hOd⟩ := (pts_finite B).t2_separation
  let W : X → Set X := fun y ↦ if y = b then O y else O y ∩ G
  have hW : ∀ y, IsOpen (W y) := fun y ↦ by
    by_cases hy : y = b
    · simp only [W, ite_eq_left hy]
      exact (hO y).2
    · simp only [W, ite_eq_right hy]
      exact (hO y).2.inter hG
  have hWO : ∀ y, W y ⊆ O y := fun y ↦ by
    by_cases hy : y = b
    · simp only [W, ite_eq_left hy, subset_refl]
    · simp only [W, ite_eq_right hy, inter_subset_left]
  have hyW : ∀ y ∈ pts B, y ∈ W y := fun y hy ↦ by
    by_cases hyb : y = b
    · simp only [W, ite_eq_left hyb]
      exact (hO y).1
    · simp only [W, ite_eq_right hyb]
      exact ⟨(hO y).1, hB y hy hyb⟩
  filter_upwards [(isOpen_subset (isOpen_biUnion fun y (_ : y ∈ pts B) ↦ hW y)).mem_nhds
    (show pts B ⊆ ⋃ y ∈ pts B, W y from fun y hy ↦ mem_iUnion₂.2 ⟨y, hy, hyW y hy⟩),
    (eventually_all_finite (pts_finite B)).2 fun y hy ↦ (isOpen_meets (hW y)).mem_nhds
      (show (pts B ∩ W y).Nonempty from ⟨y, hy, hyW y hy⟩)] with B' h1 h2 hbB' hB'n z hz hzb
  obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.1 (h1 hz)
  by_cases hyb : y = b
  swap
  · simp only [W, ite_eq_right hyb] at hzy
    exact hzy.2
  · exfalso
    subst hyb
    choose! g hg using h2
    let g' : X → X := fun u ↦ if u = y then y else g u
    have hg' : ∀ u ∈ pts B, g' u ∈ pts B' ∩ O u := fun u hu ↦ by
      by_cases huy : u = y
      · simp only [g', ite_eq_left huy]
        exact ⟨hbB', huy ▸ (hO u).1⟩
      · simp only [g', ite_eq_right huy]
        exact ⟨(hg u hu).1, hWO u (hg u hu).2⟩
    have hgi : InjOn g' (pts B) := fun u hu v hv huv ↦ by
      by_contra huv'
      exact disjoint_left.1 (hOd hu hv huv') (hg' u hu).2 (huv ▸ (hg' v hv).2)
    have h3 : g' '' pts B ⊆ pts B' \ {z} := by
      rintro _ ⟨u, hu, rfl⟩
      refine ⟨(hg' u hu).1, fun huz ↦ ?_⟩
      have huz' : g' u = z := huz
      by_cases huy : u = y
      · simp only [g', ite_eq_left huy] at huz'
        exact hzb huz'.symm
      · exact disjoint_left.1 (hOd hu hy huy) (hg' u hu).2 (huz' ▸ hWO y hzy)
    have h4 := ncard_le_ncard h3 ((pts_finite B').sdiff)
    rw [hgi.ncard_image, hBn, ncard_sdiff_singleton_of_mem hz, hB'n] at h4
    have h5 : 0 < n := hB'n ▸ (ncard_pos (pts_finite B')).2 ⟨z, hz⟩
    omega

/-- The sides of `b` represented by a connected family of finite sets. -/
public theorem exists_sameSide (hX : DendriteSpace X) {b : X}
    {D : Set (SymmetricProductSpace X n)} (hD : IsPreconnected D)
    (hbD : (∀ B ∈ D, b ∉ pts B) ∨ ∀ B ∈ D, b ∈ pts B ∧ (pts B).ncard = n)
    {U U' : Set X} (hU : IsOpen U) (hU' : IsOpen U') (hUU : Disjoint U U')
    (hDU : ∀ B ∈ D, pts B ⊆ U ∪ U') {B₁ B₂ : SymmetricProductSpace X n} (h1 : B₁ ∈ D)
    (h2 : B₂ ∈ D) {y : X} (hy : y ∈ pts B₁) (hyU : y ∈ U) (hyb : y ≠ b) :
    ∃ z ∈ pts B₂, z ∈ U ∧ z ≠ b ∧ b ∉ arcHull y z := by
  have := hX.1
  have := hX.2.1
  let C : Set X := {z | b ∉ arcHull y z}
  have hC : IsOpen C := isOpen_side hX b y
  have hbC : b ∉ C := fun h ↦ h (right_mem_arcHull y b)
  let S : Set (SymmetricProductSpace X n) := {B | (pts B ∩ (U ∩ C)).Nonempty}
  let T : Set (SymmetricProductSpace X n) := {B | ∀ᶠ B' in 𝓝 B, B' ∈ D → B' ∉ S}
  have hS : IsOpen S := isOpen_meets (hU.inter hC)
  have hT : IsOpen T := isOpen_setOfPred_eventually_nhds
  let G : Set X := {z | z ∈ U ∧ z ≠ b ∧ z ∉ C} ∪ U'
  have hG : IsOpen G := by
    refine IsOpen.union (isOpen_iff_mem_nhds.2 fun z hz ↦ ?_) hU'
    have h3 : z ∈ {w | b ∉ arcHull z w} := by
      rw [mem_ofPred_eq, arcHull_self]
      exact fun h ↦ hz.2.1 h.symm
    filter_upwards [hU.mem_nhds hz.1, isOpen_compl_singleton.mem_nhds hz.2.1,
      (isOpen_side hX b z).mem_nhds h3] with w hw1 hw2 hw3
    refine ⟨hw1, hw2, fun hw4 ↦ hz.2.2 ?_⟩
    have hw5 : b ∉ arcHull w z := by
      rw [arcHull_comm]
      exact hw3
    exact not_mem_arcHull_trans hX hw4 hw5
  have hGC : ∀ z ∈ G, z ∉ U ∩ C := by
    rintro z (hz | hz) ⟨hzU, hzC⟩
    · exact hz.2.2 hzC
    · exact disjoint_left.1 hUU hzU hz
  have hBG : ∀ B ∈ D, B ∉ S → ∀ z ∈ pts B, z ≠ b → z ∈ G := fun B hB hBS z hz hzb ↦ by
    rcases hDU B hB hz with hzU | hzU
    · exact Or.inl ⟨hzU, hzb, fun hzC ↦ hBS ⟨z, hz, hzU, hzC⟩⟩
    · exact Or.inr hzU
  have hcov : D ⊆ S ∪ T := by
    intro B hB
    by_cases hBS : B ∈ S
    · exact Or.inl hBS
    refine Or.inr ?_
    rcases hbD with hbD | hbD
    · filter_upwards [(isOpen_subset hG).mem_nhds (show pts B ⊆ G from fun z hz ↦
        hBG B hB hBS z hz fun h ↦ hbD B hB (h ▸ hz))] with B' hB' _ hB'S
      obtain ⟨z, hz, hz'⟩ := hB'S
      exact hGC z (hB' hz) hz'
    · filter_upwards [eventually_pts_near hG (hBG B hB hBS) (hbD B hB).1 (hbD B hB).2]
        with B' hB' hB'D hB'S
      obtain ⟨z, hz, hz'⟩ := hB'S
      exact hGC z (hB' (hbD B' hB'D).1 (hbD B' hB'D).2 z hz fun h ↦ hbC (h ▸ hz'.2)) hz'
  have hB₁ : B₁ ∈ S := by
    refine ⟨y, hy, hyU, ?_⟩
    change b ∉ arcHull y y
    rw [arcHull_self]
    exact fun h ↦ hyb h.symm
  have h3 : B₂ ∈ S := by
    by_contra h4
    obtain ⟨B, hB, hBS, hBT⟩ := hD S T hS hT hcov ⟨B₁, h1, hB₁⟩
      ⟨B₂, h2, (hcov h2).resolve_left h4⟩
    exact hBT.self_of_nhds hB hBS
  obtain ⟨z, hz, hzU, hzC⟩ := h3
  exact ⟨z, hz, hzU, fun h ↦ hbC (h ▸ hzC), hzC⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
