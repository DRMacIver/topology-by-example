/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Separation

/-!
# The `(ℵ₁, ℵ₂)` cocountable–co-`ℵ₁` P-space

We construct a zero-dimensional, scattered, hereditarily paracompact, completely normal, fully `T₄`
P-space of cardinality `ℵ₂ ≤ 2 ^ 𝔠` that is not radial.

The underlying set is `Option (A₁ × A₂)` where `|A₁| = ℵ₁` and `|A₂| = ℵ₂`. Every point
`pair a₁ a₂` is isolated, and a set `U` containing `pt` is open iff there exist a countable set
`C₁ ⊆ A₁` and a subset `C₂ ⊆ A₂` of cardinality at most `ℵ₁` such that `pair a₁ a₂ ∈ U` whenever
`a₁ ∉ C₁` and `a₂ ∉ C₂`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample

/-- Carrier of size `ℵ₁` in `Type 0`. -/
abbrev AlephOneCarrier : Type := (Cardinal.aleph 1).out

/-- Carrier of size `ℵ₂` in `Type 0`. -/
abbrev AlephTwoCarrier : Type := (Cardinal.aleph 2).out

/-- The `(ℵ₁, ℵ₂)` cocountable–co-`ℵ₁` P-space: one non-isolated point `pt` adjoined to a
discrete product `A₁ × A₂` of sizes `ℵ₁` and `ℵ₂`. -/
inductive OmegaOneOmegaTwoPSpace : Type
  | pt : OmegaOneOmegaTwoPSpace
  | pair : AlephOneCarrier → AlephTwoCarrier → OmegaOneOmegaTwoPSpace

namespace OmegaOneOmegaTwoPSpace

private lemma mk_alephOneCarrier : Cardinal.mk AlephOneCarrier = Cardinal.aleph 1 :=
  Cardinal.mk_out (Cardinal.aleph 1)

private lemma mk_alephTwoCarrier : Cardinal.mk AlephTwoCarrier = Cardinal.aleph 2 :=
  Cardinal.mk_out (Cardinal.aleph 2)

/-- Open sets of `OmegaOneOmegaTwoPSpace`. -/
def IsOpenSet (U : Set OmegaOneOmegaTwoPSpace) : Prop :=
  pt ∈ U →
    ∃ (C₁ : Set AlephOneCarrier) (C₂ : Set AlephTwoCarrier),
      C₁.Countable ∧ Cardinal.mk C₂ ≤ Cardinal.aleph 1 ∧
      ∀ a₁ a₂, a₁ ∉ C₁ → a₂ ∉ C₂ → pair a₁ a₂ ∈ U

instance instTopologicalSpace : TopologicalSpace OmegaOneOmegaTwoPSpace where
  IsOpen := IsOpenSet
  isOpen_univ _ := ⟨∅, ∅, countable_empty, by simp, fun _ _ _ _ ↦ trivial⟩
  isOpen_inter U V hU hV hpt := by
    obtain ⟨C₁, C₂, hC₁, hC₂, hUV₁⟩ := hU hpt.1
    obtain ⟨D₁, D₂, hD₁, hD₂, hUV₂⟩ := hV hpt.2
    refine ⟨C₁ ∪ D₁, C₂ ∪ D₂, hC₁.union hD₁, ?_, fun a₁ a₂ h1 h2 ↦
      ⟨hUV₁ a₁ a₂ (fun h ↦ h1 (Or.inl h)) (fun h ↦ h2 (Or.inl h)),
       hUV₂ a₁ a₂ (fun h ↦ h1 (Or.inr h)) (fun h ↦ h2 (Or.inr h))⟩⟩
    calc Cardinal.mk ↑(C₂ ∪ D₂) ≤ Cardinal.mk C₂ + Cardinal.mk D₂ := Cardinal.mk_union_le C₂ D₂
      _ ≤ Cardinal.aleph 1 + Cardinal.aleph 1 := add_le_add hC₂ hD₂
      _ = Cardinal.aleph 1 := Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)
  isOpen_sUnion S hS hpt := by
    rcases mem_sUnion.mp hpt with ⟨U, hUS, hptU⟩
    obtain ⟨C₁, C₂, hC₁, hC₂, hU⟩ := hS U hUS hptU
    exact ⟨C₁, C₂, hC₁, hC₂, fun a₁ a₂ h1 h2 ↦ mem_sUnion.mpr ⟨U, hUS, hU a₁ a₂ h1 h2⟩⟩

