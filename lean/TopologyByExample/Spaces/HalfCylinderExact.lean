/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HalfCylinderLower
import all TopologyByExample.Spaces.HalfCylinderLower
import Mathlib.Analysis.SpecialFunctions.Sigmoid
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import TopologyByExample.Theorems.MarkedSheetsSections
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.StoneCechDimension

/-!
# The dimension of the Stone–Čech remainder of a half-cylinder over a cube

Folding the half-line onto the interval gives a projection onto a cube of
one dimension more. It has continuous sections arbitrarily far out on the
half-line, so the argument for cross sections applies to this projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.HalfCylinder

private def wave (t : Ici (0 : ℝ)) : I :=
  ⟨(1 - Real.cos t.val) / 2, by
    constructor <;> linarith [Real.cos_le_one t.val, Real.neg_one_le_cos t.val]⟩

private theorem continuous_wave : Continuous wave :=
  ((continuous_const.sub (Real.continuous_cos.comp continuous_subtypeVal)).div_const 2).subtype_mk _

private theorem wave_section (r : ℝ) :
    ∃ s : I → Ici (0 : ℝ), Continuous s ∧ (∀ y, r ≤ (s y).val) ∧
      Function.LeftInverse wave s := by
  obtain ⟨m, hm⟩ := exists_nat_ge (r / (2 * Real.pi))
  have hm' : r ≤ m * (2 * Real.pi) := (div_le_iff₀ (by positivity)).mp hm
  let s (y : I) : Ici (0 : ℝ) :=
    ⟨Real.arccos (1 - 2 * (y : ℝ)) + m * (2 * Real.pi),
      add_nonneg (Real.arccos_nonneg _) (by positivity)⟩
  refine ⟨s, ?_, fun y ↦ hm'.trans (le_add_of_nonneg_left (Real.arccos_nonneg _)), ?_⟩
  · unfold s
    fun_prop
  · intro y
    apply Subtype.ext
    change (1 - Real.cos (Real.arccos (1 - 2 * (y : ℝ)) + m * (2 * Real.pi))) / 2 = y
    rw [Real.cos_add_nat_mul_two_pi,
      Real.cos_arccos (by linarith [y.property.2]) (by linarith [y.property.1])]
    ring

private theorem coveringDimLe_prod (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {n : ℕ} (hd : CoveringDimLe (Space K) n) : CoveringDimLe (I × K) n := by
  intro m U ho hc
  have hp : Continuous (fun x : Base K ↦ (wave x.1, x.2)) :=
    (continuous_wave.comp continuous_fst).prodMk continuous_snd
  let π := stoneCechExtend hp
  obtain ⟨V, hV, hVU, hVc, hVo⟩ := shrink_near_closed (isClosed_remainder K) hd
    (fun i ↦ π ⁻¹' U i) (fun i ↦ (ho i).preimage (continuous_stoneCechExtend hp))
    (by rw [← preimage_iUnion, hc, preimage_univ])
  let T (r : ℝ) := closure (stoneCechUnit '' {x : Base K | r ≤ x.1.val})
  have ha : Antitone T := fun _ _ h ↦ closure_mono (image_mono fun _ hx ↦ h.trans hx)
  rw [remainder_eq_iInter K] at hVc
  obtain ⟨r, hr⟩ := (isOpen_iUnion hV).isClosed_compl.isCompact.elim_directed_family_closed T
    (fun _ ↦ isClosed_closure) (disjoint_compl_left_iff_subset.mpr hVc) ha.directed_ge
  obtain ⟨s, hs, ht, hw⟩ := wave_section r
  let j : I × K → StoneCech (Base K) := fun x ↦ stoneCechUnit (s x.1, x.2)
  have hj : Continuous j := continuous_stoneCechUnit.comp ((hs.comp continuous_fst).prodMk
    continuous_snd)
  have he (x : I × K) : π (j x) = x :=
    (congrFun (stoneCechExtend_extends hp) (s x.1, x.2)).trans (Prod.ext (hw x.1) rfl)
  refine ⟨fun i ↦ j ⁻¹' V i, fun i ↦ (hV i).preimage hj, fun i x hx ↦ ?_,
    ?_, fun x ↦ hVo (j x)⟩
  · have h : π (j x) ∈ U i := hVU i hx
    rwa [he] at h
  · rw [← preimage_iUnion]
    exact eq_univ_of_forall fun x ↦ (disjoint_compl_left_iff_subset.mp hr)
      (subset_closure ⟨(s x.1, x.2), ht x.1, rfl⟩)

private def splitCube (n : ℕ) : (Fin (n + 1) → I) ≃ₜ I × (Fin n → I) where
  toFun := fun f ↦ (f 0, fun i ↦ f i.succ)
  invFun := fun p ↦ Fin.cases p.1 p.2
  left_inv := fun f ↦ by ext i; refine Fin.cases rfl (fun _ ↦ rfl) i
  right_inv := fun ⟨a, g⟩ ↦ by ext <;> rfl
  continuous_toFun := (continuous_apply 0).prodMk (continuous_pi fun i ↦ continuous_apply i.succ)
  continuous_invFun := continuous_pi fun i ↦ by
    refine Fin.cases continuous_fst (fun j ↦ (continuous_apply j).comp continuous_snd) i

private theorem cylinder_embedding (n : ℕ) :
    ∃ f : Base (Fin n → I) → (Fin (n + 1) → I) × Unit, IsInducing f := by
  let f : Base (Fin n → I) → I × (Fin n → I) := fun x ↦ (sigmoid x.1.val, x.2)
  have hf : IsEmbedding f :=
    (isEmbedding_sigmoid.comp IsEmbedding.subtypeVal).prodMap IsEmbedding.id
  have hg := (splitCube n).symm.isEmbedding.comp hf
  exact ⟨fun x ↦ ((splitCube n).symm (f x), ()),
    IsInducing.of_comp (hg.continuous.prodMk continuous_const) continuous_fst hg.isInducing⟩

/-- The half-cylinder over the n-cube has remainder of covering dimension exactly n + 1. -/
theorem dimension_cube (n : ℕ) :
    CoveringDimLe (Space (Fin n → I)) (n + 1) ∧ ¬CoveringDimLe (Space (Fin n → I)) n := by
  obtain ⟨_, hf⟩ := cylinder_embedding n
  have hbase : CoveringDimLe (Base (Fin n → I)) (n + 1) := MarkedSheets.coveringDimLe_cube hf
  refine ⟨PolishSpaces.coveringDimLe_of_isClosedEmbedding
    (isClosed_remainder _).isClosedEmbedding_subtypeVal (coveringDimLe_stoneCech hbase), ?_⟩
  exact fun h ↦ PolishSpaces.not_coveringDimLe_fin_unitInterval n
    (Homeomorph.coveringDimLe_of_homeomorph (splitCube n).symm (coveringDimLe_prod _ h))

/-- The remainder of the half-strip has covering dimension greater than one. -/
theorem not_dimAtMostOne_one : ¬DimAtMostOneSpace (Space (Fin 1 → I)) :=
  fun h ↦ (dimension_cube 1).2 h.out

instance (n : ℕ) : Nontrivial (Space (Fin n → I)) :=
  not_subsingleton_iff_nontrivial.mp fun _ ↦
    (dimension_cube n).2 (PolishSpaces.coveringDimLe_of_subsingleton n)

end TopologyByExample.HalfCylinder
