/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.EmbeddingHeredity
public import TopologyByExample.Theorems.DenseInjectiveSequence
import Mathlib.Tactic.TypeStar

/-!
# Transfer properties of rigid-dendrite attachments over a general base

For a base space `K` and an attachment sequence `d : ℕ → K`, the space `RigidAttachment K d`
is `K × {0}` together with a copy `{d n} × T n` of the `n`-th zero-shifted rigid dendrite
subtree for each `n`. `TopologyByExample.Spaces.RigidAttachments` proves most of its properties
under strong hypotheses on `K` (contractible, compact, or without a countable dispersion set).
This file proves the properties that hold for a general base:

* the retraction to the base gives the converse directions: if the attachment space is
  preconnected, path-preconnected, locally connected, contractible, compact, locally compact,
  σ-compact or has the fixed-point property, so does `K`;
* each point is joined to the base by a path inside its subtree (`pathToBase`), so a
  (path-)preconnected base gives a (path-)preconnected attachment space;
* a locally compact or σ-compact Hausdorff base gives a locally compact or σ-compact
  attachment space;
* the fixed-point property passes to the attachment space even for noncompact bases;
* every subtree is a compact connected nontrivial rigid space embedded in the attachment space,
  so the attachment space is never totally path disconnected, totally disconnected, totally
  separated, zero-dimensional, scattered, discrete, punctiform, biconnected or embeddable in the
  real line, and has no dispersion point;
* if `K` is a preconnected nontrivial `T₁` space, the attachment space has no isolated point.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
The fixed-point argument for general bases was written by Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample.RigidDendriteConstruction

namespace TopologyByExample

open RigidAttachmentsConstruction

namespace RigidAttachment

variable {K : Type*} [TopologicalSpace K] {d : ℕ → K}

theorem continuous_baseIncl : Continuous (baseIncl (d := d)) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-! ### Geodesic paths to the base -/

/-- The geodesic path from the base point below `x` to `x`. -/
def pathToBase (x : RigidAttachment K d) : Path (baseIncl x.val.1) x where
  toFun t := attachGeodesic ((t : ℝ) * subTotalLen x.val.2) x
  continuous_toFun := continuous_attachGeodesic.comp
    ((continuous_subtypeVal.mul continuous_const).prodMk continuous_const)
  source' := by simp [attachGeodesic_zero]
  target' := by simp [attachGeodesic_totalLen]

theorem pathToBase_apply_snd_le (x : RigidAttachment K d) (t : I) (e : ℕ) :
    ((pathToBase x t).val.2 e : ℝ) ≤ (x.val.2 e : ℝ) :=
  subGeodesic_le _ _ e

/-! ### Connectedness -/

/-- The attachment space over a preconnected base is preconnected. -/
theorem preconnectedSpace_of_preconnectedSpace [PreconnectedSpace K] :
    PreconnectedSpace (RigidAttachment K d) := by
  rcases isEmpty_or_nonempty K with hK | ⟨⟨k₀⟩⟩
  · have : IsEmpty (RigidAttachment K d) := ⟨fun x ↦ hK.false x.val.1⟩
    exact ⟨by simpa [univ_eq_empty_iff.2 this] using isPreconnected_empty⟩
  refine ⟨isPreconnected_of_forall (baseIncl k₀) fun x _ ↦ ?_⟩
  have hB : IsPreconnected (range (baseIncl (d := d))) :=
    isPreconnected_range continuous_baseIncl
  refine ⟨range baseIncl ∪ range (pathToBase x), subset_univ _, Or.inl ⟨k₀, rfl⟩,
    Or.inr ⟨1, (pathToBase x).target⟩, ?_⟩
  exact hB.union (baseIncl x.val.1) ⟨_, rfl⟩ ⟨0, (pathToBase x).source⟩
    (isPreconnected_range (pathToBase x).continuous)

/-- The attachment space over a path-preconnected base is path-preconnected. -/
theorem pathPreconnectedSpace_of_pathPreconnectedSpace [PathPreconnectedSpace K] :
    PathPreconnectedSpace (RigidAttachment K d) := by
  refine ⟨fun x y ↦ ?_⟩
  have hxy : Joined (baseIncl (d := d) x.val.1) (baseIncl y.val.1) :=
    (PathPreconnectedSpace.joined x.val.1 y.val.1).map continuous_baseIncl
  exact ((Joined.symm ⟨pathToBase x⟩).trans hxy).trans ⟨pathToBase y⟩

