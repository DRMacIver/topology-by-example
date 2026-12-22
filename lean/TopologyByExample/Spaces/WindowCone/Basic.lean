/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WindowCone.Cone
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.Topology.Homotopy.Contractible
import TopologyByExample.Theorems.UniformConeCovering
import Mathlib.Topology.Order.DenselyOrdered

/-!
# Local properties, contraction and extent of a cone with windows

The radial contraction preserves every choice of windows. The part of the cone
below height one is dense and σ-compact for a compact base. One height-one point
from each of uncountably many disjoint windows gives a closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.WindowCone

open UniformCone

variable {L : Type} {W : Set L}

/-- Scale the height of the cone by `t`. -/
private def scale (t : unitInterval) : UniformCone L → UniformCone L
  | none => apex
  | some p => radial p.1 (t * ⟨p.2.val, p.2.property.1.le, p.2.property.2⟩)

private theorem scale_radial (t : unitInterval) (x : L) (s : unitInterval) :
    scale t (radial x s) = radial x (t * s) := by
  by_cases h : 0 < s.val
  · rw [show radial x s = of (x, ⟨s.val, h, s.property.2⟩) from dite_eq_left h]
    rfl
  · have hs : s = 0 := Subtype.ext (le_antisymm (not_lt.mp h) s.property.1)
    rw [hs, mul_zero, radial_zero]
    rfl

private theorem scale_one (z : UniformCone L) : scale 1 z = z := by
  cases z with
  | none => rfl
  | some p =>
    simp only [scale, one_mul, radial, dite_eq_left p.2.property.1]
    rfl

private theorem scale_zero (z : UniformCone L) : scale 0 z = apex := by
  cases z with
  | none => rfl
  | some p => rw [scale, zero_mul, radial_zero]

private theorem scale_lt {t : unitInterval} (ht : t < 1) (z : UniformCone L) :
    height (scale t z) < 1 := by
  cases z with
  | none => exact zero_lt_one
  | some p =>
    rw [scale, height_radial]
    exact lt_of_le_of_lt unitInterval.mul_le_left ht

private theorem scale_mem (t : unitInterval) (z : Space W) : scale t z.val ∈ region W := by
  rcases (show t ≤ 1 from t.property.2).lt_or_eq with ht | ht
  · exact Or.inl (scale_lt ht _)
  · rw [ht, scale_one]
    exact z.property

variable [TopologicalSpace L]

/-- A cone with open windows over a locally connected space is locally connected. -/
theorem locallyConnected [LocallyConnectedSpace L] (w : Windows W) :
    LocallyConnectedSpace (Space W) := by
  have : LocallyConnectedSpace (UniformCone L) := UniformCone.locallyConnectedSpace
  exact (open_region w.open_union).locallyConnectedSpace

/-- First countability passes from the base to the cone with windows. -/
theorem firstCountable [FirstCountableTopology L] : FirstCountableTopology (Space W) := by
  have : FirstCountableTopology (UniformCone L) := firstCountableTopology_iff.mpr inferInstance
  exact IsEmbedding.subtypeVal.firstCountableTopology

/-- The cone with windows over a Hausdorff space is Hausdorff. -/
theorem hausdorff [T2Space L] : T2Space (Space W) := inferInstance

variable [T2Space L] [CompactSpace L] [Nonempty L]

/-- The cone with open windows is open in the compact Hausdorff cone. -/
theorem locallyCompact (w : Windows W) : LocallyCompactSpace (Space W) := by
  have : CompactSpace (UniformCone L) := UniformCone.compactSpace
  exact (open_region w.open_union).isOpenEmbedding_subtypeVal.locallyCompactSpace

private theorem continuous_scale :
    Continuous (fun p : unitInterval × UniformCone L ↦ scale p.1 p.2) := by
  let f : unitInterval × (L × unitInterval) → unitInterval × UniformCone L :=
    Prod.map id collapse
  have hf : Continuous f := continuous_id.prodMap continuous_collapse
  have hq : IsQuotientMap f :=
    hf.isClosedMap.isQuotientMap hf (Function.surjective_id.prodMap surjective_collapse)
  rw [hq.continuous_iff]
  have he : (fun p : unitInterval × UniformCone L ↦ scale p.1 p.2) ∘ f =
      fun p ↦ collapse (p.2.1, p.1 * p.2.2) := by
    funext p
    exact scale_radial p.1 p.2.1 p.2.2
  rw [he]
  exact continuous_collapse.comp ((continuous_fst.comp continuous_snd).prodMk
    (continuous_fst.mul (continuous_snd.comp continuous_snd)))

private theorem continuous_window_scale :
    Continuous (fun p : unitInterval × Space W ↦
      (⟨scale p.1 p.2.val, scale_mem p.1 p.2⟩ : Space W)) :=
  (continuous_scale.comp (continuous_fst.prodMk
    (continuous_subtypeVal.comp continuous_snd))).subtype_mk _

/-- For arbitrary windows, decreasing the height contracts the space to its apex. -/
theorem contractible : ContractibleSpace (Space W) := by
  refine (contractible_iff_id_nullhomotopic _).mpr ⟨⟨apex, Or.inl (zero_lt_one : (0 : ℝ) < 1)⟩, ⟨{
    toFun := fun p ↦ ⟨scale (unitInterval.symm p.1) p.2.val, scale_mem _ _⟩
    continuous_toFun := continuous_window_scale.comp
      ((unitInterval.continuous_symm.comp continuous_fst).prodMk continuous_snd)
    map_zero_left := fun z ↦ Subtype.ext ?_
    map_one_left := fun z ↦ Subtype.ext ?_ }⟩⟩
  · exact unitInterval.symm_zero ▸ scale_one z.val
  · exact unitInterval.symm_one ▸ scale_zero z.val

