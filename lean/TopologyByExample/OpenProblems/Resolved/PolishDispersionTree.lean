/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PolishProfiles
import TopologyByExample.Theorems.MarkedSheets
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Operators.Sum
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanRigid
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanRays
import all TopologyByExample.OpenProblems.Solutions.OscillatingFan
import TopologyByExample.OpenProblems.Solutions.OscillatingFanPinch
import TopologyByExample.Theorems.MarkerSpaceDim
import TopologyByExample.Theorems.ReciprocalSubsets
import TopologyByExample.Theorems.WeakDimensionUnion
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesAtlasV3
import TopologyByExample.Operators.WedgeRigidity
import TopologyByExample.Theorems.Consolidated.Sweep30Part03
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanDimension
import all TopologyByExample.OpenProblems.Solutions.OscillatingFanCone
import all TopologyByExample.OpenProblems.Resolved.MultiCatLayer048

/-!
# Dispersion spaces over totally disconnected Polish bases

Place the clopen sheets of a rigid marked tree along a sequence accumulating on
the entire base. The sheets retain their clopen partial rigidity. Dense Erdős
branches give the fixed-point property after adjoining a point at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function
open scoped lp

namespace TopologyByExample.OpenProblems.Resolved.PolishTree

open MarkerSpace MarkerTree ReciprocalSubsets PolishSpaces PolishProfiles

noncomputable section

private abbrev T := W ℕ
private abbrev E := ℓ¹(List ℕ, V)
private abbrev L := ℝ × VZ × E

private def label (w : T) := rootPt ℕ ((data ℕ).coordMap [] w)

private theorem cont_label : Continuous label :=
  (continuous_rootPt ℕ).comp ((data ℕ).continuous_coordMap [])

private theorem label_root (n : ℕ) : label (rootEmb ℕ n) = n := by
  apply (isEmbedding_emb ℕ).injective
  unfold label
  rw [emb_rootPt]
  change ((data ℕ).vec [] (emb ℕ n, 0) []).1 = _
  rw [Data.vec_apply_self]

private theorem polishT : PolishSpace T := by
  have := (isGδ_W ℕ).isCompletelyMetrizableSpace
  exact ⟨⟩

variable (A : Type) [TopologicalSpace A] [PolishSpace A] [Nonempty A]

private def base (a : A) : L := (0, emb A a, 0)

private def loc (n : ℕ) := emb A (denseSeq A (Nat.unpair n).1)

private def place (w : T) : L :=
  (reciprocal (label w), loc A (label w), w.val - (rootEmb ℕ (label w)).val)

omit [Nonempty A] in
private theorem emb_base : IsEmbedding (base A) :=
  (isEmbedding_prodMkRight (0 : ℝ)).comp
    ((isEmbedding_prodMkLeft (0 : E)).comp (isEmbedding_emb A))

private theorem emb_place : IsEmbedding (place A) := by
  let f (w : T) := (label w, loc A (label w), w.val - (rootEmb ℕ (label w)).val)
  let g (z : ℕ × VZ × E) : E := z.2.2 + (rootEmb ℕ z.1).val
  have hf : Continuous f := cont_label.prodMk
    (((continuous_of_discreteTopology (f := loc A)).comp cont_label).prodMk
      (continuous_subtypeVal.sub ((continuous_of_discreteTopology
        (f := fun n ↦ (rootEmb ℕ n).val)).comp cont_label)))
  have hg : Continuous g := continuous_snd.snd.add
    ((continuous_of_discreteTopology (f := fun n ↦ (rootEmb ℕ n).val)).comp continuous_fst)
  have he : g ∘ f = (Subtype.val : T → E) := by ext w : 1; simp [f, g]
  have hi : IsEmbedding (g ∘ f) := he.symm ▸ isEmbedding_val ℕ
  exact (isEmbedding_reciprocal.prodMap IsEmbedding.id).comp
    (IsEmbedding.of_comp hf hg hi)

private def space := range (base A) ∪ range (place A)

private def core (a : A) : space A := ⟨base A a, Or.inl (mem_range_self a)⟩
private def sheet (w : T) : space A := ⟨place A w, Or.inr (mem_range_self w)⟩

private theorem emb_sheet : IsEmbedding (sheet A) :=
  (emb_place A).codRestrict _ fun w ↦ (sheet A w).property

private theorem emb_core : IsEmbedding (core A) :=
  (emb_base A).codRestrict _ fun a ↦ (core A a).property

private theorem gdelta_space : IsGδ (space A) := by
  have := polishT
  exact (isGδ_range_of_isEmbedding (emb_base A)).union
    (isGδ_range_of_isEmbedding (emb_place A))

private theorem sep_space : IsSeparable (space A) :=
  (isSeparable_range (emb_base A).continuous).union
    (isSeparable_range (emb_place A).continuous)

private theorem cases_space (x : space A) :
    (∃ a, x = core A a) ∨ ∃ w, x = sheet A w := by
  rcases x.property with ⟨a, ha⟩ | ⟨w, hw⟩
  · exact Or.inl ⟨a, Subtype.ext ha.symm⟩
  · exact Or.inr ⟨w, Subtype.ext hw.symm⟩

