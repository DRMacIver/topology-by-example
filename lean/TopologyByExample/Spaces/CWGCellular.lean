/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.CWComplex.Classical.Basic
public import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.TietzeExtension
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.MetricSpace.HausdorffDimension

/-!
# Moving an attaching map off the top cell

For a map from the boundary of a six-cube, extend the coordinates over a
smaller closed ball of the eight-cell by Tietze. A smooth approximation
on the whole six-space misses a point arbitrarily close to zero. Translate
that point to zero, interpolate with the original coordinates on an annulus
and project radially onto the boundary of the cell. Straight line segments
to these boundary values give a homotopy relative to the lower skeleton.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.CWGCellular

private abbrev E := Fin 6 → ℝ
private abbrev V := Fin 8 → ℝ
private abbrev S := ↥(sphere (0 : E) 1)

private theorem perturb {A : Set S} (hA : IsClosed A) (u : C(A, V)) :
    ∃ v : C(S, V), (∀ x, v x ≠ 0) ∧ ∀ x : A, dist (v x) (u x) < 1 / 4 := by
  let j : A → E := fun x ↦ x.val.val
  have hj : IsClosedEmbedding j :=
    isClosed_sphere.isClosedEmbedding_subtypeVal.comp hA.isClosedEmbedding_subtypeVal
  obtain ⟨w, hw⟩ := u.exists_extension hj
  obtain ⟨g, hg, hd, -⟩ := w.continuous.exists_contDiff_approx 1
    (ε := fun _ ↦ (1 / 8 : ℝ)) continuous_const (by intro; norm_num)
  have dense : Dense (range g)ᶜ :=
    (hg.differentiable (by simp)).dense_compl_range_of_finrank_lt_finrank (by simp [E, V])
  obtain ⟨p, hp, hgp⟩ := dense.exists_dist_lt (0 : V) (show (0 : ℝ) < 1 / 8 by norm_num)
  refine ⟨⟨fun x ↦ g x.val - p, (hg.continuous.comp continuous_subtypeVal).sub
    continuous_const⟩, fun x h ↦ hp ⟨x.val, sub_eq_zero.mp h⟩, fun x ↦ ?_⟩
  change dist (g (j x) - p) (u x) < _
  have he : w (j x) = u x := DFunLike.congr_fun hw x
  rw [← he]
  have h1 : dist (g (j x) - p) (g (j x)) = dist (0 : V) p := by
    rw [dist_eq_norm, dist_eq_norm, zero_sub, show g (j x) - p - g (j x) = -p by abel]
  linarith [dist_triangle (g (j x) - p) (g (j x)) (w (j x)), hd (j x)]

private def scale (z : V) : ℝ := max 0 (min 1 (2 - 4 * ‖z‖))

private def moved (v z : V) : V := z + scale z • (v - z)

private theorem moved_outside (v z : V) (hz : 1 / 2 ≤ ‖z‖) : moved v z = z := by
  have h : scale z = 0 := max_eq_left ((min_le_right _ _).trans (by linarith))
  simp [moved, h]

