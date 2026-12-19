/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.RigidAttachmentDimension
public import TopologyByExample.Operators.RigidAttachmentDispersion
import Mathlib.Tactic.TypeStar

/-!
# Punctured rigid attachments

Every edge `e` of the rigid dendrite is a segment of length `edgeLen e`; its *tip* is the point
of the segment at distance `edgeLen e` from its start, where the coordinate `e` is as large as it
can be. The **punctured rigid attachment** `PuncturedRigidAttachment K d` is `RigidAttachment K d`
with the tips of all edges of all attached subtrees removed.

This file proves the properties that follow from the coordinate description:

* the punctured attachment is a `G_δ` subset of the attachment, so it is completely metrizable
  when `K` is completely metrizable and Hausdorff, and second countable when `K` is;
* geodesic truncation never creates a tip, so every point is joined to the base inside the
  punctured attachment; a (path-)preconnected base gives a (path-)preconnected space, and a
  contractible base a contractible one; the retraction onto the base gives the converses;
* moving every point halfway towards the tip of the first stem edge is a self-map without fixed
  point, so the punctured attachment never has the fixed-point property;
* it contains a nondegenerate path, so it is not totally path disconnected;
* a countable dispersion set, covering dimension at most `n`, finite dimension and weak
  infinite-dimensionality pass to the base (a closed copy of `K`), and a countable dispersion set
  and countable-dimensionality pass from the attachment to the punctured attachment.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample.RigidDendriteConstruction

namespace TopologyByExample

open RigidAttachmentsConstruction

namespace RigidAttachment

variable {K : Type*} {d : ℕ → K}

/-- A point of `K × [0, 1]^ℕ` is an *edge tip* if one of its coordinates equals the length of its
edge. -/
def IsTip (p : K × (ℕ → I)) : Prop := ∃ e, (p.2 e : ℝ) = edgeLen e

theorem not_isTip_iff (x : RigidAttachment K d) :
    ¬IsTip x.val ↔ ∀ e, (x.val.2 e : ℝ) < edgeLen e := by
  simp only [IsTip, not_exists]
  exact forall_congr' fun e ↦ ⟨fun h ↦ lt_of_le_of_ne (coord_le_len x e) h, ne_of_lt⟩

theorem not_isTip_baseIncl (k : K) : ¬IsTip (baseIncl (d := d) k).val := by
  rintro ⟨e, he⟩
  simp only [baseIncl, Pi.zero_apply, Icc.coe_zero] at he
  exact (edgeLen_pos e).ne he

/-- Geodesic truncation never creates a tip. -/
theorem isTip_of_isTip_attachGeodesic {s : ℝ} {x : RigidAttachment K d}
    (h : IsTip (attachGeodesic s x).val) : IsTip x.val := by
  obtain ⟨e, he⟩ := h
  refine ⟨e, le_antisymm (coord_le_len x e) ?_⟩
  have := subGeodesic_le s x.val.2 e
  change (subGeodesic s x.val.2 e : ℝ) = edgeLen e at he
  linarith

end RigidAttachment

open RigidAttachment in
/-- The **punctured rigid attachment**: `RigidAttachment K d` with every edge tip removed. -/
abbrev PuncturedRigidAttachment (K : Type*) (d : ℕ → K) : Type _ :=
  {x : RigidAttachment K d // ¬IsTip x.val}

namespace PuncturedRigidAttachment

open RigidAttachment

variable {K : Type*} [TopologicalSpace K] {d : ℕ → K}

/-! ### Topology of the punctured attachment -/

theorem isGδ_setOf_not_isTip : IsGδ {x : RigidAttachment K d | ¬IsTip x.val} := by
  have heq : {x : RigidAttachment K d | ¬IsTip x.val} =
      ⋂ e, {x : RigidAttachment K d | (x.val.2 e : ℝ) < edgeLen e} := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter, not_isTip_iff]
  rw [heq]
  exact IsGδ.iInter_of_isOpen fun e ↦ isOpen_lt (continuous_subtypeVal.comp
    ((continuous_apply e).comp (continuous_snd.comp continuous_subtypeVal))) continuous_const

theorem isCompletelyMetrizableSpace [T2Space K] [IsCompletelyMetrizableSpace K] :
    IsCompletelyMetrizableSpace (PuncturedRigidAttachment K d) := by
  have _ : IsCompletelyMetrizableSpace (RigidAttachment K d) :=
    RigidAttachment.isCompletelyMetrizableSpace
  exact isGδ_setOf_not_isTip.isCompletelyMetrizableSpace