lemma isOpen_of_notMem_pt {U : Set OmegaOneOmegaTwoPSpace} (h : pt ∉ U) : IsOpen U :=
  fun hpt ↦ (h hpt).elim

lemma isClosed_of_mem_pt {U : Set OmegaOneOmegaTwoPSpace} (hpt : pt ∈ U) : IsClosed U := by
  rw [← isOpen_compl_iff]
  exact isOpen_of_notMem_pt (fun h ↦ h hpt)

lemma isClopen_of_isOpen_mem_pt {U : Set OmegaOneOmegaTwoPSpace} (hU : IsOpen U) (hpt : pt ∈ U) :
    IsClopen U :=
  ⟨isClosed_of_mem_pt hpt, hU⟩

lemma isClopen_pair_singleton (a₁ : AlephOneCarrier) (a₂ : AlephTwoCarrier) :
    IsClopen ({pair a₁ a₂} : Set OmegaOneOmegaTwoPSpace) := by
  refine ⟨?_, isOpen_of_notMem_pt (fun h ↦ nomatch h)⟩
  rw [← isOpen_compl_iff]
  intro _
  refine ⟨{a₁}, ∅, countable_singleton a₁, by simp, fun x y hx _ hEq ↦ ?_⟩
  cases hEq
  exact hx rfl

private lemma continuous_clopen_indicator {V : Set OmegaOneOmegaTwoPSpace} (hV : IsClopen V)
    [DecidablePred (· ∈ V)] :
    Continuous (fun y : OmegaOneOmegaTwoPSpace ↦ if y ∈ V then (0 : unitInterval) else 1) := by
  rw [continuous_def]
  intro s _
  by_cases h0 : (0 : unitInterval) ∈ s <;> by_cases h1 : (1 : unitInterval) ∈ s
  · convert isOpen_univ
    ext y; simp only [mem_preimage, mem_univ, iff_true]; split_ifs <;> assumption
  · convert hV.isOpen
    ext y; simp only [mem_preimage]; split_ifs with hy <;> simp [hy, h0, h1]
  · convert hV.isClosed.isOpen_compl
    ext y; simp only [mem_preimage, mem_compl_iff]; split_ifs with hy <;> simp [hy, h0, h1]
  · convert isOpen_empty
    ext y; simp only [mem_preimage, mem_empty_iff_false, iff_false]; split_ifs <;> assumption

/-- `OmegaOneOmegaTwoPSpace` is `T₁`. -/
instance instT1Space : T1Space OmegaOneOmegaTwoPSpace := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | pt => exact isClosed_of_mem_pt rfl
  | pair a₁ a₂ => exact (isClopen_pair_singleton a₁ a₂).isClosed

/-- `OmegaOneOmegaTwoPSpace` is Hausdorff. -/
instance instT2Space : T2Space OmegaOneOmegaTwoPSpace := by
  refine ⟨fun x y hxy ↦ ?_⟩
  cases x with
  | pair a₁ a₂ =>
    refine ⟨{pair a₁ a₂}, {pair a₁ a₂}ᶜ,
      (isClopen_pair_singleton a₁ a₂).isOpen, (isClopen_pair_singleton a₁ a₂).isClosed.isOpen_compl,
      rfl, fun h ↦ hxy h.symm, disjoint_compl_right⟩
  | pt =>
    cases y with
    | pt => exact (hxy rfl).elim
    | pair a₁ a₂ =>
      refine ⟨{pair a₁ a₂}ᶜ, {pair a₁ a₂},
        (isClopen_pair_singleton a₁ a₂).isClosed.isOpen_compl,
        (isClopen_pair_singleton a₁ a₂).isOpen,
        (fun h ↦ by cases h), rfl, disjoint_compl_left⟩

/-- `OmegaOneOmegaTwoPSpace` is regular. -/
instance instRegularSpace : RegularSpace OmegaOneOmegaTwoPSpace := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x s hs ↦ ?_
  rw [mem_nhds_iff] at hs
  obtain ⟨U, hUs, hUopen, hxU⟩ := hs
  cases x with
  | pt =>
    exact ⟨U, hUopen.mem_nhds hxU, isClosed_of_mem_pt hxU, hUs⟩
  | pair a₁ a₂ =>
    exact ⟨{pair a₁ a₂}, (isClopen_pair_singleton a₁ a₂).isOpen.mem_nhds rfl,
      (isClopen_pair_singleton a₁ a₂).isClosed, (singleton_subset_iff.mpr hxU).trans hUs⟩

