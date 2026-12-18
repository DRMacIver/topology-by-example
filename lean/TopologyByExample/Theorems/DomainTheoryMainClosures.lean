/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for domain-theory and non-Hausdorff base spaces

This file proves the remaining minimal main-property assertions for the sixteen base spaces
defined in `TopologyByExample.Spaces.DomainTheorySpaces` and
`TopologyByExample.Spaces.DomainTheoryFrontierSpaces`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample

/-! ### Shared helper lemmas -/

/-- Any two points related by the specialisation order are joined by a path. -/
private theorem joined_of_specLE {X : Type*} [TopologicalSpace X] {x y : X} (hxy : SpecLE x y) :
    Joined x y := by
  classical
  let f : I → X := fun t ↦ if t = 0 then x else y
  have hf : Continuous f := by
    rw [continuous_def]
    intro U hU
    by_cases hxU : x ∈ U
    · have hyU : y ∈ U := specLE_iff_forall_isOpen.1 hxy U hU hxU
      have hEq : f ⁻¹' U = univ := by
        ext t; simp only [mem_preimage, mem_univ, iff_true, f]
        split_ifs <;> assumption
      rw [hEq]; exact isOpen_univ
    · by_cases hyU : y ∈ U
      · have hEq : f ⁻¹' U = ({(0 : I)}ᶜ : Set I) := by
          ext t; simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, f]
          split_ifs with ht
          · simp only [hxU, ht, not_true_eq_false]
          · simp only [hyU, ht, not_false_eq_true]
        rw [hEq]; exact isClosed_singleton.isOpen_compl
      · have hEq : f ⁻¹' U = ∅ := by
          ext t; simp only [mem_preimage, mem_empty_iff_false, iff_false, f]
          split_ifs <;> assumption
        rw [hEq]; exact isOpen_empty
  exact ⟨⟨⟨f, hf⟩, by simp only [↓reduceIte, f], by simp only [one_ne_zero, ↓reduceIte, f]⟩⟩

/-- Any two points related by the specialisation order form a preconnected pair. -/
private theorem isPreconnected_pair_of_specLE {X : Type*} [TopologicalSpace X] {x y : X}
    (hxy : SpecLE x y) : IsPreconnected ({x, y} : Set X) := by
  intro u v hu hv _ hxu hxv
  have hyu : y ∈ u := by
    obtain ⟨a, ha, hau⟩ := hxu
    rcases ha with rfl | rfl
    · exact specLE_iff_forall_isOpen.1 hxy u hu hau
    · exact hau
  have hyv : y ∈ v := by
    obtain ⟨b, hb, hbv⟩ := hxv
    rcases hb with rfl | rfl
    · exact specLE_iff_forall_isOpen.1 hxy v hv hbv
    · exact hbv
  exact ⟨y, Or.inr rfl, hyu, hyv⟩

/-- A space with a point belonging to every nonempty open set is hyperconnected. -/
private theorem preirreducibleSpace_of_mem_every_nonempty_open {X : Type*} [TopologicalSpace X]
    (top : X) (htop : ∀ U : Set X, IsOpen U → U.Nonempty → top ∈ U) : PreirreducibleSpace X where
  isPreirreducible_univ U V hU hV hUne hVne :=
    ⟨top, trivial, htop U hU (hUne.mono inter_subset_right),
      htop V hV (hVne.mono inter_subset_right)⟩

/-- A space with a point belonging to every nonempty open set is separable. -/
private theorem separableSpace_of_mem_every_nonempty_open {X : Type*} [TopologicalSpace X]
    (top : X) (htop : ∀ U : Set X, IsOpen U → U.Nonempty → top ∈ U) : SeparableSpace X :=
  ⟨⟨{top}, countable_singleton top, dense_iff_inter_open.2 fun U hU hUne ↦
    ⟨top, htop U hU hUne, rfl⟩⟩⟩

/-- A space whose specialisation order is total is completely normal. -/
private theorem completelyNormalSpace_of_specLE_total {X : Type*} [TopologicalSpace X]
    (htot : ∀ x y : X, SpecLE x y ∨ SpecLE y x) : CompletelyNormalSpace X where
  completely_normal s t hst hts := by
    by_cases hs : s.Nonempty
    · by_cases ht : t.Nonempty
      · obtain ⟨x, hxs⟩ := hs
        obtain ⟨y, hyt⟩ := ht
        rcases htot x y with hxy | hyx
        · have hxcl : x ∈ closure t :=
            closure_mono (singleton_subset_iff.2 hyt) hxy
          exact ((Set.disjoint_left.1 hts) hxs hxcl).elim
        · have hycl : y ∈ closure s :=
            closure_mono (singleton_subset_iff.2 hxs) hyx
          exact ((Set.disjoint_left.1 hst) hycl hyt).elim
      · rw [Set.not_nonempty_iff_eq_empty.1 ht, nhdsSet_empty]
        exact disjoint_bot_right
    · rw [Set.not_nonempty_iff_eq_empty.1 hs, nhdsSet_empty]
      exact disjoint_bot_left

/-- A space with a point whose only open neighbourhood is `univ` is fully $T_4$. -/
private theorem fullyT4Space_of_bottom_open {X : Type*} [TopologicalSpace X] (bot : X)
    (hbot : ∀ U : Set X, IsOpen U → bot ∈ U → U = univ) : FullyT4Space X where
  pointStar_refinement U hU hcov := by
    have hmem : bot ∈ ⋃₀ U := hcov.symm ▸ mem_univ bot
    obtain ⟨u₀, hu₀U, hbotu₀⟩ := mem_sUnion.1 hmem
    have hu₀ : u₀ = univ := hbot u₀ (hU u₀ hu₀U) hbotu₀
    refine ⟨{univ}, fun v hv ↦ (mem_singleton_iff.1 hv).symm ▸ isOpen_univ, by simp, fun _ ↦ ?_⟩
    exact ⟨u₀, hu₀U, fun v hv _ ↦ (mem_singleton_iff.1 hv).symm ▸ hu₀.symm ▸ Subset.rfl⟩

/-- A space containing a nonempty set with no maximal element in the specialisation order is not
scattered. -/
private theorem not_scatteredSpace_of_no_max_specLE {X : Type*} [TopologicalSpace X]
    (S : Set X) (hSne : S.Nonempty)
    (hstep : ∀ x ∈ S, ∃ y ∈ S, y ≠ x ∧ SpecLE x y) : ¬ScatteredSpace X := fun h ↦ by
  have hperf : Preperfect S := fun x hxS ↦ by
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨V, hVU, hVopen, hxV⟩ := mem_nhds_iff.1 hU
    obtain ⟨y, hyS, hyx, hxy⟩ := hstep x hxS
    exact ⟨y, ⟨hVU (specLE_iff_forall_isOpen.1 hxy V hVopen hxV), hyS⟩, hyx⟩
  exact hSne.ne_empty (h.eq_empty_of_preperfect S hperf)

/-- A space containing an uncountable chain in the specialisation order has no countable dispersion
set. -/
private theorem not_hasCountableDispersionSet_of_uncountable_chain {X : Type*} [TopologicalSpace X]
    (S : Set X) (hSunc : ¬S.Countable)
    (hchain : ∀ x ∈ S, ∀ y ∈ S, SpecLE x y ∨ SpecLE y x) :
    ¬HasCountableDispersionSet X := fun ⟨D, hDcnt, hDtd⟩ ↦ by
  have hdiff_unc : ¬(S \ D).Countable := fun h ↦
    hSunc ((h.union hDcnt).mono fun x hx ↦ by
      by_cases hxD : x ∈ D
      · exact Or.inr hxD
      · exact Or.inl ⟨hx, hxD⟩)
  have hdiff_ne : (S \ D).Nonempty := by
    by_contra h
    exact hdiff_unc (Set.not_nonempty_iff_eq_empty.1 h ▸ countable_empty)
  obtain ⟨x, hxS, hxD⟩ := hdiff_ne
  have hdiff2_ne : ((S \ D) \ {x}).Nonempty := by
    by_contra h
    have hsub : S \ D ⊆ {x} := sdiff_eq_empty.1 (Set.not_nonempty_iff_eq_empty.1 h)
    exact hdiff_unc ((countable_singleton x).mono hsub)
  obtain ⟨y, ⟨hyS, hyD⟩, hyx⟩ := hdiff2_ne
  have hpre : IsPreconnected ({x, y} : Set X) := by
    rcases hchain x hxS y hyS with hxy | hyx'
    · exact isPreconnected_pair_of_specLE hxy
    · rw [pair_comm]; exact isPreconnected_pair_of_specLE hyx'
  have hsub : ({x, y} : Set X) ⊆ Dᶜ := by
    rintro z (rfl | rfl) <;> assumption
  exact hyx (hDtd {x, y} hsub hpre (Or.inr rfl) (Or.inl rfl))

/-- A hyperconnected space with two disjoint nonempty closed sets is not normal. -/
private theorem not_normalSpace_of_hyperconnected_disjoint_closed {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] {F₁ F₂ : Set X} (hF₁ : IsClosed F₁) (hF₂ : IsClosed F₂)
    (h1 : F₁.Nonempty) (h2 : F₂.Nonempty) (hdisj : Disjoint F₁ F₂) : ¬NormalSpace X := fun h ↦ by
  obtain ⟨U, V, hU, hV, hF₁U, hF₂V, hUV⟩ := h.normal F₁ F₂ hF₁ hF₂ hdisj
  obtain ⟨x, _, hxU, hxV⟩ :=
    PreirreducibleSpace.isPreirreducible_univ U V hU hV
      (by obtain ⟨a, ha⟩ := h1; exact ⟨a, trivial, hF₁U ha⟩)
      (by obtain ⟨b, hb⟩ := h2; exact ⟨b, trivial, hF₂V hb⟩)
  exact Set.disjoint_left.1 hUV hxU hxV

/-- A space admitting a countable family of open dense sets with empty intersection is meagre
(not of second category). -/
private theorem not_secondCategory_of_open_dense_iInter_empty {X : Type*} [TopologicalSpace X]
    (U : ℕ → Set X) (hopen : ∀ n, IsOpen (U n)) (hdense : ∀ n, Dense (U n))
    (hinter : (⋂ n, U n) = ∅) : ¬¬IsMeagre (univ : Set X) := by
  push Not
  have huniv : (univ : Set X) = ⋃ n, (U n)ᶜ := by
    rw [← compl_iInter, hinter, compl_empty]
  rw [huniv]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  rw [IsNowhereDense, (hopen n).isClosed_compl.closure_eq, interior_compl, (hdense n).closure_eq,
    compl_univ]

/-- Every antitone `OmegaOne`-indexed family of open subsets of the unit interval `I` is eventually
constant. -/
private theorem exists_eventually_eq_of_antitone_isOpen_unitInterval
    (U : OmegaOne → Set I) (hopen : ∀ α, IsOpen (U α)) (hanti : Antitone U) :
    ∃ β₀ : OmegaOne, ∀ α ≥ β₀, U α = U β₀ := by
  classical
  obtain ⟨ℬ, hℬcnt, _, hℬbasis⟩ := exists_countable_basis I
  let M : ℬ → OmegaOne := fun B ↦
    if h : ∃ β : OmegaOne, ¬ (B.val ⊆ U β) then h.choose else ⊥
  have : Countable ℬ := hℬcnt.to_subtype
  obtain ⟨β₀, hβ₀⟩ := OmegaOne.bddAbove_of_countable (countable_range M)
  refine ⟨β₀, fun α hα ↦ subset_antisymm (hanti hα) fun t ht ↦ ?_⟩
  obtain ⟨B, hBℬ, htB, hBU⟩ := hℬbasis.exists_subset_of_mem_open ht (hopen β₀)
  by_contra htnot
  have hex : ∃ β : OmegaOne, ¬ (B ⊆ U β) := ⟨α, fun hsub ↦ htnot (hsub htB)⟩
  have hnot : ¬ (B ⊆ U (M ⟨B, hBℬ⟩)) := by
    simp only [M, hex, ↓reduceDIte]
    exact hex.choose_spec
  have hle : M ⟨B, hBℬ⟩ ≤ β₀ := hβ₀ ⟨⟨B, hBℬ⟩, rfl⟩
  exact hnot (hBU.trans (hanti hle))

/-- If `X` maps to `Option OmegaOne` with countable fibres and open upper tails
`{x | f x = none ∨ ∃ α, f x = some α ∧ β < α}`, then no continuous map `I → X` is injective. -/
private theorem not_injective_continuous_unitInterval_of_omegaOne_tails
    {X : Type*} [TopologicalSpace X] (f : X → Option OmegaOne)
    (htail : ∀ β : OmegaOne, IsOpen {x : X | f x = none ∨ ∃ α : OmegaOne, f x = some α ∧ β < α})
    (hfib : ∀ c : Option OmegaOne, (f ⁻¹' {c}).Countable)
    {γ : I → X} (hγcont : Continuous γ) (hγinj : Function.Injective γ) : False := by
  let U : OmegaOne → Set I :=
    fun β ↦ γ ⁻¹' {x : X | f x = none ∨ ∃ α : OmegaOne, f x = some α ∧ β < α}
  have hUopen : ∀ β, IsOpen (U β) := fun β ↦ (htail β).preimage hγcont
  have hUanti : Antitone U := fun β₁ β₂ hle t ht ↦ by
    rcases ht with h | ⟨α, hα, hlt⟩
    · exact Or.inl h
    · exact Or.inr ⟨α, hα, lt_of_le_of_lt hle hlt⟩
  obtain ⟨β₀, hβ₀⟩ := exists_eventually_eq_of_antitone_isOpen_unitInterval U hUopen hUanti
  have hbound : ∀ t : I, ∀ α : OmegaOne, f (γ t) = some α → α ≤ β₀ := by
    intro t α hα
    by_contra hlt
    push Not at hlt
    have ht0 : t ∈ U β₀ := Or.inr ⟨α, hα, hlt⟩
    rw [← hβ₀ α (le_of_lt hlt)] at ht0
    rcases ht0 with hnone | ⟨α', hα', hlt'⟩
    · exact Option.some_ne_none α (hα.symm.trans hnone)
    · have hEq : α' = α := Option.some.inj (hα'.symm.trans hα)
      exact lt_irrefl α (hEq ▸ hlt')
  have hIic_cnt : (Set.Iic β₀).Countable := OmegaOne.countable_Iic β₀
  have hvals_cnt : (insert (none : Option OmegaOne) (some '' Set.Iic β₀)).Countable :=
    (hIic_cnt.image some).insert none
  have hrange_sub : range γ ⊆ ⋃ c ∈ insert (none : Option OmegaOne) (some '' Set.Iic β₀),
      f ⁻¹' {c} := by
    rintro _ ⟨t, rfl⟩
    cases hft : f (γ t) with
    | none => exact mem_biUnion (mem_insert _ _) hft
    | some α =>
      exact mem_biUnion (mem_insert_of_mem _ ⟨α, hbound t α hft, rfl⟩) hft
  have hrange_cnt : (range γ).Countable :=
    (hvals_cnt.biUnion fun c _ ↦ hfib c).mono hrange_sub
  have hI_cnt : (univ : Set I).Countable := by
    have hEq : γ ⁻¹' range γ = univ := preimage_range γ
    rw [← hEq]
    exact hrange_cnt.preimage hγinj
  have : Countable I := Set.countable_univ_iff.1 hI_cnt
  have hI_le : #I ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_Icc_real zero_lt_one] at hI_le
  exact not_lt_of_ge hI_le Cardinal.aleph0_lt_continuum

/-! ### 1. `NatUpperSpace` (2 assertions) -/

/-- `NatUpperSpace` is hyperconnected. -/
theorem natUpperSpace_preirreducibleSpace : PreirreducibleSpace NatUpperSpace where
  isPreirreducible_univ U V hU hV hUne hVne := by
    rcases hU with rfl | ⟨m, rfl⟩
    · simp only [subset_univ, inf_of_le_right, Set.not_nonempty_empty] at hUne
    · rcases hV with rfl | ⟨n, rfl⟩
      · simp only [subset_univ, inf_of_le_right, Set.not_nonempty_empty] at hVne
      · exact ⟨⟨max m n⟩, trivial, le_max_left m n, le_max_right m n⟩

/-- `NatUpperSpace` is completely normal. -/
theorem natUpperSpace_completelyNormalSpace : CompletelyNormalSpace NatUpperSpace :=
  completelyNormalSpace_of_specLE_total fun x y ↦ by
    rcases le_total x.val y.val with h | h
    · exact Or.inl (NatUpperSpace.specLE_iff.2 h)
    · exact Or.inr (NatUpperSpace.specLE_iff.2 h)

/-! ### 2. `NatTopScottSpace` (3 assertions) -/

/-- `NatTopScottSpace` is hyperconnected. -/
theorem natTopScottSpace_preirreducibleSpace : PreirreducibleSpace NatTopScottSpace :=
  preirreducibleSpace_of_mem_every_nonempty_open ⟨⊤⟩ fun U hU hUne ↦ by
    rcases hU with rfl | ⟨n, rfl⟩
    · exact (hUne.ne_empty rfl).elim
    · exact (le_top : (n : WithTop ℕ) ≤ ⊤)

/-- `NatTopScottSpace` is completely normal. -/
theorem natTopScottSpace_completelyNormalSpace : CompletelyNormalSpace NatTopScottSpace :=
  completelyNormalSpace_of_specLE_total fun x y ↦ by
    rcases le_total x.val y.val with h | h
    · exact Or.inl (NatTopScottSpace.specLE_iff.2 h)
    · exact Or.inr (NatTopScottSpace.specLE_iff.2 h)

/-- `NatTopScottSpace` is not scattered. -/
theorem natTopScottSpace_not_scatteredSpace : ¬ScatteredSpace NatTopScottSpace :=
  not_scatteredSpace_of_no_max_specLE
    (range fun n : ℕ ↦ (⟨(n : WithTop ℕ)⟩ : NatTopScottSpace))
    ⟨⟨(0 : WithTop ℕ)⟩, 0, rfl⟩
    (by
      rintro _ ⟨n, rfl⟩
      refine ⟨⟨((n + 1 : ℕ) : WithTop ℕ)⟩, ⟨n + 1, rfl⟩, fun hEq ↦ ?_,
        NatTopScottSpace.specLE_iff.2 (WithTop.coe_le_coe.2 (Nat.le_succ n))⟩
      have := Nat.cast_injective (WithTop.coe_injective (congrArg NatTopScottSpace.val hEq))
      omega)

/-! ### 3. `NatTwoTopsAlexSpace` (4 assertions) -/

/-- `NatTwoTopsAlexSpace` is not extremally disconnected. -/
theorem natTwoTopsAlexSpace_not_extremallyDisconnected :
    ¬ExtremallyDisconnected NatTwoTopsAlexSpace := fun h ↦ by
  let U : Set NatTwoTopsAlexSpace := {⟨Sum.inr false⟩}
  have hUopen : IsOpen U := fun x hx y hxy ↦ by
    rw [mem_singleton_iff] at hx; subst hx
    rcases hxy with rfl | ⟨hL, _⟩ | ⟨_, _, h1, _, _⟩
    · rfl
    · simp only [Sum.isLeft_inr, Bool.false_eq_true] at hL
    · exact (Sum.inr_ne_inl h1).elim
  have hcl_open : IsOpen (closure U) := h.open_closure U hUopen
  have h0cl : (⟨Sum.inl 0⟩ : NatTwoTopsAlexSpace) ∈ closure U :=
    NatTwoTopsAlexSpace.specLE_iff.2 (Or.inr (Or.inl ⟨rfl, rfl⟩))
  have htrue_cl : (⟨Sum.inr true⟩ : NatTwoTopsAlexSpace) ∈ closure U :=
    hcl_open _ h0cl _ (Or.inr (Or.inl ⟨rfl, rfl⟩))
  have hVopen : IsOpen ({⟨Sum.inr true⟩} : Set NatTwoTopsAlexSpace) := fun x hx y hxy ↦ by
    rw [mem_singleton_iff] at hx; subst hx
    rcases hxy with rfl | ⟨hL, _⟩ | ⟨_, _, h1, _, _⟩
    · rfl
    · simp only [Sum.isLeft_inr, Bool.false_eq_true] at hL
    · exact (Sum.inr_ne_inl h1).elim
  obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 htrue_cl _ hVopen rfl
  rw [mem_singleton_iff] at hzV hzU
  exact Bool.false_ne_true (Sum.inr.inj (congrArg NatTwoTopsAlexSpace.val (hzU.symm.trans hzV)))

/-- `NatTwoTopsAlexSpace` is completely normal. -/
theorem natTwoTopsAlexSpace_completelyNormalSpace : CompletelyNormalSpace NatTwoTopsAlexSpace where
  completely_normal s t hst hts := by
    by_cases hsL : ∃ m : ℕ, (⟨Sum.inl m⟩ : NatTwoTopsAlexSpace) ∈ s
    · obtain ⟨m, hm⟩ := hsL
      have ht_empty : t = ∅ := by
        ext y
        simp only [mem_empty_iff_false, iff_false]
        intro hyt
        have hcomp : SpecLE (⟨Sum.inl m⟩ : NatTwoTopsAlexSpace) y ∨
            SpecLE y ⟨Sum.inl m⟩ := by
          cases hyv : y.val with
          | inr b =>
            exact Or.inl (NatTwoTopsAlexSpace.specLE_iff.2 (Or.inr (Or.inl ⟨rfl, by simp [hyv]⟩)))
          | inl n =>
            rcases le_total m n with h | h
            · exact Or.inl (NatTwoTopsAlexSpace.specLE_iff.2 (Or.inr (Or.inr ⟨m, n, rfl, hyv, h⟩)))
            · exact Or.inr (NatTwoTopsAlexSpace.specLE_iff.2 (Or.inr (Or.inr ⟨n, m, hyv, rfl, h⟩)))
        rcases hcomp with h1 | h2
        · exact Set.disjoint_left.1 hts hm (closure_mono (singleton_subset_iff.2 hyt) h1)
        · exact Set.disjoint_left.1 hst (closure_mono (singleton_subset_iff.2 hm) h2) hyt
      rw [ht_empty, nhdsSet_empty]
      exact disjoint_bot_right
    · by_cases htL : ∃ m : ℕ, (⟨Sum.inl m⟩ : NatTwoTopsAlexSpace) ∈ t
      · obtain ⟨m, hm⟩ := htL
        have hs_empty : s = ∅ := by
          ext x
          simp only [mem_empty_iff_false, iff_false]
          intro hxs
          cases hxv : x.val with
          | inl n => exact hsL ⟨n, NatTwoTopsAlexSpace.ext hxv ▸ hxs⟩
          | inr b =>
            have hle : SpecLE (⟨Sum.inl m⟩ : NatTwoTopsAlexSpace) x :=
              NatTwoTopsAlexSpace.specLE_iff.2 (Or.inr (Or.inl ⟨rfl, by simp [hxv]⟩))
            exact Set.disjoint_left.1 hst
              (closure_mono (singleton_subset_iff.2 hxs) hle) hm
        rw [hs_empty, nhdsSet_empty]
        exact disjoint_bot_left
      · have hsopen : IsOpen s := fun x hxs y hxy ↦ by
          cases hxv : x.val with
          | inl n => exact (hsL ⟨n, NatTwoTopsAlexSpace.ext hxv ▸ hxs⟩).elim
          | inr b =>
            rcases hxy with rfl | ⟨hL, _⟩ | ⟨_, _, h1, _, _⟩
            · exact hxs
            · rw [hxv] at hL; simp only [Sum.isLeft_inr, Bool.false_eq_true] at hL
            · rw [hxv] at h1; exact (Sum.inr_ne_inl h1).elim
        have htopen : IsOpen t := fun x hxt y hxy ↦ by
          cases hxv : x.val with
          | inl n => exact (htL ⟨n, NatTwoTopsAlexSpace.ext hxv ▸ hxt⟩).elim
          | inr b =>
            rcases hxy with rfl | ⟨hL, _⟩ | ⟨_, _, h1, _, _⟩
            · exact hxt
            · rw [hxv] at hL; simp only [Sum.isLeft_inr, Bool.false_eq_true] at hL
            · rw [hxv] at h1; exact (Sum.inr_ne_inl h1).elim
        exact Filter.disjoint_iff.2 ⟨s, hsopen.mem_nhdsSet.2 Subset.rfl, t,
          htopen.mem_nhdsSet.2 Subset.rfl,
          Set.disjoint_left.2 fun x hxs hxt ↦
            Set.disjoint_left.1 hts hxs (subset_closure hxt)⟩

/-- `NatTwoTopsAlexSpace` is path connected. -/
theorem natTwoTopsAlexSpace_pathPreconnectedSpace : PathPreconnectedSpace NatTwoTopsAlexSpace where
  joined x y := by
    have h0 : ∀ z : NatTwoTopsAlexSpace, Joined ⟨Sum.inl 0⟩ z := fun z ↦
      joined_of_specLE (NatTwoTopsAlexSpace.specLE_iff.2 (by
        cases hzv : z.val with
        | inr b =>
          exact Or.inr (Or.inl ⟨rfl, by simp only [hzv, Sum.isRight_inr]⟩)
        | inl n =>
          exact Or.inr (Or.inr ⟨0, n, rfl, hzv, Nat.zero_le n⟩)))
    exact (h0 x).symm.trans (h0 y)

/-- `NatTwoTopsAlexSpace` is not semiregular. -/
theorem natTwoTopsAlexSpace_not_semiregularSpace :
    ¬SemiregularSpace NatTwoTopsAlexSpace := fun h ↦ by
  let U : Set NatTwoTopsAlexSpace := {x | x ≠ ⟨Sum.inl 0⟩}
  have hUopen : IsOpen U := fun x hx y hxy hy0 ↦ by
    subst hy0
    rcases hxy with rfl | ⟨_, hR⟩ | ⟨m, n, h1, h2, hmn⟩
    · exact hx rfl
    · simp only [Sum.isRight_inl, Bool.false_eq_true] at hR
    · have hn0 : n = 0 := Sum.inl.inj h2.symm
      have hm0 : m = 0 := Nat.eq_zero_of_le_zero (hn0 ▸ hmn)
      exact hx (NatTwoTopsAlexSpace.ext (h1.trans (by rw [hm0])))
  obtain ⟨V, hVreg, h1V, hVU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show (⟨Sum.inl 1⟩ : NatTwoTopsAlexSpace) ∈ U from fun hEq ↦ by
      have := Sum.inl.inj (congrArg NatTwoTopsAlexSpace.val hEq); omega)
    hUopen
  have hVopen : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  have hclV : closure V = univ := by
    ext x
    simp only [mem_univ, iff_true]
    cases hxv : x.val with
    | inr b =>
      exact subset_closure (hVopen _ h1V _ (Or.inr (Or.inl ⟨rfl, by simp [hxv]⟩)))
    | inl n =>
      have hinr : (⟨Sum.inr false⟩ : NatTwoTopsAlexSpace) ∈ V :=
        hVopen _ h1V _ (Or.inr (Or.inl ⟨rfl, rfl⟩))
      exact closure_mono (singleton_subset_iff.2 hinr)
        (NatTwoTopsAlexSpace.specLE_iff.2 (Or.inr (Or.inl ⟨by simp [hxv], rfl⟩)))
  have hVuniv : V = univ := by rw [← hVreg, hclV, interior_univ]
  exact hVU (hVuniv.symm ▸ mem_univ (⟨Sum.inl 0⟩ : NatTwoTopsAlexSpace)) rfl

/-! ### 4. `NonCoherentAlexandrovSpace` (5 assertions) -/

/-- `NonCoherentAlexandrovSpace` is strongly connected. -/
theorem nonCoherentAlexandrovSpace_stronglyConnectedSpace :
    StronglyConnectedSpace NonCoherentAlexandrovSpace where
  apply_eq_apply f x y := by
    have hconst : ∀ z : NonCoherentAlexandrovSpace, f z = f ⟨Sum.inr 0⟩ := fun z ↦ by
      cases hzv : z.val with
      | inl b =>
        have hspec : Specializes ⟨Sum.inr 0⟩ z :=
          specLE_iff_specializes.1 (NonCoherentAlexandrovSpace.specLE_iff.2
            (Or.inr ⟨by simp only [hzv, Sum.isLeft_inl], rfl⟩))
        exact (specializes_iff_eq.1 (hspec.map f.continuous)).symm
      | inr n =>
        have h1 : f ⟨Sum.inl false⟩ = f ⟨Sum.inr n⟩ :=
          (specializes_iff_eq.1 ((specLE_iff_specializes.1 (NonCoherentAlexandrovSpace.specLE_iff.2
            (Or.inr ⟨rfl, rfl⟩))).map f.continuous)).symm
        have h2 : f ⟨Sum.inl false⟩ = f ⟨Sum.inr 0⟩ :=
          (specializes_iff_eq.1 ((specLE_iff_specializes.1 (NonCoherentAlexandrovSpace.specLE_iff.2
            (Or.inr ⟨rfl, rfl⟩))).map f.continuous)).symm
        exact (congrArg f (NonCoherentAlexandrovSpace.ext hzv)).trans (h1.symm.trans h2)
    exact (hconst x).trans (hconst y).symm

/-- `NonCoherentAlexandrovSpace` is not normal. -/
theorem nonCoherentAlexandrovSpace_not_normalSpace :
    ¬NormalSpace NonCoherentAlexandrovSpace := fun h ↦ by
  have hcl : ∀ b : Bool,
      IsClosed ({(⟨Sum.inl b⟩ : NonCoherentAlexandrovSpace)} : Set _) := fun b ↦ by
    rw [← isOpen_compl_iff]
    intro x hx y hxy hy
    rw [mem_singleton_iff] at hy; subst hy
    rcases hxy with rfl | ⟨_, hR⟩
    · exact hx rfl
    · simp only [Sum.isRight_inl, Bool.false_eq_true] at hR
  obtain ⟨U, V, hU, hV, hFU, hTV, hdisj⟩ := h.normal {⟨Sum.inl false⟩} {⟨Sum.inl true⟩}
    (hcl false) (hcl true) (disjoint_singleton.2 fun hEq ↦
      Bool.false_ne_true (Sum.inl.inj (congrArg NonCoherentAlexandrovSpace.val hEq)))
  have h0U : (⟨Sum.inr 0⟩ : NonCoherentAlexandrovSpace) ∈ U :=
    hU _ (hFU rfl) _ (Or.inr ⟨rfl, rfl⟩)
  have h0V : (⟨Sum.inr 0⟩ : NonCoherentAlexandrovSpace) ∈ V :=
    hV _ (hTV rfl) _ (Or.inr ⟨rfl, rfl⟩)
  exact Set.disjoint_left.1 hdisj h0U h0V

/-- `NonCoherentAlexandrovSpace` is not extremally disconnected. -/
theorem nonCoherentAlexandrovSpace_not_extremallyDisconnected :
    ¬ExtremallyDisconnected NonCoherentAlexandrovSpace := fun h ↦ by
  let U : Set NonCoherentAlexandrovSpace := {⟨Sum.inr 0⟩}
  have hUopen : IsOpen U := fun x hx y hxy ↦ by
    rw [mem_singleton_iff] at hx; subst hx
    rcases hxy with rfl | ⟨hL, _⟩
    · rfl
    · simp only [Sum.isLeft_inr, Bool.false_eq_true] at hL
  have hcl_open : IsOpen (closure U) := h.open_closure U hUopen
  have hFcl : (⟨Sum.inl false⟩ : NonCoherentAlexandrovSpace) ∈ closure U :=
    NonCoherentAlexandrovSpace.specLE_iff.2 (Or.inr ⟨rfl, rfl⟩)
  have h1cl : (⟨Sum.inr 1⟩ : NonCoherentAlexandrovSpace) ∈ closure U :=
    hcl_open _ hFcl _ (Or.inr ⟨rfl, rfl⟩)
  have hVopen : IsOpen ({⟨Sum.inr 1⟩} : Set NonCoherentAlexandrovSpace) := fun x hx y hxy ↦ by
    rw [mem_singleton_iff] at hx; subst hx
    rcases hxy with rfl | ⟨hL, _⟩
    · rfl
    · simp only [Sum.isLeft_inr, Bool.false_eq_true] at hL
  obtain ⟨z, hzV, hzU⟩ := mem_closure_iff.1 h1cl _ hVopen rfl
  rw [mem_singleton_iff] at hzV hzU
  have := Sum.inr.inj (congrArg NonCoherentAlexandrovSpace.val (hzU.symm.trans hzV))
  omega

/-- `NonCoherentAlexandrovSpace` is scattered. -/
theorem nonCoherentAlexandrovSpace_scatteredSpace :
    ScatteredSpace NonCoherentAlexandrovSpace where
  eq_empty_of_preperfect s hs := by
    by_contra hne
    obtain ⟨x, hxs⟩ := Set.ne_empty_iff_nonempty.1 hne
    by_cases hex : ∃ n : ℕ, (⟨Sum.inr n⟩ : NonCoherentAlexandrovSpace) ∈ s
    · obtain ⟨n, hns⟩ := hex
      have hopen : IsOpen ({⟨Sum.inr n⟩} : Set NonCoherentAlexandrovSpace) := fun a ha b hab ↦ by
        rw [mem_singleton_iff] at ha; subst ha
        rcases hab with rfl | ⟨hL, _⟩
        · rfl
        · simp only [Sum.isLeft_inr, Bool.false_eq_true] at hL
      have hacc := hs _ hns
      rw [accPt_iff_nhds] at hacc
      obtain ⟨y, ⟨hy1, _⟩, hyne⟩ := hacc _ (hopen.mem_nhds rfl)
      exact hyne (mem_singleton_iff.1 hy1)
    · cases hxv : x.val with
      | inr n => exact hex ⟨n, NonCoherentAlexandrovSpace.ext hxv ▸ hxs⟩
      | inl b =>
        let U : Set NonCoherentAlexandrovSpace := {z | NonCoherentAlexandrovSpace.ncle x z}
        have hUopen : IsOpen U := fun a ha c hac ↦ by
          rcases ha with rfl | ⟨haL, haR⟩
          · exact hac
          · rcases hac with rfl | ⟨hcL, _⟩
            · exact Or.inr ⟨haL, haR⟩
            · cases hav : a.val <;> simp [hav] at haR hcL
        have hacc := hs _ hxs
        rw [accPt_iff_nhds] at hacc
        obtain ⟨y, ⟨hyU, hys⟩, hyne⟩ := hacc U (hUopen.mem_nhds (Or.inl rfl))
        rcases hyU with rfl | ⟨_, hyR⟩
        · exact hyne rfl
        · cases hyv : y.val with
          | inl _ => simp only [hyv, Sum.isRight_inl, Bool.false_eq_true] at hyR
          | inr n => exact hex ⟨n, NonCoherentAlexandrovSpace.ext hyv ▸ hys⟩

/-- `NonCoherentAlexandrovSpace` is not semiregular. -/
theorem nonCoherentAlexandrovSpace_not_semiregularSpace :
    ¬SemiregularSpace NonCoherentAlexandrovSpace := fun h ↦ by
  let U : Set NonCoherentAlexandrovSpace := {x | x ≠ ⟨Sum.inl true⟩}
  have hUopen : IsOpen U := fun x hx y hxy hy ↦ by
    subst hy
    rcases hxy with rfl | ⟨_, hR⟩
    · exact hx rfl
    · simp only [Sum.isRight_inl, Bool.false_eq_true] at hR
  obtain ⟨V, hVreg, hFV, hVU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show (⟨Sum.inl false⟩ : NonCoherentAlexandrovSpace) ∈ U from fun hEq ↦
      Bool.false_ne_true (Sum.inl.inj (congrArg NonCoherentAlexandrovSpace.val hEq)))
    hUopen
  have hVopen : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  have hclV : closure V = univ := by
    ext x
    simp only [mem_univ, iff_true]
    cases hxv : x.val with
    | inr n => exact subset_closure (hVopen _ hFV _ (Or.inr ⟨rfl, by simp [hxv]⟩))
    | inl b =>
      have h0V : (⟨Sum.inr 0⟩ : NonCoherentAlexandrovSpace) ∈ V :=
        hVopen _ hFV _ (Or.inr ⟨rfl, rfl⟩)
      exact closure_mono (singleton_subset_iff.2 h0V)
        (NonCoherentAlexandrovSpace.specLE_iff.2 (Or.inr ⟨by simp only [hxv, Sum.isLeft_inl], rfl⟩))
  have hVuniv : V = univ := by rw [← hVreg, hclV, interior_univ]
  exact hVU (hVuniv.symm ▸ mem_univ (⟨Sum.inl true⟩ : NonCoherentAlexandrovSpace)) rfl