theorem secondCountableTopology [SecondCountableTopology K] :
    SecondCountableTopology (PuncturedRigidAttachment K d) := by
  have _ : SecondCountableTopology (RigidAttachment K d) := RigidAttachment.secondCountableTopology
  exact (IsInducing.subtypeVal
    (t := {x : RigidAttachment K d | ¬IsTip x.val})).secondCountableTopology

theorem metrizableSpace [MetrizableSpace K] : MetrizableSpace (PuncturedRigidAttachment K d) := by
  have _ : MetrizableSpace (RigidAttachment K d) := RigidAttachment.metrizableSpace
  exact (IsEmbedding.subtypeVal (p := fun x : RigidAttachment K d ↦ ¬IsTip x.val)).metrizableSpace

/-! ### The base and the geodesic paths -/

/-- The inclusion of the base. -/
def incl (k : K) : PuncturedRigidAttachment K d := ⟨baseIncl k, not_isTip_baseIncl k⟩

theorem continuous_incl : Continuous (incl (d := d)) :=
  continuous_baseIncl.subtype_mk _

/-- The retraction onto the base. -/
def retract : C(PuncturedRigidAttachment K d, K) :=
  ⟨fun x ↦ x.val.val.1, continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)⟩

theorem retract_incl (k : K) : retract (incl (d := d) k) = k := rfl

theorem isClosedEmbedding_incl : IsClosedEmbedding (incl (d := d)) := by
  have h := isClosedEmbedding_baseIncl (K := K) (d := d)
  refine ⟨IsEmbedding.of_comp continuous_incl continuous_subtypeVal h.isEmbedding, ?_⟩
  have heq : range (incl (d := d)) = Subtype.val ⁻¹' range baseIncl := by
    ext x
    constructor
    · rintro ⟨k, rfl⟩; exact ⟨k, rfl⟩
    · rintro ⟨k, hk⟩; exact ⟨k, Subtype.ext hk⟩
  rw [heq]
  exact h.isClosed_range.preimage continuous_subtypeVal

/-- The geodesic path from the base point below `x` to `x`. -/
def pathToBase (x : PuncturedRigidAttachment K d) : Path (incl x.val.val.1) x where
  toFun t := ⟨RigidAttachment.pathToBase x.val t, fun h ↦ x.property
    (isTip_of_isTip_attachGeodesic h)⟩
  continuous_toFun := (RigidAttachment.pathToBase x.val).continuous.subtype_mk _
  source' := Subtype.ext (RigidAttachment.pathToBase x.val).source
  target' := Subtype.ext (RigidAttachment.pathToBase x.val).target

/-! ### Connectedness and contractibility -/

/-- The punctured attachment over a preconnected base is preconnected. -/
theorem preconnectedSpace [PreconnectedSpace K] :
    PreconnectedSpace (PuncturedRigidAttachment K d) := by
  rcases isEmpty_or_nonempty K with hK | ⟨⟨k₀⟩⟩
  · have : IsEmpty (PuncturedRigidAttachment K d) := ⟨fun x ↦ hK.false x.val.val.1⟩
    exact ⟨by simpa [univ_eq_empty_iff.2 this] using isPreconnected_empty⟩
  refine ⟨isPreconnected_of_forall (incl k₀) fun x _ ↦ ?_⟩
  have hB : IsPreconnected (range (incl (d := d))) := isPreconnected_range continuous_incl
  refine ⟨range incl ∪ range (pathToBase x), subset_univ _, Or.inl ⟨k₀, rfl⟩,
    Or.inr ⟨1, (pathToBase x).target⟩, ?_⟩
  exact hB.union (incl x.val.val.1) ⟨_, rfl⟩ ⟨0, (pathToBase x).source⟩
    (isPreconnected_range (pathToBase x).continuous)

/-- The punctured attachment over a path-preconnected base is path-preconnected. -/
theorem pathPreconnectedSpace [PathPreconnectedSpace K] :
    PathPreconnectedSpace (PuncturedRigidAttachment K d) := by
  refine ⟨fun x y ↦ ?_⟩
  have hxy : Joined (incl (d := d) x.val.val.1) (incl y.val.val.1) :=
    (PathPreconnectedSpace.joined x.val.val.1 y.val.val.1).map continuous_incl
  exact ((Joined.symm ⟨pathToBase x⟩).trans hxy).trans ⟨pathToBase y⟩

