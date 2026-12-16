/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.CompactHausdorff.Bundle06
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.General.Bundle19
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle09
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle06
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness.Bundle04
import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
import TopologyByExample.Theorems.HomeomorphismGroups.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SpaceProperties.Bundle01
import all TopologyByExample.Theorems.SpaceProperties.Bundle01

/-!
# `TopologyByExample.Theorems.HomeomorphismGroups.Bundle06`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.HomogeneousMoreNegative
section _Consolidated_001

/-!
# Local invariants obstructing homogeneity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem not_homogeneous_dense {p : X} (hp : ∀ U ∈ 𝓝 p, Dense U)
    (hn : ¬ PreirreducibleSpace X) : ¬ HomogeneousSpace X := by
  intro h
  apply hn
  constructor
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  obtain ⟨e, he⟩ := h.out p y
  have hd := hp _ ((hv.preimage e.continuous).mem_nhds (show p ∈ e ⁻¹' V by simpa [he] using hy))
  obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty _ (hu.preimage e.continuous)
    ⟨e.symm x, by simpa using hx⟩
  exact ⟨e z, trivial, hz, hz'⟩

/-- The added point has only dense neighbourhoods. -/
theorem RealsCocountablePoint.not_homogeneous : ¬HomogeneousSpace RealsCocountablePoint :=
  not_homogeneous_dense (p := infty) (fun _ ↦ dense_of_mem_nhds_infty) not_preirreducibleSpace

open _root_.OnePoint in
/-- The pair of added points has only dense neighbourhoods. -/
theorem OpcRationals.not_homogeneous_square : ¬ HomogeneousSpace (OnePoint ℚ × OnePoint ℚ) := by
  apply not_homogeneous_dense (p := (∞, ∞))
  · intro U hu
    obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp hu
    exact ((dense_of_mem_nhds_infty hv).prod (dense_of_mem_nhds_infty hw)).mono hs
  intro h
  obtain ⟨U, V, hu, hv, hm, hn, hd⟩ := t2_separation (zero_ne_one : (0 : ℚ) ≠ 1)
  have he := OnePoint.isOpenEmbedding_coe (X := ℚ)
  obtain ⟨z, _, ⟨u, hu', heu⟩, v, hv', hev⟩ := h.isPreirreducible_univ
    _ _ ((he.isOpenMap _ hu).preimage (continuous_fst (Y := OnePoint ℚ)))
    ((he.isOpenMap _ hv).preimage continuous_fst) ⟨(↑(0 : ℚ), ∞), trivial, 0, hm, rfl⟩
    ⟨(↑(1 : ℚ), ∞), trivial, 1, hn, rfl⟩
  exact Set.disjoint_left.mp hd hu' (he.injective (hev.trans heu.symm) ▸ hv')

/-- Moving the open rational subspace around would cover the space by countable open sets. -/
theorem IndiscreteRationalExtension.not_homogeneous :
    ¬HomogeneousSpace IndiscreteRationalExtension := by
  intro h
  let Q : Set IndiscreteRationalExtension := IndiscreteExtension.toReal ⁻¹' range ((↑) : ℚ → ℝ)
  have hq : IsOpen Q := IndiscreteExtension.isOpen_preimage
  have hc : Q.Countable := (countable_range _).preimage IndiscreteExtension.toReal.injective
  let p : IndiscreteRationalExtension := IndiscreteExtension.toReal.symm 0
  have hp : p ∈ Q := ⟨0, Rat.cast_zero⟩
  choose e he using h.out p
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun x ↦ e x '' Q) (fun x ↦ (e x).isOpenMap _ hq)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, p, hp, he x⟩)
  have : (univ : Set IndiscreteRationalExtension).Countable :=
    (hs.biUnion fun x _ ↦ hc.image (e x)).mono hcov
  exact not_countable_univ (α := ℝ) this

/-- A terminal word and a word with a proper extension have different specialisation behaviour. -/
theorem Gao.not_homogeneous : ¬HomogeneousSpace Space := by
  intro h
  let z := zero 0 le_rfl
  let y := zero (-1) (by decide)
  have hzy : z ⤳ y := specializes_iff_prefix.mpr ⟨by decide, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨e, he⟩ := h.out y z
  have hp := specializes_iff_prefix.mp (hzy.map e.continuous)
  rw [he] at hp
  have hs : ones (e z) = ∅ := by
    rcases (e z).property.2 with he | ⟨i, hi, hn, -⟩
    · exact he.1
    · exact (Finset.notMem_empty i ((hp.2 i hn.le).mpr hi)).elim
  have hl : length (e z) ≤ 0 := by
    rcases (e z).property.2 with he | ⟨i, hi, -⟩
    · exact he.2
    · exact (Finset.notMem_empty i (hs ▸ (show i ∈ ones (e z) from hi))).elim
  have hyz := e.injective (he.trans (ext (le_antisymm hl hp.1) hs).symm)
  have hh : (-1 : ℤ) = 0 := congrArg length hyz
  contradiction