/-! ### 5. `UnitIntervalScottSpace` (4 assertions) -/

/-- `UnitIntervalScottSpace` is hyperconnected. -/
theorem unitIntervalScottSpace_preirreducibleSpace :
    PreirreducibleSpace UnitIntervalScottSpace :=
  preirreducibleSpace_of_mem_every_nonempty_open UnitIntervalScottSpace.one fun U hU hUne ↦ by
    rcases hU with rfl | rfl | ⟨a, rfl⟩
    · exact (hUne.ne_empty rfl).elim
    · trivial
    · obtain ⟨x, hx⟩ := hUne
      exact lt_of_lt_of_le hx x.val.property.2

/-- `UnitIntervalScottSpace` is completely normal. -/
theorem unitIntervalScottSpace_completelyNormalSpace :
    CompletelyNormalSpace UnitIntervalScottSpace :=
  completelyNormalSpace_of_specLE_total fun x y ↦ by
    rcases le_total x.val.val y.val.val with h | h
    · exact Or.inl (UnitIntervalScottSpace.specLE_iff.2 h)
    · exact Or.inr (UnitIntervalScottSpace.specLE_iff.2 h)

/-- `UnitIntervalScottSpace` is locally injectively path connected. -/
theorem unitIntervalScottSpace_locallyInjectivelyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace UnitIntervalScottSpace where
  exists_open x U hU hxU := by
    refine ⟨U, hU, hxU, Subset.rfl, ⟨fun p q hpq ↦ ?_⟩⟩
    have hval_ne : p.val.val.val ≠ q.val.val.val := fun hEq ↦
      hpq (Subtype.ext (UnitIntervalScottSpace.ext (Subtype.ext hEq)))
    let f : I → UnitIntervalScottSpace := fun t ↦
      ⟨⟨(1 - (t : ℝ)) * p.val.val.val + (t : ℝ) * q.val.val.val,
        by nlinarith [t.property.1, t.property.2, p.val.val.property.1, q.val.val.property.1],
        by nlinarith [t.property.1, t.property.2, p.val.val.property.2, q.val.val.property.2]⟩⟩
    have hf_mem : ∀ t : I, f t ∈ U := fun t ↦ by
      rcases hU with rfl | rfl | ⟨a, rfl⟩
      · exact p.property
      · trivial
      · have hp : a < p.val.val.val := p.property
        have hq : a < q.val.val.val := q.property
        change a < (1 - (t : ℝ)) * p.val.val.val + (t : ℝ) * q.val.val.val
        by_cases ht : (t : ℝ) = 0
        · rw [ht]; linarith
        · have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht)
          nlinarith [t.property.2]
    have hf_cont : Continuous f := by
      rw [continuous_def]
      intro W hW
      rcases hW with rfl | rfl | ⟨a, rfl⟩
      · exact isOpen_empty
      · exact isOpen_univ
      · have hlin : Continuous
            (fun t : I ↦ (1 - (t : ℝ)) * p.val.val.val + (t : ℝ) * q.val.val.val) := by fun_prop
        exact isOpen_lt continuous_const hlin
    have hf_inj : Function.Injective f := fun t₁ t₂ hEq ↦ by
      have hR := congrArg (fun z : UnitIntervalScottSpace ↦ z.val.val) hEq
      dsimp only [f] at hR
      have hmul : ((t₁ : ℝ) - (t₂ : ℝ)) * (q.val.val.val - p.val.val.val) = 0 := by linarith
      rcases mul_eq_zero.1 hmul with h1 | h2
      · exact Subtype.ext (by linarith)
      · exact (hval_ne (by linarith)).elim
    exact ⟨⟨⟨fun t ↦ ⟨f t, hf_mem t⟩, hf_cont.subtype_mk hf_mem⟩,
      Subtype.ext (UnitIntervalScottSpace.ext (Subtype.ext (by simp [f]))),
      Subtype.ext (UnitIntervalScottSpace.ext (Subtype.ext (by simp [f])))⟩,
      fun t₁ t₂ hEq ↦ hf_inj (congrArg Subtype.val hEq)⟩

/-- `UnitIntervalScottSpace` has no countable dispersion set. -/
theorem unitIntervalScottSpace_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet UnitIntervalScottSpace :=
  not_hasCountableDispersionSet_of_uncountable_chain univ
    (fun h ↦ UnitIntervalScottSpace.not_countable (Set.countable_univ_iff.1 h))
    fun x _ y _ ↦ by
      rcases le_total x.val.val y.val.val with h | h
      · exact Or.inl (UnitIntervalScottSpace.specLE_iff.2 h)
      · exact Or.inr (UnitIntervalScottSpace.specLE_iff.2 h)

/-! ### 6. `RealScottSpace` (4 assertions) -/

/-- `RealScottSpace` is hyperconnected. -/
theorem realScottSpace_preirreducibleSpace : PreirreducibleSpace RealScottSpace where
  isPreirreducible_univ U V hU hV hUne hVne := by
    rcases hU with rfl | rfl | ⟨a, rfl⟩
    · simp only [subset_univ, inf_of_le_right, Set.not_nonempty_empty] at hUne
    · obtain ⟨y, _, hyV⟩ := hVne; exact ⟨y, trivial, trivial, hyV⟩
    · rcases hV with rfl | rfl | ⟨b, rfl⟩
      · simp only [subset_univ, inf_of_le_right, Set.not_nonempty_empty] at hVne
      · obtain ⟨x, _, hxU⟩ := hUne; exact ⟨x, trivial, hxU, trivial⟩
      · exact ⟨⟨max a b + 1⟩, trivial,
          by change a < max a b + 1; linarith [le_max_left a b],
          by change b < max a b + 1; linarith [le_max_right a b]⟩

/-- `RealScottSpace` is completely normal. -/
theorem realScottSpace_completelyNormalSpace : CompletelyNormalSpace RealScottSpace :=
  completelyNormalSpace_of_specLE_total fun x y ↦ by
    rcases le_total x.val y.val with h | h
    · exact Or.inl (RealScottSpace.specLE_iff.2 h)
    · exact Or.inr (RealScottSpace.specLE_iff.2 h)

/-- `RealScottSpace` is locally injectively path connected. -/
theorem realScottSpace_locallyInjectivelyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace RealScottSpace where
  exists_open x U hU hxU := by
    refine ⟨U, hU, hxU, Subset.rfl, ⟨fun p q hpq ↦ ?_⟩⟩
    have hval_ne : p.val.val ≠ q.val.val := fun hEq ↦
      hpq (Subtype.ext (RealScottSpace.ext hEq))
    let f : I → RealScottSpace := fun t ↦
      ⟨(1 - (t : ℝ)) * p.val.val + (t : ℝ) * q.val.val⟩
    have hf_mem : ∀ t : I, f t ∈ U := fun t ↦ by
      rcases hU with rfl | rfl | ⟨a, rfl⟩
      · exact p.property
      · trivial
      · have hp : a < p.val.val := p.property
        have hq : a < q.val.val := q.property
        change a < (1 - (t : ℝ)) * p.val.val + (t : ℝ) * q.val.val
        by_cases ht : (t : ℝ) = 0
        · rw [ht]; linarith
        · have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 (Ne.symm ht)
          nlinarith [t.property.2]
    have hf_cont : Continuous f := by
      rw [continuous_def]
      intro W hW
      rcases hW with rfl | rfl | ⟨a, rfl⟩
      · exact isOpen_empty
      · exact isOpen_univ
      · have hlin : Continuous (fun t : I ↦ (1 - (t : ℝ)) * p.val.val + (t : ℝ) * q.val.val) :=
          by fun_prop
        exact isOpen_lt continuous_const hlin
    have hf_inj : Function.Injective f := fun t₁ t₂ hEq ↦ by
      have hR := congrArg RealScottSpace.val hEq
      dsimp only [f] at hR
      have hmul : ((t₁ : ℝ) - (t₂ : ℝ)) * (q.val.val - p.val.val) = 0 := by linarith
      rcases mul_eq_zero.1 hmul with h1 | h2
      · exact Subtype.ext (by linarith)
      · exact (hval_ne (by linarith)).elim
    exact ⟨⟨⟨fun t ↦ ⟨f t, hf_mem t⟩, hf_cont.subtype_mk hf_mem⟩,
      Subtype.ext (RealScottSpace.ext (by simp [f])),
      Subtype.ext (RealScottSpace.ext (by simp [f]))⟩,
      fun t₁ t₂ hEq ↦ hf_inj (congrArg Subtype.val hEq)⟩

/-- `RealScottSpace` has no countable dispersion set. -/
theorem realScottSpace_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet RealScottSpace :=
  not_hasCountableDispersionSet_of_uncountable_chain univ
    (fun h ↦ RealScottSpace.not_countable (Set.countable_univ_iff.1 h))
    fun x _ y _ ↦ by
      rcases le_total x.val y.val with h | h
      · exact Or.inl (RealScottSpace.specLE_iff.2 h)
      · exact Or.inr (RealScottSpace.specLE_iff.2 h)

/-! ### 7. `TwoChainsTopScottSpace` (5 assertions) -/

/-- `TwoChainsTopScottSpace` is hyperconnected. -/
theorem twoChainsTopScottSpace_preirreducibleSpace :
    PreirreducibleSpace TwoChainsTopScottSpace :=
  preirreducibleSpace_of_mem_every_nonempty_open ⟨Sum.inr ()⟩ fun U hU hUne ↦ by
    rcases hU with rfl | ⟨_, _, rfl⟩
    · exact (hUne.ne_empty rfl).elim
    · trivial

/-- `TwoChainsTopScottSpace` is not normal. -/
theorem twoChainsTopScottSpace_not_normalSpace : ¬NormalSpace TwoChainsTopScottSpace := by
  have : PreirreducibleSpace TwoChainsTopScottSpace := twoChainsTopScottSpace_preirreducibleSpace
  have hclF : IsClosed ({(⟨Sum.inl (0, false)⟩ : TwoChainsTopScottSpace)} : Set _) := by
    rw [← isOpen_compl_iff]
    refine Or.inr ⟨1, 0, ?_⟩
    ext ⟨⟨m, b⟩ | ⟨⟩⟩
    · cases b <;> simp [TwoChainsTopScottSpace.basicOpen]
      omega
    · simp only [mem_compl_iff, mem_singleton_iff, TwoChainsTopScottSpace.mk.injEq, reduceCtorEq,
        not_false_eq_true, TwoChainsTopScottSpace.basicOpen, zero_le, mem_ofPred_eq]
  have hclT : IsClosed ({(⟨Sum.inl (0, true)⟩ : TwoChainsTopScottSpace)} : Set _) := by
    rw [← isOpen_compl_iff]
    refine Or.inr ⟨0, 1, ?_⟩
    ext ⟨⟨m, b⟩ | ⟨⟩⟩
    · cases b <;> simp [TwoChainsTopScottSpace.basicOpen]
      omega
    · simp only [mem_compl_iff, mem_singleton_iff, TwoChainsTopScottSpace.mk.injEq, reduceCtorEq,
        not_false_eq_true, TwoChainsTopScottSpace.basicOpen, zero_le, mem_ofPred_eq]
  exact not_normalSpace_of_hyperconnected_disjoint_closed hclF hclT
    (singleton_nonempty _) (singleton_nonempty _)
    (disjoint_singleton.2 fun hEq ↦
      Bool.false_ne_true (congrArg Prod.snd
        (Sum.inl.inj (congrArg TwoChainsTopScottSpace.val hEq))))

/-- Helper: if every open set `V` containing `x` is path-connected, then `X` is locally path
connected. -/
private theorem locallyPathConnectedSpace_of_forall_open_isPathConnected
    {X : Type*} [TopologicalSpace X]
    (h : ∀ V : Set X, IsOpen V → V.Nonempty → IsPathConnected V) :
    LocallyPathConnectedSpace X where
  path_connected_basis x :=
    ⟨fun U ↦ ⟨fun hU ↦ by
        obtain ⟨V, hVU, hVopen, hxV⟩ := mem_nhds_iff.1 hU
        exact ⟨V, ⟨hVopen.mem_nhds hxV, h V hVopen ⟨x, hxV⟩⟩, hVU⟩,
      fun ⟨V, ⟨hVnhds, _⟩, hVU⟩ ↦ mem_of_superset hVnhds hVU⟩⟩

/-- Helper: if `SpecLE x y` and `x, y ∈ V`, then `JoinedIn V x y`. -/
private theorem joinedIn_of_specLE {X : Type*} [TopologicalSpace X] {V : Set X} {x y : X}
    (hxV : x ∈ V) (hyV : y ∈ V) (hxy : SpecLE x y) : JoinedIn V x y := by
  classical
  let f : I → X := fun t ↦ if t = 0 then x else y
  have hf : Continuous f := by
    rw [continuous_def]
    intro W hW
    by_cases hxW : x ∈ W
    · have hyW : y ∈ W := specLE_iff_forall_isOpen.1 hxy W hW hxW
      have hEq : f ⁻¹' W = univ := by
        ext t; simp only [mem_preimage, mem_univ, iff_true, f]; split_ifs <;> assumption
      rw [hEq]; exact isOpen_univ
    · by_cases hyW : y ∈ W
      · have hEq : f ⁻¹' W = ({(0 : I)}ᶜ : Set I) := by
          ext t; simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, f]
          split_ifs with ht <;> simp [ht, hxW, hyW]
        rw [hEq]; exact isClosed_singleton.isOpen_compl
      · have hEq : f ⁻¹' W = ∅ := by
          ext t; simp only [mem_preimage, mem_empty_iff_false, iff_false, f]
          split_ifs <;> assumption
        rw [hEq]; exact isOpen_empty
  exact ⟨⟨⟨f, hf⟩, by simp [f], by simp [f]⟩, fun t ↦ by dsimp [f]; split_ifs <;> assumption⟩

/-- `TwoChainsTopScottSpace` is locally path connected. -/
theorem twoChainsTopScottSpace_locallyPathConnectedSpace :
    LocallyPathConnectedSpace TwoChainsTopScottSpace :=
  locallyPathConnectedSpace_of_forall_open_isPathConnected fun V hV hVne ↦ by
    have htopV : (⟨Sum.inr ()⟩ : TwoChainsTopScottSpace) ∈ V := by
      rcases hV with rfl | ⟨_, _, rfl⟩
      · exact (hVne.ne_empty rfl).elim
      · trivial
    exact ⟨⟨Sum.inr ()⟩, htopV, fun y hyV ↦
      (joinedIn_of_specLE hyV htopV (TwoChainsTopScottSpace.specLE_iff.2 (Or.inl rfl))).symm⟩

/-- `TwoChainsTopScottSpace` is not scattered. -/
theorem twoChainsTopScottSpace_not_scatteredSpace : ¬ScatteredSpace TwoChainsTopScottSpace :=
  not_scatteredSpace_of_no_max_specLE
    (range fun m : ℕ ↦ (⟨Sum.inl (m, false)⟩ : TwoChainsTopScottSpace))
    ⟨⟨Sum.inl (0, false)⟩, 0, rfl⟩
    (by
      rintro _ ⟨m, rfl⟩
      refine ⟨⟨Sum.inl (m + 1, false)⟩, ⟨m + 1, rfl⟩, fun hEq ↦ ?_,
        TwoChainsTopScottSpace.specLE_iff.2 (Or.inr ⟨m, m + 1, false, rfl, rfl, Nat.le_succ m⟩)⟩
      have := congrArg Prod.fst (Sum.inl.inj (congrArg TwoChainsTopScottSpace.val hEq))
      omega)

/-- `TwoChainsTopScottSpace` has no dispersion point. -/
theorem twoChainsTopScottSpace_not_hasDispersionPoint :
    ¬HasDispersionPoint TwoChainsTopScottSpace := fun ⟨p, hp⟩ ↦ by
  let a : TwoChainsTopScottSpace := ⟨Sum.inl (0, false)⟩
  let b : TwoChainsTopScottSpace := ⟨Sum.inl (1, false)⟩
  let c : TwoChainsTopScottSpace := ⟨Sum.inl (2, false)⟩
  by_cases hpa : p = a
  · have hsub : ({b, c} : Set TwoChainsTopScottSpace) ⊆ {p}ᶜ := by
      rintro z (rfl | rfl) hEq
      · have := congrArg Prod.fst
          (Sum.inl.inj (congrArg TwoChainsTopScottSpace.val (hEq.trans hpa)))
        omega
      · have := congrArg Prod.fst
          (Sum.inl.inj (congrArg TwoChainsTopScottSpace.val (hEq.trans hpa)))
        omega
    have hEq := hp {b, c} hsub
      (isPreconnected_pair_of_specLE (TwoChainsTopScottSpace.specLE_iff.2
        (Or.inr ⟨1, 2, false, rfl, rfl, by omega⟩))) (Or.inl rfl) (Or.inr rfl)
    have := congrArg Prod.fst (Sum.inl.inj (congrArg TwoChainsTopScottSpace.val hEq))
    omega
  · by_cases hpb : p = b
    · have hsub : ({a, c} : Set TwoChainsTopScottSpace) ⊆ {p}ᶜ := by
        rintro z (rfl | rfl) hEq
        · exact hpa hEq.symm
        · have := congrArg Prod.fst
            (Sum.inl.inj (congrArg TwoChainsTopScottSpace.val (hEq.trans hpb)))
          omega
      have hEq := hp {a, c} hsub
        (isPreconnected_pair_of_specLE (TwoChainsTopScottSpace.specLE_iff.2
          (Or.inr ⟨0, 2, false, rfl, rfl, by omega⟩))) (Or.inl rfl) (Or.inr rfl)
      have := congrArg Prod.fst (Sum.inl.inj (congrArg TwoChainsTopScottSpace.val hEq))
      omega
    · have hsub : ({a, b} : Set TwoChainsTopScottSpace) ⊆ {p}ᶜ := by
        rintro z (rfl | rfl) hEq
        · exact hpa hEq.symm
        · exact hpb hEq.symm
      have hEq := hp {a, b} hsub
        (isPreconnected_pair_of_specLE (TwoChainsTopScottSpace.specLE_iff.2
          (Or.inr ⟨0, 1, false, rfl, rfl, by omega⟩))) (Or.inl rfl) (Or.inr rfl)
      have := congrArg Prod.fst (Sum.inl.inj (congrArg TwoChainsTopScottSpace.val hEq))
      omega

/-! ### 8. `CantorTwoOriginsSpace` (4 assertions) -/