theorem retract_surjective : Surjective (retract (K := K) (d := d)) := fun k ↦ ⟨incl k, rfl⟩

/-- If the punctured attachment is preconnected, so is the base. -/
theorem preconnectedSpace_base [PreconnectedSpace (PuncturedRigidAttachment K d)] :
    PreconnectedSpace K :=
  ⟨by
    rw [← (retract_surjective (d := d)).range_eq]
    exact isPreconnected_range retract.continuous⟩

/-- If the punctured attachment is path-preconnected, so is the base. -/
theorem pathPreconnectedSpace_base [PathPreconnectedSpace (PuncturedRigidAttachment K d)] :
    PathPreconnectedSpace K :=
  ⟨fun a b ↦ by
    simpa [retract_incl] using
      (PathPreconnectedSpace.joined (incl (d := d) a) (incl b)).map retract.continuous⟩

/-- If the punctured attachment is locally connected, so is the base. -/
theorem locallyConnectedSpace_base [LocallyConnectedSpace (PuncturedRigidAttachment K d)] :
    LocallyConnectedSpace K :=
  (IsQuotientMap.of_inverse (continuous_incl (d := d)) retract.continuous
    retract_incl).isCoinducing.locallyConnectedSpace

/-- If the punctured attachment is contractible, so is the base. -/
theorem contractibleSpace_base [ContractibleSpace (PuncturedRigidAttachment K d)] :
    ContractibleSpace K :=
  contractibleSpace_of_retract ⟨incl (d := d), continuous_incl⟩ retract retract_incl

/-- The punctured attachment over a contractible base is contractible: the geodesic deformation
of the attachment onto its base never passes through a tip. -/
theorem contractibleSpace [ContractibleSpace K] :
    ContractibleSpace (PuncturedRigidAttachment K d) := by
  obtain ⟨k₀, ⟨HK⟩⟩ := id_nullhomotopic K
  let clamp : I × PuncturedRigidAttachment K d → I := fun p ↦
    ⟨max 0 (min 1 (2 * (p.1 : ℝ) - 1)), le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
  let F : I × PuncturedRigidAttachment K d → RigidAttachment K d := fun p ↦
    if (p.1 : ℝ) ≤ 1 / 2 then
      attachGeodesic ((1 - 2 * (p.1 : ℝ)) * subTotalLen p.2.val.val.2) p.2.val
    else
      baseIncl (HK (clamp p, p.2.val.val.1))
  have hF : ∀ p, ¬IsTip (F p).val := fun p ↦ by
    simp only [F]
    split_ifs
    · exact fun h ↦ p.2.property (isTip_of_isTip_attachGeodesic h)
    · exact not_isTip_baseIncl _
  have hFc : Continuous F := by
    refine Continuous.if_le ?_ ?_ (continuous_subtypeVal.comp continuous_fst) continuous_const ?_
    · exact continuous_attachGeodesic.comp
        (((continuous_const.sub (continuous_const.mul
          (continuous_subtypeVal.comp continuous_fst))).mul
          (continuous_subTotalLen_attach.comp (continuous_subtypeVal.comp continuous_snd))).prodMk
          (continuous_subtypeVal.comp continuous_snd))
    · have hclamp : Continuous clamp := Continuous.subtype_mk
        (continuous_const.max (continuous_const.min
          ((continuous_const.mul (continuous_subtypeVal.comp continuous_fst)).sub
            continuous_const))) _
      exact continuous_baseIncl.comp (HK.continuous.comp (hclamp.prodMk
        (continuous_fst.comp (continuous_subtypeVal.comp
          (continuous_subtypeVal.comp continuous_snd)))))
    · intro p hp
      have h1 : (1 - 2 * (p.1 : ℝ)) * subTotalLen p.2.val.val.2 = 0 := by rw [hp]; ring
      rw [h1, attachGeodesic_zero]
      have h0 : clamp p = 0 := by
        apply Subtype.ext; change max 0 (min 1 (2 * (p.1 : ℝ) - 1)) = 0; rw [hp]; norm_num
      rw [h0, HK.apply_zero]
      rfl
  let H : ContinuousMap.Homotopy (ContinuousMap.id (PuncturedRigidAttachment K d))
      (ContinuousMap.const _ (incl k₀)) :=
    { toFun := fun p ↦ ⟨F p, hF p⟩
      continuous_toFun := hFc.subtype_mk _
      map_zero_left := fun x ↦ by
        apply Subtype.ext
        change F (0, x) = x.val
        have h0 : ((0 : I) : ℝ) ≤ 1 / 2 := by norm_num
        have hval : (1 - 2 * ((0 : I) : ℝ)) * subTotalLen x.val.val.2 =
            subTotalLen x.val.val.2 := by norm_num
        simp only [F, h0, ↓reduceIte, hval, attachGeodesic_totalLen]
      map_one_left := fun x ↦ by
        apply Subtype.ext
        change F (1, x) = (incl k₀).val
        have h1 : ¬((1 : I) : ℝ) ≤ 1 / 2 := by norm_num
        have hone : clamp (1, x) = 1 := by
          apply Subtype.ext; change max 0 (min 1 (2 * ((1 : I) : ℝ) - 1)) = 1; norm_num
        simp only [F, h1, ↓reduceIte, hone, HK.apply_one]
        rfl }
  exact (contractible_iff_id_nullhomotopic _).2 ⟨incl k₀, ⟨H⟩⟩

