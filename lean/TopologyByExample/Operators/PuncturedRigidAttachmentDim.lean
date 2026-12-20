/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.PuncturedRigidAttachmentDense
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.PolishSpacesAtlasBase
import Mathlib.Tactic.TypeStar

/-!
# Dimension of punctured rigid attachments

Every subspace of a zero-shifted rigid dendrite subtree has covering dimension at most one. Call a
height on the edge `e` *irrational* if it is `q √2 · edgeLen e` for a nonzero rational `q`. A child
edge of `e` is attached at a dyadic multiple of `edgeLen e`, so the points with an irrational
height on some edge are edge points; there are countably many of them. Their complement is
zero-dimensional: the sets of points whose coordinate on `e` lies below or above an irrational
height are clopen in it, and they give arbitrarily small neighbourhoods. So the subtree is the
union of two zero-dimensional subspaces, and so is each of its subspaces.

The punctured attachment is the union of countably many closed pieces: the base, a copy of `K`,
and the traces of the attached subtrees. By the countable closed sum theorem it has covering
dimension at most `n ≥ 1` when `K` has, so it has covering dimension at most one or is
finite-dimensional when `K` is.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample.RigidDendriteConstruction

namespace TopologyByExample

namespace RigidAttachmentsConstruction

theorem dyadic_eq_ratCast (m : ℕ) : ∃ q : ℚ, dyadic m = q := by
  unfold dyadic
  exact ⟨((2 * (m + 1 - 2 ^ Nat.log 2 (m + 1)) + 1 : ℕ) : ℚ) / 2 ^ (Nat.log 2 (m + 1) + 1),
    by push_cast; rfl⟩

/-- `a` is an irrational height on the edge `e`. -/
def IsIrrationalHeight (e : ℕ) (a : ℝ) : Prop := ∃ q : ℚ, q ≠ 0 ∧ a = q * (√2 * edgeLen e)

theorem IsIrrationalHeight.ne_attach {e c : ℕ} {a : ℝ} (ha : IsIrrationalHeight e a)
    (hc : c ≠ 0) (hpc : parent c = e) : a ≠ attach c := by
  obtain ⟨q, hq, rfl⟩ := ha
  intro h
  have hpe : branchParent (branchOf c) = e := by simpa [parent, hc] using hpc
  obtain ⟨r, hr⟩ := dyadic_eq_ratCast (branchSlot (branchOf c))
  simp only [attach, branchAttach, hpe, hr] at h
  have hL := (edgeLen_pos e).ne'
  have h2 : (q : ℝ) * √2 = r := by
    have h' : ((q : ℝ) * √2) * edgeLen e = r * edgeLen e := by rw [← h]; ring
    exact mul_right_cancel₀ hL h'
  exact ((irrational_sqrt_two.ratCast_mul hq).ne_rat r) h2

theorem exists_irrationalHeight_btwn {e : ℕ} {u v : ℝ} (hu : 0 ≤ u) (huv : u < v) :
    ∃ a, IsIrrationalHeight e a ∧ u < a ∧ a < v := by
  have hc : 0 < √2 * edgeLen e := mul_pos (by positivity) (edgeLen_pos e)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn ((div_lt_div_iff_of_pos_right hc).2 huv)
  have hqpos : (0 : ℝ) < q := lt_of_le_of_lt (div_nonneg hu hc.le) hq1
  refine ⟨q * (√2 * edgeLen e), ⟨q, fun h ↦ by simp [h] at hqpos, rfl⟩, ?_, ?_⟩
  · exact (div_lt_iff₀ hc).1 hq1
  · exact (lt_div_iff₀ hc).1 hq2