/-- Some points specialise only to indistinguishable points, others do not. -/
theorem InterlockingInterval.not_homogeneous : ¬ HomogeneousSpace InterlockingInterval := by
  intro h
  let a := mk (3 / 2) 1 (by norm_num) (by norm_num)
  let b := small 1
  have hmem {m : ℕ} (hm : 0 < m) : a ∈ S m ↔ m = 1 :=
    mem_S_iff_eq one_pos hm (by norm_num [a]) (by norm_num [a])
  have hba : b ⤳ a := by
    apply specializes_of_forall_mem
    intro m hm ha
    rw [(hmem hm).mp ha]
    exact .inl (by norm_num [b])
  obtain ⟨e, he⟩ := h.out b a
  have hes := hba.map e.continuous
  rw [he] at hes
  obtain ⟨m, hm, hy⟩ := exists_mem_S (e a)
  have he' := (hmem hm).mp (specializes_iff_forall_open.mp hes _ (isOpen_S hm) hy)
  have hs : e a ⤳ a := specializes_of_forall_mem fun n hn h ↦ by
    rw [(hmem hn).mp h, ← he']; exact hy
  have h' : e a ⤳ e b := by rw [he]; exact hs
  have hab : a ⤳ b := by simpa using h'.map e.symm.continuous
  have hb : b ∈ S 2 := .inl (by norm_num [b])
  exact (show (2 : ℕ) ≠ 1 by decide)
    ((hmem (by decide)).mp (specializes_iff_forall_open.mp hab _ (isOpen_S (by decide)) hb))

private theorem first_of_one [h : HomogeneousSpace X] {p : X}
    (hp : (𝓝 p).IsCountablyGenerated) : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨e, rfl⟩ := h.out p x
  rw [← e.map_nhds_eq]
  infer_instance

/-- Off the diagonal a point has a countable neighbourhood base. -/
theorem AlexandroffSquare.not_homogeneous : ¬ HomogeneousSpace AlexandroffSquare := by
  intro h
  apply not_firstCountableTopology
  apply first_of_one (p := mk 0 1)
  have hn : range (mk 0) ∈ 𝓝 (mk 0 1) := by
    refine mem_of_superset ((isOpen_vertical 0).mem_nhds ⟨rfl, one_ne_zero⟩) ?_
    exact fun p hp ↦ ⟨snd p, ext_iff'.mpr ⟨hp.1.symm, rfl⟩⟩
  rw [← nhdsWithin_eq_nhds.mpr hn, ← (isClosedEmbedding_vertical 0).isEmbedding.map_nhds_eq]
  infer_instance

/-- The positive real axis is open and carries its Euclidean topology. -/
theorem RadialInterval.not_homogeneous : ¬ HomogeneousSpace RadialInterval := by
  intro h
  apply not_firstCountableTopology
  let g : RadialInterval → ℝ := fun x ↦ (toRI.symm x).re
  have hg : Continuous g := by
    apply continuous_of_lineMap
    intro u _
    change Continuous fun t : ℝ ↦ ((t : ℂ) * u).re
    fun_prop
  have hi : IsEmbedding (lineMap 1) := by
    apply IsEmbedding.of_comp (continuous_lineMap one_ne_zero) hg
    rw [show g ∘ lineMap 1 = id by ext t; change ((t : ℂ) * 1).re = t; simp]
    exact IsEmbedding.id
  apply first_of_one (p := lineMap 1 1)
  let U := {z : RadialInterval | (toRI.symm z).im = 0 ∧ 0 < (toRI.symm z).re}
  have hu : IsOpen U := by
    apply isOpen_iff.mpr
    intro u _
    change IsOpen {t : ℝ | ((t : ℂ) * u).im = 0 ∧ 0 < ((t : ℂ) * u).re}
    by_cases h : u.im = 0
    · simpa [Complex.mul_im, Complex.mul_re, h] using
        (isOpen_lt continuous_const (continuous_id.mul (continuous_const (y := u.re))) :
          IsOpen {t : ℝ | 0 < t * u.re})
    convert isOpen_empty (X := ℝ) using 1
    ext t
    simp [Complex.mul_im, Complex.mul_re, h]
    aesop
  have hn : range (lineMap 1) ∈ 𝓝 (lineMap 1 1) := by
    have hm : lineMap 1 1 ∈ U := by
      change (((1 : ℝ) : ℂ) * 1).im = 0 ∧ 0 < (((1 : ℝ) : ℂ) * 1).re
      simp
    refine mem_of_superset (hu.mem_nhds hm) fun z hz ↦ ⟨g z, toRI.symm.injective ?_⟩
    change ((g z : ℂ) * 1) = toRI.symm z
    apply Complex.ext <;> simp [g, hz.1]
  rw [← nhdsWithin_eq_nhds.mpr hn, ← hi.map_nhds_eq]
  infer_instance

/-- The middle of the first vertical side has a connected neighbourhood base. -/
theorem NestedRectangles.not_homogeneous : ¬ HomogeneousSpace NestedRectangles := by
  intro h
  apply not_locallyConnectedSpace
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  let p : NestedRectangles := ⟨_, side_mem 0⟩
  have hp : ∀ U ∈ 𝓝 p, ∃ V ∈ 𝓝 p, IsPreconnected V ∧ V ⊆ U := by
    intro U hu
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hu
    let r := min ε (1 / 8)
    have hr : 0 < r := lt_min hε (by norm_num)
    have hr' : r ≤ 1 / 8 := min_le_right _ _
    let g (t : Ioo (-r) r) : NestedRectangles :=
      ⟨(halfWidth 0, t.val), .inr (mem_iUnion.mpr ⟨0, .inl
        ⟨abs_of_pos (halfWidth_pos _), by
          change |t.val| ≤ (0 : ℕ) + (1 : ℝ)
          norm_num
          linarith [abs_lt.mpr t.property]⟩⟩)⟩
    have hg : Continuous g := by unfold g; fun_prop
    have : PreconnectedSpace (Ioo (-r) r) := isPreconnected_iff_preconnectedSpace.mp
      isPreconnected_Ioo
    refine ⟨range g, Metric.mem_nhds_iff.mpr ⟨r, hr, ?_⟩, isPreconnected_range hg, ?_⟩
    · intro x hx
      rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, max_lt_iff, Real.dist_eq,
        Real.dist_eq] at hx
      change |x.val.1 - halfWidth 0| < r ∧ |x.val.2 - 0| < r at hx
      rw [halfWidth_zero, sub_zero, abs_lt] at hx
      have he : x.val.1 = halfWidth 0 := by
        have hpos : 0 < x.val.1 := by linarith [hx.1.1]
        rcases x.property with h | h
        · change |x.val.1| = 1 at h
          rw [abs_of_pos hpos] at h
          linarith [hx.1.2]
        obtain ⟨n, hn⟩ := mem_iUnion.mp h
        rcases hn with ⟨h, _⟩ | ⟨h, _⟩
        · rw [abs_of_pos hpos] at h
          by_cases hn : n = 0
          · rwa [hn] at h
          linarith [two_thirds_le_halfWidth hn, hx.1.2]
        linarith [hx.2, Nat.cast_nonneg (α := ℝ) n]
      exact ⟨⟨_, abs_lt.mp hx.2⟩, Subtype.ext (Prod.ext he.symm rfl)⟩
    rintro _ ⟨t, rfl⟩
    apply hsub
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
    change max (dist (halfWidth 0) (halfWidth 0)) (dist t.val 0) < ε
    rw [dist_self, Real.dist_eq, sub_zero]
    exact max_lt hε ((abs_lt.mpr t.property).trans_le (min_le_left _ _))
  intro x U hu
  obtain ⟨e, rfl⟩ := h.out p x
  obtain ⟨V, hv, hc, hs⟩ := hp _ (e.continuous.continuousAt hu)
  exact ⟨e '' V, e.isOpenMap.image_mem_nhds hv, hc.image _ e.continuous.continuousOn,
    image_subset_iff.mpr hs⟩

private theorem compact_neighborhood {K : Set X} (hc : IsCompact K) {x : X} (h : K ∈ 𝓝 x) :
    ¬ NowhereLocallyCompactSpace X := by
  intro hn
  have hi := mem_interior_iff_mem_nhds.mpr h
  rw [hn.out _ hc] at hi
  exact hi

/-- A small segment in the interior of a spoke is a compact neighbourhood. -/
theorem WheelWithoutHub.not_nowhere : ¬ NowhereLocallyCompactSpace WheelWithoutHub := by
  let x : Ioo (0 : ℝ) 1 := ⟨1 / 2, by norm_num⟩
  have : LocallyCompactSpace (Ioo (0 : ℝ) 1) :=
    isOpen_Ioo.isOpenEmbedding_subtypeVal.locallyCompactSpace
  obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds x
  exact compact_neighborhood (hc.image (continuous_radiusOpen 1))
    ((isOpenMap_radiusOpen 1).image_mem_nhds hk)

/-- A compact rectangle above the boundary contains a neighbourhood. -/
theorem Niemytzki.not_nowhere : ¬ NowhereLocallyCompactSpace Niemytzki := by
  let K : Set (ℝ × ℝ) := Icc (-1, 1) (1, 3)
  have h : ∀ q ∈ K, 0 < q.2 := fun _ h ↦ zero_lt_one.trans_le h.1.2
  apply compact_neighborhood (x := ofPlane (0, 2))
    (isCompact_Icc.image_of_continuousOn (continuousOn_ofPlane h))
  have hm : K ∈ 𝓝 (toPlane (ofPlane (0, 2))) := by
    rw [toPlane_ofPlane (by norm_num)]
    have hh : Icc (-1 : ℝ) 1 ×ˢ Icc (1 : ℝ) 3 ∈ 𝓝 ((0 : ℝ), (2 : ℝ)) :=
      prod_mem_nhds (Icc_mem_nhds (by norm_num) (by norm_num))
        (Icc_mem_nhds (by norm_num) (by norm_num))
    exact mem_of_superset hh fun _ h ↦ ⟨⟨h.1.1, h.2.1⟩, h.1.2, h.2.2⟩
  exact mem_of_superset (continuous_toPlane.continuousAt hm)
    fun x hx ↦ ⟨_, hx, ofPlane_toPlane _⟩

/-- A closed segment of the real axis is a compact neighbourhood of its midpoint. -/
theorem RadialMetric.not_nowhere : ¬ NowhereLocallyCompactSpace RadialMetric := by
  have hi : Isometry (fun t : ℝ ↦ toRad t) := by
    apply Isometry.of_dist_eq
    intro x y
    simp [dist_eq, rdist_of_coll (show Coll x y by simp [Coll]), ← Complex.ofReal_sub,
      Real.dist_eq]
  apply compact_neighborhood (x := toRad 1)
    ((isCompact_Icc (a := (0 : ℝ)) (b := 2)).image hi.continuous)
  refine mem_of_superset (Metric.ball_mem_nhds _ zero_lt_one) ?_
  intro z hz
  obtain ⟨w, rfl⟩ := toRad.surjective z
  rw [Metric.mem_ball, dist_eq] at hz
  have hc : Coll w 1 := by
    by_contra hn
    rw [rdist_of_not_coll hn, norm_one] at hz
    linarith [norm_nonneg w]
  have hw : (w.re : ℂ) = w := by
    simp only [Coll, Complex.one_im, mul_zero, Complex.one_re, mul_one] at hc
    exact Complex.ext rfl hc
  rw [rdist_of_coll hc, ← hw, ← Complex.ofReal_one, ← Complex.ofReal_sub, Complex.norm_real,
    Real.norm_eq_abs, abs_lt] at hz
  exact ⟨w.re, ⟨by linarith, by linarith⟩, congrArg toRad hw⟩

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.OrderedOrbitCounts
section _Consolidated_002

/-!
# Homeomorphism orbits and finite rank in ordered examples

Countable extent and finite Cantor–Bendixson rank imply the Lindelöf property.
This obstructs finite rank in spaces containing a countably compact noncompact
subspace. In contrast, the long ray has only two orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter
open scoped OnePoint

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem closed_derivative {S : Set X} (hs : IsClosed S) :
    IsClosed (cbDerivedSet S) := by
  apply isClosed_of_closure_subset
  intro x hx
  have hsub : cbDerivedSet S ⊆ S := fun _ h ↦ h.1
  refine ⟨hs.closure_subset (closure_mono hsub hx), ?_⟩
  by_contra h
  apply h (closure_mono _ hx)
  exact fun y hy ↦ ⟨hy.1, fun he ↦ h ((show y = x from he) ▸ hy.2)⟩