theorem baseRetract_surjective : Surjective (baseRetract (K := K) (d := d)) :=
  fun k ↦ ⟨baseIncl k, rfl⟩

/-- If the attachment space is preconnected, so is the base. -/
theorem preconnectedSpace_of_attachment [PreconnectedSpace (RigidAttachment K d)] :
    PreconnectedSpace K :=
  ⟨by
    rw [← (baseRetract_surjective (d := d)).range_eq]
    exact isPreconnected_range baseRetract.continuous⟩

/-- If the attachment space is path-preconnected, so is the base. -/
theorem pathPreconnectedSpace_of_attachment [PathPreconnectedSpace (RigidAttachment K d)] :
    PathPreconnectedSpace K :=
  ⟨fun a b ↦ by
    simpa [baseRetract_baseIncl] using
      (PathPreconnectedSpace.joined (baseIncl (d := d) a) (baseIncl b)).map
        baseRetract.continuous⟩

/-- If the attachment space is locally connected, so is the base. -/
theorem locallyConnectedSpace_of_attachment [LocallyConnectedSpace (RigidAttachment K d)] :
    LocallyConnectedSpace K := by
  exact (IsQuotientMap.of_inverse (continuous_baseIncl (d := d)) baseRetract.continuous
    baseRetract_baseIncl).isCoinducing.locallyConnectedSpace

/-- If the attachment space is contractible, so is the base. -/
theorem contractibleSpace_of_attachment [ContractibleSpace (RigidAttachment K d)] :
    ContractibleSpace K :=
  contractibleSpace_of_retract ⟨baseIncl (d := d), continuous_baseIncl⟩ baseRetract
    baseRetract_baseIncl

/-- If the attachment space has the fixed-point property, so does the base. -/
theorem fixedPointProperty_of_attachment [FixedPointProperty (RigidAttachment K d)] :
    FixedPointProperty K := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := FixedPointProperty.out (fun x : RigidAttachment K d ↦ baseIncl (f x.val.1))
    (continuous_baseIncl.comp (hf.comp baseRetract.continuous))
  refine ⟨x.val.1, ?_⟩
  have := congrArg (fun y : RigidAttachment K d ↦ y.val.1) hx
  exact this

/-! ### Compactness -/

/-- The points of the attachment space lying over a compact subset of a Hausdorff base form a
compact set. -/
theorem isCompact_fst_preimage [T2Space K] {C : Set K} (hC : IsCompact C) :
    IsCompact {x : RigidAttachment K d | x.val.1 ∈ C} := by
  have himg : Subtype.val '' {x : RigidAttachment K d | x.val.1 ∈ C} =
      (C ×ˢ univ) ∩ {p : K × (ℕ → I) | IsRigidAttachmentPoint d p} := by
    ext p
    simp only [mem_image, mem_inter_iff, mem_prod, mem_univ, and_true]
    constructor
    · rintro ⟨x, hx, rfl⟩; exact ⟨hx, x.property⟩
    · rintro ⟨hp, hq⟩; exact ⟨⟨p, hq⟩, hp, rfl⟩
  have hi : IsInducing (Subtype.val : RigidAttachment K d → K × (ℕ → I)) :=
    ⟨rfl⟩
  refine hi.isCompact_iff.2 ?_
  rw [himg]
  exact (hC.prod isCompact_univ).inter_right isClosed_isRigidAttachmentPoint

/-- The attachment space over a locally compact Hausdorff base is locally compact. -/
theorem locallyCompactSpace_of_locallyCompactSpace [T2Space K] [LocallyCompactSpace K] :
    LocallyCompactSpace (RigidAttachment K d) := by
  have : WeaklyLocallyCompactSpace (RigidAttachment K d) := ⟨fun x ↦ by
    obtain ⟨C, hC, hCn⟩ := exists_compact_mem_nhds x.val.1
    exact ⟨_, isCompact_fst_preimage (d := d) hC,
      (continuous_fst.comp continuous_subtypeVal).continuousAt.preimage_mem_nhds hCn⟩⟩
  infer_instance