/-- `OmegaOneOmegaTwoPSpace` is `T₂.₅`. -/
theorem t25Space : T25Space OmegaOneOmegaTwoPSpace := inferInstance

/-- `OmegaOneOmegaTwoPSpace` is completely regular. -/
theorem completelyRegularSpace : CompletelyRegularSpace OmegaOneOmegaTwoPSpace := by
  classical
  refine ⟨fun x s hs hxs ↦ ?_⟩
  have hUopen : IsOpen sᶜ := hs.isOpen_compl
  have hcl : ∃ V : Set OmegaOneOmegaTwoPSpace, IsClopen V ∧ x ∈ V ∧ V ⊆ sᶜ := by
    cases x with
    | pt => exact ⟨sᶜ, isClopen_of_isOpen_mem_pt hUopen hxs, hxs, Subset.rfl⟩
    | pair a₁ a₂ =>
      exact ⟨{pair a₁ a₂}, isClopen_pair_singleton a₁ a₂, rfl, singleton_subset_iff.mpr hxs⟩
  obtain ⟨V, hVcl, hxV, hVs⟩ := hcl
  refine ⟨fun y ↦ if y ∈ V then (0 : unitInterval) else 1,
    continuous_clopen_indicator hVcl, by simp [hxV], fun y hy ↦ ?_⟩
  have hyV : y ∉ V := fun h ↦ hVs h hy
  simp [hyV]

/-- `OmegaOneOmegaTwoPSpace` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace OmegaOneOmegaTwoPSpace := by
  classical
  refine ⟨fun x y hxy ↦ ?_⟩
  have hsep : ∃ V : Set OmegaOneOmegaTwoPSpace, IsClopen V ∧ x ∈ V ∧ y ∉ V := by
    cases x with
    | pair a₁ a₂ =>
      exact ⟨{pair a₁ a₂}, isClopen_pair_singleton a₁ a₂, rfl, fun h ↦ hxy h.symm⟩
    | pt =>
      cases y with
      | pt => exact (hxy rfl).elim
      | pair a₁ a₂ =>
        exact ⟨{pair a₁ a₂}ᶜ, (isClopen_pair_singleton a₁ a₂).compl,
          (fun h ↦ by cases h), fun h ↦ h rfl⟩
  obtain ⟨V, hVcl, hxV, hyV⟩ := hsep
  exact ⟨⟨fun z ↦ if z ∈ V then (0 : unitInterval) else 1, continuous_clopen_indicator hVcl⟩,
    by simp [hxV], by simp [hyV]⟩

/-- `OmegaOneOmegaTwoPSpace` is semiregular. -/
theorem semiregularSpace : SemiregularSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro s hs
    rw [← hs]
    exact isOpen_interior
  · intro x U hxU hU
    cases x with
    | pt =>
      have hcl := isClopen_of_isOpen_mem_pt hU hxU
      exact ⟨U, by change interior (closure U) = U; rw [hcl.isClosed.closure_eq, hU.interior_eq],
        hxU, Subset.rfl⟩
    | pair a₁ a₂ =>
      have hcl := isClopen_pair_singleton a₁ a₂
      exact ⟨{pair a₁ a₂}, by
        change interior (closure {pair a₁ a₂}) = {pair a₁ a₂}
        rw [hcl.isClosed.closure_eq, hcl.isOpen.interior_eq],
        rfl, singleton_subset_iff.mpr hxU⟩