private theorem dense_sheet : DenseRange (sheet A) := by
  have h (i : ℕ) : core A (denseSeq A i) ∈ closure (range (sheet A)) := by
    let f (n : ℕ) := sheet A (rootEmb ℕ (Nat.pair i n))
    have ht : Tendsto (Nat.pair i) atTop atTop :=
      tendsto_atTop_mono (Nat.right_le_pair i) tendsto_id
    have hr : Tendsto reciprocal atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    have hf : Tendsto f atTop (𝓝 (core A (denseSeq A i))) := by
      apply IsInducing.subtypeVal.tendsto_nhds_iff.mpr
      have he : Subtype.val ∘ f = fun n ↦
          (reciprocal (Nat.pair i n), emb A (denseSeq A i), (0 : E)) := by
        funext n
        simp [f, sheet, place, loc, label_root]
      rw [he]
      exact (hr.comp ht).prodMk_nhds tendsto_const_nhds
    exact mem_closure_of_tendsto hf (Eventually.of_forall fun _ ↦ mem_range_self _)
  intro x
  rcases cases_space A x with ⟨a, rfl⟩ | ⟨w, rfl⟩
  · exact closure_minimal (image_subset_iff.mpr (range_subset_iff.mpr h)) isClosed_closure
      (mem_closure_image (f := core A) (emb_core A).continuous.continuousAt
        (denseRange_denseSeq A a))
  · exact subset_closure (mem_range_self w)

private theorem open_sheet : IsOpenEmbedding (sheet A) := by
  have he : range (sheet A) = {x : space A | x.val.1 ≠ 0} := by
    ext x
    constructor
    · rintro ⟨w, rfl⟩
      change reciprocal _ ≠ 0
      unfold reciprocal
      positivity
    · intro hx
      rcases cases_space A x with ⟨a, rfl⟩ | ⟨w, rfl⟩
      · exact (hx rfl).elim
      · exact mem_range_self _
  exact ⟨emb_sheet A, he ▸ by
    exact isClosed_singleton.isOpen_compl.preimage continuous_subtypeVal.fst⟩