/-- A countable subcover of the nonisolated points leaves a closed discrete
remainder. Iterate down the finite derivative sequence. -/
theorem lindelofSpace_of_finiteRank_countableExtent [FiniteCantorBendixsonRankSpace X]
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  let D (m : ℕ) := cbDerivedSetIter m (univ : Set X)
  have hd (m : ℕ) : IsClosed (D m) := by
    induction m with
    | zero => exact isClosed_univ
    | succ m ih => exact closed_derivative ih
  suffices IsLindelof (D 0) from isLindelof_univ_iff.mp this
  have hl : IsLindelof (D n) := by simp [D, hn]
  clear hn
  induction n with
  | zero => exact hl
  | succ n ih =>
    apply ih
    apply isLindelof_iff_countable_subcover.mpr
    intro ι U ho hc
    obtain ⟨s, hs, hcov⟩ := hl.elim_countable_subcover U ho (fun _ h ↦ hc h.1)
    let A := D n \ ⋃ i ∈ s, U i
    have ha : IsClosed A := (hd n).sdiff (isOpen_biUnion fun i _ ↦ ho i)
    have ha' : IsDiscrete A := (isDiscrete_sdiff_cbDerivedSet (D n)).mono
      (fun _ hx ↦ ⟨hx.1, fun h ↦ hx.2 (hcov h)⟩)
    have hcount := countableExtent_iff.mp he _ ha ha'
    obtain ⟨t, ht, hcov'⟩ := hcount.isLindelof.elim_countable_subcover U ho
      (fun _ h ↦ hc h.1)
    refine ⟨s ∪ t, hs.union ht, fun x hx ↦ ?_⟩
    by_cases h : x ∈ ⋃ i ∈ s, U i
    · exact (biUnion_subset_biUnion_left subset_union_left) h
    exact (biUnion_subset_biUnion_left subset_union_right) (hcov' ⟨hx, h⟩)

/-- Continuous injections reflect finite rank. -/
theorem finiteRank_of_continuous_injective {f : X → Y} (hf : Continuous f)
    (hi : Function.Injective f) (h : FiniteCantorBendixsonRankSpace Y) :
    FiniteCantorBendixsonRankSpace X := by
  obtain ⟨n, hn⟩ := h.exists_cbDerivedSetIter_eq_empty
  have hm (m : ℕ) : MapsTo f (cbDerivedSetIter m univ) (cbDerivedSetIter m univ) := by
    induction m with
    | zero => exact fun _ _ ↦ trivial
    | succ m ih =>
      intro x hx
      rw [cbDerivedSetIter] at hx ⊢
      have hs : MapsTo f (cbDerivedSetIter m univ \ {x}) (cbDerivedSetIter m univ \ {f x}) :=
        fun _ hy ↦ ⟨ih hy.1, fun he ↦ hy.2 (hi he)⟩
      exact ⟨ih hx.1, hs.closure hf hx.2⟩
  exact ⟨n, eq_empty_of_forall_notMem fun x hx ↦ by simpa [hn] using hm n hx⟩

theorem not_finiteRank_of_countablyCompact [CountablyCompactSpace X] (h : ¬ CompactSpace X) :
    ¬ FiniteCantorBendixsonRankSpace X := by
  intro _
  have := lindelofSpace_of_finiteRank_countableExtent (X := X)
    (countableExtent_of_limitPointCompact limitPointCompact_of_countablyCompactSpace)
  exact h LindelofSpace.compactSpace

theorem OmegaOne.not_finiteRank : ¬ FiniteCantorBendixsonRankSpace OmegaOne :=
  not_finiteRank_of_countablyCompact OmegaOne.not_compactSpace

theorem ClosedOrdinalCPlus.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace ClosedOrdinalCPlus.Space :=
  fun h ↦ not_finiteRank_of_countablyCompact ClosedOrdinalCPlus.CPlus.not_compactSpace
    (finiteRank_of_continuous_injective WithTop.continuous_coe WithTop.coe_injective h)

theorem DeletedTychonoffPlank.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace DeletedTychonoffPlank :=
  fun h ↦ OmegaOne.not_finiteRank (finiteRank_of_continuous_injective
    DeletedTychonoffPlank.isOpenEmbedding_mkCoe_zero.continuous
    DeletedTychonoffPlank.isOpenEmbedding_mkCoe_zero.injective h)

theorem DeletedOrdinalSquare.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace DeletedOrdinalSquare :=
  fun h ↦ OmegaOne.not_finiteRank (finiteRank_of_continuous_injective
    DeletedOrdinalSquare.continuous_diagonal (fun _ _ e ↦ WithTop.coe_injective
      (congrArg (fun z : DeletedOrdinalSquare ↦ z.val.1) e)) h)

theorem OmegaOnePlusOneDoubledEndpoint.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace OmegaOnePlusOneDoubledEndpoint :=
  fun h ↦ OmegaOne.not_finiteRank (finiteRank_of_continuous_injective
    OmegaOnePlusOneDoubledEndpoint.isOpenEmbedding_embed.continuous
    OmegaOnePlusOneDoubledEndpoint.isOpenEmbedding_embed.injective h)

namespace OmegaOnePlusOnePlusReverseOmega

theorem not_finiteRank : ¬ FiniteCantorBendixsonRankSpace OmegaOnePlusOnePlusReverseOmega := by
  have hc : Continuous ofTop := by
    apply OrderTopology.continuous_iff.mpr
    intro z
    rcases eq_ofTop_or_eq_ofNat z with ⟨a, rfl⟩ | ⟨n, rfl⟩
    · have hi : ofTop ⁻¹' Ioi (ofTop a) = Ioi a := by ext; exact ofTop_lt_ofTop
      have hj : ofTop ⁻¹' Iio (ofTop a) = Iio a := by ext; exact ofTop_lt_ofTop
      rw [hi, hj]
      exact ⟨isOpen_Ioi, isOpen_Iio⟩
    · have hi : ofTop ⁻¹' Ioi (ofNat n) = ∅ :=
        eq_empty_of_forall_notMem fun _ ↦ not_ofNat_lt_ofTop
      have hj : ofTop ⁻¹' Iio (ofNat n) = univ :=
        eq_univ_of_forall fun a ↦ ofTop_lt_ofNat a n
      rw [hi, hj]
      exact ⟨isOpen_empty, isOpen_univ⟩
  exact fun h ↦ OmegaOne.not_finiteRank (finiteRank_of_continuous_injective WithTop.continuous_coe
    WithTop.coe_injective (finiteRank_of_continuous_injective hc (fun _ _ ↦ ofTop_inj.mp) h))

end OmegaOnePlusOnePlusReverseOmega

theorem ScatteredOmegaOneInterval.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace ScatteredOmegaOneInterval := by
  let D (n : ℕ) := cbDerivedSetIter n (univ : Set ScatteredOmegaOneInterval)
  have step (n : ℕ) : ∃ a : OmegaOne, ∀ b, a ≤ b →
      (⟨0, b⟩ : ScatteredOmegaOneInterval) ∈ D n := by
    induction n with
    | zero => exact ⟨⊥, fun _ _ ↦ trivial⟩
    | succ n ih =>
      obtain ⟨a, ha⟩ := ih
      obtain ⟨b, hb⟩ := exists_gt a
      refine ⟨b, fun c hc ↦ ⟨ha c (hb.le.trans hc), mem_closure_iff.mpr ?_⟩⟩
      intro U ho hx
      have hlt := hb.trans_le hc
      exact ⟨⟨0, a⟩, (ScatteredOmegaOneInterval.isOpen_iff.mp ho).1 0 c a hx hlt,
        ha a le_rfl, fun he ↦ hlt.ne (congrArg ScatteredOmegaOneInterval.level he)⟩
  rintro ⟨n, hn⟩
  obtain ⟨a, ha⟩ := step n
  exact (show D n = ∅ from hn).subset (ha a le_rfl)

theorem ScatteredOmegaOneDoubleTop.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace ScatteredOmegaOneDoubleTop :=
  fun h ↦ ScatteredOmegaOneInterval.not_finiteRank (finiteRank_of_continuous_injective
    ScatteredOmegaOneDoubleTop.continuous_base ScatteredOmegaOneDoubleTop.base_injective h)

theorem ScatteredOmegaOneNatTail.not_finiteRank :
    ¬ FiniteCantorBendixsonRankSpace ScatteredOmegaOneNatTail :=
  fun h ↦ ScatteredOmegaOneInterval.not_finiteRank (finiteRank_of_continuous_injective
    ScatteredOmegaOneNatTail.continuous_base ScatteredOmegaOneNatTail.base_injective h)

/-- The old part is open, so the derivative there is unchanged. -/
theorem onePoint_finiteRank_iff :
    FiniteCantorBendixsonRankSpace (OnePoint X) ↔ FiniteCantorBendixsonRankSpace X := by
  refine ⟨finiteRank_of_continuous_injective OnePoint.continuous_coe OnePoint.coe_injective, ?_⟩
  rintro ⟨n, hn⟩
  have h (m : ℕ) : OnePoint.some ⁻¹' cbDerivedSetIter m (univ : Set (OnePoint X)) ⊆
      cbDerivedSetIter m univ := by
    induction m with
    | zero => exact subset_univ _
    | succ m ih =>
      intro x hx
      rw [cbDerivedSetIter] at hx ⊢
      refine ⟨ih hx.1, closure_mono ?_
        (OnePoint.isOpenMap_coe.preimage_closure_subset_closure_preimage hx.2)⟩
      exact fun _ hy ↦ ⟨ih hy.1, fun he ↦ hy.2 (congrArg OnePoint.some he)⟩
  have hsub : cbDerivedSetIter n (univ : Set (OnePoint X)) ⊆ {∞} := by
    rintro (_ | x) hx
    · exact rfl
    · exact (hn.subset (h n (a := x) hx)).elim
  refine ⟨n + 1, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  rw [cbDerivedSetIter] at hx
  have hs : cbDerivedSetIter n (univ : Set (OnePoint X)) ⊆ {x} := by
    rw [show x = ∞ from hsub hx.1]
    exact hsub
  simpa [sdiff_eq_empty.mpr hs] using hx.2

/-- The bottom point and any one interior point meet all orbits. -/
theorem LongRay.finitelyManyOrbits : FinitelyManyOrbitsSpace LongRay := by
  let p : OpenLongRay := default
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨{⊥, p.val}, (finite_singleton _).insert _, fun x ↦ ?_⟩
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ x) with rfl | hx
  · exact ⟨⊥, Or.inl rfl, Homeomorph.refl _, rfl⟩
  let q : OpenLongRay := ⟨x, hx⟩
  obtain ⟨e, he⟩ := SpaceProperties.OpenLongRayHomeo.homogeneous_openLongRay.out p q
  let f : OpenLongRay ≃o OpenLongRay :=
    { toEquiv := e.toEquiv
      map_rel_iff' := (SpaceProperties.OpenLongRayHomeo.increasing e).le_iff_le }
  let s := OrderIso.sumLexIicIoi (⊥ : LongRay)
  let g := (s.symm.trans ((OrderIso.refl _).sumLexCongr f)).trans s
  refine ⟨p.val, Or.inr rfl, g.toHomeomorph, ?_⟩
  change s (((OrderIso.refl _).sumLexCongr f) (s.symm p.val)) = x
  rw [OrderIso.sumLexIicIoi_symm_apply_Ioi]
  exact congrArg Subtype.val he


private theorem closed_iter (n : ℕ) : IsClosed (cbDerivedSetIter n (univ : Set X)) := by
  induction n with
  | zero => exact isClosed_univ
  | succ n ih => exact closed_derivative ih

private theorem misses_previous {x : X} {n : ℕ} (hx : x ∉ cbDerivedSetIter (n + 1) univ) :
    x ∉ closure (cbDerivedSetIter n univ \ {x}) := by
  intro h
  exact hx ⟨(closed_iter n).closure_subset (closure_mono sdiff_subset h), h⟩

/-- At a pair the point ranks are at most additive. -/
private theorem product_bound (k : ℕ) (x : X) (y : Y) (n m : ℕ) (he : n + m = k)
    (hx : x ∉ cbDerivedSetIter (n + 1) univ) (hy : y ∉ cbDerivedSetIter (m + 1) univ) :
    (x, y) ∉ cbDerivedSetIter (k + 1) univ := by
  induction k using Nat.strong_induction_on generalizing n m x y with
  | ind k ih =>
    intro hp
    rw [cbDerivedSetIter] at hp
    obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hab, hne⟩ := mem_closure_iff.mp hp.2 _
      (isClosed_closure.isOpen_compl.prod isClosed_closure.isOpen_compl)
      (show (x, y) ∈ (closure (cbDerivedSetIter n univ \ {x}))ᶜ ×ˢ
        (closure (cbDerivedSetIter m univ \ {y}))ᶜ from ⟨misses_previous hx, misses_previous hy⟩)
    have hax : a ∉ cbDerivedSetIter (n + 1) univ := by
      rw [cbDerivedSetIter]
      intro h
      by_cases e : a = x
      · exact ha (e ▸ h.2)
      exact ha (subset_closure ⟨h.1, e⟩)
    have hby : b ∉ cbDerivedSetIter (m + 1) univ := by
      rw [cbDerivedSetIter]
      intro h
      by_cases e : b = y
      · exact hb (e ▸ h.2)
      exact hb (subset_closure ⟨h.1, e⟩)
    by_cases e : a = x
    · have hb' : b ∉ cbDerivedSetIter m univ :=
        fun h ↦ hb (subset_closure ⟨h, fun e' ↦ hne (Prod.ext e e')⟩)
      cases m with
      | zero => exact hb' trivial
      | succ m =>
        obtain rfl : k = (n + m) + 1 := by omega
        exact ih (n + m) (by omega) a b n m rfl hax hb' hab
    · have ha' : a ∉ cbDerivedSetIter n univ := fun h ↦ ha (subset_closure ⟨h, e⟩)
      cases n with
      | zero => exact ha' trivial
      | succ n =>
        obtain rfl : k = (n + m) + 1 := by omega
        exact ih (n + m) (by omega) a b n m rfl ha' hby hab