/-- `OmegaOneOmegaTwoPSpace` is totally disconnected. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  by_contra hxy
  have hsep : ∃ V : Set OmegaOneOmegaTwoPSpace, IsClopen V ∧ x ∈ V ∧ y ∉ V := by
    cases x with
    | pair a₁ a₂ =>
      exact ⟨{pair a₁ a₂}, isClopen_pair_singleton a₁ a₂, rfl, fun h ↦ hxy h.symm⟩
    | pt =>
      cases y with
      | pt => exact (hxy rfl).elim
      | pair a₁ a₂ =>
        exact ⟨{pair a₁ a₂}ᶜ, (isClopen_pair_singleton a₁ a₂).compl,
          (fun h ↦ by cases h), fun h ↦ h rfl⟩
  obtain ⟨V, hVcl, hxV, hyV⟩ := hsep
  have hsub : s ⊆ V ∪ Vᶜ := fun z _ ↦ em (z ∈ V)
  obtain ⟨z, _, hzV, hzVc⟩ :=
    hs V Vᶜ hVcl.isOpen hVcl.isClosed.isOpen_compl hsub ⟨x, hx, hxV⟩ ⟨y, hy, hyV⟩
  exact hzVc hzV

/-- `OmegaOneOmegaTwoPSpace` is completely normal (`T₅`). -/
theorem completelyNormalSpace : CompletelyNormalSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  rw [Filter.disjoint_iff]
  by_cases hptA : pt ∈ closure A
  · have hptnB : pt ∉ B := fun h ↦ Set.disjoint_left.mp hAB hptA h
    refine ⟨(closure B)ᶜ, isClosed_closure.isOpen_compl.mem_nhdsSet.mpr ?_,
      B, (isOpen_of_notMem_pt hptnB).mem_nhdsSet.mpr Subset.rfl,
      Disjoint.mono_left (compl_subset_compl.mpr subset_closure) disjoint_compl_left⟩
    intro x hxA hxclB
    exact Set.disjoint_left.mp hBA hxA hxclB
  · have hptnA : pt ∉ A := fun h ↦ hptA (subset_closure h)
    refine ⟨A, (isOpen_of_notMem_pt hptnA).mem_nhdsSet.mpr Subset.rfl,
      (closure A)ᶜ, isClosed_closure.isOpen_compl.mem_nhdsSet.mpr ?_,
      Disjoint.mono_right (compl_subset_compl.mpr subset_closure) disjoint_compl_right⟩
    intro x hxB hxclA
    exact Set.disjoint_left.mp hAB hxclA hxB