/-- The attachment space over a σ-compact Hausdorff base is σ-compact. -/
theorem sigmaCompactSpace_of_sigmaCompactSpace [T2Space K] [SigmaCompactSpace K] :
    SigmaCompactSpace (RigidAttachment K d) :=
  ⟨⟨fun n ↦ {x | x.val.1 ∈ compactCovering K n},
    fun n ↦ isCompact_fst_preimage (isCompact_compactCovering K n), by
      ext x; simpa using exists_mem_compactCovering x.val.1⟩⟩

theorem compactSpace_of_attachment [CompactSpace (RigidAttachment K d)] :
    CompactSpace K :=
  (isClosedEmbedding_baseIncl (d := d)).compactSpace

theorem locallyCompactSpace_of_attachment
    [LocallyCompactSpace (RigidAttachment K d)] : LocallyCompactSpace K :=
  (isClosedEmbedding_baseIncl (d := d)).locallyCompactSpace

theorem sigmaCompactSpace_of_attachment [SigmaCompactSpace (RigidAttachment K d)] :
    SigmaCompactSpace K :=
  (isClosedEmbedding_baseIncl (d := d)).sigmaCompactSpace

/-! ### The attached subtrees -/

/-- The inclusion of the `n`-th subtree, attached at `d n`. -/
def fiberIncl (n : ℕ) (z : RigidSubtree n) : RigidAttachment K d :=
  ⟨(d n, z.val), Or.inr ⟨n, rfl, z.property⟩⟩

theorem continuous_fiberIncl (n : ℕ) : Continuous (fiberIncl (d := d) n) :=
  (continuous_const.prodMk continuous_subtypeVal).subtype_mk _

theorem isEmbedding_fiberIncl (n : ℕ) : IsEmbedding (fiberIncl (d := d) n) := by
  have hc : IsEmbedding (fun z : RigidSubtree n ↦ ((d n, z.val) : K × (ℕ → I))) :=
    (isEmbedding_prodMkRight (d n)).comp IsEmbedding.subtypeVal
  exact IsEmbedding.of_comp (continuous_fiberIncl n) continuous_subtypeVal hc

/-- A point of the `n`-th subtree other than its root. -/
def stemPoint (n : ℕ) : RigidSubtree n := RigidSubtree.stemPt n 1 zero_le_one le_rfl

theorem stemPoint_ne_root (n : ℕ) : stemPoint n ≠ RigidSubtree.root n := by
  rw [← RigidSubtree.stemRatio_pos_iff, stemPoint, RigidSubtree.stemRatio_stemPt]
  exact one_pos

theorem not_totallyDisconnectedSpace_attachment :
    ¬TotallyDisconnectedSpace (RigidAttachment K d) := fun _ ↦ by
  have := totallyDisconnectedSpace_of_injective (continuous_fiberIncl (d := d) 0)
    (isEmbedding_fiberIncl 0).injective
  exact stemPoint_ne_root 0 (isPreconnected_univ.subsingleton (mem_univ _) (mem_univ _))

theorem not_totallySeparatedSpace_attachment :
    ¬TotallySeparatedSpace (RigidAttachment K d) := fun _ ↦
  not_totallyDisconnectedSpace_attachment (d := d) inferInstance

theorem not_discreteTopology_attachment [T2Space K] :
    ¬DiscreteTopology (RigidAttachment K d) := fun _ ↦
  not_totallyDisconnectedSpace_attachment (d := d) inferInstance

theorem not_zeroDimensionalSpace_attachment [T2Space K] :
    ¬ZeroDimensionalSpace (RigidAttachment K d) := fun _ ↦
  not_totallyDisconnectedSpace_attachment (d := d) inferInstance

theorem not_punctiformSpace_attachment : ¬PunctiformSpace (RigidAttachment K d) := fun h ↦ by
  have hsub := h.out (range (fiberIncl (d := d) 0)) (isCompact_range (continuous_fiberIncl 0))
    (isPreconnected_range (continuous_fiberIncl 0))
  exact stemPoint_ne_root 0
    ((isEmbedding_fiberIncl 0).injective (hsub ⟨_, rfl⟩ ⟨_, rfl⟩))

theorem not_biconnectedSpace_attachment [T2Space K] :
    ¬BiconnectedSpace (RigidAttachment K d) := fun _ ↦
  not_punctiformSpace_attachment (d := d) PolishSpaces.biconnected_t2_punctiform