private theorem moved_ne {v z : V} (hv : v ≠ 0) (h : ‖z‖ ≤ 1 / 2 → dist v z < 1 / 4) :
    moved v z ≠ 0 := by
  by_cases hz : ‖z‖ ≤ 1 / 4
  · have hs : scale z = 1 := by
      unfold scale
      rw [min_eq_left (by linarith), max_eq_right zero_le_one]
    simpa [moved, hs] using hv
  by_cases hz' : ‖z‖ ≤ 1 / 2
  · have he : ‖scale z‖ ≤ 1 := by
      rw [Real.norm_of_nonneg (show 0 ≤ scale z from le_max_left ..)]
      exact max_le zero_le_one (min_le_left ..)
    have hd := h hz'
    rw [dist_eq_norm] at hd
    have hl : ‖scale z • (v - z)‖ < ‖z‖ := by
      rw [norm_smul]
      nlinarith [norm_nonneg (v - z)]
    intro h0
    have hx : scale z • (v - z) = -z := eq_neg_of_add_eq_zero_left
      ((add_comm ..).trans h0)
    simp [hx] at hl
  rw [moved_outside v z (le_of_not_ge hz')]
  exact norm_pos_iff.mp (by linarith)

private def slide (t : I) (v z : V) : V :=
  (1 - t.val) • z + t.val • (‖moved v z‖⁻¹ • moved v z)

private theorem slide_one {v z : V} (hne : moved v z ≠ 0) :
    slide 1 v z ∈ sphere (0 : V) 1 := by
  simp [slide, norm_smul, norm_ne_zero_iff.mpr hne]

private theorem slide_mem (t : I) {v z : V} (hz : z ∈ closedBall (0 : V) 1)
    (hne : moved v z ≠ 0) : slide t v z ∈ closedBall (0 : V) 1 := by
  have hy := sphere_subset_closedBall (slide_one hne)
  rw [slide, show (1 : I).val = 1 from rfl, sub_self, zero_smul, one_smul, zero_add] at hy
  exact convex_closedBall (0 : V) 1 hz hy (sub_nonneg.mpr t.property.2)
    t.property.1 (sub_add_cancel _ _)

private theorem slide_fixed (t : I) (v z : V) (hz : z ∈ sphere (0 : V) 1) :
    slide t v z = z := by
  rw [mem_sphere_zero_iff_norm] at hz
  rw [slide, moved_outside _ _ (by linarith), hz, inv_one, one_smul, ← add_smul,
    sub_add_cancel, one_smul]

variable {H : Type} [TopologicalSpace H] [T2Space H]

private theorem choose_perturbation (f : C(S, H)) (e : PartialEquiv V H)
    (hs : e.source = ball 0 1) (hc : ContinuousOn e (closedBall 0 1))
    (hi : ContinuousOn e.symm e.target) :
    ∃ v : C(S, V), ∀ x z, f x = e z → moved (v x) z ≠ 0 := by
  let A := f ⁻¹' (e '' closedBall (0 : V) (1 / 2))
  have sub : closedBall (0 : V) (1 / 2) ⊆ ball 0 1 := closedBall_subset_ball (by norm_num)
  have hA : IsClosed A := ((isCompact_closedBall _ _).image_of_continuousOn
    (hc.mono (sub.trans ball_subset_closedBall))).isClosed.preimage f.continuous
  have he : ∀ x : A, f x ∈ e.target := by
    rintro ⟨x, z, hz, h⟩
    change f x ∈ _
    rw [← h]
    exact e.map_source (hs.symm ▸ sub hz)
  let u : C(A, V) := ⟨fun x ↦ e.symm (f x), hi.comp_continuous
    (f.continuous.comp continuous_subtypeVal) he⟩
  obtain ⟨v, hv, hd⟩ := perturb hA u
  refine ⟨v, fun x z h ↦ moved_ne (hv x) fun hz ↦ ?_⟩
  have hb : z ∈ closedBall (0 : V) (1 / 2) := mem_closedBall_zero_iff.mpr hz
  have hm : x ∈ A := ⟨z, hb, h.symm⟩
  have d : dist (v x) (e.symm (f x)) < 1 / 4 := hd ⟨x, hm⟩
  rwa [h, e.left_inv (hs.symm ▸ sub hb)] at d

private theorem glued_continuous (f : C(S, H)) (e : PartialEquiv V H)
    (hc : ContinuousOn e (closedBall 0 1)) {K : Set H} (hk : IsClosed K)
    (cover : ∀ y, y ∈ K ∨ y ∈ e '' ball 0 1) (v : C(S, V))
    (hn : ∀ x z, f x = e z → moved (v x) z ≠ 0) (F : I × S → H)
    (fix : ∀ t x, f x ∈ K → F (t, x) = f x)
    (move : ∀ t x z, z ∈ closedBall 0 1 → f x = e z → F (t, x) = e (slide t (v x) z)) :
    Continuous F := by
  let D := ↥(closedBall (0 : V) 1)
  let P := {p : (I × S) × D | f p.1.2 = e p.2.val}
  have hp : IsClosed P := isClosed_eq (f.continuous.comp (continuous_snd.comp continuous_fst))
    (hc.domRestrict.comp continuous_snd)
  let π : P → I × S := fun p ↦ p.val.1
  let z : P → V := fun p ↦ p.val.2.val
  have hπ : Continuous π := continuous_fst.comp continuous_subtypeVal
  have hz : Continuous z := continuous_subtypeVal.comp
    (continuous_snd.comp continuous_subtypeVal)
  have hn' (p : P) : moved (v (π p).2) (z p) ≠ 0 := hn _ _ p.property
  have hz' (p : P) : z p ∈ closedBall (0 : V) 1 := p.val.2.property
  have hF : Continuous (F ∘ π) := by
    have hmove : Continuous (fun p ↦ moved (v (π p).2) (z p)) := by
      unfold moved scale
      fun_prop
    have hnorm : Continuous (fun p ↦ ‖moved (v (π p).2) (z p)‖⁻¹) :=
      hmove.norm.inv₀ (fun p ↦ norm_ne_zero_iff.mpr (hn' p))
    have hl : Continuous (fun p ↦ slide (π p).1 (v (π p).2) (z p)) := by
      unfold slide
      exact (continuous_const.sub (continuous_subtypeVal.comp hπ.fst)).smul hz |>.add
        ((continuous_subtypeVal.comp hπ.fst).smul (hnorm.smul hmove))
    apply (hc.comp_continuous hl (fun p ↦ slide_mem _ (hz' p) (hn' p))).congr
    exact fun p ↦ (move _ _ _ (hz' p) p.property).symm
  refine continuous_iff_isClosed.mpr fun A ha ↦ ?_
  have he : F ⁻¹' A = (f ∘ Prod.snd) ⁻¹' (K ∩ A) ∪ π '' ((F ∘ π) ⁻¹' A) := by
    ext ⟨t, x⟩
    constructor
    · intro h
      rcases cover (f x) with hx | ⟨w, hw, he⟩
      · change F (t, x) ∈ A at h
        rw [fix t x hx] at h
        exact Or.inl ⟨hx, h⟩
      · exact Or.inr ⟨⟨((t, x), ⟨w, ball_subset_closedBall hw⟩), he.symm⟩, h, rfl⟩
    · rintro (⟨hkx, h⟩ | ⟨p, h, he⟩)
      · change F (t, x) ∈ A
        rwa [fix t x hkx]
      · exact (he ▸ (show π p ∈ F ⁻¹' A from h))
  rw [he]
  have : CompactSpace P := isCompact_iff_compactSpace.mp hp.isCompact
  exact ((hk.inter ha).preimage (f.continuous.comp continuous_snd)).union
    (((ha.preimage hF).isCompact.image hπ).isClosed)

private theorem push_off (f : C(S, H)) (e : PartialEquiv V H)
    (hs : e.source = ball 0 1) (hc : ContinuousOn e (closedBall 0 1))
    (hi : ContinuousOn e.symm e.target)
    {K : Set H} (hk : IsClosed K) (hdis : Disjoint K (e '' ball 0 1))
    (cover : ∀ y, y ∈ K ∨ y ∈ e '' ball 0 1) (hb : e '' sphere 0 1 ⊆ K) :
    ∃ g, ContinuousMap.Homotopic f g ∧ ∀ x, g x ∈ K := by
  classical
  obtain ⟨v, hn⟩ := choose_perturbation f e hs hc hi
  let F : I × S → H := fun p ↦ if f p.2 ∈ K then f p.2 else
    e (slide p.1 (v p.2) (e.symm (f p.2)))
  have fix (t : I) (x : S) (h : f x ∈ K) : F (t, x) = f x := ite_eq_left h
  have move (t : I) (x : S) (z : V) (hz : z ∈ closedBall 0 1) (he : f x = e z) :
      F (t, x) = e (slide t (v x) z) := by
    rcases (mem_closedBall.mp hz).lt_or_eq with h | h
    · have hz' : z ∈ ball (0 : V) 1 := h
      have hnk : f x ∉ K := fun ha ↦ disjoint_left.mp hdis ha ⟨z, hz', he.symm⟩
      change (if f x ∈ K then f x else e (slide t (v x) (e.symm (f x)))) = _
      rw [ite_eq_right hnk, he, e.left_inv (hs.symm ▸ hz')]
    · have h1 : z ∈ sphere (0 : V) 1 := h
      rw [fix _ _ (hb ⟨z, h1, he.symm⟩), slide_fixed t _ _ h1, he]
  have cont := glued_continuous f e hc hk cover v hn F fix move
  let g : C(S, H) := ⟨fun x ↦ F (1, x), cont.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨g, ⟨⟨⟨F, cont⟩, fun x ↦ ?_, fun _ ↦ rfl⟩⟩, fun x ↦ ?_⟩
  · change F (0, x) = f x
    rcases cover (f x) with h | ⟨z, hz, he⟩
    · exact fix _ x h
    rw [move _ _ z (ball_subset_closedBall hz) he.symm]
    simpa [slide] using he
  · change F (1, x) ∈ K
    rcases cover (f x) with h | ⟨z, hz, he⟩
    · rwa [fix _ x h]
    rw [move _ _ z (ball_subset_closedBall hz) he.symm]
    exact hb ⟨_, slide_one (hn x z he.symm), rfl⟩

/-- With one eight-cell and all other cells in dimensions at most five, any map
from the boundary of a six-cube can be deformed into the five-skeleton. -/
theorem cellular (c : CWComplex (univ : Set H)) (top : c.cell 8)
    (h : ∀ (n : ℕ) (i : c.cell n), n ≤ 5 ∨ (⟨n, i⟩ : Σ m, c.cell m) = ⟨8, top⟩)
    (f : C(sphere (0 : Fin 6 → ℝ) 1, H)) :
    ∃ g, ContinuousMap.Homotopic f g ∧ ∀ x, ∃ n, n ≤ 5 ∧ ∃ (i : c.cell n)
      (v : Fin n → ℝ), v ∈ ball 0 1 ∧ c.map n i v = g x := by
  let _ := c
  let K : Set H := CWComplex.skeletonLT (univ : Set H) 8
  have cover (y : H) : y ∈ K ∨ y ∈ c.map 8 top '' ball 0 1 := by
    have hy := mem_univ y
    rw [← CWComplex.iUnion_openCell_eq_complex (C := (univ : Set H))] at hy
    obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hy
    rcases h n i with hn | he
    · left
      unfold K
      rw [← CWComplex.iUnion_openCell_eq_skeletonLT]
      exact mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨by exact_mod_cast
        (show n < 8 by omega), mem_iUnion.mpr ⟨i, hi⟩⟩⟩
    · cases he
      exact Or.inr hi
  have hdis : Disjoint K (c.map 8 top '' ball 0 1) :=
    CWComplex.disjoint_skeletonLT_openCell (C := (univ : Set H)) (m := 8) (n := 8)
      (j := top) (by norm_num)
  have hb : c.map 8 top '' sphere 0 1 ⊆ K :=
    by simpa only [Nat.cast_ofNat] using!
      CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set H)) 8 top
  obtain ⟨g, hfg, hg⟩ := push_off f (c.map 8 top) (c.source_eq 8 top) (c.continuousOn 8 top)
    (c.continuousOn_symm 8 top) (CWComplex.skeletonLT (univ : Set H) 8).closed' hdis cover hb
  refine ⟨g, hfg, fun x ↦ ?_⟩
  have hx : g x ∈ (CWComplex.skeletonLT (univ : Set H) 8 : Set H) := hg x
  rw [← CWComplex.iUnion_openCell_eq_skeletonLT] at hx
  obtain ⟨n, hn, hi⟩ := mem_iUnion₂.mp hx
  obtain ⟨i, v, hv, he⟩ := mem_iUnion.mp hi
  rcases h n i with h5 | heq
  · exact ⟨n, h5, i, v, hv, he⟩
  · cases heq
    exact (lt_irrefl _ hn).elim

end TopologyByExample.CWGCellular