/-! ### Points on the first stem edge -/

/-- The coordinate vector of the point at height `t` on the first stem edge. -/
def stemVec (t : I) : ℕ → I := fun e ↦ if e = stemEdge 0 then t else 0

theorem stemVec_eq {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ edgeLen (stemEdge 0)) :
    stemVec ⟨t, ht0, ht1.trans (edgeLen_le_one _)⟩ = subEdgePt 0 (stemEdge 0) t ht0 ht1 := by
  funext e
  apply Subtype.ext
  by_cases he : e = stemEdge 0
  · subst he
    simp only [stemVec, ↓reduceIte]
    rw [subEdgePt_self _ _ (stemEdge_ne_zero 0)]
  · simp only [stemVec, he, ↓reduceIte, Icc.coe_zero]
    by_cases he0 : e = 0
    · subst he0
      rw [subEdgePt_zero, Icc.coe_zero]
    · rw [subEdgePt_of_notMem]
      simp [ancestors_stemEdge, he, he0]

/-- The point at height `t ∈ (0, edgeLen (stemEdge 0))` on the first stem edge. -/
def stemPoint (t : ℝ) (ht0 : 0 < t) (ht1 : t < edgeLen (stemEdge 0)) :
    PuncturedRigidAttachment K d :=
  ⟨⟨(d 0, stemVec ⟨t, ht0.le, ht1.le.trans (edgeLen_le_one _)⟩),
    Or.inr ⟨0, rfl, (stemVec_eq ht0.le ht1.le) ▸
      isSubtreePoint_subEdgePt (mem_ancestors_self _) ht0 ht1.le⟩⟩, by
    rw [not_isTip_iff]
    intro e
    change ((stemVec ⟨t, ht0.le, ht1.le.trans (edgeLen_le_one _)⟩ e : I) : ℝ) < edgeLen e
    by_cases he : e = stemEdge 0
    · subst he; simpa only [stemVec, ↓reduceIte] using ht1
    · simp only [stemVec, he, ↓reduceIte, Icc.coe_zero]; exact edgeLen_pos e⟩

omit [TopologicalSpace K] in
theorem stemPoint_coord (t : ℝ) (ht0 : 0 < t) (ht1 : t < edgeLen (stemEdge 0)) :
    ((stemPoint (d := d) t ht0 ht1).val.val.2 (stemEdge 0) : ℝ) = t := by
  simp only [stemPoint, stemVec, ↓reduceIte]

theorem continuous_stemPoint {X : Type*} [TopologicalSpace X] {f : X → ℝ} (hf : Continuous f)
    (h0 : ∀ x, 0 < f x) (h1 : ∀ x, f x < edgeLen (stemEdge 0)) :
    Continuous fun x ↦ stemPoint (d := d) (f x) (h0 x) (h1 x) := by
  refine Continuous.subtype_mk (Continuous.subtype_mk (continuous_const.prodMk ?_) _) _
  refine continuous_pi fun e ↦ ?_
  by_cases he : e = stemEdge 0
  · subst he
    simp only [stemVec, ↓reduceIte]
    exact hf.subtype_mk _
  · simp only [stemVec, he, ↓reduceIte]
    exact continuous_const

