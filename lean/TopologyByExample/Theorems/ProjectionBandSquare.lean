/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFilterArm
public import TopologyByExample.Spaces.RigidAttachments
import all TopologyByExample.Spaces.RigidAttachments
import all TopologyByExample.Spaces.PuncturedRigidSquareSum
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# A rigid square with a distinguished edge

The left edge misses every attachment point of the rigid square.
Marking different points on it therefore gives distinct rooted spaces
with connected punctures. Measure height perpendicular to this edge and
radius in the maximum norm after retracting the attachments onto the
square. Expand the base square from the marked point first, then grow
the attached trees by their geodesic contractions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.Bands

open RigidAttachmentsConstruction RigidAttachment PuncturedRigidSquareSum

private abbrev proj : C(RigidSquare, I × I) := baseRetract

private abbrev inc : I × I → RigidSquare := baseIncl

private theorem edge {x : RigidSquare} (h : (proj x).1 = 0) :
    x = inc (proj x) := by
  rcases x.property with hx | ⟨n, hn, _⟩
  · exact Subtype.ext (Prod.ext rfl hx)
  have he : (squareDenseSeq n).1 = 0 := by rw [← hn]; exact h
  exact ((RigidDendriteConstruction.dyadic_pos (Nat.unpair n).1).ne'
    (congrArg Subtype.val he)).elim

private def ht (x : RigidSquare) : ℝ := (proj x).1

private def radius (c : I) (x : RigidSquare) : ℝ :=
  max (ht x) |((proj x).2 : ℝ) - c|

private theorem radius_zero (c : I) (x : RigidSquare) :
    radius c x = 0 ↔ x = puncture c := by
  constructor
  · intro h
    obtain ⟨ha, hb⟩ := max_le_iff.mp h.le
    have hx : (proj x).1 = 0 := Subtype.ext (le_antisymm ha (proj x).1.prop.1)
    have hy : (proj x).2 = c :=
      Subtype.ext (sub_eq_zero.mp (abs_eq_zero.mp (le_antisymm hb (abs_nonneg _))))
    exact (edge hx).trans (congrArg inc (Prod.ext hx hy))
  rintro rfl
  change max ((0 : I) : ℝ) |(c : ℝ) - c| = 0
  simp

private theorem dense_pos : Dense {x | 0 < ht x} := by
  intro x
  by_cases h : (proj x).1 = 0
  · have hin : (0 : I) ∈ closure ({0}ᶜ : Set I) := dense_compl_singleton 0 _
    have he : x = inc (0, (proj x).2) := (edge h).trans (congrArg inc (Prod.ext h rfl))
    rw [he]
    have hc : Continuous (fun t : I ↦ inc (t, (proj x).2)) :=
      isClosedEmbedding_baseIncl.continuous.comp (continuous_id.prodMk continuous_const)
    refine (show MapsTo (fun t : I ↦ inc (t, (proj x).2)) {0}ᶜ {x | 0 < ht x}
      from ?_).closure hc hin
    intro t ht'
    exact lt_of_le_of_ne t.prop.1 (fun h ↦ ht' (Subtype.ext h.symm))
  exact subset_closure (lt_of_le_of_ne (proj x).1.prop.1 (fun h' ↦ h (Subtype.ext h'.symm)))

private def ontoBase : C(RigidSquare, RigidSquare) :=
  ⟨inc ∘ proj, isClosedEmbedding_baseIncl.continuous.comp proj.continuous⟩

private def grow (c : I) :
    ontoBase.HomotopyRel (ContinuousMap.id RigidSquare) {puncture c} where
  toFun p := attachGeodesic ((p.1 : ℝ) * subTotalLen p.2.val.2) p.2
  continuous_toFun := continuous_attachGeodesic.comp
    (((continuous_subtypeVal.comp continuous_fst).mul
      (continuous_subTotalLen_attach.comp continuous_snd)).prodMk continuous_snd)
  map_zero_left x := by
    change attachGeodesic (((0 : I) : ℝ) * subTotalLen x.val.2) x = _
    rw [Icc.coe_zero, zero_mul, attachGeodesic_zero]
    rfl
  map_one_left x := by
    change attachGeodesic (((1 : I) : ℝ) * subTotalLen x.val.2) x = _
    rw [Icc.coe_one, one_mul, attachGeodesic_totalLen]
    rfl
  prop' t x hx := by
    change x = puncture c at hx
    subst x
    exact edge rfl

