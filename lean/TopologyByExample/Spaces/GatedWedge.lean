/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedBetaFan
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.LeafBundle021
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Uncountable quotient wedge of the gated colimit power

Gluing `ω₁` copies of `GatedBetaFan.ColimitGated` (`ColimitPower.Space Gated.Space baseG`) at the
basepoint `b₀` with the quotient topology produces a non-Lindelöf, paracompact Hausdorff (hence
fully normal), meagre, connected, locally connected, sequentially discrete space of cardinality
`2^𝔠` containing `βℕ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.GatedWedge

/-- Branch space: the countable colimit power of the gated continuum. -/
abbrev B : Type := GatedBetaFan.ColimitGated

/-- The basepoint of the branch space `B`. -/
abbrev b₀ : B := ColimitPower.basePt GatedBetaFan.baseG

/-- Underlying type of the `ω₁`-fold wedge of `B` at `b₀`: `none` is the apex and `some (α, x)` is
a non-basepoint element on branch `α`. -/
abbrev Space : Type := Option (OmegaOne × {x : B // x ≠ b₀})

/-- The wedge apex. -/
def apex : Space := none

open Classical in
/-- Inclusion of branch `α : OmegaOne` into the wedge `Space`. -/
def branch (α : OmegaOne) (x : B) : Space :=
  if h : x = b₀ then none else some (α, ⟨x, h⟩)

private theorem branch_base (α : OmegaOne) : branch α b₀ = none := by
  simp [branch]

private theorem branch_eq_none_iff {α : OmegaOne} {x : B} : branch α x = none ↔ x = b₀ := by
  classical
  unfold branch
  split_ifs with h
  · exact ⟨fun _ ↦ h, fun _ ↦ rfl⟩
  · exact ⟨fun heq ↦ (by cases heq), fun hx ↦ (h hx).elim⟩

private theorem branch_injective (α : OmegaOne) : Function.Injective (branch α) := by
  classical
  intro x y hxy
  by_cases hx : x = b₀ <;> by_cases hy : y = b₀
  · rw [hx, hy]
  · simp [branch, hx, hy] at hxy
  · simp [branch, hx, hy] at hxy
  · simp only [branch, hx, hy, ↓reduceDIte, Option.some.injEq, Prod.mk.injEq,
      Subtype.mk.injEq] at hxy
    exact hxy.2

private theorem branch_eq_branch_of_ne {α β : OmegaOne} (hαβ : α ≠ β) {x y : B}
    (hxy : branch α x = branch β y) : x = b₀ ∧ y = b₀ := by
  classical
  by_cases hx : x = b₀ <;> by_cases hy : y = b₀
  · exact ⟨hx, hy⟩
  · simp [branch, hx, hy] at hxy
  · simp [branch, hx, hy] at hxy
  · simp only [branch, hx, hy, ↓reduceDIte, Option.some.injEq, Prod.mk.injEq] at hxy
    exact (hαβ hxy.1).elim

/-- The quotient wedge topology on `Space`: a set is open iff its preimage on every branch is
open in `B`. -/
instance instTopologicalSpace : TopologicalSpace Space where
  IsOpen U := ∀ α : OmegaOne, IsOpen (branch α ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hU hV := fun α ↦ (hU α).inter (hV α)
  isOpen_sUnion S hS := fun α ↦ by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hUS ↦ hS U hUS α

theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ α : OmegaOne, IsOpen (branch α ⁻¹' U) :=
  Iff.rfl

theorem isClosed_iff {F : Set Space} : IsClosed F ↔ ∀ α : OmegaOne, IsClosed (branch α ⁻¹' F) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

theorem continuous_branch (α : OmegaOne) : Continuous (branch α) :=
  continuous_def.mpr fun _ hUo ↦ hUo α

private theorem isOpen_branch_image_of_notMem {α : OmegaOne} {W : Set B} (hWo : IsOpen W)
    (hb : b₀ ∉ W) : IsOpen (branch α '' W) := by
  rw [isOpen_iff]
  intro β
  by_cases hβα : β = α
  · subst hβα
    rw [preimage_image_eq W (branch_injective β)]
    exact hWo
  · have heq : branch β ⁻¹' (branch α '' W) = ∅ := by
      ext y
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro x hxW hxy
      exact hb ((branch_eq_branch_of_ne (Ne.symm hβα) hxy).1 ▸ hxW)
    rw [heq]
    exact isOpen_empty

private theorem isOpen_wedge_nhd {W : OmegaOne → Set B} (hWo : ∀ α, IsOpen (W α))
    (hb : ∀ α, b₀ ∈ W α) :
    IsOpen ({none} ∪ ⋃ α : OmegaOne, branch α '' W α) := by
  rw [isOpen_iff]
  intro β
  have heq : branch β ⁻¹' ({none} ∪ ⋃ α : OmegaOne, branch α '' W α) = W β := by
    ext y
    simp only [mem_preimage, mem_union, mem_singleton_iff, branch_eq_none_iff, mem_iUnion,
      mem_image]
    constructor
    · rintro (rfl | ⟨α, x, hxW, hxy⟩)
      · exact hb β
      · by_cases hαβ : α = β
        · subst hαβ; exact (branch_injective α hxy) ▸ hxW
        · exact (branch_eq_branch_of_ne hαβ hxy).2.symm ▸ hb β
    · intro hyW
      exact Or.inr ⟨β, y, hyW, rfl⟩
  rw [heq]
  exact hWo β

theorem isClosedEmbedding_branch (α : OmegaOne) : IsClosedEmbedding (branch α) := by
  classical
  refine { toIsInducing := ⟨TopologicalSpace.ext_iff.mpr ?_⟩, injective := branch_injective α,
           isClosed_range := ?_ }
  · intro U
    simp only [isOpen_induced_iff]
    constructor
    · intro hUo
      by_cases hb : b₀ ∈ U
      · let W : OmegaOne → Set B := fun β ↦ if β = α then U else Set.univ
        refine ⟨{none} ∪ ⋃ β, branch β '' W β,
          isOpen_wedge_nhd
            (fun β ↦ by dsimp only [W]; split_ifs <;> [exact hUo; exact isOpen_univ])
            (fun β ↦ by dsimp only [W]; split_ifs <;> [exact hb; exact trivial]), ?_⟩
        ext y
        simp only [mem_preimage, mem_union, mem_singleton_iff, branch_eq_none_iff, mem_iUnion,
          mem_image]
        constructor
        · rintro (rfl | ⟨β, x, hxW, hxy⟩)
          · exact hb
          · by_cases hβα : β = α
            · subst hβα
              have hxU : x ∈ U := by simpa [W] using hxW
              exact (branch_injective β hxy) ▸ hxU
            · exact (branch_eq_branch_of_ne hβα hxy).2.symm ▸ hb
        · intro hyU
          exact Or.inr ⟨α, y, by simpa [W] using hyU, rfl⟩
      · exact ⟨branch α '' U, isOpen_branch_image_of_notMem hUo hb,
          preimage_image_eq U (branch_injective α)⟩
    · rintro ⟨V, hVo, rfl⟩
      exact hVo α
  · rw [isClosed_iff]
    intro β
    by_cases hβα : β = α
    · subst hβα
      have heq : branch β ⁻¹' range (branch β) = Set.univ :=
        eq_univ_of_forall fun y ↦ mem_range_self y
      rw [heq]; exact isClosed_univ
    · have heq : branch β ⁻¹' range (branch α) = {b₀} := by
        ext y
        simp only [mem_preimage, mem_range, mem_singleton_iff]
        constructor
        · rintro ⟨x, hxy⟩
          exact (branch_eq_branch_of_ne (Ne.symm hβα) hxy).2
        · rintro rfl
          exact ⟨b₀, by rw [branch_base, branch_base]⟩
      rw [heq]; exact isClosed_singleton

instance : Nonempty Space := ⟨apex⟩

instance : T2Space Space := by
  have : NormalSpace B := GatedBetaFan.colimitGated_normal
  constructor
  intro p q hpq
  cases p with
  | none =>
    cases q with
    | none => exact (hpq rfl).elim
    | some q =>
      rcases q with ⟨α, ⟨y, hy⟩⟩
      obtain ⟨U, V, hUo, hVo, hbU, hyV, hUV⟩ := t2_separation (Ne.symm hy)
      have hbV : b₀ ∉ V := fun h ↦ disjoint_left.mp hUV hbU h
      let W : OmegaOne → Set B := fun β ↦ if β = α then U else Set.univ
      have hWo : ∀ β, IsOpen (W β) := fun β ↦ by
        dsimp only [W]; split_ifs <;> [exact hUo; exact isOpen_univ]
      have hWb : ∀ β, b₀ ∈ W β := fun β ↦ by
        dsimp only [W]; split_ifs <;> [exact hbU; exact trivial]
      refine ⟨{none} ∪ ⋃ β, branch β '' W β, branch α '' V,
        isOpen_wedge_nhd hWo hWb, isOpen_branch_image_of_notMem hVo hbV,
        Or.inl rfl, ⟨y, hyV, by simp [branch, hy]⟩, disjoint_left.mpr ?_⟩
      rintro r hr1 ⟨x, hxV, rfl⟩
      rcases hr1 with hnone | hrU
      · exact hbV (branch_eq_none_iff.mp hnone ▸ hxV)
      · obtain ⟨β, ⟨z, hzW, hzx⟩⟩ := mem_iUnion.mp hrU
        by_cases hβα : β = α
        · subst hβα
          have hzx' : z = x := branch_injective β hzx
          have hzU : z ∈ U := by simpa [W] using hzW
          exact disjoint_left.mp hUV hzU (hzx' ▸ hxV)
        · exact hbV ((branch_eq_branch_of_ne hβα hzx).2 ▸ hxV)
  | some p =>
    rcases p with ⟨α, ⟨x, hx⟩⟩
    cases q with
    | none =>
      obtain ⟨U, V, hUo, hVo, hbU, hxV, hUV⟩ := t2_separation (Ne.symm hx)
      have hbV : b₀ ∉ V := fun h ↦ disjoint_left.mp hUV hbU h
      let W : OmegaOne → Set B := fun β ↦ if β = α then U else Set.univ
      have hWo : ∀ β, IsOpen (W β) := fun β ↦ by
        dsimp only [W]; split_ifs <;> [exact hUo; exact isOpen_univ]
      have hWb : ∀ β, b₀ ∈ W β := fun β ↦ by
        dsimp only [W]; split_ifs <;> [exact hbU; exact trivial]
      refine ⟨branch α '' V, {none} ∪ ⋃ β, branch β '' W β,
        isOpen_branch_image_of_notMem hVo hbV, isOpen_wedge_nhd hWo hWb,
        ⟨x, hxV, by simp [branch, hx]⟩, Or.inl rfl, disjoint_left.mpr ?_⟩
      rintro _ ⟨z, hzV, rfl⟩ hr2
      rcases hr2 with hnone | hrU
      · exact hbV (branch_eq_none_iff.mp hnone ▸ hzV)
      · obtain ⟨β, ⟨w, hwW, hwz⟩⟩ := mem_iUnion.mp hrU
        by_cases hβα : β = α
        · subst hβα
          have hwz' : w = z := branch_injective β hwz
          have hwU : w ∈ U := by simpa [W] using hwW
          exact disjoint_left.mp hUV hwU (hwz' ▸ hzV)
        · exact hbV ((branch_eq_branch_of_ne hβα hwz).2 ▸ hzV)
    | some q =>
      rcases q with ⟨β, ⟨y, hy⟩⟩
      by_cases hαβ : α = β
      · subst hαβ
        have hxy : x ≠ y := fun h ↦ hpq (by congr 1; exact Prod.ext rfl (Subtype.ext h))
        obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hxy
        let U' := U \ {b₀}
        let V' := V \ {b₀}
        refine ⟨branch α '' U', branch α '' V',
          isOpen_branch_image_of_notMem (hUo.sdiff isClosed_singleton) (fun h ↦ h.2 rfl),
          isOpen_branch_image_of_notMem (hVo.sdiff isClosed_singleton) (fun h ↦ h.2 rfl),
          ⟨x, ⟨hxU, hx⟩, by simp [branch, hx]⟩, ⟨y, ⟨hyV, hy⟩, by simp [branch, hy]⟩,
          disjoint_left.mpr ?_⟩
        rintro _ ⟨a, haU, rfl⟩ ⟨b, hbV, hba⟩
        exact disjoint_left.mp hUV haU.1 ((branch_injective α hba) ▸ hbV.1)
      · refine ⟨branch α '' ({b₀}ᶜ : Set B), branch β '' ({b₀}ᶜ : Set B),
          isOpen_branch_image_of_notMem isClosed_singleton.isOpen_compl (fun h ↦ h rfl),
          isOpen_branch_image_of_notMem isClosed_singleton.isOpen_compl (fun h ↦ h rfl),
          ⟨x, hx, by simp [branch, hx]⟩, ⟨y, hy, by simp [branch, hy]⟩, disjoint_left.mpr ?_⟩
        rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hba⟩
        exact hb (branch_eq_branch_of_ne (Ne.symm hαβ) hba).1

/-! ### Paracompactness -/

theorem paracompactSpace : ParacompactSpace Space := by
  classical
  have : NormalSpace B := GatedBetaFan.colimitGated_normal
  have hBp : ParacompactSpace B := inferInstance
  rw [paracompactSpace_iff_sets]
  intro U hUo hUcov
  have hnone_mem : none ∈ ⋃₀ U := hUcov.symm ▸ mem_univ none
  obtain ⟨u₀, hu₀U, hnone_u₀⟩ := mem_sUnion.mp hnone_mem
  have hexW : ∀ α : OmegaOne, ∃ W : Set B, IsOpen W ∧ b₀ ∈ W ∧ closure W ⊆ branch α ⁻¹' u₀ := by
    intro α
    obtain ⟨C, hCnhds, hCcl, hCsub⟩ :=
      exists_mem_nhds_isClosed_subset
        ((hUo u₀ hu₀U α).mem_nhds (show b₀ ∈ branch α ⁻¹' u₀ by simpa [branch_base] using hnone_u₀))
    obtain ⟨W, hWC, hWo, hbW⟩ := mem_nhds_iff.mp hCnhds
    exact ⟨W, hWo, hbW, (closure_minimal hWC hCcl).trans hCsub⟩
  choose W hWo hWb hWcl using hexW
  let W₀ : Set Space := {none} ∪ ⋃ α, branch α '' W α
  have hW₀o : IsOpen W₀ := isOpen_wedge_nhd hWo hWb
  have hW₀none : none ∈ W₀ := Or.inl rfl
  let branchCover (α : OmegaOne) : Set (Set B) :=
    insert (branch α ⁻¹' u₀) ((fun u : Set Space ↦ (branch α ⁻¹' u) \ closure (W α)) '' U)
  have hbc_open : ∀ α, ∀ s ∈ branchCover α, IsOpen s := fun α s hs ↦ by
    rcases hs with rfl | ⟨u, huU, rfl⟩
    · exact hUo u₀ hu₀U α
    · exact (hUo u huU α).sdiff isClosed_closure
  have hbc_cov : ∀ α, ⋃₀ branchCover α = Set.univ := fun α ↦ by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ closure (W α)
    · exact mem_sUnion.mpr ⟨branch α ⁻¹' u₀, Or.inl rfl, hWcl α hx⟩
    · obtain ⟨u, huU, hxu⟩ := mem_sUnion.mp (hUcov.symm ▸ mem_univ (branch α x))
      exact mem_sUnion.mpr ⟨(branch α ⁻¹' u) \ closure (W α), Or.inr ⟨u, huU, rfl⟩, hxu, hx⟩
  have hexRef : ∀ α : OmegaOne, ∃ R : Set (Set B),
      (∀ r ∈ R, IsOpen r) ∧ ⋃₀ R = Set.univ ∧ LocallyFinite (fun r : R ↦ (r : Set B)) ∧
      ∀ r ∈ R, ∃ s ∈ branchCover α, r ⊆ s := fun α ↦
    paracompactSpace_iff_sets.mp hBp (branchCover α) (hbc_open α) (hbc_cov α)
  choose R hRo hRcov hRlf hRsub using hexRef
  let goodR (α : OmegaOne) : Set (Set B) :=
    {r ∈ R α | ∃ u ∈ U, r ⊆ (branch α ⁻¹' u) \ closure (W α)}
  have hRnotb : ∀ α, ∀ r ∈ goodR α, b₀ ∉ r := fun α r ⟨_, u, _, hrsub⟩ hb ↦
    (hrsub hb).2 (subset_closure (hWb α))
  let V : Set (Set Space) :=
    insert u₀ (⋃ α : OmegaOne, (fun r : Set B ↦ branch α '' r) '' goodR α)
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro v (hv_eq | hv)
    · rw [hv_eq]; exact hUo u₀ hu₀U
    · obtain ⟨α, ⟨r, hr, rfl⟩⟩ := mem_iUnion.mp hv
      exact isOpen_branch_image_of_notMem (hRo α r hr.1) (hRnotb α r hr)
  · refine eq_univ_of_forall fun p ↦ ?_
    cases p with
    | none => exact mem_sUnion.mpr ⟨u₀, Or.inl rfl, hnone_u₀⟩
    | some q =>
      rcases q with ⟨α, ⟨x, hx⟩⟩
      obtain ⟨r, hrR, hxr⟩ := mem_sUnion.mp (hRcov α ▸ mem_univ x)
      obtain ⟨s, hs, hrs⟩ := hRsub α r hrR
      rcases hs with rfl | ⟨u, huU, rfl⟩
      · have hxU : branch α x ∈ u₀ := hrs hxr
        have hbx : branch α x = some (α, ⟨x, hx⟩) := by simp [branch, hx]
        exact mem_sUnion.mpr ⟨u₀, Or.inl rfl, hbx ▸ hxU⟩
      · refine mem_sUnion.mpr ⟨branch α '' r,
          Or.inr (mem_iUnion.mpr ⟨α, r, ⟨hrR, u, huU, hrs⟩, rfl⟩),
          ⟨x, hxr, by simp [branch, hx]⟩⟩
  · rw [locallyFinite_subtype_iff]
    intro p
    cases p with
    | none =>
      refine ⟨W₀, hW₀o.mem_nhds hW₀none, ?_⟩
      refine (Set.finite_singleton u₀).subset ?_
      rintro v ⟨hvV, ⟨q, hqv, hqW⟩⟩
      rcases hvV with rfl | hv'
      · rfl
      · obtain ⟨α, ⟨r, hr, rfl⟩⟩ := mem_iUnion.mp hv'
        obtain ⟨x, hxr, rfl⟩ := hqv
        exfalso
        rcases hqW with hnone | hqU
        · exact hRnotb α r hr (branch_eq_none_iff.mp hnone ▸ hxr)
        · obtain ⟨β, ⟨z, hzW, hzx⟩⟩ := mem_iUnion.mp hqU
          by_cases hβα : β = α
          · subst hβα
            have hzx' : z = x := branch_injective β hzx
            obtain ⟨u, _, hrsub⟩ := hr.2
            exact (hrsub hxr).2 (subset_closure (hzx' ▸ hzW))
          · exact hRnotb α r hr ((branch_eq_branch_of_ne hβα hzx).2 ▸ hxr)
    | some q =>
      rcases q with ⟨α, ⟨x, hx⟩⟩
      obtain ⟨N, hNnhds, hNfin⟩ := locallyFinite_subtype_iff.mp (hRlf α) x
      obtain ⟨N₀, hN₀N, hN₀o, hxN₀⟩ := mem_nhds_iff.mp hNnhds
      let N' := N₀ \ {b₀}
      have hN'o : IsOpen N' := hN₀o.sdiff isClosed_singleton
      have hxN' : x ∈ N' := ⟨hxN₀, hx⟩
      refine ⟨branch α '' N',
        (isOpen_branch_image_of_notMem hN'o (fun h ↦ h.2 rfl)).mem_nhds
          ⟨x, hxN', by simp [branch, hx]⟩, ?_⟩
      refine ((hNfin.image (fun r : Set B ↦ branch α '' r)).insert u₀).subset ?_
      rintro v ⟨hvV, ⟨q, hqv, ⟨y, hyN', hqy⟩⟩⟩
      rcases hvV with rfl | hv'
      · exact Or.inl rfl
      · obtain ⟨β, ⟨r, hr, rfl⟩⟩ := mem_iUnion.mp hv'
        obtain ⟨z, hzr, hzq⟩ := hqv
        have hzy : branch β z = branch α y := hzq.trans hqy.symm
        by_cases hβα : β = α
        · subst hβα
          have hz_eq : z = y := branch_injective β hzy
          exact Or.inr ⟨r, ⟨hr.1, y, hz_eq ▸ hzr, hN₀N hyN'.1⟩, rfl⟩
        · exact (hyN'.2 (branch_eq_branch_of_ne hβα hzy).2).elim
  · rintro v (hv_eq | hv')
    · rw [hv_eq]; exact ⟨u₀, hu₀U, Subset.rfl⟩
    · obtain ⟨α, ⟨r, hr, rfl⟩⟩ := mem_iUnion.mp hv'
      obtain ⟨u, huU, hrsub⟩ := hr.2
      refine ⟨u, huU, ?_⟩
      rintro _ ⟨x, hxr, rfl⟩
      exact (hrsub hxr).1

/-! ### Non-Lindelöfness, meagreness, connectedness, sequential discreteness, cardinality -/

private theorem exists_ne_base : ∃ b₁ : B, b₁ ≠ b₀ := by
  have : Nontrivial Gated.Space := inferInstance
  obtain ⟨g₁, hg₁⟩ := exists_ne GatedBetaFan.baseG
  refine ⟨ColimitPower.embed GatedBetaFan.baseG 1 (fun _ ↦ g₁), fun heq ↦ hg₁ ?_⟩
  have h0 := congrArg (fun f : B ↦ f.val 0) heq
  simpa [ColimitPower.embed, ColimitPower.basePt] using h0

theorem not_lindelofSpace : ¬LindelofSpace Space := by
  intro hl
  obtain ⟨b₁, hb₁⟩ := exists_ne_base
  let U : Option OmegaOne → Set Space
    | none => {p | ∀ α : OmegaOne, p ≠ branch α b₁}
    | some α => branch α '' ({b₀}ᶜ : Set B)
  have hUo : ∀ o, IsOpen (U o) := by
    intro o
    cases o with
    | none =>
      rw [isOpen_iff]
      intro β
      have heq : branch β ⁻¹' U none = {b₁}ᶜ := by
        ext x
        simp only [U, mem_preimage, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
        constructor
        · intro h hx; exact h β (hx ▸ rfl)
        · intro hne α hEq
          by_cases hβα : β = α
          · subst hβα; exact hne (branch_injective β hEq)
          · exact hb₁ (branch_eq_branch_of_ne hβα hEq).2
      rw [heq]
      exact isClosed_singleton.isOpen_compl
    | some α =>
      exact isOpen_branch_image_of_notMem isClosed_singleton.isOpen_compl (fun h ↦ h rfl)
  have hcov : Set.univ ⊆ ⋃ o, U o := by
    intro p _
    by_cases hex : ∃ α, p = branch α b₁
    · obtain ⟨α, rfl⟩ := hex
      exact mem_iUnion.mpr ⟨some α, ⟨b₁, hb₁, rfl⟩⟩
    · push Not at hex
      exact mem_iUnion.mpr ⟨none, hex⟩
  obtain ⟨s, hs, hsub⟩ := isLindelof_univ.elim_countable_subcover U hUo hcov
  have hmem : ∀ α : OmegaOne, some α ∈ s := by
    intro α
    obtain ⟨o, hos, ho⟩ := mem_iUnion₂.mp (hsub (mem_univ (branch α b₁)))
    cases o with
    | none => exact (ho α rfl).elim
    | some β =>
      obtain ⟨y, hy, hEq⟩ := ho
      by_cases hβα : β = α
      · exact hβα ▸ hos
      · exact (hb₁ (branch_eq_branch_of_ne hβα hEq).2).elim
  have : Countable s := hs.to_subtype
  have : Countable OmegaOne :=
    Function.Injective.countable (f := fun α : OmegaOne ↦ (⟨some α, hmem α⟩ : s))
      (fun _ _ h ↦ Option.some.inj (congrArg Subtype.val h))
  have hle : #OmegaOne ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [OrdinalCardinalities.omegaOne] at hle
  exact not_lt_of_ge hle aleph0_lt_aleph_one

private theorem interior_stage_empty (N : ℕ) :
    interior (ColimitPower.stage GatedBetaFan.baseG N) = ∅ := by
  ext f
  simp only [mem_empty_iff_false, iff_false]
  intro hf
  obtain ⟨U, hUsub, hUo, hfU⟩ := mem_interior.mp hf
  have hfN : f ∈ ColimitPower.stage GatedBetaFan.baseG N := hUsub hfU
  obtain ⟨g, rfl⟩ := hfN
  have hopen : IsOpen (ColimitPower.embed GatedBetaFan.baseG (N + 1) ⁻¹' U) :=
    (ColimitPower.isOpen_iff.mp hUo) (N + 1)
  have hpad_mem : ColimitPower.pad GatedBetaFan.baseG (Nat.le_succ N) g ∈
      ColimitPower.embed GatedBetaFan.baseG (N + 1) ⁻¹' U := by
    change ColimitPower.embed GatedBetaFan.baseG (N + 1)
      (ColimitPower.pad GatedBetaFan.baseG (Nat.le_succ N) g) ∈ U
    rwa [ColimitPower.embed_pad]
  let slice : Set Gated.Space :=
    {t : Gated.Space | Function.update (ColimitPower.pad GatedBetaFan.baseG (Nat.le_succ N) g)
      ⟨N, Nat.lt_succ_self N⟩ t ∈ ColimitPower.embed GatedBetaFan.baseG (N + 1) ⁻¹' U}
  have hslice_o : IsOpen slice := by
    have hc : Continuous (fun t : Gated.Space ↦
        Function.update (ColimitPower.pad GatedBetaFan.baseG (Nat.le_succ N) g)
          ⟨N, Nat.lt_succ_self N⟩ t) := by
      refine continuous_pi fun i ↦ ?_
      by_cases hi : i = ⟨N, Nat.lt_succ_self N⟩
      · subst hi; simp only [Function.update_self]; exact continuous_id
      · simp [hi, continuous_const]
    exact hopen.preimage hc
  have hbase_mem : GatedBetaFan.baseG ∈ slice := by
    have heq : Function.update (ColimitPower.pad GatedBetaFan.baseG (Nat.le_succ N) g)
        ⟨N, Nat.lt_succ_self N⟩ GatedBetaFan.baseG =
        ColimitPower.pad GatedBetaFan.baseG (Nat.le_succ N) g := by
      funext i
      by_cases hi : i = ⟨N, Nat.lt_succ_self N⟩
      · subst hi; simp [ColimitPower.pad]
      · simp [hi]
    change Function.update (ColimitPower.pad GatedBetaFan.baseG (Nat.le_succ N) g)
        ⟨N, Nat.lt_succ_self N⟩ GatedBetaFan.baseG ∈
      ColimitPower.embed GatedBetaFan.baseG (N + 1) ⁻¹' U
    rw [heq]; exact hpad_mem
  have hex_ne : ∃ t ∈ slice, t ≠ GatedBetaFan.baseG := by
    by_contra hall; push Not at hall
    have heq : slice = {GatedBetaFan.baseG} :=
      Subset.antisymm (fun t ht ↦ hall t ht) (singleton_subset_iff.mpr hbase_mem)
    exact GatedBetaFan.not_isOpen_baseG (heq ▸ hslice_o)
  obtain ⟨t, htS, htb⟩ := hex_ne
  have hmemN := hUsub htS
  have hval := ColimitPower.mem_stage_iff.mp hmemN N le_rfl
  change (ColimitPower.embed GatedBetaFan.baseG (N + 1)
    (Function.update (ColimitPower.pad GatedBetaFan.baseG (Nat.le_succ N) g)
      ⟨N, Nat.lt_succ_self N⟩ t)).val N = GatedBetaFan.baseG at hval
  exact htb (by simpa [ColimitPower.embed] using hval)

theorem isMeagre : IsMeagre (Set.univ : Set Space) := by
  let F : ℕ → Set Space := fun N ↦
    {none} ∪ ⋃ α : OmegaOne, branch α '' ColimitPower.stage GatedBetaFan.baseG N
  have hcov : (Set.univ : Set Space) ⊆ ⋃ N, F N := by
    intro p _
    cases p with
    | none => exact mem_iUnion.mpr ⟨0, Or.inl rfl⟩
    | some q =>
      rcases q with ⟨α, ⟨x, hx⟩⟩
      obtain ⟨N, hN⟩ := x.eventually_eq
      exact mem_iUnion.mpr
        ⟨N, Or.inr (mem_iUnion.mpr ⟨α, x, ColimitPower.mem_stage_iff.mpr hN, by simp [branch, hx]⟩)⟩
  have hFcl : ∀ N, IsClosed (F N) := fun N ↦ by
    rw [isClosed_iff]
    intro β
    have heq : branch β ⁻¹' F N = ColimitPower.stage GatedBetaFan.baseG N := by
      ext y
      simp only [F, mem_preimage, mem_union, mem_singleton_iff, branch_eq_none_iff, mem_iUnion,
        mem_image]
      constructor
      · rintro (rfl | ⟨α, x, hxN, hxy⟩)
        · exact ColimitPower.mem_stage_iff.mpr fun _ _ ↦ rfl
        · by_cases hαβ : α = β
          · subst hαβ; exact (branch_injective α hxy) ▸ hxN
          · rw [(branch_eq_branch_of_ne hαβ hxy).2]
            exact ColimitPower.mem_stage_iff.mpr fun _ _ ↦ rfl
      · intro hyN
        exact Or.inr ⟨β, y, hyN, rfl⟩
    rw [heq]
    exact ColimitPower.isClosed_stage GatedBetaFan.baseG N
  have hFnwd : ∀ N, IsNowhereDense (F N) := fun N ↦ by
    rw [IsNowhereDense, (hFcl N).closure_eq]
    ext p
    simp only [mem_empty_iff_false, iff_false]
    intro hp
    obtain ⟨U, hUF, hUo, hpU⟩ := mem_interior.mp hp
    cases p with
    | none =>
      have hsub : branch (⊥ : OmegaOne) ⁻¹' U ⊆ ColimitPower.stage GatedBetaFan.baseG N := by
        intro x hxU
        have hmem := hUF hxU
        rcases hmem with hnone | hU'
        · rw [branch_eq_none_iff.mp hnone]
          exact ColimitPower.mem_stage_iff.mpr fun _ _ ↦ rfl
        · obtain ⟨α, ⟨z, hzN, hzx⟩⟩ := mem_iUnion.mp hU'
          by_cases hα : α = ⊥
          · subst hα; exact (branch_injective ⊥ hzx) ▸ hzN
          · rw [(branch_eq_branch_of_ne hα hzx).2]
            exact ColimitPower.mem_stage_iff.mpr fun _ _ ↦ rfl
      have hmem0 : b₀ ∈ interior (ColimitPower.stage GatedBetaFan.baseG N) :=
        mem_interior.mpr ⟨branch ⊥ ⁻¹' U, hsub, hUo ⊥, by simpa [branch_base] using hpU⟩
      rw [interior_stage_empty N] at hmem0
      exact hmem0
    | some q =>
      rcases q with ⟨α, ⟨x, hx⟩⟩
      have hsub : branch α ⁻¹' U ⊆ ColimitPower.stage GatedBetaFan.baseG N := by
        intro y hyU
        have hmem := hUF hyU
        rcases hmem with hnone | hU'
        · rw [branch_eq_none_iff.mp hnone]
          exact ColimitPower.mem_stage_iff.mpr fun _ _ ↦ rfl
        · obtain ⟨β, ⟨z, hzN, hzy⟩⟩ := mem_iUnion.mp hU'
          by_cases hβα : β = α
          · subst hβα; exact (branch_injective β hzy) ▸ hzN
          · rw [(branch_eq_branch_of_ne hβα hzy).2]
            exact ColimitPower.mem_stage_iff.mpr fun _ _ ↦ rfl
      have hmemx : x ∈ interior (ColimitPower.stage GatedBetaFan.baseG N) :=
        mem_interior.mpr ⟨branch α ⁻¹' U, hsub, hUo α, by simpa [branch, hx] using hpU⟩
      rw [interior_stage_empty N] at hmemx
      exact hmemx
  exact (isMeagre_iUnion fun N ↦ (hFnwd N).isMeagre).mono hcov

theorem connectedSpace : ConnectedSpace Space := by
  have : ConnectedSpace B := GatedBetaFan.colimitGated_connected
  refine { toPreconnectedSpace := ⟨?_⟩, toNonempty := inferInstance }
  have heq : (Set.univ : Set Space) = ⋃ α : OmegaOne, range (branch α) := by
    ext p
    simp only [mem_univ, mem_iUnion, mem_range, true_iff]
    cases p with
    | none => exact ⟨⊥, b₀, branch_base ⊥⟩
    | some q => exact ⟨q.1, q.2.val, by simp [branch, q.2.property]⟩
  rw [heq]
  exact isPreconnected_iUnion ⟨none, mem_iInter.mpr fun α ↦ ⟨b₀, branch_base α⟩⟩
    fun α ↦ isPreconnected_range (continuous_branch α)

theorem locallyConnectedSpace : LocallyConnectedSpace Space := by
  have : LocallyConnectedSpace B := GatedBetaFan.colimitGated_locallyConnected
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro p U hU
  obtain ⟨U₀, hU₀U, hU₀o, hpU₀⟩ := mem_nhds_iff.mp hU
  cases p with
  | none =>
    have hex : ∀ α : OmegaOne, ∃ V : Set B, IsOpen V ∧ b₀ ∈ V ∧ IsConnected V ∧
        V ⊆ branch α ⁻¹' U₀ := fun α ↦ by
      obtain ⟨V, hVsub, hVo, hbV, hVconn⟩ :=
        locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
          (inferInstance : LocallyConnectedSpace B) b₀ (branch α ⁻¹' U₀)
          ((hU₀o α).mem_nhds (by simpa [branch_base] using hpU₀))
      exact ⟨V, hVo, hbV, hVconn, hVsub⟩
    choose V hVo hVb hVconn hVsub using hex
    let W : Set Space := {none} ∪ ⋃ α, branch α '' V α
    have hWo : IsOpen W := isOpen_wedge_nhd hVo hVb
    have hWconn : IsPreconnected W := by
      have heq : W = ⋃ α : OmegaOne, branch α '' V α := by
        ext r
        simp only [W, mem_union, mem_singleton_iff, mem_iUnion]
        exact ⟨fun h ↦ h.elim (fun h1 ↦ ⟨⊥, b₀, hVb ⊥, (branch_base ⊥).trans h1.symm⟩) id,
          Or.inr⟩
      rw [heq]
      refine isPreconnected_iUnion ⟨none, mem_iInter.mpr fun α ↦ ⟨b₀, hVb α, branch_base α⟩⟩
        fun α ↦ (hVconn α).isPreconnected.image (branch α) (continuous_branch α).continuousOn
    have hWU : W ⊆ U := by
      rintro r (rfl | hU')
      · exact hU₀U hpU₀
      · obtain ⟨α, ⟨x, hxV, rfl⟩⟩ := mem_iUnion.mp hU'
        exact hU₀U (hVsub α hxV)
    exact ⟨W, hWo.mem_nhds (Or.inl rfl), hWconn, hWU⟩
  | some q =>
    rcases q with ⟨α, ⟨x, hx⟩⟩
    have hopen : IsOpen ((branch α ⁻¹' U₀) \ {b₀}) := (hU₀o α).sdiff isClosed_singleton
    obtain ⟨V, hVsub, hVo, hxV, hVconn⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (inferInstance : LocallyConnectedSpace B) x _
        (hopen.mem_nhds ⟨by simpa [branch, hx] using hpU₀, hx⟩)
    have hbV : b₀ ∉ V := fun h ↦ (hVsub h).2 rfl
    refine ⟨branch α '' V,
      (isOpen_branch_image_of_notMem hVo hbV).mem_nhds ⟨x, hxV, by simp [branch, hx]⟩,
      hVconn.isPreconnected.image (branch α) (continuous_branch α).continuousOn, ?_⟩
    rintro _ ⟨y, hyV, rfl⟩
    exact hU₀U (hVsub hyV).1

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Space := by
  have : SequentiallyDiscreteSpace B := GatedBetaFan.colimitGated_seqDiscrete
  constructor
  intro u z huz
  cases z with
  | some q =>
    rcases q with ⟨α, ⟨x, hx⟩⟩
    let O : Set Space := branch α '' ({b₀}ᶜ : Set B)
    have hOo : IsOpen O := isOpen_branch_image_of_notMem isClosed_singleton.isOpen_compl
      (fun h ↦ h rfl)
    have hxO : some (α, ⟨x, hx⟩) ∈ O := ⟨x, hx, by simp [branch, hx]⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (huz.eventually (hOo.mem_nhds hxO))
    let w : ℕ → B := fun n ↦
      match u (N + n) with
      | some (_, y) => y.val
      | none => b₀
    have hw_eq : ∀ n, branch α (w n) = u (N + n) := fun n ↦ by
      obtain ⟨y, hy, hyEq⟩ := hN (N + n) (Nat.le_add_right N n)
      have hy' : y ≠ b₀ := hy
      have h1 : u (N + n) = some (α, ⟨y, hy'⟩) := by
        rw [← hyEq]; simp [branch, hy']
      simp only [w, h1, branch, hy', ↓reduceDIte]
    have hwtend : Tendsto w atTop (𝓝 x) := by
      rw [(isClosedEmbedding_branch α).isInducing.tendsto_nhds_iff]
      have hcomp : branch α ∘ w = fun n ↦ u (N + n) := funext hw_eq
      rw [hcomp]
      have hx' : branch α x = some (α, ⟨x, hx⟩) := by simp [branch, hx]
      rw [hx']
      exact huz.comp (tendsto_atTop_mono (fun n ↦ Nat.le_add_left n N) tendsto_id)
    obtain ⟨M, hM⟩ := eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto w x hwtend)
    refine eventually_atTop.mpr ⟨N + M, fun n hn ↦ ?_⟩
    have h1 : w (n - N) = x := hM (n - N) (by omega)
    have h2 := hw_eq (n - N)
    rw [show N + (n - N) = n by omega, h1] at h2
    rw [← h2]; simp [branch, hx]
  | none =>
    by_contra hnot
    have hfreq : ∃ᶠ n in atTop, u n ≠ none := Filter.not_eventually.mp hnot
    have hex_next : ∀ m, ∃ n > m, u n ≠ none := fun m ↦ by
      obtain ⟨n, hn1, hn2⟩ := (hfreq.and_eventually (eventually_gt_atTop m)).exists
      exact ⟨n, hn2, hn1⟩
    let φ : ℕ → ℕ := Nat.rec (hex_next 0).choose fun _ prev ↦ (hex_next prev).choose
    have hφ : StrictMono φ := strictMono_nat_of_lt_succ fun n ↦ (hex_next (φ n)).choose_spec.1
    have hφne : ∀ n, u (φ n) ≠ none := fun n ↦ by
      cases n with
      | zero => exact (hex_next 0).choose_spec.2
      | succ n => exact (hex_next (φ n)).choose_spec.2
    have hφtend : Tendsto (u ∘ φ) atTop (𝓝 none) := huz.comp hφ.tendsto_atTop
    by_cases hinf : ∃ α : OmegaOne, Set.Infinite {n : ℕ | ∃ y : {x : B // x ≠ b₀},
        u (φ n) = some (α, y)}
    · obtain ⟨α, hαinf⟩ := hinf
      have hfreqα : ∃ᶠ n in atTop, ∃ y : {x : B // x ≠ b₀}, u (φ n) = some (α, y) :=
        Filter.frequently_atTop.mpr fun m ↦ by
          obtain ⟨n, hn, hnm⟩ := hαinf.exists_gt m
          exact ⟨n, hnm.le, hn⟩
      have hexα : ∀ m, ∃ n > m, ∃ y : {x : B // x ≠ b₀}, u (φ n) = some (α, y) := fun m ↦ by
        obtain ⟨n, hn1, hn2⟩ := (hfreqα.and_eventually (eventually_gt_atTop m)).exists
        exact ⟨n, hn2, hn1⟩
      let ψ : ℕ → ℕ := Nat.rec (hexα 0).choose fun _ prev ↦ (hexα prev).choose
      have hψ : StrictMono ψ := strictMono_nat_of_lt_succ fun n ↦ (hexα (ψ n)).choose_spec.1
      have hψmem : ∀ n, ∃ y : {x : B // x ≠ b₀}, u (φ (ψ n)) = some (α, y) := fun n ↦ by
        cases n with
        | zero => exact (hexα 0).choose_spec.2
        | succ n => exact (hexα (ψ n)).choose_spec.2
      choose y hy using hψmem
      have hytend : Tendsto (fun n ↦ (y n).val) atTop (𝓝 b₀) := by
        rw [(isClosedEmbedding_branch α).isInducing.tendsto_nhds_iff, branch_base]
        have hcomp : (branch α ∘ fun n ↦ (y n).val) = (u ∘ φ) ∘ ψ := funext fun n ↦ by
          simp only [Function.comp_apply, branch, (y n).property, ↓reduceDIte, hy n]
        rw [hcomp]
        exact hφtend.comp hψ.tendsto_atTop
      obtain ⟨M, hM⟩ := eventually_atTop.mp
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (fun n ↦ (y n).val) b₀ hytend)
      exact (y M).property (hM M le_rfl)
    · push Not at hinf
      let S : Set Space := range (u ∘ φ)
      have hScl : IsClosed S := by
        rw [isClosed_iff]
        intro α
        have hfin : (branch α ⁻¹' S).Finite := by
          have hsub : branch α ⁻¹' S ⊆
              (fun n ↦ match u (φ n) with | some (_, y) => y.val | none => b₀) ''
                {n : ℕ | ∃ y : {x : B // x ≠ b₀}, u (φ n) = some (α, y)} := by
            rintro x ⟨n, hn⟩
            cases hu : u (φ n) with
            | none => exact (hφne n hu).elim
            | some q =>
              rcases q with ⟨β, y⟩
              have hxy : branch α x = some (β, y) := hn.symm.trans hu
              have hx : x ≠ b₀ := fun h ↦ by rw [h, branch_base] at hxy; cases hxy
              have h1 : (α, ⟨x, hx⟩) = (β, y) := Option.some.inj (by simpa [branch, hx] using hxy)
              have hαβ : α = β := congrArg Prod.fst h1
              subst hαβ
              have hyx : y.val = x :=
                congrArg (fun p : OmegaOne × {u : B // u ≠ b₀} ↦ p.2.val) h1.symm
              exact ⟨n, ⟨y, hu⟩, by simp [hu, hyx]⟩
          exact ((hinf α).image _).subset hsub
        exact hfin.isClosed
      have hnone_nS : none ∉ S := by
        rintro ⟨n, hn⟩; exact hφne n hn
      obtain ⟨N, hN⟩ := eventually_atTop.mp
        (hφtend.eventually (hScl.isOpen_compl.mem_nhds hnone_nS))
      exact hN N le_rfl (mem_range_self N)

theorem containsBetaNat : ContainsBetaNat Space := by
  obtain ⟨e, he⟩ := GatedBetaFan.colimitGated_beta
  exact ⟨branch ⊥ ∘ e, (isClosedEmbedding_branch ⊥).isEmbedding.comp he⟩

theorem card : #Space = 2 ^ 𝔠 := by
  apply le_antisymm
  · change #(Option (OmegaOne × {x : B // x ≠ b₀})) ≤ 2 ^ 𝔠
    rw [mk_option, mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne]
    have hB : #{x : B // x ≠ b₀} ≤ 2 ^ 𝔠 :=
      (mk_subtype_le _).trans GatedBetaFan.colimitGated_card.le
    have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor 𝔠).le
    have ha1 : ℵ₁ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph_one_le_continuum.trans (cantor 𝔠).le
    exact add_le_of_le hinf (mul_le_of_le hinf ha1 hB) (one_le_aleph0.trans hinf)
  · rw [← GatedBetaFan.colimitGated_card]
    exact mk_le_of_injective (branch_injective ⊥)

end TopologyByExample.GatedWedge
