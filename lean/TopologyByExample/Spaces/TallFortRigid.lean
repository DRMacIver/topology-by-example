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
# Comb Fort and Fortissimo spaces with rigid tree branches

Replacing every isolated point of a comb Fort space `CombFort TF` or a Fortissimo space on an
uncountable set `X` by a clopen copy of the countable meagre anticompact zero-dimensional space
`RigidTreeLayer.X` yields Lindelöf, completely normal, non-perfectly-normal, non-ccc, anticompact,
zero-dimensional, meagre spaces across cardinalities `𝔠`, `2^𝔠`, and `> 2^𝔠`:

* `CombSpace TF` is countably tight (instantiated on `TallFamily.nat.lift.lift` for `2^𝔠` and
  `TallFamily.nat.lift.lift.lift` for `2^(2^𝔠)`).
* `FortissimoSpace X` is not countably tight (instantiated on `ℝ`, `Set ℝ`, and `Set (Set ℝ)`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.TallFortRigid

/-- The countable rigid tree layer attached at each isolated point. -/
abbrev H : Type := RigidTreeLayer.X

private theorem not_isOpen_singleton_H (y : H) : ¬IsOpen ({y} : Set H) := by
  intro ho
  have hmeag : IsMeagre ({y} : Set H) := RigidTreeLayer.meagre.mono (subset_univ _)
  rw [isMeagre_iff_countable_union_isNowhereDense] at hmeag
  obtain ⟨S, hSnwd, _, hsub⟩ := hmeag
  obtain ⟨F, hFS, hyF⟩ := mem_sUnion.mp (hsub rfl)
  have hne : y ∈ interior (closure F) :=
    mem_interior.mpr ⟨{y}, singleton_subset_iff.mpr (subset_closure hyF), ho, rfl⟩
  rw [hSnwd F hFS] at hne
  exact hne

private theorem completelyNormal_H : CompletelyNormalSpace H := by
  rw [completelyNormalSpace_iff_forall_normalSpace]
  intro S
  have : LindelofSpace S := ⟨(Set.to_countable Set.univ).isLindelof⟩
  have : RegularSpace H := inferInstance
  have : ParacompactSpace S := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact inferInstance

/-! ### 1. Generic ideal-controlled branch spaces -/

/-- A countable ideal on `X` containing all singletons, controlling neighbourhoods of the apex. -/
structure BranchIdeal (X : Type) where
  /-- Admissible small subsets of `X`. -/
  small : Set X → Prop
  /-- Every singleton is small. -/
  single : ∀ x, small {x}
  /-- Subsets of small sets are small. -/
  mono : ∀ {s t}, s ⊆ t → small t → small s
  /-- Finite unions of small sets are small. -/
  union : ∀ {s t}, small s → small t → small (s ∪ t)
  /-- Every small set is countable. -/
  count : ∀ {s}, small s → s.Countable

/-- Underlying type of the branch space over a `BranchIdeal X`: `none` is the apex and
`some (x, y)` is point `y ∈ H` in the copy attached at `x ∈ X`. -/
def IdealSpace {X : Type} (_I : BranchIdeal X) : Type := Option (X × H)

/-- Inclusion of the `x`-th branch copy of `H`. -/
def branch {X : Type} {I : BranchIdeal X} (x : X) (y : H) : IdealSpace I := some (x, y)

/-- The apex point `none`. -/
def apex {X : Type} {I : BranchIdeal X} : IdealSpace I := none

instance instNonempty {X : Type} (I : BranchIdeal X) : Nonempty (IdealSpace I) := ⟨apex⟩

/-- Topology on `IdealSpace I`: each branch is open with the topology of `H`, and a set containing
`none` is open iff it omits at most an `I`-small set of full branches. -/
instance instTopologicalSpace {X : Type} [Nonempty X] (I : BranchIdeal X) :
    TopologicalSpace (IdealSpace I) where
  IsOpen U :=
    (∀ x : X, IsOpen (branch (I := I) x ⁻¹' U)) ∧
      (apex ∈ U → I.small {x : X | ∃ y : H, branch (I := I) x y ∉ U})
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ ↦
    I.mono (fun _ ⟨_, h⟩ ↦ (h trivial).elim) (I.single (Classical.arbitrary X))⟩
  isOpen_inter U V hU hV := ⟨fun x ↦ (hU.1 x).inter (hV.1 x), fun h ↦ by
    have hsub : {x : X | ∃ y : H, branch (I := I) x y ∉ U ∩ V} ⊆
        {x : X | ∃ y : H, branch (I := I) x y ∉ U} ∪
        {x : X | ∃ y : H, branch (I := I) x y ∉ V} := by
      rintro x ⟨y, hy⟩
      by_cases h1 : branch (I := I) x y ∈ U
      · exact Or.inr ⟨y, fun h2 ↦ hy ⟨h1, h2⟩⟩
      · exact Or.inl ⟨y, h1⟩
    exact I.mono hsub (I.union (hU.2 h.1) (hV.2 h.2))⟩
  isOpen_sUnion S hS := ⟨fun x ↦ by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1 x, fun h ↦ by
    obtain ⟨U, hUS, hnoneU⟩ := mem_sUnion.mp h
    have hsub : {x : X | ∃ y : H, branch (I := I) x y ∉ ⋃₀ S} ⊆
        {x : X | ∃ y : H, branch (I := I) x y ∉ U} :=
      fun _ ⟨y, hy⟩ ↦ ⟨y, fun hyU ↦ hy (mem_sUnion.mpr ⟨U, hUS, hyU⟩)⟩
    exact I.mono hsub ((hS U hUS).2 hnoneU)⟩

theorem isOpen_iff {X : Type} [Nonempty X] {I : BranchIdeal X} {U : Set (IdealSpace I)} :
    IsOpen U ↔ (∀ x : X, IsOpen (branch (I := I) x ⁻¹' U)) ∧
      (apex ∈ U → I.small {x : X | ∃ y : H, branch (I := I) x y ∉ U}) := Iff.rfl

private theorem branch_injective {X : Type} {I : BranchIdeal X} (x : X) :
    Function.Injective (branch (I := I) x) :=
  fun _ _ h ↦ congrArg Prod.snd (Option.some.inj h)

private theorem isClopen_branch_image {X : Type} [Nonempty X] {I : BranchIdeal X}
    (x : X) {C : Set H} (hC : IsClopen C) : IsClopen (branch (I := I) x '' C) := by
  constructor
  · rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨fun x' ↦ ?_, fun _ ↦ ?_⟩
    · by_cases hx : x' = x
      · subst hx
        have heq : branch (I := I) x' ⁻¹' (branch (I := I) x' '' C)ᶜ = Cᶜ := by
          rw [preimage_compl, preimage_image_eq C (branch_injective x')]
        rw [heq]; exact hC.isClosed.isOpen_compl
      · have heq : branch (I := I) x' ⁻¹' (branch (I := I) x '' C)ᶜ = Set.univ :=
          eq_univ_of_forall fun y ⟨_, _, hEq⟩ ↦ hx (congrArg Prod.fst (Option.some.inj hEq)).symm
        rw [heq]; exact isOpen_univ
    · refine I.mono ?_ (I.single x)
      rintro x' ⟨y, hy⟩
      simp only [mem_compl_iff, not_not, mem_image] at hy
      obtain ⟨_, _, hEq⟩ := hy
      exact (congrArg Prod.fst (Option.some.inj hEq)).symm
  · rw [isOpen_iff]
    refine ⟨fun x' ↦ ?_, fun ⟨_, _, hEq⟩ ↦ by cases hEq⟩
    by_cases hx : x' = x
    · subst hx
      rw [preimage_image_eq C (branch_injective x')]
      exact hC.isOpen
    · have heq : branch (I := I) x' ⁻¹' (branch (I := I) x '' C) = ∅ := by
        ext y
        simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
        intro _ _ hEq
        exact hx (congrArg Prod.fst (Option.some.inj hEq)).symm
      rw [heq]; exact isOpen_empty

private theorem isClopen_apex_nhd {X : Type} [Nonempty X] {I : BranchIdeal X}
    {S : Set X} (hS : I.small S) :
    IsClopen ({(apex : IdealSpace I)} ∪ {p | ∃ x ∉ S, ∃ y : H, p = branch x y}) := by
  classical
  let W : Set (IdealSpace I) := {apex} ∪ {p | ∃ x ∉ S, ∃ y : H, p = branch x y}
  have hpre : ∀ x : X, branch (I := I) x ⁻¹' W = if x ∈ S then ∅ else Set.univ := fun x ↦ by
    ext y
    simp only [W, mem_preimage, mem_union, mem_singleton_iff, mem_ofPred_eq]
    split_ifs with hx
    · simp only [mem_empty_iff_false, iff_false, not_or, not_exists]
      refine ⟨by simp [branch, apex], fun x' ⟨hx', y', hEq⟩ ↦ ?_⟩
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
    · refine I.mono ?_ hS
      rintro x ⟨y, hy⟩
      by_contra hx
      exact hy (Or.inr ⟨x, hx, y, rfl⟩)

theorem isOpenEmbedding_branch {X : Type} [Nonempty X] {I : BranchIdeal X} (x : X) :
    IsOpenEmbedding (branch (I := I) x) := by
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
      · have heq : branch (I := I) x' ⁻¹' (branch x '' U) = ∅ := by
          ext y
          simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro _ _ hEq
          exact hx (congrArg Prod.fst (Option.some.inj hEq)).symm
        rw [heq]; exact isOpen_empty
    · rintro ⟨V, hVo, rfl⟩
      exact hVo.1 x
  · rw [← image_univ]
    exact (isClopen_branch_image x isClopen_univ).isOpen

instance instT2Space {X : Type} [Nonempty X] (I : BranchIdeal X) : T2Space (IdealSpace I) := by
  constructor
  intro p q hpq
  cases p with
  | none =>
    cases q with
    | none => exact (hpq rfl).elim
    | some q =>
      rcases q with ⟨x, y⟩
      have hcl := isClopen_branch_image (I := I) x isClopen_univ
      refine ⟨(branch x '' Set.univ)ᶜ, branch x '' Set.univ, hcl.isClosed.isOpen_compl, hcl.isOpen,
        (by rintro ⟨_, _, hEq⟩; cases hEq), ⟨y, trivial, rfl⟩, disjoint_compl_left⟩
  | some p =>
    rcases p with ⟨x₁, y₁⟩
    cases q with
    | none =>
      have hcl := isClopen_branch_image (I := I) x₁ isClopen_univ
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
      · have hcl1 := isClopen_branch_image (I := I) x₁ isClopen_univ
        have hcl2 := isClopen_branch_image (I := I) x₂ isClopen_univ
        refine ⟨branch x₁ '' Set.univ, branch x₂ '' Set.univ, hcl1.isOpen, hcl2.isOpen,
          ⟨y₁, trivial, rfl⟩, ⟨y₂, trivial, rfl⟩, disjoint_left.mpr ?_⟩
        rintro _ ⟨_, _, rfl⟩ ⟨_, _, hba⟩
        exact hx (congrArg Prod.fst (Option.some.inj hba)).symm

theorem zeroDimensionalSpace {X : Type} [Nonempty X] (I : BranchIdeal X) :
    ZeroDimensionalSpace (IdealSpace I) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun (U : Set (IdealSpace I)) (h : IsClopen U) ↦ h.isOpen) ?_
  intro p U hpU hUo
  cases p with
  | none =>
    let S := {x : X | ∃ y : H, branch (I := I) x y ∉ U}
    have hS : I.small S := hUo.2 hpU
    refine ⟨{apex} ∪ {q | ∃ x ∉ S, ∃ y : H, q = branch x y}, isClopen_apex_nhd hS,
      Or.inl rfl, ?_⟩
    rintro q (rfl | ⟨x, hx, y, rfl⟩)
    · exact hpU
    · by_contra hnot; exact hx ⟨y, hnot⟩
  | some q =>
    rcases q with ⟨x, y⟩
    have hzd := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
      (inferInstance : ZeroDimensionalSpace H)
    obtain ⟨C, hCcl, hyC, hCU⟩ := hzd.exists_subset_of_mem_open
      (show y ∈ branch (I := I) x ⁻¹' U from hpU) (hUo.1 x)
    exact ⟨branch x '' C, isClopen_branch_image x hCcl, ⟨y, hyC, rfl⟩,
      image_subset_iff.mpr hCU⟩

theorem lindelofSpace {X : Type} [Nonempty X] (I : BranchIdeal X) :
    LindelofSpace (IdealSpace I) := by
  refine ⟨isLindelof_iff_countable_subcover.mpr fun {ι} U hUo hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ apex))
  let S := {x : X | ∃ y : H, branch (I := I) x y ∉ U i₀}
  have hScnt : S.Countable := I.count ((hUo i₀).2 hi₀)
  have hcompl_cnt : (U i₀)ᶜ.Countable := by
    have hsub : (U i₀)ᶜ ⊆ (fun p : X × H ↦ (some p : IdealSpace I)) ''
        (S ×ˢ (Set.univ : Set H)) := by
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

private theorem separate_apex {X : Type} [Nonempty X] {I : BranchIdeal X}
    {A B : Set (IdealSpace I)} (hBA : Disjoint A (closure B)) (hnoneA : apex ∈ A)
    {Ub Vb : X → Set H} (hUbo : ∀ x, IsOpen (Ub x)) (hVbo : ∀ x, IsOpen (Vb x))
    (hAUb : ∀ x, branch (I := I) x ⁻¹' A ⊆ Ub x)
    (hBVb : ∀ x, branch (I := I) x ⁻¹' B ⊆ Vb x)
    (hUVb : ∀ x, Disjoint (Ub x) (Vb x)) :
    ∃ U V : Set (IdealSpace I), IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V := by
  have hnone_nclB : apex ∉ closure B := fun h ↦ disjoint_left.mp hBA hnoneA h
  let S := {x : X | ∃ y : H, branch (I := I) x y ∉ (closure B)ᶜ}
  have hS : I.small S := (isOpen_iff.mp isClosed_closure.isOpen_compl).2 hnone_nclB
  let U : Set (IdealSpace I) := ({apex} ∪ {p | ∃ x ∉ S, ∃ y : H, p = branch x y}) ∪
    ⋃ x ∈ S, branch x '' Ub x
  let V : Set (IdealSpace I) := ⋃ x ∈ S, branch x '' Vb x
  refine ⟨U, V,
    (isClopen_apex_nhd hS).isOpen.union
      (isOpen_biUnion fun x _ ↦ (isOpenEmbedding_branch x).isOpenMap _ (hUbo x)),
    isOpen_biUnion fun x _ ↦ (isOpenEmbedding_branch x).isOpenMap _ (hVbo x),
    ?_, ?_, disjoint_left.mpr ?_⟩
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
      exact disjoint_left.mp (hUVb x') ((branch_injective x' hEq) ▸ hy'U) hyV

theorem completelyNormalSpace {X : Type} [Nonempty X] (I : BranchIdeal X) :
    CompletelyNormalSpace (IdealSpace I) := by
  classical
  have : CompletelyNormalSpace H := completelyNormal_H
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.mp ?_⟩
  have hbranch_sep : ∀ x : X, ∃ U V : Set H, IsOpen U ∧ IsOpen V ∧
      branch (I := I) x ⁻¹' A ⊆ U ∧ branch (I := I) x ⁻¹' B ⊆ V ∧ Disjoint U V := fun x ↦ by
    have h1 : Disjoint (closure (branch (I := I) x ⁻¹' A)) (branch (I := I) x ⁻¹' B) :=
      disjoint_left.mpr fun y hyA hyB ↦
        disjoint_left.mp hAB
          ((isOpenEmbedding_branch x).continuous.closure_preimage_subset A hyA) hyB
    have h2 : Disjoint (branch (I := I) x ⁻¹' A) (closure (branch (I := I) x ⁻¹' B)) :=
      disjoint_left.mpr fun y hyA hyB ↦
        disjoint_left.mp hBA hyA
          ((isOpenEmbedding_branch x).continuous.closure_preimage_subset B hyB)
    exact separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal h1 h2)
  choose Ub Vb hUbo hVbo hAUb hBVb hUVb using hbranch_sep
  by_cases hnoneA : apex ∈ A
  · exact separate_apex hBA hnoneA hUbo hVbo hAUb hBVb hUVb
  · by_cases hnoneB : apex ∈ B
    · obtain ⟨V, U, hVo, hUo, hBV, hAU, hVU⟩ :=
        separate_apex hAB.symm hnoneB hVbo hUbo hBVb hAUb (fun x ↦ (hUVb x).symm)
      exact ⟨U, V, hUo, hVo, hAU, hBV, hVU.symm⟩
    · refine ⟨⋃ x : X, branch x '' Ub x, ⋃ x : X, branch x '' Vb x,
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

theorem not_perfectlyNormalSpace {X : Type} [Uncountable X] (I : BranchIdeal X) :
    ¬PerfectlyNormalSpace (IdealSpace I) := by
  intro hpn
  have hg : IsGδ ({(apex : IdealSpace I)} : Set (IdealSpace I)) := isClosed_singleton.isGδ
  rw [isGδ_iff_eq_iInter_nat] at hg
  obtain ⟨U, hUo, hEq⟩ := hg
  have hcnt : (⋃ n : ℕ, {x : X | ∃ y : H, branch (I := I) x y ∉ U n}).Countable :=
    countable_iUnion fun n ↦ I.count ((hUo n).2 (by
      have : (apex : IdealSpace I) ∈ ⋂ k, U k := hEq ▸ rfl
      exact mem_iInter.mp this n))
  obtain ⟨x, hx⟩ : ∃ x : X, x ∉ ⋃ n, {x : X | ∃ y : H, branch (I := I) x y ∉ U n} := by
    by_contra hall; push Not at hall
    exact not_countable_univ (α := X) (hcnt.mono fun x _ ↦ hall x)
  have hmem : branch (I := I) x (Classical.arbitrary H) ∈ ⋂ n, U n := by
    refine mem_iInter.mpr fun n ↦ ?_
    by_contra hnot
    exact hx (mem_iUnion.mpr ⟨n, Classical.arbitrary H, hnot⟩)
  rw [← hEq] at hmem
  cases hmem

theorem not_ccc {X : Type} [Uncountable X] (I : BranchIdeal X) :
    ¬(∀ S : Set (Set (IdealSpace I)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let f : X → Set (IdealSpace I) := fun x ↦ branch x '' (Set.univ : Set H)
  have hfinj : Function.Injective f := fun x₁ x₂ hEq ↦ by
    have hmem : branch (I := I) x₁ (Classical.arbitrary H) ∈ f x₂ :=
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
      rintro _ ⟨_, _, rfl⟩ ⟨_, _, hEq⟩
      exact hx (congrArg Prod.fst (Option.some.inj hEq)).symm)
  have : Countable (range f) := hcnt.to_subtype
  have : Countable X :=
    Function.Injective.countable (f := fun x : X ↦ (⟨f x, mem_range_self x⟩ : range f))
      (fun _ _ h ↦ hfinj (congrArg Subtype.val h))
  exact not_countable_univ (α := X) (Set.to_countable Set.univ)

theorem isMeagre {X : Type} [Uncountable X] (I : BranchIdeal X) :
    IsMeagre (Set.univ : Set (IdealSpace I)) := by
  let F : H → Set (IdealSpace I) := fun y ↦ {apex} ∪ {p | ∃ x : X, p = branch x y}
  have hcov : (Set.univ : Set (IdealSpace I)) ⊆ ⋃ y : H, F y := by
    intro p _
    cases p with
    | none => exact mem_iUnion.mpr ⟨Classical.arbitrary H, Or.inl rfl⟩
    | some q => exact mem_iUnion.mpr ⟨q.2, Or.inr ⟨q.1, rfl⟩⟩
  have hFcl : ∀ y : H, IsClosed (F y) := fun y ↦ by
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨fun x ↦ ?_, fun h ↦ (h (Or.inl rfl)).elim⟩
    have heq : branch (I := I) x ⁻¹' (F y)ᶜ = {y}ᶜ := by
      ext z
      simp only [F, mem_preimage, mem_compl_iff, mem_union, mem_singleton_iff, mem_ofPred_eq,
        not_or, not_exists]
      constructor
      · intro ⟨_, h2⟩ rfl; exact h2 x rfl
      · intro hzy
        refine ⟨by simp [branch, apex], fun x' hEq ↦ hzy (congrArg Prod.snd (Option.some.inj hEq))⟩
    rw [heq]; exact isClosed_singleton.isOpen_compl
  have hFnwd : ∀ y : H, IsNowhereDense (F y) := fun y ↦ by
    rw [IsNowhereDense, (hFcl y).closure_eq]
    ext p
    simp only [mem_empty_iff_false, iff_false]
    intro hp
    obtain ⟨U, hUF, hUo, hpU⟩ := mem_interior.mp hp
    cases p with
    | none =>
      have hScnt := I.count (hUo.2 hpU)
      obtain ⟨x, hx⟩ : ∃ x : X, x ∉ {x : X | ∃ z : H, branch (I := I) x z ∉ U} := by
        by_contra hall; push Not at hall
        exact not_countable_univ (α := X) (hScnt.mono fun x _ ↦ hall x)
      have hsub : Set.univ ⊆ branch (I := I) x ⁻¹' F y := fun z _ ↦ by
        have hmem : branch (I := I) x z ∈ U := by by_contra hnot; exact hx ⟨z, hnot⟩
        exact hUF hmem
      obtain ⟨z, hzy⟩ : ∃ z : H, z ≠ y := by
        by_contra hall; push Not at hall
        have : ({y} : Set H) = Set.univ := eq_univ_of_forall fun z ↦ hall z
        exact not_isOpen_singleton_H y (this ▸ isOpen_univ)
      rcases hsub (mem_univ z) with hnone | ⟨_, hEq⟩
      · cases hnone
      · exact hzy (congrArg Prod.snd (Option.some.inj hEq))
    | some q =>
      rcases q with ⟨x, z⟩
      have hzy : z = y := by
        rcases hUF hpU with hnone | ⟨_, hEq⟩
        · cases hnone
        · exact congrArg Prod.snd (Option.some.inj hEq)
      subst hzy
      have hsub : branch (I := I) x ⁻¹' U ⊆ {z} := fun w hw ↦ by
        rcases hUF hw with hnone | ⟨_, hEq⟩
        · cases hnone
        · exact congrArg Prod.snd (Option.some.inj hEq)
      have heq : branch (I := I) x ⁻¹' U = {z} :=
        Subset.antisymm hsub (singleton_subset_iff.mpr hpU)
      exact not_isOpen_singleton_H z (heq ▸ hUo.1 x)
  exact (isMeagre_iUnion fun y : H ↦ (hFnwd y).isMeagre).mono hcov

theorem anticompact_of_finite_hits {X : Type} [Nonempty X] {I : BranchIdeal X}
    (hhit : ∀ K : Set (IdealSpace I), IsCompact K →
      {x : X | ∃ y : H, branch (I := I) x y ∈ K}.Finite) :
    AnticompactSpace (IdealSpace I) := by
  refine ⟨fun K hK ↦ ?_⟩
  have hSfin := hhit K hK
  have hslice_fin : ∀ x : X, (K ∩ branch (I := I) x '' Set.univ).Finite := fun x ↦ by
    have hKc : IsCompact (K ∩ branch (I := I) x '' Set.univ) :=
      hK.inter_right (isClopen_branch_image x isClopen_univ).isClosed
    have hpre : IsCompact (branch (I := I) x ⁻¹' (K ∩ branch (I := I) x '' Set.univ)) :=
      (isOpenEmbedding_branch x).isInducing.isCompact_preimage' hKc (by
        intro z hz; obtain ⟨y, _, rfl⟩ := hz.2; exact ⟨y, rfl⟩)
    have hf : (branch (I := I) x ⁻¹' (K ∩ branch (I := I) x '' Set.univ)).Finite :=
      AnticompactSpace.finite_of_isCompact _ hpre
    refine (hf.image (branch x)).subset ?_
    rintro p ⟨hpK, ⟨y, _, rfl⟩⟩
    exact ⟨y, ⟨hpK, y, trivial, rfl⟩, rfl⟩
  refine ((hSfin.biUnion fun x _ ↦ hslice_fin x).insert apex).subset fun p hpK ↦ ?_
  cases p with
  | none => exact Or.inl rfl
  | some q =>
    rcases q with ⟨x, y⟩
    exact Or.inr (mem_biUnion (show x ∈ {x : X | ∃ y : H, branch (I := I) x y ∈ K} from ⟨y, hpK⟩)
      ⟨hpK, y, trivial, rfl⟩)

theorem card_eq {X : Type} [Uncountable X] (I : BranchIdeal X) : #(IdealSpace I) = #X := by
  have hXinf : ℵ₀ ≤ #X := (Cardinal.aleph0_lt_mk_iff.mpr inferInstance).le
  apply le_antisymm
  · change #(Option (X × H)) ≤ #X
    rw [mk_option, mk_prod, lift_id, lift_id]
    have hH : #H ≤ #X := (Cardinal.mk_le_aleph0 (α := H)).trans hXinf
    exact add_le_of_le hXinf (mul_le_of_le hXinf le_rfl hH) (one_le_aleph0.trans hXinf)
  · exact mk_le_of_injective (f := fun x : X ↦ branch (I := I) x (Classical.arbitrary H))
      fun _ _ h ↦ congrArg Prod.fst (Option.some.inj h)

/-! ### 2. Comb Fort rigid branch spaces (countably tight) -/

/-- Branch ideal coming from a `TallFamily`. -/
def tallIdeal {X : Type} (TF : TallFamily X) : BranchIdeal X where
  small := TF.small
  single := TF.small_single
  mono := TF.small_mono
  union := TF.small_union
  count := TF.small_count

/-- Comb Fort space with rigid tree branches over a tall family `TF`. -/
abbrev CombSpace {X : Type} (TF : TallFamily X) : Type := IdealSpace (tallIdeal TF)

theorem comb_countablyTight {X : Type} [Nonempty X] (TF : TallFamily X) :
    CountablyTightSpace (CombSpace TF) := by
  refine ⟨fun A p hp ↦ ?_⟩
  by_cases hpA : p ∈ A
  · exact ⟨{p}, singleton_subset_iff.mpr hpA, countable_singleton p, subset_closure rfl⟩
  cases p with
  | some q =>
    rcases q with ⟨x, y⟩
    let C := A ∩ (branch (I := tallIdeal TF) x '' Set.univ)
    have hCcnt : C.Countable :=
      ((Set.to_countable Set.univ).image (branch (I := tallIdeal TF) x)).mono inter_subset_right
    refine ⟨C, inter_subset_left, hCcnt, ?_⟩
    change (branch (I := tallIdeal TF) x y : CombSpace TF) ∈ closure C
    rw [mem_closure_iff]
    intro U hUo hqU
    obtain ⟨z, ⟨hzU, hzB⟩, hzA⟩ := mem_closure_iff.mp hp
      (U ∩ branch x '' Set.univ) (hUo.inter (isClopen_branch_image x isClopen_univ).isOpen)
      ⟨hqU, y, trivial, rfl⟩
    exact ⟨z, hzU, hzA, hzB⟩
  | none =>
    let S := {x : X | ∃ y : H, branch (I := tallIdeal TF) x y ∈ A}
    have hnS : ¬TF.small S := by
      intro hS
      have hcl := isClopen_apex_nhd (I := tallIdeal TF) hS
      obtain ⟨z, hzW, hzA⟩ := mem_closure_iff.mp hp _ hcl.isOpen (Or.inl rfl)
      rcases hzW with rfl | ⟨x, hxS, y, rfl⟩
      · exact hpA hzA
      · exact hxS ⟨y, hzA⟩
    obtain ⟨t, htS, htcnt, hnt⟩ := TF.exists_countable_not_small hnS
    choose y hy using fun x : t ↦ htS x.property
    let C : Set (CombSpace TF) := range fun x : t ↦ branch x.val (y x)
    have : Countable t := htcnt.to_subtype
    refine ⟨C, ?_, countable_range _, ?_⟩
    · rintro _ ⟨x, rfl⟩; exact hy x
    · change (apex : CombSpace TF) ∈ closure C
      rw [mem_closure_iff]
      intro U hUo hnoneU
      by_contra hdisj
      rw [not_nonempty_iff_eq_empty] at hdisj
      apply hnt
      refine TF.small_mono ?_ (hUo.2 hnoneU)
      intro x hxt
      refine ⟨y ⟨x, hxt⟩, fun hU ↦ ?_⟩
      exact Set.eq_empty_iff_forall_notMem.mp hdisj (branch x (y ⟨x, hxt⟩))
        ⟨hU, mem_range_self (⟨x, hxt⟩ : t)⟩

theorem comb_anticompact {X : Type} [Nonempty X] (TF : TallFamily X) :
    AnticompactSpace (CombSpace TF) := by
  apply anticompact_of_finite_hits
  intro K hK
  let proj : CombSpace TF → CombFort TF
    | none => CombFort.p
    | some (x, _) => CombFort.pt x
  have hproj : Continuous proj := by
    refine continuous_def.mpr fun U hUo ↦ ?_
    rw [isOpen_iff]
    refine ⟨fun x ↦ ?_, fun hnone ↦ ?_⟩
    · by_cases hx : CombFort.pt (H := TF) x ∈ U
      · have heq : branch (I := tallIdeal TF) x ⁻¹' (proj ⁻¹' U) = Set.univ :=
          eq_univ_of_forall fun _ ↦ hx
        rw [heq]; exact isOpen_univ
      · have heq : branch (I := tallIdeal TF) x ⁻¹' (proj ⁻¹' U) = ∅ := by
          ext y
          simp only [mem_preimage, mem_empty_iff_false, iff_false]
          exact hx
        rw [heq]; exact isOpen_empty
    · exact TF.small_mono (fun x ⟨_, hx⟩ ↦ hx) (hUo hnone)
  have hfin : (proj '' K).Finite :=
    AnticompactSpace.finite_of_isCompact _ (hK.image hproj)
  have hsub : {x : X | ∃ y : H, branch (I := tallIdeal TF) x y ∈ K} ⊆
      {x : X | CombFort.pt (H := TF) x ∈ proj '' K} :=
    fun x ⟨y, hy⟩ ↦ ⟨branch x y, hy, rfl⟩
  exact (hfin.preimage fun _ _ _ _ h ↦ Option.some.inj h).subset hsub

/-- Ground set of the second comb Fort space (`|X₂| = 2^𝔠`). -/
abbrev X₂ : Type := (ℕ → Bool) → Bool

/-- Ground set of the third comb Fort space (`|X₃| = 2^(2^𝔠)`). -/
abbrev X₃ : Type := X₂ → Bool

/-- Second comb Fort space with rigid tree branches (`card = 2^𝔠`). -/
abbrev Comb2c : Type := CombSpace TallFamily.nat.lift.lift

/-- Third comb Fort space with rigid tree branches (`card = 2^(2^𝔠)`). -/
abbrev CombSuper : Type := CombSpace TallFamily.nat.lift.lift.lift

theorem card_X₂ : #X₂ = 2 ^ 𝔠 := by
  change #((ℕ → Bool) → Bool) = 2 ^ 𝔠
  simp [two_power_aleph0]

theorem card_X₃ : #X₃ = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
  change #(X₂ → Bool) = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠)
  simp

instance : Uncountable X₂ :=
  aleph0_lt_mk_iff.mp (by rw [card_X₂]; exact aleph0_lt_continuum.trans (cantor 𝔠))

instance : Uncountable X₃ :=
  aleph0_lt_mk_iff.mp (by
    rw [card_X₃]
    exact (aleph0_lt_continuum.trans (cantor 𝔠)).trans (cantor (2 ^ 𝔠)))

theorem comb2c_card : #Comb2c = 2 ^ 𝔠 := (card_eq _).trans card_X₂

theorem combSuper_not_card_le_two_to_c : ¬(#CombSuper ≤ 2 ^ 𝔠) := by
  rw [card_eq, card_X₃]
  exact not_le_of_gt (cantor (2 ^ 𝔠))

/-! ### 3. Fortissimo rigid branch spaces (not countably tight) -/

/-- The countable-sets ideal on `X`. -/
def countableIdeal (X : Type) : BranchIdeal X where
  small s := s.Countable
  single := countable_singleton
  mono h hs := hs.mono h
  union hs ht := hs.union ht
  count h := h

/-- Fortissimo space with rigid tree branches over `X`. -/
abbrev FortissimoSpace (X : Type) : Type := IdealSpace (countableIdeal X)

theorem fortissimo_not_countablyTight {X : Type} [Uncountable X] :
    ¬CountablyTightSpace (FortissimoSpace X) := by
  intro hct
  let A : Set (FortissimoSpace X) := {p | p ≠ apex}
  have hapex : (apex : FortissimoSpace X) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hnone
    have hcnt : {x : X | ∃ y : H, branch (I := countableIdeal X) x y ∉ U}.Countable := hUo.2 hnone
    obtain ⟨x, hx⟩ : ∃ x : X, x ∉ {x : X | ∃ y : H, branch (I := countableIdeal X) x y ∉ U} := by
      by_contra hall; push Not at hall
      exact not_countable_univ (α := X) (hcnt.mono fun x _ ↦ hall x)
    refine ⟨branch x (Classical.arbitrary H), ?_, by intro h; cases h⟩
    by_contra hnot
    exact hx ⟨Classical.arbitrary H, hnot⟩
  obtain ⟨C, hCA, hCcnt, hcl⟩ := hct.out A apex hapex
  let S : Set X := {x : X | ∃ y : H, branch (I := countableIdeal X) x y ∈ C}
  have hScnt : S.Countable := by
    have hsub : S ⊆ (fun p : FortissimoSpace X ↦ match p with
        | none => Classical.arbitrary X | some q => q.1) '' C :=
      fun x ⟨y, hy⟩ ↦ ⟨branch x y, hy, rfl⟩
    exact (hCcnt.image _).mono hsub
  have hW := isClopen_apex_nhd (I := countableIdeal X) hScnt
  obtain ⟨z, hzW, hzC⟩ := mem_closure_iff.mp hcl _ hW.isOpen (Or.inl rfl)
  rcases hzW with rfl | ⟨x, hxS, y, rfl⟩
  · exact hCA hzC rfl
  · exact hxS ⟨y, hzC⟩

theorem fortissimo_anticompact {X : Type} [Nonempty X] :
    AnticompactSpace (FortissimoSpace X) := by
  apply anticompact_of_finite_hits
  intro K hK
  let S : Set X := {x : X | ∃ y : H, branch (I := countableIdeal X) x y ∈ K}
  by_contra hinf
  have hSinf : S.Infinite := hinf
  obtain ⟨T, hTS, hTcnt, hTinf⟩ := hSinf.exists_subset_countable_infinite
  let W : Set (FortissimoSpace X) := {apex} ∪ {p | ∃ x ∉ T, ∃ y : H, p = branch x y}
  have hWo : IsOpen W := (isClopen_apex_nhd (I := countableIdeal X) hTcnt).isOpen
  let U : Option T → Set (FortissimoSpace X)
    | none => W
    | some x => branch (I := countableIdeal X) x.val '' Set.univ
  have hUo : ∀ i, IsOpen (U i) := by
    rintro (⟨⟩ | x)
    · exact hWo
    · exact (isClopen_branch_image x.val isClopen_univ).isOpen
  have hcov : K ⊆ ⋃ i : Option T, U i := by
    intro p _
    cases p with
    | none => exact mem_iUnion.mpr ⟨none, Or.inl rfl⟩
    | some q =>
      by_cases hq : q.1 ∈ T
      · exact mem_iUnion.mpr ⟨some ⟨q.1, hq⟩, q.2, trivial, rfl⟩
      · exact mem_iUnion.mpr ⟨none, Or.inr ⟨q.1, hq, q.2, rfl⟩⟩
  obtain ⟨F, hFcov⟩ := hK.elim_finite_subcover U hUo hcov
  have hFsub : T ⊆ (fun i : Option T ↦ match i with
      | none => Classical.arbitrary X | some x => x.val) '' (F : Set (Option T)) := by
    intro x hxT
    obtain ⟨y, hyK⟩ := hTS hxT
    obtain ⟨i, hiF, hmem⟩ := mem_iUnion₂.mp (hFcov hyK)
    cases i with
    | none =>
      rcases hmem with hnone | ⟨x', hx'T, _, hEq⟩
      · cases hnone
      · have hxx' : x = x' := congrArg Prod.fst (Option.some.inj hEq)
        exact (hx'T (hxx' ▸ hxT)).elim
    | some x' =>
      obtain ⟨_, _, hEq⟩ := hmem
      have hxx' : x'.val = x := congrArg Prod.fst (Option.some.inj hEq)
      exact ⟨some x', hiF, hxx'⟩
  exact hTinf ((F.finite_toSet.image _).subset hFsub)

/-- Fortissimo space with rigid tree branches over `ℝ` (`card = 𝔠`). -/
abbrev FortReals : Type := FortissimoSpace ℝ

/-- Fortissimo space with rigid tree branches over `Set ℝ` (`card = 2^𝔠`). -/
abbrev FortPower : Type := FortissimoSpace (Set ℝ)

/-- Fortissimo space with rigid tree branches over `Set (Set ℝ)` (`card > 2^𝔠`). -/
abbrev FortSuper : Type := FortissimoSpace (Set (Set ℝ))

instance : Uncountable (Set ℝ) :=
  aleph0_lt_mk_iff.mp (by rw [mk_set, mk_real]; exact aleph0_lt_continuum.trans (cantor 𝔠))

instance : Uncountable (Set (Set ℝ)) :=
  aleph0_lt_mk_iff.mp (by
    rw [mk_set, mk_set, mk_real]
    exact (aleph0_lt_continuum.trans (cantor 𝔠)).trans (cantor (2 ^ 𝔠)))

theorem fortReals_card : #FortReals = 𝔠 := (card_eq _).trans mk_real

theorem fortPower_card : #FortPower = 2 ^ 𝔠 := by
  rw [card_eq, mk_set, mk_real]

theorem fortSuper_not_card_le_two_to_c : ¬(#FortSuper ≤ 2 ^ 𝔠) := by
  rw [card_eq, mk_set, mk_set, mk_real]
  exact not_le_of_gt (cantor (2 ^ 𝔠))

theorem fortissimo_not_extremallyDisconnected {X : Type} [Uncountable X]
    {A : Set X} (hA : ¬A.Countable) (hAc : ¬Aᶜ.Countable) :
    ¬ExtremallyDisconnected (FortissimoSpace X) := by
  intro hed
  let U : Set (FortissimoSpace X) := ⋃ x ∈ A, branch (I := countableIdeal X) x '' Set.univ
  have hUo : IsOpen U :=
    isOpen_biUnion fun x _ ↦ (isClopen_branch_image (I := countableIdeal X) x isClopen_univ).isOpen
  have hapex : (apex : FortissimoSpace X) ∈ closure U := by
    rw [mem_closure_iff]
    intro W hWo hnone
    have hcnt : {x : X | ∃ y : H, branch (I := countableIdeal X) x y ∉ W}.Countable := hWo.2 hnone
    obtain ⟨x, hxA, hxW⟩ :
        ∃ x ∈ A, x ∉ {x : X | ∃ y : H, branch (I := countableIdeal X) x y ∉ W} := by
      by_contra hall; push Not at hall
      exact hA (hcnt.mono hall)
    refine ⟨branch x (Classical.arbitrary H), ?_,
      mem_iUnion₂.mpr ⟨x, hxA, Classical.arbitrary H, trivial, rfl⟩⟩
    by_contra hnot; exact hxW ⟨Classical.arbitrary H, hnot⟩
  have hcl_open : IsOpen (closure U) := ExtremallyDisconnected.open_closure U hUo
  have hsmall : {x : X | ∃ y : H, branch (I := countableIdeal X) x y ∉ closure U}.Countable :=
    hcl_open.2 hapex
  apply hAc
  have hsub : Aᶜ ⊆ {x : X | ∃ y : H, branch (I := countableIdeal X) x y ∉ closure U} := by
    intro x hxAc
    refine ⟨Classical.arbitrary H, fun hmem ↦ ?_⟩
    have hbx : IsOpen (branch (I := countableIdeal X) x '' Set.univ) :=
      (isClopen_branch_image x isClopen_univ).isOpen
    obtain ⟨z, ⟨_, _, hEq⟩, hzU⟩ :=
      mem_closure_iff.mp hmem _ hbx ⟨Classical.arbitrary H, trivial, rfl⟩
    obtain ⟨x', hx'A, _, _, hEq'⟩ := mem_iUnion₂.mp hzU
    have hxx' : x' = x := congrArg Prod.fst (Option.some.inj (hEq'.trans hEq.symm))
    exact hxAc (hxx' ▸ hx'A)
  exact hsmall.mono hsub

theorem fortReals_not_ed : ¬ExtremallyDisconnected FortReals := by
  refine fortissimo_not_extremallyDisconnected (A := Ioi (0 : ℝ)) ?_ ?_
  · intro hc
    have : #↥(Ioi (0 : ℝ)) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
    have hge : 𝔠 ≤ #↥(Ioi (0 : ℝ)) := by
      rw [← mk_real]
      exact mk_le_of_injective (f := fun r : ℝ ↦ (⟨Real.exp r, Real.exp_pos r⟩ : Ioi (0 : ℝ)))
        (fun _ _ h ↦ Real.exp_injective (congrArg Subtype.val h))
    exact not_lt_of_ge (hge.trans this) aleph0_lt_continuum
  · intro hc
    have : #↥((Ioi (0 : ℝ))ᶜ) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
    have hge : 𝔠 ≤ #↥((Ioi (0 : ℝ))ᶜ) := by
      rw [← mk_real]
      exact mk_le_of_injective (f := fun r : ℝ ↦
        (⟨-Real.exp r, not_lt.mpr (neg_nonpos.mpr (Real.exp_pos r).le)⟩ : ↥((Ioi (0 : ℝ))ᶜ)))
        (fun _ _ h ↦ Real.exp_injective (neg_inj.mp (congrArg Subtype.val h)))
    exact not_lt_of_ge (hge.trans this) aleph0_lt_continuum

theorem fortPower_not_ed : ¬ExtremallyDisconnected FortPower := by
  refine fortissimo_not_extremallyDisconnected (A := {s : Set ℝ | (0 : ℝ) ∈ s}) ?_ ?_
  · intro hc
    have : #↥({s : Set ℝ | (0 : ℝ) ∈ s}) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
    have hge : 𝔠 ≤ #↥({s : Set ℝ | (0 : ℝ) ∈ s}) := by
      rw [← mk_real]
      exact mk_le_of_injective (f := fun r : ℝ ↦
        (⟨{0, r}, Or.inl rfl⟩ : {s : Set ℝ | (0 : ℝ) ∈ s}))
        (fun a b h ↦ by
          have hs : ({0, a} : Set ℝ) = {0, b} := congrArg Subtype.val h
          by_cases ha0 : a = 0
          · subst ha0
            have hb : b ∈ ({0, 0} : Set ℝ) := hs ▸ Or.inr rfl
            rcases hb with h1 | h1 <;> exact h1.symm
          · have ha : a ∈ ({0, b} : Set ℝ) := hs ▸ Or.inr rfl
            rcases ha with h1 | h1
            · exact (ha0 h1).elim
            · exact h1)
    exact not_lt_of_ge (hge.trans this) aleph0_lt_continuum
  · intro hc
    have : #↥(({s : Set ℝ | (0 : ℝ) ∈ s})ᶜ) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
    have hge : 𝔠 ≤ #↥(({s : Set ℝ | (0 : ℝ) ∈ s})ᶜ) := by
      rw [← mk_real]
      exact mk_le_of_injective (f := fun r : ℝ ↦
        (⟨{Real.exp r}, fun h ↦ (Real.exp_pos r).ne (mem_singleton_iff.mp h)⟩ :
          ↥(({s : Set ℝ | (0 : ℝ) ∈ s})ᶜ)))
        (fun a b h ↦ Real.exp_injective (singleton_injective (congrArg Subtype.val h)))
    exact not_lt_of_ge (hge.trans this) aleph0_lt_continuum

theorem fortSuper_not_ed : ¬ExtremallyDisconnected FortSuper := by
  refine fortissimo_not_extremallyDisconnected (A := {F : Set (Set ℝ) | (∅ : Set ℝ) ∈ F}) ?_ ?_
  · intro hc
    have : #↥({F : Set (Set ℝ) | (∅ : Set ℝ) ∈ F}) ≤ ℵ₀ :=
      Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
    have hge : 𝔠 ≤ #↥({F : Set (Set ℝ) | (∅ : Set ℝ) ∈ F}) := by
      rw [← mk_real]
      exact mk_le_of_injective (f := fun r : ℝ ↦
        (⟨{∅, {r}}, Or.inl rfl⟩ : {F : Set (Set ℝ) | (∅ : Set ℝ) ∈ F}))
        (fun a b h ↦ by
          have hs : ({∅, {a}} : Set (Set ℝ)) = {∅, {b}} := congrArg Subtype.val h
          have ha : ({a} : Set ℝ) ∈ ({∅, {b}} : Set (Set ℝ)) := hs ▸ Or.inr rfl
          rcases ha with h1 | h1
          · exact ((Set.singleton_nonempty a).ne_empty h1).elim
          · exact singleton_injective h1)
    exact not_lt_of_ge (hge.trans this) aleph0_lt_continuum
  · intro hc
    have : #↥(({F : Set (Set ℝ) | (∅ : Set ℝ) ∈ F})ᶜ) ≤ ℵ₀ :=
      Cardinal.mk_le_aleph0_iff.mpr hc.to_subtype
    have hge : 𝔠 ≤ #↥(({F : Set (Set ℝ) | (∅ : Set ℝ) ∈ F})ᶜ) := by
      rw [← mk_real]
      exact mk_le_of_injective (f := fun r : ℝ ↦
        (⟨{{r}}, fun h ↦ (Set.singleton_nonempty r).ne_empty (mem_singleton_iff.mp h).symm⟩ :
          ↥(({F : Set (Set ℝ) | (∅ : Set ℝ) ∈ F})ᶜ)))
        (fun a b h ↦ singleton_injective (singleton_injective (congrArg Subtype.val h)))
    exact not_lt_of_ge (hge.trans this) aleph0_lt_continuum

end TopologyByExample.TallFortRigid