private def spread (c : I) :
    (ContinuousMap.const RigidSquare (puncture c)).HomotopyRel ontoBase {puncture c} where
  toFun p := inc (min p.1 (proj p.2).1, Icc.convexComb c (proj p.2).2 p.1)
  continuous_toFun := by
    apply isClosedEmbedding_baseIncl.continuous.comp
    apply Continuous.prodMk
    · exact continuous_fst.min (proj.continuous.comp continuous_snd).fst
    apply Continuous.subtype_mk
    exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
      continuous_const).add ((continuous_subtypeVal.comp continuous_fst).mul
        (continuous_subtypeVal.comp (proj.continuous.comp continuous_snd).snd))
  map_zero_left x := by
    change inc (min 0 (proj x).1, Icc.convexComb c (proj x).2 0) = puncture c
    rw [min_eq_left unitInterval.nonneg', Icc.convexComb_zero]
    rfl
  map_one_left x := by
    change inc (min 1 (proj x).1, Icc.convexComb c (proj x).2 1) = inc (proj x)
    rw [min_eq_right unitInterval.le_one', Icc.convexComb_one]
  prop' t x hx := by
    change x = puncture c at hx
    subst x
    change inc (min t 0, Icc.convexComb c c t) = puncture c
    rw [min_eq_right unitInterval.nonneg', Icc.convexComb_eq]
    rfl



private theorem step (c t : I) (x : RigidSquare) :
    ht (spread c (t, x)) ≤ ht x ∧ radius c (spread c (t, x)) ≤ radius c x ∧
    (ht (spread c (t, x)) = ht x ∨ radius c (spread c (t, x)) ≤ ht x) := by
  let y := (proj x).2
  have he : |(Icc.convexComb c y t : ℝ) - c| = (t : ℝ) * |(y : ℝ) - c| := by
    rw [Icc.coe_convexComb, show (1 - (t : ℝ)) * c + t * y - c = (t : ℝ) * (y - c) by ring,
      abs_mul, abs_of_nonneg t.prop.1]
  have hl : ht (spread c (t, x)) = min (t : ℝ) (ht x) := rfl
  have hr : radius c (spread c (t, x)) =
      max (min (t : ℝ) (ht x)) ((t : ℝ) * |(y : ℝ) - c|) := by rw [← he]; rfl
  rw [hl, hr]
  refine ⟨min_le_right _ _, max_le_max (min_le_right _ _) ?_, ?_⟩
  · exact mul_le_of_le_one_left (abs_nonneg _) t.prop.2
  rcases le_total (ht x) (t : ℝ) with h | h
  · exact .inl (min_eq_right h)
  have hdist : |(y : ℝ) - c| ≤ 1 := abs_le.mpr
    ⟨by linarith [c.prop.2, y.prop.1], by linarith [c.prop.1, y.prop.2]⟩
  exact .inr (max_le (min_le_right _ _) ((mul_le_of_le_one_right t.prop.1 hdist).trans h))

private def hom (c : I) : Tag.Contraction (puncture c) := (spread c).trans (grow c)

private theorem control (c t : I) (x : RigidSquare) :
    ht (hom c (t, x)) ≤ ht x ∧ radius c (hom c (t, x)) ≤ radius c x ∧
    (ht (hom c (t, x)) = ht x ∨ radius c (hom c (t, x)) ≤ ht x) := by
  unfold hom
  rw [ContinuousMap.HomotopyRel.trans_apply]
  split
  · exact step _ _ _
  exact ⟨le_rfl, le_rfl, .inl rfl⟩

/-- A rigid arm with root at height coordinate zero and edge coordinate c. -/
def square (c : I) : Arm RigidSquare where
  o := puncture c
  r := radius c
  h := ht
  cr := by unfold radius ht; fun_prop
  ch := continuous_subtypeVal.comp proj.continuous.fst
  hn x := (proj x).1.prop.1
  hr _ := le_max_left _ _
  zero := radius_zero c
  tip := by
    obtain ⟨d, hd⟩ := exists_ne c
    refine ⟨puncture d, rfl, lt_of_le_of_ne (le_trans (by exact (proj (puncture d)).1.prop.1)
      (le_max_left _ _)) ?_⟩
    exact fun e ↦ hd (puncture_injective ((radius_zero c _).mp e.symm))
  dense := dense_pos
  H := hom c
  rad t x := (control c t x).2.1
  low t x := (control c t x).1
  keep t x := (control c t x).2.2

/-- An injective choice of marked points on the edge. -/
def marks : OmegaOne ↪ I :=
  Classical.choice (show #OmegaOne ≤ #I from
    Fan.mk_omega.le.trans (aleph_one_le_continuum.trans_eq mk_unitInterval.symm))

/-- Rigid arms for the countable ordinals. -/
def squares (i : OmegaOne) : Arm RigidSquare := square (marks i)

theorem squares_connected (i : OmegaOne) :
    ConnectedSpace {x : RigidSquare // x ≠ (squares i).o} :=
  connected_fiber (marks i)

theorem squares_rigid (i j : OmegaOne) (e : RigidSquare ≃ₜ RigidSquare)
    (h : e (squares i).o = (squares j).o) : i = j ∧ e = Homeomorph.refl RigidSquare := by
  rw [RigidSquare.rigidSpace.out e] at h ⊢
  exact ⟨marks.injective (puncture_injective h), rfl⟩

theorem square_locallyPathConnected : LocallyPathConnectedSpace RigidSquare := by
  have := RigidSquare.isCompletelyMetrizableSpace
  have := RigidSquare.locallyConnectedSpace
  exact locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected

end TopologyByExample.IndependentProjection.Bands