/-- `OmegaOneOmegaTwoPSpace` is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace OmegaOneOmegaTwoPSpace := by
  classical
  refine ⟨fun S ↦ ⟨fun α s hs hcov ↦ ?_⟩⟩
  have hmem : ∀ x : S, ∃ a : α, x ∈ s a := fun x ↦ by
    have : x ∈ ⋃ a, s a := hcov ▸ mem_univ x
    exact mem_iUnion.mp this
  by_cases hptS : pt ∈ S
  · let ptS : S := ⟨pt, hptS⟩
    let a₀ : α := (hmem ptS).choose
    have hpt_mem : ptS ∈ s a₀ := (hmem ptS).choose_spec
    let t : α → Set S := fun a ↦
      if a = a₀ then s a₀ else {x : S | x ∉ s a₀ ∧ (hmem x).choose = a}
    refine ⟨α, t, ?_, ?_, ?_, ?_⟩
    · intro a
      dsimp only [t]
      split_ifs with ha
      · exact hs a₀
      · rw [isOpen_induced_iff]
        refine ⟨Subtype.val '' {x : S | x ∉ s a₀ ∧ (hmem x).choose = a},
          isOpen_of_notMem_pt ?_, ?_⟩
        · rintro ⟨x, ⟨hxnot, _⟩, hxpt⟩
          have : x = ptS := Subtype.ext hxpt
          exact hxnot (this ▸ hpt_mem)
        · ext x
          simp only [mem_preimage, mem_image, Subtype.val_injective.eq_iff, exists_eq_right]
    · rw [eq_univ_iff_forall]
      intro x
      by_cases hx : x ∈ s a₀
      · exact mem_iUnion.mpr ⟨a₀, by simp [t, hx]⟩
      · refine mem_iUnion.mpr ⟨(hmem x).choose, ?_⟩
        dsimp only [t]
        split_ifs with h
        · exfalso; exact hx (h ▸ (hmem x).choose_spec)
        · exact ⟨hx, rfl⟩
    · intro x
      by_cases hx : x ∈ s a₀
      · refine ⟨s a₀, (hs a₀).mem_nhds hx, (Set.finite_singleton a₀).subset ?_⟩
        rintro a ⟨y, hy1, hy2⟩
        rw [mem_singleton_iff]
        by_contra hne
        dsimp only [t] at hy1
        simp only [hne, ↓reduceIte] at hy1
        exact hy1.1 hy2
      · have hopen_x : IsOpen ({x} : Set S) := by
          rw [isOpen_induced_iff]
          refine ⟨{x.val}, isOpen_of_notMem_pt ?_, ?_⟩
          · intro hptx
            have : x = ptS := Subtype.ext (mem_singleton_iff.mp hptx).symm
            exact hx (this ▸ hpt_mem)
          · ext y; simp [Subtype.ext_iff]
        refine ⟨{x}, hopen_x.mem_nhds rfl, (Set.finite_singleton (hmem x).choose).subset ?_⟩
        rintro a ⟨y, hy1, hy2⟩
        rw [mem_singleton_iff] at hy2
        subst hy2
        dsimp only [t] at hy1
        split_ifs at hy1 with h
        · exact (hx hy1).elim
        · exact mem_singleton_iff.mpr hy1.2.symm
    · intro a
      refine ⟨a, fun x hx ↦ ?_⟩
      dsimp only [t] at hx
      split_ifs at hx with h
      · exact h ▸ hx
      · exact hx.2 ▸ (hmem x).choose_spec
  · have hdisc : DiscreteTopology S := by
      rw [discreteTopology_iff_isOpen_singleton]
      intro x
      rw [isOpen_induced_iff]
      refine ⟨{x.val}, isOpen_of_notMem_pt (fun h ↦ hptS (mem_singleton_iff.mp h ▸ x.property)), ?_⟩
      ext y; simp [Subtype.ext_iff]
    let f : S → α := fun x ↦ (hmem x).choose
    refine ⟨α, fun a ↦ {x | f x = a}, fun _ ↦ isOpen_discrete _, ?_, ?_, ?_⟩
    · rw [eq_univ_iff_forall]; intro x; exact mem_iUnion.mpr ⟨f x, rfl⟩
    · intro x
      refine ⟨{x}, (isOpen_discrete {x}).mem_nhds rfl, (Set.finite_singleton (f x)).subset ?_⟩
      rintro a ⟨y, hy1, hy2⟩
      rw [mem_singleton_iff] at hy2
      subst hy2
      exact mem_singleton_iff.mpr hy1.symm
    · intro a
      exact ⟨a, fun x hx ↦ hx ▸ (hmem x).choose_spec⟩

/-- `OmegaOneOmegaTwoPSpace` is fully `T₄`. -/
theorem fullyT4Space : FullyT4Space OmegaOneOmegaTwoPSpace := by
  refine ⟨fun U hU hcov ↦ ?_⟩
  have hpt : pt ∈ ⋃₀ U := hcov ▸ mem_univ pt
  rcases mem_sUnion.mp hpt with ⟨u₀, hu₀U, hptu₀⟩
  let V : Set (Set OmegaOneOmegaTwoPSpace) :=
    insert u₀ ((fun x ↦ ({x} : Set OmegaOneOmegaTwoPSpace)) '' u₀ᶜ)
  refine ⟨V, ?_, ?_, ?_⟩
  · rintro v (hv | ⟨x, hxu₀, rfl⟩)
    · rw [hv]; exact hU u₀ hu₀U
    · exact isOpen_of_notMem_pt (fun h ↦ hxu₀ (mem_singleton_iff.mp h ▸ hptu₀))
  · rw [eq_univ_iff_forall]
    intro x
    by_cases hx : x ∈ u₀
    · exact mem_sUnion.mpr ⟨u₀, mem_insert u₀ _, hx⟩
    · exact mem_sUnion.mpr ⟨{x}, mem_insert_of_mem _ ⟨x, hx, rfl⟩, rfl⟩
  · intro x
    by_cases hx : x ∈ u₀
    · refine ⟨u₀, hu₀U, fun v hv hxv ↦ ?_⟩
      rcases hv with rfl | ⟨y, hyu₀, rfl⟩
      · exact Subset.rfl
      · exact (hyu₀ (mem_singleton_iff.mp hxv ▸ hx)).elim
    · have hxU : x ∈ ⋃₀ U := hcov ▸ mem_univ x
      rcases mem_sUnion.mp hxU with ⟨u, huU, hxu⟩
      refine ⟨u, huU, fun v hv hxv ↦ ?_⟩
      rcases hv with rfl | ⟨y, _, rfl⟩
      · exact (hx hxv).elim
      · exact singleton_subset_iff.mpr (mem_singleton_iff.mp hxv ▸ hxu)

