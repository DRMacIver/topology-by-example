/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import all TopologyByExample.Spaces.CompactHausdorffBatch6Efimov
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.Theorems.DiamondArrays
import TopologyByExample.Theorems.ProductStages

/-!
# A compactum without crowded zero-dimensional closed subsets

Telgársky asks for a nonempty compact Hausdorff space without isolated points in which each nonempty
zero-dimensional closed subset has an isolated point. Under Jensen's diamond principle the connected
version of Fedorchuk's compactum has this property: each infinite closed subset contains a fibre of
the projection to a countable stage, and these fibres are connected and have more than one point. So
zero-dimensional closed subsets are finite. V. V. Fedorchuk (*A compact Hausdorff space all of whose
infinite closed subsets are `n`-dimensional*, Math. USSR Sbornik 25 (1975), 37–57) constructed such
spaces, and J. Hart and K. Kunen (*First countable continua and proper forcing*, arXiv:math/0608035)
have a first countable example under the continuum hypothesis.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Filter Topology TopologicalSpace

open TopologyByExample.ProductStages

namespace TopologyByExample.OpenProblems.Resolved.ConnectedFibres

open ConnectedFedorchuk OrdinalCombinatorics Solutions

/-- The least countable ordinal. -/
noncomputable local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne

/-- The successor of a countable ordinal. -/
noncomputable local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

/-- The part of a stage above a point of an earlier stage. -/
private def above (D : FedorchukData) (lam : StageOrd) (y : StageOrd → unitInterval)
    (α : StageOrd) : Set (StageOrd → unitInterval) :=
  {x | x ∈ XStage D α ∧ Agree lam x y}

private theorem isClosed_above (D : FedorchukData) (lam : StageOrd) (y : StageOrd → unitInterval)
    (α : StageOrd) : IsClosed (above D lam y α) :=
  (isClosed_XStage D α).inter (isClosed_agree lam y)

private theorem above_anti (D : FedorchukData) (lam : StageOrd) (y : StageOrd → unitInterval)
    {β α : StageOrd} (h : β ≤ α) : above D lam y α ⊆ above D lam y β :=
  fun _ hx ↦ ⟨XStage_anti D h hx.1, hx.2⟩

private theorem isPreconnected_base (D : FedorchukData) {lam : StageOrd}
    {y : StageOrd → unitInterval} (hy : y ∈ XStage D lam) :
    IsPreconnected (above D lam y lam) := by
  classical
  have h : above D lam y lam = univ.pi fun ξ ↦ if ξ < lam then {y ξ} else univ := by
    ext x
    refine ⟨fun hx ξ _ ↦ ?_, fun hx ↦ ?_⟩
    · dsimp only
      split_ifs with hξ
      · exact hx.2 ξ hξ
      · trivial
    · have h1 : Agree lam x y := fun ξ hξ ↦ by
        have := hx ξ trivial
        dsimp only at this
        rwa [ite_eq_left hξ] at this
      exact ⟨(satBelow_XStage D lam h1).2 hy, h1⟩
  rw [h]
  refine isPreconnected_univ_pi fun ξ ↦ ?_
  split_ifs
  · exact isPreconnected_singleton
  · exact isPreconnected_univ

