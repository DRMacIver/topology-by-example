/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.UpperLocal
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.DimTools.Covering
public import TopologyByExample.OpenProblems.Solutions.TbeOp1242.InvLimitFamily

/-!
# Upper bound for the covering dimension of Charalambous's space

We prove `dim A ≤ 1` for the subspace `A` of `(ℂ, tauJ data univ)` in Charalambous's
construction (M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192
(2006) 67–76, Section 4).

* For a countable `J`, `tauJ data J` is the topology induced by
  `z ↦ (z, (g α z) α∈J)` into `ℂ × (J → ℝ)`, hence metrizable.
* For a finite `J`, the subspace `A` of `(ℂ, tauJ data J)` has `dim ≤ 1`: with `E` and `D` the
  unions of the `E α` and `D α`, `α ∈ J`, the set `Z = (Q0 ∪ E) \ D` carries the euclidean
  topology and is zero-dimensional, and every closed set `F` missing `Z` is zero-dimensional,
  being the union of its closed countable part `F ∩ E ⊆ D` and its open part `F \ E`, which
  carries the euclidean topology and lies in the zero-dimensional set `Q1`. We conclude with
  the criterion for `dim ≤ 1` of the dimension tools.
* The topology of `A` is the supremum (Mathlib's infimum) of the topologies induced by the
  `σ α`, and the theorem on suprema of families of topologies applies.

This replaces the paper's appeal to the author's earlier inverse-limit theorem by the
argument of `InvLimitFamily`; the decomposition used for finite subfamilies follows the paper.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper

variable {ι : Type} {K : ι → Set ℂ} {C : Set ℂ} {a : ι → ℕ → ℕ}

/-! ### Generic lemmas -/

/-- In a perfectly normal space (e.g. a metrizable one) every open set is a countable union of
closed sets. -/
theorem exists_iUnion_isClosed_of_isOpen {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] {U : Set X} (hU : IsOpen U) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = U := by
  obtain ⟨f, hfo, hf⟩ := (PerfectlyNormalSpace.closed_gdelta hU.isClosed_compl).eq_iInter_nat
  refine ⟨fun n ↦ (f n)ᶜ, fun n ↦ (hfo n).isClosed_compl, ?_⟩
  rw [← compl_iInter, ← hf, compl_compl]

/-- A regular Lindelöf perfectly normal space which is the union of a closed zero-dimensional
subspace and an open zero-dimensional subspace is zero-dimensional. -/
theorem zeroDimensionalSpace_of_isClosed_union_isOpen {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] [RegularSpace X] [LindelofSpace X] {F U : Set X}
    (hF : IsClosed F) (hU : IsOpen U) (hcov : F ∪ U = univ) [ZeroDimensionalSpace F]
    [ZeroDimensionalSpace U] : ZeroDimensionalSpace X := by
  obtain ⟨G, hGc, hGU⟩ := exists_iUnion_isClosed_of_isOpen hU
  let H : Option ℕ → Set X := fun o ↦ o.elim F G
  refine zeroDimensionalSpace_of_iUnion_closed_countable H
    (fun o ↦ o.casesOn hF hGc) ?_ fun o ↦ ?_
  · refine eq_univ_of_forall fun x ↦ ?_
    rcases (hcov ▸ mem_univ x : x ∈ F ∪ U) with hx | hx
    · exact mem_iUnion.2 ⟨none, hx⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (hGU ▸ hx : x ∈ ⋃ n, G n)
      exact mem_iUnion.2 ⟨some n, hn⟩
  · cases o with
    | none => exact ‹ZeroDimensionalSpace F›
    | some n => exact zeroDimensionalSpace_of_subset (hGU ▸ subset_iUnion G n : G n ⊆ U)

/-- A topology on `ℂ` induced by an injective map into a metrizable space is metrizable. -/
theorem metrizableSpace_of_eq_induced {t : TopologicalSpace ℂ} {Z : Type*} [TopologicalSpace Z]
    [MetrizableSpace Z] {φ : ℂ → Z} (h : t = TopologicalSpace.induced φ ‹_›)
    (hinj : Injective φ) : @MetrizableSpace ℂ t :=
  (IsEmbedding.mk ⟨h⟩ hinj).metrizableSpace

/-- A subspace of a metrizable `(ℂ, t)` is metrizable. -/
theorem metrizableSpace_subtype_of {t : TopologicalSpace ℂ} (h : @MetrizableSpace ℂ t)
    (Y : Set ℂ) : @MetrizableSpace Y (@instTopologicalSpaceSubtype ℂ (· ∈ Y) t) :=
  inferInstance

/-! ### Metrizability of countable suprema -/

/-- `tauJ data J` is the topology induced by `z ↦ (z, (g α z) α∈J)`. -/
theorem tauJ_eq_induced (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    tauJ data J = TopologicalSpace.induced (fun z ↦ (z, fun α : J ↦ (data α.val).g z))
      (@instTopologicalSpaceProd ℂ (J → ℝ) euclid Pi.topologicalSpace) := by
  unfold instTopologicalSpaceProd Pi.topologicalSpace
  rw [induced_inf, induced_compose, induced_compose, induced_iInf]
  simp only [induced_compose]
  unfold tauJ sigmaTop graphTop
  change euclid ⊓ ⨅ α ∈ J, (euclid ⊓ TopologicalSpace.induced (data α).g _) =
    TopologicalSpace.induced id euclid ⊓
      ⨅ α : J, TopologicalSpace.induced (data α.val).g (inferInstance : TopologicalSpace ℝ)
  rw [induced_id]
  refine le_antisymm (le_inf inf_le_left (le_iInf fun α ↦ ?_))
    (le_inf inf_le_left (le_iInf₂ fun α hα ↦ le_inf inf_le_left ?_))
  · exact inf_le_right.trans ((iInf₂_le α.val α.property).trans inf_le_right)
  · exact inf_le_right.trans (iInf_le (fun β : J ↦ TopologicalSpace.induced (data β.val).g
      (inferInstance : TopologicalSpace ℝ)) ⟨α, hα⟩)

/-- For a countable `J`, `tauJ data J` is metrizable. -/
theorem metrizableSpace_tauJ (data : ∀ α, ThmOneData (K α) C (a α)) {J : Set ι}
    (hJ : J.Countable) : @MetrizableSpace ℂ (tauJ data J) := by
  have := hJ.to_subtype
  exact metrizableSpace_of_eq_induced (tauJ_eq_induced data J) fun z w h ↦ congrArg Prod.fst h

/-! ### Finite suprema -/

/-- **Finite subfamilies.** For a finite `J`, the subspace `A` of `(ℂ, tauJ data J)` has
covering dimension at most `1`. -/
theorem coveringDimLe_one_finite (data : ∀ α, ThmOneData (K α) C (a α)) {J : Set ι}
    (hJ : J.Finite) :
    @OpenProblems.CoveringDimLe 1 {z : ℂ // z ∈ A}
      (@instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data J)) := by
  let _ : TopologicalSpace {z : ℂ // z ∈ A} :=
    @instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data J)
  have hcos : IsCosmicSpace {z : ℂ // z ∈ A} := isCosmicSpace_A data J
  have := hcos.1
  have := hcos.2.1
  have := hereditarilyLindelofSpace_of_isCosmicSpace hcos
  have := perfectlyNormalSpace_of_isCosmicSpace hcos
  have hY : @IsInducing {z : ℂ // z ∈ A} ℂ _ (tauJ data J) Subtype.val :=
    @IsInducing.mk {z : ℂ // z ∈ A} ℂ _ (tauJ data J) Subtype.val rfl
  -- the sets `E` and `D`
  let E : Set ℂ := ⋃ α ∈ J, (data α).E
  let D : Set ℂ := ⋃ α ∈ J, (data α).D
  have hEc : IsClosed E := hJ.isClosed_biUnion fun α _ ↦ (data α).E_compact.isClosed
  have hDc : D.Countable := hJ.countable.biUnion fun α _ ↦ (data α).D_countable
  have hDE : D ⊆ E := biUnion_mono subset_rfl fun α _ ↦ (data α).D_subset_E
  have hnotD : ∀ w ∉ D, ∀ α ∈ J, w ∉ (data α).D := fun w hw α hα hwα ↦
    hw (mem_biUnion hα hwα)
  -- `E` is zero-dimensional
  have hE : ZeroDimensionalSpace E := by
    have := hJ.to_subtype
    refine zeroDimensionalSpace_of_iUnion_closed_countable
      (fun α : J ↦ ((↑) : E → ℂ) ⁻¹' (data α.val).E)
      (fun α ↦ (data α.val).E_compact.isClosed.preimage continuous_subtypeVal) ?_ fun α ↦ ?_
    · refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨α, hα, hx⟩ := mem_iUnion₂.1 x.property
      exact mem_iUnion.2 ⟨⟨α, hα⟩, hx⟩
    · have := (data α.val).E_zeroDim
      exact zeroDimensionalSpace_of_isInducing (t := euclid)
        (IsInducing.subtypeVal.comp IsInducing.subtypeVal) (W := (data α.val).E)
        (fun y ↦ y.property) (fun _ _ ↦ rfl) this
  -- the set `W = (Q0 ∪ E) \ D` is zero-dimensional
  let W : Set ℂ := (Q0 ∪ E) \ D
  have hW : ZeroDimensionalSpace W := by
    have hF1 : ZeroDimensionalSpace (((↑) : W → ℂ) ⁻¹' E) :=
      zeroDimensionalSpace_of_isInducing (t := euclid)
        (IsInducing.subtypeVal.comp IsInducing.subtypeVal) (W := E)
        (fun y ↦ y.property) (fun _ _ ↦ rfl) hE
    have hU1 : ZeroDimensionalSpace ((((↑) : W → ℂ) ⁻¹' E)ᶜ : Set W) := by
      have := zeroDimensionalSpace_Q0
      exact zeroDimensionalSpace_of_isInducing (t := euclid)
        (IsInducing.subtypeVal.comp IsInducing.subtypeVal) (W := Q0)
        (fun y ↦ (y.val.property.1.resolve_right y.property)) (fun _ _ ↦ rfl) this
    exact zeroDimensionalSpace_of_isClosed_union_isOpen
      (hEc.preimage continuous_subtypeVal) (hEc.preimage continuous_subtypeVal).isOpen_compl
      (union_compl_self _)
  let Z : Set {z : ℂ // z ∈ A} := {y | y.val ∈ W}
  have : ZeroDimensionalSpace Z :=
    zeroDimensionalSpace_of_isInducing (isInducing_comp_of hY IsInducing.subtypeVal)
      (W := W) (fun z ↦ z.property)
      (nhds_tauJ_of_forall_notMem data J fun w hw ↦ hnotD w hw.2) hW
  have := completelyNormalSpace_of_isCosmicSpace hcos
  refine coveringDimLe_one_of_closed_disjoint Z fun F hF hFZ ↦ ?_
  have hFZ' : ∀ y : F, y.val.val ∉ W := fun y h ↦ disjoint_left.1 hFZ y.property h
  let e : F → ℂ := fun y ↦ y.val.val
  have he : @IsInducing F ℂ _ (tauJ data J) e := isInducing_comp_of hY IsInducing.subtypeVal
  -- the part of `F` in `E` lies in `D`, hence is countable
  have hFE : ∀ y : F, e y ∈ E → e y ∈ D := fun y hy ↦ by
    by_contra h
    exact hFZ' y ⟨Or.inr hy, h⟩
  have hF1c : (e ⁻¹' E).Countable :=
    (hDc.preimage (Subtype.val_injective.comp Subtype.val_injective)).mono fun y hy ↦ hFE y hy
  have : ZeroDimensionalSpace (e ⁻¹' E) := zeroDimensionalSpace_of_countable_set hF1c
  -- the part of `F` off `E` lies in `Q1 \ D`
  have : ZeroDimensionalSpace ((e ⁻¹' E)ᶜ : Set F) := by
    have := zeroDimensionalSpace_Q1
    have hsub : ZeroDimensionalSpace (Q1 \ D : Set ℂ) := zeroDimensionalSpace_of_subset sdiff_subset
    refine zeroDimensionalSpace_of_isInducing (isInducing_comp_of he IsInducing.subtypeVal)
      (W := Q1 \ D) (fun y ↦ ?_) (nhds_tauJ_of_forall_notMem data J fun w hw ↦ hnotD w hw.2)
      hsub
    have hyE : e y.val ∉ E := y.property
    refine ⟨⟨y.val.val.property, fun hQ0 ↦ ?_⟩, fun hD ↦ hyE (hDE hD)⟩
    exact hFZ' y.val ⟨Or.inl hQ0, fun hD ↦ hyE (hDE hD)⟩
  have hF1 : IsClosed (e ⁻¹' E) := isClosed_preimage_of_le (tauJ_le data J) he hEc
  exact zeroDimensionalSpace_of_isClosed_union_isOpen hF1 hF1.isOpen_compl (union_compl_self _)

/-! ### The whole family -/

/-- The topologies induced on `A` by a subfamily of the `σ α` have the subspace topology of the
corresponding `tauJ` as their supremum. -/
theorem iInf_induced_sigmaTop (data : ∀ α, ThmOneData (K α) C (a α)) (p : ι → Prop)
    (hp : ∃ α, p α) :
    (⨅ α, ⨅ (_ : p α), TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ)
      (sigmaTop data α)) =
      TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data {α | p α}) := by
  simp only [← induced_iInf]
  congr 1
  obtain ⟨α₀, hα₀⟩ := hp
  refine (inf_eq_right.2 ?_).symm
  exact (iInf₂_le α₀ hα₀).trans inf_le_left

/-- **U3.** Charalambous's space `A` (with the topology `tauJ data univ`) has covering
dimension at most `1`. -/
theorem coveringDimLe_one [Nonempty ι] (data : ∀ α, ThmOneData (K α) Cgrid (a α)) :
    @OpenProblems.CoveringDimLe 1 {z : ℂ // z ∈ A}
      (@instTopologicalSpaceSubtype ℂ (· ∈ A) (tauJ data univ)) := by
  let σ : ι → TopologicalSpace {z : ℂ // z ∈ A} := fun α ↦
    TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (sigmaTop data α)
  have huniv : (⨅ α, σ α) =
      TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data univ) := by
    obtain ⟨α₀⟩ := ‹Nonempty ι›
    have h := iInf_induced_sigmaTop data (fun _ ↦ True) ⟨α₀, trivial⟩
    simp only [iInf_true, ofPred_true] at h
    exact h
  have h := coveringDimLe_one_iInf_family σ (fun s hs ↦ ?_) (fun S hS hSne ↦ ?_) ?_
  · rw [huniv] at h
    exact h
  · have heq : (⨅ α ∈ s, σ α) =
        TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data (s : Set ι)) :=
      iInf_induced_sigmaTop data (· ∈ s) hs
    rw [heq]
    exact ⟨metrizableSpace_subtype_of (metrizableSpace_tauJ data s.countable_toSet) A,
      coveringDimLe_one_finite data s.finite_toSet⟩
  · have heq : (⨅ α ∈ S, σ α) =
        TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data S) :=
      iInf_induced_sigmaTop data (· ∈ S) hSne
    rw [heq]
    exact @PerfectlyNormalSpace.toNormalSpace _ _ (@perfectlyNormalSpace_of_isCosmicSpace _
      (TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data S))
      (isCosmicSpace_A data S))
  · rw [huniv]
    exact @hereditarilyLindelofSpace_of_isCosmicSpace _
      (TopologicalSpace.induced ((↑) : {z : ℂ // z ∈ A} → ℂ) (tauJ data univ))
      (isCosmicSpace_A data univ)

end TopologyByExample.OpenProblems.Solutions.TbeOp1242.Upper