theorem product_finiteRank_iff [Nonempty X] [Nonempty Y] :
    FiniteCantorBendixsonRankSpace (X × Y) ↔
      FiniteCantorBendixsonRankSpace X ∧ FiniteCantorBendixsonRankSpace Y := by
  constructor
  · intro h
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨y⟩ := ‹Nonempty Y›
    exact ⟨finiteRank_of_continuous_injective (continuous_id.prodMk (continuous_const (y := y)))
        (fun _ _ e ↦ congrArg Prod.fst e) h,
      finiteRank_of_continuous_injective ((continuous_const (y := x)).prodMk continuous_id)
        (fun _ _ e ↦ congrArg Prod.snd e) h⟩
  rintro ⟨⟨n, hn⟩, ⟨m, hm⟩⟩
  refine ⟨n + m + 1, eq_empty_of_forall_notMem ?_⟩
  rintro ⟨x, y⟩
  apply product_bound _ x y n m rfl
  · simp [cbDerivedSetIter, hn, cbDerivedSet]
  · simp [cbDerivedSetIter, hm, cbDerivedSet]


open TopologicalSpace

private theorem onePoint_firstCountable [FirstCountableTopology X]
    (h : (𝓝 (∞ : OnePoint X)).IsCountablyGenerated) :
    FirstCountableTopology (OnePoint X) := by
  constructor
  rintro (_ | x)
  · exact h
  change (𝓝 (x : OnePoint X)).IsCountablyGenerated
  rw [← OnePoint.isOpenEmbedding_coe.map_nhds_eq]
  infer_instance

theorem onePoint_fixes_infty [FirstCountableTopology X]
    (h : ¬ FirstCountableTopology (OnePoint X)) (e : OnePoint X ≃ₜ OnePoint X) : e ∞ = ∞ := by
  cases ht : e ∞ with
  | infty => rfl
  | coe x =>
    exfalso
    apply h
    apply onePoint_firstCountable
    rw [← e.symm_apply_apply ∞, ← e.symm.map_nhds_eq, ht,
      ← OnePoint.isOpenEmbedding_coe.map_nhds_eq]
    infer_instance

theorem onePoint_hfpp [FirstCountableTopology X] (h : ¬ FirstCountableTopology (OnePoint X)) :
    HomeomorphismFixedPointProperty (OnePoint X) :=
  ⟨fun e ↦ ⟨∞, onePoint_fixes_infty h e⟩⟩

theorem onePoint_not_openOrbits [FirstCountableTopology X]
    (h : ¬ FirstCountableTopology (OnePoint X)) : ¬ OpenOrbitsSpace (OnePoint X) := by
  intro ho
  have ha : IsOpen ({∞} : Set (OnePoint X)) := by
    convert ho.out ∞ using 1
    ext x
    exact ⟨fun e ↦ ⟨Homeomorph.refl _, (show x = ∞ from e).symm⟩,
      fun ⟨f, hf⟩ ↦ hf.symm.trans (onePoint_fixes_infty h f)⟩
  apply h
  apply onePoint_firstCountable
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp ha]
  infer_instance


/-- The two endpoints force a crossing of the diagonal. -/
theorem fixedPointProperty_of_connected_completeLinearlyOrderable [PreconnectedSpace X]
    (h : ∃ o : CompleteLinearOrder X, letI := o; OrderTopology X) : FixedPointProperty X := by
  obtain ⟨o, ho⟩ := h
  let := o
  exact ⟨fun f hf ↦ intermediate_value_univ₂ (a := ⊤) (b := ⊥) hf continuous_id le_top bot_le⟩


