/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Spaces.CofiniteAndFilter.Bundle03`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.StrongUltrafilter
section _Consolidated_001

/-!
# The strong ultrafilter topology

The strong ultrafilter topology is the set `ℕ ⊕ M`, where `M` is the set of free ultrafilters on
`ℕ` (those coarser than the cofinite filter), in which a set `U` is open when every free
ultrafilter `F ∈ U` contains the set of natural numbers in `U`. So the natural numbers are
isolated, and the neighbourhoods of a free ultrafilter `F` are the sets containing `A ∪ {F}` for
some `A ∈ F`. For `A ⊆ ℕ`, the set `clopenSet A` of the natural numbers in `A` and the free
ultrafilters containing `A` is clopen.

## Main statements

* `totallySeparatedSpace`: the sets `clopenSet A` separate points.
* `separableSpace`: the natural numbers are dense.
* `extremallyDisconnected`: the closure of an open set `U` lies in the clopen set
  `clopenSet (ℕ ∩ U)`, and contains `ℕ ∩ U`, so it is open.
* `scatteredSpace`: the natural numbers are isolated, and the free ultrafilters form a discrete
  set.
* `exists_closed_discrete_continuum_le`: the free ultrafilters form a closed discrete set of
  cardinality at least `𝔠`.
* `pseudocompactSpace`: a continuous real function is bounded: if it were unbounded on `ℕ`, a free
  ultrafilter containing every set `{n | M ≤ |f n|}` would be a point at which it is not
  continuous.
* `not_semiregularSpace`: no regular open neighbourhood of a free ultrafilter `F` lies in
  `ℕ ∪ {F}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- The **strong ultrafilter topology**: the natural numbers together with the free ultrafilters