theorem not_totallyPathDisconnectedSpace_attachment :
    ¬TotallyPathDisconnectedSpace (RigidAttachment K d) := fun h ↦ by
  let x : RigidAttachment K d := fiberIncl 0 (stemPoint 0)
  have hx := h.eq_of_joined _ _ ⟨pathToBase x⟩
  have hval := congrArg (fun y : RigidAttachment K d ↦ y.val.2) hx
  apply stemPoint_ne_root 0
  exact Subtype.ext hval.symm

theorem not_scatteredSpace_attachment : ¬ScatteredSpace (RigidAttachment K d) := fun _ ↦ by
  have := ScatteredSpace.of_injective (isEmbedding_fiberIncl (d := d) 0).injective
    (continuous_fiberIncl 0)
  obtain ⟨x, -, U, hU, hUs⟩ := ScatteredSpace.exists_isolated (univ_nonempty (α := RigidSubtree 0))
  have hx : ({x} : Set (RigidSubtree 0)) ∈ 𝓝 x :=
    mem_of_superset hU fun y hy ↦ hUs ⟨hy, mem_univ y⟩
  exact not_isOpen_singleton_of_preconnected x (isOpen_singleton_iff_nhds_eq_pure x |>.2
    (le_antisymm (le_pure_iff.2 hx) (pure_le_nhds x)))

/-- The attachment space is not embeddable in the real line: a subtree would be a rigid compact
connected subspace of the line with two points. -/
theorem not_embeddableInRealLine_attachment :
    ¬EmbeddableInRealLine (RigidAttachment K d) := fun _ ↦ by
  have := embeddableInRealLine_of_isEmbedding (isEmbedding_fiberIncl (d := d) 0)
  have hnp : ¬PunctiformSpace (RigidSubtree 0) := fun h ↦
    stemPoint_ne_root 0 (h.out univ isCompact_univ isPreconnected_univ (mem_univ _) (mem_univ _))
  exact PolishSpaces.embeddableInRealLine_not_punctiform_not_rigid hnp (RigidSubtree.rigidSpace 0)

theorem not_linearlyOrderable_attachment [SecondCountableTopology K] :
    ¬∃ o : LinearOrder (RigidAttachment K d),
      @OrderTopology (RigidAttachment K d) _ o.toPreorder := fun hord ↦ by
  have _ : SecondCountableTopology (RigidAttachment K d) := secondCountableTopology
  exact not_embeddableInRealLine_attachment (d := d)
    (PolishSpaces.secondCountable_linearlyOrderable_embeddableInRealLine hord)

omit [TopologicalSpace K] in
/-- A point of the attachment space with positive `stemEdge n` coordinate lies in the `n`-th
subtree. -/
theorem mem_fiber_of_pos {n : ℕ} {x : RigidAttachment K d}
    (hx : 0 < (x.val.2 (stemEdge n) : ℝ)) : x.val.1 = d n ∧ IsSubtreePoint n x.val.2 := by
  have hne : x.val.2 ≠ 0 := fun h ↦ by simp [h] at hx
  obtain ⟨m, h1, hsub⟩ := x.property.resolve_left hne
  have hm : m = n := stemEdge_eq_of_ancestors (isSubtreePoint_stemEdge_mem_ancestors hsub hx)
    (mem_ancestors_self _)
  subst hm
  exact ⟨h1, hsub⟩

/-- The subtree `n` without its root, as a subset of the attachment space. -/
def petal (n : ℕ) : Set (RigidAttachment K d) := {x | 0 < (x.val.2 (stemEdge n) : ℝ)}

theorem isOpen_petal (n : ℕ) : IsOpen (petal (d := d) n) :=
  isOpen_lt continuous_const
    (continuous_subtypeVal.comp ((continuous_apply (stemEdge n)).comp
      (continuous_snd.comp continuous_subtypeVal)))