private def piece (n : ℕ) := sheet A '' (label ⁻¹' {n})

private theorem clopen_piece (n : ℕ) : IsClopen (piece A n) := by
  refine ⟨?_, (open_sheet A).isOpenMap _ ((isClopen_discrete _).isOpen.preimage cont_label)⟩
  have he : piece A n = (fun x : space A ↦ x.val.1) ⁻¹' {reciprocal n} := by
    ext x
    constructor
    · rintro ⟨w, hw, rfl⟩
      exact congrArg reciprocal (show label w = n from hw)
    · intro hx
      rcases cases_space A x with ⟨a, rfl⟩ | ⟨w, rfl⟩
      · have : reciprocal n ≠ 0 := by unfold reciprocal; positivity
        exact (this (Eq.symm hx)).elim
      · exact ⟨w, isEmbedding_reciprocal.injective hx, rfl⟩
  rw [he]
  exact isClosed_singleton.preimage continuous_subtypeVal.fst

private theorem td_space [TotallyDisconnectedSpace A] : TotallyDisconnectedSpace (space A) := by
  refine ⟨fun S _ hs ↦ ?_⟩
  by_cases h : ∃ w, sheet A w ∈ S
  · obtain ⟨w, hw⟩ := h
    have hm : S ⊆ piece A (label w) :=
      hs.subset_isClopen (clopen_piece A _) ⟨_, hw, w, rfl, rfl⟩
    exact ((emb_sheet A).isTotallyDisconnected_range.mpr inferInstance) S
      (hm.trans (image_subset_range _ _)) hs
  · apply ((emb_core A).isTotallyDisconnected_range.mpr inferInstance) S _ hs
    intro x hx
    rcases cases_space A x with ⟨a, rfl⟩ | ⟨w, rfl⟩
    · exact mem_range_self _
    · exact (h ⟨w, hx⟩).elim

private theorem retract_piece (n : ℕ) :
    ∃ r : space A → T, Continuous r ∧ ∀ x ∈ piece A n, sheet A (r x) = x := by
  classical
  let r := invFun (sheet A)
  have hr : ∀ x ∈ piece A n, sheet A (r x) = x :=
    fun _ hx ↦ invFun_eq (image_subset_range _ _ hx)
  have hc : ContinuousOn r (piece A n) := (emb_sheet A).continuousOn_iff.mpr
    (continuousOn_id.congr hr)
  refine ⟨(piece A n).piecewise r (fun _ ↦ rootEmb ℕ n), ?_, fun x hx ↦ ?_⟩
  · apply continuous_iff_continuousAt.mpr
    intro x
    by_cases hx : x ∈ piece A n
    · have ho := (clopen_piece A n).isOpen.mem_nhds hx
      exact ((hc x hx).continuousAt ho).congr
        (Eventually.mono ho fun y hy ↦ (piecewise_eq_of_mem _ _ _ hy).symm)
    · exact (continuousAt_const (y := rootEmb ℕ n)).congr
        (Eventually.mono ((clopen_piece A n).isClosed.isOpen_compl.mem_nhds hx)
          fun y hy ↦ (piecewise_eq_of_notMem (piece A n) r (fun _ ↦ rootEmb ℕ n) hy).symm)
  · rw [piecewise_eq_of_mem _ _ _ hx]
    exact hr x hx

private theorem rigid_space : RigidSpace (space A) := by
  have : RigidSpace T := rigidSpace_W ℕ
  constructor
  intro e
  have hd : Dense (range (sheet A) ∩ e ⁻¹' range (sheet A)) :=
    (show Dense (range (sheet A)) from dense_sheet A).inter_of_isOpen_left
      ((show Dense (range (sheet A)) from dense_sheet A).preimage e.isOpenMap)
      (open_sheet A).isOpen_range
  have hfix : EqOn e id (range (sheet A) ∩ e ⁻¹' range (sheet A)) := by
    rintro _ ⟨⟨w, rfl⟩, z, hz⟩
    let U := piece A (label w)
    let V := piece A (label z)
    obtain ⟨r, hr, hro⟩ := retract_piece A (label w)
    obtain ⟨s, hs, hso⟩ := retract_piece A (label z)
    let D := sheet A ⁻¹' (U ∩ e ⁻¹' V)
    let R := sheet A ⁻¹' (V ∩ e.symm ⁻¹' U)
    let f := s ∘ e ∘ sheet A
    let g := r ∘ e.symm ∘ sheet A
    have hi := (emb_sheet A).continuous
    have hD : IsClopen D :=
      ((clopen_piece A _).inter ((clopen_piece A _).preimage e.continuous)).preimage hi
    have hR : IsClopen R :=
      ((clopen_piece A _).inter ((clopen_piece A _).preimage e.symm.continuous)).preimage hi
    have hf (x) (hx : x ∈ D) : sheet A (f x) = e (sheet A x) := hso _ hx.2
    have hg (x) (hx : x ∈ R) : sheet A (g x) = e.symm (sheet A x) := hro _ hx.2
    have hfr (x) (hx : x ∈ D) : f x ∈ R := by
      change sheet A (f x) ∈ V ∩ e.symm ⁻¹' U
      rw [hf x hx, mem_inter_iff, mem_preimage, e.symm_apply_apply]
      exact ⟨hx.2, hx.1⟩
    have hgd (x) (hx : x ∈ R) : g x ∈ D := by
      change sheet A (g x) ∈ U ∩ e ⁻¹' V
      rw [hg x hx, mem_inter_iff, mem_preimage, e.apply_symm_apply]
      exact ⟨hx.2, hx.1⟩
    have he := RigidSpace.clopen_partial_identity (f := f) (g := g) hD hR
      (hs.comp (e.continuous.comp hi)) (hr.comp (e.symm.continuous.comp hi))
      (fun x hx ↦ ⟨hfr x hx, (emb_sheet A).injective (by
        rw [hg _ (hfr x hx), hf x hx, e.symm_apply_apply])⟩)
      (fun x hx ↦ ⟨hgd x hx, (emb_sheet A).injective (by
        rw [hf _ (hgd x hx), hg x hx, e.apply_symm_apply])⟩)
    have hw : w ∈ D := ⟨⟨w, rfl, rfl⟩, z, rfl, hz⟩
    exact (hf w hw).symm.trans (congrArg (sheet A) (he.2 hw))
  exact Homeomorph.ext fun x ↦ hfix.closure e.continuous continuous_id (hd x)

private theorem branch_bound (ν : ℕ × ℕ × List ℕ) (x : CompleteErdosSpace) :
    ‖x.val‖ ≤ ‖place A (erdosBranch ℕ ν x)‖ := by
  let μ := ν.1 :: ν.2.1 :: ν.2.2
  let w := erdosBranch ℕ ν x
  let r := rootEmb ℕ (label w)
  have hz : r.val μ = 0 :=
    Data.vec_apply_of_not_suffix _ (by
      intro h
      have := h.length_le
      simp [μ] at this)
  have hw : w.val μ = ((0 : VZ), MarkerPiece.epart x.val) :=
    Data.vec_apply_self _ _
  calc
    ‖x.val‖ = ‖(w.val - r.val) μ‖ := by
      rw [lp.coeFn_sub, Pi.sub_apply, hz, sub_zero, hw, Prod.norm_def,
        norm_zero, MarkerPiece.norm_epart, max_eq_right (norm_nonneg _)]
    _ ≤ ‖w.val - r.val‖ := lp.norm_apply_le_norm one_ne_zero _ _
    _ ≤ ‖place A w‖ := (norm_snd_le (place A w).2).trans (norm_snd_le _)

open NormInfinityExtension

private abbrev j := (Subtype.val : space A → L)
private abbrev Tree := Ext (j A)

private theorem tree_polish : PolishSpace (Tree A) := by
  have : IsCompletelyMetrizableSpace (Tree A) :=
    (isGδ_extension (by rw [Subtype.range_coe]; exact gdelta_space A)).isCompletelyMetrizableSpace
  have : SeparableSpace (Tree A) :=
    (isSeparable_extension (by rw [Subtype.range_coe]; exact sep_space A)).separableSpace
  have := UniformSpace.secondCountable_of_separable (Tree A)
  exact ⟨⟩

private theorem tree_fpp [TotallyDisconnectedSpace A] : FixedPointProperty (Tree A) := by
  have := td_space A
  have hd := (dense_sheet A).dense_image (emb_sheet A).continuous (dense_erdosBranch ℕ)
  have he := dense_insert_point_image (j := j A) continuous_subtypeVal hd
  rw [image_iUnion, image_iUnion] at he
  refine CompleteErdosInfinity.fixedPointProperty_of_dense_maps
    (isTotallyDisconnected_compl_point (j := j A) IsEmbedding.subtypeVal)
    (fun ν ↦ incl (j A) ∘ sheet A ∘ erdosBranch ℕ ν)
    (fun ν ↦ (continuous_incl continuous_subtypeVal).comp
      ((emb_sheet A).continuous.comp (continuous_erdosBranch ℕ ν)))
    (fun ν x ↦ dist_incl_point_le _ (norm_nonneg _) (branch_bound A ν x)) ?_
  simpa only [range_comp] using he

private theorem tree_disp [TotallyDisconnectedSpace A] : HasDispersionPoint (Tree A) := by
  have := td_space A
  have := tree_fpp A
  have : PreconnectedSpace (Tree A) := fixedPointProperty_preconnected
  exact { exists_point :=
    ⟨point (j A), isTotallyDisconnected_compl_point IsEmbedding.subtypeVal⟩ }

private theorem tree_rigid [TotallyDisconnectedSpace A] : RigidSpace (Tree A) := by
  have := td_space A
  have := tree_disp A
  exact NormInfinityExtension.rigidSpace IsEmbedding.subtypeVal
    (fixes_dispersion_point (isTotallyDisconnected_compl_point IsEmbedding.subtypeVal))
    (rigid_space A)

private theorem tree_dimension (hn : ¬CountableDimensionalSpace A) :
    ¬CountableDimensionalSpace (Tree A) := by
  intro h
  have hi : IsEmbedding (incl (j A)) :=
    ⟨isInducing_incl IsEmbedding.subtypeVal, incl_injective Subtype.val_injective⟩
  exact hn (countableDimensionalSpace_of_isEmbedding (hi.comp (emb_core A)))

private theorem weak_union {X : Type} [TopologicalSpace X] [CompletelyNormalSpace X]
    (U V : Set X) (he : U ∪ V = univ)
    (hu : WeaklyInfiniteDimensionalSpace U) (hv : WeaklyInfiniteDimensionalSpace V) :
    WeaklyInfiniteDimensionalSpace X := by
  refine weaklyInfiniteDimensional_of_countable_union (F := consSet U (fun _ ↦ V)) ?_ ?_
  · rwa [iUnion_consSet, iUnion_const]
  · rintro (_ | n)
    · exact hu
    · exact hv

private theorem tree_weak [WeaklyInfiniteDimensionalSpace A] :
    WeaklyInfiniteDimensionalSpace (Tree A) := by
  have : CountableDimensionalSpace ℕ := zeroDimensional_countableDimensional
  have : CountableDimensionalSpace T := countableDimensionalSpace_W ℕ
  have hw : WeaklyInfiniteDimensionalSpace T :=
    countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional
  have h : WeaklyInfiniteDimensionalSpace (space A) := by
    refine weak_union (range (core A)) (range (sheet A)) ?_
      ((Homeomorph.weaklyInfiniteDimensionalSpace_iff (emb_core A).toHomeomorph).mp
        inferInstance)
      ((Homeomorph.weaklyInfiniteDimensionalSpace_iff (emb_sheet A).toHomeomorph).mp hw)
    apply eq_univ_of_forall
    intro x
    rcases cases_space A x with ⟨a, rfl⟩ | ⟨w, rfl⟩
    · exact Or.inl (mem_range_self _)
    · exact Or.inr (mem_range_self _)
  have hi : IsEmbedding (incl (j A)) :=
    ⟨isInducing_incl IsEmbedding.subtypeVal, incl_injective Subtype.val_injective⟩
  refine weak_union {point (j A)} (range (incl (j A))) ?_ ?_
    ((Homeomorph.weaklyInfiniteDimensionalSpace_iff hi.toHomeomorph).mp h)
  · apply eq_univ_of_forall
    intro x
    rcases eq_point_or_incl x with rfl | ⟨y, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (mem_range_self _)
  · exact weaklyInfiniteDimensional_of_subsingleton

private def Seed : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nonempty Y ∧
    TotallyDisconnectedSpace Y ∧ ¬CountableDimensionalSpace Y ∧ WeaklyInfiniteDimensionalSpace Y

private theorem seed_of_space {X : Type} [TopologicalSpace X]
    [IsCompletelyMetrizableSpace X] [SeparableSpace X] [HasDispersionPoint X]
    (hn : ¬CountableDimensionalSpace X) [WeaklyInfiniteDimensionalSpace X] : Seed := by
  have : PolishSpace X := ⟨⟩
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  obtain ⟨F, hc, he⟩ := (isClosed_singleton (x := p)).isGδ.eq_iInter_nat
  have hex : ∃ n, ¬CountableDimensionalSpace ((F n)ᶜ : Set X) := by
    by_contra! h
    apply hn
    refine countableDimensional_of_countable_cover
      (consSet {p} (fun n ↦ (F n)ᶜ)) ?_ ?_
    · rw [iUnion_consSet, ← compl_iInter, ← he, union_compl_self]
    · rintro (_ | n)
      · exact countableDimensional_of_subsingleton (X := ({p} : Set X))
      · exact h n
  obtain ⟨n, h⟩ := hex
  have hcl := (hc n).isClosed_compl
  refine ⟨((F n)ᶜ : Set X), inferInstance, hcl.isGδ.polishSpace, ?_,
    totallyDisconnectedSpace_subtype_iff.mpr ?_, h,
    weaklyInfiniteDimensionalSpace_of_isClosedEmbedding hcl.isClosedEmbedding_subtypeVal⟩
  · by_contra! hem
    exact h countableDimensional_of_subsingleton
  · exact fun s hs ↦ hp s (hs.trans (compl_subset_compl.mpr
      (he.subset.trans (iInter_subset F n))))

private theorem seed_of_6548 (h : PolishProfile1001110000011000001000000000001) : Seed := by
  obtain ⟨X, t, cm, sep, _, _, hd, _, _, _, _, _, _, _, _, hn, hw⟩ := h
  exact seed_of_space hn

private theorem profile_fpp {X : Type} [TopologicalSpace X] [PolishSpace X]
    [HasDispersionPoint X] [FixedPointProperty X] (P : (Y : Type) → [TopologicalSpace Y] → Prop)
    (hr : P X) (hn : ¬CountableDimensionalSpace X) (hw : WeaklyInfiniteDimensionalSpace X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      IsCompletelyMetrizableSpace Y ∧ SeparableSpace Y ∧ PreconnectedSpace Y ∧
      BiconnectedSpace Y ∧ HasDispersionPoint Y ∧ PunctiformSpace Y ∧
      HasCountableDispersionSet Y ∧ FixedPointProperty Y ∧ ¬HomogeneousSpace Y ∧
      ¬BihomogeneousSpace Y ∧ ¬CountableDenseHomogeneousSpace Y ∧
      ¬AdmitsTopologicalGroupStructure Y ∧ P Y ∧
      ¬CountableDimensionalSpace Y ∧ WeaklyInfiniteDimensionalSpace Y := by
  have nh : ¬HomogeneousSpace X := by
    intro h
    have : Subsingleton X := homogeneous_hasDispersionPoint_t1_subsingleton
    exact hn countableDimensional_of_subsingleton
  refine ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ?_, hasDispersionPoint_hasCountableDispersionSet, inferInstance, nh, ?_, ?_, ?_,
    hr, hn, hw⟩
  · exact ⟨fun _ hk ↦ isTotallyDisconnected_of_isCompact_of_biconnectedSpace hk _ Subset.rfl⟩
  · exact fun h ↦ nh ⟨fun x y ↦ let ⟨e, he, _⟩ := h.out x y; ⟨e, he⟩⟩
  · exact fun _ ↦ nh connected_secondCountable_baire_countableDenseHomogeneous_homogeneous
  · rintro ⟨_, _⟩
    exact nh ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩

private theorem rigid_fpp (h : Seed) : PolishProfile1001110000011010001000001000001 := by
  obtain ⟨B, t, hp, ne, td, hn, hw⟩ := h
  have := tree_polish B
  have := tree_disp B
  have := tree_fpp B
  exact profile_fpp (fun Y _ ↦ RigidSpace Y) (tree_rigid B) (tree_dimension B hn) (tree_weak B)

private theorem double_fpp (h : PolishProfile1001110000011010001000001000001) :
    PolishProfile1001110000011010001000000000001 := by
  obtain ⟨X, t, cm, sep, _, _, hd, _, _, hf, _, _, _, _, _, hn, hw⟩ := h
  have : Nontrivial X := by
    by_contra! h
    exact hn countableDimensional_of_subsingleton
  obtain ⟨p, -⟩ := hd.exists_point
  have : HasClosedPoint X := ⟨p, isClosed_singleton⟩
  let Y := ClosedPointWedge X X
  have : IsCompletelyMetrizableSpace Y :=
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr ⟨cm, cm⟩
  have : SeparableSpace Y := Solutions.Sweep30F2Toolkit.wedge_separableSpace
  have : PolishSpace Y := ⟨⟩
  have : HasDispersionPoint Y := ClosedPointWedge.hasDispersionPoint_of_t1_t1
  have : FixedPointProperty Y := wedge_fixedPointProperty_iff.mpr ⟨hf, hf⟩
  exact profile_fpp (X := Y) (fun Z _ ↦ ¬RigidSpace Z) wedge_self_not_rigid
    (fun h ↦ hn (wedge_countableDimensional_iff.mp h).1)
    (wedge_weaklyInfiniteDimensional_iff.mpr ⟨hw, hw⟩)

open Solutions.OscillatingFan in
private theorem add_fan (h : PolishProfile1001110000011010001000000000001) :
    PolishProfile1001110000011000001000000000001 := by
  obtain ⟨X, t, cm, sep, _, _, hd, _, _, _, _, _, _, _, hr, hn, hw⟩ := h
  have : PolishSpace X := ⟨⟩
  obtain ⟨p, -⟩ := hd.exists_point
  have : HasClosedPoint X := ⟨p, isClosed_singleton⟩
  have : CountableDimensionalSpace Keep :=
    dimAtMostOne_secondCountable_regular_countableDimensional
  exact join_profile hr
    (fun Z _ ↦ ¬CountableDimensionalSpace Z ∧ WeaklyInfiniteDimensionalSpace Z)
    ⟨fun h ↦ hn (wedge_countableDimensional_iff.mp h).2,
      wedge_weaklyInfiniteDimensional_iff.mpr
        ⟨countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional, hw⟩⟩

/-- TBE-OP-6557 and TBE-OP-6548 have the same answer. -/
public theorem op6557 :
    PolishProfile1001110000011010001000000000001 ↔ PolishProfile1001110000011000001000000000001 :=
  ⟨add_fan, fun h ↦ double_fpp (rigid_fpp (seed_of_6548 h))⟩

/-- TBE-OP-6559 and TBE-OP-6548 have the same answer. -/
public theorem op6559 :
    PolishProfile1001110000011010001000001000001 ↔ PolishProfile1001110000011000001000000000001 :=
  ⟨fun h ↦ add_fan (double_fpp h), fun h ↦ rigid_fpp (seed_of_6548 h)⟩

private theorem finite_sheet (w : T) : (qclass (sheet A w)).Finite := by
  obtain ⟨r, hr, hi⟩ := retract_piece A (label w)
  apply ((finite_qclass ℕ (r (sheet A w))).image (sheet A)).subset
  intro x hx
  refine ⟨r x, fun U hu h ↦ hx _ (hu.preimage hr) h,
    hi x (hx _ (clopen_piece A (label w)) ⟨w, rfl, rfl⟩)⟩

private theorem rigid_sum {Y : Type} [TopologicalSpace Y] [RigidSpace Y]
    (hd : Dense {y : Y | (qclass y).Infinite}) : RigidSpace (space A ⊕ Y) := by
  have := rigid_space A
  have hi (w : T) : (qclass (Sum.inl (sheet A w) : space A ⊕ Y)).Finite := by
    apply ((finite_sheet A w).image Sum.inl).subset
    intro z hz
    obtain ⟨x, rfl⟩ := hz _ isClopen_range_inl (mem_range_self _)
    let r : space A ⊕ Y → space A := Sum.elim id (fun _ ↦ sheet A w)
    have hr : Continuous r := continuous_sum_dom.mpr ⟨continuous_id, continuous_const⟩
    exact ⟨x, fun U hu h ↦ hz _ (hu.preimage hr) h, rfl⟩
  have hj (y : Y) (hy : (qclass y).Infinite) :
      (qclass (Sum.inr y : space A ⊕ Y)).Infinite := by
    apply (hy.image (Sum.inr_injective.injOn)).mono
    rintro _ ⟨z, hz, rfl⟩
    exact fun U hu h ↦ hz _ (hu.preimage continuous_inr) h
  have hsub (e : space A ⊕ Y ≃ₜ space A ⊕ Y) : e '' range Sum.inl ⊆ range Sum.inl := by
    rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    have hc := isClopen_range_inl.isClosed.preimage
      (e.continuous.comp (continuous_inl (Y := Y)))
    apply closure_minimal _ hc (dense_sheet A x)
    rintro _ ⟨w, rfl⟩
    let U := Sum.inr ⁻¹' (e '' (Sum.inl '' range (sheet A)))
    have ho : IsOpen U :=
      (e.isOpenMap _ (isOpenMap_inl _ (open_sheet A).isOpen_range)).preimage continuous_inr
    change e (Sum.inl (sheet A w)) ∈ range Sum.inl
    cases he : e (Sum.inl (sheet A w)) with
    | inl z => exact mem_range_self _
    | inr y =>
      obtain ⟨z, hz, h⟩ := hd.exists_mem_open ho ⟨y, _, ⟨_, mem_range_self w, rfl⟩, he⟩
      obtain ⟨_, ⟨_, ⟨v, rfl⟩, rfl⟩, hv⟩ := h
      have hm := (hi v).image e
      rw [image_qclass, hv] at hm
      exact (hj z hz hm).elim
  apply HomeoGroups.sum_rigid_of_inv
  intro e
  apply (hsub e).antisymm
  intro x hx
  exact ⟨e.symm x, hsub e.symm (mem_image_of_mem _ hx), e.apply_symm_apply _⟩

open Solutions.OscillatingFan

private theorem dense_infinite {S : Set (Z × T)} {P : Set T} (hd : Dense P)
    (hp : ∀ z, ∀ w ∈ P, (z, w) ∈ S) : Dense {y : S | (qclass y).Infinite} := by
  intro x
  apply mem_closure_iff.mpr
  intro U hu hx
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp hu
  have hm : x.val ∈ V := show x ∈ Subtype.val ⁻¹' V by rwa [he]
  obtain ⟨w, hw, hw'⟩ := hd.exists_mem_open
    (hv.preimage ((continuous_const (y := x.val.1)).prodMk continuous_id)) ⟨x.val.2, hm⟩
  let f (z : Z) : S := ⟨(z, w), hp z w hw⟩
  have hf : Continuous f := (continuous_id.prodMk continuous_const).subtype_mk _
  let y := f x.val.1
  refine ⟨y, show y ∈ U by rw [← he]; exact hw', ?_⟩
  intro hfin
  have ho := (hfin.sdiff (t := {y})).isClosed.isOpen_compl
  obtain ⟨z, hne, hz, hq⟩ := crowded_q x.val.1 _ (ho.preimage hf) (fun h ↦ h.2 rfl)
  exact hz ⟨fun W hW hy ↦ hq _ (hW.preimage hf) hy, fun h ↦
    hne (congrArg (fun v : S ↦ v.val.1) h)⟩

private theorem rigid_of_puncture {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [RigidSpace X] [TotallyDisconnectedSpace X] [T1Space Y] [PreconnectedSpace Y]
    {f : X → Y} {p : Y} (hf : IsEmbedding f) (hr : range f = {p}ᶜ) : RigidSpace Y := by
  have htd : IsTotallyDisconnected ({p}ᶜ : Set Y) := by
    rw [← hr]
    exact hf.isTotallyDisconnected_range.mpr inferInstance
  constructor
  intro e
  have hp := fixes_dispersion_point htd e
  have hi (y : Y) : y ∈ range f ↔ e y ∈ range f := by
    rw [hr]
    exact (e.injective.ne_iff' hp).symm
  have hm : e.subtype hi = Homeomorph.refl _ :=
    ((Homeomorph.rigidSpace_iff hf.toHomeomorph).mp inferInstance).out _
  apply Homeomorph.ext
  intro y
  change e y = y
  by_cases h : y = p
  · subst y; exact hp
  have hy : y ∈ range f := by rwa [hr]
  exact congrArg (fun g : range f ≃ₜ range f ↦ (g ⟨y, hy⟩).val) hm

open WedgeAt in
private theorem rigid_wedge_at {X Y B C : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace B] [TopologicalSpace C] [T1Space X] [T1Space Y]
    [PreconnectedSpace X] [PreconnectedSpace Y] [TotallyDisconnectedSpace B]
    [TotallyDisconnectedSpace C] [RigidSpace (B ⊕ C)]
    {f : B → X} {g : C → Y} {p : X} {q : Y}
    (hf : IsEmbedding f) (hg : IsEmbedding g)
    (hr : range f = {p}ᶜ) (hs : range g = {q}ᶜ) :
    RigidSpace (WedgeAt X Y p q) := by
  let D := WedgeAt X Y p q
  have : T1Space D := (WedgeAt.t1Space_iff isClosed_singleton isClosed_singleton).mpr
    ⟨inferInstance, inferInstance⟩
  have : PreconnectedSpace D :=
    WedgeAt.preconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  let l : B → D := WedgeAt.inl ∘ f
  let r : C → D := WedgeAt.inr ∘ g
  have hl : IsOpenEmbedding l := by
    refine ⟨(isClosedEmbedding_inl isClosed_singleton).isEmbedding.comp hf, ?_⟩
    rw [show l = WedgeAt.inl ∘ f from rfl, range_comp, hr]
    exact isOpen_image_inl_of_notMem isOpen_compl_singleton (by simp)
  have hk : IsOpenEmbedding r := by
    refine ⟨(isClosedEmbedding_inr isClosed_singleton).isEmbedding.comp hg, ?_⟩
    rw [show r = WedgeAt.inr ∘ g from rfl, range_comp, hs]
    exact isOpen_image_inr_of_notMem isOpen_compl_singleton (by simp)
  have hfp (b : B) : f b ≠ p := hr.subset (mem_range_self b)
  have hgq (c : C) : g c ≠ q := hs.subset (mem_range_self c)
  have hi : Injective (Sum.elim l r) := by
    rintro (b | c) (b' | c') h
    · exact congrArg Sum.inl (hl.injective h)
    · exact (hfp b (inl_eq_inr_iff.mp h).1).elim
    · exact (hfp b' (inl_eq_inr_iff.mp h.symm).1).elim
    · exact congrArg Sum.inr (hk.injective h)
  refine rigid_of_puncture (p := glue) (hl.sumElim hk hi).isEmbedding ?_
  ext z
  constructor
  · rintro ⟨b | c, rfl⟩
    · change WedgeAt.inl (y₀ := q) (f b) ≠ (glue : D)
      rw [inl_of_ne (hfp b)]
      simp
    · change WedgeAt.inr (x₀ := p) (g c) ≠ (glue : D)
      rw [inr_of_ne (hgq c)]
      simp
  · intro hz
    cases z with
    | glue => exact (hz rfl).elim
    | left x =>
      obtain ⟨b, hb⟩ := hr.symm.subset x.property
      exact ⟨Sum.inl b, (congrArg WedgeAt.inl hb).trans (inl_of_ne x.property)⟩
    | right y =>
      obtain ⟨c, hc⟩ := hs.symm.subset y.property
      exact ⟨Sum.inr c, (congrArg WedgeAt.inr hc).trans (inr_of_ne y.property)⟩

open ClosedPointWedge in
private theorem rigid_wedge {X Y B C : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace B] [TopologicalSpace C] [T1Space X] [T1Space Y]
    [PreconnectedSpace X] [PreconnectedSpace Y] [TotallyDisconnectedSpace B]
    [TotallyDisconnectedSpace C] [RigidSpace (B ⊕ C)]
    [hx : HasClosedPoint X] [hy : HasClosedPoint Y]
    {f : B → X} {g : C → Y} {p : X} {q : Y}
    (hf : IsEmbedding f) (hg : IsEmbedding g)
    (hr : range f = {p}ᶜ) (hs : range g = {q}ᶜ) :
    RigidSpace (ClosedPointWedge X Y) := by
  have htd : IsTotallyDisconnected ({p}ᶜ : Set X) := by
    rw [← hr]; exact hf.isTotallyDisconnected_range.mpr inferInstance
  have hud : IsTotallyDisconnected ({q}ᶜ : Set Y) := by
    rw [← hs]; exact hg.isTotallyDisconnected_range.mpr inferInstance
  apply (Homeomorph.rigidSpace_iff equivWedgeAt).mpr
  rw [eq_of_isTotallyDisconnected_compl
    (isTotallyDisconnected_compl_canonicalBasepoint hx ⟨p, isClosed_singleton, htd⟩) htd,
    eq_of_isTotallyDisconnected_compl
    (isTotallyDisconnected_compl_canonicalBasepoint hy ⟨q, isClosed_singleton, hud⟩) hud]
  exact rigid_wedge_at hf hg hr hs

private theorem fan_witness :
    ∃ (Y : Type) (_ : TopologicalSpace Y), PolishSpace Y ∧ HasDispersionPoint Y ∧
      ¬FixedPointProperty Y ∧ CountableDimensionalSpace Y ∧
      ∃ (C : Type) (_ : TopologicalSpace C) (g : C → Y) (q : Y),
        IsEmbedding g ∧ range g = {q}ᶜ ∧ TotallyDisconnectedSpace C ∧
        RigidSpace C ∧ Dense {y : C | (qclass y).Infinite} := by
  let := upgradeIsCompletelyMetrizable Keep
  have : PolishSpace Z := isClosed_singleton.isOpen_compl.isGδ.polishSpace
  have := polishT
  have := z_nonempty
  have : TotallyDisconnectedSpace Z := totallyDisconnectedSpace_subtype_iff.mpr disp
  obtain ⟨S, P, hs, hr, hd, ht, -⟩ := thin_product crowded_q ℕ
  let i := (Subtype.val : T → E)
  have hi : IsEmbedding i := isEmbedding_val ℕ
  let Y := Pinch.space i S
  have : PolishSpace Y := Pinch.polish i S hi hs
  have : PreconnectedSpace Y := Pinch.connected i S ht hi hd
  have : HasDispersionPoint Y := { exists_point := ⟨_, Pinch.dispersion i S hi⟩ }
  refine ⟨Y, inferInstance, inferInstance, inferInstance,
    Pinch.no_fpp i S ht hd.nonempty no_fixed, ?_, S, inferInstance,
    Pinch.incl i S, Pinch.apex i S, Pinch.embedding_incl i S hi, Pinch.range_incl i S,
    inferInstance, hr, dense_infinite hd ht⟩
  have : CountableDimensionalSpace ℕ := zeroDimensional_countableDimensional
  apply upper_countable (A := ℕ)
  refine ⟨Pinch.apex i S, ?_⟩
  rw [← Pinch.range_incl]
  let e := (Pinch.embedding_incl i S hi).toHomeomorph.symm
  exact ⟨_, (IsEmbedding.subtypeVal.prodMap IsEmbedding.id).comp
    (IsEmbedding.subtypeVal.comp e.isEmbedding)⟩

private theorem add_rigid_fan (h : Seed) :
    PolishProfile1001110000011000001000001000001 := by
  obtain ⟨B, t, hp, ne, td, hn, hw⟩ := h
  obtain ⟨Y, u, py, dy, nf, cy, C, v, g, q, hg, hs, tc, rc, hd⟩ := fan_witness
  have := tree_polish B
  have : SeparableSpace (Tree B) := (tree_polish B).toSecondCountableTopology.to_separableSpace
  have := tree_disp B
  have := td_space B
  have := rigid_space B
  have := rigid_sum B hd
  have : HasClosedPoint (Tree B) := ⟨point (j B), isClosed_singleton⟩
  have : HasClosedPoint Y := ⟨q, isClosed_singleton⟩
  let X := ClosedPointWedge (Tree B) Y
  have : IsCompletelyMetrizableSpace X :=
    ClosedPointWedge.isCompletelyMetrizableSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  have : SeparableSpace X := Solutions.Sweep30F2Toolkit.wedge_separableSpace
  have : HasDispersionPoint X := ClosedPointWedge.hasDispersionPoint_of_t1_t1
  have hm : ¬CountableDimensionalSpace X := fun h ↦ tree_dimension B hn
    (wedge_countableDimensional_iff.mp h).1
  have nh : ¬HomogeneousSpace X := by
    intro h
    have : Subsingleton X := homogeneous_hasDispersionPoint_t1_subsingleton
    exact hm countableDimensional_of_subsingleton
  have hi : IsEmbedding (incl (j B)) :=
    ⟨isInducing_incl IsEmbedding.subtypeVal, incl_injective Subtype.val_injective⟩
  have hr : range (incl (j B)) = {point (j B)}ᶜ := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact incl_ne_point y
    · intro hx
      rcases eq_point_or_incl x with rfl | ⟨y, rfl⟩
      · exact (hx rfl).elim
      · exact mem_range_self y
  refine ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ?_, hasDispersionPoint_hasCountableDispersionSet,
    fun h ↦ nf (wedge_fixedPointProperty_iff.mp h).2, nh, ?_, ?_, ?_,
    rigid_wedge hi hg hr hs, hm, wedge_weaklyInfiniteDimensional_iff.mpr
      ⟨tree_weak B,
        countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional⟩⟩
  · exact ⟨fun _ hk ↦ isTotallyDisconnected_of_isCompact_of_biconnectedSpace hk _ Subset.rfl⟩
  · exact fun h ↦ nh ⟨fun x y ↦ let ⟨e, he, _⟩ := h.out x y; ⟨e, he⟩⟩
  · exact fun _ ↦ nh connected_secondCountable_baire_countableDenseHomogeneous_homogeneous
  · rintro ⟨_, _⟩
    exact nh ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), by simp⟩⟩

/-- TBE-OP-6553 and TBE-OP-6548 have the same answer. -/
public theorem op6553 :
    PolishProfile1001110000011000001000001000001 ↔
      PolishProfile1001110000011000001000000000001 := by
  refine ⟨?_, fun h ↦ add_rigid_fan (seed_of_6548 h)⟩
  rintro ⟨X, t, cm, sep, _, _, hd, _, _, _, _, _, _, _, _, hn, hw⟩
  exact op6559.mp (rigid_fpp (seed_of_space hn))

end

end TopologyByExample.OpenProblems.Resolved.PolishTree