/-- `OmegaOneOmegaTwoPSpace` is scattered. -/
theorem scatteredSpace : ScatteredSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨fun s hs ↦ Set.eq_empty_iff_forall_notMem.mpr fun x hxs ↦ ?_⟩
  by_cases hpair : ∃ a₁ a₂, pair a₁ a₂ ∈ s
  · obtain ⟨a₁, a₂, hmem⟩ := hpair
    have hacc : AccPt (pair a₁ a₂) (𝓟 s) := hs _ hmem
    have h1 : ({pair a₁ a₂} : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] (pair a₁ a₂) :=
      nhdsWithin_le_nhds ((isClopen_pair_singleton a₁ a₂).isOpen.mem_nhds rfl)
    have h2 : ({pair a₁ a₂}ᶜ : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] (pair a₁ a₂) :=
      self_mem_nhdsWithin
    have hempty : (∅ : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] (pair a₁ a₂) ⊓ 𝓟 s := by
      have h3 := inter_mem h1 h2
      rw [inter_compl_self] at h3
      exact mem_inf_of_left h3
    exact @Filter.empty_notMem _ (𝓝[≠] (pair a₁ a₂) ⊓ 𝓟 s) hacc hempty
  · push Not at hpair
    have hs_sub : s ⊆ {pt} := by
      intro y hys
      cases y with
      | pt => rfl
      | pair a₁ a₂ => exact (hpair a₁ a₂ hys).elim
    have hxe : x = pt := hs_sub hxs
    subst hxe
    have hacc : AccPt pt (𝓟 s) := hs pt hxs
    have hempty : (∅ : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] pt ⊓ 𝓟 s := by
      have h1 : ({pt}ᶜ : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] pt := self_mem_nhdsWithin
      have h2 : ({pt} : Set OmegaOneOmegaTwoPSpace) ∈ 𝓟 s := mem_principal.mpr hs_sub
      have h3 : ({pt}ᶜ ∩ {pt} : Set OmegaOneOmegaTwoPSpace) ∈ 𝓝[≠] pt ⊓ 𝓟 s :=
        inter_mem_inf h1 h2
      rwa [compl_inter_self] at h3
    exact @Filter.empty_notMem _ (𝓝[≠] pt ⊓ 𝓟 s) hacc hempty

/-- `OmegaOneOmegaTwoPSpace` is a P-space. -/
theorem pSpace : PSpace OmegaOneOmegaTwoPSpace := by
  refine ⟨fun s hs ↦ ?_⟩
  rw [isGδ_iff_eq_iInter_nat] at hs
  obtain ⟨U, hUopen, rfl⟩ := hs
  intro hpt
  rw [mem_iInter] at hpt
  have hpick : ∀ n : ℕ, ∃ (C₁ : Set AlephOneCarrier) (C₂ : Set AlephTwoCarrier),
      C₁.Countable ∧ Cardinal.mk C₂ ≤ Cardinal.aleph 1 ∧
      ∀ a₁ a₂, a₁ ∉ C₁ → a₂ ∉ C₂ → pair a₁ a₂ ∈ U n :=
    fun n ↦ hUopen n (hpt n)
  let C₁ : ℕ → Set AlephOneCarrier := fun n ↦ (hpick n).choose
  let C₂ : ℕ → Set AlephTwoCarrier := fun n ↦ (hpick n).choose_spec.choose
  refine ⟨⋃ n, C₁ n, ⋃ n, C₂ n, countable_iUnion fun n ↦ (hpick n).choose_spec.choose_spec.1,
    ?_, fun a₁ a₂ h1 h2 ↦ mem_iInter.mpr fun n ↦
      (hpick n).choose_spec.choose_spec.2.2 a₁ a₂
        (fun h ↦ h1 (mem_iUnion.mpr ⟨n, h⟩))
        (fun h ↦ h2 (mem_iUnion.mpr ⟨n, h⟩))⟩
  have hsup : ⨆ n : ℕ, Cardinal.mk (C₂ n) ≤ Cardinal.aleph 1 :=
    ciSup_le fun n ↦ (hpick n).choose_spec.choose_spec.2.1
  calc Cardinal.mk ↑(⋃ n, C₂ n)
      ≤ Cardinal.mk ℕ * ⨆ n : ℕ, Cardinal.mk (C₂ n) := Cardinal.mk_iUnion_le C₂
    _ ≤ Cardinal.aleph0 * Cardinal.aleph 1 := by
        rw [Cardinal.mk_nat]
        exact mul_le_mul' le_rfl hsup
    _ = Cardinal.aleph 1 :=
        Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph 1)
          (Cardinal.aleph0_le_aleph 1) Cardinal.aleph0_ne_zero