private theorem isPreconnected_succ (D : FedorchukData) {lam : StageOrd}
    {y : StageOrd → unitInterval} {γ : StageOrd} (hγ : lam ≤ γ)
    (ih : IsPreconnected (above D lam y γ)) : IsPreconnected (above D lam y (Order.succ γ)) := by
  intro U V hUo hVo hsub hU hV
  by_contra hdisj
  let AU := above D lam y (Order.succ γ) ∩ U
  let AV := above D lam y (Order.succ γ) ∩ V
  have hAUcl : IsClosed AU := by
    have hEq : AU = above D lam y (Order.succ γ) \ V := by
      ext x
      exact ⟨fun ⟨hx, hxU⟩ ↦ ⟨hx, fun hxV ↦ hdisj ⟨x, hx, hxU, hxV⟩⟩,
        fun ⟨hx, hxV⟩ ↦ ⟨hx, (hsub hx).resolve_right hxV⟩⟩
    rw [hEq]
    exact (isClosed_above D _ _ _).sdiff hVo
  have hAVcl : IsClosed AV := by
    have hEq : AV = above D lam y (Order.succ γ) \ U := by
      ext x
      exact ⟨fun ⟨hx, hxV⟩ ↦ ⟨hx, fun hxU ↦ hdisj ⟨x, hx, hxU, hxV⟩⟩,
        fun ⟨hx, hxU⟩ ↦ ⟨hx, (hsub hx).resolve_left hxU⟩⟩
    rw [hEq]
    exact (isClosed_above D _ _ _).sdiff hUo
  let A := proj γ ⁻¹' (proj γ '' AU)
  let B := proj γ ⁻¹' (proj γ '' AV)
  have hAcl : IsClosed A :=
    (hAUcl.isCompact.image (continuous_proj γ)).isClosed.preimage (continuous_proj γ)
  have hBcl : IsClosed B :=
    (hAVcl.isCompact.image (continuous_proj γ)).isClosed.preimage (continuous_proj γ)
  have hAB : ∀ z ∈ above D lam y γ, z ∈ A → z ∉ B := by
    rintro z ⟨hzX, hzy⟩ ⟨x₁, ⟨hx₁X, hx₁U⟩, hx₁z⟩ ⟨x₂, ⟨hx₂X, hx₂V⟩, hx₂z⟩
    obtain ⟨w, ⟨hwX, hwz⟩, hwU, hwV⟩ := isPreconnected_stepFiber D hzX U V hUo hVo
      (fun w ⟨hwX, hwz⟩ ↦ hsub ⟨hwX, agree_trans (agree_mono hγ hwz) hzy⟩)
      ⟨x₁, ⟨hx₁X.1, agree_iff_proj_eq.2 hx₁z⟩, hx₁U⟩
      ⟨x₂, ⟨hx₂X.1, agree_iff_proj_eq.2 hx₂z⟩, hx₂V⟩
    exact hdisj ⟨w, ⟨hwX, agree_trans (agree_mono hγ hwz) hzy⟩, hwU, hwV⟩
  have hcov : ∀ z ∈ above D lam y γ, z ∈ A ∨ z ∈ B := by
    rintro z ⟨hzX, hzy⟩
    obtain ⟨x, hx, hxz⟩ := XStage_surj D (Order.lt_succ γ).le hzX
    have hx' : x ∈ above D lam y (Order.succ γ) := ⟨hx, agree_trans (agree_mono hγ hxz) hzy⟩
    exact (hsub hx').imp (fun h ↦ ⟨x, ⟨hx', h⟩, agree_iff_proj_eq.1 hxz⟩)
      fun h ↦ ⟨x, ⟨hx', h⟩, agree_iff_proj_eq.1 hxz⟩
  obtain ⟨x₁, hx₁, hx₁U⟩ := hU
  obtain ⟨x₂, hx₂, hx₂V⟩ := hV
  have h1 := above_anti D lam y (Order.lt_succ γ).le hx₁
  have h2 := above_anti D lam y (Order.lt_succ γ).le hx₂
  have h1A : x₁ ∈ A := ⟨x₁, ⟨hx₁, hx₁U⟩, rfl⟩
  have h2B : x₂ ∈ B := ⟨x₂, ⟨hx₂, hx₂V⟩, rfl⟩
  obtain ⟨z, hz, hzB, hzA⟩ := ih Bᶜ Aᶜ hBcl.isOpen_compl hAcl.isOpen_compl
    (fun z hz ↦ (hcov z hz).imp (hAB z hz) fun hB hA ↦ hAB z hz hA hB)
    ⟨x₁, h1, hAB x₁ h1 h1A⟩ ⟨x₂, h2, fun hA ↦ hAB x₂ h2 hA h2B⟩
  exact (hcov z hz).elim hzA hzB