namespace OmegaOnePlusOnePlusReverseOmega

private theorem countable_neighbourhood {x : OmegaOnePlusOnePlusReverseOmega} (hx : x ≠ ofTop ⊤) :
    ∃ U, IsOpen U ∧ x ∈ U ∧ U.Countable := by
  rcases eq_ofTop_or_eq_ofNat x with ⟨a, rfl⟩ | ⟨n, rfl⟩
  · cases a using WithTop.recTopCoe with
    | top => exact (hx rfl).elim
    | coe a =>
      refine ⟨Iic (ofTop a), isOpen_Iic_ofTop_coe _, mem_Iic.mpr le_rfl,
        ((OmegaOne.countable_Iic a).image fun b ↦ ofTop b).mono ?_⟩
      intro x h
      rcases eq_ofTop_or_eq_ofNat x with ⟨b, rfl⟩ | ⟨n, rfl⟩
      · cases b using WithTop.recTopCoe with
        | top => exact ((WithTop.coe_lt_top a).not_ge (ofTop_le_ofTop.mp h)).elim
        | coe b => exact ⟨b, WithTop.coe_le_coe.mp (ofTop_le_ofTop.mp h), rfl⟩
      exact (not_ofNat_le_ofTop h).elim
  exact ⟨_, isOpen_singleton_ofNat _, rfl, countable_singleton _⟩

theorem hfpp : HomeomorphismFixedPointProperty OmegaOnePlusOnePlusReverseOmega := by
  refine ⟨fun e ↦ ⟨ofTop ⊤, ?_⟩⟩
  by_contra h
  obtain ⟨U, ho, hx, hc⟩ := countable_neighbourhood h
  have hi : Function.Injective (fun a : OmegaOne ↦ e (ofTop a)) :=
    fun _ _ he ↦ WithTop.coe_injective (ofTop_inj.mp (e.injective he))
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable (hc.preimage hi)
  obtain ⟨_, ⟨hu, hgt⟩, b, rfl⟩ := mem_closure_iff.mp top_mem_closure _
    ((ho.preimage e.continuous).inter isOpen_Ioi)
    ⟨hx, ofTop_lt_ofTop.mpr (WithTop.coe_lt_top a)⟩
  exact (WithTop.coe_lt_coe.mp (ofTop_lt_ofTop.mp hgt)).not_ge (ha hu)

end OmegaOnePlusOnePlusReverseOmega

namespace ClosedOrdinalCPlus

theorem hfpp : HomeomorphismFixedPointProperty Space := by
  refine ⟨fun e ↦ ⟨⊤, ?_⟩⟩
  by_contra h
  obtain ⟨a, ha⟩ := WithTop.ne_top_iff_exists.mp h
  obtain ⟨b, hb⟩ := exists_gt a
  let S := {c : CPlus | e c < (b : Space)}
  have hs : Cardinal.mk S ≤ Cardinal.continuum := by
    have he (c : S) : e c.val ≠ ⊤ := ne_top_of_lt c.property
    let f (c : S) : Iio b :=
      ⟨(e c.val).untop (he c), mem_Iio.mpr (WithTop.coe_lt_coe.mp (by
        rw [WithTop.coe_untop]
        exact c.property))⟩
    refine (Cardinal.mk_le_of_injective (f := f) ?_).trans (CPlus.card_Iio_le_continuum b)
    intro c d heq
    apply Subtype.ext
    apply WithTop.coe_injective
    apply e.injective
    simpa [f] using congrArg (fun x : Iio b ↦ (x.val : Space)) heq
  obtain ⟨c, hc⟩ := CPlus.bddAbove_of_card_le_continuum hs
  have ht : e ⊤ < (b : Space) := by rw [← ha]; exact WithTop.coe_lt_coe.mpr hb
  have hm : ∀ᶠ d : CPlus in atTop, e d < (b : Space) :=
    ((e.continuous.tendsto ⊤).comp WithTop.tendsto_coe_atTop).eventually
      (isOpen_Iio.eventually_mem ht)
  obtain ⟨d, hd, hgt⟩ := (hm.and (eventually_gt_atTop c)).exists
  exact hgt.not_ge (hc hd)

end ClosedOrdinalCPlus


private theorem longRay_fixes_bot (e : LongRay ≃ₜ LongRay) : e ⊥ = ⊥ := by
  rcases e.continuous.strictMono_of_inj e.injective with h | h
  · apply le_antisymm _ bot_le
    simpa using h.monotone (bot_le : ⊥ ≤ e.symm ⊥)
  obtain ⟨x, hx⟩ := exists_gt (e ⊥)
  obtain ⟨y, rfl⟩ := e.surjective x
  exact (hx.not_ge (h.antitone bot_le)).elim

theorem LongRay.hfpp : HomeomorphismFixedPointProperty LongRay :=
  ⟨fun e ↦ ⟨⊥, longRay_fixes_bot e⟩⟩