/-- `OmegaOneOmegaTwoPSpace` is not radial. -/
theorem not_radialSpace : ¬ RadialSpace OmegaOneOmegaTwoPSpace := by
  intro hRad
  let A : Set OmegaOneOmegaTwoPSpace := {x | x ≠ pt}
  have hpt_cl : pt ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU hptU
    obtain ⟨C₁, C₂, hC₁, hC₂, hUsub⟩ := hU hptU
    have h1 : ∃ a₁ : AlephOneCarrier, a₁ ∉ C₁ := by
      by_contra hall
      push Not at hall
      have hle : Cardinal.mk AlephOneCarrier ≤ Cardinal.aleph0 := by
        have heq : C₁ = univ := eq_univ_iff_forall.mpr hall
        rw [← Cardinal.mk_univ, ← heq]
        exact Cardinal.le_aleph0_iff_set_countable.mpr hC₁
      rw [mk_alephOneCarrier] at hle
      exact not_lt_of_ge hle (by simp)
    have h2 : ∃ a₂ : AlephTwoCarrier, a₂ ∉ C₂ := by
      by_contra hall
      push Not at hall
      have hle : Cardinal.mk AlephTwoCarrier ≤ Cardinal.aleph 1 := by
        have heq : C₂ = univ := eq_univ_iff_forall.mpr hall
        rw [← Cardinal.mk_univ, ← heq]
        exact hC₂
      rw [mk_alephTwoCarrier] at hle
      exact not_lt_of_ge hle (Cardinal.aleph_lt_aleph.mpr (show (1 : Ordinal) < 2 by norm_num))
    obtain ⟨a₁, ha₁⟩ := h1
    obtain ⟨a₂, ha₂⟩ := h2
    exact ⟨pair a₁ a₂, hUsub a₁ a₂ ha₁ ha₂, fun h ↦ nomatch h⟩
  obtain ⟨S, hSne, hSlin, _, hSA, hStend⟩ := hRad.out A pt hpt_cl
  let π₁ : S → AlephOneCarrier := fun s ↦
    match h : s.val with
    | pt => (hSA s.property h).elim
    | pair a₁ _ => a₁
  let π₂ : S → AlephTwoCarrier := fun s ↦
    match h : s.val with
    | pt => (hSA s.property h).elim
    | pair _ a₂ => a₂
  have hpair_eq : ∀ s : S, s.val = pair (π₁ s) (π₂ s) := by
    rintro ⟨x, hx⟩
    cases x with
    | pt => exact (hSA hx rfl).elim
    | pair a₁ a₂ => rfl
  have havoid₁ : ∀ a₁ : AlephOneCarrier, ∃ s : S, ∀ t : S, s ≤ t → π₁ t ≠ a₁ := by
    intro a₁
    let U : Set OmegaOneOmegaTwoPSpace := {x | ∀ a₂, x ≠ pair a₁ a₂}
    have hUopen : IsOpen U := fun _ ↦
      ⟨{a₁}, ∅, countable_singleton a₁, by simp, fun x y hx _ b hEq ↦ by cases hEq; exact hx rfl⟩
    have hptU : pt ∈ U := fun _ h ↦ nomatch h
    have hev : ∀ᶠ t : S in atTop, t.val ∈ U := hStend.eventually (hUopen.mem_nhds hptU)
    rw [Filter.eventually_atTop] at hev
    obtain ⟨s, hs⟩ := hev
    refine ⟨s, fun t hst hEq ↦ ?_⟩
    have htU : t.val ∈ U := hs t hst
    exact htU (π₂ t) (by rw [hpair_eq t, hEq])
  let sfun : AlephOneCarrier → S := fun a₁ ↦ (havoid₁ a₁).choose
  have hsfun_spec : ∀ (a₁ : AlephOneCarrier) (t : S), sfun a₁ ≤ t → π₁ t ≠ a₁ :=
    fun a₁ ↦ (havoid₁ a₁).choose_spec
  have hcof : ∀ u : S, u < sfun (π₁ u) := by
    intro u
    by_contra h
    have hle : sfun (π₁ u) ≤ u := not_lt.mp h
    exact hsfun_spec (π₁ u) u hle rfl
  let C₂ : Set AlephTwoCarrier := range (fun a₁ : AlephOneCarrier ↦ π₂ (sfun a₁))
  have hC₂_card : Cardinal.mk C₂ ≤ Cardinal.aleph 1 := by
    calc Cardinal.mk C₂ ≤ Cardinal.mk AlephOneCarrier := Cardinal.mk_range_le
      _ = Cardinal.aleph 1 := mk_alephOneCarrier
  let V : Set OmegaOneOmegaTwoPSpace := {x | ∀ a₁ a₂, x = pair a₁ a₂ → a₂ ∉ C₂}
  have hVopen : IsOpen V := fun _ ↦
    ⟨∅, C₂, countable_empty, hC₂_card, fun x y _ hy a₁ a₂ hEq ↦ by cases hEq; exact hy⟩
  have hptV : pt ∈ V := fun _ _ h ↦ nomatch h
  have hev : ∀ᶠ t : S in atTop, t.val ∈ V := hStend.eventually (hVopen.mem_nhds hptV)
  rw [Filter.eventually_atTop] at hev
  obtain ⟨u, hu⟩ := hev
  let t : S := sfun (π₁ u)
  have hut : u ≤ t := (hcof u).le
  have htV : t.val ∈ V := hu t hut
  exact htV (π₁ t) (π₂ t) (hpair_eq t) ⟨π₁ u, rfl⟩