omit [TopologicalSpace K] in
theorem petal_eq_image (n : ℕ) :
    petal (d := d) n = fiberIncl n '' ({RigidSubtree.root n}ᶜ : Set (RigidSubtree n)) := by
  ext x
  constructor
  · intro hx
    obtain ⟨h1, hsub⟩ := mem_fiber_of_pos hx
    refine ⟨⟨x.val.2, hsub⟩, fun h ↦ ?_, Subtype.ext (Prod.ext h1.symm rfl)⟩
    have := congrArg Subtype.val h
    simp only [RigidSubtree.root] at this
    simp [petal, this] at hx
  · rintro ⟨z, hz, rfl⟩
    have := (RigidSubtree.stemRatio_pos_iff n z).2 hz
    rw [RigidSubtree.stemRatio, div_pos_iff_of_pos_right (edgeLen_pos (stemEdge n))] at this
    exact this

/-- Retract onto one subtree by sending everything outside it to the root. -/
def fiberRetract (n : ℕ) (x : RigidAttachment K d) : RigidSubtree n :=
  open Classical in
  if hx : x ∈ petal n then ⟨x.val.2, (mem_fiber_of_pos hx).2⟩ else RigidSubtree.root n

omit [TopologicalSpace K] in
theorem fiberRetract_fiberIncl (n : ℕ) (z : RigidSubtree n) :
    fiberRetract n (fiberIncl (d := d) n z) = z := by
  by_cases hz : z = RigidSubtree.root n
  · subst z
    unfold fiberRetract
    split <;> rfl
  · have hm : fiberIncl (d := d) n z ∈ petal n := by
      rw [petal_eq_image]
      exact mem_image_of_mem _ hz
    rw [fiberRetract, dite_eq_left hm]
    rfl

theorem continuous_fiberRetract [T2Space K] (n : ℕ) :
    Continuous (fiberRetract (d := d) n) := by
  let A := range (fiberIncl (d := d) n)
  let B := (petal (d := d) n)ᶜ
  have hAB : A ∪ B = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ petal n
    · rw [petal_eq_image] at hx
      exact Or.inl (image_subset_range _ _ hx)
    · exact Or.inr hx
  have hi : IsInducing (fun z : RigidSubtree n ↦ z.val) := ⟨rfl⟩
  rw [hi.continuous_iff, ← continuousOn_univ, ← hAB]
  refine ContinuousOn.union_of_isClosed ?_ ?_
    (isCompact_range (continuous_fiberIncl n)).isClosed (isOpen_petal n).isClosed_compl
  · apply (continuous_snd.comp continuous_subtypeVal).continuousOn.congr
    rintro _ ⟨z, rfl⟩
    rw [comp_apply, fiberRetract_fiberIncl]
    rfl
  · apply (continuous_const (y := (0 : ℕ → I))).continuousOn.congr
    intro x hx
    rw [comp_apply, fiberRetract, dite_eq_right hx]
    rfl

/-- A fixed point after projection to the base either works already or selects a subtree.
In the latter case the induced map of that subtree moves the root, so its fixed point is a
fixed point of the original map. -/
theorem fixedPointProperty_of_base [T2Space K] [FixedPointProperty K] :
    FixedPointProperty (RigidAttachment K d) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨k, hk⟩ := FixedPointProperty.out (fun k ↦ (f (baseIncl k)).val.1)
    (baseRetract.continuous.comp (hf.comp continuous_baseIncl))
  rcases (f (baseIncl k)).property with h | ⟨n, h, hz⟩
  · exact ⟨baseIncl k, Subtype.ext (Prod.ext hk h)⟩
  have hkn : k = d n := hk.symm.trans h
  subst k
  let : FixedPointProperty (RigidSubtree n) := fixedPointProperty_subtree n
  obtain ⟨z, he⟩ := FixedPointProperty.out (fun z ↦ fiberRetract n (f (fiberIncl n z)))
    ((continuous_fiberRetract n).comp (hf.comp (continuous_fiberIncl n)))
  refine ⟨fiberIncl n z, ?_⟩
  by_cases hm : f (fiberIncl n z) ∈ petal n
  · rw [fiberRetract, dite_eq_left hm] at he
    exact Subtype.ext (Prod.ext (mem_fiber_of_pos hm).1 (congrArg Subtype.val he))
  · have hr : RigidSubtree.root n = z := by
      rwa [fiberRetract, dite_eq_right hm] at he
    subst z
    let w : RigidSubtree n := ⟨(f (baseIncl (d n))).val.2, hz⟩
    have hw : f (baseIncl (d n)) = fiberIncl n w := Subtype.ext (Prod.ext h rfl)
    change fiberRetract n (f (baseIncl (d n))) = RigidSubtree.root n at he
    rw [hw, fiberRetract_fiberIncl] at he
    rw [he] at hw
    exact hw