/-- `CantorTwoOriginsSpace` has cardinality continuum. -/
theorem cantorTwoOriginsSpace_cardinality_c : #CantorTwoOriginsSpace = 𝔠 := by
  have heq : #CantorTwoOriginsSpace = #(Option (ℕ → Bool)) :=
    Cardinal.mk_congr ⟨CantorTwoOriginsSpace.val, CantorTwoOriginsSpace.mk,
      fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [heq, Cardinal.mk_option, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
  simp only [Cardinal.lift_id]
  rw [Cardinal.two_power_aleph0, Cardinal.add_eq_left Cardinal.aleph0_lt_continuum.le
    (Cardinal.one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)]

/-- `CantorTwoOriginsSpace` is totally disconnected. -/
theorem cantorTwoOriginsSpace_totallyDisconnectedSpace :
    TotallyDisconnectedSpace CantorTwoOriginsSpace where
  isTotallyDisconnected_univ s _ hs x hxs y hys := by
    by_contra hxy
    have hsep : ∀ f : ℕ → Bool, f ≠ CantorTwoOriginsSpace.zeroSeq →
        ∀ z : CantorTwoOriginsSpace, z ≠ ⟨some f⟩ →
        ∃ C : Set CantorTwoOriginsSpace,
          IsClopen C ∧ (⟨some f⟩ : CantorTwoOriginsSpace) ∈ C ∧ z ∉ C := by
      intro f hf0 z hzf
      have hclopen := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1
        (inferInstance : ZeroDimensionalSpace (ℕ → Bool))
      let W : Set (ℕ → Bool) := match z.val with
        | none => {CantorTwoOriginsSpace.zeroSeq}ᶜ
        | some g => {CantorTwoOriginsSpace.zeroSeq, g}ᶜ
      have hWopen : IsOpen W := by
        cases hzv : z.val with
        | none => simp only [hzv, isOpen_compl_iff, finite_singleton, Finite.isClosed, W]
        | some g => simp only [hzv, isOpen_compl_iff, finite_insert, finite_singleton,
            Finite.isClosed, W]
      have hfW : f ∈ W := by
        cases hzv : z.val with
        | none => simpa only [hzv, mem_compl_iff, mem_singleton_iff, ne_eq, W] using hf0
        | some g =>
          simp only [W, hzv, mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or]
          exact ⟨hf0, fun hEq ↦ hzf (CantorTwoOriginsSpace.ext
            (hzv.trans (congrArg some hEq.symm)))⟩
      obtain ⟨C₀, hC₀cl, hfC₀, hC₀W⟩ := hclopen.exists_subset_of_mem_open hfW hWopen
      have h0not : CantorTwoOriginsSpace.zeroSeq ∉ C₀ := fun h0 ↦ by
        have := hC₀W h0
        cases hzv : z.val with
        | none => simp only [hzv, mem_compl_iff, mem_singleton_iff, not_true_eq_false, W] at this
        | some g => simp only [hzv, mem_compl_iff, mem_insert_iff, mem_singleton_iff, true_or,
            not_true_eq_false, W] at this
      have hCcl : IsClopen (CantorTwoOriginsSpace.ι₁ '' C₀) := by
        refine ⟨?_, CantorTwoOriginsSpace.isOpenMap_ι₁ C₀ hC₀cl.2⟩
        rw [← isOpen_compl_iff, CantorTwoOriginsSpace.isOpen_iff]
        have hpre1 : CantorTwoOriginsSpace.ι₁ ⁻¹' (CantorTwoOriginsSpace.ι₁ '' C₀)ᶜ = C₀ᶜ := by
          ext g; simp only [CantorTwoOriginsSpace.ι₁, preimage_compl, mem_compl_iff, mem_preimage,
              mem_image, CantorTwoOriginsSpace.mk.injEq, Option.some.injEq, exists_eq_right]
        have hpre2 : CantorTwoOriginsSpace.ι₂ ⁻¹' (CantorTwoOriginsSpace.ι₁ '' C₀)ᶜ = C₀ᶜ := by
          classical
          ext g
          simp only [mem_preimage, mem_compl_iff, mem_image, CantorTwoOriginsSpace.ι₁,
            CantorTwoOriginsSpace.ι₂]
          by_cases hg : g = CantorTwoOriginsSpace.zeroSeq
          · subst hg; simp only [↓reduceIte, CantorTwoOriginsSpace.mk.injEq, reduceCtorEq,
              and_false, exists_const, not_false_eq_true, h0not]
          · simp only [hg, ↓reduceIte, CantorTwoOriginsSpace.mk.injEq, Option.some.injEq,
              exists_eq_right]
        rw [hpre1, hpre2]
        exact ⟨hC₀cl.1.isOpen_compl, hC₀cl.1.isOpen_compl⟩
      refine ⟨CantorTwoOriginsSpace.ι₁ '' C₀, hCcl, ⟨f, hfC₀, rfl⟩, ?_⟩
      rintro ⟨g, hgC₀, hgz⟩
      have := hC₀W hgC₀
      cases hzv : z.val with
      | none => exact Option.some_ne_none g (congrArg CantorTwoOriginsSpace.val hgz |>.trans hzv)
      | some g' =>
        have hgg' : g = g' := Option.some.inj ((congrArg CantorTwoOriginsSpace.val hgz).trans hzv)
        simp only [hzv, hgg', mem_compl_iff, mem_insert_iff, mem_singleton_iff, or_true,
            not_true_eq_false, W] at this
    cases hxv : x.val with
    | some f =>
      by_cases hf0 : f = CantorTwoOriginsSpace.zeroSeq
      · cases hyv : y.val with
        | none =>
          have hsub : s ⊆ {x, y} := by
            intro z hzs
            by_contra hnot
            simp only [mem_insert_iff, mem_singleton_iff, not_or] at hnot
            cases hzv : z.val with
            | none => exact hnot.2 (CantorTwoOriginsSpace.ext (hzv.trans hyv.symm))
            | some g =>
              have hg0 : g ≠ CantorTwoOriginsSpace.zeroSeq := fun hEq ↦
                hnot.1 (CantorTwoOriginsSpace.ext (hzv.trans (by rw [hEq, ← hf0, ← hxv])))
              obtain ⟨C, hCcl, hzC, hxnot⟩ :=
                hsep g hg0 x (fun hEq ↦ hnot.1 (CantorTwoOriginsSpace.ext hzv |>.trans hEq.symm))
              have hsub_cov : s ⊆ C ∪ Cᶜ := fun _ _ ↦ em _
              obtain ⟨w, _, hwC, hwCc⟩ := hs C Cᶜ hCcl.2 hCcl.1.isOpen_compl hsub_cov
                ⟨z, hzs, CantorTwoOriginsSpace.ext hzv ▸ hzC⟩ ⟨x, hxs, hxnot⟩
              exact hwCc hwC
          have hopenX : IsOpen ({y}ᶜ : Set CantorTwoOriginsSpace) := isClosed_singleton.isOpen_compl
          have hopenY : IsOpen ({x}ᶜ : Set CantorTwoOriginsSpace) := isClosed_singleton.isOpen_compl
          obtain ⟨w, hws, hwy, hwx⟩ := hs ({y}ᶜ) ({x}ᶜ) hopenX hopenY
            (fun z hz ↦ by
              rcases hsub hz with rfl | rfl
              · exact Or.inl hxy
              · exact Or.inr (Ne.symm hxy))
            ⟨x, hxs, hxy⟩ ⟨y, hys, Ne.symm hxy⟩
          rcases hsub hws with rfl | rfl
          · exact hwx rfl
          · exact hwy rfl
        | some g =>
          have hg0 : g ≠ CantorTwoOriginsSpace.zeroSeq := fun hEq ↦
            hxy (CantorTwoOriginsSpace.ext (hxv.trans (by rw [hf0, ← hEq, ← hyv])))
          obtain ⟨C, hCcl, hyC, hxnot⟩ :=
            hsep g hg0 x (fun hEq ↦ hxy (hEq.trans (CantorTwoOriginsSpace.ext hyv.symm)))
          obtain ⟨w, _, hwC, hwCc⟩ := hs C Cᶜ hCcl.2 hCcl.1.isOpen_compl (fun _ _ ↦ em _)
            ⟨y, hys, CantorTwoOriginsSpace.ext hyv ▸ hyC⟩ ⟨x, hxs, hxnot⟩
          exact hwCc hwC
      · obtain ⟨C, hCcl, hxC, hynot⟩ :=
          hsep f hf0 y (fun hEq ↦ hxy ((CantorTwoOriginsSpace.ext hxv).trans hEq.symm))
        obtain ⟨w, _, hwC, hwCc⟩ := hs C Cᶜ hCcl.2 hCcl.1.isOpen_compl (fun _ _ ↦ em _)
          ⟨x, hxs, CantorTwoOriginsSpace.ext hxv ▸ hxC⟩ ⟨y, hys, hynot⟩
        exact hwCc hwC
    | none =>
      cases hyv : y.val with
      | none => exact hxy (CantorTwoOriginsSpace.ext (hxv.trans hyv.symm))
      | some g =>
        by_cases hg0 : g = CantorTwoOriginsSpace.zeroSeq
        · have hsub : s ⊆ {x, y} := by
            intro z hzs
            by_contra hnot
            simp only [mem_insert_iff, mem_singleton_iff, not_or] at hnot
            cases hzv : z.val with
            | none => exact hnot.1 (CantorTwoOriginsSpace.ext (hzv.trans hxv.symm))
            | some f =>
              have hf0 : f ≠ CantorTwoOriginsSpace.zeroSeq := fun hEq ↦
                hnot.2 (CantorTwoOriginsSpace.ext (hzv.trans (by rw [hEq, ← hg0, ← hyv])))
              obtain ⟨C, hCcl, hzC, hxnot⟩ :=
                hsep f hf0 x (fun hEq ↦ hnot.1 (CantorTwoOriginsSpace.ext hzv |>.trans hEq.symm))
              obtain ⟨w, _, hwC, hwCc⟩ := hs C Cᶜ hCcl.2 hCcl.1.isOpen_compl (fun _ _ ↦ em _)
                ⟨z, hzs, CantorTwoOriginsSpace.ext hzv ▸ hzC⟩ ⟨x, hxs, hxnot⟩
              exact hwCc hwC
          obtain ⟨w, hws, hwy, hwx⟩ := hs ({y}ᶜ) ({x}ᶜ) isClosed_singleton.isOpen_compl
            isClosed_singleton.isOpen_compl
            (fun z hz ↦ by
              rcases hsub hz with rfl | rfl
              · exact Or.inl hxy
              · exact Or.inr (Ne.symm hxy))
            ⟨x, hxs, hxy⟩ ⟨y, hys, Ne.symm hxy⟩
          rcases hsub hws with rfl | rfl
          · exact hwx rfl
          · exact hwy rfl
        · obtain ⟨C, hCcl, hyC, hxnot⟩ :=
            hsep g hg0 x (fun hEq ↦ hxy (hEq.trans (CantorTwoOriginsSpace.ext hyv.symm)))
          obtain ⟨w, _, hwC, hwCc⟩ := hs C Cᶜ hCcl.2 hCcl.1.isOpen_compl (fun _ _ ↦ em _)
            ⟨y, hys, CantorTwoOriginsSpace.ext hyv ▸ hyC⟩ ⟨x, hxs, hxnot⟩
          exact hwCc hwC

/-- `CantorTwoOriginsSpace` is not extremally disconnected. -/
theorem cantorTwoOriginsSpace_not_extremallyDisconnected :
    ¬ExtremallyDisconnected CantorTwoOriginsSpace := fun h ↦ by
  let U₁ : Set (ℕ → Bool) := ⋃ n : ℕ,
    (⋂ k ∈ Finset.range (2 * n), {f : ℕ → Bool | f k = false}) ∩ {f : ℕ → Bool | f (2 * n) = true}
  have hU₁open : IsOpen U₁ := isOpen_iUnion fun n ↦
    (isOpen_biInter_finset fun k _ ↦
      (isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply k)).inter
      ((isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (2 * n)))
  let U : Set CantorTwoOriginsSpace := CantorTwoOriginsSpace.ι₁ '' U₁
  have hUopen : IsOpen U := CantorTwoOriginsSpace.isOpenMap_ι₁ U₁ hU₁open
  have hcl_open : IsOpen (closure U) := h.open_closure U hUopen
  have h0cl : (⟨some CantorTwoOriginsSpace.zeroSeq⟩ : CantorTwoOriginsSpace) ∈ closure U := by
    rw [mem_closure_iff]
    intro V hV h0V
    have hmem : CantorTwoOriginsSpace.ι₁ ⁻¹' V ∈ 𝓝 CantorTwoOriginsSpace.zeroSeq :=
      hV.1.mem_nhds h0V
    rw [nhds_pi, Filter.mem_pi] at hmem
    obtain ⟨J, hJfin, t, ht, hsub⟩ := hmem
    let n : ℕ := hJfin.toFinset.sup id + 1
    let f : ℕ → Bool := fun k ↦ decide (k = 2 * n)
    have hfV : f ∈ CantorTwoOriginsSpace.ι₁ ⁻¹' V := hsub fun i hi ↦ by
      have hiF : i ∈ hJfin.toFinset := hJfin.mem_toFinset.2 hi
      have hle : i ≤ hJfin.toFinset.sup id := Finset.le_sup (f := id) hiF
      have hine : i ≠ 2 * n := by omega
      have hfi : f i = CantorTwoOriginsSpace.zeroSeq i := by
        simp only [hine, decide_false, CantorTwoOriginsSpace.zeroSeq, f]
      rw [hfi]; exact mem_of_mem_nhds (ht i)
    have hfU₁ : f ∈ U₁ := mem_iUnion.2 ⟨n, mem_iInter₂.2 fun k hk ↦ by
      have hlt : k < 2 * n := Finset.mem_range.1 hk
      simp [f, Nat.ne_of_lt hlt], by simp [f]⟩
    exact ⟨⟨some f⟩, hfV, f, hfU₁, rfl⟩
  have h0mem : CantorTwoOriginsSpace.zeroSeq ∈ CantorTwoOriginsSpace.ι₁ ⁻¹' closure U := h0cl
  have hnhds : CantorTwoOriginsSpace.ι₁ ⁻¹' closure U ∈ 𝓝 CantorTwoOriginsSpace.zeroSeq :=
    hcl_open.1.mem_nhds h0mem
  rw [nhds_pi, Filter.mem_pi] at hnhds
  obtain ⟨J, hJfin, t, ht, hsub⟩ := hnhds
  let n : ℕ := hJfin.toFinset.sup id + 1
  let g : ℕ → Bool := fun k ↦ decide (k = 2 * n + 1)
  have hgcl : (⟨some g⟩ : CantorTwoOriginsSpace) ∈ closure U := hsub fun i hi ↦ by
    have hiF : i ∈ hJfin.toFinset := hJfin.mem_toFinset.2 hi
    have hle : i ≤ hJfin.toFinset.sup id := Finset.le_sup (f := id) hiF
    have hine : i ≠ 2 * n + 1 := by omega
    have hgi : g i = CantorTwoOriginsSpace.zeroSeq i := by
      simp only [hine, decide_false, CantorTwoOriginsSpace.zeroSeq, g]
    rw [hgi]; exact mem_of_mem_nhds (ht i)
  let W₀ : Set (ℕ → Bool) :=
    (⋂ k ∈ Finset.range (2 * n + 1), {f : ℕ → Bool | f k = false}) ∩
      {f : ℕ → Bool | f (2 * n + 1) = true}
  have hW₀open : IsOpen W₀ :=
    (isOpen_biInter_finset fun k _ ↦
      (isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply k)).inter
      ((isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (2 * n + 1)))
  have hgW₀ : g ∈ W₀ := ⟨mem_iInter₂.2 fun k hk ↦ by
    have hlt : k < 2 * n + 1 := Finset.mem_range.1 hk
    simp [g, Nat.ne_of_lt hlt], by simp [g]⟩
  obtain ⟨_, ⟨f, hfW₀, rfl⟩, ⟨f', hf'U₁, hff'⟩⟩ :=
    mem_closure_iff.1 hgcl (CantorTwoOriginsSpace.ι₁ '' W₀)
      (CantorTwoOriginsSpace.isOpenMap_ι₁ W₀ hW₀open) ⟨g, hgW₀, rfl⟩
  have hEq : f' = f := Option.some.inj (congrArg CantorTwoOriginsSpace.val hff')
  rw [hEq] at hf'U₁
  obtain ⟨m, hm1, hm2⟩ := mem_iUnion.1 hf'U₁
  by_cases hlt : 2 * m < 2 * n + 1
  · have hfalse : f (2 * m) = false := mem_iInter₂.1 hfW₀.1 (2 * m) (Finset.mem_range.2 hlt)
    exact Bool.false_ne_true (hfalse.symm.trans hm2)
  · have hgt : 2 * n + 1 < 2 * m := by omega
    have hfalse : f (2 * n + 1) = false := mem_iInter₂.1 hm1 (2 * n + 1) (Finset.mem_range.2 hgt)
    exact Bool.false_ne_true (hfalse.symm.trans hfW₀.2)

/-- `CantorTwoOriginsSpace` is not semiregular. -/
theorem cantorTwoOriginsSpace_not_semiregularSpace :
    ¬SemiregularSpace CantorTwoOriginsSpace := fun h ↦ by
  obtain ⟨V, hVreg, h0V, hVsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show (⟨some CantorTwoOriginsSpace.zeroSeq⟩ : CantorTwoOriginsSpace) ∈
      range CantorTwoOriginsSpace.ι₁ from ⟨CantorTwoOriginsSpace.zeroSeq, rfl⟩)
    CantorTwoOriginsSpace.isOpenEmbedding_ι₁.isOpen_range
  have hVopen : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  have hW : IsOpen (CantorTwoOriginsSpace.ι₁ ⁻¹' V) := hVopen.1
  let W : Set (ℕ → Bool) := CantorTwoOriginsSpace.ι₁ ⁻¹' V
  have hcl_sub : CantorTwoOriginsSpace.ι₂ '' W ⊆ closure V := by
    rintro _ ⟨f, hfW, rfl⟩
    by_cases hf0 : f = CantorTwoOriginsSpace.zeroSeq
    · subst hf0
      have hEq : CantorTwoOriginsSpace.ι₂ CantorTwoOriginsSpace.zeroSeq = ⟨none⟩ := by
        classical simp only [CantorTwoOriginsSpace.ι₂, ↓reduceIte]
      rw [hEq, mem_closure_iff]
      intro O hO h2O
      have h0O : CantorTwoOriginsSpace.zeroSeq ∈ CantorTwoOriginsSpace.ι₂ ⁻¹' O := by
        change CantorTwoOriginsSpace.ι₂ CantorTwoOriginsSpace.zeroSeq ∈ O
        rwa [hEq]
      have hmem : W ∩ CantorTwoOriginsSpace.ι₂ ⁻¹' O ∈ 𝓝 CantorTwoOriginsSpace.zeroSeq :=
        (hW.inter hO.2).mem_nhds ⟨h0V, h0O⟩
      rw [nhds_pi, Filter.mem_pi] at hmem
      obtain ⟨J, hJfin, t, ht, hsub⟩ := hmem
      let k : ℕ := hJfin.toFinset.sup id + 1
      let g : ℕ → Bool := fun m ↦ decide (m = k)
      have hg_ne : g ≠ CantorTwoOriginsSpace.zeroSeq := fun hEq' ↦ by
        have := congrFun hEq' k; simp only [decide_true, CantorTwoOriginsSpace.zeroSeq,
            Bool.true_eq_false, g] at this
      have hgmem : g ∈ W ∩ CantorTwoOriginsSpace.ι₂ ⁻¹' O := hsub fun i hi ↦ by
        have hiF : i ∈ hJfin.toFinset := hJfin.mem_toFinset.2 hi
        have hik : i ≠ k := Nat.ne_of_lt (Nat.lt_succ_of_le (Finset.le_sup (f := id) hiF))
        have hgi : g i = CantorTwoOriginsSpace.zeroSeq i := by
          simp only [hik, decide_false, CantorTwoOriginsSpace.zeroSeq, g]
        rw [hgi]; exact mem_of_mem_nhds (ht i)
      have hgO : (⟨some g⟩ : CantorTwoOriginsSpace) ∈ O := by
        have : CantorTwoOriginsSpace.ι₂ g ∈ O := hgmem.2
        classical simpa only [CantorTwoOriginsSpace.ι₂, hg_ne, ↓reduceIte] using this
      exact ⟨⟨some g⟩, hgO, hgmem.1⟩
    · have hEq : CantorTwoOriginsSpace.ι₂ f = ⟨some f⟩ := by
        classical simp only [CantorTwoOriginsSpace.ι₂, hf0, ↓reduceIte]
      rw [hEq]
      exact subset_closure hfW
  have h2int : (⟨none⟩ : CantorTwoOriginsSpace) ∈ interior (closure V) :=
    mem_interior.2 ⟨CantorTwoOriginsSpace.ι₂ '' W, hcl_sub,
      CantorTwoOriginsSpace.isOpenMap_ι₂ W hW, ⟨CantorTwoOriginsSpace.zeroSeq, h0V, by
        classical simp only [CantorTwoOriginsSpace.ι₂, ↓reduceIte]⟩⟩
  rw [hVreg] at h2int
  obtain ⟨f, hf⟩ := hVsub h2int
  exact Option.some_ne_none f (congrArg CantorTwoOriginsSpace.val hf)

/-! ### 9. `AlmostDisjointNoetherianNat` (3 assertions) -/

private theorem adnn_not_countable_nat_to_bool : ¬Countable (ℕ → Bool) := fun _ ↦ by
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
  have hnn := congrFun hn n
  cases hfn : f n n <;> simp [hfn] at hnn

private theorem adnn_branch_inter_finite {f g : ℕ → Bool} (hfg : f ≠ g) :
    (AlmostDisjointNoetherianNat.branch f ∩ AlmostDisjointNoetherianNat.branch g).Finite := by
  have hex : ∃ k : ℕ, f k ≠ g k := by
    by_contra h; push Not at h; exact hfg (funext h)
  obtain ⟨k, hk⟩ := hex
  refine ((Set.finite_Iic k).image
    (fun n : ℕ ↦ (⟨List.ofFn fun i : Fin n ↦ f i⟩ : AlmostDisjointNoetherianNat))).subset ?_
  rintro x ⟨⟨m, rfl⟩, ⟨n, hn⟩⟩
  have hlen : n = m := by
    have := congrArg (fun z : AlmostDisjointNoetherianNat ↦ z.val.length) hn
    simpa only [List.length_ofFn] using this
  subst hlen
  have hnk : n ≤ k := by
    by_contra hlt; push Not at hlt
    have hget := congrArg (fun z : AlmostDisjointNoetherianNat ↦ z.val[k]?) hn
    simp only [List.length_ofFn, hlt, getElem?_pos, List.getElem_ofFn, Option.some.injEq] at hget
    exact hk hget.symm
  exact ⟨n, hnk, rfl⟩

private theorem adnn_branch_infinite (f : ℕ → Bool) :
    (AlmostDisjointNoetherianNat.branch f).Infinite :=
  Set.infinite_range_of_injective fun m n hEq ↦ by
    have := congrArg (fun x : AlmostDisjointNoetherianNat ↦ x.val.length) hEq
    simpa only [List.length_ofFn] using this

private theorem adnn_exists_mem_not_closed {F : Set AlmostDisjointNoetherianNat} (hF : F.Finite)
    (S : Finset (ℕ → Bool)) (p : ℕ → Prop) (hp : ∀ N : ℕ, ∃ n ≥ N, p n) :
    ∃ x : AlmostDisjointNoetherianNat, p x.val.length ∧
      x ∉ F ∪ ⋃ f ∈ S, AlmostDisjointNoetherianNat.branch f := by
  have hex_g : ∃ g : ℕ → Bool, g ∉ S := by
    by_contra hall; push Not at hall
    exact adnn_not_countable_nat_to_bool
      (Set.countable_univ_iff.1 (S.countable_toSet.mono fun g _ ↦ hall g))
  obtain ⟨g, hgS⟩ := hex_g
  have hfin : (AlmostDisjointNoetherianNat.branch g ∩
      (F ∪ ⋃ f ∈ S, AlmostDisjointNoetherianNat.branch f)).Finite := by
    rw [inter_union_distrib_left, inter_iUnion₂]
    exact (hF.subset inter_subset_right).union
      (S.finite_toSet.biUnion fun f hf ↦ adnn_branch_inter_finite fun hEq ↦ hgS (hEq ▸ hf))
  let L : Finset ℕ := (hfin.image fun x : AlmostDisjointNoetherianNat ↦ x.val.length).toFinset
  obtain ⟨n, hn, hpn⟩ := hp (L.sup id + 1)
  let x : AlmostDisjointNoetherianNat := ⟨List.ofFn fun i : Fin n ↦ g i⟩
  refine ⟨x, by simpa only [List.length_ofFn, x] using hpn, fun hx ↦ ?_⟩
  have hxmem : x ∈ AlmostDisjointNoetherianNat.branch g ∩
      (F ∪ ⋃ f ∈ S, AlmostDisjointNoetherianNat.branch f) := ⟨⟨n, rfl⟩, hx⟩
  have hlen_mem : x.val.length ∈ L :=
    (hfin.image _).mem_toFinset.2 ⟨x, hxmem, rfl⟩
  have hle : x.val.length ≤ L.sup id := Finset.le_sup (f := id) hlen_mem
  have hlen : x.val.length = n := by simp only [List.length_ofFn, x]
  omega

/-- `AlmostDisjointNoetherianNat` is hyperconnected. -/
theorem almostDisjointNoetherianNat_preirreducibleSpace :
    PreirreducibleSpace AlmostDisjointNoetherianNat where
  isPreirreducible_univ U V hU hV hUne hVne := by
    classical
    rcases AlmostDisjointNoetherianNat.isClosed_iff.1 hU.isClosed_compl with
      hUeq | ⟨F₁, S₁, hF₁, hUeq⟩
    · have : U = ∅ := compl_univ_iff.1 hUeq
      simp only [this, subset_univ, inf_of_le_right, Set.not_nonempty_empty] at hUne
    · rcases AlmostDisjointNoetherianNat.isClosed_iff.1 hV.isClosed_compl with
        hVeq | ⟨F₂, S₂, hF₂, hVeq⟩
      · have : V = ∅ := compl_univ_iff.1 hVeq
        simp only [this, subset_univ, inf_of_le_right, Set.not_nonempty_empty] at hVne
      · obtain ⟨x, _, hxnot⟩ := adnn_exists_mem_not_closed (hF₁.union hF₂) (S₁ ∪ S₂)
          (fun _ ↦ True) (fun N ↦ ⟨N, le_rfl, trivial⟩)
        refine ⟨x, trivial, ?_, ?_⟩
        · by_contra hxU
          have hx1 : x ∈ F₁ ∪ ⋃ f ∈ S₁, AlmostDisjointNoetherianNat.branch f := hUeq ▸ hxU
          rcases hx1 with h1 | h2
          · exact hxnot (Or.inl (Or.inl h1))
          · obtain ⟨f, hf, hxf⟩ := mem_iUnion₂.1 h2
            exact hxnot (Or.inr (mem_iUnion₂.2 ⟨f, Finset.mem_union_left _ hf, hxf⟩))
        · by_contra hxV
          have hx1 : x ∈ F₂ ∪ ⋃ f ∈ S₂, AlmostDisjointNoetherianNat.branch f := hVeq ▸ hxV
          rcases hx1 with h1 | h2
          · exact hxnot (Or.inl (Or.inr h1))
          · obtain ⟨f, hf, hxf⟩ := mem_iUnion₂.1 h2
            exact hxnot (Or.inr (mem_iUnion₂.2 ⟨f, Finset.mem_union_right _ hf, hxf⟩))

/-- `AlmostDisjointNoetherianNat` is not biconnected. -/
theorem almostDisjointNoetherianNat_not_biconnectedSpace :
    ¬BiconnectedSpace AlmostDisjointNoetherianNat := fun h ↦ by
  let S₁ : Set AlmostDisjointNoetherianNat := {x | Even x.val.length}
  let S₂ : Set AlmostDisjointNoetherianNat := {x | ¬Even x.val.length}
  have hpre : ∀ (p : ℕ → Prop), (∀ N, ∃ n ≥ N, p n) →
      IsPreconnected {x : AlmostDisjointNoetherianNat | p x.val.length} := fun p hp ↦ by
    intro U V hU hV _ hUne hVne
    classical
    rcases AlmostDisjointNoetherianNat.isClosed_iff.1 hU.isClosed_compl with
      hUeq | ⟨F₁, T₁, hF₁, hUeq⟩
    · have : U = ∅ := compl_univ_iff.1 hUeq
      simp only [this, empty_subset, inf_of_le_right, Set.not_nonempty_empty] at hUne
    · rcases AlmostDisjointNoetherianNat.isClosed_iff.1 hV.isClosed_compl with
        hVeq | ⟨F₂, T₂, hF₂, hVeq⟩
      · have : V = ∅ := compl_univ_iff.1 hVeq
        simp only [this, empty_subset, inf_of_le_right, Set.not_nonempty_empty] at hVne
      · obtain ⟨x, hpx, hxnot⟩ := adnn_exists_mem_not_closed (hF₁.union hF₂) (T₁ ∪ T₂) p hp
        refine ⟨x, hpx, ?_, ?_⟩
        · by_contra hxU
          have hx1 : x ∈ F₁ ∪ ⋃ f ∈ T₁, AlmostDisjointNoetherianNat.branch f := hUeq ▸ hxU
          rcases hx1 with h1 | h2
          · exact hxnot (Or.inl (Or.inl h1))
          · obtain ⟨f, hf, hxf⟩ := mem_iUnion₂.1 h2
            exact hxnot (Or.inr (mem_iUnion₂.2 ⟨f, Finset.mem_union_left _ hf, hxf⟩))
        · by_contra hxV
          have hx1 : x ∈ F₂ ∪ ⋃ f ∈ T₂, AlmostDisjointNoetherianNat.branch f := hVeq ▸ hxV
          rcases hx1 with h1 | h2
          · exact hxnot (Or.inl (Or.inr h1))
          · obtain ⟨f, hf, hxf⟩ := mem_iUnion₂.1 h2
            exact hxnot (Or.inr (mem_iUnion₂.2 ⟨f, Finset.mem_union_right _ hf, hxf⟩))
  have hS₁ : IsPreconnected S₁ := hpre Even fun N ↦ ⟨2 * N, by omega, ⟨N, by omega⟩⟩
  have hS₂ : IsPreconnected S₂ := hpre (fun n ↦ ¬Even n) fun N ↦
    ⟨2 * N + 1, by omega, by rintro ⟨k, hk⟩; omega⟩
  have hdisj : Disjoint S₁ S₂ := Set.disjoint_left.2 fun _ h1 h2 ↦ h2 h1
  have hunion : S₁ ∪ S₂ = univ := by
    ext x; simp only [mem_union, mem_univ, iff_true, S₁, S₂]; exact em _
  rcases h.partition_subsingleton S₁ S₂ hS₁ hS₂ hdisj hunion with h1 | h2
  · have hEq := h1 (show (⟨[]⟩ : AlmostDisjointNoetherianNat) ∈ S₁ from ⟨0, rfl⟩)
      (show (⟨[false, false]⟩ : AlmostDisjointNoetherianNat) ∈ S₁ from ⟨1, rfl⟩)
    have := congrArg (fun z : AlmostDisjointNoetherianNat ↦ z.val.length) hEq
    simp only [List.length_nil, List.length_cons, zero_add, Nat.reduceAdd,
        OfNat.zero_ne_ofNat] at this
  · have hEq := h2 (show (⟨[false]⟩ : AlmostDisjointNoetherianNat) ∈ S₂ by
        rintro ⟨k, hk⟩; simp only [List.length_cons, List.length_nil, zero_add] at hk; omega)
      (show (⟨[false, false, false]⟩ : AlmostDisjointNoetherianNat) ∈ S₂ by
        rintro ⟨k, hk⟩; simp at hk; omega)
    have := congrArg (fun z : AlmostDisjointNoetherianNat ↦ z.val.length) hEq
    simp only [List.length_cons, List.length_nil, zero_add, Nat.reduceAdd,
        OfNat.one_ne_ofNat] at this