/-- `OmegaOneOmegaTwoPSpace` has cardinality at most `2 ^ 𝔠`. -/
theorem card_le_two_pow_continuum :
    Cardinal.mk OmegaOneOmegaTwoPSpace ≤ 2 ^ Cardinal.continuum := by
  let e : OmegaOneOmegaTwoPSpace ≃ Option (AlephOneCarrier × AlephTwoCarrier) := {
    toFun := fun x ↦ match x with | pt => none | pair a₁ a₂ => some (a₁, a₂)
    invFun := fun o ↦ match o with | none => pt | some (a₁, a₂) => pair a₁ a₂
    left_inv := fun x ↦ by cases x <;> rfl
    right_inv := fun o ↦ by rcases o with _ | ⟨_, _⟩ <;> rfl
  }
  have hmk : Cardinal.mk OmegaOneOmegaTwoPSpace = Cardinal.aleph 2 := by
    rw [Cardinal.mk_congr e, Cardinal.mk_option, Cardinal.mk_prod,
      mk_alephOneCarrier, mk_alephTwoCarrier, Cardinal.lift_id, Cardinal.lift_id]
    have hne1 : Cardinal.aleph 1 ≠ 0 :=
      (lt_of_lt_of_le Cardinal.aleph0_pos (Cardinal.aleph0_le_aleph 1)).ne'
    have hmul : Cardinal.aleph 1 * Cardinal.aleph 2 = Cardinal.aleph 2 :=
      Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph 2)
        (Cardinal.aleph_le_aleph.mpr (by norm_num)) hne1
    rw [hmul, Cardinal.add_one_eq (Cardinal.aleph0_le_aleph 2)]
  rw [hmk]
  have h1 : Cardinal.aleph 1 ≤ Cardinal.continuum := by
    rw [Cardinal.aleph_one_le_iff]
    exact Cardinal.aleph0_lt_continuum
  have h2 : Cardinal.aleph 2 ≤ 2 ^ Cardinal.aleph 1 := by
    have : Order.succ (Cardinal.aleph 1) = Cardinal.aleph 2 := by
      rw [Cardinal.succ_aleph]
      norm_num
    rw [← this, Order.succ_le_iff]
    exact Cardinal.cantor (Cardinal.aleph 1)
  exact h2.trans (Cardinal.power_le_power_left (by norm_num) h1)

end OmegaOneOmegaTwoPSpace

end TopologyByExample