/-- Radial approximation from lower heights gives a dense subspace. -/
theorem dense_below : Dense {z : Space W | height z.val < 1} := by
  intro z
  let f : unitInterval → Space W := fun t ↦ ⟨scale t z.val, scale_mem t z⟩
  have hc : Continuous f := continuous_window_scale.comp (continuous_id.prodMk continuous_const)
  have hcl : (1 : unitInterval) ∈ closure (Iio 1) := by
    rw [closure_Iio' ⟨0, zero_lt_one⟩]
    exact le_rfl
  have hf : f 1 = z := Subtype.ext (scale_one z.val)
  rw [← hf]
  refine closure_mono (s := f '' Iio 1) ?_ (mem_closure_image hc.continuousAt hcl)
  rintro _ ⟨t, ht, rfl⟩
  exact scale_lt ht z.val

omit [T2Space L] in
/-- Below the top the space is a countable union of compact sublevels. -/
theorem sigmaCompact_below : IsSigmaCompact {z : Space W | height z.val < 1} := by
  have : CompactSpace (UniformCone L) := UniformCone.compactSpace
  rw [Subtype.isSigmaCompact_iff]
  have he : Subtype.val '' {z : Space W | height z.val < 1} =
      ⋃ q : {r : ℚ // (r : ℝ) < 1}, {z : UniformCone L | height z ≤ q.val} := by
    ext z
    constructor
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (show height x.val < 1 from hx)
      exact mem_iUnion.mpr ⟨⟨q, hq'⟩, hq.le⟩
    · intro hz
      obtain ⟨q, hq⟩ := mem_iUnion.mp hz
      have h : height z < 1 := lt_of_le_of_lt hq q.property
      exact ⟨⟨z, Or.inl h⟩, h, rfl⟩
  rw [he]
  exact isSigmaCompact_iUnion_of_isCompact _ fun q ↦
    (isClosed_le continuous_height continuous_const).isCompact

omit [T2Space L] in
/-- The subspace below the top is Lindelöf. -/
theorem lindelof_below : IsLindelof {z : Space W | height z.val < 1} :=
  sigmaCompact_below.isLindelof

/-- A cone with windows over a compact Hausdorff space is weakly Lindelöf. -/
theorem weaklyLindelof : WeaklyLindelofSpace (Space W) :=
  WeaklyLindelofSpace.of_dense dense_below lindelof_below

omit [CompactSpace L] [Nonempty L] in
/-- One top point from each window forms an uncountable closed discrete set. -/
theorem not_countableExtent (w : Windows W) :
    ¬ (∀ s : Set (Space W), ¬s.Countable → ∃ z, AccPt z (𝓟 s)) := by
  choose x hx using w.nonempty
  have hw (i : OmegaOne) : x i ∈ W := w.cover ▸ mem_iUnion.mpr ⟨i, hx i⟩
  let point : OmegaOne → Space W := fun i ↦
    ⟨base (x i), Or.inr ⟨(x i, ⟨1, zero_lt_one, le_rfl⟩), ⟨hw i, trivial⟩, rfl⟩⟩
  have hi (i j : OmegaOne) (h : x i ∈ w.piece j) : i = j := by
    by_contra hne
    exact disjoint_left.mp (w.disjoint hne) (hx i) h
  have hinj : Function.Injective point := by
    intro i j h
    have e : x i = x j := isEmbedding_base.injective (congrArg Subtype.val h)
    exact hi i j (e.symm ▸ hx j)
  have hd : IsClosed (range point) ∧ IsDiscrete (range point) := by
    rw [isClosed_and_discrete_iff]
    intro z
    rw [disjoint_principal_right]
    rcases z.property with h | ⟨p, hp, he⟩
    · have hn : {y : Space W | height y.val < 1} ∈ 𝓝 z :=
        (isOpen_lt (continuous_height.comp continuous_subtypeVal) continuous_const).mem_nhds h
      apply mem_of_superset (mem_nhdsWithin_of_mem_nhds hn)
      rintro _ hy ⟨i, rfl⟩
      exact lt_irrefl (1 : ℝ) hy
    · have hp' : p.1 ∈ W := hp.1
      rw [← w.cover] at hp'
      obtain ⟨i, hi'⟩ := mem_iUnion.mp hp'
      have hn : {y : Space W | y.val ∈ of '' (w.piece i ×ˢ univ)} ∈ 𝓝 z :=
        ((isOpen_image_of ((w.isOpen i).prod isOpen_univ)).preimage continuous_subtypeVal).mem_nhds
          ⟨p, ⟨hi', trivial⟩, he⟩
      have hne : {point i}ᶜ ∈ 𝓝[≠] z := by
        by_cases heq : z = point i
        · rw [heq]
          exact self_mem_nhdsWithin
        · exact mem_nhdsWithin_of_mem_nhds (compl_singleton_mem_nhds heq)
      apply mem_of_superset (inter_mem (mem_nhdsWithin_of_mem_nhds hn) hne)
      rintro _ ⟨⟨q, hq, heq⟩, hne'⟩ ⟨j, rfl⟩
      have hj : q.1 = x j := congrArg Prod.fst (of_injective heq)
      exact hne' (congrArg point (hi j i (hj ▸ hq.1)))
  intro h
  have hcount := countableExtent_iff.mp h _ hd.1 hd.2
  exact not_countable_univ (countable_of_injective_of_countable_image hinj.injOn
    (by rw [image_univ]; exact hcount))

end TopologyByExample.WindowCone
