/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CombFort
public import TopologyByExample.Spaces.LeafBundle016
public import TopologyByExample.Spaces.RigidTreeAttachment
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.RigidTreeRefinement
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.LeafBundle031
public import TopologyByExample.Theorems.SeparationMore

/-!
# Comb Fort space with rigid tree branches

Replacing every isolated point of the first comb Fort space `CombFort TallFamily.nat.lift` by a
clopen copy of the countable meagre anticompact zero-dimensional space `RigidTreeLayer.X` yields a
Lindelöf, completely normal, non-perfectly-normal, non-ccc, countably tight, anticompact,
zero-dimensional, meagre space of cardinality `𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.CombFortRigid

/-- Base ground set of the first comb Fort space (`|X₁| = 𝔠`). -/
abbrev X₁ : Type := ℕ → Bool

/-- The tall family of the first comb Fort space. -/
abbrev TF : TallFamily X₁ := TallFamily.nat.lift

/-- The countable rigid tree layer attached at each isolated point. -/
abbrev H : Type := RigidTreeLayer.X

/-- Underlying type of the comb Fort space with rigid tree branches: `none` is the apex and
`some (x, y)` is point `y ∈ H` in the copy attached at `x ∈ X₁`. -/
abbrev Space : Type := Option (X₁ × H)

/-- The apex point. -/
def apex : Space := none

/-- Inclusion of the `x`-th branch copy of `H`. -/
def branch (x : X₁) (y : H) : Space := some (x, y)

/-- Topology on `Space`: each branch `{x} × H` is open with the topology of `H`, and a set
containing `none` is open iff it omits at most a `TF`-small set of full branches. -/
instance instTopologicalSpace : TopologicalSpace Space where
  IsOpen U :=
    (∀ x : X₁, IsOpen (branch x ⁻¹' U)) ∧
      (none ∈ U → TF.small {x : X₁ | ∃ y : H, branch x y ∉ U})
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦
    TF.small_mono (fun _ ⟨_, h⟩ ↦ (h trivial).elim) (TF.small_single (fun _ ↦ false))⟩
  isOpen_inter U V hU hV := ⟨fun x ↦ (hU.1 x).inter (hV.1 x), fun h ↦ by
    have hsub : {x : X₁ | ∃ y : H, branch x y ∉ U ∩ V} ⊆
        {x : X₁ | ∃ y : H, branch x y ∉ U} ∪ {x : X₁ | ∃ y : H, branch x y ∉ V} := by
      rintro x ⟨y, hy⟩
      by_cases h1 : branch x y ∈ U
      · exact Or.inr ⟨y, fun h2 ↦ hy ⟨h1, h2⟩⟩
      · exact Or.inl ⟨y, h1⟩
    exact TF.small_mono hsub (TF.small_union (hU.2 h.1) (hV.2 h.2))⟩
  isOpen_sUnion S hS := ⟨fun x ↦ by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1 x, fun h ↦ by
    obtain ⟨U, hUS, hnoneU⟩ := mem_sUnion.mp h
    have hsub : {x : X₁ | ∃ y : H, branch x y ∉ ⋃₀ S} ⊆ {x : X₁ | ∃ y : H, branch x y ∉ U} :=
      fun _ ⟨y, hy⟩ ↦ ⟨y, fun hyU ↦ hy (mem_sUnion.mpr ⟨U, hUS, hyU⟩)⟩
    exact TF.small_mono hsub ((hS U hUS).2 hnoneU)⟩

theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ (∀ x : X₁, IsOpen (branch x ⁻¹' U)) ∧
      (none ∈ U → TF.small {x : X₁ | ∃ y : H, branch x y ∉ U}) := Iff.rfl

instance : Nonempty Space := ⟨apex⟩

private theorem branch_injective (x : X₁) : Function.Injective (branch x) :=
  fun _ _ h ↦ congrArg Prod.snd (Option.some.inj h)

private theorem isClopen_branch_image (x : X₁) {C : Set H} (hC : IsClopen C) :
    IsClopen (branch x '' C) := by
  constructor
  · rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨fun x' ↦ ?_, fun _ ↦ ?_⟩
    · by_cases hx : x' = x
      · subst hx
        have heq : branch x' ⁻¹' (branch x' '' C)ᶜ = Cᶜ := by
          rw [preimage_compl, preimage_image_eq C (branch_injective x')]
        rw [heq]; exact hC.isClosed.isOpen_compl
      · have heq : branch x' ⁻¹' (branch x '' C)ᶜ = Set.univ :=
          eq_univ_of_forall fun y ⟨_, _, hEq⟩ ↦ hx (congrArg Prod.fst (Option.some.inj hEq)).symm
        rw [heq]; exact isOpen_univ
    · refine TF.small_mono ?_ (TF.small_single x)
      rintro x' ⟨y, hy⟩
      simp only [mem_compl_iff, not_not, mem_image] at hy
      obtain ⟨z, _, hEq⟩ := hy
      exact (congrArg Prod.fst (Option.some.inj hEq)).symm
  · rw [isOpen_iff]
    refine ⟨fun x' ↦ ?_, fun ⟨_, _, hEq⟩ ↦ by cases hEq⟩
    by_cases hx : x' = x
    · subst hx
      rw [preimage_image_eq C (branch_injective x')]
      exact hC.isOpen
    · have heq : branch x' ⁻¹' (branch x '' C) = ∅ := by
        ext y
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        intro z _ hEq
        exact hx (congrArg Prod.fst (Option.some.inj hEq)).symm
      rw [heq]; exact isOpen_empty

private theorem isClopen_apex_nhd {S : Set X₁} (hS : TF.small S) :
    IsClopen ({none} ∪ {p : Space | ∃ x ∉ S, ∃ y : H, p = branch x y}) := by
  classical
  let W : Set Space := {none} ∪ {p : Space | ∃ x ∉ S, ∃ y : H, p = branch x y}
  have hpre : ∀ x : X₁, branch x ⁻¹' W = if x ∈ S then ∅ else Set.univ := fun x ↦ by
    ext y
    simp only [W, mem_preimage, mem_union, mem_singleton_iff, mem_ofPred_eq]
    split_ifs with hx
    · simp only [mem_empty_iff_false, iff_false, not_or, not_exists]
      refine ⟨by simp [branch], fun x' ⟨hx', y', hEq⟩ ↦ ?_⟩
      have hxx' : x = x' := congrArg Prod.fst (Option.some.inj hEq)
      exact hx' (hxx' ▸ hx)
    · simp only [mem_univ, iff_true]
      exact Or.inr ⟨x, hx, y, rfl⟩
  constructor
  · rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨fun x ↦ ?_, fun h ↦ (h (Or.inl rfl)).elim⟩
    rw [preimage_compl, hpre x]
    split_ifs <;> simp
  · rw [isOpen_iff]
    refine ⟨fun x ↦ ?_, fun _ ↦ ?_⟩
    · rw [hpre x]
      split_ifs <;> [exact isOpen_empty; exact isOpen_univ]
    · refine TF.small_mono ?_ hS
      rintro x ⟨y, hy⟩
      by_contra hx
      exact hy (Or.inr ⟨x, hx, y, rfl⟩)

theorem isOpenEmbedding_branch (x : X₁) : IsOpenEmbedding (branch x) := by
  refine { toIsInducing := ⟨TopologicalSpace.ext_iff.mpr ?_⟩, injective := branch_injective x,
           isOpen_range := ?_ }
  · intro U
    simp only [isOpen_induced_iff]
    constructor
    · intro hUo
      refine ⟨branch x '' U, ?_, preimage_image_eq U (branch_injective x)⟩
      rw [isOpen_iff]
      refine ⟨fun x' ↦ ?_, fun ⟨_, _, hEq⟩ ↦ by cases hEq⟩
      by_cases hx : x' = x
      · subst hx; rwa [preimage_image_eq U (branch_injective x')]
      · have heq : branch x' ⁻¹' (branch x '' U) = ∅ := by
          ext y
          simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro z _ hEq
          exact hx (congrArg Prod.fst (Option.some.inj hEq)).symm
        rw [heq]; exact isOpen_empty
    · rintro ⟨V, hVo, rfl⟩
      exact hVo.1 x
  · rw [← image_univ]
    exact (isClopen_branch_image x isClopen_univ).isOpen

instance : T2Space Space := by
  constructor
  intro p q hpq
  cases p with
  | none =>
    cases q with
    | none => exact (hpq rfl).elim
    | some q =>
      rcases q with ⟨x, y⟩
      have hcl := isClopen_branch_image x isClopen_univ
      refine ⟨(branch x '' Set.univ)ᶜ, branch x '' Set.univ, hcl.isClosed.isOpen_compl, hcl.isOpen,
        (by rintro ⟨_, _, hEq⟩; cases hEq), ⟨y, trivial, rfl⟩, disjoint_compl_left⟩
  | some p =>
    rcases p with ⟨x₁, y₁⟩
    cases q with
    | none =>
      have hcl := isClopen_branch_image x₁ isClopen_univ
      refine ⟨branch x₁ '' Set.univ, (branch x₁ '' Set.univ)ᶜ, hcl.isOpen,
        hcl.isClosed.isOpen_compl, ⟨y₁, trivial, rfl⟩, (by rintro ⟨_, _, hEq⟩; cases hEq),
        disjoint_compl_right⟩
    | some q =>
      rcases q with ⟨x₂, y₂⟩
      by_cases hx : x₁ = x₂
      · subst hx
        have hy : y₁ ≠ y₂ := fun h ↦ hpq (by rw [h])
        obtain ⟨U, V, hUo, hVo, h1, h2, hUV⟩ := t2_separation hy
        refine ⟨branch x₁ '' U, branch x₁ '' V, (isOpenEmbedding_branch x₁).isOpenMap U hUo,
          (isOpenEmbedding_branch x₁).isOpenMap V hVo, ⟨y₁, h1, rfl⟩, ⟨y₂, h2, rfl⟩,
          disjoint_left.mpr ?_⟩
        rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hba⟩
        exact disjoint_left.mp hUV ha ((branch_injective x₁ hba) ▸ hb)
      · have hcl1 := isClopen_branch_image x₁ isClopen_univ
        have hcl2 := isClopen_branch_image x₂ isClopen_univ
        refine ⟨branch x₁ '' Set.univ, branch x₂ '' Set.univ, hcl1.isOpen, hcl2.isOpen,
          ⟨y₁, trivial, rfl⟩, ⟨y₂, trivial, rfl⟩, disjoint_left.mpr ?_⟩
        rintro _ ⟨a, _, rfl⟩ ⟨b, _, hba⟩
        exact hx (congrArg Prod.fst (Option.some.inj hba)).symm

theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun (U : Set Space) (h : IsClopen U) ↦ h.isOpen) ?_
  intro p U hpU hUo
  cases p with
  | none =>
    let S := {x : X₁ | ∃ y : H, branch x y ∉ U}
    have hS : TF.small S := hUo.2 hpU
    refine ⟨{none} ∪ {q : Space | ∃ x ∉ S, ∃ y : H, q = branch x y}, isClopen_apex_nhd hS,
      Or.inl rfl, ?_⟩
    rintro q (rfl | ⟨x, hx, y, rfl⟩)
    · exact hpU
    · by_contra hnot; exact hx ⟨y, hnot⟩
  | some q =>
    rcases q with ⟨x, y⟩
    have hzd := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
      (inferInstance : ZeroDimensionalSpace H)
    obtain ⟨C, hCcl, hyC, hCU⟩ := hzd.exists_subset_of_mem_open (show y ∈ branch x ⁻¹' U from hpU)
      (hUo.1 x)
    exact ⟨branch x '' C, isClopen_branch_image x hCcl, ⟨y, hyC, rfl⟩,
      image_subset_iff.mpr hCU⟩

theorem lindelofSpace : LindelofSpace Space := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U hUo hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ none))
  let S := {x : X₁ | ∃ y : H, branch x y ∉ U i₀}
  have hScnt : S.Countable := TF.small_count ((hUo i₀).2 hi₀)
  have hcompl_cnt : (U i₀)ᶜ.Countable := by
    have hsub : (U i₀)ᶜ ⊆ (fun p : X₁ × H ↦ some p) '' (S ×ˢ (Set.univ : Set H)) := by
      intro z hz
      cases z with
      | none => exact (hz hi₀).elim
      | some p => exact ⟨p, ⟨⟨p.2, hz⟩, trivial⟩, rfl⟩
    exact ((hScnt.prod (Set.to_countable Set.univ)).image _).mono hsub
  obtain ⟨J, hJ, hJcov⟩ := hcompl_cnt.isLindelof.elim_countable_subcover U hUo
    (fun z _ ↦ hcov (mem_univ z))
  refine ⟨insert i₀ J, hJ.insert i₀, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i₀
  · exact mem_iUnion₂.mpr ⟨i₀, mem_insert _ _, hz⟩
  · obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp (hJcov hz)
    exact mem_iUnion₂.mpr ⟨j, mem_insert_of_mem _ hj, hzj⟩

theorem completelyNormalSpace : CompletelyNormalSpace Space := by
  classical
  have hHcn : CompletelyNormalSpace H := by
    rw [completelyNormalSpace_iff_forall_normalSpace]
    intro S
    have : LindelofSpace S := ⟨(Set.to_countable Set.univ).isLindelof⟩
    have : RegularSpace H := inferInstance
    have : ParacompactSpace S := paracompactSpace_of_regularSpace_of_lindelofSpace
    exact inferInstance
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.mp ?_⟩
  -- Helper: separate `A ∩ branch x '' univ` and `B ∩ branch x '' univ` inside branch `x`.
  have hbranch_sep : ∀ x : X₁, ∃ U V : Set H, IsOpen U ∧ IsOpen V ∧
      branch x ⁻¹' A ⊆ U ∧ branch x ⁻¹' B ⊆ V ∧ Disjoint U V := fun x ↦ by
    have h1 : Disjoint (closure (branch x ⁻¹' A)) (branch x ⁻¹' B) :=
      disjoint_left.mpr fun y hyA hyB ↦
        disjoint_left.mp hAB
          ((isOpenEmbedding_branch x).continuous.closure_preimage_subset A hyA) hyB
    have h2 : Disjoint (branch x ⁻¹' A) (closure (branch x ⁻¹' B)) :=
      disjoint_left.mpr fun y hyA hyB ↦
        disjoint_left.mp hBA hyA
          ((isOpenEmbedding_branch x).continuous.closure_preimage_subset B hyB)
    exact separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal h1 h2)
  choose Ub Vb hUbo hVbo hAUb hBVb hUVb using hbranch_sep
  by_cases hnoneA : none ∈ A
  · have hnone_nclB : none ∉ closure B := fun h ↦ disjoint_left.mp hBA hnoneA h
    let S := {x : X₁ | ∃ y : H, branch x y ∉ (closure B)ᶜ}
    have hS : TF.small S := (isOpen_iff.mp isClosed_closure.isOpen_compl).2 hnone_nclB
    let U : Set Space := ({none} ∪ {p | ∃ x ∉ S, ∃ y : H, p = branch x y}) ∪
      ⋃ x ∈ S, branch x '' Ub x
    let V : Set Space := ⋃ x ∈ S, branch x '' Vb x
    have hUo : IsOpen U :=
      (isClopen_apex_nhd hS).isOpen.union
        (isOpen_biUnion fun x _ ↦ (isOpenEmbedding_branch x).isOpenMap _ (hUbo x))
    have hVo : IsOpen V :=
      isOpen_biUnion fun x _ ↦ (isOpenEmbedding_branch x).isOpenMap _ (hVbo x)
    refine ⟨U, V, hUo, hVo, ?_, ?_, disjoint_left.mpr ?_⟩
    · intro p hpA
      cases p with
      | none => exact Or.inl (Or.inl rfl)
      | some q =>
        rcases q with ⟨x, y⟩
        by_cases hxS : x ∈ S
        · exact Or.inr (mem_iUnion₂.mpr ⟨x, hxS, y, hAUb x hpA, rfl⟩)
        · exact Or.inl (Or.inr ⟨x, hxS, y, rfl⟩)
    · intro p hpB
      cases p with
      | none => exact (hnone_nclB (subset_closure hpB)).elim
      | some q =>
        rcases q with ⟨x, y⟩
        have hxS : x ∈ S := ⟨y, fun h ↦ h (subset_closure hpB)⟩
        exact mem_iUnion₂.mpr ⟨x, hxS, y, hBVb x hpB, rfl⟩
    · intro p hpU hpV
      obtain ⟨x, hxS, ⟨y, hyV, rfl⟩⟩ := mem_iUnion₂.mp hpV
      rcases hpU with (hnone | ⟨x', hx'S, y', hEq⟩) | hpU2
      · cases hnone
      · have hxx' : x = x' := congrArg Prod.fst (Option.some.inj hEq)
        exact hx'S (hxx' ▸ hxS)
      · obtain ⟨x', _, ⟨y', hy'U, hEq⟩⟩ := mem_iUnion₂.mp hpU2
        have hxx' : x' = x := congrArg Prod.fst (Option.some.inj hEq)
        subst hxx'
        have hyy' : y' = y := branch_injective x' hEq
        exact disjoint_left.mp (hUVb x') (hyy' ▸ hy'U) hyV
  · by_cases hnoneB : none ∈ B
    · have hnone_nclA : none ∉ closure A := fun h ↦ disjoint_left.mp hAB h hnoneB
      let S := {x : X₁ | ∃ y : H, branch x y ∉ (closure A)ᶜ}
      have hS : TF.small S := (isOpen_iff.mp isClosed_closure.isOpen_compl).2 hnone_nclA
      let U : Set Space := ⋃ x ∈ S, branch x '' Ub x
      let V : Set Space := ({none} ∪ {p | ∃ x ∉ S, ∃ y : H, p = branch x y}) ∪
        ⋃ x ∈ S, branch x '' Vb x
      have hUo : IsOpen U :=
        isOpen_biUnion fun x _ ↦ (isOpenEmbedding_branch x).isOpenMap _ (hUbo x)
      have hVo : IsOpen V :=
        (isClopen_apex_nhd hS).isOpen.union
          (isOpen_biUnion fun x _ ↦ (isOpenEmbedding_branch x).isOpenMap _ (hVbo x))
      refine ⟨U, V, hUo, hVo, ?_, ?_, disjoint_left.mpr ?_⟩
      · intro p hpA
        cases p with
        | none => exact (hnoneA hpA).elim
        | some q =>
          rcases q with ⟨x, y⟩
          have hxS : x ∈ S := ⟨y, fun h ↦ h (subset_closure hpA)⟩
          exact mem_iUnion₂.mpr ⟨x, hxS, y, hAUb x hpA, rfl⟩
      · intro p hpB
        cases p with
        | none => exact Or.inl (Or.inl rfl)
        | some q =>
          rcases q with ⟨x, y⟩
          by_cases hxS : x ∈ S
          · exact Or.inr (mem_iUnion₂.mpr ⟨x, hxS, y, hBVb x hpB, rfl⟩)
          · exact Or.inl (Or.inr ⟨x, hxS, y, rfl⟩)
      · intro p hpU hpV
        obtain ⟨x, hxS, ⟨y, hyU, rfl⟩⟩ := mem_iUnion₂.mp hpU
        rcases hpV with (hnone | ⟨x', hx'S, y', hEq⟩) | hpV2
        · cases hnone
        · have hxx' : x = x' := congrArg Prod.fst (Option.some.inj hEq)
          exact hx'S (hxx' ▸ hxS)
        · obtain ⟨x', _, ⟨y', hy'V, hEq⟩⟩ := mem_iUnion₂.mp hpV2
          have hxx' : x' = x := congrArg Prod.fst (Option.some.inj hEq)
          subst hxx'
          have hyy' : y' = y := branch_injective x' hEq
          exact disjoint_left.mp (hUVb x') hyU (hyy' ▸ hy'V)
    · refine ⟨⋃ x : X₁, branch x '' Ub x, ⋃ x : X₁, branch x '' Vb x,
        isOpen_iUnion fun x ↦ (isOpenEmbedding_branch x).isOpenMap _ (hUbo x),
        isOpen_iUnion fun x ↦ (isOpenEmbedding_branch x).isOpenMap _ (hVbo x),
        ?_, ?_, disjoint_left.mpr ?_⟩
      · intro p hpA
        cases p with
        | none => exact (hnoneA hpA).elim
        | some q => exact mem_iUnion.mpr ⟨q.1, q.2, hAUb q.1 hpA, rfl⟩
      · intro p hpB
        cases p with
        | none => exact (hnoneB hpB).elim
        | some q => exact mem_iUnion.mpr ⟨q.1, q.2, hBVb q.1 hpB, rfl⟩
      · intro p hpU hpV
        obtain ⟨x, ⟨y, hyU, rfl⟩⟩ := mem_iUnion.mp hpU
        obtain ⟨x', ⟨y', hy'V, hEq⟩⟩ := mem_iUnion.mp hpV
        have hxx' : x' = x := congrArg Prod.fst (Option.some.inj hEq)
        subst hxx'
        exact disjoint_left.mp (hUVb x') hyU ((branch_injective x' hEq) ▸ hy'V)

private theorem uncountable_X₁ : Uncountable X₁ := by
  apply aleph0_lt_mk_iff.mp
  rw [mk_arrow, mk_bool, mk_nat, lift_id, lift_id]
  exact aleph0_lt_continuum

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace Space := by
  intro hpn
  have hg : IsGδ ({none} : Set Space) := isClosed_singleton.isGδ
  rw [isGδ_iff_eq_iInter_nat] at hg
  obtain ⟨U, hUo, hEq⟩ := hg
  have hcnt : (⋃ n : ℕ, {x : X₁ | ∃ y : H, branch x y ∉ U n}).Countable :=
    countable_iUnion fun n ↦ TF.small_count ((hUo n).2 (by
      have : (none : Space) ∈ ⋂ k, U k := hEq ▸ rfl
      exact mem_iInter.mp this n))
  have : Uncountable X₁ := uncountable_X₁
  have hex : ∃ x : X₁, x ∉ ⋃ n, {x : X₁ | ∃ y : H, branch x y ∉ U n} := by
    by_contra hall; push Not at hall
    exact not_countable_univ (α := X₁) (hcnt.mono fun x _ ↦ hall x)
  obtain ⟨x, hx⟩ := hex
  have hmem : branch x (Classical.arbitrary H) ∈ ⋂ n, U n := by
    refine mem_iInter.mpr fun n ↦ ?_
    by_contra hnot
    exact hx (mem_iUnion.mpr ⟨n, Classical.arbitrary H, hnot⟩)
  rw [← hEq] at hmem
  cases hmem

theorem not_ccc :
    ¬(∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let f : X₁ → Set Space := fun x ↦ branch x '' (Set.univ : Set H)
  have hfinj : Function.Injective f := fun x₁ x₂ hEq ↦ by
    have hmem : branch x₁ (Classical.arbitrary H) ∈ f x₂ :=
      hEq ▸ ⟨Classical.arbitrary H, trivial, rfl⟩
    obtain ⟨_, _, h⟩ := hmem
    exact (congrArg Prod.fst (Option.some.inj h)).symm
  have hcnt : (range f).Countable := hccc (range f)
    (by
      rintro _ ⟨x, rfl⟩
      exact ⟨(isClopen_branch_image x isClopen_univ).isOpen,
        branch x (Classical.arbitrary H), Classical.arbitrary H, trivial, rfl⟩)
    (by
      rintro _ ⟨x₁, rfl⟩ _ ⟨x₂, rfl⟩ hne
      have hx : x₁ ≠ x₂ := fun h ↦ hne (by rw [h])
      refine disjoint_left.mpr ?_
      rintro _ ⟨a, _, rfl⟩ ⟨b, _, hEq⟩
      exact hx (congrArg Prod.fst (Option.some.inj hEq)).symm)
  have : Countable (range f) := hcnt.to_subtype
  have : Countable X₁ :=
    Function.Injective.countable (f := fun x : X₁ ↦ (⟨f x, mem_range_self x⟩ : range f))
      (fun _ _ h ↦ hfinj (congrArg Subtype.val h))
  have : Uncountable X₁ := uncountable_X₁
  exact not_countable_univ (α := X₁) (Set.to_countable Set.univ)

theorem countablyTightSpace : CountablyTightSpace Space := by
  refine ⟨fun A p hp ↦ ?_⟩
  by_cases hpA : p ∈ A
  · exact ⟨{p}, singleton_subset_iff.mpr hpA, countable_singleton p, subset_closure rfl⟩
  cases p with
  | some q =>
    rcases q with ⟨x, y⟩
    let C := A ∩ (branch x '' Set.univ)
    have hCcnt : C.Countable :=
      ((Set.to_countable Set.univ).image (branch x)).mono inter_subset_right
    refine ⟨C, inter_subset_left, hCcnt, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hqU
    obtain ⟨z, ⟨hzU, hzB⟩, hzA⟩ := mem_closure_iff.mp hp
      (U ∩ branch x '' Set.univ) (hUo.inter (isClopen_branch_image x isClopen_univ).isOpen)
      ⟨hqU, y, trivial, rfl⟩
    exact ⟨z, hzU, hzA, hzB⟩
  | none =>
    let S := {x : X₁ | ∃ y : H, branch x y ∈ A}
    have hnS : ¬TF.small S := by
      intro hS
      have hcl := isClopen_apex_nhd hS
      obtain ⟨z, hzW, hzA⟩ := mem_closure_iff.mp hp _ hcl.isOpen (Or.inl rfl)
      rcases hzW with rfl | ⟨x, hxS, y, rfl⟩
      · exact hpA hzA
      · exact hxS ⟨y, hzA⟩
    obtain ⟨t, htS, htcnt, hnt⟩ := TF.exists_countable_not_small hnS
    choose y hy using fun x : t ↦ htS x.property
    let C : Set Space := range fun x : t ↦ branch x.val (y x)
    have : Countable t := htcnt.to_subtype
    refine ⟨C, ?_, countable_range _, ?_⟩
    · rintro _ ⟨x, rfl⟩; exact hy x
    · rw [mem_closure_iff]
      intro U hUo hnoneU
      by_contra hdisj
      rw [not_nonempty_iff_eq_empty] at hdisj
      apply hnt
      refine TF.small_mono ?_ (hUo.2 hnoneU)
      intro x hxt
      refine ⟨y ⟨x, hxt⟩, fun hU ↦ ?_⟩
      exact Set.eq_empty_iff_forall_notMem.mp hdisj (branch x (y ⟨x, hxt⟩))
        ⟨hU, mem_range_self (⟨x, hxt⟩ : t)⟩

/-- Continuous projection onto the first comb Fort space. -/
def proj : Space → CombFort TF
  | none => CombFort.p
  | some (x, _) => CombFort.pt x

private theorem continuous_proj : Continuous proj := by
  refine continuous_def.mpr fun U hUo ↦ ?_
  rw [isOpen_iff]
  refine ⟨fun x ↦ ?_, fun hnone ↦ ?_⟩
  · by_cases hx : CombFort.pt (H := TF) x ∈ U
    · have heq : branch x ⁻¹' (proj ⁻¹' U) = Set.univ :=
        eq_univ_of_forall fun _ ↦ hx
      rw [heq]; exact isOpen_univ
    · have heq : branch x ⁻¹' (proj ⁻¹' U) = ∅ := by
        ext y; simp [branch, proj, hx]
      rw [heq]; exact isOpen_empty
  · refine TF.small_mono ?_ (hUo hnone)
    rintro x ⟨_, hx⟩
    exact hx

theorem anticompactSpace : AnticompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  have hfin : (proj '' K).Finite :=
    AnticompactSpace.finite_of_isCompact _ (hK.image continuous_proj)
  let S : Set X₁ := {x : X₁ | CombFort.pt (H := TF) x ∈ proj '' K}
  have hSfin : S.Finite :=
    hfin.preimage fun a _ b _ h ↦ Option.some.inj h
  have hslice_fin : ∀ x : X₁, (K ∩ branch x '' Set.univ).Finite := fun x ↦ by
    have hKc : IsCompact (K ∩ branch x '' Set.univ) :=
      hK.inter_right (isClopen_branch_image x isClopen_univ).isClosed
    have hpre : IsCompact (branch x ⁻¹' (K ∩ branch x '' Set.univ)) :=
      (isOpenEmbedding_branch x).isInducing.isCompact_preimage' hKc (by
        intro z hz; obtain ⟨y, _, rfl⟩ := hz.2; exact ⟨y, rfl⟩)
    have hf : (branch x ⁻¹' (K ∩ branch x '' Set.univ)).Finite :=
      AnticompactSpace.finite_of_isCompact _ hpre
    refine (hf.image (branch x)).subset ?_
    rintro p ⟨hpK, ⟨y, _, rfl⟩⟩
    exact ⟨y, ⟨hpK, y, trivial, rfl⟩, rfl⟩
  refine ((hSfin.biUnion fun x _ ↦ hslice_fin x).insert none).subset fun p hpK ↦ ?_
  cases p with
  | none => exact Or.inl rfl
  | some q =>
    rcases q with ⟨x, y⟩
    exact Or.inr (mem_biUnion (show x ∈ S from ⟨some (x, y), hpK, rfl⟩)
      ⟨hpK, y, trivial, rfl⟩)

private theorem not_isOpen_singleton_H (y : H) : ¬IsOpen ({y} : Set H) := by
  intro ho
  have hmeag : IsMeagre ({y} : Set H) := RigidTreeLayer.meagre.mono (subset_univ _)
  rw [isMeagre_iff_countable_union_isNowhereDense] at hmeag
  obtain ⟨S, hSnwd, hScnt, hsub⟩ := hmeag
  obtain ⟨F, hFS, hyF⟩ := mem_sUnion.mp (hsub rfl)
  have hne : y ∈ interior (closure F) :=
    mem_interior.mpr ⟨{y}, singleton_subset_iff.mpr (subset_closure hyF), ho, rfl⟩
  rw [hSnwd F hFS] at hne
  exact hne

theorem isMeagre : IsMeagre (Set.univ : Set Space) := by
  let F : H → Set Space := fun y ↦ {none} ∪ {p : Space | ∃ x : X₁, p = branch x y}
  have hcov : (Set.univ : Set Space) ⊆ ⋃ y : H, F y := by
    intro p _
    cases p with
    | none => exact mem_iUnion.mpr ⟨Classical.arbitrary H, Or.inl rfl⟩
    | some q => exact mem_iUnion.mpr ⟨q.2, Or.inr ⟨q.1, rfl⟩⟩
  have hFcl : ∀ y : H, IsClosed (F y) := fun y ↦ by
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨fun x ↦ ?_, fun h ↦ (h (Or.inl rfl)).elim⟩
    have heq : branch x ⁻¹' (F y)ᶜ = {y}ᶜ := by
      ext z
      simp only [F, mem_preimage, mem_compl_iff, mem_union, mem_singleton_iff, mem_ofPred_eq,
        not_or, not_exists]
      constructor
      · intro ⟨_, h2⟩ rfl; exact h2 x rfl
      · intro hzy
        refine ⟨by simp [branch], fun x' hEq ↦ hzy (congrArg Prod.snd (Option.some.inj hEq))⟩
    rw [heq]; exact isClosed_singleton.isOpen_compl
  have hFnwd : ∀ y : H, IsNowhereDense (F y) := fun y ↦ by
    rw [IsNowhereDense, (hFcl y).closure_eq]
    ext p
    simp only [mem_empty_iff_false, iff_false]
    intro hp
    obtain ⟨U, hUF, hUo, hpU⟩ := mem_interior.mp hp
    cases p with
    | none =>
      have hScnt := TF.small_count (hUo.2 hpU)
      have : Uncountable X₁ := uncountable_X₁
      obtain ⟨x, hx⟩ : ∃ x : X₁, x ∉ {x : X₁ | ∃ z : H, branch x z ∉ U} := by
        by_contra hall; push Not at hall
        exact not_countable_univ (α := X₁) (hScnt.mono fun x _ ↦ hall x)
      have hsub : Set.univ ⊆ branch x ⁻¹' F y := fun z _ ↦ by
        have hmem : branch x z ∈ U := by by_contra hnot; exact hx ⟨z, hnot⟩
        exact hUF hmem
      have hne : ∃ z : H, z ≠ y := by
        by_contra hall; push Not at hall
        have : ({y} : Set H) = Set.univ := eq_univ_of_forall fun z ↦ hall z
        exact not_isOpen_singleton_H y (this ▸ isOpen_univ)
      obtain ⟨z, hzy⟩ := hne
      rcases hsub (mem_univ z) with hnone | ⟨x', hEq⟩
      · cases hnone
      · exact hzy (congrArg Prod.snd (Option.some.inj hEq))
    | some q =>
      rcases q with ⟨x, z⟩
      have hzy : z = y := by
        rcases hUF hpU with hnone | ⟨x', hEq⟩
        · cases hnone
        · exact congrArg Prod.snd (Option.some.inj hEq)
      subst hzy
      have hsub : branch x ⁻¹' U ⊆ {z} := fun w hw ↦ by
        rcases hUF hw with hnone | ⟨x', hEq⟩
        · cases hnone
        · exact congrArg Prod.snd (Option.some.inj hEq)
      have heq : branch x ⁻¹' U = {z} :=
        Subset.antisymm hsub (singleton_subset_iff.mpr hpU)
      exact not_isOpen_singleton_H z (heq ▸ hUo.1 x)
  exact (isMeagre_iUnion fun y : H ↦ (hFnwd y).isMeagre).mono hcov

theorem card : #Space = 𝔠 := by
  apply le_antisymm
  · change #(Option (X₁ × H)) ≤ 𝔠
    rw [mk_option, mk_prod, lift_id, lift_id]
    have hX₁ : #X₁ = 𝔠 := by
      simp only [X₁, mk_arrow, mk_bool, mk_nat, lift_id, two_power_aleph0]
    have hH : #H ≤ 𝔠 := (Cardinal.mk_le_aleph0 (α := H)).trans aleph0_le_continuum
    rw [hX₁]
    exact add_le_of_le aleph0_le_continuum (mul_le_of_le aleph0_le_continuum le_rfl hH)
      (one_le_aleph0.trans aleph0_le_continuum)
  · have hX₁ : #X₁ = 𝔠 := by
      simp only [X₁, mk_arrow, mk_bool, mk_nat, lift_id, two_power_aleph0]
    rw [← hX₁]
    exact mk_le_of_injective (f := fun x : X₁ ↦ branch x (Classical.arbitrary H))
      fun _ _ h ↦ congrArg Prod.fst (Option.some.inj h)

end TopologyByExample.CombFortRigid