private theorem adnn_exists_antichain {s : Set AlmostDisjointNoetherianNat}
    (hcov : ¬∃ (F : Set AlmostDisjointNoetherianNat) (S : Finset (ℕ → Bool)),
      F.Finite ∧ s ⊆ F ∪ ⋃ f ∈ S, AlmostDisjointNoetherianNat.branch f) :
    ∃ u : ℕ → AlmostDisjointNoetherianNat, (∀ n, u n ∈ s) ∧
      ∀ i j : ℕ, i < j → ¬((u i).val <+: (u j).val) ∧ ¬((u j).val <+: (u i).val) := by
  classical
  let IsFat : List Bool → Prop := fun w ↦
    ∀ (F : Set AlmostDisjointNoetherianNat) (S : Finset (ℕ → Bool)), F.Finite →
      ¬ ({y ∈ s | w <+: y.val} ⊆ F ∪ ⋃ f ∈ S, AlmostDisjointNoetherianNat.branch f)
  have hfat_nil : IsFat [] := fun F S hF hsub ↦ hcov ⟨F, S, hF, fun y hy ↦
    hsub ⟨hy, List.nil_prefix⟩⟩
  have hfat_child : ∀ w : List Bool, IsFat w →
      IsFat (w ++ [false]) ∨ IsFat (w ++ [true]) := fun w hw ↦ by
    by_contra hnot
    dsimp only [IsFat] at hnot
    push Not at hnot
    obtain ⟨⟨F₁, S₁, hF₁, hsub₁⟩, ⟨F₂, S₂, hF₂, hsub₂⟩⟩ := hnot
    apply hw (insert ⟨w⟩ (F₁ ∪ F₂)) (S₁ ∪ S₂) ((hF₁.union hF₂).insert _)
    intro y ⟨hys, hwy⟩
    obtain ⟨t, ht⟩ := hwy
    cases t with
    | nil =>
      simp only [List.append_nil] at ht
      exact Or.inl (Or.inl (AlmostDisjointNoetherianNat.ext ht.symm))
    | cons b t' =>
      cases b
      · have hpref : w ++ [false] <+: y.val := ⟨t', by simpa [List.append_assoc] using ht⟩
        rcases hsub₁ ⟨hys, hpref⟩ with h1 | h2
        · exact Or.inl (Or.inr (Or.inl h1))
        · obtain ⟨f, hf, hyf⟩ := mem_iUnion₂.1 h2
          exact Or.inr (mem_iUnion₂.2 ⟨f, Finset.mem_union_left _ hf, hyf⟩)
      · have hpref : w ++ [true] <+: y.val := ⟨t', by simpa [List.append_assoc] using ht⟩
        rcases hsub₂ ⟨hys, hpref⟩ with h1 | h2
        · exact Or.inl (Or.inr (Or.inr h1))
        · obtain ⟨f, hf, hyf⟩ := mem_iUnion₂.1 h2
          exact Or.inr (mem_iUnion₂.2 ⟨f, Finset.mem_union_right _ hf, hyf⟩)
  have hfat_step : ∀ w : List Bool, IsFat w →
      ∃ w' : List Bool, ∃ y ∈ s, IsFat w' ∧ w <+: w' ∧ w <+: y.val ∧
        ¬(w' <+: y.val) ∧ ¬(y.val <+: w') := fun w hw ↦ by
    by_contra hno
    push Not at hno
    let step : {v : List Bool // IsFat v} → {v : List Bool // IsFat v} := fun v ↦
      if h : IsFat (v.val ++ [false]) then ⟨v.val ++ [false], h⟩
      else ⟨v.val ++ [true], (hfat_child v.val v.property).resolve_left h⟩
    let seq : ℕ → {v : List Bool // IsFat v} := Nat.rec ⟨w, hw⟩ fun _ v ↦ step v
    have hseq_pref : ∀ k : ℕ, w <+: (seq k).val := fun k ↦ by
      induction k with
      | zero => exact List.prefix_rfl
      | succ k ih =>
        dsimp only [seq, step]
        split_ifs <;> exact ih.trans (List.prefix_append _ _)
    have hseq_len : ∀ k : ℕ, (seq k).val.length = w.length + k := fun k ↦ by
      induction k with
      | zero => simp only [Nat.rec_zero, add_zero, seq]
      | succ k ih =>
        change (step (seq k)).val.length = w.length + (k + 1)
        dsimp only [step]
        split_ifs <;> simp [ih, Nat.add_assoc]
    have hseq_step_pref : ∀ k : ℕ, (seq k).val <+: (seq (k + 1)).val := fun k ↦ by
      dsimp [seq, step]; split_ifs <;> exact List.prefix_append _ _
    have hseq_mono : ∀ k m : ℕ, k ≤ m → (seq k).val <+: (seq m).val := fun k m hkm ↦ by
      induction m with
      | zero =>
        have hk0 : k = 0 := Nat.eq_zero_of_le_zero hkm
        subst hk0; exact List.prefix_rfl
      | succ m ih =>
        rcases Nat.eq_or_lt_of_le hkm with rfl | hlt
        · exact List.prefix_rfl
        · exact (ih (Nat.le_of_lt_succ hlt)).trans (hseq_step_pref m)
    have hoff_empty : ∀ k : ℕ, ∀ y ∈ s, (seq k).val <+: y.val →
        y.val = (seq k).val ∨ (seq (k + 1)).val <+: y.val := fun k y hys hpref ↦ by
      obtain ⟨t, ht⟩ := hpref
      cases t with
      | nil => left; simpa only [List.append_nil] using ht.symm
      | cons b t' =>
        right
        by_cases hgood : (seq (k + 1)).val <+: y.val
        · exact hgood
        · exfalso
          have hnot1 : ¬((seq (k + 1)).val <+: y.val) := hgood
          have hnot2 : ¬(y.val <+: (seq (k + 1)).val) := fun hle ↦ by
            have hlen1 := hle.length_le
            have hlen2 : y.val.length = (seq k).val.length + (t'.length + 1) := by
              rw [← ht]; simp
            have hlen3 : (seq (k + 1)).val.length = (seq k).val.length + 1 := by
              rw [hseq_len (k + 1), hseq_len k]; omega
            have ht'0 : t' = [] := by
              cases t' with
              | nil => rfl
              | cons _ _ => simp only [List.length_cons] at hlen2; omega
            subst ht'0
            have hsame : y.val = (seq (k + 1)).val :=
              hle.eq_of_length (by rw [hlen2, hlen3]; simp)
            exact hgood (hsame ▸ List.prefix_rfl)
          exact hnot2 (hno (seq (k + 1)).val y hys (seq (k + 1)).property (hseq_pref (k + 1))
            ((hseq_pref k).trans ⟨b :: t', ht⟩) hnot1)
    let g : ℕ → Bool := fun i ↦ ((seq (i + 1)).val[i]?).getD false
    have hseq_sub_branch : ∀ k : ℕ, (⟨(seq k).val⟩ : AlmostDisjointNoetherianNat) ∈
        AlmostDisjointNoetherianNat.branch g := fun k ↦ by
      refine ⟨w.length + k, AlmostDisjointNoetherianNat.ext ?_⟩
      apply List.ext_getElem
      · simp [hseq_len k]
      · intro i hi1 hi2
        simp only [List.getElem_ofFn, g]
        have hik : i < (seq k).val.length := hi2
        have hik' : i < w.length + k := by rw [← hseq_len k]; exact hik
        have hpref1 : (seq (i + 1)).val <+: (seq (w.length + k)).val :=
          hseq_mono (i + 1) (w.length + k) (by omega)
        have hpref2 : (seq k).val <+: (seq (w.length + k)).val :=
          hseq_mono k (w.length + k) (by omega)
        have hget1 : (seq (i + 1)).val[i]? = (seq (w.length + k)).val[i]? := by
          obtain ⟨t, ht⟩ := hpref1
          have hleni : (seq (i + 1)).val.length = w.length + (i + 1) := hseq_len (i + 1)
          rw [← ht, List.getElem?_append_left (by rw [hleni]; omega)]
        have hget2 : (seq k).val[i]? = (seq (w.length + k)).val[i]? := by
          obtain ⟨t, ht⟩ := hpref2
          rw [← ht, List.getElem?_append_left hik]
        rw [hget1, ← hget2, List.getElem?_eq_getElem hik]
        rfl
    apply hw ∅ {g} finite_empty
    intro y ⟨hys, hwy⟩
    have hall : ∀ k : ℕ, k ≤ y.val.length - w.length → (seq k).val <+: y.val := fun k ↦ by
      induction k with
      | zero => intro _; exact hwy
      | succ k ih =>
        intro hk
        have hpk : (seq k).val <+: y.val := ih (by omega)
        rcases hoff_empty k y hys hpk with hEq | hnext
        · exfalso
          have := congrArg List.length hEq
          rw [hseq_len k] at this
          omega
        · exact hnext
    let k₀ := y.val.length - w.length
    have hpk₀ : (seq k₀).val <+: y.val := hall k₀ le_rfl
    have hlen_w : w.length ≤ y.val.length := hwy.length_le
    have hyEq : y.val = (seq k₀).val :=
      (hpk₀.eq_of_length (by rw [hseq_len k₀]; omega)).symm
    have hyEq' : y = ⟨(seq k₀).val⟩ := AlmostDisjointNoetherianNat.ext hyEq
    exact Or.inr (mem_iUnion₂.2 ⟨g, Finset.mem_singleton_self g,
      hyEq'.symm ▸ hseq_sub_branch k₀⟩)
  let nextPair : {v : List Bool // IsFat v} →
      {v : List Bool // IsFat v} × AlmostDisjointNoetherianNat := fun v ↦
    let h := hfat_step v.val v.property
    (⟨h.choose, h.choose_spec.choose_spec.2.1⟩, h.choose_spec.choose)
  let state : ℕ → {v : List Bool // IsFat v} :=
    Nat.rec ⟨[], hfat_nil⟩ fun _ v ↦ (nextPair v).1
  let u : ℕ → AlmostDisjointNoetherianNat := fun n ↦ (nextPair (state n)).2
  have hu_mem : ∀ n : ℕ, u n ∈ s := fun n ↦
    (hfat_step (state n).val (state n).property).choose_spec.choose_spec.1
  have hstate_step : ∀ n : ℕ, (state n).val <+: (state (n + 1)).val := fun n ↦
    (hfat_step (state n).val (state n).property).choose_spec.choose_spec.2.2.1
  have hstate_mono : ∀ m n : ℕ, m ≤ n → (state m).val <+: (state n).val := fun m n hmn ↦ by
    induction n with
    | zero =>
      have hm0 : m = 0 := Nat.eq_zero_of_le_zero hmn
      subst hm0; exact List.prefix_rfl
    | succ n ih =>
      rcases Nat.eq_or_lt_of_le hmn with rfl | hlt
      · exact List.prefix_rfl
      · exact (ih (Nat.le_of_lt_succ hlt)).trans (hstate_step n)
  have hu_pref : ∀ n : ℕ, (state n).val <+: (u n).val := fun n ↦
    (hfat_step (state n).val (state n).property).choose_spec.choose_spec.2.2.2.1
  have hu_not1 : ∀ n : ℕ, ¬((state (n + 1)).val <+: (u n).val) := fun n ↦
    (hfat_step (state n).val (state n).property).choose_spec.choose_spec.2.2.2.2.1
  have hu_not2 : ∀ n : ℕ, ¬((u n).val <+: (state (n + 1)).val) := fun n ↦
    (hfat_step (state n).val (state n).property).choose_spec.choose_spec.2.2.2.2.2
  refine ⟨u, hu_mem, fun i j hij ↦ ?_⟩
  have hsub : (state (i + 1)).val <+: (u j).val :=
    (hstate_mono (i + 1) j hij).trans (hu_pref j)
  constructor
  · intro hle
    rcases List.prefix_or_prefix_of_prefix hle hsub with h1 | h2
    · exact hu_not2 i h1
    · exact hu_not1 i h2
  · intro hle
    exact hu_not1 i (hsub.trans hle)

/-- `AlmostDisjointNoetherianNat` is Fréchet–Urysohn. -/
theorem almostDisjointNoetherianNat_frechetUrysohnSpace :
    FrechetUrysohnSpace AlmostDisjointNoetherianNat where
  closure_subset_seqClosure s x hxs := by
    classical
    by_cases hx_mem : x ∈ s
    · exact ⟨fun _ ↦ x, fun _ ↦ hx_mem, tendsto_const_nhds⟩
    · by_cases hcov : ∃ (F : Set AlmostDisjointNoetherianNat) (S : Finset (ℕ → Bool)),
          F.Finite ∧ s ⊆ F ∪ ⋃ f ∈ S, AlmostDisjointNoetherianNat.branch f
      · obtain ⟨F, S, hFfin, hsub⟩ := hcov
        have hex_f : ∃ f ∈ S, (s ∩ AlmostDisjointNoetherianNat.branch f).Infinite ∧
            x ∈ AlmostDisjointNoetherianNat.branch f := by
          by_contra hno
          push Not at hno
          let S' : Finset (ℕ → Bool) := S.filter fun f ↦
            (s ∩ AlmostDisjointNoetherianNat.branch f).Infinite
          let F' : Set AlmostDisjointNoetherianNat :=
            (s ∩ F) ∪ ⋃ f ∈ S.filter (fun f ↦ (s ∩ AlmostDisjointNoetherianNat.branch f).Finite),
              (s ∩ AlmostDisjointNoetherianNat.branch f)
          have hF'fin : F'.Finite := (hFfin.subset inter_subset_right).union
            ((S.filter _).finite_toSet.biUnion fun f hf ↦ (Finset.mem_filter.1 hf).2)
          let C : Set AlmostDisjointNoetherianNat :=
            F' ∪ ⋃ f ∈ S', AlmostDisjointNoetherianNat.branch f
          have hCcl : IsClosed C := AlmostDisjointNoetherianNat.isClosed_iff.2
            (Or.inr ⟨F', S', hF'fin, rfl⟩)
          have hsC : s ⊆ C := fun y hys ↦ by
            rcases hsub hys with hyF | hyS
            · exact Or.inl (Or.inl ⟨hys, hyF⟩)
            · obtain ⟨f, hfS, hyf⟩ := mem_iUnion₂.1 hyS
              by_cases hinf : (s ∩ AlmostDisjointNoetherianNat.branch f).Infinite
              · exact Or.inr (mem_iUnion₂.2 ⟨f, Finset.mem_filter.2 ⟨hfS, hinf⟩, hyf⟩)
              · exact Or.inl (Or.inr (mem_iUnion₂.2
                  ⟨f, Finset.mem_filter.2 ⟨hfS, Set.not_infinite.1 hinf⟩, hys, hyf⟩))
          have hxC : x ∈ C := closure_minimal hsC hCcl hxs
          rcases hxC with (⟨hxs', _⟩ | hfin_mem) | hS'mem
          · exact hx_mem hxs'
          · obtain ⟨_, _, hxs', _⟩ := mem_iUnion₂.1 hfin_mem
            exact hx_mem hxs'
          · obtain ⟨f, hfS', hxf⟩ := mem_iUnion₂.1 hS'mem
            exact hno f (Finset.mem_filter.1 hfS').1 (Finset.mem_filter.1 hfS').2 hxf
        obtain ⟨f, _, hinf, hxf⟩ := hex_f
        let e : ℕ ↪ ↥(s ∩ AlmostDisjointNoetherianNat.branch f) := hinf.natEmbedding
        refine ⟨fun n ↦ (e n).val, fun n ↦ (e n).property.1, ?_⟩
        rw [tendsto_nhds]
        intro U hU hxU
        rcases AlmostDisjointNoetherianNat.isClosed_iff.1 hU.isClosed_compl with
          hEq | ⟨F', S', hF'fin, hEq⟩
        · exact (hEq ▸ mem_univ x) hxU |>.elim
        · have hfnot : f ∉ S' := fun hfS' ↦ by
            have : x ∈ Uᶜ := hEq.symm ▸ Or.inr (mem_iUnion₂.2 ⟨f, hfS', hxf⟩)
            exact this hxU
          have hbad_fin : (AlmostDisjointNoetherianNat.branch f ∩ Uᶜ).Finite := by
            rw [hEq, inter_union_distrib_left, inter_iUnion₂]
            exact (hF'fin.subset inter_subset_right).union
              (S'.finite_toSet.biUnion fun g hg ↦
                adnn_branch_inter_finite fun hEq' ↦ hfnot (hEq' ▸ hg))
          have hpre_fin : {n : ℕ | (e n).val ∉ U}.Finite :=
            (hbad_fin.preimage (Subtype.val_injective.comp e.injective).injOn).subset
              fun n hn ↦ ⟨(e n).property.2, hn⟩
          refine Filter.eventually_atTop.2 ⟨hpre_fin.toFinset.sup id + 1, fun n hn ↦ ?_⟩
          by_contra hnot
          have hmem : n ∈ hpre_fin.toFinset := hpre_fin.mem_toFinset.2 hnot
          have hle : n ≤ hpre_fin.toFinset.sup id := Finset.le_sup (f := id) hmem
          omega
      · obtain ⟨u, hu_mem, hantichain⟩ := adnn_exists_antichain hcov
        refine ⟨u, hu_mem, ?_⟩
        rw [tendsto_nhds]
        intro U hU hxU
        rcases AlmostDisjointNoetherianNat.isClosed_iff.1 hU.isClosed_compl with
          hEq | ⟨F', S', hF'fin, hEq⟩
        · exact (hEq ▸ mem_univ x) hxU |>.elim
        · have hu_inj : Function.Injective u := fun i j hEq' ↦ by
            by_contra hne
            rcases lt_or_gt_of_ne hne with hlt | hgt
            · exact (hantichain i j hlt).1 (hEq' ▸ List.prefix_rfl)
            · exact (hantichain j i hgt).1 (hEq'.symm ▸ List.prefix_rfl)
          have hbranch_sub : ∀ f : ℕ → Bool,
              {n : ℕ | u n ∈ AlmostDisjointNoetherianNat.branch f}.Subsingleton :=
            fun f i hi j hj ↦ by
              by_contra hne
              obtain ⟨m, hm⟩ := hi
              obtain ⟨k, hk⟩ := hj
              have hcomp : (u i).val <+: (u j).val ∨ (u j).val <+: (u i).val := by
                rcases le_total m k with hmk | hkm
                · left
                  rw [← hm, ← hk]
                  refine ⟨List.ofFn fun r : Fin (k - m) ↦ f (m + r.val), ?_⟩
                  apply List.ext_getElem
                  · simp only [List.length_append, List.length_ofFn]; omega
                  · intro r hr1 hr2
                    by_cases hrm : r < m
                    · rw [List.getElem_append_left (by simp [hrm])]; simp
                    · rw [List.getElem_append_right (by simp only [List.length_ofFn]; omega)]
                      simp only [List.length_ofFn, List.getElem_ofFn,
                          Nat.add_sub_cancel' (not_lt.1 hrm)]
                · right
                  rw [← hm, ← hk]
                  refine ⟨List.ofFn fun r : Fin (m - k) ↦ f (k + r.val), ?_⟩
                  apply List.ext_getElem
                  · simp only [List.length_append, List.length_ofFn]; omega
                  · intro r hr1 hr2
                    by_cases hrk : r < k
                    · rw [List.getElem_append_left (by simp [hrk])]; simp
                    · rw [List.getElem_append_right (by simp only [List.length_ofFn]; omega)]
                      simp only [List.length_ofFn, List.getElem_ofFn,
                          Nat.add_sub_cancel' (not_lt.1 hrk)]
              rcases lt_or_gt_of_ne hne with hlt | hgt
              · rcases hcomp with h1 | h2
                · exact (hantichain i j hlt).1 h1
                · exact (hantichain i j hlt).2 h2
              · rcases hcomp with h1 | h2
                · exact (hantichain j i hgt).2 h1
                · exact (hantichain j i hgt).1 h2
          have hbad_fin : {n : ℕ | u n ∉ U}.Finite := by
            have hsub : {n : ℕ | u n ∉ U} ⊆ (u ⁻¹' F') ∪
                ⋃ f ∈ S', {n : ℕ | u n ∈ AlmostDisjointNoetherianNat.branch f} := fun n hn ↦ by
              have hmem : u n ∈ F' ∪ ⋃ f ∈ S', AlmostDisjointNoetherianNat.branch f := hEq ▸ hn
              rcases hmem with h1 | h2
              · exact Or.inl h1
              · obtain ⟨f, hf, hnf⟩ := mem_iUnion₂.1 h2
                exact Or.inr (mem_iUnion₂.2 ⟨f, hf, hnf⟩)
            exact ((hF'fin.preimage hu_inj.injOn).union
              (S'.finite_toSet.biUnion fun f _ ↦ (hbranch_sub f).finite)).subset hsub
          refine Filter.eventually_atTop.2 ⟨hbad_fin.toFinset.sup id + 1, fun n hn ↦ ?_⟩
          by_contra hnot
          have hle : n ≤ hbad_fin.toFinset.sup id :=
            Finset.le_sup (f := id) (hbad_fin.mem_toFinset.2 hnot)
          omega

/-! ### 10. `OmegaOneSuccScottSpace` (8 assertions + cardinality `ℵ₁`) -/

/-- `OmegaOneSuccScottSpace` has cardinality `ℵ₁`. -/
theorem omegaOneSuccScottSpace_mk : #OmegaOneSuccScottSpace = Cardinal.aleph 1 := by
  have heq : #OmegaOneSuccScottSpace = #(Option OmegaOne) :=
    Cardinal.mk_congr ⟨OmegaOneSuccScottSpace.val, OmegaOneSuccScottSpace.mk,
      fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [heq, Cardinal.mk_option, OrdinalCardinalities.omegaOne,
    Cardinal.add_eq_left (Cardinal.aleph0_le_aleph _)
      (Cardinal.one_le_aleph0.trans (Cardinal.aleph0_le_aleph _))]

/-- `OmegaOneSuccScottSpace` has cardinality at most `2 ^ 𝔠`. -/
theorem omegaOneSuccScottSpace_cardinality_at_most : #OmegaOneSuccScottSpace ≤ 2 ^ 𝔠 :=
  OrdinalCardinalities.atMost omegaOneSuccScottSpace_mk

/-- `OmegaOneSuccScottSpace` is hyperconnected. -/
theorem omegaOneSuccScottSpace_preirreducibleSpace :
    PreirreducibleSpace OmegaOneSuccScottSpace :=
  preirreducibleSpace_of_mem_every_nonempty_open ⟨⊤⟩ fun U hU hUne ↦ by
    rcases hU with rfl | rfl | ⟨b, rfl⟩
    · exact (hUne.ne_empty rfl).elim
    · trivial
    · exact WithTop.coe_lt_top b

/-- `OmegaOneSuccScottSpace` is completely normal. -/
theorem omegaOneSuccScottSpace_completelyNormalSpace :
    CompletelyNormalSpace OmegaOneSuccScottSpace :=
  completelyNormalSpace_of_specLE_total fun x y ↦ by
    rcases le_total x.val y.val with h | h
    · exact Or.inl (OmegaOneSuccScottSpace.specLE_iff.2 h)
    · exact Or.inr (OmegaOneSuccScottSpace.specLE_iff.2 h)

/-- `OmegaOneSuccScottSpace` is separable. -/
theorem omegaOneSuccScottSpace_separableSpace : SeparableSpace OmegaOneSuccScottSpace :=
  separableSpace_of_mem_every_nonempty_open ⟨⊤⟩ fun U hU hUne ↦ by
    rcases hU with rfl | rfl | ⟨b, rfl⟩
    · exact (hUne.ne_empty rfl).elim
    · trivial
    · exact WithTop.coe_lt_top b

/-- `OmegaOneSuccScottSpace` is not injectively path connected. -/
theorem omegaOneSuccScottSpace_not_injectivelyPathConnectedSpace :
    ¬InjectivelyPathConnectedSpace OmegaOneSuccScottSpace := fun h ↦ by
  obtain ⟨γ, hγinj⟩ := h.exists_injective_path ⟨(⊥ : OmegaOne)⟩ ⟨⊤⟩
    (fun hEq ↦ WithTop.coe_ne_top (congrArg OmegaOneSuccScottSpace.val hEq))
  let toOpt : OmegaOneSuccScottSpace → Option OmegaOne := fun x ↦
    match x.val with
    | ⊤ => none
    | (α : OmegaOne) => some α
  refine not_injective_continuous_unitInterval_of_omegaOne_tails toOpt (fun β ↦ ?_) (fun c ↦ ?_)
    γ.continuous hγinj
  · have hEq : {x : OmegaOneSuccScottSpace | toOpt x = none ∨
        ∃ α : OmegaOne, toOpt x = some α ∧ β < α} =
        {x : OmegaOneSuccScottSpace | (β : WithTop OmegaOne) < x.val} := by
      ext ⟨x⟩
      cases x with
      | top => simp only [mem_ofPred_eq, reduceCtorEq, false_and, exists_const, or_false,
          WithTop.coe_lt_top, toOpt]
      | coe α => simp only [mem_ofPred_eq, reduceCtorEq, Option.some.injEq, exists_eq_left',
          false_or, WithTop.coe_lt_coe, toOpt]
    rw [hEq]
    exact Or.inr (Or.inr ⟨β, rfl⟩)
  · have hsub : (toOpt ⁻¹' {c}).Subsingleton := fun a ha b hb ↦ by
      have hEq : toOpt a = toOpt b := ha.trans hb.symm
      cases ha' : a.val <;> cases hb' : b.val <;> simp only [toOpt, ha', hb'] at hEq
      · exact OmegaOneSuccScottSpace.ext (ha'.trans hb'.symm)
      · exact (Option.some_ne_none _ hEq.symm).elim
      · exact (Option.some_ne_none _ hEq).elim
      · exact OmegaOneSuccScottSpace.ext (ha'.trans (by rw [Option.some.inj hEq, hb']))
    exact hsub.countable

/-- `OmegaOneSuccScottSpace` does not have countable tightness. -/
theorem omegaOneSuccScottSpace_not_countablyTightSpace :
    ¬CountablyTightSpace OmegaOneSuccScottSpace := fun h ↦ by
  let A : Set OmegaOneSuccScottSpace :=
    range fun α : OmegaOne ↦ (⟨(α : WithTop OmegaOne)⟩ : OmegaOneSuccScottSpace)
  have htop_cl : (⟨⊤⟩ : OmegaOneSuccScottSpace) ∈ closure A := by
    rw [mem_closure_iff]
    rintro U (rfl | rfl | ⟨b, rfl⟩) htopU
    · exact htopU.elim
    · exact ⟨⟨(⊥ : OmegaOne)⟩, trivial, ⊥, rfl⟩
    · exact ⟨⟨(Order.succ b : OmegaOne)⟩, WithTop.coe_lt_coe.2 (Order.lt_succ b), Order.succ b, rfl⟩
  obtain ⟨C, hCA, hCcnt, htopC⟩ := h.out A ⟨⊤⟩ htop_cl
  let S : Set OmegaOne := {α | (⟨(α : WithTop OmegaOne)⟩ : OmegaOneSuccScottSpace) ∈ C}
  have hScnt : S.Countable := hCcnt.preimage fun _ _ hEq ↦
    WithTop.coe_injective (congrArg OmegaOneSuccScottSpace.val hEq)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hScnt
  obtain ⟨x, hxU, hxC⟩ := mem_closure_iff.1 htopC
    {z : OmegaOneSuccScottSpace | (β : WithTop OmegaOne) < z.val}
    (Or.inr (Or.inr ⟨β, rfl⟩)) (WithTop.coe_lt_top β)
  obtain ⟨α, rfl⟩ := hCA hxC
  exact not_lt_of_ge (hβ hxC) (WithTop.coe_lt_coe.1 hxU)

/-- `OmegaOneSuccScottSpace` is not scattered. -/
theorem omegaOneSuccScottSpace_not_scatteredSpace : ¬ScatteredSpace OmegaOneSuccScottSpace :=
  not_scatteredSpace_of_no_max_specLE
    (range fun α : OmegaOne ↦ (⟨(α : WithTop OmegaOne)⟩ : OmegaOneSuccScottSpace))
    ⟨⟨(⊥ : OmegaOne)⟩, ⊥, rfl⟩
    (by
      rintro _ ⟨α, rfl⟩
      refine ⟨⟨(Order.succ α : OmegaOne)⟩, ⟨Order.succ α, rfl⟩, fun hEq ↦
        ne_of_gt (Order.lt_succ α)
          (WithTop.coe_injective (congrArg OmegaOneSuccScottSpace.val hEq)),
        OmegaOneSuccScottSpace.specLE_iff.2 (WithTop.coe_le_coe.2 (Order.le_succ α))⟩)

/-- `OmegaOneSuccScottSpace` has no countable dispersion set. -/
theorem omegaOneSuccScottSpace_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet OmegaOneSuccScottSpace :=
  not_hasCountableDispersionSet_of_uncountable_chain univ
    (fun h ↦ OmegaOneSuccScottSpace.not_countable (Set.countable_univ_iff.1 h))
    fun x _ y _ ↦ by
      rcases le_total x.val y.val with h | h
      · exact Or.inl (OmegaOneSuccScottSpace.specLE_iff.2 h)
      · exact Or.inr (OmegaOneSuccScottSpace.specLE_iff.2 h)

/-! ### 11. `OmegaOneTwoCopiesAlexSpace` (7 assertions + cardinality `ℵ₁`) -/

/-- `OmegaOneTwoCopiesAlexSpace` has cardinality `ℵ₁`. -/
theorem omegaOneTwoCopiesAlexSpace_mk : #OmegaOneTwoCopiesAlexSpace = Cardinal.aleph 1 := by
  have heq : #OmegaOneTwoCopiesAlexSpace = #(OmegaOne × Bool) :=
    Cardinal.mk_congr ⟨OmegaOneTwoCopiesAlexSpace.val, OmegaOneTwoCopiesAlexSpace.mk,
      fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [heq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, OrdinalCardinalities.omegaOne,
    Cardinal.mk_bool, Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph _)
      ((by norm_num : (2 : Cardinal) ≤ ℵ₀).trans (Cardinal.aleph0_le_aleph 1)) (by norm_num)]

/-- `OmegaOneTwoCopiesAlexSpace` has cardinality at most `2 ^ 𝔠`. -/
theorem omegaOneTwoCopiesAlexSpace_cardinality_at_most : #OmegaOneTwoCopiesAlexSpace ≤ 2 ^ 𝔠 :=
  OrdinalCardinalities.atMost omegaOneTwoCopiesAlexSpace_mk

/-- `OmegaOneTwoCopiesAlexSpace` is hyperconnected. -/
theorem omegaOneTwoCopiesAlexSpace_preirreducibleSpace :
    PreirreducibleSpace OmegaOneTwoCopiesAlexSpace where
  isPreirreducible_univ U V hU hV hUne hVne := by
    obtain ⟨x, _, hxU⟩ := hUne
    obtain ⟨y, _, hyV⟩ := hVne
    exact ⟨⟨(Order.succ (max x.val.1 y.val.1), false)⟩, trivial,
      hU x hxU _ (Or.inr (lt_of_le_of_lt (le_max_left _ _) (Order.lt_succ _))),
      hV y hyV _ (Or.inr (lt_of_le_of_lt (le_max_right _ _) (Order.lt_succ _)))⟩

/-- `OmegaOneTwoCopiesAlexSpace` is not normal. -/
theorem omegaOneTwoCopiesAlexSpace_not_normalSpace :
    ¬NormalSpace OmegaOneTwoCopiesAlexSpace := by
  have : PreirreducibleSpace OmegaOneTwoCopiesAlexSpace :=
    omegaOneTwoCopiesAlexSpace_preirreducibleSpace
  have hcl : ∀ b : Bool,
      IsClosed ({(⟨(⊥, b)⟩ : OmegaOneTwoCopiesAlexSpace)} : Set _) := fun b ↦ by
    rw [← isOpen_compl_iff]
    intro x hx y hxy hy
    rw [mem_singleton_iff] at hy; subst hy
    rcases hxy with rfl | hlt
    · exact hx rfl
    · exact not_lt_bot hlt
  exact not_normalSpace_of_hyperconnected_disjoint_closed (hcl false) (hcl true)
    (singleton_nonempty _) (singleton_nonempty _)
    (disjoint_singleton.2 fun hEq ↦
      Bool.false_ne_true (congrArg (fun z : OmegaOneTwoCopiesAlexSpace ↦ z.val.2) hEq))

/-- `OmegaOneTwoCopiesAlexSpace` is not separable. -/
theorem omegaOneTwoCopiesAlexSpace_not_separableSpace :
    ¬SeparableSpace OmegaOneTwoCopiesAlexSpace := fun ⟨⟨D, hDcnt, hDdense⟩⟩ ↦ by
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable
    (hDcnt.image fun x : OmegaOneTwoCopiesAlexSpace ↦ x.val.1)
  let U : Set OmegaOneTwoCopiesAlexSpace := {x | c < x.val.1}
  have hUopen : IsOpen U := fun x hx y hxy ↦ by
    rcases hxy with rfl | hlt
    · exact hx
    · exact lt_trans hx hlt
  obtain ⟨d, hdU, hdD⟩ := hDdense.inter_open_nonempty U hUopen
    ⟨⟨(Order.succ c, false)⟩, Order.lt_succ c⟩
  exact not_lt_of_ge (hc ⟨d, hdD, rfl⟩) hdU

/-- `OmegaOneTwoCopiesAlexSpace` is not injectively path connected. -/
theorem omegaOneTwoCopiesAlexSpace_not_injectivelyPathConnectedSpace :
    ¬InjectivelyPathConnectedSpace OmegaOneTwoCopiesAlexSpace := fun h ↦ by
  obtain ⟨γ, hγinj⟩ := h.exists_injective_path ⟨(⊥, false)⟩ ⟨(⊥, true)⟩ (fun hEq ↦
    Bool.false_ne_true (congrArg (fun z : OmegaOneTwoCopiesAlexSpace ↦ z.val.2) hEq))
  refine not_injective_continuous_unitInterval_of_omegaOne_tails
    (fun x : OmegaOneTwoCopiesAlexSpace ↦ some x.val.1) (fun β ↦ ?_) (fun c ↦ ?_)
    γ.continuous hγinj
  · intro x hx y hxy
    rcases hx with hnone | ⟨α, hα, hlt⟩
    · exact (Option.some_ne_none _ hnone).elim
    · have hαeq : x.val.1 = α := Option.some.inj hα
      rcases hxy with rfl | hlt'
      · exact Or.inr ⟨α, hα, hlt⟩
      · exact Or.inr ⟨y.val.1, rfl, lt_trans (hαeq ▸ hlt) hlt'⟩
  · cases c with
    | none => exact countable_empty.mono fun _ h ↦ Option.some_ne_none _ h
    | some α =>
      have hsub : (fun x : OmegaOneTwoCopiesAlexSpace ↦ some x.val.1) ⁻¹' {some α} ⊆
          {⟨(α, false)⟩, ⟨(α, true)⟩} := by
        rintro ⟨⟨γ, b⟩⟩ hEq
        have hγα : γ = α := Option.some.inj hEq
        subst hγα; cases b <;> simp
      exact (((finite_singleton _).insert _).subset hsub).countable

/-- `OmegaOneTwoCopiesAlexSpace` is not locally injectively path connected. -/
theorem omegaOneTwoCopiesAlexSpace_not_locallyInjectivelyPathConnectedSpace :
    ¬LocallyInjectivelyPathConnectedSpace OmegaOneTwoCopiesAlexSpace := fun h ↦ by
  obtain ⟨V, hVopen, h0V, _, hVarc⟩ := h.exists_open ⟨(⊥, false)⟩ univ isOpen_univ trivial
  have h1V : (⟨(Order.succ ⊥, false)⟩ : OmegaOneTwoCopiesAlexSpace) ∈ V :=
    hVopen _ h0V _ (Or.inr (Order.lt_succ ⊥))
  obtain ⟨γ, hγinj⟩ := hVarc.exists_injective_path ⟨⟨(⊥, false)⟩, h0V⟩
    ⟨⟨(Order.succ ⊥, false)⟩, h1V⟩ (fun hEq ↦
      ne_of_lt (Order.lt_succ (⊥ : OmegaOne))
        (congrArg (fun z : OmegaOneTwoCopiesAlexSpace ↦ z.val.1) (congrArg Subtype.val hEq)))
  refine not_injective_continuous_unitInterval_of_omegaOne_tails
    (fun x : OmegaOneTwoCopiesAlexSpace ↦ some x.val.1) (fun β ↦ ?_) (fun c ↦ ?_)
    (continuous_subtypeVal.comp γ.continuous) (Subtype.val_injective.comp hγinj)
  · intro x hx y hxy
    rcases hx with hnone | ⟨α, hα, hlt⟩
    · exact (Option.some_ne_none _ hnone).elim
    · have hαeq : x.val.1 = α := Option.some.inj hα
      rcases hxy with rfl | hlt'
      · exact Or.inr ⟨α, hα, hlt⟩
      · exact Or.inr ⟨y.val.1, rfl, lt_trans (hαeq ▸ hlt) hlt'⟩
  · cases c with
    | none => exact countable_empty.mono fun _ h ↦ Option.some_ne_none _ h
    | some α =>
      have hsub : (fun x : OmegaOneTwoCopiesAlexSpace ↦ some x.val.1) ⁻¹' {some α} ⊆
          {⟨(α, false)⟩, ⟨(α, true)⟩} := by
        rintro ⟨⟨γ, b⟩⟩ hEq
        have hγα : γ = α := Option.some.inj hEq
        subst hγα; cases b <;> simp
      exact (((finite_singleton _).insert _).subset hsub).countable

/-- `OmegaOneTwoCopiesAlexSpace` has no countable dispersion set. -/
theorem omegaOneTwoCopiesAlexSpace_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet OmegaOneTwoCopiesAlexSpace :=
  not_hasCountableDispersionSet_of_uncountable_chain
    (range fun α : OmegaOne ↦ (⟨(α, false)⟩ : OmegaOneTwoCopiesAlexSpace))
    (fun h ↦ not_countable_iff.2 OmegaOne.instUncountable
      (Set.countable_univ_iff.1 (by
        have hinj : Function.Injective (fun α : OmegaOne ↦
            (⟨(α, false)⟩ : OmegaOneTwoCopiesAlexSpace)) := fun _ _ hEq ↦
          congrArg (fun z : OmegaOneTwoCopiesAlexSpace ↦ z.val.1) hEq
        simpa only [preimage_range] using h.preimage hinj)))
    (by
      rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩
      rcases lt_trichotomy α β with h | rfl | h
      · exact Or.inl (OmegaOneTwoCopiesAlexSpace.specLE_iff.2 (Or.inr h))
      · exact Or.inl (specLE_refl _)
      · exact Or.inr (OmegaOneTwoCopiesAlexSpace.specLE_iff.2 (Or.inr h)))

/-! ### 12. `TwoOmegaOneTopScottSpace` (11 assertions + cardinality `ℵ₁`) -/

/-- `TwoOmegaOneTopScottSpace` has cardinality `ℵ₁`. -/
theorem twoOmegaOneTopScottSpace_mk : #TwoOmegaOneTopScottSpace = Cardinal.aleph 1 := by
  have heq : #TwoOmegaOneTopScottSpace = #((OmegaOne × Bool) ⊕ Unit) :=
    Cardinal.mk_congr ⟨TwoOmegaOneTopScottSpace.val, TwoOmegaOneTopScottSpace.mk,
      fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [heq, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_prod,
    Cardinal.lift_id, Cardinal.lift_id, OrdinalCardinalities.omegaOne, Cardinal.mk_bool,
    Cardinal.mk_punit,
    Cardinal.mul_eq_left (Cardinal.aleph0_le_aleph _)
      ((by norm_num : (2 : Cardinal) ≤ ℵ₀).trans (Cardinal.aleph0_le_aleph 1)) (by norm_num),
    Cardinal.add_eq_left (Cardinal.aleph0_le_aleph _)
      (Cardinal.one_le_aleph0.trans (Cardinal.aleph0_le_aleph _))]

/-- `TwoOmegaOneTopScottSpace` has cardinality at most `2 ^ 𝔠`. -/
theorem twoOmegaOneTopScottSpace_cardinality_at_most : #TwoOmegaOneTopScottSpace ≤ 2 ^ 𝔠 :=
  OrdinalCardinalities.atMost twoOmegaOneTopScottSpace_mk

/-- `TwoOmegaOneTopScottSpace` is hyperconnected. -/
theorem twoOmegaOneTopScottSpace_preirreducibleSpace :
    PreirreducibleSpace TwoOmegaOneTopScottSpace :=
  preirreducibleSpace_of_mem_every_nonempty_open ⟨Sum.inr ()⟩ fun U hU hUne ↦ by
    rcases hU with rfl | ⟨_, _, _, _, rfl⟩
    · exact (hUne.ne_empty rfl).elim
    · trivial

/-- `TwoOmegaOneTopScottSpace` is not normal. -/
theorem twoOmegaOneTopScottSpace_not_normalSpace : ¬NormalSpace TwoOmegaOneTopScottSpace := by
  have : PreirreducibleSpace TwoOmegaOneTopScottSpace :=
    twoOmegaOneTopScottSpace_preirreducibleSpace
  have hclF : IsClosed ({(⟨Sum.inl (⊥, false)⟩ : TwoOmegaOneTopScottSpace)} : Set _) := by
    rw [← isOpen_compl_iff]
    refine Or.inr ⟨Order.succ ⊥, ⊥, Or.inr ⟨⊥, rfl⟩, Or.inl rfl, ?_⟩
    ext ⟨⟨γ, b⟩ | ⟨⟩⟩
    · cases b
      · simp only [mem_compl_iff, mem_singleton_iff, TwoOmegaOneTopScottSpace.basicOpen,
          mem_ofPred_eq, Order.succ_le_iff, bot_lt_iff_ne_bot]
        constructor
        · intro h hγ; exact h (TwoOmegaOneTopScottSpace.ext (by rw [hγ]))
        · intro h hEq
          exact h (congrArg Prod.fst
            (Sum.inl.inj (congrArg TwoOmegaOneTopScottSpace.val hEq)))
      · simp only [mem_compl_iff, mem_singleton_iff, TwoOmegaOneTopScottSpace.mk.injEq,
          Sum.inl.injEq, Prod.mk.injEq, Bool.true_eq_false, and_false, not_false_eq_true,
          TwoOmegaOneTopScottSpace.basicOpen, Order.succ_le_iff, bot_le, mem_ofPred_eq]
    · simp only [mem_compl_iff, mem_singleton_iff, TwoOmegaOneTopScottSpace.mk.injEq, reduceCtorEq,
        not_false_eq_true, TwoOmegaOneTopScottSpace.basicOpen, Order.succ_le_iff, bot_le,
        mem_ofPred_eq]
  have hclT : IsClosed ({(⟨Sum.inl (⊥, true)⟩ : TwoOmegaOneTopScottSpace)} : Set _) := by
    rw [← isOpen_compl_iff]
    refine Or.inr ⟨⊥, Order.succ ⊥, Or.inl rfl, Or.inr ⟨⊥, rfl⟩, ?_⟩
    ext ⟨⟨γ, b⟩ | ⟨⟩⟩
    · cases b
      · simp only [mem_compl_iff, mem_singleton_iff, TwoOmegaOneTopScottSpace.mk.injEq,
          Sum.inl.injEq, Prod.mk.injEq, Bool.false_eq_true, and_false, not_false_eq_true,
          TwoOmegaOneTopScottSpace.basicOpen, bot_le, Order.succ_le_iff, mem_ofPred_eq]
      · simp only [mem_compl_iff, mem_singleton_iff, TwoOmegaOneTopScottSpace.basicOpen,
          mem_ofPred_eq, Order.succ_le_iff, bot_lt_iff_ne_bot]
        constructor
        · intro h hγ; exact h (TwoOmegaOneTopScottSpace.ext (by rw [hγ]))
        · intro h hEq
          exact h (congrArg Prod.fst
            (Sum.inl.inj (congrArg TwoOmegaOneTopScottSpace.val hEq)))
    · simp only [mem_compl_iff, mem_singleton_iff, TwoOmegaOneTopScottSpace.mk.injEq, reduceCtorEq,
        not_false_eq_true, TwoOmegaOneTopScottSpace.basicOpen, bot_le, Order.succ_le_iff,
        mem_ofPred_eq]
  exact not_normalSpace_of_hyperconnected_disjoint_closed hclF hclT
    (singleton_nonempty _) (singleton_nonempty _)
    (disjoint_singleton.2 fun hEq ↦
      Bool.false_ne_true (congrArg Prod.snd
        (Sum.inl.inj (congrArg TwoOmegaOneTopScottSpace.val hEq))))

/-- `TwoOmegaOneTopScottSpace` is separable. -/
theorem twoOmegaOneTopScottSpace_separableSpace : SeparableSpace TwoOmegaOneTopScottSpace :=
  separableSpace_of_mem_every_nonempty_open ⟨Sum.inr ()⟩ fun U hU hUne ↦ by
    rcases hU with rfl | ⟨_, _, _, _, rfl⟩
    · exact (hUne.ne_empty rfl).elim
    · trivial

/-- `TwoOmegaOneTopScottSpace` is locally path connected. -/
theorem twoOmegaOneTopScottSpace_locallyPathConnectedSpace :
    LocallyPathConnectedSpace TwoOmegaOneTopScottSpace :=
  locallyPathConnectedSpace_of_forall_open_isPathConnected fun V hV hVne ↦ by
    have htopV : (⟨Sum.inr ()⟩ : TwoOmegaOneTopScottSpace) ∈ V := by
      rcases hV with rfl | ⟨_, _, _, _, rfl⟩
      · exact (hVne.ne_empty rfl).elim
      · trivial
    exact ⟨⟨Sum.inr ()⟩, htopV, fun y hyV ↦
      (joinedIn_of_specLE hyV htopV (TwoOmegaOneTopScottSpace.specLE_iff.2 (Or.inl rfl))).symm⟩

private theorem twoOmegaOneTopScottSpace_not_inj_path
    {γ : I → TwoOmegaOneTopScottSpace} (hγcont : Continuous γ) (hγinj : Function.Injective γ) :
    False := by
  let f : TwoOmegaOneTopScottSpace → Option OmegaOne := fun x ↦
    match x.val with
    | Sum.inr () => none
    | Sum.inl (α, _) => some α
  refine not_injective_continuous_unitInterval_of_omegaOne_tails f (fun β ↦ ?_) (fun c ↦ ?_)
    hγcont hγinj
  · have hEq : {x : TwoOmegaOneTopScottSpace | f x = none ∨ ∃ α, f x = some α ∧ β < α} =
        TwoOmegaOneTopScottSpace.basicOpen (Order.succ β) (Order.succ β) := by
      ext ⟨⟨α, b⟩ | ⟨⟩⟩
      · cases b <;> simp [f, TwoOmegaOneTopScottSpace.basicOpen, Order.succ_le_iff]
      · simp only [mem_ofPred_eq, reduceCtorEq, false_and, exists_const, or_false,
          TwoOmegaOneTopScottSpace.basicOpen, Order.succ_le_iff, f]
    rw [hEq]
    exact Or.inr ⟨Order.succ β, Order.succ β, Or.inr ⟨β, rfl⟩, Or.inr ⟨β, rfl⟩, rfl⟩
  · cases c with
    | none =>
      have hsub : f ⁻¹' {none} ⊆ {⟨Sum.inr ()⟩} := by
        rintro ⟨⟨α, b⟩ | ⟨⟩⟩ hEq
        · simp only [mem_preimage, mem_singleton_iff, reduceCtorEq, f] at hEq
        · rfl
      exact (countable_singleton _).mono hsub
    | some α =>
      have hsub : f ⁻¹' {some α} ⊆ {⟨Sum.inl (α, false)⟩, ⟨Sum.inl (α, true)⟩} := by
        rintro ⟨⟨γ, b⟩ | ⟨⟩⟩ hEq
        · have hγα : γ = α := Option.some.inj hEq
          subst hγα; cases b <;> simp
        · simp only [mem_preimage, mem_singleton_iff, reduceCtorEq, f] at hEq
      exact (((finite_singleton _).insert _).subset hsub).countable

/-- `TwoOmegaOneTopScottSpace` is not injectively path connected. -/
theorem twoOmegaOneTopScottSpace_not_injectivelyPathConnectedSpace :
    ¬InjectivelyPathConnectedSpace TwoOmegaOneTopScottSpace := fun h ↦ by
  obtain ⟨γ, hγinj⟩ := h.exists_injective_path ⟨Sum.inl (⊥, false)⟩ ⟨Sum.inr ()⟩
    (fun hEq ↦ Sum.inl_ne_inr (congrArg TwoOmegaOneTopScottSpace.val hEq))
  exact twoOmegaOneTopScottSpace_not_inj_path γ.continuous hγinj

/-- `TwoOmegaOneTopScottSpace` is not locally injectively path connected. -/
theorem twoOmegaOneTopScottSpace_not_locallyInjectivelyPathConnectedSpace :
    ¬LocallyInjectivelyPathConnectedSpace TwoOmegaOneTopScottSpace := fun h ↦ by
  obtain ⟨V, hVopen, htopV, _, hVarc⟩ := h.exists_open ⟨Sum.inr ()⟩ univ isOpen_univ trivial
  rcases hVopen with rfl | ⟨α, β, _, _, rfl⟩
  · exact htopV
  · have hmem : (⟨Sum.inl (α, false)⟩ : TwoOmegaOneTopScottSpace) ∈
        TwoOmegaOneTopScottSpace.basicOpen α β := show α ≤ α from le_rfl
    obtain ⟨γ, hγinj⟩ := hVarc.exists_injective_path ⟨⟨Sum.inl (α, false)⟩, hmem⟩
      ⟨⟨Sum.inr ()⟩, htopV⟩ (fun hEq ↦
        Sum.inl_ne_inr (congrArg TwoOmegaOneTopScottSpace.val (congrArg Subtype.val hEq)))
    exact twoOmegaOneTopScottSpace_not_inj_path
      (continuous_subtypeVal.comp γ.continuous) (Subtype.val_injective.comp hγinj)

/-- `TwoOmegaOneTopScottSpace` does not have countable tightness. -/
theorem twoOmegaOneTopScottSpace_not_countablyTightSpace :
    ¬CountablyTightSpace TwoOmegaOneTopScottSpace := fun h ↦ by
  let A : Set TwoOmegaOneTopScottSpace :=
    range fun α : OmegaOne ↦ (⟨Sum.inl (α, false)⟩ : TwoOmegaOneTopScottSpace)
  have htop_cl : (⟨Sum.inr ()⟩ : TwoOmegaOneTopScottSpace) ∈ closure A := by
    rw [mem_closure_iff]
    rintro U (rfl | ⟨α, β, _, _, rfl⟩) htopU
    · exact htopU.elim
    · exact ⟨⟨Sum.inl (α, false)⟩, show α ≤ α from le_rfl, α, rfl⟩
  obtain ⟨C, hCA, hCcnt, htopC⟩ := h.out A ⟨Sum.inr ()⟩ htop_cl
  let S : Set OmegaOne := {α | (⟨Sum.inl (α, false)⟩ : TwoOmegaOneTopScottSpace) ∈ C}
  have hScnt : S.Countable := hCcnt.preimage fun _ _ hEq ↦
    congrArg Prod.fst (Sum.inl.inj (congrArg TwoOmegaOneTopScottSpace.val hEq))
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hScnt
  obtain ⟨x, hxU, hxC⟩ := mem_closure_iff.1 htopC
    (TwoOmegaOneTopScottSpace.basicOpen (Order.succ β) ⊥)
    (Or.inr ⟨Order.succ β, ⊥, Or.inr ⟨β, rfl⟩, Or.inl rfl, rfl⟩) trivial
  obtain ⟨α, rfl⟩ := hCA hxC
  exact not_le_of_gt (Order.lt_succ_of_le (hβ hxC)) hxU

/-- `TwoOmegaOneTopScottSpace` is sequentially compact. -/
theorem twoOmegaOneTopScottSpace_seqCompactSpace : SeqCompactSpace TwoOmegaOneTopScottSpace :=
  ⟨fun u _ ↦ by
    by_cases htop : ∀ N : ℕ, ∃ n ≥ N, u n = ⟨Sum.inr ()⟩
    · choose f hf using htop
      let φ : ℕ → ℕ := Nat.rec (f 0) fun _ m ↦ f (m + 1)
      have hφ : StrictMono φ := strictMono_nat_of_lt_succ fun n ↦
        Nat.lt_of_succ_le (hf (φ n + 1)).1
      refine ⟨⟨Sum.inr ()⟩, trivial, φ, hφ, ?_⟩
      have hconst : u ∘ φ = fun _ ↦ ⟨Sum.inr ()⟩ := by
        funext n; cases n with
        | zero => exact (hf 0).2
        | succ k => exact (hf (φ k + 1)).2
      rw [hconst]; exact tendsto_const_nhds
    · by_cases hF : ∀ N : ℕ, ∃ n ≥ N, ∃ α : OmegaOne, (u n).val = Sum.inl (α, false)
      · choose f hf using hF
        let φ : ℕ → ℕ := Nat.rec (f 0) fun _ m ↦ f (m + 1)
        have hφ : StrictMono φ := strictMono_nat_of_lt_succ fun n ↦
          Nat.lt_of_succ_le (hf (φ n + 1)).1
        refine ⟨⟨Sum.inl (⊥, false)⟩, trivial, φ, hφ, ?_⟩
        rw [tendsto_nhds]
        rintro U (rfl | ⟨α, β, _, _, rfl⟩) h0U
        · exact h0U.elim
        · have hα : α = ⊥ := le_bot_iff.1 h0U
          subst hα
          refine Filter.Eventually.of_forall fun n ↦ ?_
          have hmem : ∃ γ : OmegaOne, (u (φ n)).val = Sum.inl (γ, false) := by
            cases n with
            | zero => exact (hf 0).2
            | succ k => exact (hf (φ k + 1)).2
          obtain ⟨γ, hγ⟩ := hmem
          change (match (u (φ n)).val with
            | Sum.inr () => True | Sum.inl (γ, false) => ⊥ ≤ γ | Sum.inl (δ, true) => β ≤ δ)
          rw [hγ]
          exact bot_le
      · push Not at htop hF
        obtain ⟨N₁, hN₁⟩ := htop
        obtain ⟨N₂, hN₂⟩ := hF
        let N := max N₁ N₂
        have hN₁le : N₁ ≤ N := le_max_left _ _
        have hN₂le : N₂ ≤ N := le_max_right _ _
        refine ⟨⟨Sum.inl (⊥, true)⟩, trivial, fun k ↦ N + k,
          fun a b hab ↦ by dsimp only; omega, ?_⟩
        rw [tendsto_nhds]
        rintro U (rfl | ⟨α, β, _, _, rfl⟩) h0U
        · exact h0U.elim
        · have hβ : β = ⊥ := le_bot_iff.1 h0U
          subst hβ
          refine Filter.Eventually.of_forall fun k ↦ ?_
          cases hval : (u (N + k)).val with
          | inr v =>
            cases v
            exact (hN₁ (N + k) (by omega) (TwoOmegaOneTopScottSpace.ext hval)).elim
          | inl p =>
            rcases p with ⟨γ, b⟩
            cases b
            · exact (hN₂ (N + k) (by omega) γ hval).elim
            · change (match (u (N + k)).val with
                | Sum.inr () => True | Sum.inl (γ, false) => α ≤ γ | Sum.inl (δ, true) => ⊥ ≤ δ)
              rw [hval]
              exact bot_le⟩

/-- `TwoOmegaOneTopScottSpace` is not scattered. -/
theorem twoOmegaOneTopScottSpace_not_scatteredSpace :
    ¬ScatteredSpace TwoOmegaOneTopScottSpace :=
  not_scatteredSpace_of_no_max_specLE
    (range fun α : OmegaOne ↦ (⟨Sum.inl (α, false)⟩ : TwoOmegaOneTopScottSpace))
    ⟨⟨Sum.inl (⊥, false)⟩, ⊥, rfl⟩
    (by
      rintro _ ⟨α, rfl⟩
      refine ⟨⟨Sum.inl (Order.succ α, false)⟩, ⟨Order.succ α, rfl⟩, fun hEq ↦
        ne_of_gt (Order.lt_succ α)
          (congrArg Prod.fst (Sum.inl.inj (congrArg TwoOmegaOneTopScottSpace.val hEq))),
        TwoOmegaOneTopScottSpace.specLE_iff.2
          (Or.inr ⟨α, Order.succ α, false, rfl, rfl, Order.le_succ α⟩)⟩)

/-- `TwoOmegaOneTopScottSpace` has no countable dispersion set. -/
theorem twoOmegaOneTopScottSpace_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet TwoOmegaOneTopScottSpace :=
  not_hasCountableDispersionSet_of_uncountable_chain
    (range fun α : OmegaOne ↦ (⟨Sum.inl (α, false)⟩ : TwoOmegaOneTopScottSpace))
    (fun h ↦ not_countable_iff.2 OmegaOne.instUncountable
      (Set.countable_univ_iff.1 (by
        have hinj : Function.Injective (fun α : OmegaOne ↦
            (⟨Sum.inl (α, false)⟩ : TwoOmegaOneTopScottSpace)) := fun _ _ hEq ↦
          congrArg Prod.fst (Sum.inl.inj (congrArg TwoOmegaOneTopScottSpace.val hEq))
        simpa only [preimage_range] using h.preimage hinj)))
    (by
      rintro _ ⟨α, rfl⟩ _ ⟨β, rfl⟩
      rcases le_total α β with h | h
      · exact Or.inl (TwoOmegaOneTopScottSpace.specLE_iff.2 (Or.inr ⟨α, β, false, rfl, rfl, h⟩))
      · exact Or.inr (TwoOmegaOneTopScottSpace.specLE_iff.2 (Or.inr ⟨β, α, false, rfl, rfl, h⟩)))

/-! ### 13. `SpecRealSpace` (8 assertions) -/

/-- `SpecRealSpace` has cardinality continuum. -/
theorem specRealSpace_cardinality_c : #SpecRealSpace = 𝔠 := by
  have heq : #SpecRealSpace = #(Option ℝ) :=
    Cardinal.mk_congr ⟨SpecRealSpace.val, SpecRealSpace.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [heq, Cardinal.mk_option, Cardinal.mk_real,
    Cardinal.add_eq_left Cardinal.aleph0_lt_continuum.le
      (Cardinal.one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)]

/-- `SpecRealSpace` is hyperconnected. -/
theorem specRealSpace_preirreducibleSpace : PreirreducibleSpace SpecRealSpace :=
  preirreducibleSpace_of_mem_every_nonempty_open ⟨none⟩ fun U hU hUne ↦ by
    rcases hU with rfl | ⟨h0, _⟩
    · exact (hUne.ne_empty rfl).elim
    · exact h0

/-- `SpecRealSpace` is not normal. -/
theorem specRealSpace_not_normalSpace : ¬NormalSpace SpecRealSpace := by
  have : PreirreducibleSpace SpecRealSpace := specRealSpace_preirreducibleSpace
  have hcl : ∀ r : ℝ, IsClosed ({(⟨some r⟩ : SpecRealSpace)} : Set _) := fun r ↦
    SpecRealSpace.isClosed_iff.2 (Or.inr ⟨fun hEq ↦ Option.some_ne_none r
      (congrArg SpecRealSpace.val hEq.symm), finite_singleton _⟩)
  exact not_normalSpace_of_hyperconnected_disjoint_closed (hcl 0) (hcl 1)
    (singleton_nonempty _) (singleton_nonempty _)
    (disjoint_singleton.2 fun hEq ↦
      zero_ne_one (Option.some.inj (congrArg SpecRealSpace.val hEq)))

/-- `SpecRealSpace` is separable. -/
theorem specRealSpace_separableSpace : SeparableSpace SpecRealSpace :=
  separableSpace_of_mem_every_nonempty_open ⟨none⟩ fun U hU hUne ↦ by
    rcases hU with rfl | ⟨h0, _⟩
    · exact (hUne.ne_empty rfl).elim
    · exact h0

private theorem specRealSpace_continuous_of_injective {f : I → SpecRealSpace}
    (hf : Function.Injective f) : Continuous f := by
  rw [continuous_iff_isClosed]
  intro F hF
  rcases SpecRealSpace.isClosed_iff.1 hF with rfl | ⟨_, hFfin⟩
  · exact isClosed_univ
  · exact (hFfin.preimage hf.injOn).isClosed

private theorem specRealSpace_exists_inj_path_in {U : Set SpecRealSpace} (hU : IsOpen U)
    {x y : SpecRealSpace} (hx : x ∈ U) (hy : y ∈ U) (hxy : x ≠ y) :
    ∃ γ : Path x y, Function.Injective γ ∧ ∀ t : I, γ t ∈ U := by
  classical
  rcases hU with rfl | ⟨_, hUfin⟩
  · exact hx.elim
  · let bad : Set ℝ := (fun r : ℝ ↦ (⟨some r⟩ : SpecRealSpace)) ⁻¹' (Uᶜ ∪ {x, y})
    have hbad_fin : bad.Finite :=
      (hUfin.union ((finite_singleton y).insert x)).preimage
        (Function.Injective.injOn fun _ _ hEq ↦ Option.some.inj (congrArg SpecRealSpace.val hEq))
    let M : ℝ :=
      if h : bad.Nonempty then hbad_fin.toFinset.max' (hbad_fin.toFinset_nonempty.2 h) + 1
      else 1
    have hM_gt : ∀ r ∈ bad, r < M := fun r hr ↦ by
      have hne : bad.Nonempty := ⟨r, hr⟩
      simp only [M, hne, ↓reduceDIte]
      have hle := Finset.le_max' hbad_fin.toFinset r (hbad_fin.mem_toFinset.2 hr)
      linarith
    let f : I → SpecRealSpace := fun t ↦
      if t = 0 then x else if t = 1 then y else ⟨some ((t : ℝ) + M)⟩
    have hf_not_bad : ∀ t : I, t ≠ 0 → t ≠ 1 → (t : ℝ) + M ∉ bad := fun t ht0 _ hmem ↦ by
      have htpos : 0 < (t : ℝ) := lt_of_le_of_ne t.property.1 fun h0 ↦ ht0 (Subtype.ext h0.symm)
      have := hM_gt _ hmem
      linarith
    have hf_inj : Function.Injective f := fun t₁ t₂ hEq ↦ by
      dsimp only [f] at hEq
      by_cases h10 : t₁ = 0 <;> by_cases h20 : t₂ = 0
      · exact h10.trans h20.symm
      · by_cases h21 : t₂ = 1
        · simp only [h10, h21, one_ne_zero, ↓reduceIte] at hEq; exact (hxy hEq).elim
        · simp only [h10, h20, h21, ↓reduceIte] at hEq
          exact (hf_not_bad t₂ h20 h21 (Or.inr (Or.inl hEq.symm))).elim
      · by_cases h11 : t₁ = 1
        · simp only [h20, h11, one_ne_zero, ↓reduceIte] at hEq; exact (hxy hEq.symm).elim
        · simp only [h10, h20, h11, ↓reduceIte] at hEq
          exact (hf_not_bad t₁ h10 h11 (Or.inr (Or.inl hEq))).elim
      · by_cases h11 : t₁ = 1 <;> by_cases h21 : t₂ = 1
        · exact h11.trans h21.symm
        · simp only [h20, h11, h21, one_ne_zero, ↓reduceIte] at hEq
          exact (hf_not_bad t₂ h20 h21 (Or.inr (Or.inr hEq.symm))).elim
        · simp only [h10, h11, h21, one_ne_zero, ↓reduceIte] at hEq
          exact (hf_not_bad t₁ h10 h11 (Or.inr (Or.inr hEq))).elim
        · simp only [h10, h20, h11, h21, ↓reduceIte] at hEq
          have hR := Option.some.inj (congrArg SpecRealSpace.val hEq)
          exact Subtype.ext (by linarith)
    have hf_mem : ∀ t : I, f t ∈ U := fun t ↦ by
      dsimp only [f]
      split_ifs with h1 h2
      · exact hx
      · exact hy
      · by_contra hnot
        exact hf_not_bad t h1 h2 (Or.inl hnot)
    refine ⟨⟨⟨f, specRealSpace_continuous_of_injective hf_inj⟩, by simp [f], by simp [f]⟩,
      hf_inj, hf_mem⟩

/-- `SpecRealSpace` is injectively path connected. -/
theorem specRealSpace_injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace SpecRealSpace
    where
  exists_injective_path x y hxy := by
    obtain ⟨γ, hγinj, _⟩ := specRealSpace_exists_inj_path_in isOpen_univ (mem_univ x)
      (mem_univ y) hxy
    exact ⟨γ, hγinj⟩

/-- `SpecRealSpace` is locally injectively path connected. -/
theorem specRealSpace_locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    SpecRealSpace where
  exists_open x U hU hxU := by
    refine ⟨U, hU, hxU, Subset.rfl, ⟨fun p q hpq ↦ ?_⟩⟩
    obtain ⟨γ, hγinj, hγmem⟩ := specRealSpace_exists_inj_path_in hU p.property q.property
      (fun hEq ↦ hpq (Subtype.ext hEq))
    exact ⟨⟨⟨fun t ↦ ⟨γ t, hγmem t⟩, γ.continuous.subtype_mk hγmem⟩,
      Subtype.ext γ.source, Subtype.ext γ.target⟩,
      fun _ _ hEq ↦ hγinj (congrArg Subtype.val hEq)⟩

/-- `SpecRealSpace` is Fréchet–Urysohn. -/
theorem specRealSpace_frechetUrysohnSpace : FrechetUrysohnSpace SpecRealSpace where
  closure_subset_seqClosure s x hxs := by
    by_cases hx_mem : x ∈ s
    · exact ⟨fun _ ↦ x, fun _ ↦ hx_mem, tendsto_const_nhds⟩
    · by_cases h0 : (⟨none⟩ : SpecRealSpace) ∈ s
      · refine ⟨fun _ ↦ ⟨none⟩, fun _ ↦ h0, ?_⟩
        rw [tendsto_nhds]
        rintro U (rfl | ⟨h0U, _⟩) hxU
        · exact hxU.elim
        · exact Filter.Eventually.of_forall fun _ ↦ h0U
      · have hsinf : s.Infinite := fun hsfin ↦ by
          have hscl : IsClosed s := SpecRealSpace.isClosed_iff.2 (Or.inr ⟨h0, hsfin⟩)
          exact hx_mem (hscl.closure_eq ▸ hxs)
        let e : ℕ ↪ ↥s := hsinf.natEmbedding
        refine ⟨fun n ↦ (e n).val, fun n ↦ (e n).property, ?_⟩
        rw [tendsto_nhds]
        rintro U (rfl | ⟨_, hUfin⟩) hxU
        · exact hxU.elim
        · have hpre_fin : {n : ℕ | (e n).val ∉ U}.Finite :=
            hUfin.preimage (Subtype.val_injective.comp e.injective).injOn
          refine Filter.eventually_atTop.2 ⟨hpre_fin.toFinset.sup id + 1, fun n hn ↦ ?_⟩
          by_contra hnot
          have hle : n ≤ hpre_fin.toFinset.sup id :=
            Finset.le_sup (f := id) (hpre_fin.mem_toFinset.2 hnot)
          omega

/-- `SpecRealSpace` has no countable dispersion set. -/
theorem specRealSpace_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet SpecRealSpace := fun ⟨D, hDcnt, hDtd⟩ ↦ by
  have hDc_unc : ¬Dᶜ.Countable := fun h ↦ by
    have : (univ : Set SpecRealSpace).Countable := by
      rw [← union_compl_self D]; exact hDcnt.union h
    exact SpecRealSpace.not_countable (Set.countable_univ_iff.1 this)
  have hpre : IsPreconnected Dᶜ := by
    intro U V hU hV _ hUne hVne
    rcases hU with rfl | ⟨_, hUfin⟩
    · simp only [empty_subset, inf_of_le_right, Set.not_nonempty_empty] at hUne
    · rcases hV with rfl | ⟨_, hVfin⟩
      · simp only [empty_subset, inf_of_le_right, Set.not_nonempty_empty] at hVne
      · have hne : (Dᶜ \ (Uᶜ ∪ Vᶜ)).Nonempty := by
          by_contra h
          have hsub : Dᶜ ⊆ Uᶜ ∪ Vᶜ := sdiff_eq_empty.1 (Set.not_nonempty_iff_eq_empty.1 h)
          exact hDc_unc ((hUfin.union hVfin).countable.mono hsub)
        obtain ⟨x, hxDc, hxnot⟩ := hne
        exact ⟨x, hxDc, not_not.1 fun h ↦ hxnot (Or.inl h), not_not.1 fun h ↦ hxnot (Or.inr h)⟩
  obtain ⟨x, hxDc⟩ : Dᶜ.Nonempty := by
    by_contra h; exact hDc_unc (Set.not_nonempty_iff_eq_empty.1 h ▸ countable_empty)
  obtain ⟨y, hyDc, hyx⟩ : (Dᶜ \ {x}).Nonempty := by
    by_contra h
    exact hDc_unc ((countable_singleton x).mono (sdiff_eq_empty.1
      (Set.not_nonempty_iff_eq_empty.1 h)))
  exact hyx (hDtd Dᶜ Subset.rfl hpre hyDc hxDc)

/-! ### 14. `PowerNatScottSpace` (5 assertions) -/

/-- `PowerNatScottSpace` is hyperconnected. -/
theorem powerNatScottSpace_preirreducibleSpace : PreirreducibleSpace PowerNatScottSpace :=
  preirreducibleSpace_of_mem_every_nonempty_open ⟨univ⟩ fun U hU ⟨A, hAU⟩ ↦
    specLE_iff_forall_isOpen.1 (PowerNatScottSpace.specLE_iff.2 (subset_univ A.val)) U hU hAU

/-- `PowerNatScottSpace` is fully $T_4$. -/
theorem powerNatScottSpace_fullyT4Space : FullyT4Space PowerNatScottSpace :=
  fullyT4Space_of_bottom_open ⟨∅⟩ fun U hU h0U ↦ by
    ext B
    exact ⟨fun _ ↦ trivial, fun _ ↦
      specLE_iff_forall_isOpen.1 (PowerNatScottSpace.specLE_iff.2 (empty_subset B.val)) U hU h0U⟩

/-- `PowerNatScottSpace` is not completely normal. -/
theorem powerNatScottSpace_not_completelyNormalSpace :
    ¬CompletelyNormalSpace PowerNatScottSpace := fun h ↦ by
  let A : PowerNatScottSpace := ⟨{0}⟩
  let B : PowerNatScottSpace := ⟨{1}⟩
  have hclA : closure ({A} : Set PowerNatScottSpace) = {C | C.val ⊆ {0}} := by
    ext C; exact PowerNatScottSpace.specLE_iff
  have hclB : closure ({B} : Set PowerNatScottSpace) = {C | C.val ⊆ {1}} := by
    ext C; exact PowerNatScottSpace.specLE_iff
  have hAB : Disjoint (closure ({A} : Set PowerNatScottSpace)) {B} := by
    rw [hclA, disjoint_singleton_right]
    intro hsub
    have : (1 : ℕ) ∈ ({0} : Set ℕ) := hsub rfl
    simp only [mem_singleton_iff, one_ne_zero] at this
  have hBA : Disjoint ({A} : Set PowerNatScottSpace) (closure {B}) := by
    rw [hclB, disjoint_singleton_left]
    intro hsub
    have : (0 : ℕ) ∈ ({1} : Set ℕ) := hsub rfl
    simp only [mem_singleton_iff, zero_ne_one] at this
  have hdisj := h.completely_normal hAB hBA
  rw [nhdsSet_singleton, nhdsSet_singleton, Filter.disjoint_iff] at hdisj
  obtain ⟨U, hAU, V, hBV, hUV⟩ := hdisj
  obtain ⟨U', hU'U, hU'open, hAU'⟩ := mem_nhds_iff.1 hAU
  obtain ⟨V', hV'V, hV'open, hBV'⟩ := mem_nhds_iff.1 hBV
  have : PreirreducibleSpace PowerNatScottSpace := powerNatScottSpace_preirreducibleSpace
  obtain ⟨C, _, hCU', hCV'⟩ := PreirreducibleSpace.isPreirreducible_univ U' V' hU'open hV'open
    ⟨A, trivial, hAU'⟩ ⟨B, trivial, hBV'⟩
  exact Set.disjoint_left.1 hUV (hU'U hCU') (hV'V hCV')

private abbrev QPair : Type :=
  {ab : ℚ × ℚ // (0 : ℚ) < ab.1 ∧ ab.1 < ab.2 ∧ ab.2 < 1}

private theorem qpair_sep_Ioo : ∀ t₁ t₂ : I, t₁ ≠ t₂ → (t₁ ≠ 0 ∨ t₂ ≠ 1) → (t₁ ≠ 1 ∨ t₂ ≠ 0) →
    ∃ ab : QPair, ((ab.val.1 : ℝ) < t₁ ∧ (t₁ : ℝ) < ab.val.2 ∧
      ¬((ab.val.1 : ℝ) < t₂ ∧ (t₂ : ℝ) < ab.val.2)) ∨
      ((ab.val.1 : ℝ) < t₂ ∧ (t₂ : ℝ) < ab.val.2 ∧
      ¬((ab.val.1 : ℝ) < t₁ ∧ (t₁ : ℝ) < ab.val.2)) := by
  intro t₁ t₂ hne h01 h10
  have hsub : ∀ u v : I, (u : ℝ) < v → (0 < (u : ℝ) ∨ (v : ℝ) < 1) →
      ∃ ab : QPair, ((ab.val.1 : ℝ) < u ∧ (u : ℝ) < ab.val.2 ∧
        ¬((ab.val.1 : ℝ) < v ∧ (v : ℝ) < ab.val.2)) ∨
        ((ab.val.1 : ℝ) < v ∧ (v : ℝ) < ab.val.2 ∧
        ¬((ab.val.1 : ℝ) < u ∧ (u : ℝ) < ab.val.2)) := by
    intro u v huv hor
    rcases hor with hu0 | hv1
    · obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn hu0
      obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn huv
      have hb_lt1 : (b : ℝ) < 1 := lt_of_lt_of_le hb2 v.property.2
      refine ⟨⟨(a, b), by exact_mod_cast ha1, by exact_mod_cast lt_trans ha2 hb1,
        by exact_mod_cast hb_lt1⟩, Or.inl ⟨ha2, hb1, fun h ↦ not_lt_of_gt hb2 h.2⟩⟩
    · obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn huv
      obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn hv1
      have ha_pos : (0 : ℝ) < a := lt_of_le_of_lt u.property.1 ha1
      refine ⟨⟨(a, b), by exact_mod_cast ha_pos, by exact_mod_cast lt_trans ha2 hb1,
        by exact_mod_cast hb2⟩, Or.inr ⟨ha2, hb1, fun h ↦ not_lt_of_gt ha1 h.1⟩⟩
  rcases lt_or_gt_of_ne (fun hEq : (t₁ : ℝ) = t₂ ↦ hne (Subtype.ext hEq)) with hlt | hgt
  · have hor : 0 < (t₁ : ℝ) ∨ (t₂ : ℝ) < 1 := by
      rcases h01 with h1 | h2
      · left; exact lt_of_le_of_ne t₁.property.1 fun h0 ↦ h1 (Subtype.ext h0.symm)
      · right; exact lt_of_le_of_ne t₂.property.2 fun h1 ↦ h2 (Subtype.ext h1)
    exact hsub t₁ t₂ hlt hor
  · have hor : 0 < (t₂ : ℝ) ∨ (t₁ : ℝ) < 1 := by
      rcases h10 with h1 | h2
      · right; exact lt_of_le_of_ne t₁.property.2 fun h1' ↦ h1 (Subtype.ext h1')
      · left; exact lt_of_le_of_ne t₂.property.1 fun h0 ↦ h2 (Subtype.ext h0.symm)
    obtain ⟨ab, h1 | h2⟩ := hsub t₂ t₁ hgt hor
    · exact ⟨ab, Or.inr h1⟩
    · exact ⟨ab, Or.inl h2⟩

private theorem qpair_sep_Icc : ∀ t₁ t₂ : I, t₁ ≠ t₂ → (t₁ ≠ 0 ∨ t₂ ≠ 1) → (t₁ ≠ 1 ∨ t₂ ≠ 0) →
    ∃ ab : QPair, (((ab.val.1 : ℝ) ≤ t₁ ∧ (t₁ : ℝ) ≤ ab.val.2) ∧
      ¬((ab.val.1 : ℝ) ≤ t₂ ∧ (t₂ : ℝ) ≤ ab.val.2)) ∨
      (((ab.val.1 : ℝ) ≤ t₂ ∧ (t₂ : ℝ) ≤ ab.val.2) ∧
      ¬((ab.val.1 : ℝ) ≤ t₁ ∧ (t₁ : ℝ) ≤ ab.val.2)) := by
  intro t₁ t₂ hne h01 h10
  have hshrink : ∀ u v : I, u ≠ v → 0 < (u : ℝ) → (u : ℝ) < 1 →
      ∃ ab : QPair, ((ab.val.1 : ℝ) ≤ u ∧ (u : ℝ) ≤ ab.val.2) ∧
        ¬((ab.val.1 : ℝ) ≤ v ∧ (v : ℝ) ≤ ab.val.2) := by
    intro u v huv hu0 hu1
    by_cases hlt : (v : ℝ) < u
    · obtain ⟨a', ha'1, ha'2⟩ := exists_rat_btwn (max_lt hu0 hlt)
      obtain ⟨b', hb'1, hb'2⟩ := exists_rat_btwn hu1
      refine ⟨⟨(a', b'), by exact_mod_cast lt_of_le_of_lt (le_max_left _ _) ha'1,
        by exact_mod_cast lt_trans ha'2 hb'1, by exact_mod_cast hb'2⟩,
        ⟨le_of_lt ha'2, le_of_lt hb'1⟩, fun h ↦
          not_lt_of_ge h.1 (lt_of_le_of_lt (le_max_right _ _) ha'1)⟩
    · have hgt : (u : ℝ) < v := lt_of_le_of_ne (not_lt.1 hlt) (fun hEq ↦ huv (Subtype.ext hEq))
      obtain ⟨a', ha'1, ha'2⟩ := exists_rat_btwn hu0
      obtain ⟨b', hb'1, hb'2⟩ := exists_rat_btwn (lt_min hgt hu1)
      refine ⟨⟨(a', b'), by exact_mod_cast ha'1, by exact_mod_cast lt_trans ha'2 hb'1,
        by exact_mod_cast lt_of_lt_of_le hb'2 (min_le_right _ _)⟩,
        ⟨le_of_lt ha'2, le_of_lt hb'1⟩, fun h ↦
          not_lt_of_ge h.2 (lt_of_lt_of_le hb'2 (min_le_left _ _))⟩
  obtain ⟨ab, ⟨h1, h2, _⟩ | ⟨h1, h2, _⟩⟩ := qpair_sep_Ioo t₁ t₂ hne h01 h10
  · have hlt1 : (ab.val.2 : ℝ) < 1 := by simpa using Rat.cast_lt (K := ℝ).2 ab.property.2.2
    obtain ⟨ab', hA, hB⟩ := hshrink t₁ t₂ hne
      (lt_trans (Rat.cast_pos.2 ab.property.1) h1) (lt_trans h2 hlt1)
    exact ⟨ab', Or.inl ⟨hA, hB⟩⟩
  · have hlt1 : (ab.val.2 : ℝ) < 1 := by simpa using Rat.cast_lt (K := ℝ).2 ab.property.2.2
    obtain ⟨ab', hA, hB⟩ := hshrink t₂ t₁ (Ne.symm hne)
      (lt_trans (Rat.cast_pos.2 ab.property.1) h1) (lt_trans h2 hlt1)
    exact ⟨ab', Or.inr ⟨hA, hB⟩⟩

/-- `PowerNatScottSpace` is locally injectively path connected. -/
theorem powerNatScottSpace_locallyInjectivelyPathConnectedSpace :
    LocallyInjectivelyPathConnectedSpace PowerNatScottSpace where
  exists_open x U hU hxU := by
    classical
    obtain ⟨F, hFx, hFU⟩ := hU x hxU
    let V : Set PowerNatScottSpace := {B | (F : Set ℕ) ⊆ B.val}
    refine ⟨V, PowerNatScottSpace.isOpen_finset_upper F, hFx, hFU, ⟨fun p q hpq ↦ ?_⟩⟩
    have hne : p.val.val ≠ q.val.val := fun hEq ↦
      hpq (Subtype.ext (PowerNatScottSpace.ext hEq))
    have hex0 : ∃ n₀ : ℕ, (n₀ ∈ p.val.val ∧ n₀ ∉ q.val.val) ∨
        (n₀ ∈ q.val.val ∧ n₀ ∉ p.val.val) := by
      by_contra hall; push Not at hall
      exact hne (Set.ext fun n ↦ ⟨(hall n).1, (hall n).2⟩)
    obtain ⟨n₀, hn₀⟩ := hex0
    let rem : Set ℕ := ((F : Set ℕ) ∪ {n₀})ᶜ
    have hrem_inf : rem.Infinite := ((F.finite_toSet.union (finite_singleton n₀)).infinite_compl)
    let R00 : Set ℕ := {n ∈ rem | n ∉ p.val.val ∧ n ∉ q.val.val}
    let R11 : Set ℕ := {n ∈ rem | n ∈ p.val.val ∧ n ∈ q.val.val}
    let R10 : Set ℕ := {n ∈ rem | n ∈ p.val.val ∧ n ∉ q.val.val}
    let R01 : Set ℕ := {n ∈ rem | n ∉ p.val.val ∧ n ∈ q.val.val}
    have hrem_eq : rem = (R00 ∪ R11) ∪ (R10 ∪ R01) := by
      ext n; simp only [mem_union, R00, R11, R10, R01, mem_ofPred_eq]; tauto
    have hfour : R00.Infinite ∨ R11.Infinite ∨ R10.Infinite ∨ R01.Infinite := by
      by_contra hno
      push Not at hno
      rcases hno with ⟨h1, h2, h3, h4⟩
      exact hrem_inf (hrem_eq ▸ (h1.union h2).union (h3.union h4))
    have hQne : Nonempty QPair := ⟨⟨(1 / 4, 1 / 2), by norm_num, by norm_num, by norm_num⟩⟩
    obtain ⟨enumQ, henumQ⟩ := exists_surjective_nat QPair
    have hbuild : ∀ (S : Set ℕ) (hSsub : S ⊆ rem) (hSinf : S.Infinite)
        (W : QPair → Set I) (hWopen : ∀ ab, IsOpen (W ab))
        (hW0 : ∀ ab, ∀ n ∈ S, (0 : I) ∈ W ab ↔ n ∈ p.val.val)
        (hW1 : ∀ ab, ∀ n ∈ S, (1 : I) ∈ W ab ↔ n ∈ q.val.val)
        (hWsep : ∀ t₁ t₂ : I, t₁ ≠ t₂ → (t₁ ≠ 0 ∨ t₂ ≠ 1) → (t₁ ≠ 1 ∨ t₂ ≠ 0) →
          ∃ ab : QPair, (t₁ ∈ W ab ∧ t₂ ∉ W ab) ∨ (t₂ ∈ W ab ∧ t₁ ∉ W ab)),
        ∃ γ : Path p q, Function.Injective γ := by
      intro S hSsub hSinf W hWopen hW0 hW1 hWsep
      let e : ℕ ↪ ↥S := hSinf.natEmbedding
      let U_of : ℕ → Set I := fun n ↦
        if h : ∃ k : ℕ, (e k).val = n then W (enumQ h.choose)
        else if n ∈ p.val.val ∧ n ∈ q.val.val then univ
        else if n ∈ p.val.val ∧ n ∉ q.val.val then {t : I | t ≠ 1}
        else if n ∉ p.val.val ∧ n ∈ q.val.val then {t : I | t ≠ 0}
        else ∅
      have hUopen : ∀ n : ℕ, IsOpen (U_of n) := fun n ↦ by
        dsimp only [U_of]
        split_ifs
        · exact hWopen _
        · exact isOpen_univ
        · exact isClosed_singleton.isOpen_compl
        · exact isClosed_singleton.isOpen_compl
        · exact isOpen_empty
      have hU0 : ∀ n : ℕ, (0 : I) ∈ U_of n ↔ n ∈ p.val.val := fun n ↦ by
        dsimp only [U_of]
        split_ifs with h1 h2 h3 h4
        · exact hW0 _ n (h1.choose_spec ▸ (e h1.choose).property)
        · simp only [mem_univ, h2.1]
        · simp only [ne_eq, mem_ofPred_eq, zero_ne_one, not_false_eq_true, h3.1]
        · simp only [ne_eq, mem_ofPred_eq, not_true_eq_false, h4.1]
        · have : n ∉ p.val.val := by tauto
          simp only [mem_empty_iff_false, this]
      have hU1 : ∀ n : ℕ, (1 : I) ∈ U_of n ↔ n ∈ q.val.val := fun n ↦ by
        dsimp only [U_of]
        split_ifs with h1 h2 h3 h4
        · exact hW1 _ n (h1.choose_spec ▸ (e h1.choose).property)
        · simp only [mem_univ, h2.2]
        · simp only [ne_eq, mem_ofPred_eq, not_true_eq_false, h3.2]
        · simp only [ne_eq, mem_ofPred_eq, one_ne_zero, not_false_eq_true, h4.2]
        · have : n ∉ q.val.val := by tauto
          simp only [mem_empty_iff_false, this]
      let f : I → PowerNatScottSpace := fun t ↦ ⟨{n : ℕ | t ∈ U_of n}⟩
      have hf_mem : ∀ t : I, f t ∈ V := fun t n hnF ↦ by
        have hnS : n ∉ S := fun hnS' ↦ (hSsub hnS') (Or.inl hnF)
        have hnotex : ¬∃ k : ℕ, (e k).val = n := fun ⟨k, hk⟩ ↦ hnS (hk ▸ (e k).property)
        have hnp : n ∈ p.val.val := p.property hnF
        have hnq : n ∈ q.val.val := q.property hnF
        change t ∈ U_of n
        simp only [ne_eq, hnotex, ↓reduceDIte, hnp, hnq, and_self, ↓reduceIte, mem_univ, U_of]
      have hf_cont : Continuous f := by
        rw [continuous_def]
        intro O hO
        rw [isOpen_iff_forall_mem_open]
        intro t ht
        obtain ⟨G, hGt, hGO⟩ := hO (f t) ht
        refine ⟨⋂ n ∈ G, U_of n, fun t' ht' ↦ hGO (f t') fun n hnG ↦ mem_iInter₂.1 ht' n hnG,
          isOpen_biInter_finset fun n _ ↦ hUopen n, mem_iInter₂.2 fun n hnG ↦ hGt hnG⟩
      have hf_inj : Function.Injective f := fun t₁ t₂ hEq ↦ by
        by_contra hne_t
        by_cases h01 : (t₁ = 0 ∧ t₂ = 1) ∨ (t₁ = 1 ∧ t₂ = 0)
        · have hiff : t₁ ∈ U_of n₀ ↔ t₂ ∈ U_of n₀ :=
            Set.ext_iff.1 (congrArg PowerNatScottSpace.val hEq) n₀
          rcases h01 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
          · rw [hU0, hU1] at hiff
            rcases hn₀ with ⟨h1, h2⟩ | ⟨h1, h2⟩
            · exact h2 (hiff.1 h1)
            · exact h2 (hiff.2 h1)
          · rw [hU1, hU0] at hiff
            rcases hn₀ with ⟨h1, h2⟩ | ⟨h1, h2⟩
            · exact h2 (hiff.2 h1)
            · exact h2 (hiff.1 h1)
        · push Not at h01
          obtain ⟨ab, hab⟩ := hWsep t₁ t₂ hne_t
            (if h1 : t₁ = 0 then Or.inr (h01.1 h1) else Or.inl h1)
            (if h1 : t₁ = 1 then Or.inr (h01.2 h1) else Or.inl h1)
          obtain ⟨k, hk⟩ := henumQ ab
          let n := (e k).val
          have hex : ∃ j : ℕ, (e j).val = n := ⟨k, rfl⟩
          have hchoose : hex.choose = k := e.injective (Subtype.ext hex.choose_spec)
          have hUn : U_of n = W ab := by
            simp only [U_of, hex, ↓reduceDIte, hchoose, hk]
          have hiff : t₁ ∈ W ab ↔ t₂ ∈ W ab := by
            rw [← hUn]
            exact Set.ext_iff.1 (congrArg PowerNatScottSpace.val hEq) n
          rcases hab with ⟨h1, h2⟩ | ⟨h1, h2⟩
          · exact h2 (hiff.1 h1)
          · exact h2 (hiff.2 h1)
      have hf0 : f 0 = p.val := PowerNatScottSpace.ext (Set.ext fun n ↦ hU0 n)
      have hf1 : f 1 = q.val := PowerNatScottSpace.ext (Set.ext fun n ↦ hU1 n)
      exact ⟨⟨⟨fun t ↦ ⟨f t, hf_mem t⟩, hf_cont.subtype_mk hf_mem⟩,
        Subtype.ext hf0, Subtype.ext hf1⟩, fun _ _ hEq ↦ hf_inj (congrArg Subtype.val hEq)⟩
    rcases hfour with h00 | h11 | h10 | h01
    · refine hbuild R00 (fun _ h ↦ h.1) h00
        (fun ab ↦ {t : I | (ab.val.1 : ℝ) < t ∧ (t : ℝ) < ab.val.2})
        (fun ab ↦ (isOpen_lt continuous_const continuous_subtypeVal).inter
          (isOpen_lt continuous_subtypeVal continuous_const))
        (fun ab n hn ↦ ⟨fun h ↦ (not_lt_of_ge (le_of_lt (Rat.cast_pos.2 ab.property.1)) h.1).elim,
          fun h ↦ (hn.2.1 h).elim⟩)
        (fun ab n hn ↦ ⟨fun h ↦ (not_lt_of_ge (le_of_lt (by
            simpa using Rat.cast_lt (K := ℝ).2 ab.property.2.2)) h.2).elim,
          fun h ↦ (hn.2.2 h).elim⟩)
        (fun t₁ t₂ hne h1 h2 ↦ by
          obtain ⟨ab, ⟨hA, hB, hC⟩ | ⟨hA, hB, hC⟩⟩ := qpair_sep_Ioo t₁ t₂ hne h1 h2
          · exact ⟨ab, Or.inl ⟨⟨hA, hB⟩, hC⟩⟩
          · exact ⟨ab, Or.inr ⟨⟨hA, hB⟩, hC⟩⟩)
    · refine hbuild R11 (fun _ h ↦ h.1) h11
        (fun ab ↦ {t : I | (ab.val.1 : ℝ) ≤ t ∧ (t : ℝ) ≤ ab.val.2}ᶜ)
        (fun ab ↦ ((isClosed_le continuous_const continuous_subtypeVal).inter
          (isClosed_le continuous_subtypeVal continuous_const)).isOpen_compl)
        (fun ab n hn ↦ ⟨fun _ ↦ hn.2.1, fun _ h ↦
          not_lt_of_ge h.1 (Rat.cast_pos.2 ab.property.1)⟩)
        (fun ab n hn ↦ ⟨fun _ ↦ hn.2.2, fun _ h ↦
          not_lt_of_ge h.2 (by simpa using Rat.cast_lt (K := ℝ).2 ab.property.2.2)⟩)
        (fun t₁ t₂ hne h1 h2 ↦ by
          obtain ⟨ab, ⟨hA, hB⟩ | ⟨hA, hB⟩⟩ := qpair_sep_Icc t₁ t₂ hne h1 h2
          · exact ⟨ab, Or.inr ⟨hB, not_not.2 hA⟩⟩
          · exact ⟨ab, Or.inl ⟨hB, not_not.2 hA⟩⟩)
    · refine hbuild R10 (fun _ h ↦ h.1) h10
        (fun ab ↦ {t : I | t ≠ 1} ∩ {t : I | (ab.val.1 : ℝ) ≤ t ∧ (t : ℝ) ≤ ab.val.2}ᶜ)
        (fun ab ↦ isClosed_singleton.isOpen_compl.inter
          ((isClosed_le continuous_const continuous_subtypeVal).inter
            (isClosed_le continuous_subtypeVal continuous_const)).isOpen_compl)
        (fun ab n hn ↦ ⟨fun _ ↦ hn.2.1, fun _ ↦ ⟨zero_ne_one, fun h ↦
          not_lt_of_ge h.1 (Rat.cast_pos.2 ab.property.1)⟩⟩)
        (fun ab n hn ↦ ⟨fun h ↦ (h.1 rfl).elim, fun h ↦ (hn.2.2 h).elim⟩)
        (fun t₁ t₂ hne h1 h2 ↦ by
          by_cases ht1 : t₁ = 1
          · subst ht1
            by_cases ht2_half : (t₂ : ℝ) < 1 / 2
            · exact ⟨⟨(2 / 3, 3 / 4), by norm_num, by norm_num, by norm_num⟩,
                Or.inr ⟨⟨Ne.symm hne, fun h ↦ by linarith [h.1]⟩, fun h ↦ h.1 rfl⟩⟩
            · exact ⟨⟨(1 / 4, 1 / 3), by norm_num, by norm_num, by norm_num⟩,
                Or.inr ⟨⟨Ne.symm hne, fun h ↦ by linarith [h.2]⟩, fun h ↦ h.1 rfl⟩⟩
          · by_cases ht2 : t₂ = 1
            · subst ht2
              by_cases ht1_0 : (t₁ : ℝ) < 1 / 2
              · exact ⟨⟨(2 / 3, 3 / 4), by norm_num, by norm_num, by norm_num⟩,
                  Or.inl ⟨⟨ht1, fun h ↦ by linarith [h.1]⟩, fun h ↦ h.1 rfl⟩⟩
              · exact ⟨⟨(1 / 4, 1 / 3), by norm_num, by norm_num, by norm_num⟩,
                  Or.inl ⟨⟨ht1, fun h ↦ by linarith [h.2]⟩, fun h ↦ h.1 rfl⟩⟩
            · obtain ⟨ab, ⟨hA, hB⟩ | ⟨hA, hB⟩⟩ := qpair_sep_Icc t₁ t₂ hne h1 h2
              · exact ⟨ab, Or.inr ⟨⟨ht2, hB⟩, fun h ↦ h.2 hA⟩⟩
              · exact ⟨ab, Or.inl ⟨⟨ht1, hB⟩, fun h ↦ h.2 hA⟩⟩)
    · refine hbuild R01 (fun _ h ↦ h.1) h01
        (fun ab ↦ {t : I | t ≠ 0} ∩ {t : I | (ab.val.1 : ℝ) ≤ t ∧ (t : ℝ) ≤ ab.val.2}ᶜ)
        (fun ab ↦ isClosed_singleton.isOpen_compl.inter
          ((isClosed_le continuous_const continuous_subtypeVal).inter
            (isClosed_le continuous_subtypeVal continuous_const)).isOpen_compl)
        (fun ab n hn ↦ ⟨fun h ↦ (h.1 rfl).elim, fun h ↦ (hn.2.1 h).elim⟩)
        (fun ab n hn ↦ ⟨fun _ ↦ hn.2.2, fun _ ↦ ⟨one_ne_zero, fun h ↦
          not_lt_of_ge h.2 (by simpa using Rat.cast_lt (K := ℝ).2 ab.property.2.2)⟩⟩)
        (fun t₁ t₂ hne h1 h2 ↦ by
          by_cases ht1 : t₁ = 0
          · subst ht1
            by_cases ht2_half : (t₂ : ℝ) < 1 / 2
            · exact ⟨⟨(2 / 3, 3 / 4), by norm_num, by norm_num, by norm_num⟩,
                Or.inr ⟨⟨Ne.symm hne, fun h ↦ by linarith [h.1]⟩, fun h ↦ h.1 rfl⟩⟩
            · exact ⟨⟨(1 / 4, 1 / 3), by norm_num, by norm_num, by norm_num⟩,
                Or.inr ⟨⟨Ne.symm hne, fun h ↦ by linarith [h.2]⟩, fun h ↦ h.1 rfl⟩⟩
          · by_cases ht2 : t₂ = 0
            · subst ht2
              by_cases ht1_half : (t₁ : ℝ) < 1 / 2
              · exact ⟨⟨(2 / 3, 3 / 4), by norm_num, by norm_num, by norm_num⟩,
                  Or.inl ⟨⟨ht1, fun h ↦ by linarith [h.1]⟩, fun h ↦ h.1 rfl⟩⟩
              · exact ⟨⟨(1 / 4, 1 / 3), by norm_num, by norm_num, by norm_num⟩,
                  Or.inl ⟨⟨ht1, fun h ↦ by linarith [h.2]⟩, fun h ↦ h.1 rfl⟩⟩
            · obtain ⟨ab, ⟨hA, hB⟩ | ⟨hA, hB⟩⟩ := qpair_sep_Icc t₁ t₂ hne h1 h2
              · exact ⟨ab, Or.inr ⟨⟨ht2, hB⟩, fun h ↦ h.2 hA⟩⟩
              · exact ⟨ab, Or.inl ⟨⟨ht1, hB⟩, fun h ↦ h.2 hA⟩⟩)

/-- `PowerNatScottSpace` has no countable dispersion set. -/
theorem powerNatScottSpace_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet PowerNatScottSpace := by
  obtain ⟨e, he⟩ := exists_injective_nat ℚ
  let cut : ℝ → PowerNatScottSpace := fun r ↦ ⟨{n : ℕ | ∃ q : ℚ, e q = n ∧ (q : ℝ) < r}⟩
  have hcut_inj : Function.Injective cut := fun r₁ r₂ hEq ↦ by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · obtain ⟨q, hr₁q, hqr₂⟩ := exists_rat_btwn hlt
      have hiff := Set.ext_iff.1 (congrArg PowerNatScottSpace.val hEq) (e q)
      obtain ⟨q', hq'e, hq'r₁⟩ := hiff.2 ⟨q, rfl, hqr₂⟩
      rw [he hq'e] at hq'r₁
      exact not_lt_of_gt hr₁q hq'r₁
    · obtain ⟨q, hr₂q, hqr₁⟩ := exists_rat_btwn hgt
      have hiff := Set.ext_iff.1 (congrArg PowerNatScottSpace.val hEq) (e q)
      obtain ⟨q', hq'e, hq'r₂⟩ := hiff.1 ⟨q, rfl, hqr₁⟩
      rw [he hq'e] at hq'r₂
      exact not_lt_of_gt hr₂q hq'r₂
  refine not_hasCountableDispersionSet_of_uncountable_chain (range cut) (fun h ↦ ?_) ?_
  · have hR : (univ : Set ℝ).Countable := by
      have hEq : cut ⁻¹' range cut = univ := preimage_range cut
      rw [← hEq]; exact h.preimage hcut_inj
    exact Cardinal.not_countable_real hR
  · rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩
    rcases le_total r₁ r₂ with h | h
    · exact Or.inl (PowerNatScottSpace.specLE_iff.2 fun _ ⟨q, hq, hqr⟩ ↦
        ⟨q, hq, lt_of_lt_of_le hqr h⟩)
    · exact Or.inr (PowerNatScottSpace.specLE_iff.2 fun _ ⟨q, hq, hqr⟩ ↦
        ⟨q, hq, lt_of_lt_of_le hqr h⟩)

/-! ### 15. `JohnstoneDcpoSpace` (7 assertions) -/

/-- `JohnstoneDcpoSpace` is hyperconnected. -/
theorem johnstoneDcpoSpace_preirreducibleSpace : PreirreducibleSpace JohnstoneDcpoSpace where
  isPreirreducible_univ U V hU hV hUne hVne := by
    obtain ⟨x, _, hxU⟩ := hUne
    obtain ⟨y, _, hyV⟩ := hVne
    have htop1 : (⟨x.m, ⊤⟩ : JohnstoneDcpoSpace) ∈ U := hU.1 x hxU _ (Or.inl ⟨rfl, le_top⟩)
    have htop2 : (⟨y.m, ⊤⟩ : JohnstoneDcpoSpace) ∈ V := hV.1 y hyV _ (Or.inl ⟨rfl, le_top⟩)
    obtain ⟨N₁, hN₁⟩ := hU.2 x.m htop1
    obtain ⟨N₂, hN₂⟩ := hV.2 y.m htop2
    let M := max N₁ N₂
    exact ⟨⟨M, ⊤⟩, trivial,
      hU.1 _ (hN₁ N₁ le_rfl) _ (Or.inr ⟨rfl, N₁, rfl, le_max_left _ _⟩),
      hV.1 _ (hN₂ N₂ le_rfl) _ (Or.inr ⟨rfl, N₂, rfl, le_max_right _ _⟩)⟩

/-- `JohnstoneDcpoSpace` is locally path connected. -/
theorem johnstoneDcpoSpace_locallyPathConnectedSpace :
    LocallyPathConnectedSpace JohnstoneDcpoSpace :=
  locallyPathConnectedSpace_of_forall_open_isPathConnected fun V hV ⟨x₀, hx₀V⟩ ↦ by
    have htop0 : (⟨x₀.m, ⊤⟩ : JohnstoneDcpoSpace) ∈ V := hV.1 x₀ hx₀V _ (Or.inl ⟨rfl, le_top⟩)
    obtain ⟨N₀, hN₀⟩ := hV.2 x₀.m htop0
    refine ⟨x₀, hx₀V, fun y hyV ↦ ?_⟩
    have htopy : (⟨y.m, ⊤⟩ : JohnstoneDcpoSpace) ∈ V := hV.1 y hyV _ (Or.inl ⟨rfl, le_top⟩)
    obtain ⟨Ny, hNy⟩ := hV.2 y.m htopy
    let M := max N₀ Ny
    have hM : (⟨M, ⊤⟩ : JohnstoneDcpoSpace) ∈ V :=
      hV.1 _ (hN₀ N₀ le_rfl) _ (Or.inr ⟨rfl, N₀, rfl, le_max_left _ _⟩)
    have j1 : JoinedIn V x₀ ⟨x₀.m, ⊤⟩ :=
      joinedIn_of_specLE hx₀V htop0 (JohnstoneDcpoSpace.specLE_iff.2 (Or.inl ⟨rfl, le_top⟩))
    have j2 : JoinedIn V ⟨x₀.m, (N₀ : WithTop ℕ)⟩ ⟨x₀.m, ⊤⟩ :=
      joinedIn_of_specLE (hN₀ N₀ le_rfl) htop0
        (JohnstoneDcpoSpace.specLE_iff.2 (Or.inl ⟨rfl, le_top⟩))
    have j3 : JoinedIn V ⟨x₀.m, (N₀ : WithTop ℕ)⟩ ⟨M, ⊤⟩ :=
      joinedIn_of_specLE (hN₀ N₀ le_rfl) hM
        (JohnstoneDcpoSpace.specLE_iff.2 (Or.inr ⟨rfl, N₀, rfl, le_max_left _ _⟩))
    have j4 : JoinedIn V ⟨y.m, (Ny : WithTop ℕ)⟩ ⟨M, ⊤⟩ :=
      joinedIn_of_specLE (hNy Ny le_rfl) hM
        (JohnstoneDcpoSpace.specLE_iff.2 (Or.inr ⟨rfl, Ny, rfl, le_max_right _ _⟩))
    have j5 : JoinedIn V ⟨y.m, (Ny : WithTop ℕ)⟩ ⟨y.m, ⊤⟩ :=
      joinedIn_of_specLE (hNy Ny le_rfl) htopy
        (JohnstoneDcpoSpace.specLE_iff.2 (Or.inl ⟨rfl, le_top⟩))
    have j6 : JoinedIn V y ⟨y.m, ⊤⟩ :=
      joinedIn_of_specLE hyV htopy (JohnstoneDcpoSpace.specLE_iff.2 (Or.inl ⟨rfl, le_top⟩))
    exact ((((j1.trans j2.symm).trans j3).trans j4.symm).trans j5).trans j6.symm

/-- `JohnstoneDcpoSpace` has no dispersion point. -/
theorem johnstoneDcpoSpace_not_hasDispersionPoint : ¬HasDispersionPoint JohnstoneDcpoSpace :=
  fun ⟨p, hp⟩ ↦ by
    let a : JohnstoneDcpoSpace := ⟨p.m + 1, (0 : WithTop ℕ)⟩
    let b : JohnstoneDcpoSpace := ⟨p.m + 1, ⊤⟩
    have hsub : ({a, b} : Set JohnstoneDcpoSpace) ⊆ {p}ᶜ := by
      rintro z (rfl | rfl) hEq
      · have h1 : p.m + 1 = p.m := congrArg JohnstoneDcpoSpace.m hEq
        omega
      · have h1 : p.m + 1 = p.m := congrArg JohnstoneDcpoSpace.m hEq
        omega
    have hEq := hp {a, b} hsub
      (isPreconnected_pair_of_specLE (JohnstoneDcpoSpace.specLE_iff.2 (Or.inl ⟨rfl, le_top⟩)))
      (Or.inl rfl) (Or.inr rfl)
    exact WithTop.coe_ne_top (congrArg JohnstoneDcpoSpace.n hEq)

/-- `JohnstoneDcpoSpace` is not limit point compact. -/
theorem johnstoneDcpoSpace_not_limitPointCompact :
    ¬∀ s : Set JohnstoneDcpoSpace, s.Infinite → ∃ x, AccPt x (𝓟 s) := fun h ↦ by
  let S : Set JohnstoneDcpoSpace := range fun m : ℕ ↦ ⟨m, ((0 : ℕ) : WithTop ℕ)⟩
  have hSinf : S.Infinite := Set.infinite_range_of_injective fun _ _ hEq ↦
    congrArg JohnstoneDcpoSpace.m hEq
  obtain ⟨x, hx⟩ := h S hSinf
  rw [accPt_iff_nhds] at hx
  by_cases hx0 : x.n = ((0 : ℕ) : WithTop ℕ)
  · let U : Set JohnstoneDcpoSpace := {z | z.n ≠ ((0 : ℕ) : WithTop ℕ) ∨ z.m = x.m}
    have hUopen : IsOpen U := by
      refine ⟨fun a ha b hab ↦ ?_, fun m _ ↦ ⟨1, fun k hk ↦ Or.inl fun hEq ↦ ?_⟩⟩
      · by_cases hb0 : b.n = ((0 : ℕ) : WithTop ℕ)
        · rcases hab with ⟨hm, hn⟩ | ⟨hbt, _, _, _⟩
          · cases hav : a.n with
            | top => rw [hav, hb0] at hn; exact (WithTop.not_top_le_coe 0 hn).elim
            | coe r =>
              rw [hav, hb0] at hn
              have hr0 : r = 0 := Nat.eq_zero_of_le_zero (WithTop.coe_le_coe.1 hn)
              exact Or.inr (hm ▸ ha.resolve_left (not_not.2 (by rw [hav, hr0]; rfl)))
          · rw [hb0] at hbt; exact (WithTop.coe_ne_top hbt).elim
        · exact Or.inl hb0
      · have hk0 : k = 0 := WithTop.coe_injective hEq; omega
    obtain ⟨y, ⟨hyU, m, rfl⟩, hyx⟩ := hx U (hUopen.mem_nhds (Or.inr rfl))
    have hm : m = x.m := hyU.resolve_left (not_not.2 rfl)
    exact hyx (JohnstoneDcpoSpace.ext hm hx0.symm)
  · let U : Set JohnstoneDcpoSpace := {z | z.n ≠ ((0 : ℕ) : WithTop ℕ)}
    have hUopen : IsOpen U := by
      refine ⟨fun a ha b hab hb0 ↦ ?_, fun m _ ↦ ⟨1, fun k hk hEq ↦ ?_⟩⟩
      · rcases hab with ⟨_, hn⟩ | ⟨hbt, _, _, _⟩
        · cases hav : a.n with
          | top => rw [hav, hb0] at hn; exact WithTop.not_top_le_coe 0 hn
          | coe r =>
            rw [hav, hb0] at hn
            have hr0 : r = 0 := Nat.eq_zero_of_le_zero (WithTop.coe_le_coe.1 hn)
            exact ha (by rw [hav, hr0]; rfl)
        · rw [hb0] at hbt; exact WithTop.coe_ne_top hbt
      · have hk0 : k = 0 := WithTop.coe_injective hEq; omega
    obtain ⟨y, ⟨hyU, _, rfl⟩, _⟩ := hx U (hUopen.mem_nhds hx0)
    exact hyU rfl

/-- `JohnstoneDcpoSpace` is not weakly locally compact. -/
theorem johnstoneDcpoSpace_not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace JohnstoneDcpoSpace := fun h ↦ by
  classical
  obtain ⟨K, hKcomp, hKnhds⟩ := h.exists_compact_mem_nhds (⟨0, ⊤⟩ : JohnstoneDcpoSpace)
  obtain ⟨U, hUK, hUopen, h0U⟩ := mem_nhds_iff.1 hKnhds
  obtain ⟨N, hN⟩ := hUopen.2 0 h0U
  have hrow : ∀ m ≥ N, ∃ k : ℕ, (⟨m, (k : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ K := fun m hm ↦ by
    have hmtop : (⟨m, ⊤⟩ : JohnstoneDcpoSpace) ∈ U :=
      hUopen.1 ⟨0, (N : WithTop ℕ)⟩ (hN N le_rfl) _ (Or.inr ⟨rfl, N, rfl, hm⟩)
    obtain ⟨k, hk⟩ := hUopen.2 m hmtop
    exact ⟨k, hUK (hk k le_rfl)⟩
  let f : ℕ → ℕ := fun m ↦ if hm : m ≥ N then (hrow m hm).choose else 0
  have hf_mem : ∀ m ≥ N, (⟨m, (f m : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ K := fun m hm ↦ by
    simp only [f, hm, ↓reduceDIte]; exact (hrow m hm).choose_spec
  let W : ℕ → Set JohnstoneDcpoSpace :=
    fun M ↦ {x | ¬(M ≤ x.m ∧ ∃ a : ℕ, x.n = (a : WithTop ℕ) ∧ a ≤ f x.m)}
  have hWopen : ∀ M : ℕ, IsOpen (W M) := fun M ↦ by
    refine ⟨fun x hx y hxy ⟨hMy, a, hyn, haf⟩ ↦ hx ?_, fun m _ ↦ ⟨f m + 1, fun a ha hbad ↦ ?_⟩⟩
    · rcases hxy with ⟨hxm, hxn⟩ | ⟨hyt, _, _, _⟩
      · cases hxval : x.n with
        | top => rw [hxval, hyn] at hxn; exact (WithTop.not_top_le_coe a hxn).elim
        | coe b =>
          rw [hxval, hyn] at hxn
          exact ⟨hxm ▸ hMy, b, rfl, le_trans (WithTop.coe_le_coe.1 hxn) (hxm ▸ haf)⟩
      · rw [hyn] at hyt; exact (WithTop.coe_ne_top hyt).elim
    · obtain ⟨_, b, hba, hbf⟩ := hbad
      have hEq : b = a := WithTop.coe_injective hba.symm
      exact Nat.not_succ_le_self (f m) (le_trans ha (hEq ▸ hbf))
  have hcov : K ⊆ ⋃ M, W M := fun x _ ↦
    mem_iUnion.2 ⟨x.m + 1, fun hbad ↦ Nat.not_succ_le_self x.m hbad.1⟩
  obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover W hWopen hcov
  let m₀ : ℕ := max N (t.sup id + 1)
  obtain ⟨M, hMt, hmem⟩ := mem_iUnion₂.1 (ht (hf_mem m₀ (le_max_left _ _)))
  have hle : M ≤ t.sup id := Finset.le_sup (f := id) hMt
  exact hmem ⟨le_trans (le_trans hle (Nat.le_succ _)) (le_max_right _ _), f m₀, rfl, le_rfl⟩

/-- `JohnstoneDcpoSpace` is not countably metacompact. -/
theorem johnstoneDcpoSpace_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace JohnstoneDcpoSpace := fun h ↦ by
  let U : ℕ → Set JohnstoneDcpoSpace := fun M ↦ {x | x.n ≠ ((0 : ℕ) : WithTop ℕ) ∨ x.m < M}
  have hUopen : ∀ M : ℕ, IsOpen (U M) := fun M ↦ by
    refine ⟨fun x hx y hxy ↦ ?_, fun m _ ↦ ⟨1, fun k hk ↦ Or.inl fun hEq ↦ ?_⟩⟩
    · by_cases hy0 : y.n = ((0 : ℕ) : WithTop ℕ)
      · rcases hxy with ⟨hxm, hxn⟩ | ⟨hyt, _, _, _⟩
        · cases hxval : x.n with
          | top => rw [hxval, hy0] at hxn; exact (WithTop.not_top_le_coe 0 hxn).elim
          | coe a =>
            rw [hxval, hy0] at hxn
            have ha0 : a = 0 := Nat.eq_zero_of_le_zero (WithTop.coe_le_coe.1 hxn)
            exact Or.inr (hxm ▸ hx.resolve_left (not_not.2 (by rw [hxval, ha0]; rfl)))
        · rw [hy0] at hyt; exact (WithTop.coe_ne_top hyt).elim
      · exact Or.inl hy0
    · have hk0 : k = 0 := WithTop.coe_injective hEq; omega
  have hcov : ⋃₀ range U = univ := by
    ext x; simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    exact ⟨U (x.m + 1), ⟨x.m + 1, rfl⟩, Or.inr (Nat.lt_succ_self x.m)⟩
  obtain ⟨V, hVopen, hVcov, hVpf, hVref⟩ :=
    h.pointFinite_refinement (range U) (countable_range U)
      (by rintro _ ⟨M, rfl⟩; exact hUopen M) hcov
  have hpick : ∀ m : ℕ, ∃ v : V, (⟨m, ((0 : ℕ) : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ v.val := by
    intro m
    have hmem : (⟨m, ((0 : ℕ) : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ ⋃₀ V := hVcov.symm ▸ trivial
    obtain ⟨v, hvV, hmv⟩ := mem_sUnion.1 hmem
    exact ⟨⟨v, hvV⟩, hmv⟩
  choose v hv using hpick
  have htop_mem : ∀ m : ℕ, (⟨0, ⊤⟩ : JohnstoneDcpoSpace) ∈ (v m).val := fun m ↦
    (hVopen (v m).val (v m).property).1 _ (hv m) _ (Or.inr ⟨rfl, 0, rfl, Nat.zero_le 0⟩)
  have hfin_range : (range v).Finite :=
    (hVpf ⟨0, ⊤⟩).subset (by rintro _ ⟨m, rfl⟩; exact htop_mem m)
  have hbdd : ∀ w : V, ∃ M : ℕ, ∀ m : ℕ, (⟨m, ((0 : ℕ) : WithTop ℕ)⟩ : JohnstoneDcpoSpace) ∈ w.val →
      m < M := fun w ↦ by
    obtain ⟨_, ⟨M, rfl⟩, hsub⟩ := hVref w.val w.property
    exact ⟨M, fun m hm ↦ (hsub hm).resolve_left (not_not.2 rfl)⟩
  choose bound hbound using hbdd
  let M₀ : ℕ := hfin_range.toFinset.sup bound + 1
  have hlt : M₀ < bound (v M₀) := hbound (v M₀) M₀ (hv M₀)
  have hle : bound (v M₀) ≤ hfin_range.toFinset.sup bound :=
    Finset.le_sup (f := bound) (hfin_range.mem_toFinset.2 ⟨M₀, rfl⟩)
  omega

/-- `JohnstoneDcpoSpace` is not Fréchet–Urysohn. -/
theorem johnstoneDcpoSpace_not_frechetUrysohnSpace :
    ¬FrechetUrysohnSpace JohnstoneDcpoSpace := fun h ↦ by
  classical
  let A : Set JohnstoneDcpoSpace := {x | 1 ≤ x.m ∧ x.n ≠ ⊤}
  have h0cl : (⟨0, ⊤⟩ : JohnstoneDcpoSpace) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU h0U
    obtain ⟨N, hN⟩ := hU.2 0 h0U
    let m := max N 1
    have hmtop : (⟨m, ⊤⟩ : JohnstoneDcpoSpace) ∈ U :=
      hU.1 ⟨0, (N : WithTop ℕ)⟩ (hN N le_rfl) _ (Or.inr ⟨rfl, N, rfl, le_max_left _ _⟩)
    obtain ⟨k, hk⟩ := hU.2 m hmtop
    exact ⟨⟨m, (k : WithTop ℕ)⟩, hk k le_rfl, le_max_right _ _, WithTop.coe_ne_top⟩
  obtain ⟨u, huA, hutend⟩ := h.closure_subset_seqClosure A h0cl
  by_cases hinf_col : ∃ m ≥ 1, {i : ℕ | (u i).m = m}.Infinite
  · obtain ⟨m, hm1, hinf⟩ := hinf_col
    let W : Set JohnstoneDcpoSpace :=
      {z | (z.m = 0 ∨ m < z.m) ∧ (z.n = ⊤ ∨ ∃ k : ℕ, z.n = (k : WithTop ℕ) ∧ m < k)}
    have hWopen : IsOpen W := by
      refine ⟨fun x hx y hxy ↦ ?_, fun col hcol ↦ ⟨m + 1, fun k hk ↦
        ⟨hcol.1, Or.inr ⟨k, rfl, by omega⟩⟩⟩⟩
      rcases hxy with ⟨hxm, hxn⟩ | ⟨hyt, a, hxa, ham⟩
      · refine ⟨hxm ▸ hx.1, ?_⟩
        rcases hx.2 with hxtop | ⟨a, hxa, hma⟩
        · exact Or.inl (top_unique (hxtop ▸ hxn))
        · cases hyv : y.n with
          | top => exact Or.inl rfl
          | coe b =>
            rw [hxa, hyv] at hxn
            exact Or.inr ⟨b, rfl, lt_of_lt_of_le hma (WithTop.coe_le_coe.1 hxn)⟩
      · rcases hx.2 with hxtop | ⟨b, hxb, hmb⟩
        · rw [hxtop] at hxa; exact (WithTop.top_ne_coe hxa).elim
        · have hEq : a = b := WithTop.coe_injective (hxa.symm.trans hxb)
          exact ⟨Or.inr (lt_of_lt_of_le hmb (hEq ▸ ham)), Or.inl hyt⟩
    have h0W : (⟨0, ⊤⟩ : JohnstoneDcpoSpace) ∈ W := ⟨Or.inl rfl, Or.inl rfl⟩
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (tendsto_nhds.1 hutend W hWopen h0W)
    obtain ⟨i, him, hiN⟩ : ∃ i ∈ {i : ℕ | (u i).m = m}, N ≤ i := by
      by_contra hno; push Not at hno
      exact hinf ((Set.finite_Iio N).subset fun i hi ↦ hno i hi)
    have hWmem := (hN i hiN).1
    rw [him] at hWmem
    rcases hWmem with h0 | hlt <;> omega
  · push Not at hinf_col
    have hcol_fin : ∀ m : ℕ, {i : ℕ | (u i).m = m}.Finite := fun m ↦ by
      by_cases hm : 1 ≤ m
      · exact hinf_col m hm
      · have hm0 : m = 0 := by omega
        subst hm0
        exact finite_empty.subset fun i hi ↦ by
          have h1 : 1 ≤ (u i).m := (huA i).1
          have h2 : (u i).m = 0 := hi
          omega
    let valNat : JohnstoneDcpoSpace → ℕ := fun z ↦
      match z.n with
      | ⊤ => 0
      | (a : ℕ) => a
    let f : ℕ → ℕ := fun m ↦ (hcol_fin m).toFinset.sup fun i ↦ valNat (u i)
    let W : Set JohnstoneDcpoSpace :=
      {z | ¬∃ a : ℕ, z.n = (a : WithTop ℕ) ∧ a ≤ f z.m}
    have hWopen : IsOpen W := by
      refine ⟨fun x hx y hxy ⟨a, hyn, haf⟩ ↦ hx ?_,
        fun m _ ↦ ⟨f m + 1, fun a ha ⟨b, hba, hbf⟩ ↦ ?_⟩⟩
      · rcases hxy with ⟨hxm, hxn⟩ | ⟨hyt, _, _, _⟩
        · cases hxval : x.n with
          | top => rw [hxval, hyn] at hxn; exact (WithTop.not_top_le_coe a hxn).elim
          | coe b =>
            rw [hxval, hyn] at hxn
            exact ⟨b, rfl, le_trans (WithTop.coe_le_coe.1 hxn) (hxm ▸ haf)⟩
        · rw [hyn] at hyt; exact (WithTop.coe_ne_top hyt).elim
      · have hEq : b = a := WithTop.coe_injective hba.symm
        exact Nat.not_succ_le_self (f m) (le_trans ha (hEq ▸ hbf))
    have h0W : (⟨0, ⊤⟩ : JohnstoneDcpoSpace) ∈ W := fun ⟨a, ha, _⟩ ↦ WithTop.top_ne_coe ha
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (tendsto_nhds.1 hutend W hWopen h0W)
    have huN := hN N le_rfl
    cases hval : (u N).n with
    | top => exact (huA N).2 hval
    | coe a =>
      have hle : a ≤ f (u N).m := by
        have hmem : N ∈ (hcol_fin (u N).m).toFinset := (hcol_fin (u N).m).mem_toFinset.2 rfl
        have := Finset.le_sup (f := fun i ↦ valNat (u i)) hmem
        simpa only [ge_iff_le, hval, ENat.some_eq_natCast, Nat.cast_id, valNat] using this
      exact huN ⟨a, hval, hle⟩

/-! ### 16. `HofmannLawsonSpace` (10 assertions; 2 blocked by private `hlParam_surjective`) -/

private theorem hl_exists_irrational_btwn {a b : ℝ} (hab : a < b) :
    ∃ r : ℝ, a < r ∧ r < b ∧ ¬∃ q : ℚ, (q : ℝ) = r := by
  by_contra h; push Not at h
  have hcnt : (Set.Ioo a b).Countable := (countable_range _).mono fun r hr ↦ by
    obtain ⟨q, hq⟩ := h r hr.1 hr.2; exact ⟨q, hq⟩
  have : Countable (Set.Ioo a b) := hcnt.to_subtype
  have hle : #(Set.Ioo a b) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_Ioo_real hab] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

private theorem hl_exists_matching (x : ℝ) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) :
    ∃ y : LowerOpenUnit, a < y.val.val ∧ y.val.val < b ∧
      (x ∈ hofmannLawsonDiagSet ↔ ∃ q : ℚ, (q : ℝ) = y.val.val) := by
  by_cases hx : x ∈ hofmannLawsonDiagSet
  · obtain ⟨q, haq, hqb⟩ := exists_rat_btwn hab
    exact ⟨⟨⟨(q : ℝ), lt_of_le_of_lt ha haq, lt_of_lt_of_le hqb hb⟩⟩, haq, hqb,
      ⟨fun _ ↦ ⟨q, rfl⟩, fun _ ↦ hx⟩⟩
  · obtain ⟨r, har, hrb, hirr⟩ := hl_exists_irrational_btwn hab
    exact ⟨⟨⟨r, lt_of_le_of_lt ha har, lt_of_lt_of_le hrb hb⟩⟩, har, hrb,
      ⟨fun h ↦ (hx h).elim, fun h ↦ (hirr h).elim⟩⟩

/-- `HofmannLawsonSpace` is not strongly connected. -/
theorem hofmannLawsonSpace_not_stronglyConnectedSpace :
    ¬StronglyConnectedSpace HofmannLawsonSpace := fun h ↦ by
  obtain ⟨y₀, _, _, hy₀⟩ := hl_exists_matching 0 le_rfl zero_lt_one le_rfl
  obtain ⟨y₁, _, _, hy₁⟩ := hl_exists_matching 1 le_rfl zero_lt_one le_rfl
  let p₀ : HofmannLawsonSpace := ⟨(⟨0, le_rfl, zero_le_one⟩, y₀), hy₀⟩
  let p₁ : HofmannLawsonSpace := ⟨(⟨1, zero_le_one, le_rfl⟩, y₁), hy₁⟩
  let f : C(HofmannLawsonSpace, ℝ) :=
    ⟨fun p ↦ p.val.1.val,
      continuous_subtypeVal.comp
        (continuous_fst.comp HofmannLawsonSpace.isEmbedding_val.continuous)⟩
  have hEq : f p₀ = f p₁ := h.apply_eq_apply f p₀ p₁
  exact zero_ne_one hEq

/-- `HofmannLawsonSpace` is not semiregular. -/
theorem hofmannLawsonSpace_not_semiregularSpace : ¬SemiregularSpace HofmannLawsonSpace := fun h ↦ by
  let U : Set HofmannLawsonSpace := {p | p.val.2.val.val < (1 / 2 : ℝ)}
  have hUopen : IsOpen U :=
    (LowerOpenUnit.isOpen_lt (1 / 2)).preimage
      (continuous_snd.comp HofmannLawsonSpace.isEmbedding_val.continuous)
  obtain ⟨y₀, _, hy₀, hy₀prop⟩ := hl_exists_matching 0 le_rfl (by norm_num : (0 : ℝ) < 1 / 2)
    (by norm_num)
  let p₀ : HofmannLawsonSpace := ⟨(⟨0, le_rfl, zero_le_one⟩, y₀), hy₀prop⟩
  obtain ⟨V, hVreg, hp₀V, hVU⟩ :=
    h.isTopologicalBasis.exists_subset_of_mem_open (show p₀ ∈ U from hy₀) hUopen
  have hVopen : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  obtain ⟨V', hV'open, rfl⟩ := isOpen_induced_iff.1 hVopen
  obtain ⟨A, O, hAopen, hOopen, h0A, hy₀O, hAO⟩ :=
    isOpen_prod_iff.1 hV'open p₀.val.1 p₀.val.2 hp₀V
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
  have hapos : 0 < a := lt_trans y₀.val.property.1 hy₀O
  let W : Set HofmannLawsonSpace := {p | p.val.1 ∈ A}
  have hWopen : IsOpen W :=
    hAopen.preimage (continuous_fst.comp HofmannLawsonSpace.isEmbedding_val.continuous)
  have hWsub : W ⊆ closure (HofmannLawsonSpace.val ⁻¹' V') := fun p hpA ↦ by
    rw [mem_closure_iff]
    intro G hG hpG
    obtain ⟨G', hG'open, rfl⟩ := isOpen_induced_iff.1 hG
    obtain ⟨B, O', hBopen, hO'open, hp1B, hp2O', hBO'⟩ :=
      isOpen_prod_iff.1 hG'open p.val.1 p.val.2 hpG
    obtain ⟨b, hb, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hO'open
    have hbpos : 0 < b := lt_trans p.val.2.val.property.1 hp2O'
    let c := min a b
    have hcpos : 0 < c := lt_min hapos hbpos
    have hc1 : c ≤ 1 := le_trans (min_le_left _ _) ha.2
    obtain ⟨y', _, hy'c, hy'prop⟩ := hl_exists_matching p.val.1.val le_rfl hcpos hc1
    exact ⟨⟨(p.val.1, y'), hy'prop⟩,
      hBO' ⟨hp1B, lt_of_lt_of_le hy'c (min_le_right _ _)⟩,
      hAO ⟨hpA, lt_of_lt_of_le hy'c (min_le_left _ _)⟩⟩
  obtain ⟨y₁, hy₁gt, _, hy₁prop⟩ := hl_exists_matching 0 (by norm_num : (0 : ℝ) ≤ 1 / 2)
    (by norm_num : (1 / 2 : ℝ) < 1) le_rfl
  let p₁ : HofmannLawsonSpace := ⟨(⟨0, le_rfl, zero_le_one⟩, y₁), hy₁prop⟩
  have hp₁int : p₁ ∈ interior (closure (HofmannLawsonSpace.val ⁻¹' V')) :=
    mem_interior.2 ⟨W, hWsub, hWopen, h0A⟩
  rw [hVreg] at hp₁int
  exact not_lt_of_gt hy₁gt (hVU hp₁int)

private theorem hofmannLawsonSpace_isPreconnected_box {S : Set (Set.Icc (0 : ℝ) 1)}
    (hSconn : IsPreconnected S) {a : ℝ} (hapos : 0 < a) (ha1 : a ≤ 1) :
    IsPreconnected {p : HofmannLawsonSpace | p.val.1 ∈ S ∧ p.val.2.val.val < a} := by
  let B : Set HofmannLawsonSpace := {p | p.val.1 ∈ S ∧ p.val.2.val.val < a}
  intro U V hU hV hcov ⟨p₁, hp₁B, hp₁U⟩ ⟨p₂, hp₂B, hp₂V⟩
  let π₁ : HofmannLawsonSpace → Set.Icc (0 : ℝ) 1 := fun p ↦ p.val.1
  let U₁ : Set (Set.Icc (0 : ℝ) 1) := π₁ '' ({p : HofmannLawsonSpace | p.val.2.val.val < a} ∩ U)
  let V₁ : Set (Set.Icc (0 : ℝ) 1) := π₁ '' ({p : HofmannLawsonSpace | p.val.2.val.val < a} ∩ V)
  have hproj_open : ∀ W : Set HofmannLawsonSpace, IsOpen W →
      IsOpen (π₁ '' ({p : HofmannLawsonSpace | p.val.2.val.val < a} ∩ W)) := fun W hW ↦ by
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨p, ⟨hpa, hpW⟩, rfl⟩
    obtain ⟨W', hW'open, rfl⟩ := isOpen_induced_iff.1 hW
    obtain ⟨A, O, hAopen, hOopen, hp1A, hp2O, hAO⟩ :=
      isOpen_prod_iff.1 hW'open p.val.1 p.val.2 hpW
    obtain ⟨b, hb, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
    have hbpos : 0 < b := lt_trans p.val.2.val.property.1 hp2O
    refine ⟨A, fun z hzA ↦ ?_, hAopen, hp1A⟩
    obtain ⟨y, _, hyc, hyprop⟩ := hl_exists_matching z.val le_rfl (lt_min hapos hbpos)
      (le_trans (min_le_left _ _) ha1)
    exact ⟨⟨(z, y), hyprop⟩, ⟨lt_of_lt_of_le hyc (min_le_left _ _),
      hAO ⟨hzA, lt_of_lt_of_le hyc (min_le_right _ _)⟩⟩, rfl⟩
  have hScov : S ⊆ U₁ ∪ V₁ := fun x hxS ↦ by
    obtain ⟨y, _, hya, hyprop⟩ := hl_exists_matching x.val le_rfl hapos ha1
    let p : HofmannLawsonSpace := ⟨(x, y), hyprop⟩
    rcases hcov (show p ∈ B from ⟨hxS, hya⟩) with hpU | hpV
    · exact Or.inl ⟨p, ⟨hya, hpU⟩, rfl⟩
    · exact Or.inr ⟨p, ⟨hya, hpV⟩, rfl⟩
  obtain ⟨x, hxS, ⟨q₁, ⟨hq₁a, hq₁U⟩, hq₁x⟩, ⟨q₂, ⟨hq₂a, hq₂V⟩, hq₂x⟩⟩ :=
    hSconn U₁ V₁ (hproj_open U hU) (hproj_open V hV) hScov
      ⟨p₁.val.1, hp₁B.1, p₁, ⟨hp₁B.2, hp₁U⟩, rfl⟩
      ⟨p₂.val.1, hp₂B.1, p₂, ⟨hp₂B.2, hp₂V⟩, rfl⟩
  let m := min q₁.val.2.val.val q₂.val.2.val.val
  have hmpos : 0 < m := lt_min q₁.val.2.val.property.1 q₂.val.2.val.property.1
  have hm1 : m ≤ 1 := le_trans (min_le_left _ _) (le_of_lt q₁.val.2.val.property.2)
  obtain ⟨y, _, hym, hyprop⟩ := hl_exists_matching x.val le_rfl hmpos hm1
  let q : HofmannLawsonSpace := ⟨(x, y), hyprop⟩
  have hqB : q ∈ B := ⟨hxS, lt_trans hym (lt_of_le_of_lt (min_le_left _ _) hq₁a)⟩
  have hqU : q ∈ U := specLE_iff_forall_isOpen.1
    (HofmannLawsonSpace.specLE_iff.2 ⟨hq₁x, le_of_lt (lt_of_lt_of_le hym (min_le_left _ _))⟩)
    U hU hq₁U
  have hqV : q ∈ V := specLE_iff_forall_isOpen.1
    (HofmannLawsonSpace.specLE_iff.2 ⟨hq₂x, le_of_lt (lt_of_lt_of_le hym (min_le_right _ _))⟩)
    V hV hq₂V
  exact ⟨q, hqB, hqU, hqV⟩

/-- `HofmannLawsonSpace` is connected. -/
theorem hofmannLawsonSpace_preconnectedSpace : PreconnectedSpace HofmannLawsonSpace where
  isPreconnected_univ := by
    have hEq : (univ : Set HofmannLawsonSpace) =
        {p : HofmannLawsonSpace | p.val.1 ∈ (univ : Set (Set.Icc (0 : ℝ) 1)) ∧
          p.val.2.val.val < 1} := by
      ext p; simp only [mem_univ, true_and, mem_ofPred_eq, p.val.2.val.property.2]
    rw [hEq]
    exact hofmannLawsonSpace_isPreconnected_box isPreconnected_univ zero_lt_one le_rfl

/-- `HofmannLawsonSpace` is locally connected. -/
theorem hofmannLawsonSpace_locallyConnectedSpace : LocallyConnectedSpace HofmannLawsonSpace where
  open_connected_basis x :=
    ⟨fun U ↦ ⟨fun hU ↦ by
        obtain ⟨W, hWU, hWopen, hxW⟩ := mem_nhds_iff.1 hU
        obtain ⟨W', hW'open, rfl⟩ := isOpen_induced_iff.1 hWopen
        obtain ⟨A, O, hAopen, hOopen, hx1A, hx2O, hAO⟩ :=
          isOpen_prod_iff.1 hW'open x.val.1 x.val.2 hxW
        obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
        obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hAopen x.val.1 hx1A
        let S : Set (Set.Icc (0 : ℝ) 1) := Metric.ball x.val.1 ε
        have hSconn : IsPreconnected S := by
          -- A ball in `[0, 1]` is an interval in `[0, 1]`, hence convex in `ℝ` and connected.
          have hball_eq : S = Subtype.val ⁻¹' (Set.Ioo (x.val.1.val - ε) (x.val.1.val + ε)) := by
            ext z
            simp only [S, Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt,
              mem_preimage, mem_Ioo]
            constructor <;> intro h <;> constructor <;> linarith
          have hord : OrdConnected S := by
            rw [hball_eq]
            exact ⟨fun u hu v hv w ⟨huw, hwv⟩ ↦
              ⟨lt_of_lt_of_le hu.1 huw, lt_of_le_of_lt hwv hv.2⟩⟩
          exact hord.isPreconnected
        let B : Set HofmannLawsonSpace := {p | p.val.1 ∈ S ∧ p.val.2.val.val < a}
        have hBopen : IsOpen B :=
          (Metric.isOpen_ball.preimage
            (continuous_fst.comp HofmannLawsonSpace.isEmbedding_val.continuous)).inter
            ((LowerOpenUnit.isOpen_lt a).preimage
              (continuous_snd.comp HofmannLawsonSpace.isEmbedding_val.continuous))
        have hxB : x ∈ B := ⟨Metric.mem_ball_self hεpos, hx2O⟩
        have hBconn : IsConnected B :=
          ⟨⟨x, hxB⟩, hofmannLawsonSpace_isPreconnected_box hSconn
            (lt_trans x.val.2.val.property.1 hx2O) ha.2⟩
        exact ⟨B, ⟨hBopen, hxB, hBconn⟩, fun p hpB ↦ hWU (hAO ⟨hεsub hpB.1, hpB.2⟩)⟩,
      fun ⟨V, ⟨hVopen, hxV, _⟩, hVU⟩ ↦ mem_of_superset (hVopen.mem_nhds hxV) hVU⟩⟩

/-- `HofmannLawsonSpace` has no countable dispersion set. -/
theorem hofmannLawsonSpace_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet HofmannLawsonSpace := fun ⟨D, hDcnt, hDtd⟩ ↦ by
  have hproj_cnt : ((fun p : HofmannLawsonSpace ↦ p.val.1) '' D).Countable := hDcnt.image _
  have hex_x : ∃ x : Set.Icc (0 : ℝ) 1, x ∉ (fun p : HofmannLawsonSpace ↦ p.val.1) '' D := by
    by_contra hall; push Not at hall
    have hI_cnt : (univ : Set (Set.Icc (0 : ℝ) 1)).Countable := hproj_cnt.mono fun x _ ↦ hall x
    have : Countable (Set.Icc (0 : ℝ) 1) := Set.countable_univ_iff.1 hI_cnt
    have hle : #(Set.Icc (0 : ℝ) 1) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Cardinal.mk_Icc_real zero_lt_one] at hle
    exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum
  obtain ⟨x, hxnot⟩ := hex_x
  obtain ⟨y₁, _, hy₁, hy₁p⟩ := hl_exists_matching x.val le_rfl (by norm_num : (0 : ℝ) < 1 / 2)
    (by norm_num)
  obtain ⟨y₂, hy₂, _, hy₂p⟩ := hl_exists_matching x.val (by norm_num : (0 : ℝ) ≤ 1 / 2)
    (by norm_num : (1 / 2 : ℝ) < 1) le_rfl
  let p₁ : HofmannLawsonSpace := ⟨(x, y₁), hy₁p⟩
  let p₂ : HofmannLawsonSpace := ⟨(x, y₂), hy₂p⟩
  have hsub : ({p₂, p₁} : Set HofmannLawsonSpace) ⊆ Dᶜ := by
    rintro z (rfl | rfl) hzD
    · exact hxnot ⟨p₂, hzD, rfl⟩
    · exact hxnot ⟨p₁, hzD, rfl⟩
  have hEq := hDtd {p₂, p₁} hsub
    (isPreconnected_pair_of_specLE (HofmannLawsonSpace.specLE_iff.2 ⟨rfl, by linarith⟩))
    (Or.inl rfl) (Or.inr rfl)
  have hval := congrArg (fun z : HofmannLawsonSpace ↦ z.val.2.val.val) hEq
  dsimp only [p₂, p₁] at hval
  linarith

/-- `HofmannLawsonSpace` is not of second category (it is meagre). -/
theorem hofmannLawsonSpace_not_secondCategory : ¬¬IsMeagre (univ : Set HofmannLawsonSpace) := by
  let U : ℕ → Set HofmannLawsonSpace := fun n ↦ {p | p.val.2.val.val < 1 / ((n : ℝ) + 2)}
  refine not_secondCategory_of_open_dense_iInter_empty U
    (fun n ↦ (LowerOpenUnit.isOpen_lt _).preimage
      (continuous_snd.comp HofmannLawsonSpace.isEmbedding_val.continuous))
    (fun n ↦ dense_iff_inter_open.2 fun W hW ⟨p, hpW⟩ ↦ ?_) ?_
  · obtain ⟨W', hW', rfl⟩ := isOpen_induced_iff.1 hW
    obtain ⟨V, O, _, hOopen, hp1V, hp2O, hVO⟩ := isOpen_prod_iff.1 hW' p.val.1 p.val.2 hpW
    obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
    have hapos : 0 < a := lt_trans p.val.2.val.property.1 hp2O
    have hpos_n : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    obtain ⟨y, _, hyb, hyprop⟩ := hl_exists_matching p.val.1.val le_rfl (lt_min hapos hpos_n)
      (le_trans (min_le_left _ _) ha.2)
    exact ⟨⟨(p.val.1, y), hyprop⟩, hVO ⟨hp1V, lt_of_lt_of_le hyb (min_le_left _ _)⟩,
      lt_of_lt_of_le hyb (min_le_right _ _)⟩
  · ext p
    simp only [mem_iInter, mem_empty_iff_false, iff_false, not_forall, U]
    have hpos : 0 < p.val.2.val.val := p.val.2.val.property.1
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / p.val.2.val.val)
    refine ⟨n, fun hlt ↦ not_lt_of_gt (show p.val.2.val.val < 1 / ((n : ℝ) + 2) from hlt) ?_⟩
    have hn2 : 1 / p.val.2.val.val < (n : ℝ) + 2 := by linarith
    rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)]
    have := (div_lt_iff₀ hpos).1 hn2
    linarith

/-- `HofmannLawsonSpace` is limit point compact. -/
theorem hofmannLawsonSpace_limitPointCompact :
    ∀ s : Set HofmannLawsonSpace, s.Infinite → ∃ x, AccPt x (𝓟 s) := fun s hsinf ↦ by
  obtain ⟨p, hp⟩ := hsinf.nonempty
  obtain ⟨y', hpy', _, hy'prop⟩ :=
    hl_exists_matching p.val.1.val (le_of_lt p.val.2.val.property.1) p.val.2.val.property.2 le_rfl
  let q : HofmannLawsonSpace := ⟨(p.val.1, y'), hy'prop⟩
  refine ⟨q, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVopen, hqV⟩ := mem_nhds_iff.1 hU
  have hqp : SpecLE q p := HofmannLawsonSpace.specLE_iff.2 ⟨rfl, le_of_lt hpy'⟩
  have hpV : p ∈ V := specLE_iff_forall_isOpen.1 hqp V hVopen hqV
  exact ⟨p, ⟨hVU hpV, hp⟩, fun hEq ↦ ne_of_lt hpy'
    (congrArg (fun z : HofmannLawsonSpace ↦ z.val.2.val.val) hEq)⟩

/-- `HofmannLawsonSpace` is pseudocompact. -/
theorem hofmannLawsonSpace_pseudocompactSpace : PseudocompactSpace HofmannLawsonSpace where
  bddAbove_and_bddBelow_range f := by
    have hfib : ∀ p q : HofmannLawsonSpace, p.val.1 = q.val.1 → f p = f q := fun p q h1 ↦ by
      rcases le_total p.val.2.val.val q.val.2.val.val with hle | hle
      · exact specializes_iff_eq.1 ((specLE_iff_specializes.1
          (HofmannLawsonSpace.specLE_iff.2 ⟨h1.symm, hle⟩)).map f.continuous)
      · exact (specializes_iff_eq.1 ((specLE_iff_specializes.1
          (HofmannLawsonSpace.specLE_iff.2 ⟨h1, hle⟩)).map f.continuous)).symm
    let pick : Set.Icc (0 : ℝ) 1 → HofmannLawsonSpace := fun x ↦
      let h := hl_exists_matching x.val le_rfl zero_lt_one le_rfl
      ⟨(x, h.choose), h.choose_spec.2.2⟩
    let g : Set.Icc (0 : ℝ) 1 → ℝ := fun x ↦ f (pick x)
    have hgf : ∀ p : HofmannLawsonSpace, f p = g p.val.1 := fun p ↦ hfib p (pick p.val.1) rfl
    have hgcont : Continuous g := by
      rw [continuous_def]
      intro W hW
      rw [isOpen_iff_forall_mem_open]
      intro x hx
      obtain ⟨U', hU'open, hU'eq⟩ := isOpen_induced_iff.1 (hW.preimage f.continuous)
      have hpU' : (pick x).val ∈ U' := by
        change pick x ∈ HofmannLawsonSpace.val ⁻¹' U'
        rw [hU'eq]; exact hx
      obtain ⟨A, O, hAopen, hOopen, hxA, _, hAO⟩ :=
        isOpen_prod_iff.1 hU'open (pick x).val.1 (pick x).val.2 hpU'
      obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
      have hapos : 0 < a := lt_trans (pick x).val.2.val.property.1 (by assumption)
      refine ⟨A, fun z hzA ↦ ?_, hAopen, hxA⟩
      obtain ⟨y, _, hya, hyprop⟩ := hl_exists_matching z.val le_rfl hapos ha.2
      let q : HofmannLawsonSpace := ⟨(z, y), hyprop⟩
      have hqW : f q ∈ W := by
        change q ∈ f ⁻¹' W
        rw [← hU'eq]; exact hAO ⟨hzA, hya⟩
      rwa [hgf q] at hqW
    have hcomp : IsCompact (range g) := isCompact_range hgcont
    have hrange_eq : range f = range g := by
      ext r
      constructor
      · rintro ⟨p, rfl⟩; exact ⟨p.val.1, (hgf p).symm⟩
      · rintro ⟨x, rfl⟩; exact ⟨pick x, rfl⟩
    rw [hrange_eq]
    exact ⟨hcomp.bddAbove, hcomp.bddBelow⟩

/-- `HofmannLawsonSpace` is not normal. -/
theorem hofmannLawsonSpace_not_normalSpace : ¬NormalSpace HofmannLawsonSpace := fun h ↦ by
  let F₁ : Set HofmannLawsonSpace :=
    {p | p.val.1.val ≤ 1 / 2 ∧ 1 / 2 + p.val.1.val ≤ p.val.2.val.val}
  let F₂ : Set HofmannLawsonSpace := {p | p.val.1.val = 1 / 2 ∧ (1 / 2 : ℝ) ≤ p.val.2.val.val}
  have hF₁cl : IsClosed F₁ := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hp
    simp only [F₁, mem_compl_iff, mem_ofPred_eq, not_and_or, not_le] at hp
    rcases hp with hgt | hlt
    · refine ⟨{q | (1 / 2 : ℝ) < q.val.1.val}, fun q hq ⟨hle, _⟩ ↦ not_lt_of_ge hle hq,
        (isOpen_lt continuous_const (continuous_subtypeVal.comp
          (continuous_fst.comp HofmannLawsonSpace.isEmbedding_val.continuous))), hgt⟩
    · let δ := (1 / 2 + p.val.1.val - p.val.2.val.val) / 2
      have hδpos : 0 < δ := by dsimp only [δ]; linarith
      let W : Set HofmannLawsonSpace :=
        {q | p.val.1.val - δ < q.val.1.val ∧ q.val.2.val.val < 1 / 2 + p.val.1.val - δ}
      refine ⟨W, fun q ⟨hq1, hq2⟩ ⟨_, hge⟩ ↦ by linarith,
        (isOpen_lt continuous_const (continuous_subtypeVal.comp
          (continuous_fst.comp HofmannLawsonSpace.isEmbedding_val.continuous))).inter
          ((LowerOpenUnit.isOpen_lt _).preimage
            (continuous_snd.comp HofmannLawsonSpace.isEmbedding_val.continuous)),
        ⟨by linarith, by dsimp only [δ]; linarith⟩⟩
  have hF₂cl : IsClosed F₂ := by
    have hcl2 : IsClosed {p : HofmannLawsonSpace | (1 / 2 : ℝ) ≤ p.val.2.val.val} := by
      have hEq : {p : HofmannLawsonSpace | (1 / 2 : ℝ) ≤ p.val.2.val.val} =
          {p : HofmannLawsonSpace | p.val.2.val.val < (1 / 2 : ℝ)}ᶜ := by ext p; simp only [
              one_div, mem_ofPred_eq, mem_compl_iff, not_lt]
      rw [hEq]
      exact ((LowerOpenUnit.isOpen_lt (1 / 2)).preimage
        (continuous_snd.comp HofmannLawsonSpace.isEmbedding_val.continuous)).isClosed_compl
    exact (isClosed_eq (continuous_subtypeVal.comp
      (continuous_fst.comp HofmannLawsonSpace.isEmbedding_val.continuous))
      continuous_const).inter hcl2
  have hdisj : Disjoint F₁ F₂ := Set.disjoint_left.2 fun p ⟨_, hge⟩ ⟨h12, _⟩ ↦ by
    have : 1 ≤ p.val.2.val.val := by linarith
    exact not_lt_of_ge this p.val.2.val.property.2
  obtain ⟨U₁, U₂, hU₁, hU₂, hF₁U₁, hF₂U₂, hUV⟩ := h.normal F₁ F₂ hF₁cl hF₂cl hdisj
  obtain ⟨y₂, hy₂gt, _, hy₂prop⟩ := hl_exists_matching (1 / 2) (by norm_num : (0 : ℝ) ≤ 1 / 2)
    (by norm_num : (1 / 2 : ℝ) < 1) le_rfl
  let p₂ : HofmannLawsonSpace := ⟨(⟨1 / 2, by norm_num, by norm_num⟩, y₂), hy₂prop⟩
  have hp₂U₂ : p₂ ∈ U₂ := hF₂U₂ ⟨rfl, le_of_lt hy₂gt⟩
  obtain ⟨U₂', hU₂'open, hU₂'eq⟩ := isOpen_induced_iff.1 hU₂
  have hp₂U₂' : p₂.val ∈ U₂' := by change p₂ ∈ HofmannLawsonSpace.val ⁻¹' U₂'; rwa [hU₂'eq]
  obtain ⟨A, O, hAopen, hOopen, hp₂A, hp₂O, hAO⟩ :=
    isOpen_prod_iff.1 hU₂'open p₂.val.1 p₂.val.2 hp₂U₂'
  obtain ⟨a, ha, rfl⟩ := LowerOpenUnit.isOpen_iff.1 hOopen
  have hapos : 0 < a := lt_trans y₂.val.property.1 hp₂O
  obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hAopen p₂.val.1 hp₂A
  let x : ℝ := 1 / 2 - min (ε / 2) (1 / 4)
  have hx_lt : x < 1 / 2 := by
    have : 0 < min (ε / 2) (1 / 4) := lt_min (by linarith) (by norm_num)
    dsimp only [x]; linarith
  have hx01 : x ∈ Set.Icc (0 : ℝ) 1 :=
    ⟨by have := min_le_right (ε / 2) (1 / 4 : ℝ); dsimp only [x]; linarith, by linarith⟩
  have hxA : (⟨x, hx01⟩ : Set.Icc (0 : ℝ) 1) ∈ A := hεsub (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    have hle : min (ε / 2) (1 / 4 : ℝ) ≤ ε / 2 := min_le_left _ _
    have hpos : 0 < min (ε / 2) (1 / 4 : ℝ) := lt_min (by linarith) (by norm_num)
    dsimp [p₂, x]; constructor <;> linarith)
  obtain ⟨y₁, hy₁gt, _, hy₁prop⟩ := hl_exists_matching x (by linarith [hx01.1])
    (by linarith : 1 / 2 + x < 1) le_rfl
  let p₁ : HofmannLawsonSpace := ⟨(⟨x, hx01⟩, y₁), hy₁prop⟩
  have hp₁U₁ : p₁ ∈ U₁ := hF₁U₁ ⟨le_of_lt hx_lt, le_of_lt hy₁gt⟩
  obtain ⟨y₃, _, hy₃lt, hy₃prop⟩ := hl_exists_matching x le_rfl
    (lt_min hapos y₁.val.property.1) (le_trans (min_le_left _ _) ha.2)
  let p₃ : HofmannLawsonSpace := ⟨(⟨x, hx01⟩, y₃), hy₃prop⟩
  have hp₁p₃ : SpecLE p₁ p₃ :=
    HofmannLawsonSpace.specLE_iff.2 ⟨rfl, le_of_lt (lt_of_lt_of_le hy₃lt (min_le_right _ _))⟩
  have hp₃U₁ : p₃ ∈ U₁ := specLE_iff_forall_isOpen.1 hp₁p₃ U₁ hU₁ hp₁U₁
  have hp₃U₂ : p₃ ∈ U₂ := by
    rw [← hU₂'eq]; exact hAO ⟨hxA, lt_of_lt_of_le hy₃lt (min_le_left _ _)⟩
  exact Set.disjoint_left.1 hUV hp₃U₁ hp₃U₂

/-- `HofmannLawsonSpace` is not countably metacompact. -/
theorem hofmannLawsonSpace_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace HofmannLawsonSpace := fun h ↦ by
  let U : ℕ → Set HofmannLawsonSpace := fun n ↦ {p | p.val.2.val.val < 1 - 1 / ((n : ℝ) + 2)}
  have hUopen : ∀ n : ℕ, IsOpen (U n) := fun n ↦
    (LowerOpenUnit.isOpen_lt _).preimage
      (continuous_snd.comp HofmannLawsonSpace.isEmbedding_val.continuous)
  have hcov : ⋃₀ range U = univ := by
    ext p; simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    have hpos : 0 < 1 - p.val.2.val.val := sub_pos.2 p.val.2.val.property.2
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / (1 - p.val.2.val.val))
    refine ⟨U n, ⟨n, rfl⟩, ?_⟩
    have hn2 : 1 / (1 - p.val.2.val.val) < (n : ℝ) + 2 := by linarith
    have hdiv : 1 / ((n : ℝ) + 2) < 1 - p.val.2.val.val := by
      rw [div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)]
      have := (div_lt_iff₀ hpos).1 hn2
      linarith
    change p.val.2.val.val < 1 - 1 / ((n : ℝ) + 2)
    linarith
  obtain ⟨V, hVopen, hVcov, hVpf, hVref⟩ :=
    h.pointFinite_refinement (range U) (countable_range U)
      (by rintro _ ⟨n, rfl⟩; exact hUopen n) hcov
  obtain ⟨y₀, _, hy₀lt, hy₀prop⟩ := hl_exists_matching 0 le_rfl (by norm_num : (0 : ℝ) < 1 / 2)
    (by norm_num)
  let p₀ : HofmannLawsonSpace := ⟨(⟨0, le_rfl, zero_le_one⟩, y₀), hy₀prop⟩
  have hfin : {v : V | p₀ ∈ v.val}.Finite := hVpf p₀
  have hbdd : ∀ v : V, ∃ n : ℕ, ∀ p ∈ v.val, p.val.2.val.val < 1 - 1 / ((n : ℝ) + 2) := fun v ↦ by
    obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hVref v.val v.property
    exact ⟨n, fun p hp ↦ hsub hp⟩
  choose bound hbound using hbdd
  let M : ℕ := hfin.toFinset.sup bound
  have hge0 : (0 : ℝ) ≤ max (1 / 2) (1 - 1 / ((M : ℝ) + 2)) :=
    le_max_of_le_left (by norm_num)
  have hlt1 : max (1 / 2 : ℝ) (1 - 1 / ((M : ℝ) + 2)) < 1 :=
    max_lt (by norm_num) (sub_lt_self 1 (by positivity))
  obtain ⟨y, hygt, _, hyprop⟩ := hl_exists_matching 0 hge0 hlt1 le_rfl
  let p : HofmannLawsonSpace := ⟨(⟨0, le_rfl, zero_le_one⟩, y), hyprop⟩
  have hp_cov : p ∈ ⋃₀ V := hVcov.symm ▸ trivial
  obtain ⟨v, hvV, hpv⟩ := mem_sUnion.1 hp_cov
  have hpp₀ : SpecLE p p₀ :=
    HofmannLawsonSpace.specLE_iff.2
      ⟨rfl, le_of_lt (lt_trans hy₀lt (lt_of_le_of_lt (le_max_left _ _) hygt))⟩
  have hp₀v : p₀ ∈ v := specLE_iff_forall_isOpen.1 hpp₀ v (hVopen v hvV) hpv
  have hmem : (⟨v, hvV⟩ : V) ∈ hfin.toFinset := hfin.mem_toFinset.2 hp₀v
  have hle : bound ⟨v, hvV⟩ ≤ M := Finset.le_sup (f := bound) hmem
  have hlt := hbound ⟨v, hvV⟩ p hpv
  have hdiv : 1 / ((M : ℝ) + 2) ≤ 1 / ((bound ⟨v, hvV⟩ : ℝ) + 2) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hle 2)
  have hygt2 : 1 - 1 / ((M : ℝ) + 2) < y.val.val := lt_of_le_of_lt (le_max_right _ _) hygt
  change y.val.val < 1 - 1 / ((bound ⟨v, hvV⟩ : ℝ) + 2) at hlt
  linarith

end TopologyByExample