theorem LongRay.not_openOrbits : ¬ OpenOrbitsSpace LongRay := by
  intro h
  have hx : (⊥ : LongRay) ∈ closure (Ioi ⊥) := by
    rw [closure_Ioi' (exists_gt (⊥ : LongRay))]
    exact self_mem_Ici
  obtain ⟨x, ⟨e, he⟩, hgt⟩ := mem_closure_iff.mp hx _ (h.out ⊥) ⟨Homeomorph.refl _, rfl⟩
  exact (show ⊥ < x from hgt).ne ((longRay_fixes_bot e).symm.trans he)

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SeparatedActions
section _Consolidated_003

/-!
# Two-point transitivity and the countable power of the Sorgenfrey line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

open Set Topology OpenProblems.Solutions.ClopenTranslationSwap

/-- On a homogeneous totally separated space the stabilizer of a point acts
transitively on the remaining points. -/
theorem separated_stabilizer {X : Type*} [TopologicalSpace X] [TotallySeparatedSpace X]
    [HomogeneousSpace X] (p x y : X) (hx : x ≠ p) (hy : y ≠ p) :
    ∃ f : X ≃ₜ X, f p = p ∧ f x = y := by
  by_cases he : x = y
  · exact ⟨Homeomorph.refl X, rfl, he⟩
  obtain ⟨e, hxy⟩ := HomogeneousSpace.out x y
  obtain ⟨A, ha, hxa, hya⟩ := exists_isClopen_of_totally_separated he
  obtain ⟨B, hb, hxb, hpb⟩ := exists_isClopen_of_totally_separated hx
  obtain ⟨C, hc, hyc, hpc⟩ := exists_isClopen_of_totally_separated hy
  let D := (A ∩ B) ∩ e ⁻¹' (Aᶜ ∩ C)
  have hd : IsClopen D := (ha.inter hb).inter ((ha.compl.inter hc).preimage e.continuous)
  have hxd : x ∈ D := ⟨⟨hxa, hxb⟩, show e x ∈ Aᶜ ∩ C by rw [hxy]; exact ⟨hya, hyc⟩⟩
  have dis : ∀ z ∈ D, e z ∉ D := fun _ hz hz' ↦ hz.2.1 hz'.1.1
  refine ⟨clopenSwap e D hd dis, ?_, (clopenSwap_apply_of_mem _ _ _ _ hxd).trans hxy⟩
  apply clopenSwap_apply_of_not_mem
  · exact fun h ↦ hpb h.1.2
  · exact fun h ↦ hpc (e.apply_symm_apply p ▸ (show e (e.symm p) ∈ C from h.2.2))

/-- Homogeneity implies two-point transitivity in a totally separated space. -/
theorem stronglyTwoHomogeneous_of_totallySeparated {X : Type*} [TopologicalSpace X]
    [TotallySeparatedSpace X] [HomogeneousSpace X] : StronglyTwoHomogeneousSpace X where
  out a b x y hab hxy := by
    obtain ⟨e, h⟩ := HomogeneousSpace.out a x
    obtain ⟨f, hx, hy⟩ := separated_stabilizer x (e b) y
      (by rw [← h]; exact e.injective.ne hab.symm) hxy.symm
    exact ⟨e.trans f, by simp [h, hx], hy⟩

/-- The plane sits as a closed subspace by repeating its second coordinate. -/
theorem SorgenfreyLine.closedDiscrete_countablePower :
    ∃ s : Set (ℕ → SorgenfreyLine), IsClosed s ∧ IsDiscrete s ∧
      Cardinal.continuum ≤ Cardinal.mk s := by
  let f : SorgenfreyLine × SorgenfreyLine → ℕ → SorgenfreyLine :=
    fun p n ↦ if n = 0 then p.1 else p.2
  let g : (ℕ → SorgenfreyLine) → SorgenfreyLine × SorgenfreyLine := fun u ↦ (u 0, u 1)
  have hf : Continuous f := by
    apply continuous_pi
    intro n
    by_cases hn : n = 0
    · simpa only [f, ite_eq_left hn] using (continuous_fst (X := SorgenfreyLine)
        (Y := SorgenfreyLine))
    · simp only [f, ite_eq_right hn]
      exact continuous_snd
  have hg : Continuous g := (continuous_apply _).prodMk (continuous_apply _)
  have hl : Function.LeftInverse g f := by intro p; simp [g, f]
  have he : IsClosedEmbedding f := by
    refine ⟨IsEmbedding.of_leftInverse hl hg hf, ?_⟩
    have eq : range f = {u | f (g u) = u} := by
      ext u
      exact ⟨by rintro ⟨p, rfl⟩; exact congrArg f (hl p), fun h ↦ ⟨g u, h⟩⟩
    rw [eq]
    exact isClosed_eq (hf.comp hg) continuous_id
  obtain ⟨s, hs, hd, hc⟩ := exists_closed_discrete_continuum_le_prod
  exact ⟨f '' s, he.isClosedMap s hs, hd.image he.isEmbedding.isInducing,
    by rwa [Cardinal.mk_image_eq he.injective]⟩

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.SineOrbits
section _Consolidated_004

/-!
# Finite orbit decompositions on sine curves

Slide points along the graph by reparametrizing compact subarcs. A motion on
the limiting segment extends to the graph by reparametrizing every monotone
half-wave in the same way.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Real

namespace TopologyByExample.HomeoGroups.SineOrbits

open SineCurves

private structure Shift where
  e : ℝ ≃ₜ ℝ
  lo : e (-1) = -1
  hi : e 1 = 1
  stop : e (sin 1) = sin 1
  floor : e (-2) = -2

namespace Shift

private def rev (f : Shift) : Shift where
  e := f.e.symm
  lo := f.e.symm_apply_eq.mpr f.lo.symm
  hi := f.e.symm_apply_eq.mpr f.hi.symm
  stop := f.e.symm_apply_eq.mpr f.stop.symm
  floor := f.e.symm_apply_eq.mpr f.floor.symm

private theorem increasing (f : Shift) : StrictMono f.e := by
  refine (f.e.continuous.strictMono_of_inj f.e.injective).resolve_right ?_
  intro h
  have hh := h (show (-1 : ℝ) < 1 by norm_num)
  rw [f.lo,f.hi] at hh
  norm_num at hh

private theorem mem (f : Shift) (t : ℝ) : f.e (sin t) ∈ Icc (-1) 1 :=
  ⟨f.lo ▸ f.increasing.monotone (neg_one_le_sin t),
    f.hi ▸ f.increasing.monotone (sin_le_one t)⟩

private def phase (f : Shift) (t : ℝ) :=
  if 0 ≤ cos t then t - arcsin (sin t) + arcsin (f.e (sin t))
  else t + arcsin (sin t) - arcsin (f.e (sin t))

private theorem fixed (f : Shift) {t : ℝ} (ht : f.e (sin t) = sin t) : f.phase t = t := by
  unfold phase
  rw [ht]
  split <;> ring

private theorem continuous_phase (f : Shift) : Continuous f.phase := by
  unfold phase
  apply Continuous.if_le _ _ continuous_const continuous_cos
  · intro t ht
    have hs : f.e (sin t) = sin t := by
      rcases cos_eq_zero_iff_sin_eq.mp ht.symm with h|h
      · rw [h,f.hi]
      · rw [h,f.lo]
    rw [hs]
    ring
  · fun_prop
  · fun_prop

private theorem trig (f : Shift) (t : ℝ) :
    sin (f.phase t) = f.e (sin t) ∧
    cos (f.phase t) = if 0 ≤ cos t then cos (arcsin (f.e (sin t)))
      else -cos (arcsin (f.e (sin t))) := by
  have h : cos (arcsin (sin t)) = |cos t| := by
    rw [cos_arcsin, ← Real.cos_sq',Real.sqrt_sq_eq_abs]
  have h1 := sin_sq_add_cos_sq t
  have h2 := sin_arcsin' (f.mem t)
  have h3 := sin_arcsin' (sin_mem_Icc t)
  unfold phase
  split_ifs with ht
  · rw [abs_of_nonneg ht] at h
    rw [sin_add,cos_add,sin_sub,cos_sub,h,h2,h3]
    constructor
    · linear_combination f.e (sin t) * h1
    · linear_combination cos (arcsin (f.e (sin t))) * h1
  · rw [abs_of_neg (lt_of_not_ge ht)] at h
    rw [sin_sub,cos_sub,sin_add,cos_add,h,h2,h3]
    constructor
    · linear_combination f.e (sin t) * h1
    · linear_combination -cos (arcsin (f.e (sin t))) * h1

private theorem phase_rev (f : Shift) (t : ℝ) : f.rev.phase (f.phase t) = t := by
  have ht : 0 ≤ cos (f.phase t) ↔ 0 ≤ cos t := by
    rw [(f.trig t).2]
    split
    · exact iff_of_true (cos_arcsin_nonneg _) (by assumption)
    next hn =>
      refine iff_of_false ?_ hn
      intro hh
      have he := le_antisymm (neg_nonneg.mp hh) (cos_arcsin_nonneg _)
      have hs := cos_eq_zero_iff_sin_eq.mp he
      rw [sin_arcsin' (f.mem t)] at hs
      apply hn
      apply le_of_eq
      symm
      apply cos_eq_zero_iff_sin_eq.mpr
      exact hs.imp (fun h ↦ f.e.injective (h.trans f.hi.symm))
        (fun h ↦ f.e.injective (h.trans f.lo.symm))
  rw [phase, if_congr ht rfl rfl,(f.trig t).1]
  simp only [rev,Homeomorph.symm_apply_apply]
  unfold phase
  split <;> ring

private theorem phase_mono (f : Shift) : StrictMono f.phase := by
  have h : LeftInverse f.rev.phase f.phase := f.phase_rev
  refine (f.continuous_phase.strictMono_of_inj h.injective).resolve_right ?_
  intro ha
  have hl : 1 < π/2 := by linarith [pi_gt_three]
  have he := ha hl
  rw [f.fixed f.stop, f.fixed (by rw [sin_pi_div_two,f.hi])] at he
  exact (not_lt_of_ge hl.le) he

private def horiz (f : Shift) (x : ℝ) :=
  if x ∈ Ioc (0 : ℝ) 1 then (f.phase x⁻¹)⁻¹ else x

private theorem bound (f : Shift) {x : ℝ} (hx : x ∈ Ioc (0 : ℝ) 1) :
    1 ≤ f.phase x⁻¹ :=
  (f.fixed f.stop).symm.le.trans (f.phase_mono.monotone
    (one_le_inv₀ hx.1 |>.mpr hx.2))

private theorem horiz_mem (f : Shift) {x : ℝ} (hx : x ∈ Ioc (0 : ℝ) 1) :
    f.horiz x ∈ Ioc (0 : ℝ) 1 := by
  rw [horiz,ite_eq_left hx]
  have h := f.bound hx
  exact ⟨inv_pos.mpr (zero_lt_one.trans_le h),inv_le_one_of_one_le₀ h⟩

private theorem horiz_rev (f : Shift) (x : ℝ) : f.rev.horiz (f.horiz x) = x := by
  by_cases hx : x ∈ Ioc (0 : ℝ) 1
  · rw [horiz,ite_eq_left (f.horiz_mem hx),horiz,ite_eq_left hx,inv_inv,phase_rev,inv_inv]
  simp only [horiz,hx,↓reduceIte]

private theorem horiz_mono (f : Shift) : StrictMono f.horiz := by
  intro x y hxy
  by_cases hx : x ∈ Ioc (0 : ℝ) 1
  · by_cases hy : y ∈ Ioc (0 : ℝ) 1
    · rw [horiz,horiz,ite_eq_left hx,ite_eq_left hy]
      exact inv_strictAnti₀ (zero_lt_one.trans_le (f.bound hy))
        (f.phase_mono (inv_strictAnti₀ hx.1 hxy))
    exact (f.horiz_mem hx).2.trans_lt (by
      rw [horiz,ite_eq_right hy]
      exact lt_of_not_ge fun h ↦ hy ⟨hx.1.trans hxy,h⟩)
  · rw [horiz,ite_eq_right hx]
    by_cases hy : y ∈ Ioc (0 : ℝ) 1
    · exact (le_of_not_gt fun h ↦ hx ⟨h,hxy.le.trans hy.2⟩).trans_lt (f.horiz_mem hy).1
    rwa [horiz,ite_eq_right hy]

private def horizontal (f : Shift) : ℝ ≃ₜ ℝ :=
  (show ℝ ≃o ℝ from ⟨⟨f.horiz,f.rev.horiz,f.horiz_rev,f.rev.horiz_rev⟩,
    f.horiz_mono.le_iff_le⟩).toHomeomorph

private theorem hzero (f : Shift) : f.horizontal 0 = 0 := by
  change f.horiz 0 = 0
  simp [horiz]

private theorem hone (f : Shift) : f.horizontal 1 = 1 := by
  change f.horiz 1 = 1
  simp [horiz,f.fixed f.stop]

private def plane (f : Shift) := f.horizontal.prodCongr f.e

private theorem graph_maps (f : Shift) : MapsTo f.plane graph graph := by
  rintro _ ⟨x,hx,rfl⟩
  refine ⟨f.horiz x,f.horiz_mem hx,Prod.ext rfl ?_⟩
  change sin (f.horiz x)⁻¹ = f.e (sin x⁻¹)
  rw [horiz,ite_eq_left hx,inv_inv,(f.trig _).1]


private theorem seg (f : Shift) {a b y : ℝ} (ha : f.e a = a) (hb : f.e b = b)
    (hy : y ∈ Icc a b) : f.e y ∈ Icc a b :=
  ⟨ha.symm.le.trans (f.increasing.monotone hy.1),
    (f.increasing.monotone hy.2).trans hb.le⟩

private theorem closed_maps (f : Shift) : MapsTo f.plane closedSineCurve closedSineCurve := by
  rintro p (hp|⟨hx,hy⟩)
  · exact Or.inl (f.graph_maps hp)
  · exact Or.inr ⟨(congrArg f.horizontal (show p.1 = 0 from hx)).trans f.hzero,
      f.seg f.lo f.hi hy⟩

private theorem warsaw_maps (f : Shift) : MapsTo f.plane warsawCircle warsawCircle := by
  rintro p (hp|((⟨hx,hy⟩|⟨hx,hy⟩)|⟨hx,hy⟩))
  · exact Or.inl (f.closed_maps hp)
  · exact Or.inr (Or.inl (Or.inl ⟨(congrArg f.horizontal (show p.1 = 0 from hx)).trans f.hzero,
      f.seg f.floor f.hi hy⟩))
  · exact Or.inr (Or.inl (Or.inr ⟨⟨f.hzero.symm.le.trans (f.horiz_mono.monotone hx.1),
      (f.horiz_mono.monotone hx.2).trans f.hone.le⟩,
      (congrArg f.e (show p.2 = -2 from hy)).trans f.floor⟩))
  · exact Or.inr (Or.inr ⟨(congrArg f.horizontal (show p.1 = 1 from hx)).trans f.hone,
      f.seg f.floor f.stop hy⟩)

end Shift

private abbrev Pt := ℝ × ℝ

private def Covers (S A : Set Pt) :=
  (Quotient.mk (homeoOrbitSetoid S) '' (Subtype.val ⁻¹' A : Set S)).Finite

variable {S A B : Set (ℝ × ℝ)}

private theorem Covers.mono (h : Covers S A) (hb : B ⊆ A) : Covers S B :=
  Set.Finite.subset h (image_mono (preimage_mono hb))

private theorem Covers.union (h : Covers S A) (k : Covers S B) : Covers S (A ∪ B) := by
  unfold Covers
  rw [preimage_union,image_union]
  exact Set.Finite.union h k

private theorem Covers.finish (h : Covers S A) (ha : S ⊆ A) : FinitelyManyOrbitsSpace S := by
  have ht : (univ : Set (Quotient (homeoOrbitSetoid S))).Finite := by
    refine Set.Finite.subset h ?_
    intro z _
    exact ⟨z.out,ha z.out.property,z.out_eq⟩
  exact ⟨finite_univ_iff.mp ht⟩

private theorem one_orbit (h : ∀ x y : S, x.val ∈ A → y.val ∈ A → ∃ e : S ≃ₜ S, e x = y) :
    Covers S A := by
  apply Set.Subsingleton.finite
  rintro _ ⟨x,hx,rfl⟩ _ ⟨y,hy,rfl⟩
  exact Quotient.sound (h x y hx hy)

private theorem point (S : Set Pt) (a : Pt) : Covers S {a} :=
  one_orbit fun x y hx hy ↦ ⟨Homeomorph.refl _,Subtype.ext
    ((show x.val = a from hx).trans (show y.val = a from hy).symm)⟩

private theorem vertical_open (hs : ∀ f : Shift, MapsTo f.plane S S)
    {k : ℝ} (hk : k = 0 ∨ k = 1) {a b : ℝ}
    (hlo : (-1 : ℝ) ∉ Ioo a b) (hhi : (1 : ℝ) ∉ Ioo a b)
    (hstop : sin 1 ∉ Ioo a b) (hfloor : (-2 : ℝ) ∉ Ioo a b) :
    Covers S ({k} ×ˢ Ioo a b) := by
  refine one_orbit fun x y hx hy ↦ ?_
  obtain ⟨e,he,he'⟩ := move_in_interval hx.2 hy.2
  let f : Shift := ⟨e,he' _ hlo,he' _ hhi,he' _ hstop,he' _ hfloor⟩
  have hf (z : Pt) : z ∈ S ↔ f.plane z ∈ S := by
    refine ⟨fun hz ↦ hs f hz, fun hz ↦ ?_⟩
    have hm : f.plane.symm (f.plane z) ∈ S := hs f.rev hz
    rwa [f.plane.symm_apply_apply] at hm
  refine ⟨f.plane.subtype hf,Subtype.ext (Prod.ext ?_ he)⟩
  change f.horizontal x.val.1 = y.val.1
  rw [show x.val.1 = k from hx.1,show y.val.1 = k from hy.1]
  exact hk.elim (fun h ↦ h.symm ▸ f.hzero) (fun h ↦ h.symm ▸ f.hone)

private theorem vertical (hs : ∀ f : Shift, MapsTo f.plane S S)
    {k : ℝ} (hk : k = 0 ∨ k = 1) : Covers S ({k} ×ˢ Icc (-2) 1) := by
  have h1 := neg_one_le_sin 1
  have h2 := sin_le_one 1
  have ha : Covers S ({k} ×ˢ Ioo (-2) (-1)) := vertical_open hs hk
    (by simp) (by simp) (by simp [not_lt.mpr h1]) (by simp)
  have hb : Covers S ({k} ×ˢ Ioo (-1) (sin 1)) := vertical_open hs hk
    (by simp) (by simp [not_lt.mpr h2]) (by simp) (by norm_num)
  have hc : Covers S ({k} ×ˢ Ioo (sin 1) 1) := vertical_open hs hk
    (by simp [not_lt.mpr h1]) (by simp) (by simp) (by intro h; linarith [h.1])
  refine ((((((ha.union hb).union hc).union (point S (k,-2))).union (point S (k,-1))).union
    (point S (k,sin 1))).union (point S (k,1))).mono ?_
  rintro ⟨x,y⟩ ⟨rfl,hy⟩
  simp only [mem_union,mem_prod,mem_singleton_iff,mem_Ioo,Prod.mk.injEq]
  grind


open RelativeOpenEmbedding

private theorem arc {γ : ℝ → ℝ × ℝ} (hc : ContinuousOn γ (Ioo 0 1))
    (hk : ∀ t ∈ Ioo 0 1, (γ t).1 = t) (hS : MapsTo γ (Ioo 0 1) S)
    (ho : IsOpen (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set S)) : Covers S (γ '' Ioo 0 1) := by
  let U : Set S := Subtype.val ⁻¹' (γ '' Ioo 0 1)
  have hγ (z : U) : z.val.val.1 ∈ Ioo (0 : ℝ) 1 ∧ γ z.val.val.1 = z.val.val := by
    obtain ⟨t,ht,he⟩ := (show z.val.val ∈ γ '' Ioo 0 1 from z.property)
    rw [← he,hk t ht]
    exact ⟨ht,rfl⟩
  let e : U ≃ₜ Ioo (0 : ℝ) 1 := {
    toFun := fun z ↦ ⟨_,(hγ z).1⟩
    invFun := fun z ↦ ⟨⟨γ z.val,hS z.property⟩,⟨z.val,z.property,rfl⟩⟩
    left_inv := fun z ↦ Subtype.ext (Subtype.ext (hγ z).2)
    right_inv := fun z ↦ Subtype.ext (hk _ z.property)
    continuous_toFun := by fun_prop
    continuous_invFun := (hc.domRestrict.subtype_mk _).subtype_mk _ }
  refine one_orbit fun x y hx hy ↦ ?_
  let u := e ⟨x,hx⟩
  let v := e ⟨y,hy⟩
  obtain ⟨a,ha,ha'⟩ := exists_between (lt_min u.property.1 v.property.1)
  obtain ⟨b,hb,hb'⟩ := exists_between (max_lt u.property.2 v.property.2)
  obtain ⟨f,hf,hfix⟩ := move_in_interval
    (show u.val ∈ Ioo a b from ⟨ha'.trans_le (min_le_left ..), (le_max_left ..).trans_lt hb⟩)
    (show v.val ∈ Ioo a b from ⟨ha'.trans_le (min_le_right ..), (le_max_right ..).trans_lt hb⟩)
  have hsub : Icc a b ⊆ Ioo 0 1 := fun _ hz ↦ ⟨ha.trans_le hz.1,hz.2.trans_lt hb'⟩
  have hfsub (t : ℝ) : t ∈ Ioo 0 1 ↔ f t ∈ Ioo 0 1 := by
    by_cases ht : t ∈ Ioo a b
    · have hft : f t ∈ Ioo a b := by
        by_contra hn
        exact hn ((f.injective (hfix _ hn)).symm ▸ ht)
      exact iff_of_true (hsub (Ioo_subset_Icc_self ht)) (hsub (Ioo_subset_Icc_self hft))
    rw [hfix _ ht]
  let g := (e.trans (f.subtype hfsub)).trans e.symm
  have hfixU : BoundaryIdentity g := by
    let K := (Subtype.val : U → S) '' (e ⁻¹' ((Subtype.val : Ioo (0 : ℝ) 1 → ℝ) ⁻¹' Icc a b))
    have hK : IsCompact K := by
      apply IsCompact.image _ continuous_subtypeVal
      rw [e.isEmbedding.isCompact_iff,e.surjective.image_preimage,
        IsInducing.subtypeVal.isCompact_iff,image_preimage_eq_of_subset (by
          rw [Subtype.range_coe]; exact hsub)]
      exact isCompact_Icc
    intro z hz
    refine ⟨Kᶜ,hK.isClosed.isOpen_compl.mem_nhds (by rintro ⟨w,_,rfl⟩; exact hz w.property),
      fun p hp ↦ ?_⟩
    have hn : (e p).val ∉ Ioo a b := fun h ↦ hp ⟨p,Ioo_subset_Icc_self h,rfl⟩
    exact congrArg Subtype.val (show g p = p from e.symm_apply_eq.mpr (Subtype.ext (hfix _ hn)))
  have he := isOpenEmbedding_extend ho g.isOpenEmbedding hfixU
  have hsur : Surjective (RelativeOpenEmbedding.extend g) := by
    intro z
    by_cases hz : z ∈ U
    · obtain ⟨w,hw⟩ := g.surjective ⟨z,hz⟩
      exact ⟨w.val,(extend_apply_mem g w).trans (congrArg Subtype.val hw)⟩
    exact ⟨z,extend_apply_notMem g hz⟩
  refine ⟨he.toHomeomorphOfSurjective hsur, (extend_apply_mem g ⟨x,hx⟩).trans ?_⟩
  exact congrArg Subtype.val (show g ⟨x,hx⟩ = ⟨y,hy⟩ from e.symm_apply_eq.mpr (Subtype.ext hf))


private theorem horizontal_cases {p : Pt} (hp : p ∈ warsawCircle) (hx : p.1 ∈ Ioo 0 1) :
    p.2 = sin p.1⁻¹ ∨ p.2 = -2 := by
  rw [WarsawCircle.warsawCircle_eq] at hp
  rcases hp with h|((h|h)|h)
  · exact Or.inl (of_mem_graph h).2
  · exact (hx.1.ne' h.1).elim
  · exact Or.inr h.2
  · exact (hx.2.ne h.1).elim

private theorem graph_piece (hsub : SineCurves.graph ⊆ S) (hs : S ⊆ warsawCircle) :
    Covers S SineCurves.graph := by
  let γ := fun x : ℝ ↦ (x,sin x⁻¹)
  have ho : IsOpen (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set S) := by
    have he : (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set S) =
        {p : S | p.val.1 ∈ Ioo 0 1 ∧ -2 < p.val.2} := by
      ext p
      change p.val ∈ γ '' Ioo 0 1 ↔ _
      constructor
      · rintro ⟨x,hx,h⟩
        change p.val.1 ∈ Ioo 0 1 ∧ -2 < p.val.2
        rw [← h]
        exact ⟨hx,lt_of_lt_of_le (by norm_num) (neg_one_le_sin _)⟩
      rintro ⟨hx,hy⟩
      exact ⟨_,hx,Prod.ext rfl ((horizontal_cases (hs p.property) hx).resolve_right hy.ne').symm⟩
    rw [he]
    exact (isOpen_Ioo.preimage continuous_subtypeVal.fst).inter
      (isOpen_lt continuous_const continuous_subtypeVal.snd)
  have h := arc (γ := γ) (continuousOn_graphMap.mono fun _ h ↦ h.1)
    (fun _ _ ↦ rfl) (fun _ h ↦ hsub (mk_mem_graph ⟨h.1,h.2.le⟩)) ho
  refine (h.union (point S (γ 1))).mono ?_
  rintro _ ⟨x,hx,rfl⟩
  rcases hx.2.eq_or_lt with rfl|hl
  · exact Or.inr rfl
  exact Or.inl ⟨x,⟨hx.1,hl⟩,rfl⟩

private theorem bottom_piece : Covers warsawCircle (Icc 0 1 ×ˢ {-2}) := by
  let γ := fun x : ℝ ↦ (x,(-2 : ℝ))
  have ho : IsOpen (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set warsawCircle) := by
    have he : (Subtype.val ⁻¹' (γ '' Ioo 0 1) : Set warsawCircle) =
        {p : WarsawCircle | p.val.1 ∈ Ioo 0 1 ∧ p.val.2 < -1} := by
      ext p
      change p.val ∈ γ '' Ioo 0 1 ↔ _
      constructor
      · rintro ⟨x,hx,h⟩
        change p.val.1 ∈ Ioo 0 1 ∧ p.val.2 < -1
        rw [← h]
        exact ⟨hx,by norm_num [γ]⟩
      rintro ⟨hx,hy⟩
      refine ⟨_,hx,Prod.ext rfl ((horizontal_cases p.property hx).resolve_left ?_).symm⟩
      exact fun he' ↦ (neg_one_le_sin _).not_gt (he' ▸ hy)
    rw [he]
    exact (isOpen_Ioo.preimage continuous_subtypeVal.fst).inter
      (isOpen_lt continuous_subtypeVal.snd continuous_const)
  have h := arc (γ := γ) (by unfold γ; fun_prop) (fun _ _ ↦ rfl)
    (fun _ h ↦ Or.inr (Or.inl (Or.inr ⟨Ioo_subset_Icc_self h,rfl⟩))) ho
  refine ((h.union (point _ (γ 0))).union (point _ (γ 1))).mono ?_
  rintro ⟨x,y⟩ ⟨hx,rfl⟩
  rcases hx.1.eq_or_lt with rfl|hl
  · exact Or.inl (Or.inr rfl)
  rcases hx.2.eq_or_lt with rfl|hr
  · exact Or.inr rfl
  exact Or.inl (Or.inl ⟨x,⟨hl,hr⟩,rfl⟩)


/-- The open graph, its right endpoint and the origin suffice. -/
theorem sine_finitelyManyOrbits : FinitelyManyOrbitsSpace TopologistsSineCurve := by
  have hs : sineCurve ⊆ warsawCircle := by
    rintro _ (rfl|h)
    · exact Or.inl (Or.inr zero_mem_limitSegment)
    exact Or.inl (Or.inl h)
  have hg := graph_piece (subset_insert _ _) hs
  exact ((point _ (0,0)).union hg).finish (fun _ h ↦ h)

/-- Adding the full limit segment still leaves only finitely many orbits. -/
theorem closed_finitelyManyOrbits : FinitelyManyOrbitsSpace ClosedTopologistsSineCurve := by
  have hg := graph_piece (S := closedSineCurve) subset_union_left subset_union_left
  refine (hg.union (vertical Shift.closed_maps (Or.inl rfl))).finish ?_
  rintro p (h|h)
  · exact Or.inl h
  exact Or.inr ⟨h.1,(show (-2 : ℝ) ≤ -1 by norm_num).trans h.2.1,h.2.2⟩

/-- The Warsaw circle has finitely many homeomorphism orbits. -/
theorem warsaw_finitelyManyOrbits : FinitelyManyOrbitsSpace WarsawCircle := by
  have hg := graph_piece (S := warsawCircle) (fun _ h ↦ Or.inl (Or.inl h)) le_rfl
  have hl := vertical Shift.warsaw_maps (Or.inl rfl)
  have hr := vertical Shift.warsaw_maps (Or.inr rfl)
  refine (hg.union ((hl.union bottom_piece).union hr)).finish ?_
  rw [WarsawCircle.warsawCircle_eq]
  rintro p (h|((h|h)|h))
  · exact Or.inl h
  · exact Or.inr (Or.inl (Or.inl h))
  · exact Or.inr (Or.inl (Or.inr h))
  exact Or.inr (Or.inr ⟨h.1,h.2.1,h.2.2.trans (sin_le_one _)⟩)

end TopologyByExample.HomeoGroups.SineOrbits

end

end _Consolidated_004