private theorem isPreconnected_above (D : FedorchukData) {lam : StageOrd}
    {y : StageOrd → unitInterval} (hy : y ∈ XStage D lam) (α : StageOrd) :
    lam ≤ α → IsPreconnected (above D lam y α) := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro hα
    rcases hα.eq_or_lt with rfl | hlt
    · exact isPreconnected_base D hy
    by_cases hex : ∃ γ, CovBy γ α
    · obtain ⟨γ, hγ⟩ := hex
      have hαeq : α = Order.succ γ :=
        le_antisymm (by by_contra h; exact hγ.2 (Order.lt_succ γ) (not_le.1 h))
          (Order.succ_le_of_lt hγ.lt)
      have hlγ : lam ≤ γ := by
        by_contra h
        exact hγ.2 (not_le.1 h) hlt
      exact hαeq ▸ isPreconnected_succ D hlγ (ih γ hγ.lt hlγ)
    · have hbet (γ) (hγ : γ < α) : ∃ β, γ < β ∧ β < α := by
        by_contra! h
        exact hex ⟨γ, hγ, fun β h1 h2 ↦ not_lt.2 (h β h1) h2⟩
      have hEq : above D lam y α = ⋂ β : Ico lam α, above D lam y β.val := by
        refine Subset.antisymm (subset_iInter fun β ↦ above_anti D lam y β.property.2.le) ?_
        intro x hx
        rw [mem_iInter] at hx
        refine ⟨fun γ hγ ↦ ?_, (hx ⟨lam, le_rfl, hlt⟩).2⟩
        obtain ⟨β, h1, h2⟩ := hbet γ hγ
        exact (hx ⟨max lam β, le_max_left _ _, max_lt hlt h2⟩).1 γ (h1.trans_le (le_max_right _ _))
      rw [hEq]
      have : Nonempty (Ico lam α) := ⟨⟨lam, le_rfl, hlt⟩⟩
      exact isPreconnected_iInter_of_directed
        (fun β₁ β₂ ↦ ⟨⟨max β₁.val β₂.val, β₁.property.1.trans (le_max_left _ _),
          max_lt β₁.property.2 β₂.property.2⟩,
          above_anti D lam y (le_max_left _ _), above_anti D lam y (le_max_right _ _)⟩)
        (fun β ↦ isClosed_above D _ _ _) fun β ↦ ih β.val β.property.2 β.property.1

private theorem isPreconnected_fibre (D : FedorchukData) {lam : StageOrd}
    {y : StageOrd → unitInterval} (hy : y ∈ XStage D lam) :
    IsPreconnected {x : XSet D | Agree lam x.val y} := by
  rw [← IsInducing.subtypeVal.isPreconnected_image]
  have hEq : Subtype.val '' {x : XSet D | Agree lam x.val y} =
      ⋂ β : Ici lam, above D lam y β.val := by
    ext x
    rw [mem_iInter]
    constructor
    · rintro ⟨x, hx, rfl⟩ β
      exact ⟨XSet_subset_XStage D _ x.property, hx⟩
    · intro hx
      refine ⟨⟨x, fun γ ↦ ?_⟩, (hx ⟨lam, self_mem_Ici⟩).2, rfl⟩
      exact (hx ⟨max lam (Order.succ γ), mem_Ici.2 (le_max_left _ _)⟩).1 γ
        ((Order.lt_succ γ).trans_le (le_max_right _ _))
  rw [hEq]
  have : Nonempty (Ici lam) := ⟨⟨lam, self_mem_Ici⟩⟩
  exact isPreconnected_iInter_of_directed
    (fun β₁ β₂ ↦ ⟨⟨max β₁.val β₂.val, mem_Ici.2 ((mem_Ici.1 β₁.property).trans
      (le_max_left _ _))⟩,
      above_anti D lam y (le_max_left _ _), above_anti D lam y (le_max_right _ _)⟩)
    (fun β ↦ isClosed_above D _ _ _) fun β ↦ isPreconnected_above D hy β.val β.property