on `ℕ`. Its topology is `StrongUltrafilter.instTopologicalSpace`. -/
def StrongUltrafilter : Type := ℕ ⊕ {F : Ultrafilter ℕ // (F : Filter ℕ) ≤ cofinite}

namespace StrongUltrafilter

/-- The free ultrafilters on `ℕ`. -/
abbrev Free : Type := {F : Ultrafilter ℕ // (F : Filter ℕ) ≤ cofinite}

/-- A natural number, as a point of the space. -/
def nat (n : ℕ) : StrongUltrafilter := Sum.inl n

/-- The space is nonempty. -/
instance : Nonempty StrongUltrafilter := ⟨nat 0⟩

/-- A free ultrafilter, as a point of the space. -/
def free (F : Free) : StrongUltrafilter := Sum.inr F

theorem nat_injective : Function.Injective nat := Sum.inl_injective

theorem free_injective : Function.Injective free := Sum.inr_injective

theorem nat_ne_free (n : ℕ) (F : Free) : nat n ≠ free F := Sum.inl_ne_inr

/-- Every point is a natural number or a free ultrafilter. -/
theorem forall_iff {p : StrongUltrafilter → Prop} :
    (∀ x, p x) ↔ (∀ n, p (nat n)) ∧ ∀ F, p (free F) :=
  Sum.forall

/-- The topology: a set is open when every free ultrafilter in it contains the set of natural
numbers in it. -/
instance instTopologicalSpace : TopologicalSpace StrongUltrafilter where
  IsOpen U := ∀ F : Free, free F ∈ U → nat ⁻¹' U ∈ F.val
  isOpen_univ _ _ := univ_mem
  isOpen_inter _ _ hU hV F h := inter_mem (hU F h.1) (hV F h.2)
  isOpen_sUnion S hS F := by
    rintro ⟨U, hU, hF⟩
    exact mem_of_superset (hS U hU F hF) (preimage_mono (subset_sUnion_of_mem hU))

theorem isOpen_iff {U : Set StrongUltrafilter} :
    IsOpen U ↔ ∀ F : Free, free F ∈ U → nat ⁻¹' U ∈ F.val :=
  Iff.rfl

/-- A finite set belongs to no free ultrafilter. -/
theorem notMem_of_finite (F : Free) {s : Set ℕ} (hs : s.Finite) : s ∉ F.val :=
  Ultrafilter.compl_mem_iff_notMem.1 (F.property hs.compl_mem_cofinite)

/-- The natural numbers together with the free ultrafilters containing `A`. -/
def clopenSet (A : Set ℕ) : Set StrongUltrafilter :=
  {x | Sum.elim (fun n : ℕ ↦ n ∈ A) (fun F : Free ↦ A ∈ F.val) x}

@[simp] theorem nat_mem_clopenSet {A : Set ℕ} {n : ℕ} : nat n ∈ clopenSet A ↔ n ∈ A := Iff.rfl

@[simp] theorem free_mem_clopenSet {A : Set ℕ} {F : Free} : free F ∈ clopenSet A ↔ A ∈ F.val :=
  Iff.rfl

theorem isOpen_clopenSet (A : Set ℕ) : IsOpen (clopenSet A) := fun _ h ↦ h

theorem compl_clopenSet (A : Set ℕ) : (clopenSet A)ᶜ = clopenSet Aᶜ := by
  ext x
  cases x with
  | inl n => rfl
  | inr F => exact Ultrafilter.compl_mem_iff_notMem.symm

theorem isClopen_clopenSet (A : Set ℕ) : IsClopen (clopenSet A) :=
  ⟨isOpen_compl_iff.1 (compl_clopenSet A ▸ isOpen_clopenSet _), isOpen_clopenSet A⟩

/-- A natural number is isolated. -/
theorem isOpen_singleton_nat (n : ℕ) : IsOpen {nat n} := fun F h ↦
  absurd (mem_singleton_iff.1 h) (nat_ne_free n F).symm

/-- The natural numbers together with one free ultrafilter form an open set. -/
theorem isOpen_insert_free_range_nat (F : Free) : IsOpen (insert (free F) (range nat)) := by
  intro G hG
  rcases hG with hG | ⟨n, hn⟩
  · rw [free_injective hG]
    exact mem_of_superset univ_mem fun n _ ↦ Or.inr ⟨n, rfl⟩
  · exact absurd hn (nat_ne_free n G)

/-- The space is totally separated: the clopen sets `clopenSet A` separate points. -/
theorem totallySeparatedSpace : TotallySeparatedSpace StrongUltrafilter := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y hxy ↦ ?_
  cases x with
  | inl n =>
    refine ⟨clopenSet {n}, isClopen_clopenSet _, rfl, ?_⟩
    cases y with
    | inl m => exact fun h ↦ hxy (congrArg Sum.inl (mem_singleton_iff.1 h).symm)
    | inr G => exact notMem_of_finite G (finite_singleton n)
  | inr F =>
    cases y with
    | inl m =>
      refine ⟨clopenSet {m}ᶜ, isClopen_clopenSet _, F.property ?_, fun h ↦ h rfl⟩
      exact (finite_singleton m).compl_mem_cofinite
    | inr G =>
      have hFG : F ≠ G := fun h ↦ hxy (congrArg Sum.inr h)
      obtain ⟨A, hAF, hAG⟩ : ∃ A ∈ F.val, A ∉ G.val := by
        by_contra! h
        exact hFG (Subtype.ext (Ultrafilter.coe_le_coe.1 fun A hA ↦ h A hA).symm)
      exact ⟨clopenSet A, isClopen_clopenSet A, hAF, hAG⟩

/-- An open set meeting the space meets the natural numbers. -/
theorem dense_range_nat : Dense (range nat) := by
  refine dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_
  cases x with
  | inl n => exact ⟨nat n, hx, n, rfl⟩
  | inr F =>
    obtain ⟨n, hn⟩ := F.val.nonempty_of_mem (hU F hx)
    exact ⟨nat n, hn, n, rfl⟩

/-- The space is separable: the natural numbers are dense. -/
theorem separableSpace : SeparableSpace StrongUltrafilter :=
  ⟨⟨range nat, countable_range nat, dense_range_nat⟩⟩

/-- The space is extremally disconnected. The closure of an open set `U` lies in the clopen set
`clopenSet (nat ⁻¹' U)`, which contains `U`; so every free ultrafilter in it contains
`nat ⁻¹' U`, and with it the set of natural numbers in the closure. -/
theorem extremallyDisconnected : ExtremallyDisconnected StrongUltrafilter := by
  refine ⟨fun U hU F hF ↦ mem_of_superset ?_ (preimage_mono subset_closure)⟩
  have hsub : U ⊆ clopenSet (nat ⁻¹' U) := by
    intro x hx
    cases x with
    | inl n => exact hx
    | inr G => exact hU G hx
  exact closure_minimal hsub (isClopen_clopenSet _).isClosed hF

/-- The space is scattered: a natural number is isolated, and a free ultrafilter `F` is the only
free ultrafilter in its neighbourhood `ℕ ∪ {F}`. -/
theorem scatteredSpace : ScatteredSpace StrongUltrafilter := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  by_cases hn : ∃ n, nat n ∈ S
  · obtain ⟨n, hn⟩ := hn
    exact ⟨nat n, hn, {nat n}, (isOpen_singleton_nat n).mem_nhds rfl, inter_subset_left⟩
  · push Not at hn
    obtain ⟨x, hx⟩ := hS
    cases x with
    | inl m => exact absurd hx (hn m)
    | inr F =>
      refine ⟨free F, hx, _, (isOpen_insert_free_range_nat F).mem_nhds (mem_insert _ _), ?_⟩
      rintro y ⟨hy | ⟨m, rfl⟩, hyS⟩
      · exact hy
      · exact absurd hyS (hn m)

/-- Every free ultrafilter of the branches of the binary tree is free. -/
theorem branchUltrafilter_le_cofinite (f : ℕ → Bool) :
    (StoneCechNaturals.branchUltrafilter f : Filter ℕ) ≤ cofinite :=
  (StoneCechNaturals.branchUltrafilter f).le_cofinite_or_eq_pure.resolve_right fun ⟨a, ha⟩ ↦
    StoneCechNaturals.notMem_branchUltrafilter_of_finite f (finite_singleton a)
      (ha ▸ Ultrafilter.mem_pure.2 rfl)

/-- There are at least `𝔠` free ultrafilters on `ℕ`. -/
theorem continuum_le_mk_free : 𝔠 ≤ #Free := by
  rw [← StoneCechNaturals.mk_range_branchUltrafilter]
  refine mk_le_of_injective (f := fun x ↦ (⟨x.val, ?_⟩ : Free)) fun x y h ↦
    Subtype.ext (Subtype.mk.inj h)
  obtain ⟨f, hf⟩ := x.property
  rw [← hf]
  exact branchUltrafilter_le_cofinite f

/-- The free ultrafilters form a closed discrete set of cardinality at least `𝔠`. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set StrongUltrafilter, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range free, ?_, ?_, ?_⟩
  · refine isOpen_compl_iff.1 fun F hF ↦ absurd ⟨F, rfl⟩ hF
  · refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
    rintro _ ⟨F, rfl⟩
    refine ⟨_, isOpen_insert_free_range_nat F, ?_⟩
    ext y
    constructor
    · rintro ⟨hy, G, rfl⟩
      rcases hy with hy | ⟨n, hn⟩
      · exact hy
      · exact absurd hn (nat_ne_free n G)
    · rintro rfl
      exact ⟨mem_insert _ _, F, rfl⟩
  · rw [mk_range_eq _ free_injective]
    exact continuum_le_mk_free

/-- A continuous real function bounded on the natural numbers is bounded on the space: if
`M < |f x|` at a free ultrafilter `x`, the open set where `M < |f|` contains a natural number. -/
theorem abs_le_of_forall_nat (f : C(StrongUltrafilter, ℝ)) {M : ℝ} (hM : ∀ n, |f (nat n)| ≤ M)
    (x : StrongUltrafilter) : |f x| ≤ M := by
  cases x with
  | inl n => exact hM n
  | inr F =>
    by_contra! hx
    have hopen : IsOpen {y | M < |f y|} :=
      isOpen_lt continuous_const (continuous_abs.comp f.continuous)
    obtain ⟨n, hn⟩ := F.val.nonempty_of_mem (hopen F hx)
    exact (hM n).not_gt hn

/-- The space is pseudocompact: every continuous real function is bounded. If `f` were unbounded on
the natural numbers, the sets `{n | M ≤ |f n|}` would lie in a free ultrafilter `G`, and `f` would
not be continuous at `G`. -/
theorem pseudocompactSpace : PseudocompactSpace StrongUltrafilter := by
  refine ⟨fun f ↦ ?_⟩
  set g : ℕ → ℝ := fun n ↦ |f (nat n)|
  obtain ⟨M, hM⟩ : ∃ M, ∀ n, g n ≤ M := by
    by_contra! hunb
    have hne : (comap g atTop).NeBot := comap_neBot fun t ht ↦ by
      obtain ⟨M, hM⟩ := mem_atTop_sets.1 ht
      obtain ⟨n, hn⟩ := hunb M
      exact ⟨n, hM _ hn.le⟩
    have hcof : comap g atTop ≤ cofinite := by
      intro s hs
      obtain ⟨B, hB⟩ := ((mem_cofinite.1 hs).image g).bddAbove
      refine ⟨Ioi B, Ioi_mem_atTop B, fun n hn ↦ ?_⟩
      by_contra hns
      exact (not_le.2 hn) (hB ⟨n, hns, rfl⟩)
    set G : Free := ⟨Ultrafilter.of (comap g atTop), (Ultrafilter.of_le _).trans hcof⟩
    have hball : nat ⁻¹' (f ⁻¹' Metric.ball (f (free G)) 1) ∈ G.val :=
      (Metric.isOpen_ball.preimage f.continuous) G (Metric.mem_ball_self one_pos)
    have hbig : g ⁻¹' Ici (|f (free G)| + 1) ∈ G.val :=
      Ultrafilter.of_le (comap g atTop) (preimage_mem_comap (Ici_mem_atTop _))
    obtain ⟨n, hn1, hn2⟩ := G.val.nonempty_of_mem (inter_mem hball hbig)
    have h1 : |f (nat n) - f (free G)| < 1 := hn1
    have h2 : |f (free G)| + 1 ≤ |f (nat n)| := hn2
    linarith [abs_sub_abs_le_abs_sub (f (nat n)) (f (free G))]
  have hb := abs_le_of_forall_nat f hM
  exact ⟨⟨M, by rintro _ ⟨x, rfl⟩; exact (abs_le.1 (hb x)).2⟩,
    ⟨-M, by rintro _ ⟨x, rfl⟩; exact (abs_le.1 (hb x)).1⟩⟩

/-- A free ultrafilter containing a set `B` is in the closure of every set containing the natural
numbers in `B`. -/
theorem free_mem_closure {V : Set StrongUltrafilter} {F : Free} (hF : nat ⁻¹' V ∈ F.val) :
    free F ∈ closure V := by
  refine mem_closure_iff.2 fun O hO hFO ↦ ?_
  obtain ⟨n, hnO, hnV⟩ := F.val.nonempty_of_mem (inter_mem (hO F hFO) hF)
  exact ⟨nat n, hnO, hnV⟩

/-- The space is not semiregular: a regular open neighbourhood `V` of the free ultrafilter
`hyperfilter ℕ` inside `ℕ ∪ {hyperfilter ℕ}` would contain every free ultrafilter containing the set
`B` of natural numbers in `V`, and `B` is infinite, so lies in another free ultrafilter. -/
theorem not_semiregularSpace : ¬SemiregularSpace StrongUltrafilter := by
  intro h
  set F0 : Free := ⟨hyperfilter ℕ, hyperfilter_le_cofinite⟩
  obtain ⟨V, hVreg, hFV, hVU⟩ := h.isTopologicalBasis.mem_nhds_iff.1
    ((isOpen_insert_free_range_nat F0).mem_nhds (mem_insert _ _))
  have hVreg' : interior (closure V) = V := hVreg
  have hVopen : IsOpen V := hVreg' ▸ isOpen_interior
  set B := nat ⁻¹' V
  have hB : B ∈ F0.val := hVopen F0 hFV
  have hBinf : B.Infinite := fun hfin ↦ notMem_of_finite F0 hfin hB
  obtain ⟨C, hCB, hCinf, hCF0⟩ := exists_infinite_subset_notMem hBinf F0.val
  have := hCinf.cofinite_inf_principal_neBot
  have hGle : ((Ultrafilter.of (cofinite ⊓ 𝓟 C) : Ultrafilter ℕ) : Filter ℕ) ≤ cofinite ⊓ 𝓟 C :=
    Ultrafilter.of_le _
  set G : Free := ⟨Ultrafilter.of (cofinite ⊓ 𝓟 C), hGle.trans inf_le_left⟩
  have hGC : C ∈ G.val := le_principal_iff.1 (hGle.trans inf_le_right)
  have hsub : clopenSet B ⊆ closure V := by
    intro x hx
    cases x with
    | inl n => exact subset_closure hx
    | inr H => exact free_mem_closure hx
  have hGV : free G ∈ V := by
    rw [← hVreg']
    exact interior_maximal hsub (isOpen_clopenSet B) (mem_of_superset hGC hCB)
  rcases hVU hGV with hG | ⟨n, hn⟩
  · exact hCF0 (congrArg Subtype.val (free_injective hG) ▸ hGC)
  · exact nat_ne_free n G hn

end StrongUltrafilter

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.UltrafilterDiscreteExtension
section _Consolidated_002

/-!
# Ultrafilter discrete extension `ℕ ⊔ ω₁`

The space `TopologyByExample.UltrafilterDiscreteExtension` is the disjoint union `ℕ ⊔ ω₁` equipped
with the topology in which a set `U` is open if and only if `U = ∅` or `nat ⁻¹' U ∈ hyperfilter ℕ`.

In ZFC, this space is a nondegenerate, $T_1$, biconnected, dispersion-free (Lipham) space that is:
* hyperconnected (`PreirreducibleSpace`), hence locally connected and not Hausdorff;
* separable (`range nat` is countable and dense), non-first-countable, non-Lindelöf (since
  `range ord` is an uncountable closed discrete subset), non-paracompact, non-compact,
  non-$\sigma$-compact, and not Baire;
* equipped with a countable dispersion set (`range nat`, whose complement is discrete);
* homogeneous (every finite swap fixes a cofinite subset of `ℕ`, hence preserves `hyperfilter ℕ`);
* **countable dense homogeneous** (given any two countable dense subsets `D₁, D₂`, their traces
  on `ℕ` both lie in `hyperfilter ℕ`, so their intersection `A ∈ hyperfilter ℕ` can be split into
  two disjoint infinite sets `B ⊔ C` with `B ∈ hyperfilter ℕ`; fixing `B` pointwise and mapping
  the countably infinite sets `D₁ \ B ≃ D₂ \ B` and the $\aleph_1$-sized complements
  `D₁ᶜ ≃ D₂ᶜ` yields an autohomeomorphism sending `D₁` onto `D₂`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- `ℕ ⊔ ω₁` with nonempty open sets determined by `nat ⁻¹' U ∈ hyperfilter ℕ`. -/
inductive UltrafilterDiscreteExtension : Type where
  /-- A point in the countable ultrafilter core `ℕ`. -/
  | nat (n : ℕ)
  /-- A point in the uncountable discrete remainder `ω₁`. -/
  | ord (α : OmegaOne)

namespace UltrafilterDiscreteExtension

private theorem nat_injective : Function.Injective nat := fun _ _ h ↦ by cases h; rfl

private theorem ord_injective : Function.Injective ord := fun _ _ h ↦ by cases h; rfl

/-- Topology on `UltrafilterDiscreteExtension`: `U` is open iff `U = ∅` or
`nat ⁻¹' U ∈ hyperfilter ℕ`. -/
instance instTopologicalSpace : TopologicalSpace UltrafilterDiscreteExtension where
  IsOpen U := U = ∅ ∨ nat ⁻¹' U ∈ (hyperfilter ℕ : Filter ℕ)
  isOpen_univ := Or.inr Filter.univ_mem
  isOpen_inter U₁ U₂ h₁ h₂ := by
    rcases h₁ with rfl | h₁
    · exact Or.inl (empty_inter _)
    · rcases h₂ with rfl | h₂
      · exact Or.inl (inter_empty _)
      · exact Or.inr (Filter.inter_mem h₁ h₂)
  isOpen_sUnion S hS := by
    by_cases hemp : ⋃₀ S = ∅
    · exact Or.inl hemp
    · obtain ⟨_, U, hUS, hxU⟩ := ne_empty_iff_nonempty.mp hemp
      rcases hS U hUS with rfl | hU
      · exact hxU.elim
      · exact Or.inr (Filter.mem_of_superset hU fun n hn ↦ ⟨U, hUS, hn⟩)

theorem isOpen_iff {U : Set UltrafilterDiscreteExtension} :
    IsOpen U ↔ U = ∅ ∨ nat ⁻¹' U ∈ (hyperfilter ℕ : Filter ℕ) := Iff.rfl

instance : Nonempty UltrafilterDiscreteExtension := ⟨nat 0⟩

instance : Nontrivial UltrafilterDiscreteExtension := ⟨⟨nat 0, nat 1, by simp⟩⟩

/-- `UltrafilterDiscreteExtension` is nondegenerate. -/
theorem not_subsingleton : ¬Subsingleton UltrafilterDiscreteExtension :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- `UltrafilterDiscreteExtension` is `T₁`. -/
instance t1Space : T1Space UltrafilterDiscreteExtension where
  t1 x := by
    rw [← isOpen_compl_iff, isOpen_iff]
    right
    cases x with
    | nat m =>
      have : nat ⁻¹' ({nat m}ᶜ : Set UltrafilterDiscreteExtension) = {m}ᶜ := by ext n; simp
      rw [this]
      exact hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
    | ord α =>
      have : nat ⁻¹' ({ord α}ᶜ : Set UltrafilterDiscreteExtension) = Set.univ := by ext n; simp
      rw [this]; exact Filter.univ_mem

/-- `UltrafilterDiscreteExtension` is hyperconnected (`PreirreducibleSpace`). -/
instance preirreducibleSpace : PreirreducibleSpace UltrafilterDiscreteExtension where
  isPreirreducible_univ U V hUo hVo hUne hVne := by
    rcases hUo with rfl | hU
    · simp at hUne
    · rcases hVo with rfl | hV
      · simp at hVne
      · obtain ⟨n, hnU, hnV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
        exact ⟨nat n, trivial, hnU, hnV⟩

/-- `UltrafilterDiscreteExtension` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace UltrafilterDiscreteExtension := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
  refine ⟨V, hVo.mem_nhds hxV, fun A B hAo hBo _ ⟨a, haV, haA⟩ ⟨b, hbV, hbB⟩ ↦ ?_, hVU⟩
  have h1 : IsOpen (V ∩ A) := hVo.inter hAo
  have h2 : IsOpen (V ∩ B) := hVo.inter hBo
  rcases h1 with h1e | h1F
  · exact (Set.eq_empty_iff_forall_notMem.mp h1e a ⟨haV, haA⟩).elim
  · rcases h2 with h2e | h2F
    · exact (Set.eq_empty_iff_forall_notMem.mp h2e b ⟨hbV, hbB⟩).elim
    · obtain ⟨n, ⟨hnV, hnA⟩, ⟨_, hnB⟩⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1F h2F)
      exact ⟨nat n, hnV, hnA, hnB⟩

/-- `UltrafilterDiscreteExtension` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space UltrafilterDiscreteExtension := by
  intro _
  obtain ⟨U, V, hUo, hVo, h0, h1, hdisj⟩ :=
    t2_separation (show (nat 0 : UltrafilterDiscreteExtension) ≠ nat 1 by simp)
  rcases hUo with rfl | hU
  · exact h0
  · rcases hVo with rfl | hV
    · exact h1
    · obtain ⟨n, hnU, hnV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hU hV)
      exact disjoint_left.mp hdisj hnU hnV

/-- `UltrafilterDiscreteExtension` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace UltrafilterDiscreteExtension := by
  refine ⟨fun S T hS hT hdisj huniv ↦ ?_⟩
  by_contra hnot
  push Not at hnot
  have hmem {P : Set UltrafilterDiscreteExtension} (hP : IsPreconnected P) (hPn : ¬P.Subsingleton) :
      nat ⁻¹' P ∈ (hyperfilter ℕ : Filter ℕ) := by
    by_contra hnotmem
    have hcompl : nat ⁻¹' Pᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
      (Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) (nat ⁻¹' P)).resolve_left hnotmem
    obtain ⟨x, hxP, y, hyP, hxy⟩ := Set.not_subsingleton_iff.mp hPn
    let U : Set UltrafilterDiscreteExtension := insert x (nat '' (nat ⁻¹' Pᶜ))
    let V : Set UltrafilterDiscreteExtension := {x}ᶜ
    have hUo : IsOpen U := Or.inr (Filter.mem_of_superset hcompl fun n hn ↦ Or.inr ⟨n, hn, rfl⟩)
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : P ⊆ U ∪ V := fun z _ ↦ by
      by_cases hzx : z = x
      · exact Or.inl (hzx ▸ mem_insert x _)
      · exact Or.inr hzx
    obtain ⟨z, hzP, hzU, hzx⟩ :=
      hP U V hUo hVo hcov ⟨x, hxP, mem_insert x _⟩ ⟨y, hyP, Ne.symm hxy⟩
    rcases hzU with rfl | ⟨n, hnPc, rfl⟩
    · exact hzx rfl
    · exact hnPc hzP
  obtain ⟨n, hnS, hnT⟩ := Filter.nonempty_of_mem
    (Filter.inter_mem (hmem hS hnot.1.not_subsingleton) (hmem hT hnot.2.not_subsingleton))
  exact disjoint_left.mp hdisj hnS hnT

/-- `UltrafilterDiscreteExtension` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterDiscreteExtension := by
  intro ⟨p, hp⟩
  let A : Set UltrafilterDiscreteExtension := range nat \ {p}
  have hApc : IsPreconnected A := by
    intro U V hUo hVo _ ⟨_, ⟨⟨m, rfl⟩, _⟩, hmU⟩ ⟨_, ⟨⟨k, rfl⟩, _⟩, hkV⟩
    rcases hUo with rfl | hU
    · exact hmU.elim
    · rcases hVo with rfl | hV
      · exact hkV.elim
      · have hne : nat ⁻¹' ({p}ᶜ : Set UltrafilterDiscreteExtension) ∈
            (hyperfilter ℕ : Filter ℕ) := by
          cases p with
          | nat q =>
            have : nat ⁻¹' ({nat q}ᶜ : Set UltrafilterDiscreteExtension) = {q}ᶜ := by ext n; simp
            rw [this]; exact hyperfilter_le_cofinite (mem_cofinite.mpr (by simp))
          | ord α =>
            have : nat ⁻¹' ({ord α}ᶜ : Set UltrafilterDiscreteExtension) = Set.univ := by
              ext n; simp
            rw [this]; exact Filter.univ_mem
        obtain ⟨n, ⟨hnU, hnV⟩, hnp⟩ :=
          Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hne)
        exact ⟨nat n, ⟨⟨n, rfl⟩, hnp⟩, hnU, hnV⟩
  have hAn : ¬A.Subsingleton := by
    intro hsub
    have hinf : (nat ⁻¹' A).Infinite := by
      cases p with
      | nat q =>
        have : nat ⁻¹' A = {q}ᶜ := by ext n; simp [A]
        rw [this]; exact (finite_singleton q).infinite_compl
      | ord α =>
        have : nat ⁻¹' A = Set.univ := by ext n; simp [A]
        rw [this]; exact infinite_univ
    obtain ⟨n₁, hn₁⟩ := hinf.nonempty
    obtain ⟨n₂, hn₂, hne⟩ := (hinf.sdiff (finite_singleton n₁)).nonempty
    exact hne (nat_injective (hsub hn₂ hn₁))
  exact hAn (hp A (fun _ h ↦ h.2) hApc)

/-- `UltrafilterDiscreteExtension` is separable (`range nat` is countable and dense). -/
theorem separableSpace : SeparableSpace UltrafilterDiscreteExtension := by
  refine ⟨⟨range nat, countable_range nat, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U (rfl | hU) hUne
  · exact (not_nonempty_empty hUne).elim
  · obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hU
    exact ⟨nat n, hn, n, rfl⟩

/-- `UltrafilterDiscreteExtension` is not Lindelöf (`range ord` is uncountable closed discrete). -/
theorem not_lindelofSpace : ¬LindelofSpace UltrafilterDiscreteExtension := by
  intro hlind
  have hclosed : IsClosed (range ord) := by
    rw [← isOpen_compl_iff, isOpen_iff]
    right
    have : nat ⁻¹' (range ord)ᶜ = Set.univ := by ext n; simp
    rw [this]; exact Filter.univ_mem
  let U (α : OmegaOne) : Set UltrafilterDiscreteExtension := insert (ord α) (range nat)
  have hUo (α : OmegaOne) : IsOpen (U α) := Or.inr (by
    have : nat ⁻¹' U α = Set.univ := by ext n; simp [U]
    rw [this]; exact Filter.univ_mem)
  have hcov : range ord ⊆ ⋃ α, U α := by
    rintro _ ⟨α, rfl⟩; exact mem_iUnion.mpr ⟨α, mem_insert _ _⟩
  obtain ⟨t, htcnt, htcov⟩ := hclosed.isLindelof.elim_countable_subcover U hUo hcov
  have hsurj : ∀ α : OmegaOne, α ∈ t := by
    intro α
    obtain ⟨β, hβt, hmem⟩ := mem_iUnion₂.mp (htcov ⟨α, rfl⟩)
    rcases hmem with h | ⟨_, h⟩
    · exact ord_injective h ▸ hβt
    · cases h
  have : Countable t := htcnt.to_subtype
  have hcnt : Countable OmegaOne :=
    Function.Injective.countable (f := fun α ↦ (⟨α, hsurj α⟩ : t))
      fun _ _ h ↦ congrArg Subtype.val h
  obtain ⟨f, hf⟩ := exists_surjective_nat OmegaOne
  obtain ⟨a, -, ha⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ f
  obtain ⟨n, hn⟩ := hf a
  exact lt_irrefl a (hn ▸ ha n)

/-- `UltrafilterDiscreteExtension` has a countable dispersion set (`range nat`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterDiscreteExtension := by
  refine ⟨range nat, countable_range nat, fun S hSD hSconn x hx y hy ↦ ?_⟩
  by_contra hxy
  let U : Set UltrafilterDiscreteExtension := insert x (range nat)
  let V : Set UltrafilterDiscreteExtension := {x}ᶜ
  have hUo : IsOpen U := Or.inr (by
    have : nat ⁻¹' U = Set.univ := by ext n; simp [U]
    rw [this]; exact Filter.univ_mem)
  have hVo : IsOpen V := isClosed_singleton.isOpen_compl
  have hcov : S ⊆ U ∪ V := fun z _ ↦ by
    by_cases hzx : z = x
    · exact Or.inl (hzx ▸ mem_insert x _)
    · exact Or.inr hzx
  obtain ⟨z, hzS, hzU, hzx⟩ := hSconn U V hUo hVo hcov ⟨x, hx, mem_insert x _⟩ ⟨y, hy, Ne.symm hxy⟩
  rcases hzU with rfl | hznat
  · exact hzx rfl
  · exact hSD hzS hznat

/-- Any bijection fixing a `hyperfilter ℕ`-large subset of `range nat` pointwise is a
homeomorphism of `UltrafilterDiscreteExtension`. -/
private def homeomorphOfFixesHyperfilter
    (e : UltrafilterDiscreteExtension ≃ UltrafilterDiscreteExtension)
    {B : Set ℕ} (hB : B ∈ (hyperfilter ℕ : Filter ℕ)) (hfix : ∀ n ∈ B, e (nat n) = nat n) :
    UltrafilterDiscreteExtension ≃ₜ UltrafilterDiscreteExtension where
  toEquiv := e
  continuous_toFun := by
    rw [continuous_def]
    intro U hUo
    rcases hUo with rfl | hU
    · exact isOpen_empty
    · right
      refine Filter.mem_of_superset (Filter.inter_mem hB hU) fun n ⟨hnB, hnU⟩ ↦ ?_
      change e (nat n) ∈ U
      rwa [hfix n hnB]
  continuous_invFun := by
    rw [continuous_def]
    intro U hUo
    rcases hUo with rfl | hU
    · exact isOpen_empty
    · right
      refine Filter.mem_of_superset (Filter.inter_mem hB hU) fun n ⟨hnB, hnU⟩ ↦ ?_
      change e.symm (nat n) ∈ U
      have hsymm : e.symm (nat n) = nat n := e.symm_apply_eq.mpr (hfix n hnB).symm
      rwa [hsymm]

/-- `UltrafilterDiscreteExtension` is homogeneous (every swap fixes a cofinite subset of `ℕ`). -/
theorem homogeneousSpace : HomogeneousSpace UltrafilterDiscreteExtension where
  out x y := by
    classical
    let e := Equiv.swap x y
    let B : Set ℕ := {n : ℕ | nat n ≠ x ∧ nat n ≠ y}
    have hBfin : Bᶜ.Finite := by
      refine (((finite_singleton x).union (finite_singleton y)).preimage
        nat_injective.injOn).subset ?_
      intro n hn
      simp only [mem_compl_iff, mem_ofPred_eq, B, not_and_or, not_not, mem_preimage, mem_union,
        mem_singleton_iff] at hn ⊢
      exact hn
    have hB : B ∈ (hyperfilter ℕ : Filter ℕ) := hyperfilter_le_cofinite (mem_cofinite.mpr hBfin)
    refine ⟨homeomorphOfFixesHyperfilter e hB fun n ⟨hnx, hny⟩ ↦
      Equiv.swap_apply_of_ne_of_ne hnx hny, Equiv.swap_apply_left x y⟩

/-- `UltrafilterDiscreteExtension` is countable dense homogeneous. -/
theorem countableDenseHomogeneousSpace :
    CountableDenseHomogeneousSpace UltrafilterDiscreteExtension where
  out D₁ D₂ hD₁cnt hD₁dense hD₂cnt hD₂dense := by
    classical
    -- Both `D₁` and `D₂` meet `range nat` in a member of `hyperfilter ℕ`.
    have htrace {D : Set UltrafilterDiscreteExtension} (hD : Dense D) :
        nat ⁻¹' D ∈ (hyperfilter ℕ : Filter ℕ) := by
      by_contra hnot
      have hcompl : nat ⁻¹' Dᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
        (Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) (nat ⁻¹' D)).resolve_left hnot
      let U : Set UltrafilterDiscreteExtension := nat '' (nat ⁻¹' Dᶜ)
      have hUo : IsOpen U := Or.inr (Filter.mem_of_superset hcompl fun n hn ↦ ⟨n, hn, rfl⟩)
      obtain ⟨m, hm⟩ := Filter.nonempty_of_mem hcompl
      obtain ⟨z, hzD, ⟨n, hnDc, rfl⟩⟩ := hD.exists_mem_open hUo ⟨nat m, m, hm, rfl⟩
      exact hnDc hzD
    let A : Set ℕ := nat ⁻¹' D₁ ∩ nat ⁻¹' D₂
    have hA : A ∈ (hyperfilter ℕ : Filter ℕ) := Filter.inter_mem (htrace hD₁dense) (htrace hD₂dense)
    have hAinf : A.Infinite := by
      intro hfin
      have hc : Aᶜ ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (by simpa using hfin))
      obtain ⟨n, hn1, hn2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hA hc)
      exact hn2 hn1
    -- Split `A` into two disjoint infinite sets `A₀ ⊔ A₁` via `Infinite.natEmbedding`.
    have : Infinite A := hAinf.to_subtype
    let f : ℕ → ℕ := fun k ↦ (Infinite.natEmbedding A k).val
    have hf_mem : ∀ k, f k ∈ A := fun k ↦ (Infinite.natEmbedding A k).property
    have hf_inj : Function.Injective f := fun i j h ↦
      (Infinite.natEmbedding A).injective (Subtype.ext h)
    let A₀ : Set ℕ := range (fun k ↦ f (2 * k))
    let A₁ : Set ℕ := range (fun k ↦ f (2 * k + 1))
    have hdisj : Disjoint A₀ A₁ := by
      rw [disjoint_left]
      rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
      have := hf_inj hj; omega
    have hA₀inf : A₀.Infinite :=
      infinite_range_of_injective (hf_inj.comp fun _ _ h ↦ by omega)
    have hA₁inf : A₁.Infinite :=
      infinite_range_of_injective (hf_inj.comp fun _ _ h ↦ by omega)
    have hsplit : ∃ B C : Set ℕ, B ⊆ A ∧ C ⊆ A ∧ Disjoint B C ∧
        B ∈ (hyperfilter ℕ : Filter ℕ) ∧ C.Infinite := by
      rcases Ultrafilter.mem_or_compl_mem (hyperfilter ℕ) A₀ with hA₀ | hA₀c
      · exact ⟨A₀, A₁, by rintro _ ⟨k, rfl⟩; exact hf_mem _,
          by rintro _ ⟨k, rfl⟩; exact hf_mem _, hdisj, hA₀, hA₁inf⟩
      · exact ⟨A \ A₀, A₀, sdiff_subset, by rintro _ ⟨k, rfl⟩; exact hf_mem _,
          disjoint_sdiff_self_left, Filter.inter_mem hA hA₀c, hA₀inf⟩
    obtain ⟨B, C, hBA, hCA, hBCdisj, hBmem, hCinf⟩ := hsplit
    let B' : Set UltrafilterDiscreteExtension := nat '' B
    have hB'D₁ : B' ⊆ D₁ := by rintro _ ⟨n, hnB, rfl⟩; exact (hBA hnB).1
    have hB'D₂ : B' ⊆ D₂ := by rintro _ ⟨n, hnB, rfl⟩; exact (hBA hnB).2
    -- Both `D₁ \ B'` and `D₂ \ B'` are countably infinite (each contains `nat '' C`).
    have hCD₁ : nat '' C ⊆ D₁ \ B' := by
      rintro _ ⟨n, hnC, rfl⟩
      refine ⟨(hCA hnC).1, ?_⟩
      rintro ⟨m, hmB, hmn⟩
      exact disjoint_left.mp hBCdisj (nat_injective hmn ▸ hmB) hnC
    have hCD₂ : nat '' C ⊆ D₂ \ B' := by
      rintro _ ⟨n, hnC, rfl⟩
      refine ⟨(hCA hnC).2, ?_⟩
      rintro ⟨m, hmB, hmn⟩
      exact disjoint_left.mp hBCdisj (nat_injective hmn ▸ hmB) hnC
    have h1_inf : (D₁ \ B').Infinite := (hCinf.image nat_injective.injOn).mono hCD₁
    have h2_inf : (D₂ \ B').Infinite := (hCinf.image nat_injective.injOn).mono hCD₂
    have h1_cnt : (D₁ \ B').Countable := hD₁cnt.mono sdiff_subset
    have h2_cnt : (D₂ \ B').Countable := hD₂cnt.mono sdiff_subset
    have h1_card : #(D₁ \ B' : Set _) = ℵ₀ := by
      have : Infinite (D₁ \ B' : Set _) := h1_inf.to_subtype
      exact le_antisymm (Cardinal.le_aleph0_iff_set_countable.mpr h1_cnt) (Cardinal.aleph0_le_mk _)
    have h2_card : #(D₂ \ B' : Set _) = ℵ₀ := by
      have : Infinite (D₂ \ B' : Set _) := h2_inf.to_subtype
      exact le_antisymm (Cardinal.le_aleph0_iff_set_countable.mpr h2_cnt) (Cardinal.aleph0_le_mk _)
    let e_mid : (D₁ \ B' : Set _) ≃ (D₂ \ B' : Set _) :=
      (Cardinal.eq.mp (h1_card.trans h2_card.symm)).some
    -- Both `D₁ᶜ` and `D₂ᶜ` have cardinality `#UltrafilterDiscreteExtension`.
    have hcard_compl {D : Set UltrafilterDiscreteExtension} (hDcnt : D.Countable) :
        #(Dᶜ : Set UltrafilterDiscreteExtension) = #UltrafilterDiscreteExtension := by
      have hX_unc : ℵ₀ < #UltrafilterDiscreteExtension := by
        have h1 : #OmegaOne ≤ #UltrafilterDiscreteExtension :=
          Cardinal.mk_le_of_injective ord_injective
        have h2 : ℵ₀ < #OmegaOne := by
          by_contra hle
          push Not at hle
          have : Countable OmegaOne := Cardinal.mk_le_aleph0_iff.mp hle
          obtain ⟨g, hg⟩ := exists_surjective_nat OmegaOne
          obtain ⟨a, -, ha⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ g
          obtain ⟨n, hn⟩ := hg a
          exact lt_irrefl a (hn ▸ ha n)
        exact h2.trans_le h1
      have hD_le : #D ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hDcnt
      have hsum : #D + #(Dᶜ : Set UltrafilterDiscreteExtension) =
          #UltrafilterDiscreteExtension := by
        rw [← Cardinal.mk_sum_compl D]
      have hDc_inf : ℵ₀ < #(Dᶜ : Set UltrafilterDiscreteExtension) := by
        by_contra hle
        push Not at hle
        have : #UltrafilterDiscreteExtension ≤ ℵ₀ := by
          rw [← hsum]
          exact (add_le_add hD_le hle).trans (by simp)
        exact hX_unc.not_ge this
      have hD_lt : #D < #(Dᶜ : Set UltrafilterDiscreteExtension) := hD_le.trans_lt hDc_inf
      rw [← hsum, Cardinal.add_eq_right hDc_inf.le hD_lt.le]
    let e_out : (D₁ᶜ : Set _) ≃ (D₂ᶜ : Set _) :=
      (Cardinal.eq.mp ((hcard_compl hD₁cnt).trans (hcard_compl hD₂cnt).symm)).some
    -- Assemble the global bijection `e : X ≃ X` fixing `B'` pointwise.
    let toFun (x : UltrafilterDiscreteExtension) : UltrafilterDiscreteExtension :=
      if hxB : x ∈ B' then x
      else if hx1 : x ∈ D₁ then (e_mid ⟨x, hx1, hxB⟩).val
      else (e_out ⟨x, hx1⟩).val
    let invFun (y : UltrafilterDiscreteExtension) : UltrafilterDiscreteExtension :=
      if hyB : y ∈ B' then y
      else if hy2 : y ∈ D₂ then (e_mid.symm ⟨y, hy2, hyB⟩).val
      else (e_out.symm ⟨y, hy2⟩).val
    have hleft : Function.LeftInverse invFun toFun := fun x ↦ by
      by_cases hxB : x ∈ B'
      · simp [toFun, invFun, hxB]
      · by_cases hx1 : x ∈ D₁
        · have hto : toFun x = (e_mid ⟨x, hx1, hxB⟩).val := by simp [toFun, hxB, hx1]
          have hprop := (e_mid ⟨x, hx1, hxB⟩).property
          rw [hto]
          simp only [invFun, hprop.2, ↓reduceDIte, hprop.1]
          exact congrArg Subtype.val (e_mid.symm_apply_apply ⟨x, hx1, hxB⟩)
        · have hto : toFun x = (e_out ⟨x, hx1⟩).val := by simp [toFun, hxB, hx1]
          have hprop : (e_out ⟨x, hx1⟩).val ∉ D₂ := (e_out ⟨x, hx1⟩).property
          have hnotB : (e_out ⟨x, hx1⟩).val ∉ B' := fun h ↦ hprop (hB'D₂ h)
          rw [hto]
          simp [invFun, hnotB, hprop]
    have hright : Function.RightInverse invFun toFun := fun y ↦ by
      by_cases hyB : y ∈ B'
      · simp [toFun, invFun, hyB]
      · by_cases hy2 : y ∈ D₂
        · have hinv : invFun y = (e_mid.symm ⟨y, hy2, hyB⟩).val := by simp [invFun, hyB, hy2]
          have hprop := (e_mid.symm ⟨y, hy2, hyB⟩).property
          rw [hinv]
          simp only [toFun, hprop.2, ↓reduceDIte, hprop.1]
          exact congrArg Subtype.val (e_mid.apply_symm_apply ⟨y, hy2, hyB⟩)
        · have hinv : invFun y = (e_out.symm ⟨y, hy2⟩).val := by simp [invFun, hyB, hy2]
          have hprop : (e_out.symm ⟨y, hy2⟩).val ∉ D₁ := (e_out.symm ⟨y, hy2⟩).property
          have hnotB : (e_out.symm ⟨y, hy2⟩).val ∉ B' := fun h ↦ hprop (hB'D₁ h)
          rw [hinv]
          simp [toFun, hnotB, hprop]
    let e : UltrafilterDiscreteExtension ≃ UltrafilterDiscreteExtension :=
      ⟨toFun, invFun, hleft, hright⟩
    have hfix : ∀ n ∈ B, e (nat n) = nat n := fun n hnB ↦ by
      have hmem : nat n ∈ B' := ⟨n, hnB, rfl⟩
      simp [e, toFun, hmem]
    refine ⟨homeomorphOfFixesHyperfilter e hBmem hfix, ?_⟩
    ext y
    constructor
    · rintro ⟨x, hxD₁, rfl⟩
      change toFun x ∈ D₂
      by_cases hxB : x ∈ B'
      · simp only [toFun, hxB, ↓reduceDIte]; exact hB'D₂ hxB
      · simp only [toFun, hxB, hxD₁, ↓reduceDIte]; exact (e_mid ⟨x, hxD₁, hxB⟩).property.1
    · intro hyD₂
      refine ⟨e.symm y, ?_, e.apply_symm_apply y⟩
      change invFun y ∈ D₁
      by_cases hyB : y ∈ B'
      · simp only [invFun, hyB, ↓reduceDIte]; exact hB'D₁ hyB
      · simp only [invFun, hyB, hyD₂, ↓reduceDIte]; exact (e_mid.symm ⟨y, hyD₂, hyB⟩).property.1

end UltrafilterDiscreteExtension

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.UltrafilterLayers
section _Consolidated_003

/-!
# A core-compact space with countably many layers of ultrafilters

The space `TopologyByExample.UltrafilterLayers X`.

Let `X` be a core-compact space. Put next to `X` countably many disjoint layers, each a copy of
the compact space `βX = Ultrafilter X` of ultrafilters on the set `X`, and write `[A]` for the
clopen set of ultrafilters containing `A`. The space `Z` is generated by

* the sets `B(U, m) = U ∪ ⋃_{n ≥ m} [U]_n` for `U` open in `X`, and
* the open sets of each single layer.

These generators are closed under finite intersections, `X` is a closed subspace of `Z` with its
own topology, and the layers are clopen with clopen bases.

* Each `B(U, m)` is regular open: a point of a layer outside `B(U, m)` has a clopen neighbourhood
  missing it, and a point `x ∈ X \ U` cannot be interior to its closure, because each of its
  neighbourhoods contains the principal ultrafilter of `x` in a high layer, which lies outside the
  closure. With the clopen layer sets this gives a base of regular open sets.
* `Z` is core-compact: in a layer, the clopen sets `[A]_n` are compact; at a point of `X`, if `V`
  is way below `U` in `X` then `B(V, m)` is way below `B(U, m)`. Given an open cover of `B(U, m)`,
  basic sets `B(W, k)` inside its members cover `U`; finitely many of the `W` cover `V`, so
  their patches cover `[V]_n` for every `n` beyond the largest `k`, and the finitely many
  remaining compact patches `[V]_n` are covered by finitely many members.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- `X` together with countably many layers of ultrafilters on `X`. -/
def UltrafilterLayers (X : Type) : Type := X ⊕ (ℕ × Ultrafilter X)

namespace UltrafilterLayers

variable {X : Type}

/-- A point of `X` in `UltrafilterLayers X`. -/
def inl' (a : X) : UltrafilterLayers X := Sum.inl a

/-- The point `u` of the `n`-th layer. -/
def inr' (n : ℕ) (u : Ultrafilter X) : UltrafilterLayers X := Sum.inr (n, u)

/-- The basic set `B(U, m) = U ∪ ⋃_{n ≥ m} [U]_n`. -/
def B (U : Set X) (m : ℕ) : Set (UltrafilterLayers X) :=
  {z | Sum.elim (fun a ↦ a ∈ U) (fun p ↦ m ≤ p.1 ∧ U ∈ p.2) z}

/-- The set `O` in the `n`-th layer. -/
def L (n : ℕ) (O : Set (Ultrafilter X)) : Set (UltrafilterLayers X) :=
  {z | Sum.elim (fun _ ↦ False) (fun p ↦ p.1 = n ∧ p.2 ∈ O) z}

/-- Case analysis on points of `UltrafilterLayers X`. -/
theorem cases (z : UltrafilterLayers X) : (∃ a, z = inl' a) ∨ ∃ n u, z = inr' n u := by
  rcases z with a | ⟨n, u⟩
  · exact Or.inl ⟨a, rfl⟩
  · exact Or.inr ⟨n, u, rfl⟩

/-- Membership of points of `X` in `B(U, m)`. -/
theorem mem_B_inl {U : Set X} {m : ℕ} {a : X} : inl' a ∈ B U m ↔ a ∈ U := Iff.rfl

/-- Membership of layer points in `B(U, m)`. -/
theorem mem_B_inr {U : Set X} {m n : ℕ} {u : Ultrafilter X} :
    inr' n u ∈ B U m ↔ m ≤ n ∧ U ∈ u := Iff.rfl

/-- Points of `X` lie in no layer set. -/
theorem notMem_L_inl {n : ℕ} {O : Set (Ultrafilter X)} {a : X} : inl' a ∉ L n O := id

/-- Membership of layer points in layer sets. -/
theorem mem_L_inr {n n' : ℕ} {O : Set (Ultrafilter X)} {u : Ultrafilter X} :
    inr' n' u ∈ L n O ↔ n' = n ∧ u ∈ O := Iff.rfl

/-- `B(X, 0)` is the whole space. -/
theorem B_univ : B (univ : Set X) 0 = univ := by
  ext z
  rcases cases z with ⟨a, rfl⟩ | ⟨n, u, rfl⟩
  · exact ⟨fun _ ↦ mem_univ _, fun _ ↦ mem_univ a⟩
  · exact ⟨fun _ ↦ mem_univ _, fun _ ↦ ⟨Nat.zero_le n, univ_mem⟩⟩

/-- A conditional open set of ultrafilters is open. -/
theorem isOpen_setOf_and (p : Prop) {O : Set (Ultrafilter X)} (hO : IsOpen O) :
    IsOpen {u | p ∧ u ∈ O} := by
  by_cases hp : p <;> simp [hp, hO]

variable [TopologicalSpace X]

variable (X) in
/-- The generating sets. -/
def gens : Set (Set (UltrafilterLayers X)) :=
  {S | ∃ U m, IsOpen U ∧ S = B U m} ∪ {S | ∃ n O, IsOpen O ∧ S = L n O}

/-- The topology of `UltrafilterLayers X`. -/
instance instTop : TopologicalSpace (UltrafilterLayers X) := generateFrom (gens X)

/-- `B(U, m)` is open. -/
theorem isOpen_B {U : Set X} (hU : IsOpen U) (m : ℕ) : IsOpen (B U m) :=
  isOpen_generateFrom_of_mem (Or.inl ⟨U, m, hU, rfl⟩)

/-- Open sets of a layer are open. -/
theorem isOpen_L (n : ℕ) {O : Set (Ultrafilter X)} (hO : IsOpen O) : IsOpen (L n O) :=
  isOpen_generateFrom_of_mem (Or.inr ⟨n, O, hO, rfl⟩)

/-- The generating sets are closed under finite intersections. -/
theorem inter_mem {s t : Set (UltrafilterLayers X)} (hs : s ∈ gens X) (ht : t ∈ gens X) :
    s ∩ t ∈ gens X := by
  have hBL : ∀ (U : Set X) (m n : ℕ) (O : Set (Ultrafilter X)), IsOpen U → IsOpen O →
      B U m ∩ L n O ∈ gens X := by
    intro U m n O _ hO
    refine Or.inr ⟨n, {u | m ≤ n ∧ u ∈ O ∩ {v | U ∈ v}}, isOpen_setOf_and _
      (hO.inter (ultrafilter_isOpen_basic U)), ?_⟩
    ext z
    rcases cases z with ⟨a, rfl⟩ | ⟨n', u, rfl⟩
    · exact ⟨fun h ↦ h.2, fun h ↦ h.elim⟩
    · simp only [mem_inter_iff, mem_B_inr, mem_L_inr, mem_ofPred_eq]
      constructor
      · rintro ⟨⟨hm, hU⟩, rfl, hO⟩; exact ⟨rfl, hm, hO, hU⟩
      · rintro ⟨rfl, hm, hO, hU⟩; exact ⟨⟨hm, hU⟩, rfl, hO⟩
  rcases hs with ⟨U, m, hU, rfl⟩ | ⟨n, O, hO, rfl⟩ <;>
    rcases ht with ⟨U', m', hU', rfl⟩ | ⟨n', O', hO', rfl⟩
  · refine Or.inl ⟨U ∩ U', max m m', hU.inter hU', ?_⟩
    ext z
    rcases cases z with ⟨a, rfl⟩ | ⟨n, u, rfl⟩
    · rfl
    · simp only [mem_inter_iff, mem_B_inr, max_le_iff]
      constructor
      · rintro ⟨⟨h1, h2⟩, h3, h4⟩
        exact ⟨⟨h1, h3⟩, Filter.inter_mem h2 h4⟩
      · rintro ⟨⟨h1, h3⟩, h⟩
        exact ⟨⟨h1, mem_of_superset h inter_subset_left⟩, h3, mem_of_superset h inter_subset_right⟩
  · exact hBL U m n' O' hU hO'
  · rw [inter_comm]; exact hBL U' m' n O hU' hO
  · refine Or.inr ⟨n, {u | n' = n ∧ u ∈ O ∩ O'}, isOpen_setOf_and _ (hO.inter hO'), ?_⟩
    ext z
    rcases cases z with ⟨a, rfl⟩ | ⟨k, u, rfl⟩
    · exact ⟨fun h ↦ h.1.elim, fun h ↦ h.elim⟩
    · simp only [mem_inter_iff, mem_L_inr, mem_ofPred_eq]
      constructor
      · rintro ⟨⟨rfl, h1⟩, h2, h3⟩; exact ⟨rfl, h2.symm, h1, h3⟩
      · rintro ⟨rfl, h2, h1, h3⟩; exact ⟨⟨rfl, h1⟩, h2.symm, h3⟩

/-- Every open set contains a generating set around each of its points. -/
theorem exists_gen {O : Set (UltrafilterLayers X)} (hO : IsOpen O) {z : UltrafilterLayers X}
    (hz : z ∈ O) :
    ∃ g ∈ gens X, z ∈ g ∧ g ⊆ O := by
  obtain ⟨g, hg, hzg, hgO⟩ :=
    (isTopologicalBasis_of_subbasis_of_inter (t := instTop) rfl fun _ hs _ ht ↦ inter_mem hs ht
      ).exists_subset_of_mem_open hz hO
  rcases hg with rfl | hg
  · exact ⟨B univ 0, Or.inl ⟨univ, 0, isOpen_univ, rfl⟩, B_univ ▸ hzg, B_univ ▸ hgO⟩
  · exact ⟨g, hg, hzg, hgO⟩

/-- Each layer embeds continuously. -/
theorem continuous_inr' (n : ℕ) : Continuous (inr' (X := X) n) := by
  refine continuous_generateFrom_iff.mpr fun g hg ↦ ?_
  rcases hg with ⟨U, m, -, rfl⟩ | ⟨n', O, hO, rfl⟩
  · exact isOpen_setOf_and (m ≤ n) (ultrafilter_isOpen_basic U)
  · exact isOpen_setOf_and (n = n') hO

/-- `X` is a closed subspace of `UltrafilterLayers X`. -/
theorem isClosedEmbedding_inl' : IsClosedEmbedding (inl' (X := X)) := by
  have hcont : Continuous (inl' (X := X)) := by
    refine continuous_generateFrom_iff.mpr fun g hg ↦ ?_
    rcases hg with ⟨U, m, hU, rfl⟩ | ⟨n, O, -, rfl⟩
    · exact hU
    · have : inl' ⁻¹' L n O = ∅ := eq_empty_of_forall_notMem fun a ha ↦
        notMem_L_inl (n := n) (O := O) (a := a) ha
      rw [this]
      exact isOpen_empty
  have hind : IsInducing (inl' (X := X)) := by
    refine ⟨le_antisymm (continuous_iff_le_induced.mp hcont) ?_⟩
    intro U hU
    exact isOpen_induced_iff.mpr ⟨B U 0, isOpen_B hU 0, rfl⟩
  refine ⟨⟨hind, ?_⟩, ?_⟩
  · intro a b h
    exact Sum.inl_injective h
  have : (range (inl' (X := X)))ᶜ = ⋃ n, L n univ := by
    ext z
    rcases cases z with ⟨a, rfl⟩ | ⟨n, u, rfl⟩
    · simp only [mem_compl_iff, mem_range_self, not_true_eq_false, false_iff]
      exact fun h ↦ (mem_iUnion.mp h).elim fun _ h ↦ notMem_L_inl h
    · simp only [mem_compl_iff, mem_iUnion]
      refine ⟨fun _ ↦ ⟨n, rfl, mem_univ _⟩, fun _ ⟨a, ha⟩ ↦ ?_⟩
      exact Sum.inl_ne_inr ha
  rw [← isOpen_compl_iff, this]
  exact isOpen_iUnion fun n ↦ isOpen_L n isOpen_univ

/-- A layer point outside `B(U, m)` is outside its closure. -/
theorem inr'_notMem_closure_B {U : Set X} {m n : ℕ} {u : Ultrafilter X}
    (h : ¬(m ≤ n ∧ U ∈ u)) : inr' n u ∉ closure (B U m) := by
  rw [mem_closure_iff]
  push Not
  refine ⟨L n {v | ¬(m ≤ n ∧ U ∈ v)}, isOpen_L n ?_, mem_L_inr.mpr ⟨rfl, h⟩, ?_⟩
  · by_cases hm : m ≤ n
    · have : {v : Ultrafilter X | ¬(m ≤ n ∧ U ∈ v)} = {v | U ∈ v}ᶜ := by ext v; simp [hm]
      rw [this]
      exact (ultrafilter_isClosed_basic U).isOpen_compl
    · have : {v : Ultrafilter X | ¬(m ≤ n ∧ U ∈ v)} = univ := by ext v; simp [hm]
      rw [this]
      exact isOpen_univ
  · refine eq_empty_of_forall_notMem fun z ⟨hzL, hzB⟩ ↦ ?_
    rcases cases z with ⟨a, rfl⟩ | ⟨n', v, rfl⟩
    · exact notMem_L_inl hzL
    · obtain ⟨rfl, hv⟩ := mem_L_inr.mp hzL
      exact hv (mem_B_inr.mp hzB)

/-- `B(U, m)` is regular open. -/
theorem interior_closure_B {U : Set X} (hU : IsOpen U) (m : ℕ) :
    interior (closure (B U m)) = B U m := by
  refine subset_antisymm (fun z hz ↦ ?_) (interior_maximal subset_closure (isOpen_B hU m))
  rcases cases z with ⟨a, rfl⟩ | ⟨n, u, rfl⟩
  · by_contra ha
    obtain ⟨g, hg, hzg, hgO⟩ := exists_gen isOpen_interior hz
    rcases hg with ⟨W, k, -, rfl⟩ | ⟨n, O, -, rfl⟩
    · have hw : inr' (max k m) (pure a) ∈ B W k :=
        mem_B_inr.mpr ⟨le_max_left _ _, Ultrafilter.mem_pure.mpr hzg⟩
      refine inr'_notMem_closure_B (fun h ↦ ha ?_) (interior_subset (hgO hw))
      exact Ultrafilter.mem_pure.mp h.2
    · exact notMem_L_inl hzg
  · by_contra h
    exact inr'_notMem_closure_B h (interior_subset hz)

/-- The set `[A]` in the `n`-th layer is closed. -/
theorem isClosed_L (n : ℕ) (A : Set X) : IsClosed (L n {u : Ultrafilter X | A ∈ u}) := by
  refine closure_subset_iff_isClosed.mp fun z hz ↦ ?_
  rw [mem_closure_iff] at hz
  rcases cases z with ⟨a, rfl⟩ | ⟨n', u, rfl⟩
  · obtain ⟨w, hwB, hwL⟩ := hz _ (isOpen_B isOpen_univ (n + 1)) (mem_B_inl.mpr (mem_univ a))
    rcases cases w with ⟨b, rfl⟩ | ⟨k, v, rfl⟩
    · exact (notMem_L_inl hwL).elim
    · have h1 := (mem_B_inr.mp hwB).1
      have h2 := (mem_L_inr.mp hwL).1
      omega
  · by_cases hn : n' = n
    · subst hn
      by_contra hA
      have hA' : u ∈ {v : Ultrafilter X | A ∈ v}ᶜ := fun h ↦ hA (mem_L_inr.mpr ⟨rfl, h⟩)
      obtain ⟨w, hwO, hwL⟩ := hz _ (isOpen_L n' (ultrafilter_isClosed_basic A).isOpen_compl)
        (mem_L_inr.mpr ⟨rfl, hA'⟩)
      rcases cases w with ⟨b, rfl⟩ | ⟨k, v, rfl⟩
      · exact notMem_L_inl hwL
      · exact (mem_L_inr.mp hwO).2 (mem_L_inr.mp hwL).2
    · obtain ⟨w, hwO, hwL⟩ := hz _ (isOpen_L n' isOpen_univ) (mem_L_inr.mpr ⟨rfl, mem_univ _⟩)
      rcases cases w with ⟨b, rfl⟩ | ⟨k, v, rfl⟩
      · exact (notMem_L_inl hwL).elim
      · exact (hn ((mem_L_inr.mp hwO).1.symm.trans (mem_L_inr.mp hwL).1)).elim

/-- The set `[A]` in the `n`-th layer is compact. -/
theorem isCompact_L (n : ℕ) (A : Set X) : IsCompact (L n {u : Ultrafilter X | A ∈ u}) := by
  have : L n {u : Ultrafilter X | A ∈ u} = inr' n '' {u | A ∈ u} := by
    ext z
    rcases cases z with ⟨a, rfl⟩ | ⟨k, u, rfl⟩
    · exact ⟨fun h ↦ (notMem_L_inl h).elim, fun ⟨_, _, h⟩ ↦ (Sum.inr_ne_inl h).elim⟩
    · constructor
      · rintro ⟨rfl, hu⟩; exact ⟨u, hu, rfl⟩
      · rintro ⟨v, hv, hvu⟩
        obtain ⟨rfl, rfl⟩ := Prod.ext_iff.mp (Sum.inr_injective hvu)
        exact ⟨rfl, hv⟩
  rw [this]
  exact (ultrafilter_isClosed_basic A).isCompact.image (continuous_inr' n)

/-- A layer point of an open set lies in a compact clopen set `[A]_n` inside it. -/
theorem exists_L_of_inr' {O : Set (UltrafilterLayers X)} (hO : IsOpen O) {n : ℕ} {u : Ultrafilter X}
    (hz : inr' n u ∈ O) : ∃ A : Set X, inr' n u ∈ L n {v : Ultrafilter X | A ∈ v} ∧
      L n {v : Ultrafilter X | A ∈ v} ⊆ O := by
  obtain ⟨g, hg, hzg, hgO⟩ := exists_gen hO hz
  rcases hg with ⟨U, m, -, rfl⟩ | ⟨n', O', hO', rfl⟩
  · refine ⟨U, mem_L_inr.mpr ⟨rfl, (mem_B_inr.mp hzg).2⟩, fun w hw ↦ hgO ?_⟩
    rcases cases w with ⟨b, rfl⟩ | ⟨k, v, rfl⟩
    · exact (notMem_L_inl hw).elim
    · obtain ⟨rfl, hv⟩ := mem_L_inr.mp hw
      exact mem_B_inr.mpr ⟨(mem_B_inr.mp hzg).1, hv⟩
  · obtain ⟨rfl, hu⟩ := mem_L_inr.mp hzg
    obtain ⟨t, ⟨A, rfl⟩, hut, htO⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hu hO'
    refine ⟨A, mem_L_inr.mpr ⟨rfl, hut⟩, fun w hw ↦ hgO ?_⟩
    rcases cases w with ⟨b, rfl⟩ | ⟨k, v, rfl⟩
    · exact (notMem_L_inl hw).elim
    · obtain ⟨rfl, hv⟩ := mem_L_inr.mp hw
      exact mem_L_inr.mpr ⟨rfl, htO hv⟩

/-- `UltrafilterLayers X` is semiregular. -/
theorem semiregularSpace : SemiregularSpace (UltrafilterLayers X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun z O hz hO ↦ ?_⟩
  · rw [← show interior (closure s) = s from hs]
    exact isOpen_interior
  rcases cases z with ⟨a, rfl⟩ | ⟨n, u, rfl⟩
  · obtain ⟨g, hg, hzg, hgO⟩ := exists_gen hO hz
    rcases hg with ⟨U, m, hU, rfl⟩ | ⟨n, O', -, rfl⟩
    · exact ⟨B U m, interior_closure_B hU m, hzg, hgO⟩
    · exact (notMem_L_inl hzg).elim
  · obtain ⟨A, hzA, hAO⟩ := exists_L_of_inr' hO hz
    refine ⟨_, ?_, hzA, hAO⟩
    change interior (closure _) = _
    rw [(isClosed_L n A).closure_eq]
    exact (isOpen_L n (ultrafilter_isOpen_basic A)).interior_eq

/-- A compact set inside an open set is way below it. -/
theorem wayBelowOpen_of_isCompact {V O : Set (UltrafilterLayers X)} (hV : IsCompact V)
    (hVO : V ⊆ O) :
    WayBelowOpen V O := by
  refine ⟨hVO, fun 𝒰 h𝒰 hO𝒰 ↦ ?_⟩
  obtain ⟨ℱ, hℱ, hfin, hcov⟩ := hV.elim_finite_subcover_image (b := 𝒰) (c := id)
    (fun W hW ↦ h𝒰 W hW) fun x hx ↦ by
      obtain ⟨W, hW, hxW⟩ := mem_sUnion.mp (hO𝒰 (hVO hx))
      exact mem_biUnion hW hxW
  refine ⟨ℱ, hℱ, hfin, fun x hx ↦ ?_⟩
  obtain ⟨W, hW, hxW⟩ := mem_iUnion₂.mp (hcov hx)
  exact mem_sUnion.mpr ⟨W, hW, hxW⟩

/-- `UltrafilterLayers X` is core-compact when `X` is. -/
theorem coreCompactSpace [CoreCompactSpace X] : CoreCompactSpace (UltrafilterLayers X) := by
  refine ⟨fun O hO z hz ↦ ?_⟩
  rcases cases z with ⟨a, rfl⟩ | ⟨n, u, rfl⟩
  swap
  · obtain ⟨A, hzA, hAO⟩ := exists_L_of_inr' hO hz
    exact ⟨_, isOpen_L n (ultrafilter_isOpen_basic A), hzA,
      wayBelowOpen_of_isCompact (isCompact_L n A) hAO⟩
  obtain ⟨g, hg, hzg, hgO⟩ := exists_gen hO hz
  rcases hg with ⟨U, m, hU, rfl⟩ | ⟨n, O', -, rfl⟩
  swap
  · exact (notMem_L_inl hzg).elim
  obtain ⟨V, hVo, haV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U hU a hzg
  refine ⟨B V m, isOpen_B hVo m, haV, WayBelowOpen.mono subset_rfl ?_ hgO⟩
  have hBsub : B V m ⊆ B U m := by
    intro w hw
    rcases cases w with ⟨b, rfl⟩ | ⟨k, v, rfl⟩
    · exact hVU.1 hw
    · exact mem_B_inr.mpr ⟨(mem_B_inr.mp hw).1, mem_of_superset (mem_B_inr.mp hw).2 hVU.1⟩
  refine ⟨hBsub, fun 𝒰 h𝒰 hcov ↦ ?_⟩
  -- basic sets `B(W, k)` inside members of the cover, around the points of `U`
  have hpt : ∀ b : U, ∃ W : Set X, IsOpen W ∧ (b : X) ∈ W ∧ ∃ k : ℕ, ∃ C ∈ 𝒰, B W k ⊆ C := by
    intro b
    obtain ⟨C, hC𝒰, hbC⟩ := mem_sUnion.mp (hcov (mem_B_inl.mpr b.property))
    obtain ⟨g, hg, hbg, hgC⟩ := exists_gen (h𝒰 C hC𝒰) hbC
    rcases hg with ⟨W, k, hW, rfl⟩ | ⟨n, O', -, rfl⟩
    · exact ⟨W, hW, hbg, k, C, hC𝒰, hgC⟩
    · exact (notMem_L_inl hbg).elim
  choose W hW hbW k C hC hWC using hpt
  obtain ⟨ℱ, hℱ, hℱfin, hVℱ⟩ := hVU.2 (range W) (by rintro _ ⟨b, rfl⟩; exact hW b)
    (fun x hx ↦ mem_sUnion.mpr ⟨W ⟨x, hx⟩, mem_range_self _, hbW ⟨x, hx⟩⟩)
  have : Finite ℱ := hℱfin.to_subtype
  choose g hg using fun f : ℱ ↦ hℱ f.property
  set Fa : Set U := range g with hFa
  have hFafin : Fa.Finite := finite_range g
  have hVFa : V ⊆ ⋃ b ∈ Fa, W b := by
    intro x hx
    obtain ⟨f, hfℱ, hxf⟩ := mem_sUnion.mp (hVℱ hx)
    exact mem_biUnion (mem_range_self ⟨f, hfℱ⟩) (hg ⟨f, hfℱ⟩ ▸ hxf)
  set K : ℕ := hFafin.toFinset.sup k ⊔ m with hK
  -- finitely many members cover each of the finitely many remaining patches
  have hlayer : ∀ n : ℕ, ∃ 𝒢 ⊆ 𝒰, 𝒢.Finite ∧
      (m ≤ n → L n {v : Ultrafilter X | V ∈ v} ⊆ ⋃₀ 𝒢) := by
    intro n
    by_cases hmn : m ≤ n
    · have hsub : L n {v : Ultrafilter X | V ∈ v} ⊆ B U m := fun w hw ↦ by
        rcases cases w with ⟨b, rfl⟩ | ⟨j, v, rfl⟩
        · exact (notMem_L_inl hw).elim
        · obtain ⟨rfl, hv⟩ := mem_L_inr.mp hw
          exact hBsub (mem_B_inr.mpr ⟨hmn, hv⟩)
      obtain ⟨-, h⟩ := wayBelowOpen_of_isCompact (isCompact_L n V) hsub
      obtain ⟨𝒢, h𝒢, hfin, hc⟩ := h 𝒰 h𝒰 hcov
      exact ⟨𝒢, h𝒢, hfin, fun _ ↦ hc⟩
    · exact ⟨∅, empty_subset _, finite_empty, fun h ↦ (hmn h).elim⟩
  choose 𝒢 h𝒢 h𝒢fin h𝒢cov using hlayer
  refine ⟨C '' Fa ∪ ⋃ n ∈ Finset.range K, 𝒢 n, ?_, ?_, ?_⟩
  · refine union_subset (by rintro _ ⟨b, -, rfl⟩; exact hC b) ?_
    exact iUnion₂_subset fun n _ ↦ h𝒢 n
  · exact (hFafin.image C).union ((Finset.range K).finite_toSet.biUnion fun n _ ↦ h𝒢fin n)
  · intro w hw
    rcases cases w with ⟨x, rfl⟩ | ⟨n, v, rfl⟩
    · obtain ⟨b, hbFa, hxb⟩ := mem_iUnion₂.mp (hVFa hw)
      exact mem_sUnion.mpr ⟨C b, Or.inl ⟨b, hbFa, rfl⟩, hWC b (mem_B_inl.mpr hxb)⟩
    · obtain ⟨hmn, hVv⟩ := mem_B_inr.mp hw
      by_cases hnK : n < K
      · obtain ⟨G, hG, hwG⟩ := mem_sUnion.mp (h𝒢cov n hmn (mem_L_inr.mpr ⟨rfl, hVv⟩))
        exact mem_sUnion.mpr ⟨G, Or.inr (mem_biUnion (Finset.mem_coe.mpr
          (Finset.mem_range.mpr hnK)) hG), hwG⟩
      · have hU' : (⋃ b ∈ Fa, W b) ∈ v := mem_of_superset hVv hVFa
        obtain ⟨b, hbFa, hbv⟩ := (Ultrafilter.finite_biUnion_mem_iff hFafin).mp hU'
        have hkb : k b ≤ K :=
          (Finset.le_sup (f := k) (hFafin.mem_toFinset.mpr hbFa)).trans le_sup_left
        exact mem_sUnion.mpr ⟨C b, Or.inl ⟨b, hbFa, rfl⟩,
          hWC b (mem_B_inr.mpr ⟨hkb.trans (not_lt.mp hnK), hbv⟩)⟩

/-- `UltrafilterLayers X` is not locally compact when `X` is not. -/
theorem not_locallyCompactSpace (hX : ¬LocallyCompactSpace X) :
    ¬LocallyCompactSpace (UltrafilterLayers X) := fun _ ↦
  hX isClosedEmbedding_inl'.locallyCompactSpace

end UltrafilterLayers

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.WilanskyUltrafilterSpace
section _Consolidated_004

/-!
# Unique sequential limits can fail after one-point compactification

Add a cofinite limit point to the discrete natural numbers and countably many points for
each free ultrafilter. A neighbourhood of an added point can omit all other added points.
A sequence cannot converge along a free ultrafilter on the naturals. Nevertheless, a
closed set containing infinitely many naturals contains every copy of some free ultrafilter.
Consequently a closed compact set meets the naturals only finitely. In the one-point
compactification the sequence of natural numbers acquires a second limit.

This negative answer is recorded in F. Ayatollah Zadeh Shirazi, M. Miralaei and
F. Zeinal Zadeh Farhadi, *Study of a Forwarding Chain in the Category of Topological Spaces
between T₀ and T₂ with respect to One Point Compactification Operator* (2014), sixth row,
case (ii), which credits A. Wilansky (1967), Example 5. We give a direct construction.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
public section

namespace TopologyByExample.Spaces.WilanskyUltrafilterSpace

open Set Filter Topology Function
open scoped _root_.OnePoint

/-- Free ultrafilters on `ℕ`. -/
public abbrev Free := {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite}
/-- Labels for the non-isolated points of Wilansky's ultrafilter space. -/
public abbrev Label := Option (Free × ℕ)
/-- Wilansky's US space whose one-point compactification fails unique sequential limits. -/
public abbrev Space := ℕ ⊕ Label
/-- Natural-number point in Wilansky space. -/
@[expose] public def nat : ℕ → Space := Sum.inl
/-- Limit point in Wilansky space. -/
@[expose] public def tip : Label → Space := Sum.inr
/-- Trace filter on `ℕ` associated to each limit point. -/
@[expose] public def traceFilter : Label → Filter ℕ
  | none => cofinite
  | some (u, _) => u.val

public instance : TopologicalSpace Space where
  IsOpen V := ∀ b, tip b ∈ V → nat ⁻¹' V ∈ traceFilter b
  isOpen_univ := fun _ _ ↦ univ_mem
  isOpen_inter _ _ hV hW b h := inter_mem (hV b h.1) (hW b h.2)
  isOpen_sUnion Vs h b hb := by
    obtain ⟨V, hV, ht⟩ := hb
    exact mem_of_superset (h V hV b ht) (preimage_mono (subset_sUnion_of_mem hV))

private def window (b : Label) (S : Set ℕ) : Set Space := insert (tip b) (nat '' S)

private theorem tip_window {b c : Label} {S : Set ℕ} : tip c ∈ window b S ↔ c = b := by
  change (Sum.inr c = (Sum.inr b : ℕ ⊕ Label) ∨ ∃ n ∈ S, Sum.inl n = Sum.inr c) ↔ _
  simp

private theorem nat_window {b : Label} {S : Set ℕ} {n : ℕ} : nat n ∈ window b S ↔ n ∈ S := by
  change ((Sum.inl n : ℕ ⊕ Label) = Sum.inr b ∨ ∃ k ∈ S, Sum.inl k = Sum.inl n) ↔ _
  simp

private theorem open_window (b : Label) {S : Set ℕ} (hS : S ∈ traceFilter b) :
    IsOpen (window b S) := by
  intro c hc
  obtain rfl := tip_window.mp hc
  simpa only [show nat ⁻¹' window c S = S from Set.ext fun _ ↦ nat_window] using hS

private theorem no_sequence (u : Free) (f : ℕ → ℕ) : ¬ Tendsto f atTop u.val := by
  intro h
  by_cases hr : (range f).Finite
  · have he := h (u.property (hr.compl_mem_cofinite))
    obtain ⟨n, hn⟩ := eventually_atTop.1 he
    exact hn n le_rfl (mem_range_self n)
  · obtain ⟨B, hB, hinf, hu⟩ := exists_infinite_subset_notMem hr u.val
    obtain ⟨n, hn⟩ := eventually_atTop.1 (h (Ultrafilter.compl_mem_iff_notMem.mpr hu))
    apply hinf
    refine ((finite_lt_nat n).image f).subset ?_
    intro y hy
    obtain ⟨k, rfl⟩ := hB hy
    exact ⟨k, lt_of_not_ge (fun hk ↦ hn k hk hy), rfl⟩

/-- Wilansky's ultrafilter space has unique sequential limits. -/
public theorem unique : UniqueSequentialLimitsSpace Space := by
  refine ⟨fun {v a b} ha hb ↦ ?_⟩
  classical
  have singleton_open (n : ℕ) : IsOpen ({nat n} : Set Space) := by
    intro l hl
    exact False.elim (Sum.inr_ne_inl (mem_singleton_iff.mp hl))
  have singleton_closed (n : ℕ) : IsClosed ({nat n} : Set Space) := by
    apply isOpen_compl_iff.mp
    intro l _
    have hc : ({n}ᶜ : Set ℕ) ∈ cofinite := (finite_singleton n).compl_mem_cofinite
    have hle : traceFilter l ≤ cofinite := by cases l with
      | none => exact le_rfl
      | some p => exact p.1.property
    apply hle
    convert hc using 1
    ext i
    change ((Sum.inl i : ℕ ⊕ Label) ≠ Sum.inl n) ↔ i ≠ n
    simp
  have nat_limit (n : ℕ) {b : Space} (hn : Tendsto v atTop (𝓝 (nat n)))
      (h : Tendsto v atTop (𝓝 b)) : nat n = b := by
    by_contra hne
    have ha' : ∀ᶠ k in atTop, v k ∈ {nat n} := hn ((singleton_open n).mem_nhds (mem_singleton _))
    have hb' : ∀ᶠ k in atTop, v k ∉ {nat n} := h ((singleton_closed n).isOpen_compl.mem_nhds
      (show b ∉ {nat n} from fun he ↦ hne (mem_singleton_iff.mp he).symm))
    obtain ⟨k, hk, hk'⟩ := (ha'.and hb').exists
    exact hk' hk
  cases a with
  | inl n => exact nat_limit n ha hb
  | inr a =>
    cases b with
    | inl n => exact (nat_limit n hb ha).symm
    | inr b =>
      by_contra hne
      have hab : a ≠ b := fun h ↦ hne (congrArg tip h)
      have w (l : Label) (h : Tendsto v atTop (𝓝 (tip l))) :
          ∀ᶠ n in atTop, v n ∈ window l univ :=
        h ((open_window l univ_mem).mem_nhds (tip_window.mpr rfl))
      let f : ℕ → ℕ := fun n ↦ Sum.elim id (fun _ ↦ 0) (v n)
      have hnat : ∀ᶠ n in atTop, v n = nat (f n) := by
        filter_upwards [w a ha, w b hb] with n hn hm
        cases e : v n with
        | inl i => change Sum.inl i = Sum.inl (f n); congr 1; simp [f, e]
        | inr l =>
          rw [e] at hn hm
          exact False.elim (hab ((tip_window.mp hn).symm.trans (tip_window.mp hm)))
      have ht (l : Label) (h : Tendsto v atTop (𝓝 (tip l))) : Tendsto f atTop (traceFilter l) := by
        intro S hS
        change ∀ᶠ k in atTop, f k ∈ S
        have hh : ∀ᶠ k in atTop, v k ∈ window l S :=
          h ((open_window l hS).mem_nhds (tip_window.mpr rfl))
        filter_upwards [hnat, hh] with n hn hm
        exact nat_window.mp (hn ▸ hm)
      cases a with
      | some p => exact no_sequence p.1 f (ht _ ha)
      | none =>
        cases b with
        | none => exact hab rfl
        | some p => exact no_sequence p.1 f (ht _ hb)

theorem finite_trace {K : Set Space} (hc : IsClosed K) (hk : IsCompact K) :
    (nat ⁻¹' K).Finite := by
  classical
  by_contra h
  let A := nat ⁻¹' K
  have hz : NeBot (cofinite ⊓ 𝓟 A) :=
    frequently_mem_iff_neBot.mp (Set.Infinite.frequently_cofinite h)
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (cofinite ⊓ 𝓟 A)
  let F : Free := ⟨u, hu.trans inf_le_left⟩
  have huA : A ∈ u := le_principal_iff.mp (hu.trans inf_le_right)
  have hK (n : ℕ) : tip (some (F, n)) ∈ K := by
    by_contra hn
    exact (Ultrafilter.compl_mem_iff_notMem.mp (hc.isOpen_compl (some (F, n)) hn)) huA
  have hcov : K ⊆ ⋃ l : Label, window l univ := by
    rintro (n | l) _
    · exact mem_iUnion.mpr ⟨none, nat_window.mpr trivial⟩
    · exact mem_iUnion.mpr ⟨l, tip_window.mpr rfl⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ (fun l ↦ open_window l univ_mem) hcov
  have hf : (range (fun n : ℕ ↦ some (F, n))).Finite := s.finite_toSet.subset (by
    rintro _ ⟨n, rfl⟩
    obtain ⟨l, hl⟩ := mem_iUnion.mp (hs (hK n))
    obtain ⟨hl', hw⟩ := mem_iUnion.mp hl
    change some (F, n) ∈ s
    rw [tip_window.mp hw]
    exact hl')
  exact (infinite_range_of_injective (f := fun n : ℕ ↦ some (F, n)) (by
    intro n m hnm; simpa using hnm)) hf

/-- The one-point compactification of Wilansky's ultrafilter space does not have unique
sequential limits. -/
public theorem not_uniqueSequentialLimits_onePoint :
    ¬ UniqueSequentialLimitsSpace (OnePoint Space) := by
  intro h
  have hn : Tendsto nat atTop (𝓝 (tip none)) := by
    rw [tendsto_nhds]
    intro V hv hV
    rw [← Nat.cofinite_eq_atTop]
    exact hv none hV
  have hinf : Tendsto (fun n ↦ (nat n : OnePoint Space)) atTop (𝓝 ∞) := by
    apply OnePoint.tendsto_coe_infty.comp
    apply hasBasis_coclosedCompact.tendsto_right_iff.mpr
    rintro K ⟨hc, hk⟩
    rw [← Nat.cofinite_eq_atTop]
    exact (finite_trace hc hk).compl_mem_cofinite
  exact OnePoint.coe_ne_infty _ (h.eq_of_tendsto
    (OnePoint.continuous_coe.continuousAt.tendsto.comp hn) hinf)

end TopologyByExample.Spaces.WilanskyUltrafilterSpace

end

end _Consolidated_004