/-- A subtree point at an irrational height on the edge `e` is the point of `e` at that height. -/
theorem isSubtreePoint_eq_of_irrationalHeight {n : ℕ} {z : ℕ → I} (hz : IsSubtreePoint n z)
    {e : ℕ} (hpos : 0 < (z e : ℝ)) (ha : IsIrrationalHeight e (z e)) :
    z = subEdgePt n e (z e) (z e).property.1 (isSubtreePoint_le_len hz e) := by
  refine isSubtreePoint_eq_subEdgePt hz hpos fun a hapos ↦ ?_
  have hdz := isSubtreePoint_isDendritePoint_unshift hz
  have ha0 : a ≠ 0 := by
    rintro rfl
    rw [isSubtreePoint_coord_zero hz, Icc.coe_zero] at hapos
    exact lt_irrefl _ hapos
  have he0 : e ≠ 0 := by
    rintro rfl
    rw [isSubtreePoint_coord_zero hz, Icc.coe_zero] at hpos
    exact lt_irrefl _ hpos
  rcases dendrite_support_comparable hdz (by rwa [unshift_of_ne n z ha0])
    (by rwa [unshift_of_ne n z he0]) with h | h
  · exact h
  · by_cases hae : a = e
    · exact hae ▸ mem_ancestors_self a
    · obtain ⟨c, hc, hc0, hpc⟩ :=
        exists_child_of_strictAncestors (Finset.mem_erase.2 ⟨Ne.symm hae, h⟩)
      have hzc : 0 < (z c : ℝ) := by
        have h' := dendrite_pos_of_ancestor hdz hc (by rwa [unshift_of_ne n z ha0])
        rwa [unshift_of_ne n z hc0] at h'
      have hat := hdz.2.1 c hc0 (by rwa [unshift_of_ne n z hc0])
      rw [hpc, unshift_of_ne n z he0] at hat
      exact absurd hat (ha.ne_attach hc0 hpc)

end RigidAttachmentsConstruction

open RigidAttachmentsConstruction

namespace RigidSubtree

/-- The points of a subtree with an irrational height on some edge. -/
def irrationalPts (n : ℕ) : Set (RigidSubtree n) :=
  {z | ∃ e, 0 < (z.val e : ℝ) ∧ IsIrrationalHeight e (z.val e)}

theorem countable_irrationalPts (n : ℕ) : (irrationalPts n).Countable := by
  classical
  let g : ℕ × ℚ → RigidSubtree n := fun p ↦
    if h : 0 < (p.2 : ℝ) * (√2 * edgeLen p.1) ∧ (p.2 : ℝ) * (√2 * edgeLen p.1) ≤ edgeLen p.1 ∧
        stemEdge n ∈ ancestors p.1 then
      ⟨subEdgePt n p.1 _ h.1.le h.2.1, isSubtreePoint_subEdgePt h.2.2 h.1 h.2.1⟩
    else root n
  refine (countable_range g).mono ?_
  rintro z ⟨e, hpos, q, hq, hqe⟩
  have hle := isSubtreePoint_le_len z.property e
  have hanc := isSubtreePoint_stemEdge_mem_ancestors z.property hpos
  refine ⟨(e, q), ?_⟩
  have h : 0 < (q : ℝ) * (√2 * edgeLen e) ∧ (q : ℝ) * (√2 * edgeLen e) ≤ edgeLen e ∧
      stemEdge n ∈ ancestors e := ⟨hqe ▸ hpos, hqe ▸ hle, hanc⟩
  simp only [g, h, and_self, ↓reduceDIte]
  apply Subtype.ext
  rw [isSubtreePoint_eq_of_irrationalHeight z.property hpos ⟨q, hq, hqe⟩]
  funext a
  apply Subtype.ext
  simp only [subEdgePt, hqe]

theorem zeroDimensionalSpace_irrationalPts (n : ℕ) : ZeroDimensionalSpace (irrationalPts n) :=
  have := (countable_irrationalPts n).to_subtype
  inferInstance