/-- Infinite closed sets contain nontrivial connected sets. -/
theorem exists_preconnected (h : Diamond) {F : Set (Space h)} (hF : IsClosed F)
    (hinf : F.Infinite) : ∃ P ⊆ F, P.Nontrivial ∧ IsPreconnected P := by
  let D := chosenData h
  obtain ⟨x, hxF, hx⟩ := hinf.exists_accPt_of_subset_isCompact hF.isCompact subset_rfl
  have hx' : x ∈ closure (F \ {x}) := by
    have := accPt_principal_iff_nhdsWithin.1 hx
    exact mem_closure_iff_nhdsWithin_neBot.2 this
  obtain ⟨C, hCF, hCc, hxC⟩ := (countablyTightSpace (h := h)).out _ _ hx'
  have hsepX (c : C) : ∃ ξ : StageOrd, (c.val : XSet D).val ξ ≠ (x : XSet D).val ξ := by
    by_contra! hall
    exact (hCF c.property).2 (Subtype.ext (funext hall))
  choose sepX hsepX using hsepX
  have : Countable C := hCc.to_subtype
  have hCne : C.Nonempty := closure_nonempty_iff.1 ⟨x, hxC⟩
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable (countable_range sepX)
  let C' : Set (XSet D) := C
  obtain ⟨lam, hlam, _, hdec⟩ :=
    D.d.guess_countable_set D.code.toEmbedding false
      (hCc.image (Subtype.val : XSet D → _)) (hCne.image _) μ
  have hdec' : ∀ z ∈ decodeSet D false lam ∩ XStage D lam, ∃ c ∈ C', Agree lam z c.val := by
    intro z hz
    have hz1 := hz.1
    rw [decodeSet, hdec] at hz1
    obtain ⟨_, ⟨c, hc, rfl⟩, hag⟩ := hz1
    exact ⟨c, hc, hag⟩
  have hacc : IsAccBelow lam (decodeSet D false lam ∩ XStage D lam) (x : XSet D).val := by
    intro U hU _ hxU
    obtain ⟨c, hcU, hcC⟩ := mem_closure_iff.1 hxC (Subtype.val ⁻¹' U)
      (hU.preimage (continuous_subtypeVal (p := fun z ↦ z ∈ XSet D))) hxU
    refine ⟨(c : XSet D).val, ⟨hcU, ?_, XSet_subset_XStage D lam (Subtype.property _)⟩,
      fun hag ↦ hsepX ⟨c, hcC⟩ (hag _ ((hμ (mem_range_self _)).trans hlam))⟩
    rw [decodeSet, hdec]
    exact ⟨_, ⟨c, hcC, rfl⟩, agree_refl _ _⟩
  have hxs : (x : XSet D).val ∈ XStage D lam := XSet_subset_XStage D lam (Subtype.property _)
  refine ⟨{z : XSet D | Agree lam z.val (x : XSet D).val}, ?_, ?_, isPreconnected_fibre D hxs⟩
  · exact (fiber_subset_closure_of_decode D hdec' hxs hacc).trans
      (closure_minimal (hCF.trans sdiff_subset) hF)
  · have h1 := two_pow_aleph_one_le_mk_fiber D hxs (by simp [Live, D, chosenData])
    have h2 : (1 : Cardinal.{0}) < 2 ^ Cardinal.aleph 1 :=
      (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_aleph_one).trans (Cardinal.cantor _)
    obtain ⟨a, b, hab⟩ := Cardinal.one_lt_iff_nontrivial.1 (h2.trans_le h1)
    exact ⟨a.val, a.property, b.val, b.property, fun h ↦ hab (Subtype.ext h)⟩

/-- TBE-OP-3448: under Jensen's diamond principle there is a nonempty compact Hausdorff space
without isolated points in which each nonempty zero-dimensional closed subset has an isolated
point. -/
theorem op3448_of_diamond (h : Diamond) :
    PearlTopologyProceedings2.RudinA16CompactCrowdedNoZeroDimCrowdedClosed := by
  refine ⟨Space h, inferInstance, inferInstance, inferInstance, inferInstance, fun x hx ↦ ?_,
    fun F hF hne hdim ↦ ?_⟩
  · have h1 : ({x} : Set (Space h)) = univ :=
      IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x)
    obtain ⟨a, b, hab⟩ := exists_pair_ne (Space h)
    exact hab ((h1.symm ▸ mem_univ a : a ∈ ({x} : Set _)).trans
      (h1.symm ▸ mem_univ b : b ∈ ({x} : Set _)).symm)
  · by_cases hfin : F.Finite
    · have := hfin.to_subtype
      have := hne.to_subtype
      exact ⟨Classical.arbitrary F, isOpen_discrete _⟩
    · obtain ⟨P, hPF, hP, hconn⟩ := exists_preconnected h hF hfin
      obtain ⟨a, ha, b, hb, hab⟩ := hP
      have := TbeOp1242.zeroDimensionalSpace_of_smallInductiveDimLe_zero hdim
      have hpre : IsPreconnected ((↑) ⁻¹' P : Set F) := by
        rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
          inter_eq_right.2 hPF]
        exact hconn
      have := hpre.subsingleton (x := ⟨a, hPF ha⟩) ha (y := ⟨b, hPF hb⟩) hb
      exact (hab (congrArg Subtype.val this)).elim

end TopologyByExample.OpenProblems.Resolved.ConnectedFibres