theorem isPreconnected_petal (n : ℕ) : IsPreconnected (petal (d := d) n) := by
  rw [petal_eq_image]
  exact (RigidSubtree.isPreconnected_compl_root n).image _ (continuous_fiberIncl n).continuousOn

theorem not_subsingleton_petal (n : ℕ) : ¬(petal (d := d) n).Subsingleton := by
  rw [petal_eq_image]
  intro h
  let a := RigidSubtree.stemPt n (1 / 2) (by norm_num) (by norm_num)
  have ha : a ≠ RigidSubtree.root n := by
    rw [← RigidSubtree.stemRatio_pos_iff, RigidSubtree.stemRatio_stemPt]; norm_num
  have hne : a ≠ stemPoint n := fun h ↦ by
    have := congrArg (RigidSubtree.stemRatio n) h
    rw [RigidSubtree.stemRatio_stemPt, stemPoint, RigidSubtree.stemRatio_stemPt] at this
    norm_num at this
  exact hne ((isEmbedding_fiberIncl n).injective
    (h ⟨a, ha, rfl⟩ ⟨stemPoint n, stemPoint_ne_root n, rfl⟩))

omit [TopologicalSpace K] in
theorem disjoint_petal {m n : ℕ} (hmn : m ≠ n) :
    Disjoint (petal (d := d) m) (petal (d := d) n) := by
  refine disjoint_left.2 fun x hm hn ↦ hmn ?_
  obtain ⟨_, hsub⟩ := mem_fiber_of_pos hm
  exact stemEdge_eq_of_ancestors (isSubtreePoint_stemEdge_mem_ancestors hsub hn)
    (mem_ancestors_self _)

/-- The attachment space has no dispersion point: removing a point leaves one of two disjoint
nondegenerate connected petals untouched. -/
theorem not_hasDispersionPoint_attachment : ¬HasDispersionPoint (RigidAttachment K d) := by
  rintro ⟨p, hp⟩
  have key : ∀ n, p ∉ petal (d := d) n → False := fun n hpn ↦
    not_subsingleton_petal n
      (hp _ (fun x hx hxp ↦ hpn (mem_singleton_iff.1 hxp ▸ hx)) (isPreconnected_petal n))
  by_cases h0 : p ∈ petal (d := d) 0
  · exact key 1 (disjoint_left.1 (disjoint_petal (d := d) zero_ne_one) h0)
  · exact key 0 h0

/-- Over a preconnected nontrivial `T₁` base, the attachment space has no isolated point. -/
theorem not_hasIsolatedPoint_attachment [T1Space K] [PreconnectedSpace K] [Nontrivial K] :
    ¬HasIsolatedPoint (RigidAttachment K d) := by
  rintro ⟨x, hx⟩
  by_cases h0 : x.val.2 = 0
  · have hpre : baseIncl (d := d) ⁻¹' {x} = {x.val.1} := by
      ext k
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · rintro rfl; rfl
      · rintro rfl; exact Subtype.ext (Prod.ext rfl h0.symm)
    exact not_isOpen_singleton_of_preconnected x.val.1 (hpre ▸ hx.preimage continuous_baseIncl)
  · obtain ⟨n, h1, hsub⟩ := x.property.resolve_left h0
    have hpre : fiberIncl (d := d) n ⁻¹' {x} = {⟨x.val.2, hsub⟩} := by
      ext z
      simp only [mem_preimage, mem_singleton_iff]
      constructor
      · intro h; exact Subtype.ext (congrArg (fun y : RigidAttachment K d ↦ y.val.2) h)
      · rintro rfl; exact Subtype.ext (Prod.ext h1.symm rfl)
    exact not_isOpen_singleton_of_preconnected (X := RigidSubtree n) _
      (hpre ▸ hx.preimage (continuous_fiberIncl n))

theorem hasCountableDispersionSet_of_attachment
    [HasCountableDispersionSet (RigidAttachment K d)] : HasCountableDispersionSet K :=
  hasCountableDispersionSet_of_injective (isClosedEmbedding_baseIncl (d := d)).injective
    continuous_baseIncl

end RigidAttachment

end TopologyByExample