/-- Moving every point halfway towards the tip of the first stem edge has no fixed point, so the
punctured attachment does not have the fixed-point property. -/
theorem not_fixedPointProperty : ¬FixedPointProperty (PuncturedRigidAttachment K d) := by
  intro hfp
  have hlt : ∀ x : PuncturedRigidAttachment K d,
      (x.val.val.2 (stemEdge 0) : ℝ) < edgeLen (stemEdge 0) := fun x ↦
    (not_isTip_iff x.val).1 x.property (stemEdge 0)
  let h : PuncturedRigidAttachment K d → ℝ := fun x ↦
    ((x.val.val.2 (stemEdge 0) : ℝ) + edgeLen (stemEdge 0)) / 2
  have hpos : ∀ x, 0 < h x := fun x ↦ by
    have := (x.val.val.2 (stemEdge 0)).property.1
    have := edgeLen_pos (stemEdge 0)
    simp only [h]; linarith
  have hlt' : ∀ x, h x < edgeLen (stemEdge 0) := fun x ↦ by
    have := hlt x
    simp only [h]; linarith
  have hc : Continuous h :=
    ((continuous_subtypeVal.comp ((continuous_apply _).comp
      (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)))).add
      continuous_const).div_const 2
  obtain ⟨x, hx⟩ := hfp.out _ (continuous_stemPoint (d := d) hc hpos hlt')
  have hcoord := congrArg (fun y : PuncturedRigidAttachment K d ↦
    (y.val.val.2 (stemEdge 0) : ℝ)) hx
  simp only [stemPoint_coord, h] at hcoord
  linarith [hlt x]

/-- The punctured attachment contains a nondegenerate path. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace (PuncturedRigidAttachment K d) := fun hT ↦ by
  have hL := edgeLen_pos (stemEdge 0)
  let x : PuncturedRigidAttachment K d :=
    stemPoint (edgeLen (stemEdge 0) / 2) (by linarith) (by linarith)
  have hx := hT.eq_of_joined _ _ ⟨pathToBase x⟩
  have hcoord := congrArg (fun y : PuncturedRigidAttachment K d ↦
    (y.val.val.2 (stemEdge 0) : ℝ)) hx
  simp only [x, stemPoint_coord] at hcoord
  change (0 : ℝ) = _ at hcoord
  linarith

/-! ### Dispersion sets and dimension -/

/-- The punctured attachment over a Hausdorff base with a countable dispersion set has a
countable dispersion set. -/
theorem hasCountableDispersionSet [T2Space K] [HasCountableDispersionSet K] :
    HasCountableDispersionSet (PuncturedRigidAttachment K d) := by
  have _ : HasCountableDispersionSet (RigidAttachment K d) := hasCountableDispersionSet_attachment
  exact hasCountableDispersionSet_of_injective Subtype.val_injective continuous_subtypeVal

/-- If the punctured attachment has a countable dispersion set, so has the base. -/
theorem hasCountableDispersionSet_base
    [HasCountableDispersionSet (PuncturedRigidAttachment K d)] : HasCountableDispersionSet K :=
  hasCountableDispersionSet_of_injective (isClosedEmbedding_incl (d := d)).injective
    continuous_incl

/-- The punctured attachment over a countable-dimensional base is countable-dimensional. -/
theorem countableDimensionalSpace [CountableDimensionalSpace K] :
    CountableDimensionalSpace (PuncturedRigidAttachment K d) := by
  have _ : CountableDimensionalSpace (RigidAttachment K d) :=
    RigidAttachment.countableDimensionalSpace
  exact PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal

theorem dimAtMostOneSpace_base [DimAtMostOneSpace (PuncturedRigidAttachment K d)] :
    DimAtMostOneSpace K :=
  PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding (isClosedEmbedding_incl (d := d))

theorem finiteDimensionalSpace_base [FiniteDimensionalSpace (PuncturedRigidAttachment K d)] :
    FiniteDimensionalSpace K :=
  PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding (isClosedEmbedding_incl (d := d))

theorem weaklyInfiniteDimensionalSpace_base
    [WeaklyInfiniteDimensionalSpace (PuncturedRigidAttachment K d)] :
    WeaklyInfiniteDimensionalSpace K :=
  PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
    (isClosedEmbedding_incl (d := d))

end PuncturedRigidAttachment

end TopologyByExample