/-- The points of a subtree with no irrational height form a zero-dimensional subspace. -/
theorem zeroDimensionalSpace_compl_irrationalPts (n : ℕ) :
    ZeroDimensionalSpace ((irrationalPts n)ᶜ : Set (RigidSubtree n)) := by
  let B := ((irrationalPts n)ᶜ : Set (RigidSubtree n))
  let c : ℕ → B → ℝ := fun e y ↦ (y.val.val e : ℝ)
  have hc : ∀ e, Continuous (c e) := fun e ↦ continuous_subtypeVal.comp
    ((continuous_apply e).comp (continuous_subtypeVal.comp continuous_subtypeVal))
  -- heights never attained in `B`
  have hlt : ∀ e a, (∀ y : B, c e y ≠ a) → IsClopen {y : B | c e y < a} := fun e a ha ↦ by
    refine ⟨?_, isOpen_lt (hc e) continuous_const⟩
    have : {y : B | c e y < a}ᶜ = {y : B | a < c e y} := by
      ext y
      simp only [mem_compl_iff, mem_ofPred_eq, not_lt]
      exact ⟨fun h ↦ lt_of_le_of_ne h (ha y).symm, le_of_lt⟩
    rw [← isOpen_compl_iff, this]
    exact isOpen_lt continuous_const (hc e)
  have hgt : ∀ e a, (∀ y : B, c e y ≠ a) → IsClopen {y : B | a < c e y} := fun e a ha ↦ by
    have : {y : B | a < c e y} = {y : B | c e y < a}ᶜ ∩ {y : B | c e y ≠ a} := by
      ext y
      simp only [mem_ofPred_eq, mem_inter_iff, mem_compl_iff, not_lt]
      exact ⟨fun h ↦ ⟨h.le, h.ne'⟩, fun h ↦ lt_of_le_of_ne h.1 (Ne.symm h.2)⟩
    have hne : {y : B | c e y ≠ a} = univ := eq_univ_of_forall fun y ↦ ha y
    rw [this, hne, inter_univ]
    exact (hlt e a ha).compl
  have hirr : ∀ e a, IsIrrationalHeight e a → 0 < a → ∀ y : B, c e y ≠ a :=
    fun e a ha ha0 y h ↦ by
      change (y.val.val e : ℝ) = a at h
      exact y.property ⟨e, by rw [h]; exact ha0, by rw [h]; exact ha⟩
  -- small clopen intervals around every coordinate
  have hint : ∀ (y : B) (e : ℕ) {ε : ℝ}, 0 < ε → ∃ C : Set B, IsClopen C ∧ y ∈ C ∧
      ∀ z ∈ C, |c e z - c e y| < ε := by
    intro y e ε hε
    have hy0 : 0 ≤ c e y := (y.val.val e).property.1
    have hyL : c e y ≤ edgeLen e := isSubtreePoint_le_len y.val.property e
    obtain ⟨a₁, ha₁, h₁⟩ : ∃ a₁, (∀ z : B, c e z ≠ a₁) ∧ c e y - ε < a₁ ∧ a₁ < c e y := by
      rcases eq_or_lt_of_le hy0 with h | h
      · refine ⟨-ε / 2, fun z hz ↦ ?_, by rw [← h]; linarith, by rw [← h]; linarith⟩
        have := (z.val.val e).property.1
        change (z.val.val e : ℝ) = _ at hz
        linarith
      · obtain ⟨a, ha, hlo, hhi⟩ := exists_irrationalHeight_btwn (e := e)
          (le_max_right (c e y - ε) 0) (max_lt (by linarith) h)
        exact ⟨a, hirr e a ha (lt_of_le_of_lt (le_max_right _ _) hlo),
          lt_of_le_of_lt (le_max_left _ _) hlo, hhi⟩
    obtain ⟨a₂, ha₂, h₂⟩ : ∃ a₂, (∀ z : B, c e z ≠ a₂) ∧ c e y < a₂ ∧ a₂ < c e y + ε := by
      rcases eq_or_lt_of_le hyL with h | h
      · refine ⟨edgeLen e + ε / 2, fun z hz ↦ ?_, by rw [h]; linarith, by rw [h]; linarith⟩
        have := isSubtreePoint_le_len z.val.property e
        change (z.val.val e : ℝ) = _ at hz
        linarith
      · obtain ⟨a, ha, hlo, hhi⟩ := exists_irrationalHeight_btwn (e := e) hy0
          (lt_min (by linarith) h : c e y < min (c e y + ε) (edgeLen e))
        exact ⟨a, hirr e a ha (lt_of_le_of_lt hy0 hlo), hlo, lt_of_lt_of_le hhi (min_le_left _ _)⟩
    refine ⟨{z | a₁ < c e z} ∩ {z | c e z < a₂}, (hgt e a₁ ha₁).inter (hlt e a₂ ha₂),
      ⟨h₁.2, h₂.1⟩, fun z hz ↦ ?_⟩
    have hz1 : a₁ < c e z := hz.1
    have hz2 : c e z < a₂ := hz.2
    exact abs_sub_lt_iff.2 ⟨by linarith [h₂.2], by linarith [h₁.1]⟩
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro y
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨C, ⟨hC, hyC⟩, hCs⟩ ↦ mem_of_superset (hC.isOpen.mem_nhds hyC)
    hCs⟩⟩
  -- a basic neighbourhood in coordinates
  have hemb : IsInducing (Subtype.val ∘ Subtype.val : B → ℕ → I) :=
    (IsInducing.subtypeVal (t := {z | IsSubtreePoint n z})).comp IsInducing.subtypeVal
  rw [hemb.nhds_eq_comap, mem_comap] at hs
  obtain ⟨O, hO, hOs⟩ := hs
  obtain ⟨O', hO'O, hO'o, hyO'⟩ := mem_nhds_iff.1 hO
  obtain ⟨F, u, hu, hFsub⟩ := isOpen_pi_iff.1 hO'o _ hyO'
  have hε : ∀ a ∈ F, ∃ ε > 0, Metric.ball (y.val.val a) ε ⊆ u a := fun a ha ↦
    Metric.isOpen_iff.1 (hu a ha).1 _ (hu a ha).2
  choose! ε hεpos hεball using hε
  choose! C hC hyC hCε using fun a (ha : a ∈ F) ↦ hint y a (hεpos a ha)
  refine ⟨⋂ a ∈ F, C a, ⟨isClopen_biInter_finset fun a ha ↦ hC a ha,
    mem_iInter₂.2 fun a ha ↦ hyC a ha⟩, fun z hz ↦ hOs (hO'O (hFsub fun a ha ↦ ?_))⟩
  refine hεball a ha ?_
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  exact hCε a ha z (mem_iInter₂.1 hz a ha)

/-- A space embedding in a subtree has covering dimension at most one. -/
theorem dimAtMostOneSpace_of_isEmbedding {Y : Type*} [TopologicalSpace Y] {n : ℕ}
    {f : Y → RigidSubtree n} (hf : IsEmbedding f) : DimAtMostOneSpace Y := by
  have hg := (IsEmbedding.subtypeVal (p := fun z ↦ IsSubtreePoint n z)).comp hf
  have : MetrizableSpace Y := hg.metrizableSpace
  have : SecondCountableTopology Y := hg.isInducing.secondCountableTopology
  let := metrizableSpaceMetric Y
  have : ZeroDimensionalSpace (f ⁻¹' irrationalPts n) :=
    have := ((countable_irrationalPts n).preimage hf.injective).to_subtype
    inferInstance
  have : ZeroDimensionalSpace (f ⁻¹' (irrationalPts n)ᶜ) :=
    have := zeroDimensionalSpace_compl_irrationalPts n
    zeroDimensionalSpace_of_isInducing (f := fun y : (f ⁻¹' (irrationalPts n)ᶜ) ↦
      (⟨f y.val, y.property⟩ : ((irrationalPts n)ᶜ : Set (RigidSubtree n))))
      (IsInducing.subtypeVal.of_comp_iff.1 (hf.isInducing.comp IsInducing.subtypeVal))
  exact PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional (f ⁻¹' irrationalPts n)
    (f ⁻¹' (irrationalPts n)ᶜ) (by rw [← preimage_union, union_compl_self, preimage_univ])

end RigidSubtree

namespace PuncturedRigidAttachment

open RigidAttachment

variable {K : Type*} [TopologicalSpace K] {d : ℕ → K}

/-- The inclusion of the part of the `n`-th attached subtree that is not a tip. -/
def fiberIncl (n : ℕ) :
    {z : RigidSubtree n // ¬IsTip (RigidAttachment.fiberIncl (d := d) n z).val} →
      PuncturedRigidAttachment K d :=
  fun z ↦ ⟨RigidAttachment.fiberIncl n z.val, z.property⟩

theorem isEmbedding_fiberIncl (n : ℕ) : IsEmbedding (fiberIncl (d := d) n) :=
  IsEmbedding.of_comp
    ((RigidAttachment.continuous_fiberIncl n).comp continuous_subtypeVal |>.subtype_mk _)
    continuous_subtypeVal ((RigidAttachment.isEmbedding_fiberIncl n).comp IsEmbedding.subtypeVal)

theorem isClosed_range_fiberIncl [T2Space K] (n : ℕ) :
    IsClosed (range (fiberIncl (d := d) n)) := by
  have heq : range (fiberIncl (d := d) n) =
      Subtype.val ⁻¹' range (RigidAttachment.fiberIncl (d := d) n) := by
    ext x
    constructor
    · rintro ⟨z, rfl⟩; exact ⟨z.val, rfl⟩
    · rintro ⟨z, hz⟩; exact ⟨⟨z, by rw [hz]; exact x.property⟩, Subtype.ext hz⟩
  rw [heq]
  exact (RigidAttachment.isClosedEmbedding_fiberIncl n).isClosed_range.preimage
    continuous_subtypeVal

/-- The closed pieces of the punctured attachment: the base and the traces of the subtrees. -/
def piece (d : ℕ → K) : ℕ → Set (PuncturedRigidAttachment K d)
  | 0 => range incl
  | n + 1 => range (fiberIncl n)

theorem isClosed_piece [T2Space K] : ∀ k, IsClosed (piece d k)
  | 0 => isClosedEmbedding_incl.isClosed_range
  | n + 1 => isClosed_range_fiberIncl n

omit [TopologicalSpace K] in
theorem iUnion_piece : ⋃ k, piece d k = univ := by
  refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
  obtain ⟨k, hk⟩ := RigidAttachment.mem_piece x.val
  rcases k with _ | n
  · obtain ⟨b, hb⟩ := hk
    exact ⟨0, b, Subtype.ext hb⟩
  · obtain ⟨z, hz⟩ := hk
    exact ⟨n + 1, ⟨z, by rw [hz]; exact x.property⟩, Subtype.ext hz⟩

/-- The punctured attachment over a normal base of covering dimension at most `n ≥ 1` has
covering dimension at most `n`. -/
theorem coveringDimLe [T2Space K] [NormalSpace (PuncturedRigidAttachment K d)] {n : ℕ}
    (hK : CoveringDimLe K n) (hn : 1 ≤ n) : CoveringDimLe (PuncturedRigidAttachment K d) n := by
  refine PolishSpaces.coveringDimLe_of_iUnion_isClosed (piece d) isClosed_piece iUnion_piece ?_
  rintro (_ | k)
  · exact PolishSpaces.coveringDimLe_range isClosedEmbedding_incl.isEmbedding hK
  · exact PolishSpaces.coveringDimLe_range (isEmbedding_fiberIncl k)
      ((RigidSubtree.dimAtMostOneSpace_of_isEmbedding IsEmbedding.subtypeVal).out.mono hn)

/-- The punctured attachment over a metrizable base is normal. -/
theorem normalSpace [MetrizableSpace K] : NormalSpace (PuncturedRigidAttachment K d) := by
  have := metrizableSpace (K := K) (d := d)
  let := metrizableSpaceMetric (PuncturedRigidAttachment K d)
  infer_instance

/-- The punctured attachment over a metrizable base of covering dimension at most one has
covering dimension at most one. -/
theorem dimAtMostOneSpace [MetrizableSpace K] [DimAtMostOneSpace K] :
    DimAtMostOneSpace (PuncturedRigidAttachment K d) :=
  have := normalSpace (K := K) (d := d)
  ⟨coveringDimLe DimAtMostOneSpace.out le_rfl⟩

/-- The punctured attachment over a finite-dimensional metrizable base is finite-dimensional. -/
theorem finiteDimensionalSpace [MetrizableSpace K] [FiniteDimensionalSpace K] :
    FiniteDimensionalSpace (PuncturedRigidAttachment K d) := by
  have := normalSpace (K := K) (d := d)
  obtain ⟨m, hm⟩ := FiniteDimensionalSpace.out (X := K)
  exact ⟨max m 1, coveringDimLe (hm.mono (le_max_left _ _)) (le_max_right _ _)⟩

end PuncturedRigidAttachment

end TopologyByExample
