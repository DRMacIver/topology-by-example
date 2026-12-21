/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.MetricSpace.Completion
public import Mathlib.Topology.Metrizable.Uniformity
public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.TinyBundle002
import all TopologyByExample.Theorems.CoverGames

/-!
# Topological consequences of Cohen- and Random-real combinatorial principles

This module develops the topological theory of the forcing-free combinatorial
principles separating the Cohen-real, Random-real, constructible (`V = L`), and
`PFA` universes:

* **Small Lindelöf selection principles**:
  - Every Lindelöf space of cardinality `< 𝔡` is Menger; under `𝔡 > ℵ₁`, every
    Lindelöf space of cardinality `ℵ₁` is Menger, while under `𝔡 = ℵ₁` a
    dominating subset of `ℕ → ℕ` of size `ℵ₁` is non-Menger.
  - Every Lindelöf space of cardinality `< cov(ℳ)` is Rothberger; under
    `cov(ℳ) > ℵ₁`, every Lindelöf space of cardinality `ℵ₁` is Rothberger.
  - Every Lindelöf space of cardinality `< 𝔟` is Hurewicz; under `𝔟 = ℵ₁` and
    `cov(ℳ) > ℵ₁` (the Cohen regime), there is a Rothberger, non-Hurewicz
    subspace of `ℕ → ℕ` of size `ℵ₁`.
* **Baire category and crowded separable metrizable spaces**:
  - Every crowded separable metrizable space of cardinality `< non(ℳ)` is meagre
    in itself (not of second category); under `non(ℳ) > ℵ₁` (the Random and
    `PFA` regime), no crowded separable metrizable space of size `ℵ₁` is of
    second category, whereas under `non(ℳ) = ℵ₁` (the Cohen and `L` regime) one
    exists.
  - Under `cov(ℳ) > ℵ₁`, every nonempty crowded Polish space satisfies the
    `ℵ₁`-Baire category theorem (the intersection of `ℵ₁` dense open sets is
    dense).
* **Luzin vs. Sierpiński topological duality**:
  - Every Luzin set yields a crowded subspace of `ℕ → ℕ` of size `ℵ₁` that is
    Rothberger (hence Menger) and of second category in itself, yet not
    Hurewicz (hence not `σ`-compact).
  - Every Rothberger subset of `ℝ` has Lebesgue measure zero.
  - Every Sierpiński set yields a crowded subspace of `ℝ` of size `ℵ₁` that is
    Hurewicz (hence Menger) and meagre in itself, yet not Rothberger and not
    `σ`-compact.
* **Refutation of the two-column principle under `♦`**:
  - Under Jensen's `♦`, the two-column principle with coded initial families
    (`CompactHausdorff.Cohen.Hypothesis`) fails (witnessed by Fedorchuk's
    compactum).

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function MeasureTheory
open scoped Cardinal MeasureTheory ENNReal

namespace TopologyByExample.CohenAndRandomTopology

open TopologyByExample.CardinalCharacteristics
open TopologyByExample.SetTheory

universe u

/-! ### Helper lemmas for universe lifting, Baire space, and `CoverGames` -/

private theorem range_card_lt_of_lift_lt {X : Type u} {Y : Type} (f : X → Y) {κ : Cardinal.{0}}
    (hcard : #X < Cardinal.lift.{u, 0} κ) : #(range f) < κ := by
  have h1 : Cardinal.lift.{u, 0} #(range f) ≤ #X := by
    have hsurj : Surjective (fun x : X ↦ (⟨f x, mem_range_self x⟩ : range f)) := by
      rintro ⟨_, x, rfl⟩; exact ⟨x, rfl⟩
    have hle : #(ULift.{u} (range f)) ≤ #X :=
      Cardinal.mk_le_of_surjective (f := fun x : X ↦ ULift.up ⟨f x, mem_range_self x⟩)
        (fun y ↦ let ⟨x, hx⟩ := hsurj y.down; ⟨x, congrArg ULift.up hx⟩)
    simpa using hle
  exact Cardinal.lift_lt.{0, u}.mp (h1.trans_lt hcard)

/-- Helper: `ℕ → ℕ` has no isolated points. -/
private theorem not_hasIsolatedPoint_baire : ¬ HasIsolatedPoint (ℕ → ℕ) := by
  rintro ⟨f, hfOpen⟩
  rw [isOpen_iff_mem_nhds] at hfOpen
  have hnhds := hfOpen f rfl
  rw [nhds_pi, Filter.mem_pi'] at hnhds
  obtain ⟨I, t, ht, htsub⟩ := hnhds
  let N := I.sup (fun i ↦ i + 1)
  let f' : ℕ → ℕ := fun n ↦ if n = N then f N + 1 else f n
  have hf'_mem : f' ∈ ({f} : Set (ℕ → ℕ)) := htsub fun i hi ↦ by
    have hiN : i ≠ N :=
      (Nat.lt_of_lt_of_le (Nat.lt_succ_self i) (Finset.le_sup (f := fun j ↦ j + 1) hi)).ne
    simp only [f', hiN, ite_false]
    exact mem_of_mem_nhds (ht i)
  have heq : f' N = f N := congr_fun (mem_singleton_iff.mp hf'_mem) N
  simp only [f', ite_true] at heq
  omega

/-- The image of a meagre set under a dense embedding is meagre. -/
private theorem isMeagre_image_of_isEmbedding_dense {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {e : X → Y} (he : Topology.IsEmbedding e)
    {M : Set X} (hM : IsMeagre M) : IsMeagre (e '' M) := by
  rw [isMeagre_iff_countable_union_isNowhereDense] at hM
  obtain ⟨ℱ, hℱ_nwd, hℱ_cnt, hℱ_cov⟩ := hM
  have hsub : e '' M ⊆ ⋃ A ∈ ℱ, e '' A := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨A, hA, hxA⟩ := mem_sUnion.mp (hℱ_cov hx)
    exact mem_biUnion hA ⟨x, hxA, rfl⟩
  refine (isMeagre_biUnion hℱ_cnt fun A hA ↦ IsNowhereDense.isMeagre ?_).mono hsub
  rw [IsNowhereDense]
  apply Set.eq_empty_of_forall_notMem
  intro y hy
  obtain ⟨z, hzInt, ⟨x, hxA, rfl⟩⟩ := mem_closure_iff.mp (interior_subset hy) _ isOpen_interior hy
  have hOpen : IsOpen (e ⁻¹' interior (closure (e '' A))) :=
    isOpen_interior.preimage he.continuous
  have hSub : e ⁻¹' interior (closure (e '' A)) ⊆ closure A := by
    intro w hw
    rw [he.isInducing.closure_eq_preimage_closure_image]
    change e w ∈ closure (e '' A)
    exact interior_subset hw
  have hxInt : x ∈ interior (closure A) := interior_maximal hSub hOpen hzInt
  rw [hℱ_nwd A hA] at hxInt
  exact hxInt

/-- Helper constructor for `CoverGames.Wins .point .fin .sequence X` (Menger). -/
private theorem wins_menger_of_choices {X : Type u} [TopologicalSpace X]
    (h : ∀ U : ℕ → Set (Set X), (∀ n, CoverGames.Legal .point (U n)) →
      ∃ F : ℕ → Finset (Set X), (∀ n, (F n : Set (Set X)) ⊆ U n) ∧
        ∀ x : X, ∃ n, ∃ u ∈ F n, x ∈ u) :
    CoverGames.Wins .point .fin .sequence X := by
  classical
  choose! F hF hcov using h
  refine ⟨fun U n ↦ (F U n : Set (Set X)), ?_, ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro U hu
    refine ⟨fun n ↦ ⟨hF U hu n, (F U n).finite_toSet⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨n, u, huF, hxu⟩ := hcov U hu x
    exact ⟨u, mem_iUnion.mpr ⟨n, huF⟩, singleton_subset_iff.mpr hxu⟩

/-- Helper constructor for `CoverGames.Wins .point .one .sequence X` (Rothberger). -/
private theorem wins_rothberger_of_choices {X : Type u} [TopologicalSpace X]
    (h : ∀ U : ℕ → Set (Set X), (∀ n, CoverGames.Legal .point (U n)) →
      ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ ∀ x : X, ∃ n, x ∈ f n) :
    CoverGames.Wins .point .one .sequence X := by
  classical
  choose! f hf hcov using h
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro U hu
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨n, hxn⟩ := hcov U hu x
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hxn⟩

/-- Extract a countable `ℕ`-indexed subcover of a legal point cover of a nonempty Lindelöf
space. -/
private theorem exists_nat_subcover_of_lindelof {X : Type u} [TopologicalSpace X]
    [LindelofSpace X] (U : Set (Set X)) (hU : CoverGames.Legal .point U) :
    ∃ u : ℕ → Set X, (∀ k, u k ∈ U) ∧ ∀ x : X, ∃ k, x ∈ u k := by
  classical
  obtain ⟨u₀, hu₀⟩ := hU.1
  have hcov : (univ : Set X) ⊆ ⋃ s : U, s.val := by
    intro x _
    obtain ⟨s, hs, hxs⟩ := hU.2.2.2 {x} ⟨x, rfl⟩
    exact mem_iUnion.mpr ⟨⟨s, hs⟩, hxs (mem_singleton x)⟩
  obtain ⟨t, ht_cnt, ht_cov⟩ :=
    isLindelof_univ.elim_countable_subcover (fun s : U ↦ s.val)
      (fun s ↦ hU.2.1 s.val s.property) hcov
  have ht_ne : (t ∪ {⟨u₀, hu₀⟩}).Nonempty := ⟨⟨u₀, hu₀⟩, Or.inr rfl⟩
  have ht_cnt' : (t ∪ {⟨u₀, hu₀⟩}).Countable := ht_cnt.union (countable_singleton _)
  have _ : Countable (t ∪ {⟨u₀, hu₀⟩} : Set U) := ht_cnt'.to_subtype
  have _ : Nonempty (t ∪ {⟨u₀, hu₀⟩} : Set U) := ht_ne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (t ∪ {⟨u₀, hu₀⟩} : Set U)
  refine ⟨fun k ↦ (e k).val.val, fun k ↦ (e k).val.property, fun x ↦ ?_⟩
  have hx := ht_cov (mem_univ x)
  rw [mem_iUnion₂] at hx
  obtain ⟨s, hst, hxs⟩ := hx
  obtain ⟨k, hk⟩ := he ⟨s, Or.inl hst⟩
  exact ⟨k, by simpa [hk] using hxs⟩

/-- Given a sequence of open covers without finite subcovers and finite initial selections `W₀ n`
covering every point eventually, enlarge `W₀ n` into a Hurewicz `γ`-cover selection. -/
private theorem gamma_selection_of_eventually_covered {X : Type u} [TopologicalSpace X]
    {𝒰 : ℕ → Set (Set X)} (h𝒰 : ∀ n, SelectionPrinciples.IsOpenCover (𝒰 n))
    (hnofin : ∀ n, SelectionPrinciples.NoFiniteSubcover (𝒰 n))
    {W₀ : ℕ → Finset (Set X)} (hW₀_sub : ∀ n, (W₀ n : Set (Set X)) ⊆ 𝒰 n)
    (hcov : ∀ x : X, ∀ᶠ n in atTop, x ∈ ⋃₀ (W₀ n : Set (Set X))) :
    ∃ F : ℕ → Finset (Set X), (∀ n, (F n : Set (Set X)) ⊆ 𝒰 n) ∧
      range (fun n ↦ ⋃₀ (F n : Set (Set X))) ∈ SelectionPrinciples.gammaCovers X := by
  classical
  have hstep : ∀ (n : ℕ) (prev : Finset (Set X)),
      ∃ F : Finset (Set X), (W₀ n ⊆ F) ∧ ((F : Set (Set X)) ⊆ 𝒰 n) ∧
        (⋃₀ (F : Set (Set X))) ∉ prev := by
    intro n prev
    have hchoose : ∀ S : {S : Set X // S ∈ prev ∧ S ≠ univ}, ∃ V ∈ 𝒰 n, ¬ (V ⊆ S.val) := by
      rintro ⟨S, _, hSne⟩
      obtain ⟨x, hx⟩ : ∃ x : X, x ∉ S := by
        by_contra! hall; exact hSne (eq_univ_of_forall hall)
      obtain ⟨V, hV, hxV⟩ := (h𝒰 n).covers x
      exact ⟨V, hV, fun hsub ↦ hx (hsub hxV)⟩
    choose V hVmem hVnot using hchoose
    let pF : Finset (Set X) := prev.filter (fun S ↦ S ≠ univ)
    let extra : Finset (Set X) :=
      pF.attach.image (fun S ↦ V ⟨S.val, (Finset.mem_filter.mp (show S.val ∈ pF from S.property)).1,
        (Finset.mem_filter.mp (show S.val ∈ pF from S.property)).2⟩)
    have hsub_u : ((W₀ n ∪ extra : Finset (Set X)) : Set (Set X)) ⊆ 𝒰 n := by
      intro s hs
      rcases Finset.mem_union.mp hs with h1 | h2
      · exact hW₀_sub n h1
      · obtain ⟨S, _, rfl⟩ := Finset.mem_image.mp h2; exact hVmem _
    refine ⟨W₀ n ∪ extra, Finset.subset_union_left, hsub_u, fun hmem ↦ ?_⟩
    by_cases hUeq : ⋃₀ ((W₀ n ∪ extra : Finset (Set X)) : Set (Set X)) = univ
    · exact hnofin n (W₀ n ∪ extra) hsub_u hUeq
    · set S₀ := ⋃₀ ((W₀ n ∪ extra : Finset (Set X)) : Set (Set X))
      have hS₀_flt : S₀ ∈ pF := Finset.mem_filter.mpr ⟨hmem, hUeq⟩
      let S' : {S : Set X // S ∈ prev ∧ S ≠ univ} := ⟨S₀, hmem, hUeq⟩
      have hVin : V S' ∈ W₀ n ∪ extra :=
        Finset.mem_union_right _ (Finset.mem_image.mpr ⟨⟨S₀, hS₀_flt⟩, Finset.mem_attach _ _, rfl⟩)
      exact hVnot S' (subset_sUnion_of_mem hVin)
  let recF : ℕ → List (Finset (Set X)) :=
    Nat.rec [] fun n prev ↦
      let prevUnions : Finset (Set X) :=
        prev.toFinset.image (fun G : Finset (Set X) ↦ ⋃₀ (G : Set (Set X)))
      prev ++ [Classical.choose (hstep n prevUnions)]
  let prevU (n : ℕ) : Finset (Set X) :=
    (recF n).toFinset.image (fun G : Finset (Set X) ↦ ⋃₀ (G : Set (Set X)))
  let F (n : ℕ) : Finset (Set X) := Classical.choose (hstep n (prevU n))
  have hF_spec (n : ℕ) := Classical.choose_spec (hstep n (prevU n))
  have hF_in_rec : ∀ m n, m < n → F m ∈ recF n := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ k ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with hlt | rfl
      · exact List.mem_append_left _ (ih hlt)
      · exact List.mem_append_right _ (List.mem_singleton_self _)
  have hU_inj : Injective (fun n ↦ ⋃₀ (F n : Set (Set X))) := by
    intro a b hab
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact (hF_spec b).2.2
        (Finset.mem_image.mpr ⟨F a, List.mem_toFinset.mpr (hF_in_rec a b hlt), hab⟩)
    · exact (hF_spec a).2.2
        (Finset.mem_image.mpr ⟨F b, List.mem_toFinset.mpr (hF_in_rec b a hgt), hab.symm⟩)
  have hU_mem_all : ∀ x : X, ∀ᶠ n in atTop, x ∈ ⋃₀ (F n : Set (Set X)) := fun x ↦ by
    filter_upwards [hcov x] with n hn
    exact sUnion_mono (Finset.coe_subset.mpr (hF_spec n).1) hn
  refine ⟨F, fun n ↦ (hF_spec n).2.1, ⟨⟨⟨range_nonempty _, ?_, ?_⟩, ?_⟩,
    ⟨⟨range_nonempty _, ?_, ?_⟩, infinite_range_of_injective hU_inj, ?_⟩⟩⟩
  · intro x; obtain ⟨n, hn⟩ := (hU_mem_all x).exists; exact ⟨_, mem_range_self n, hn⟩
  · rintro ⟨n, hn⟩; exact hnofin n (F n) (hF_spec n).2.1 hn
  · rintro _ ⟨n, rfl⟩; exact isOpen_sUnion fun s hs ↦ (h𝒰 n).isOpen s ((hF_spec n).2.1 hs)
  · intro x; obtain ⟨n, hn⟩ := (hU_mem_all x).exists; exact ⟨_, mem_range_self n, hn⟩
  · rintro ⟨n, hn⟩; exact hnofin n (F n) (hF_spec n).2.1 hn
  · intro x
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hU_mem_all x)
    refine ((Finset.range N).finite_toSet.image (fun n ↦ ⋃₀ (F n : Set (Set X)))).subset ?_
    rintro _ ⟨⟨n, rfl⟩, hxnot⟩
    have hnlt : n < N := by by_contra hge; exact hxnot (hN n (Nat.le_of_not_lt hge))
    exact ⟨n, Finset.mem_range.mpr hnlt, rfl⟩

/-- `CoverGames.Wins .point .fin .sequence X` implies `SelectionPrinciples.Menger X`. -/
theorem selectionMenger_of_coverGames {X : Type u} [TopologicalSpace X]
    (h : CoverGames.Wins .point .fin .sequence X) : SelectionPrinciples.Menger X := by
  classical
  obtain ⟨F, _, hw⟩ := h.out
  intro 𝒰 h𝒰
  have hleg : ∀ n, CoverGames.Legal .point (𝒰 n) := fun n ↦
    ⟨(h𝒰 n).nonempty, (h𝒰 n).isOpen, fun hc ↦ (hc rfl).elim,
      fun s hs ↦ by
        obtain ⟨x, rfl⟩ := hs
        obtain ⟨u, hu, hxu⟩ := (h𝒰 n).covers x
        exact ⟨u, hu, singleton_subset_iff.mpr hxu⟩⟩
  obtain ⟨hs, hcov⟩ := hw 𝒰 hleg
  have hfin (n : ℕ) : (F 𝒰 n).Finite := (hs n).2
  refine ⟨fun n ↦ (hfin n).toFinset, fun n u hu ↦ (hs n).1 ((hfin n).mem_toFinset.mp hu), ?_⟩
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · by_cases hX : Nonempty X
    · obtain ⟨x⟩ := hX
      obtain ⟨u, hu, _⟩ := hcov {x} ⟨x, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hu
      exact ⟨u, mem_iUnion.mpr ⟨n, (hfin n).mem_toFinset.mpr hn⟩⟩
    · have hEmpty : IsEmpty X := not_nonempty_iff.mp hX
      obtain ⟨u, hu⟩ := (h𝒰 0).nonempty
      have huniv : u = univ := eq_univ_of_forall fun x ↦ hEmpty.elim x
      exact ((h𝒰 0).not_univ (huniv ▸ hu)).elim
  · intro x
    obtain ⟨u, hu, hxu⟩ := hcov {x} ⟨x, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact ⟨u, mem_iUnion.mpr ⟨n, (hfin n).mem_toFinset.mpr hn⟩, hxu (mem_singleton x)⟩
  · intro huniv
    obtain ⟨n, hn⟩ := mem_iUnion.mp huniv
    exact (h𝒰 n).not_univ ((hs n).1 ((hfin n).mem_toFinset.mp hn))
  · intro u hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact (h𝒰 n).isOpen u ((hs n).1 ((hfin n).mem_toFinset.mp hn))

/-! ### Small Lindelöf selection principles -/

/-- Every Lindelöf space of cardinality strictly below the dominating number `𝔡` is Menger. -/
theorem lindelof_menger_of_mk_lt_dominatingNumber {X : Type u} [TopologicalSpace X]
    [LindelofSpace X] (hcard : #X < Cardinal.lift.{u, 0} dominatingNumber) :
    CoverGames.Wins .point .fin .sequence X := by
  classical
  apply wins_menger_of_choices
  intro U hU
  choose u hu hucov using fun n ↦ exists_nat_subcover_of_lindelof (U n) (hU n)
  choose f hf using fun (x : X) (n : ℕ) ↦ hucov n x
  have hFlt : #(range f) < dominatingNumber := range_card_lt_of_lift_lt f hcard
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt hFlt
  refine ⟨fun n ↦ (Finset.range (g n + 1)).image (u n), fun n s hs ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hs
    exact hu n k
  · have hnot : ¬ ∀ᶠ n in atTop, g n ≤ f x n := hg (f x) (mem_range_self x)
    rw [Filter.eventually_atTop] at hnot
    push Not at hnot
    obtain ⟨n, _, hlt⟩ := hnot 0
    refine ⟨n, u n (f x n), Finset.mem_image.mpr ⟨f x n, Finset.mem_range.mpr ?_, rfl⟩, hf x n⟩
    omega

/-- **Canonical implication (`~dominating-number-aleph-one`)**: if `𝔡 > ℵ₁`, every Lindelöf
space of cardinality `ℵ₁` is Menger. -/
theorem not_dominatingNumber_eq_aleph_one_lindelof_aleph_one_implies_menger
    (hd : ¬ dominatingNumber = Cardinal.aleph 1) {X : Type u} [TopologicalSpace X]
    [LindelofSpace X] (hcard : #X = Cardinal.aleph 1) :
    CoverGames.Wins .point .fin .sequence X := by
  apply lindelof_menger_of_mk_lt_dominatingNumber
  have hlt : Cardinal.aleph 1 < dominatingNumber :=
    lt_of_le_of_ne (aleph_one_le_boundingNumber.trans boundingNumber_le_dominatingNumber)
      (Ne.symm hd)
  rw [hcard]
  simpa using Cardinal.lift_lt.{0, u}.mpr hlt

/-- Every Lindelöf space of cardinality strictly below `cov(ℳ)` is Rothberger. -/
theorem lindelof_rothberger_of_mk_lt_meagreCoveringNumber {X : Type u} [TopologicalSpace X]
    [LindelofSpace X] (hcard : #X < Cardinal.lift.{u, 0} meagreCoveringNumber) :
    CoverGames.Wins .point .one .sequence X := by
  classical
  apply wins_rothberger_of_choices
  intro U hU
  choose u hu hucov using fun n ↦ exists_nat_subcover_of_lindelof (U n) (hU n)
  choose f hf using fun (x : X) (n : ℕ) ↦ hucov n x
  let avoid (x : X) : Set (ℕ → ℕ) := {g | ∀ n, g n ≠ f x n}
  have hmeag : ∀ x : X, IsMeagre (avoid x) := fun x ↦ by
    apply IsNowhereDense.isMeagre
    have hcl : IsClosed (avoid x) := by
      have heq : avoid x = ⋂ n : ℕ, (fun g : ℕ → ℕ ↦ g n) ⁻¹' ({f x n}ᶜ : Set ℕ) := by
        ext g; simp [avoid]
      rw [heq]
      exact isClosed_iInter fun n ↦
        (isClosed_discrete ({f x n}ᶜ : Set ℕ)).preimage (continuous_apply n)
    rw [IsNowhereDense, hcl.closure_eq, interior_eq_empty_iff_dense_compl]
    intro g
    rw [mem_closure_iff]
    intro O hOo hgO
    rw [isOpen_iff_mem_nhds] at hOo
    have hnhds := hOo g hgO
    rw [nhds_pi, Filter.mem_pi'] at hnhds
    obtain ⟨I, t, ht, htsub⟩ := hnhds
    let N := I.sup (fun i ↦ i + 1)
    let g' : ℕ → ℕ := fun n ↦ if n = N then f x N else g n
    refine ⟨g', htsub fun i hi ↦ ?_, ?_⟩
    · have hiN : i ≠ N :=
        (Nat.lt_of_lt_of_le (Nat.lt_succ_self i) (Finset.le_sup (f := fun j ↦ j + 1) hi)).ne
      simp only [g', hiN, ite_false]
      exact mem_of_mem_nhds (ht i)
    · intro hav
      exact hav N (by simp [g'])
  let ℱ : Set (Set (ℕ → ℕ)) := range avoid
  have hℱ_meag : ∀ A ∈ ℱ, IsMeagre A := by
    rintro _ ⟨x, rfl⟩; exact hmeag x
  have hℱ_lt : #ℱ < meagreCoveringNumber := range_card_lt_of_lift_lt avoid hcard
  have hnot_cov : ⋃₀ ℱ ≠ univ :=
    sUnion_ne_univ_of_mk_lt_meagreCoveringNumber hℱ_meag hℱ_lt
  obtain ⟨g, hg⟩ : ∃ g : ℕ → ℕ, g ∉ ⋃₀ ℱ := by
    by_contra! hall
    exact hnot_cov (eq_univ_of_forall hall)
  refine ⟨fun n ↦ u n (g n), fun n ↦ hu n (g n), fun x ↦ ?_⟩
  have hnot_av : g ∉ avoid x := fun h ↦ hg (mem_sUnion.mpr ⟨avoid x, mem_range_self x, h⟩)
  simp only [avoid, mem_ofPred_eq, not_forall, not_not] at hnot_av
  obtain ⟨n, hn⟩ := hnot_av
  refine ⟨n, ?_⟩
  dsimp only
  rw [hn]
  exact hf x n

/-- **Canonical implication (`~meagre-covering-aleph-one`)**: if `cov(ℳ) > ℵ₁`, every Lindelöf
space of cardinality `ℵ₁` is Rothberger. -/
theorem not_meagreCoveringNumber_eq_aleph_one_lindelof_aleph_one_implies_rothberger
    (hcov : ¬ meagreCoveringNumber = Cardinal.aleph 1) {X : Type u} [TopologicalSpace X]
    [LindelofSpace X] (hcard : #X = Cardinal.aleph 1) :
    CoverGames.Wins .point .one .sequence X := by
  apply lindelof_rothberger_of_mk_lt_meagreCoveringNumber
  have hlt : Cardinal.aleph 1 < meagreCoveringNumber :=
    lt_of_le_of_ne aleph_one_le_meagreCoveringNumber (Ne.symm hcov)
  rw [hcard]
  simpa using Cardinal.lift_lt.{0, u}.mpr hlt

/-- Every Lindelöf space of cardinality strictly below `𝔟` is Hurewicz. -/
theorem lindelof_hurewicz_of_mk_lt_boundingNumber {X : Type u} [TopologicalSpace X]
    [LindelofSpace X] (hcard : #X < Cardinal.lift.{u, 0} boundingNumber) :
    SelectionPrinciples.Hurewicz X := by
  classical
  intro 𝒰 h𝒰 hnofin
  have hleg : ∀ n, CoverGames.Legal .point (𝒰 n) := fun n ↦
    ⟨(h𝒰 n).nonempty, (h𝒰 n).isOpen, fun hc ↦ (hc rfl).elim,
      fun s hs ↦ by
        obtain ⟨x, rfl⟩ := hs
        obtain ⟨u, hu, hxu⟩ := (h𝒰 n).covers x
        exact ⟨u, hu, singleton_subset_iff.mpr hxu⟩⟩
  choose u hu hucov using fun n ↦ exists_nat_subcover_of_lindelof (𝒰 n) (hleg n)
  choose f hf using fun (x : X) (n : ℕ) ↦ hucov n x
  have hFlt : #(range f) < boundingNumber := range_card_lt_of_lift_lt f hcard
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hFlt
  let W₀ (n : ℕ) : Finset (Set X) := (Finset.range (g n + 1)).image (u n)
  have hW₀_sub : ∀ n, (W₀ n : Set (Set X)) ⊆ 𝒰 n := fun n s hs ↦ by
    obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hs; exact hu n k
  refine gamma_selection_of_eventually_covered h𝒰 hnofin hW₀_sub fun x ↦ ?_
  filter_upwards [hg (f x) (mem_range_self x)] with n hn
  have hu_in : u n (f x n) ∈ W₀ n :=
    Finset.mem_image.mpr ⟨f x n, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), rfl⟩
  exact mem_sUnion.mpr ⟨u n (f x n), hu_in, hf x n⟩

/-- If `𝔟 > ℵ₁`, every Lindelöf space of cardinality `ℵ₁` is Hurewicz. -/
theorem not_boundingNumber_eq_aleph_one_lindelof_aleph_one_implies_hurewicz
    (hb : ¬ boundingNumber = Cardinal.aleph 1) {X : Type u} [TopologicalSpace X]
    [LindelofSpace X] (hcard : #X = Cardinal.aleph 1) :
    SelectionPrinciples.Hurewicz X := by
  apply lindelof_hurewicz_of_mk_lt_boundingNumber
  have hlt : Cardinal.aleph 1 < boundingNumber :=
    lt_of_le_of_ne aleph_one_le_boundingNumber (Ne.symm hb)
  rw [hcard]
  simpa using Cardinal.lift_lt.{0, u}.mpr hlt

/-- **Sharpness of `𝔡 > ℵ₁`**: under `𝔡 = ℵ₁`, there exists a subspace of `ℕ → ℕ` of
cardinality `ℵ₁` that is not Menger (hence not Rothberger). -/
theorem dominatingNumber_eq_aleph_one_exists_not_menger_baire_aleph_one
    (hd : dominatingNumber = Cardinal.aleph 1) :
    ∃ S : Set (ℕ → ℕ), #S = Cardinal.aleph 1 ∧ ¬ CoverGames.Wins .point .fin .sequence S := by
  obtain ⟨D, hD, hDcard⟩ := exists_dominating_cardinal_eq
  refine ⟨D, hDcard.trans hd, fun hM ↦ ?_⟩
  exact SelectionPrinciples.not_menger_of_dominating hD (selectionMenger_of_coverGames hM)

/-- **Cohen-regime separation (`𝔟 = ℵ₁ ∧ cov(ℳ) > ℵ₁`)**: there exists a subspace of `ℕ → ℕ` of
cardinality `ℵ₁` that is Rothberger (hence Menger) yet not Hurewicz. -/
theorem boundingNumber_eq_aleph_one_and_not_meagreCovering_exists_rothberger_not_hurewicz
    (hb : boundingNumber = Cardinal.aleph 1)
    (hcov : ¬ meagreCoveringNumber = Cardinal.aleph 1) :
    ∃ S : Set (ℕ → ℕ), #S = Cardinal.aleph 1 ∧
      CoverGames.Wins .point .one .sequence S ∧ ¬ SelectionPrinciples.Hurewicz S := by
  obtain ⟨B, hB, hBcard⟩ := exists_unbounded_cardinal_eq
  have hcard : #B = Cardinal.aleph 1 := hBcard.trans hb
  refine ⟨B, hcard, ?_, SelectionPrinciples.not_hurewicz_of_unbounded hB⟩
  exact not_meagreCoveringNumber_eq_aleph_one_lindelof_aleph_one_implies_rothberger hcov hcard

/-! ### Baire category and crowded separable metrizable spaces -/

/-- The metric completion of a crowded metric space has no isolated points. -/
private theorem completion_not_hasIsolatedPoint {X : Type u} [MetricSpace X]
    (hno : ¬ HasIsolatedPoint X) : ¬ HasIsolatedPoint (UniformSpace.Completion X) := by
  rintro ⟨y, hy⟩
  have hdense := UniformSpace.Completion.denseRange_coe (α := X)
  obtain ⟨_, hxy, ⟨x, rfl⟩⟩ := hdense.inter_open_nonempty {y} hy (singleton_nonempty y)
  have hx_eq : (x : UniformSpace.Completion X) = y := mem_singleton_iff.mp hxy
  have hopen_x : IsOpen ({x} : Set X) := by
    have hpre : ((↑) : X → UniformSpace.Completion X) ⁻¹' {y} = {x} := by
      ext z
      simp only [mem_preimage, mem_singleton_iff, ← hx_eq]
      exact UniformSpace.Completion.coe_inj
    rw [← hpre]
    exact hy.preimage (UniformSpace.Completion.continuous_coe X)
  exact hno ⟨x, hopen_x⟩

/-- Every crowded separable metrizable space of cardinality strictly below `non(ℳ)` is meagre in
itself (not of second category). -/
theorem not_secondCategory_of_separable_metrizable_noIsolated_mk_lt_nonMeagre
    {X : Type u} [TopologicalSpace X] [SeparableSpace X] [MetrizableSpace X]
    (hno : ¬ HasIsolatedPoint X)
    (hcard : #X < Cardinal.lift.{u, 0} meagreUniformityNumber) :
    IsMeagre (univ : Set X) := by
  classical
  by_cases hne : Nonempty X
  · let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
    let Y := UniformSpace.Completion X
    have _ : Nonempty Y := ⟨(Classical.arbitrary X : Y)⟩
    have _ : SeparableSpace Y :=
      UniformSpace.Completion.denseRange_coe.separableSpace
        (UniformSpace.Completion.continuous_coe X)
    have hY_no : ¬ HasIsolatedPoint Y := completion_not_hasIsolatedPoint hno
    -- Embed `ℕ → ℕ` as a dense `G_δ` subset of the nonempty crowded Polish space `Y`.
    obtain ⟨e, he_emb, he_dense, he_gdelta⟩ :=
      exists_isEmbedding_baire_dense_gdelta (P := Y) hY_no
    let ι : X → Y := (↑)
    -- The part of `range ι` inside `range e` pulls back to a subset of `ℕ → ℕ` of size `< non(ℳ)`.
    let B : Set (ℕ → ℕ) := e ⁻¹' range ι
    have hB_lt : #B < meagreUniformityNumber := by
      let g : B → X := fun b ↦ Classical.choose (show ∃ x : X, ι x = e b.val from b.property)
      have hinj : Injective g := by
        intro a b hab
        apply Subtype.ext
        apply he_emb.injective
        have ha : ι (g a) = e a.val :=
          Classical.choose_spec (show ∃ x : X, ι x = e a.val from a.property)
        have hb : ι (g b) = e b.val :=
          Classical.choose_spec (show ∃ x : X, ι x = e b.val from b.property)
        rw [← ha, ← hb, hab]
      have hle : Cardinal.lift.{u, 0} #B ≤ #X := by
        have h1 : #(ULift.{u} B) ≤ #X :=
          Cardinal.mk_le_of_injective (hinj.comp ULift.down_injective)
        simpa using h1
      exact Cardinal.lift_lt.{0, u}.mp (hle.trans_lt hcard)
    have hB_meag : IsMeagre B := isMeagre_of_mk_lt_meagreUniformityNumber hB_lt
    have hι_meag : IsMeagre (range ι) := by
      have hsub : range ι ⊆ (e '' B) ∪ (range e)ᶜ := fun y hy ↦
        if hye : y ∈ range e then
          let ⟨b, hb⟩ := hye
          Or.inl ⟨b, show e b ∈ range ι from hb.symm ▸ hy, hb⟩
        else Or.inr hye
      exact ((isMeagre_image_of_isEmbedding_dense he_emb hB_meag).union
        (isMeagre_compl_of_dense_isGδ he_dense he_gdelta)).mono hsub
    rw [isMeagre_iff_countable_union_isNowhereDense] at hι_meag
    obtain ⟨ℱ, hℱ_nwd, hℱ_cnt, hℱ_cov⟩ := hι_meag
    have hEmb := UniformSpace.Completion.isDenseInducing_coe (α := X)
    have hpull_nwd : ∀ A ∈ ℱ, IsNowhereDense (ι ⁻¹' closure A) := fun A hA ↦ by
      have hcl : IsClosed (ι ⁻¹' closure A) :=
        isClosed_closure.preimage (UniformSpace.Completion.continuous_coe X)
      rw [IsNowhereDense, hcl.closure_eq]
      apply Set.eq_empty_of_forall_notMem
      intro x hx
      have hO : IsOpen (interior (ι ⁻¹' closure A)) := isOpen_interior
      obtain ⟨V, hVo, hVeq⟩ := hEmb.isInducing.isOpen_iff.mp hO
      have hVx : ι x ∈ V := by
        have : x ∈ ι ⁻¹' V := hVeq.symm ▸ hx
        exact this
      have hVsub : V ⊆ closure A := by
        have hdense_sub : V ⊆ closure (V ∩ range ι) := by
          intro y hy
          rw [mem_closure_iff]
          intro W hWo hyW
          obtain ⟨z, ⟨hzW, hzV⟩, hzR⟩ :=
            hEmb.dense.inter_open_nonempty (W ∩ V) (hWo.inter hVo) ⟨y, hyW, hy⟩
          exact ⟨z, hzW, hzV, hzR⟩
        refine hdense_sub.trans (closure_minimal ?_ isClosed_closure)
        rintro _ ⟨hyV, z, rfl⟩
        have hz_int : z ∈ interior (ι ⁻¹' closure A) := hVeq ▸ hyV
        exact (interior_subset hz_int : z ∈ ι ⁻¹' closure A)
      have hmem_int : ι x ∈ interior (closure A) := interior_maximal hVsub hVo hVx
      rw [hℱ_nwd A hA] at hmem_int
      exact hmem_int
    have huniv_sub : (univ : Set X) ⊆ ⋃ A ∈ ℱ, ι ⁻¹' closure A := fun x _ ↦ by
      obtain ⟨A, hA, hxA⟩ := mem_sUnion.mp (hℱ_cov (mem_range_self x))
      exact mem_biUnion hA (subset_closure hxA)
    exact (isMeagre_biUnion hℱ_cnt fun A hA ↦ (hpull_nwd A hA).isMeagre).mono huniv_sub
  · have hEmpty : IsEmpty X := not_nonempty_iff.mp hne
    rw [eq_empty_of_isEmpty (univ : Set X)]
    exact IsMeagre.empty

/-- **Canonical implication (`~meagre-uniformity-aleph-one`)**: if `non(ℳ) > ℵ₁`, no crowded
separable metrizable space of cardinality `ℵ₁` is of second category in itself. -/
theorem not_meagreUniformity_aleph_one_crowded_metrizable_not_secondCategory
    (hnon : ¬ meagreUniformityNumber = Cardinal.aleph 1) {X : Type u} [TopologicalSpace X]
    [SeparableSpace X] [MetrizableSpace X] (hno : ¬ HasIsolatedPoint X)
    (hcard : #X = Cardinal.aleph 1) :
    ¬ ¬ IsMeagre (univ : Set X) := by
  rw [not_not]
  apply not_secondCategory_of_separable_metrizable_noIsolated_mk_lt_nonMeagre hno
  have hlt : Cardinal.aleph 1 < meagreUniformityNumber :=
    lt_of_le_of_ne aleph_one_le_meagreUniformityNumber (Ne.symm hnon)
  rw [hcard]
  simpa using Cardinal.lift_lt.{0, u}.mpr hlt

/-- **Sharpness of `non(ℳ) > ℵ₁`**: under `non(ℳ) = ℵ₁`, there exists a crowded subspace of
`ℕ → ℕ` of cardinality `ℵ₁` that is of second category in itself. -/
theorem meagreUniformityNumber_eq_aleph_one_exists_crowded_secondCategory_aleph_one
    (hnon : meagreUniformityNumber = Cardinal.aleph 1) :
    ∃ S : Set (ℕ → ℕ), #S = Cardinal.aleph 1 ∧ ¬ HasIsolatedPoint S ∧
      ¬ IsMeagre (univ : Set S) := by
  classical
  have hAtt : meagreUniformityNumber ∈ {κ | ∃ A : Set (ℕ → ℕ), ¬ IsMeagre A ∧ #A = κ} :=
    csInf_mem ⟨_, univ, fun h ↦ by
      have hnd : ¬ IsMeagre (univ : Set (ℕ → ℕ)) := by
        rw [isMeagre_iff_countable_union_isNowhereDense]
        rintro ⟨ℱ, hℱ_nwd, hℱ_cnt, hℱ_cov⟩
        have hEmpty : (⋂ A ∈ ℱ, (closure A)ᶜ) = ∅ := by
          ext x
          simp only [mem_iInter, mem_compl_iff, mem_empty_iff_false, iff_false, not_forall, not_not]
          obtain ⟨A, hAℱ, hxA⟩ := mem_sUnion.mp (hℱ_cov (mem_univ x))
          exact ⟨A, hAℱ, subset_closure hxA⟩
        have hDense := dense_biInter_of_isOpen (X := ℕ → ℕ)
          (fun A _ ↦ isClosed_closure.isOpen_compl) hℱ_cnt
          (fun A hA ↦ by rw [← interior_eq_empty_iff_dense_compl]; exact hℱ_nwd A hA)
        rw [hEmpty] at hDense
        simpa using hDense (fun _ ↦ 0)
      exact hnd h, rfl⟩
  obtain ⟨A, hA_not_meag, hA_card⟩ := hAtt
  rw [hnon] at hA_card
  obtain ⟨B, hB_cnt, _, hB_basis⟩ := TopologicalSpace.exists_countable_basis (ℕ → ℕ)
  let Bm : Set (Set (ℕ → ℕ)) := {U ∈ B | IsMeagre (A ∩ U)}
  let W : Set (ℕ → ℕ) := ⋃ U ∈ Bm, U
  have hAW_meag : IsMeagre (A ∩ W) := by
    have heq : A ∩ W = ⋃ U ∈ Bm, (A ∩ U) := by ext x; simp [W]
    rw [heq]
    exact isMeagre_biUnion (hB_cnt.mono (s₁ := Bm) fun _ h ↦ h.1) fun _ h ↦ h.2
  let S : Set (ℕ → ℕ) := A \ W
  have hS_not_meag : ¬ IsMeagre S := fun hSm ↦ by
    have hAsub : A ⊆ S ∪ (A ∩ W) := fun x hx ↦
      if hxW : x ∈ W then Or.inr ⟨hx, hxW⟩ else Or.inl ⟨hx, hxW⟩
    exact hA_not_meag ((hSm.union hAW_meag).mono hAsub)
  have hS_unc : ¬ S.Countable := fun hSc ↦ hS_not_meag (baire_isMeagre_of_countable hSc)
  have hS_card : #S = Cardinal.aleph 1 := by
    apply le_antisymm
    · exact (Cardinal.mk_le_mk_of_subset sdiff_subset).trans hA_card.le
    · rw [← Cardinal.succ_aleph0]
      exact Order.succ_le_of_lt
        (lt_of_not_ge fun h ↦ hS_unc (Cardinal.le_aleph0_iff_set_countable.mp h))
  have hS_loc : ∀ U ∈ B, (S ∩ U).Nonempty → ¬ IsMeagre (S ∩ U) := fun U hUB ⟨x, hxS, hxU⟩ hSm ↦ by
    have hAU_meag : IsMeagre (A ∩ U) := by
      have hsub : A ∩ U ⊆ (S ∩ U) ∪ (A ∩ W) := fun y ⟨hyA, hyU⟩ ↦
        if hyW : y ∈ W then Or.inr ⟨hyA, hyW⟩ else Or.inl ⟨⟨hyA, hyW⟩, hyU⟩
      exact (hSm.union hAW_meag).mono hsub
    have hxW : x ∈ W := mem_biUnion (show U ∈ Bm from ⟨hUB, hAU_meag⟩) hxU
    exact hxS.2 hxW
  have hS_noIso : ¬ HasIsolatedPoint S := by
    rintro ⟨x, hxOpen⟩
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hxOpen
    have hxV : x.val ∈ V := by
      have : x ∈ (Subtype.val : S → ℕ → ℕ) ⁻¹' V := hVeq.symm ▸ mem_singleton x
      exact this
    obtain ⟨U, hUB, hxU, hUV⟩ := hB_basis.mem_nhds_iff.mp (hVo.mem_nhds hxV)
    have hSU_eq : S ∩ U = {x.val} := by
      ext y
      constructor
      · rintro ⟨hyS, hyU⟩
        have hyV : (⟨y, hyS⟩ : S) ∈ (Subtype.val : S → ℕ → ℕ) ⁻¹' V := hUV hyU
        rw [hVeq, mem_singleton_iff] at hyV
        exact congrArg Subtype.val hyV
      · rintro rfl
        exact ⟨x.property, hxU⟩
    exact hS_loc U hUB ⟨x.val, x.property, hxU⟩
      (hSU_eq ▸ baire_isMeagre_of_countable (countable_singleton x.val))
  have hS_secCat : ¬ IsMeagre (univ : Set S) := fun hSm ↦ by
    rw [isMeagre_iff_countable_union_isNowhereDense] at hSm
    obtain ⟨ℱ, hℱ_nwd, hℱ_cnt, hℱ_cov⟩ := hSm
    have hImg_nwd : ∀ F ∈ ℱ, IsNowhereDense ((Subtype.val : S → ℕ → ℕ) '' F) := fun F hF ↦ by
      rw [IsNowhereDense]
      apply Set.eq_empty_of_forall_notMem
      intro y hy
      obtain ⟨U, hUB, hyU, hUsub⟩ := hB_basis.mem_nhds_iff.mp (isOpen_interior.mem_nhds hy)
      have hU_hits : (U ∩ ((Subtype.val : S → ℕ → ℕ) '' F)).Nonempty :=
        mem_closure_iff.mp (interior_subset hy) U (hB_basis.isOpen hUB) hyU
      obtain ⟨z, hzU, ⟨w, _, rfl⟩⟩ := hU_hits
      have hUopen_S : IsOpen ((Subtype.val : S → ℕ → ℕ) ⁻¹' U) :=
        (hB_basis.isOpen hUB).preimage continuous_subtypeVal
      have hUsub_S : (Subtype.val : S → ℕ → ℕ) ⁻¹' U ⊆ closure F := fun v hv ↦ by
        rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
        change v.val ∈ closure ((Subtype.val : S → ℕ → ℕ) '' F)
        exact interior_subset (hUsub hv)
      have hw_int : w ∈ interior (closure F) := interior_maximal hUsub_S hUopen_S hzU
      rw [hℱ_nwd F hF] at hw_int
      exact hw_int
    have hS_sub : S ⊆ ⋃ F ∈ ℱ, (Subtype.val : S → ℕ → ℕ) '' F := fun x hx ↦ by
      obtain ⟨F, hF, hxF⟩ := mem_sUnion.mp (hℱ_cov (mem_univ (⟨x, hx⟩ : S)))
      exact mem_biUnion hF ⟨⟨x, hx⟩, hxF, rfl⟩
    exact hS_not_meag ((isMeagre_biUnion hℱ_cnt fun F hF ↦ (hImg_nwd F hF).isMeagre).mono hS_sub)
  exact ⟨S, hS_card, hS_noIso, hS_secCat⟩

/-- **The `ℵ₁`-Baire category theorem under `cov(ℳ) > ℵ₁`**: in any crowded Polish space,
the intersection of `ℵ₁` dense open sets is dense. -/
theorem not_meagreCoveringNumber_eq_aleph_one_polish_baire_aleph_one
    (hcov : ¬ meagreCoveringNumber = Cardinal.aleph 1)
    {P : Type*} [TopologicalSpace P] [PolishSpace P]
    (hno : ¬ HasIsolatedPoint P) {ι : Type u} (hι : #ι ≤ Cardinal.aleph 1)
    {U : ι → Set P} (hUo : ∀ i, IsOpen (U i)) (hUd : ∀ i, Dense (U i)) :
    Dense (⋂ i, U i) := by
  classical
  intro x
  rw [mem_closure_iff]
  intro V hVo hxV
  have _ : Nonempty V := ⟨⟨x, hxV⟩⟩
  have _ : PolishSpace V := hVo.polishSpace
  have hVno : ¬ HasIsolatedPoint V := by
    rintro ⟨y, hyOpen⟩
    have hyOpenP : IsOpen ({y.val} : Set P) := by
      have hEq : (Subtype.val : V → P) '' {y} = {y.val} := image_singleton
      rw [← hEq]
      exact hVo.isOpenMap_subtypeVal _ hyOpen
    exact hno ⟨y.val, hyOpenP⟩
  obtain ⟨e, he_emb, he_dense, _⟩ := exists_isEmbedding_baire_dense_gdelta (P := V) hVno
  let F (i : ι) : Set (ℕ → ℕ) := e ⁻¹' ((Subtype.val : V → P) ⁻¹' (U i)ᶜ)
  have hF_meag : ∀ i, IsMeagre (F i) := fun i ↦ by
    apply isMeagre_preimage_of_isEmbedding_dense he_emb he_dense
    apply IsNowhereDense.isMeagre
    have hopen : IsOpen ((Subtype.val : V → P) ⁻¹' U i) :=
      (hUo i).preimage continuous_subtypeVal
    have hdense : Dense ((Subtype.val : V → P) ⁻¹' U i) := by
      intro y
      rw [mem_closure_iff]
      intro W hWo hyW
      have hWP : IsOpen ((Subtype.val : V → P) '' W) := hVo.isOpenMap_subtypeVal _ hWo
      obtain ⟨z, ⟨w, hwW, rfl⟩, hzU⟩ := (hUd i).inter_open_nonempty _ hWP ⟨y.val, y, hyW, rfl⟩
      exact ⟨w, hwW, hzU⟩
    exact (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hopen, hdense⟩).2
  let ℱ : Set (Set (ℕ → ℕ)) := range F
  have hℱ_lt : #ℱ < meagreCoveringNumber := by
    have hlt : Cardinal.aleph 1 < meagreCoveringNumber :=
      lt_of_le_of_ne aleph_one_le_meagreCoveringNumber (Ne.symm hcov)
    exact range_card_lt_of_lift_lt F (hι.trans_lt (by simpa using Cardinal.lift_lt.{0, u}.mpr hlt))
  have hnot_cov : ⋃₀ ℱ ≠ univ :=
    sUnion_ne_univ_of_mk_lt_meagreCoveringNumber (by rintro _ ⟨i, rfl⟩; exact hF_meag i) hℱ_lt
  obtain ⟨b, hb⟩ : ∃ b : ℕ → ℕ, b ∉ ⋃₀ ℱ := by
    by_contra! hall; exact hnot_cov (eq_univ_of_forall hall)
  refine ⟨(e b).val, (e b).property, mem_iInter.mpr fun i ↦ ?_⟩
  by_contra hnot
  exact hb (mem_sUnion.mpr ⟨F i, mem_range_self i, hnot⟩)

/-! ### Luzin vs. Sierpiński topological duality -/

/-- Every Rothberger subset of `ℝ` has Lebesgue measure zero. -/
theorem volume_eq_zero_of_rothberger_real {S : Set ℝ}
    (hR : CoverGames.Wins .point .one .sequence S) : volume S = 0 := by
  classical
  suffices hle : ∀ ε : ℝ, 0 < ε → volume S ≤ ENNReal.ofReal ε by
    apply le_antisymm _ bot_le
    by_contra hpos
    have hgt : (0 : ℝ≥0∞) < volume S := pos_iff_ne_zero.mpr (fun h ↦ hpos (le_of_eq h))
    by_cases htop : volume S = ⊤
    · have h1 := hle 1 one_pos
      rw [htop] at h1
      exact ENNReal.coe_ne_top (top_le_iff.mp h1)
    · have hreal_pos : 0 < (volume S).toReal := ENNReal.toReal_pos hgt.ne' htop
      have hhalf := hle ((volume S).toReal / 2) (by linarith)
      have hhalf' : (volume S).toReal ≤ (volume S).toReal / 2 := by
        have h1 := ENNReal.toReal_mono ENNReal.ofReal_ne_top hhalf
        rwa [ENNReal.toReal_ofReal (by linarith)] at h1
      linarith
  intro ε hε
  by_cases hSne : S.Nonempty
  · obtain ⟨F, _, hw⟩ := hR.out
    let r (n : ℕ) : ℝ := ε / (4 * (2 : ℝ) ^ n)
    have hr_pos (n : ℕ) : 0 < r n := by positivity
    let U (n : ℕ) : Set (Set S) :=
      range fun x : S ↦ (Subtype.val : S → ℝ) ⁻¹' Metric.ball x.val (r n)
    have hleg (n : ℕ) : CoverGames.Legal .point (U n) := by
      refine ⟨?_, ?_, fun hc ↦ (hc rfl).elim, ?_⟩
      · obtain ⟨x₀, hx₀⟩ := hSne
        exact ⟨_, mem_range_self ⟨x₀, hx₀⟩⟩
      · rintro _ ⟨x, rfl⟩
        exact Metric.isOpen_ball.preimage continuous_subtypeVal
      · rintro _ ⟨x, rfl⟩
        exact ⟨_, mem_range_self x, singleton_subset_iff.mpr (Metric.mem_ball_self (hr_pos n))⟩
    obtain ⟨hs, hcov⟩ := hw U hleg
    have hpick : ∀ n, ∃ x : S, F U n = {(Subtype.val : S → ℝ) ⁻¹' Metric.ball x.val (r n)} := by
      intro n
      obtain ⟨s, hs_eq⟩ := (hs n).2
      obtain ⟨x, hx_eq⟩ := (hs n).1 (hs_eq.symm ▸ mem_singleton s)
      exact ⟨x, hs_eq.trans (congrArg singleton hx_eq.symm)⟩
    choose c hc using hpick
    have hSsub : S ⊆ ⋃ n : ℕ, Metric.ball (c n).val (r n) := by
      intro x hx
      obtain ⟨u, hu, hxu⟩ := hcov {⟨x, hx⟩} ⟨⟨x, hx⟩, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hu
      rw [hc n, mem_singleton_iff] at hn
      subst hn
      exact mem_iUnion.mpr ⟨n, hxu (mem_singleton _)⟩
    calc volume S
        ≤ volume (⋃ n : ℕ, Metric.ball (c n).val (r n)) := measure_mono hSsub
      _ ≤ ∑' n : ℕ, volume (Metric.ball (c n).val (r n)) := measure_iUnion_le _
      _ = ∑' n : ℕ, ENNReal.ofReal (2 * r n) := by
          congr 1; ext n; exact Real.volume_ball (c n).val (r n)
      _ = ENNReal.ofReal (∑' n : ℕ, 2 * r n) := by
          rw [ENNReal.ofReal_tsum_of_nonneg (fun n ↦ by positivity)]
          have hgeom : Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) :=
            summable_geometric_of_lt_one (by norm_num) (by norm_num)
          have hrew : (fun n : ℕ ↦ 2 * r n) = fun n ↦ (ε / 2) * (1 / 2 : ℝ) ^ n := by
            ext n; simp [r]; ring
          rw [hrew]
          exact hgeom.mul_left _
      _ = ENNReal.ofReal ε := by
          congr 1
          have hrew : (fun n : ℕ ↦ 2 * r n) = fun n ↦ (ε / 2) * (1 / 2 : ℝ) ^ n := by
            ext n; simp [r]; ring
          rw [hrew, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
          ring
  · rw [Set.not_nonempty_iff_eq_empty.mp hSne, measure_empty]
    exact bot_le

/-- Every Luzin set in `ℕ → ℕ` (uncountable with countable intersection with every meagre set) is
Rothberger, of second category in itself, and not Hurewicz. -/
private theorem luzin_baire_properties {L : Set (ℕ → ℕ)}
    (hL_unc : ¬ L.Countable)
    (hL_meag : ∀ M : Set (ℕ → ℕ), IsMeagre M → (L ∩ M).Countable) :
    CoverGames.Wins .point .one .sequence L ∧
      ¬ IsMeagre (univ : Set L) ∧ ¬ SelectionPrinciples.Hurewicz L := by
  classical
  have hRoth : CoverGames.Wins .point .one .sequence L := by
    have _ : Nonempty L := by
      by_contra hem
      exact hL_unc (Set.countable_empty.mono (fun x hx ↦ (hem ⟨⟨x, hx⟩⟩).elim))
    apply wins_rothberger_of_choices
    intro U hU
    obtain ⟨d, hd⟩ := TopologicalSpace.exists_dense_seq L
    have hpick : ∀ n (x : L), ∃ u ∈ U n, x ∈ u := fun n x ↦ by
      obtain ⟨u, hu, hxu⟩ := (hU n).2.2.2 {x} ⟨x, rfl⟩
      exact ⟨u, hu, hxu (mem_singleton x)⟩
    choose f hf hmem using hpick
    let V : Set L := ⋃ n, f (2 * n) (d n)
    have hVo : IsOpen V := isOpen_iUnion fun n ↦ (hU _).2.1 _ (hf _ _)
    have hVd : Dense V := hd.mono <| by
      rintro _ ⟨n, rfl⟩
      exact mem_iUnion.mpr ⟨n, hmem _ _⟩
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.mp hVo
    have hRem_nwd : IsNowhereDense (closure L \ W) := by
      have hcl : IsClosed (closure L \ W) := isClosed_closure.sdiff hWo
      rw [IsNowhereDense, hcl.closure_eq]
      apply Set.eq_empty_of_forall_notMem
      intro y hy
      have hy_cl : y ∈ closure L := (interior_subset hy).1
      obtain ⟨z, hzInt, hzL⟩ := mem_closure_iff.mp hy_cl _ isOpen_interior hy
      have hO_L : IsOpen ((Subtype.val : L → ℕ → ℕ) ⁻¹' interior (closure L \ W)) :=
        isOpen_interior.preimage continuous_subtypeVal
      obtain ⟨w, hwInt, hwV⟩ := hVd.inter_open_nonempty _ hO_L ⟨⟨z, hzL⟩, hzInt⟩
      have hwW : w.val ∈ W := by
        have : w ∈ (Subtype.val : L → ℕ → ℕ) ⁻¹' W := hWpre.symm ▸ hwV
        exact this
      exact (interior_subset hwInt).2 hwW
    have hRem_cnt : (Vᶜ : Set L).Countable := by
      have hsub : (Subtype.val : L → ℕ → ℕ) '' (Vᶜ) ⊆ L ∩ (closure L \ W) := by
        rintro _ ⟨x, hxV, rfl⟩
        refine ⟨x.property, subset_closure x.property, fun hxW ↦ hxV ?_⟩
        rw [← hWpre]; exact hxW
      have himg_cnt : ((Subtype.val : L → ℕ → ℕ) '' Vᶜ).Countable :=
        (hL_meag _ hRem_nwd.isMeagre).mono hsub
      exact (himg_cnt.preimage Subtype.val_injective).mono (subset_preimage_image _ _)
    obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp hRem_cnt
    refine ⟨fun n ↦ f n (if n % 2 = 0 then d (n / 2) else g (n / 2)), fun n ↦ hf n _, fun x ↦ ?_⟩
    by_cases hx : x ∈ V
    · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
      exact ⟨2 * n, by simpa using hn⟩
    · obtain ⟨n, rfl⟩ := hg hx
      refine ⟨2 * n + 1, ?_⟩
      simp only [show (2 * n + 1) % 2 ≠ 0 by omega, ite_false,
        show (2 * n + 1) / 2 = n by omega]
      exact hmem _ _
  have hSec : ¬ IsMeagre (univ : Set L) := fun hLm ↦ by
    rw [isMeagre_iff_countable_union_isNowhereDense] at hLm
    obtain ⟨ℱ, hℱ_nwd, hℱ_cnt, hℱ_cov⟩ := hLm
    have hImg_nwd : ∀ F ∈ ℱ, IsNowhereDense ((Subtype.val : L → ℕ → ℕ) '' F) := fun F hF ↦ by
      rw [IsNowhereDense]
      apply Set.eq_empty_of_forall_notMem
      intro y hy
      obtain ⟨z, hzInt, ⟨w, _, rfl⟩⟩ := mem_closure_iff.mp (interior_subset hy) _ isOpen_interior hy
      have hOpen_L : IsOpen ((Subtype.val : L → ℕ → ℕ) ⁻¹' interior
          (closure ((Subtype.val : L → ℕ → ℕ) '' F))) :=
        isOpen_interior.preimage continuous_subtypeVal
      have hSub_L : (Subtype.val : L → ℕ → ℕ) ⁻¹' interior
          (closure ((Subtype.val : L → ℕ → ℕ) '' F)) ⊆ closure F := fun v hv ↦ by
        rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
        change v.val ∈ closure ((Subtype.val : L → ℕ → ℕ) '' F)
        exact interior_subset hv
      have hw_int : w ∈ interior (closure F) := interior_maximal hSub_L hOpen_L hzInt
      rw [hℱ_nwd F hF] at hw_int
      exact hw_int
    have hL_sub : L ⊆ ⋃ F ∈ ℱ, (Subtype.val : L → ℕ → ℕ) '' F := fun x hx ↦ by
      obtain ⟨F, hF, hxF⟩ := mem_sUnion.mp (hℱ_cov (mem_univ (⟨x, hx⟩ : L)))
      exact mem_biUnion hF ⟨⟨x, hx⟩, hxF, rfl⟩
    have hL_meag_self : IsMeagre L :=
      (isMeagre_biUnion hℱ_cnt fun F hF ↦ (hImg_nwd F hF).isMeagre).mono hL_sub
    exact hL_unc (by simpa [inter_self] using hL_meag L hL_meag_self)
  have hNotHur : ¬ SelectionPrinciples.Hurewicz L := by
    apply SelectionPrinciples.not_hurewicz_of_unbounded
    intro hBdd
    exact hL_unc (by simpa [inter_self] using hL_meag L (isMeagre_of_isEventuallyBounded hBdd))
  exact ⟨hRoth, hSec, hNotHur⟩

/-- **Luzin-set topological profile**: `ExistsLuzinSet` yields a crowded subspace of `ℕ → ℕ` of
cardinality `ℵ₁` that is Rothberger (hence Menger) and of second category in itself, yet not
Hurewicz. -/
theorem existsLuzinSet_exists_crowded_rothberger_secondCategory_not_hurewicz
    (hL : ExistsLuzinSet) :
    ∃ S : Set (ℕ → ℕ), #S = Cardinal.aleph 1 ∧ ¬ HasIsolatedPoint S ∧
      CoverGames.Wins .point .one .sequence S ∧
      ¬ IsMeagre (univ : Set S) ∧ ¬ SelectionPrinciples.Hurewicz S := by
  classical
  obtain ⟨L₀, hL₀_unc, hL₀_meag⟩ := hL
  have hle_L₀ : Cardinal.aleph 1 ≤ #L₀ := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt
      (lt_of_not_ge fun h ↦ hL₀_unc (Cardinal.le_aleph0_iff_set_countable.mp h))
  obtain ⟨L₁, hL₁_sub, hL₁_card⟩ := Cardinal.le_mk_iff_exists_subset.mp hle_L₀
  obtain ⟨B, hB_cnt, _, hB_basis⟩ := TopologicalSpace.exists_countable_basis (ℕ → ℕ)
  let Bc : Set (Set (ℕ → ℕ)) := {U ∈ B | (L₁ ∩ U).Countable}
  let W : Set (ℕ → ℕ) := ⋃ U ∈ Bc, U
  have hL₁W_cnt : (L₁ ∩ W).Countable := by
    have heq : L₁ ∩ W = ⋃ U ∈ Bc, (L₁ ∩ U) := by ext x; simp [W]
    rw [heq]
    exact (hB_cnt.mono (s₁ := Bc) fun _ h ↦ h.1).biUnion fun _ h ↦ h.2
  let S : Set (ℕ → ℕ) := L₁ \ W
  have hS_unc : ¬ S.Countable := fun hSc ↦ by
    have hL₁_cnt : L₁.Countable := (hSc.union hL₁W_cnt).mono fun x hx ↦
      if hxW : x ∈ W then Or.inr ⟨hx, hxW⟩ else Or.inl ⟨hx, hxW⟩
    have hle : #L₁ ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hL₁_cnt
    rw [hL₁_card] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  have hS_card : #S = Cardinal.aleph 1 := by
    apply le_antisymm
    · exact (Cardinal.mk_le_mk_of_subset sdiff_subset).trans hL₁_card.le
    · rw [← Cardinal.succ_aleph0]
      exact Order.succ_le_of_lt
        (lt_of_not_ge fun h ↦ hS_unc (Cardinal.le_aleph0_iff_set_countable.mp h))
  have hS_meag : ∀ M : Set (ℕ → ℕ), IsMeagre M → (S ∩ M).Countable := fun M hM ↦
    (hL₀_meag M hM).mono (inter_subset_inter_left M (sdiff_subset.trans hL₁_sub))
  have hS_noIso : ¬ HasIsolatedPoint S := by
    rintro ⟨x, hxOpen⟩
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hxOpen
    have hxV : x.val ∈ V := by
      have : x ∈ (Subtype.val : S → ℕ → ℕ) ⁻¹' V := hVeq.symm ▸ mem_singleton x
      exact this
    obtain ⟨U, hUB, hxU, hUV⟩ := hB_basis.mem_nhds_iff.mp (hVo.mem_nhds hxV)
    have hSU_cnt : (S ∩ U).Countable := by
      refine (countable_singleton x.val).mono fun y ⟨hyS, hyU⟩ ↦ ?_
      have hyV : (⟨y, hyS⟩ : S) ∈ (Subtype.val : S → ℕ → ℕ) ⁻¹' V := hUV hyU
      rw [hVeq, mem_singleton_iff] at hyV
      exact congrArg Subtype.val hyV
    have hL₁U_cnt : (L₁ ∩ U).Countable := (hSU_cnt.union hL₁W_cnt).mono fun y ⟨hy1, hyU⟩ ↦
      if hyW : y ∈ W then Or.inr ⟨hy1, hyW⟩ else Or.inl ⟨⟨hy1, hyW⟩, hyU⟩
    have hxW : x.val ∈ W :=
      mem_biUnion (show U ∈ {U ∈ B | (L₁ ∩ U).Countable} from ⟨hUB, hL₁U_cnt⟩) hxU
    exact x.property.2 hxW
  obtain ⟨hRoth, hSec, hNotHur⟩ := luzin_baire_properties hS_unc hS_meag
  exact ⟨S, hS_card, hS_noIso, hRoth, hSec, hNotHur⟩

/-- Every Sierpiński set in `ℝ` is Hurewicz (hence Menger). -/
theorem isHurewicz_of_isSierpinskiSet {S : Set ℝ} (hS : IsSierpinskiSet S) :
    SelectionPrinciples.Hurewicz S := by
  classical
  intro 𝒰 h𝒰 hnofin
  have hleg : ∀ n, CoverGames.Legal .point (𝒰 n) := fun n ↦
    ⟨(h𝒰 n).nonempty, (h𝒰 n).isOpen, fun hc ↦ (hc rfl).elim,
      fun s hs ↦ by
        obtain ⟨x, rfl⟩ := hs
        obtain ⟨u, hu, hxu⟩ := (h𝒰 n).covers x
        exact ⟨u, hu, singleton_subset_iff.mpr hxu⟩⟩
  choose u hu hucov using fun n ↦ exists_nat_subcover_of_lindelof (𝒰 n) (hleg n)
  choose W hWo hWpre using fun n k ↦ isOpen_induced_iff.mp ((h𝒰 n).isOpen _ (hu n k))
  let G (n : ℕ) : Set ℝ := ⋃ k : ℕ, W n k
  have happrox : ∀ n m : ℕ, ∃ K : ℕ,
      volume ((G n ∩ Icc (-(m : ℝ)) (m : ℝ)) \ ⋃ k ≤ K, W n k) ≤
        ENNReal.ofReal ((1 / 2 : ℝ) ^ (n + m + 1)) := by
    intro n m
    let I : Set ℝ := Icc (-(m : ℝ)) (m : ℝ)
    let A (K : ℕ) : Set ℝ := (G n ∩ I) \ ⋃ k ≤ K, W n k
    have hA_meas (K : ℕ) : MeasurableSet (A K) :=
      ((MeasurableSet.iUnion fun k ↦ (hWo n k).measurableSet).inter
        measurableSet_Icc).diff
        (MeasurableSet.iUnion fun k ↦ MeasurableSet.iUnion fun _ ↦ (hWo n k).measurableSet)
    have hA_anti : Antitone A := fun a b hab ↦
      sdiff_subset_sdiff_right fun x hx ↦ by
        obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp hx
        exact mem_iUnion₂.mpr ⟨k, le_trans hk hab, hxk⟩
    have hA_fin : volume (A 0) ≠ ⊤ := ne_top_of_le_ne_top
      (by rw [Real.volume_Icc]; exact ENNReal.ofReal_ne_top)
      (measure_mono (sdiff_subset.trans inter_subset_right))
    have hA_inter : (⋂ K : ℕ, A K) = ∅ := by
      ext x
      simp only [mem_iInter, mem_empty_iff_false, iff_false]
      intro hx
      obtain ⟨k, hxk⟩ := mem_iUnion.mp (hx 0).1.1
      exact (hx k).2 (mem_iUnion₂.mpr ⟨k, le_refl k, hxk⟩)
    have htend : Tendsto (fun K ↦ volume (A K)) atTop (𝓝 0) := by
      have h := MeasureTheory.tendsto_measure_iInter_atTop
        (fun K ↦ (hA_meas K).nullMeasurableSet) hA_anti ⟨0, hA_fin⟩
      simpa [hA_inter, Function.comp_def] using h
    have hpos : (0 : ℝ≥0∞) < ENNReal.ofReal ((1 / 2 : ℝ) ^ (n + m + 1)) :=
      ENNReal.ofReal_pos.mpr (by positivity)
    obtain ⟨K, hK⟩ := (htend.eventually (gt_mem_nhds hpos)).exists
    exact ⟨K, hK.le⟩
  choose K hK using happrox
  let Kmax (n : ℕ) : ℕ := (Finset.range (n + 1)).sup (K n)
  let V (n : ℕ) : Set ℝ := ⋃ k ≤ Kmax n, W n k
  let E (m : ℕ) : Set ℝ :=
    ⋂ N : ℕ, ⋃ n ≥ max N m, ((G n ∩ Icc (-(m : ℝ)) (m : ℝ)) \ V n)
  have hE_zero (m : ℕ) : volume (E m) = 0 := by
    apply le_antisymm _ bot_le
    suffices hle : ∀ N : ℕ, volume (E m) ≤ ENNReal.ofReal ((1 / 2 : ℝ) ^ (N + m)) by
      by_contra hpos
      have hgt : (0 : ℝ≥0∞) < volume (E m) := pos_iff_ne_zero.mpr fun h ↦ hpos (le_of_eq h)
      have hfin : volume (E m) ≠ ⊤ := ne_top_of_le_ne_top ENNReal.ofReal_ne_top (hle 0)
      have hreal : 0 < (volume (E m)).toReal := ENNReal.toReal_pos hgt.ne' hfin
      obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hreal (by norm_num : (1 / 2 : ℝ) < 1)
      have h1 := ENNReal.toReal_mono ENNReal.ofReal_ne_top (hle N)
      rw [ENNReal.toReal_ofReal (by positivity)] at h1
      have hpow : (1 / 2 : ℝ) ^ (N + m) ≤ (1 / 2 : ℝ) ^ N :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_add_right N m)
      linarith
    intro N
    calc volume (E m)
        ≤ volume (⋃ n ≥ max N m, ((G n ∩ Icc (-(m : ℝ)) (m : ℝ)) \ V n)) :=
          measure_mono (iInter_subset _ N)
      _ = volume (⋃ k : ℕ, ((G (max N m + k) ∩ Icc (-(m : ℝ)) (m : ℝ)) \ V (max N m + k))) := by
          congr 1; ext x; simp only [mem_iUnion]
          constructor
          · rintro ⟨n, hn, hx⟩; exact ⟨n - max N m, by rwa [Nat.add_sub_of_le hn]⟩
          · rintro ⟨k, hx⟩; exact ⟨max N m + k, Nat.le_add_right _ _, hx⟩
      _ ≤ ∑' k : ℕ, volume ((G (max N m + k) ∩ Icc (-(m : ℝ)) (m : ℝ)) \ V (max N m + k)) :=
          measure_iUnion_le _
      _ ≤ ∑' k : ℕ, ENNReal.ofReal ((1 / 2 : ℝ) ^ (max N m + k + m + 1)) := by
          refine tsum_le_tsum fun k ↦ ?_
          have hmle : m ≤ max N m + k := (le_max_right N m).trans (Nat.le_add_right _ _)
          have hKle : K (max N m + k) m ≤ Kmax (max N m + k) :=
            Finset.le_sup (f := K (max N m + k)) (Finset.mem_range.mpr (Nat.lt_succ_of_le hmle))
          have hsub : (⋃ j ≤ K (max N m + k) m, W (max N m + k) j) ⊆ V (max N m + k) := by
            intro x hx
            obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
            exact mem_iUnion₂.mpr ⟨j, le_trans hj hKle, hxj⟩
          exact (measure_mono (sdiff_subset_sdiff_right hsub)).trans (hK _ m)
      _ = ENNReal.ofReal (∑' k : ℕ, (1 / 2 : ℝ) ^ (max N m + k + m + 1)) := by
          rw [ENNReal.ofReal_tsum_of_nonneg (fun k ↦ by positivity)]
          have hrew : (fun k : ℕ ↦ (1 / 2 : ℝ) ^ (max N m + k + m + 1)) =
              fun k ↦ ((1 / 2 : ℝ) ^ (max N m + m + 1)) * (1 / 2 : ℝ) ^ k := by
            ext k; rw [← pow_add]; congr 1; omega
          rw [hrew]
          exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
      _ ≤ ENNReal.ofReal ((1 / 2 : ℝ) ^ (N + m)) := by
          apply ENNReal.ofReal_le_ofReal
          have hrew : (fun k : ℕ ↦ (1 / 2 : ℝ) ^ (max N m + k + m + 1)) =
              fun k ↦ ((1 / 2 : ℝ) ^ (max N m + m + 1)) * (1 / 2 : ℝ) ^ k := by
            ext k; rw [← pow_add]; congr 1; omega
          rw [hrew, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
          have h1 : ((1 / 2 : ℝ) ^ (max N m + m + 1)) * (1 - 1 / 2)⁻¹ =
              (1 / 2 : ℝ) ^ (max N m + m) := by
            rw [pow_succ]; ring
          rw [h1]
          exact pow_le_pow_of_le_one (by norm_num) (by norm_num)
            (Nat.add_le_add_right (le_max_left N m) m)
  let Eall : Set ℝ := ⋃ m : ℕ, E m
  have hEall_zero : volume Eall = 0 := measure_iUnion_null hE_zero
  have hSE_cnt : (S ∩ Eall).Countable := hS.2 Eall hEall_zero
  obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp hSE_cnt
  have hcover_e : ∀ (n i : ℕ), ∃ s ∈ 𝒰 n, ∀ h : e i ∈ S, (⟨e i, h⟩ : S) ∈ s := fun n i ↦ by
    by_cases hei : e i ∈ S
    · obtain ⟨s, hs, hxs⟩ := (h𝒰 n).covers ⟨e i, hei⟩
      exact ⟨s, hs, fun _ ↦ hxs⟩
    · obtain ⟨s, hs⟩ := (h𝒰 n).nonempty
      exact ⟨s, hs, fun h ↦ (hei h).elim⟩
  choose es hes hmem_es using hcover_e
  let W₀ (n : ℕ) : Finset (Set S) :=
    ((Finset.range (Kmax n + 1)).image (u n)) ∪ ((Finset.range (n + 1)).image (es n))
  have hW₀_sub (n : ℕ) : (W₀ n : Set (Set S)) ⊆ 𝒰 n := by
    intro s hs
    rcases Finset.mem_union.mp hs with h1 | h2
    · obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp h1; exact hu n k
    · obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp h2; exact hes n i
  refine gamma_selection_of_eventually_covered h𝒰 hnofin hW₀_sub fun x ↦ ?_
  by_cases hxE : x.val ∈ Eall
  · obtain ⟨i, hi⟩ := he ⟨x.property, hxE⟩
    refine eventually_atTop.mpr ⟨i, fun n hn ↦ ?_⟩
    have hmem : es n i ∈ W₀ n := Finset.mem_union_right _
      (Finset.mem_image.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), rfl⟩)
    have hx_in : x ∈ es n i := by
      have h1 := hmem_es n i (hi.symm ▸ x.property)
      convert h1 using 1; exact Subtype.ext hi.symm
    exact mem_sUnion.mpr ⟨es n i, hmem, hx_in⟩
  · obtain ⟨m, hm⟩ := exists_nat_ge |x.val|
    have hxI : x.val ∈ Icc (-(m : ℝ)) (m : ℝ) := abs_le.mp hm
    have hx_notEm : x.val ∉ E m := fun h ↦ hxE (mem_iUnion.mpr ⟨m, h⟩)
    simp only [E, mem_iInter, mem_iUnion, Set.mem_sdiff, not_forall, not_exists, not_and, not_not]
      at hx_notEm
    obtain ⟨N, hN⟩ := hx_notEm
    refine eventually_atTop.mpr ⟨max N m, fun n hn ↦ ?_⟩
    have hxG : x.val ∈ G n := by
      obtain ⟨k, hxk⟩ := hucov n x
      rw [← hWpre n k] at hxk
      exact mem_iUnion.mpr ⟨k, hxk⟩
    have hxV : x.val ∈ V n := hN n hn ⟨hxG, hxI⟩
    obtain ⟨k, hk, hxkW⟩ := mem_iUnion₂.mp hxV
    have hu_in : u n k ∈ W₀ n := Finset.mem_union_left _
      (Finset.mem_image.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hk), rfl⟩)
    exact mem_sUnion.mpr ⟨u n k, hu_in, hWpre n k ▸ hxkW⟩

/-- Every Hurewicz space is Menger (in the `CoverGames` sense). -/
theorem coverGames_menger_of_hurewicz {X : Type u} [TopologicalSpace X]
    (hH : SelectionPrinciples.Hurewicz X) : CoverGames.Wins .point .fin .sequence X := by
  classical
  apply wins_menger_of_choices
  intro U hU
  by_cases hfin : ∃ n, ∃ F : Finset (Set X), (F : Set (Set X)) ⊆ U n ∧ ⋃₀ (F : Set (Set X)) = univ
  · obtain ⟨n₀, F₀, hF₀sub, hF₀cov⟩ := hfin
    refine ⟨fun n ↦ if n = n₀ then F₀ else ∅, fun n ↦ ?_, fun x ↦ ?_⟩
    · dsimp only
      split_ifs with h
      · subst h; exact hF₀sub
      · simp
    · have hx : x ∈ ⋃₀ (F₀ : Set (Set X)) := by rw [hF₀cov]; trivial
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hx
      exact ⟨n₀, u, by simpa using hu, hxu⟩
  · push Not at hfin
    have h𝒰 : ∀ n, SelectionPrinciples.IsOpenCover (U n) := fun n ↦
      ⟨⟨(hU n).1, fun x ↦ by
          obtain ⟨u, hu, hxu⟩ := (hU n).2.2.2 {x} ⟨x, rfl⟩
          exact ⟨u, hu, hxu (mem_singleton x)⟩,
        fun huniv ↦ hfin n {univ} (by simpa using huniv) (by simp)⟩,
        (hU n).2.1⟩
    obtain ⟨F, hFsub, hγ⟩ := hH U h𝒰 hfin
    refine ⟨F, hFsub, fun x ↦ ?_⟩
    obtain ⟨_, ⟨n, rfl⟩, hxn⟩ := hγ.1.covers x
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hxn
    exact ⟨n, u, hu, hxu⟩

/-- Every crowded Sierpiński set in `ℝ` is meagre in itself (of first category). -/
theorem isMeagre_univ_of_crowded_isSierpinskiSet {S : Set ℝ}
    (hS : IsSierpinskiSet S) (hno : ¬ HasIsolatedPoint S) :
    IsMeagre (univ : Set S) := by
  classical
  have _ : Nonempty S := by
    by_contra hem
    exact hS.1 (Set.countable_empty.mono fun x hx ↦ (hem ⟨⟨x, hx⟩⟩).elim)
  obtain ⟨d, hd⟩ := TopologicalSpace.exists_dense_seq S
  let U (n : ℕ) : Set ℝ := ⋃ k : ℕ, Metric.ball (d k).val ((1 / 2 : ℝ) ^ (n + k + 2))
  have hUo (n : ℕ) : IsOpen (U n) := isOpen_iUnion fun _ ↦ Metric.isOpen_ball
  have hUmeas (n : ℕ) : volume (U n) ≤ ENNReal.ofReal ((1 / 2 : ℝ) ^ n) := by
    calc volume (U n)
        ≤ ∑' k : ℕ, volume (Metric.ball (d k).val ((1 / 2 : ℝ) ^ (n + k + 2))) :=
          measure_iUnion_le _
      _ = ∑' k : ℕ, ENNReal.ofReal (2 * (1 / 2 : ℝ) ^ (n + k + 2)) := by
          congr 1; ext k; exact Real.volume_ball _ _
      _ = ENNReal.ofReal (∑' k : ℕ, 2 * (1 / 2 : ℝ) ^ (n + k + 2)) := by
          rw [ENNReal.ofReal_tsum_of_nonneg (fun k ↦ by positivity)]
          have hrew : (fun k : ℕ ↦ 2 * (1 / 2 : ℝ) ^ (n + k + 2)) =
              fun k ↦ ((1 / 2 : ℝ) ^ (n + 1)) * (1 / 2 : ℝ) ^ k := by
            ext k; rw [show n + k + 2 = (n + 1) + k + 1 by omega, pow_succ, pow_add]; ring
          rw [hrew]
          exact (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left _
      _ = ENNReal.ofReal ((1 / 2 : ℝ) ^ n) := by
          congr 1
          have hrew : (fun k : ℕ ↦ 2 * (1 / 2 : ℝ) ^ (n + k + 2)) =
              fun k ↦ ((1 / 2 : ℝ) ^ (n + 1)) * (1 / 2 : ℝ) ^ k := by
            ext k; rw [show n + k + 2 = (n + 1) + k + 1 by omega, pow_succ, pow_add]; ring
          rw [hrew, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
          rw [pow_succ]; ring
  let G : Set ℝ := ⋂ n : ℕ, U n
  have hG_zero : volume G = 0 := by
    apply le_antisymm _ bot_le
    by_contra hpos
    have hgt : (0 : ℝ≥0∞) < volume G := pos_iff_ne_zero.mpr fun h ↦ hpos (le_of_eq h)
    have hfin : volume G ≠ ⊤ := ne_top_of_le_ne_top ENNReal.ofReal_ne_top
      ((measure_mono (iInter_subset U 0)).trans (hUmeas 0))
    have hreal : 0 < (volume G).toReal := ENNReal.toReal_pos hgt.ne' hfin
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hreal (by norm_num : (1 / 2 : ℝ) < 1)
    have h1 := ENNReal.toReal_mono ENNReal.ofReal_ne_top
      ((measure_mono (iInter_subset U n)).trans (hUmeas n))
    rw [ENNReal.toReal_ofReal (by positivity)] at h1
    linarith
  have hSG_cnt : ((Subtype.val : S → ℝ) ⁻¹' G).Countable := by
    have himg : (Subtype.val : S → ℝ) '' ((Subtype.val : S → ℝ) ⁻¹' G) ⊆ S ∩ G := by
      rintro _ ⟨x, hx, rfl⟩; exact ⟨x.property, hx⟩
    exact (((hS.2 G hG_zero).mono himg).preimage Subtype.val_injective).mono
      (subset_preimage_image _ _)
  have hpt_nwd : ∀ x : S, IsNowhereDense ({x} : Set S) := fun x ↦ by
    rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_eq_empty_iff_dense_compl]
    intro y
    rw [mem_closure_iff]
    intro O hOo hyO
    by_cases hyx : y = x
    · subst hyx
      have hne : (O \ {y}).Nonempty := by
        by_contra hem
        rw [Set.not_nonempty_iff_eq_empty, sdiff_eq_empty] at hem
        exact hno ⟨y, (subset_antisymm hem (singleton_subset_iff.mpr hyO)) ▸ hOo⟩
      obtain ⟨z, hzO, hzy⟩ := hne
      exact ⟨z, hzO, hzy⟩
    · exact ⟨y, hyO, hyx⟩
  have hSG_meag : IsMeagre ((Subtype.val : S → ℝ) ⁻¹' G) := by
    rw [← biUnion_of_singleton ((Subtype.val : S → ℝ) ⁻¹' G)]
    exact isMeagre_biUnion hSG_cnt fun x _ ↦ (hpt_nwd x).isMeagre
  have hComp_nwd : ∀ n, IsNowhereDense (((Subtype.val : S → ℝ) ⁻¹' U n)ᶜ) := fun n ↦ by
    have hopen : IsOpen ((Subtype.val : S → ℝ) ⁻¹' U n) :=
      (hUo n).preimage continuous_subtypeVal
    have hdense : Dense ((Subtype.val : S → ℝ) ⁻¹' U n) := hd.mono <| by
      rintro _ ⟨k, rfl⟩
      exact mem_iUnion.mpr ⟨k, Metric.mem_ball_self (by positivity)⟩
    exact (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hopen, hdense⟩).2
  have huniv_sub : (univ : Set S) ⊆
      ((Subtype.val : S → ℝ) ⁻¹' G) ∪ ⋃ n : ℕ, ((Subtype.val : S → ℝ) ⁻¹' U n)ᶜ := by
    intro x _
    by_cases hx : x.val ∈ G
    · exact Or.inl hx
    · simp only [G, mem_iInter, not_forall] at hx
      obtain ⟨n, hn⟩ := hx
      exact Or.inr (mem_iUnion.mpr ⟨n, hn⟩)
  exact (hSG_meag.union (isMeagre_iUnion fun n ↦ (hComp_nwd n).isMeagre)).mono huniv_sub

/-- No Sierpiński set in `ℝ` is `σ`-compact. -/
theorem not_sigmaCompactSpace_of_isSierpinskiSet {S : Set ℝ} (hS : IsSierpinskiSet S) :
    ¬ SigmaCompactSpace S := by
  classical
  intro hSig
  have hex : ∃ n : ℕ, ¬ (compactCovering S n).Countable := by
    by_contra! hall
    have huniv_cnt : (univ : Set S).Countable := by
      rw [← iUnion_compactCovering S]
      exact countable_iUnion hall
    have hScnt : S.Countable := by
      have hEq : (Subtype.val : S → ℝ) '' (univ : Set S) = S := by simp
      rw [← hEq]
      exact huniv_cnt.image _
    exact hS.1 hScnt
  obtain ⟨n, hKn_unc⟩ := hex
  let K : Set ℝ := Subtype.val '' compactCovering S n
  have hKcpt : IsCompact K := (isCompact_compactCovering S n).image continuous_subtypeVal
  have hKsub : K ⊆ S := by rintro _ ⟨x, _, rfl⟩; exact x.property
  have hK_unc : ¬ K.Countable := fun hcnt ↦
    hKn_unc ((hcnt.preimage Subtype.val_injective).mono (subset_preimage_image _ _))
  obtain ⟨B, hB_cnt, _, hB_basis⟩ := TopologicalSpace.exists_countable_basis ℝ
  let Bc : Set (Set ℝ) := {U ∈ B | (K ∩ U).Countable}
  let W : Set ℝ := ⋃ U ∈ Bc, U
  have hWo : IsOpen W := isOpen_biUnion fun U hU ↦ hB_basis.isOpen hU.1
  have hKW_cnt : (K ∩ W).Countable := by
    have heq : K ∩ W = ⋃ U ∈ Bc, (K ∩ U) := by ext x; simp [W]
    rw [heq]
    exact (hB_cnt.mono (s₁ := Bc) fun _ h ↦ h.1).biUnion fun _ h ↦ h.2
  let P : Set ℝ := K \ W
  have hPcpt : IsCompact P := hKcpt.diff hWo
  have hP_unc : ¬ P.Countable := fun hPc ↦
    hK_unc ((hPc.union hKW_cnt).mono fun x hx ↦
      if hxW : x ∈ W then Or.inr ⟨hx, hxW⟩ else Or.inl ⟨hx, hxW⟩)
  have hP_sierp : IsSierpinskiSet P :=
    ⟨hP_unc, fun N hN ↦ (hS.2 N hN).mono (inter_subset_inter_left N (sdiff_subset.trans hKsub))⟩
  have hP_noIso : ¬ HasIsolatedPoint P := by
    rintro ⟨x, hxOpen⟩
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hxOpen
    have hxV : x.val ∈ V := by
      have : x ∈ (Subtype.val : P → ℝ) ⁻¹' V := hVeq.symm ▸ mem_singleton x
      exact this
    obtain ⟨U, hUB, hxU, hUV⟩ := hB_basis.mem_nhds_iff.mp (hVo.mem_nhds hxV)
    have hPU_cnt : (P ∩ U).Countable := by
      refine (countable_singleton x.val).mono fun y ⟨hyP, hyU⟩ ↦ ?_
      have hyV : (⟨y, hyP⟩ : P) ∈ (Subtype.val : P → ℝ) ⁻¹' V := hUV hyU
      rw [hVeq, mem_singleton_iff] at hyV
      exact congrArg Subtype.val hyV
    have hKU_cnt : (K ∩ U).Countable := (hPU_cnt.union hKW_cnt).mono fun y ⟨hyK, hyU⟩ ↦
      if hyW : y ∈ W then Or.inr ⟨hyK, hyW⟩ else Or.inl ⟨⟨hyK, hyW⟩, hyU⟩
    have hxW : x.val ∈ W :=
      mem_biUnion (show U ∈ {U ∈ B | (K ∩ U).Countable} from ⟨hUB, hKU_cnt⟩) hxU
    exact x.property.2 hxW
  have _ : CompactSpace P := isCompact_iff_compactSpace.mp hPcpt
  have _ : Nonempty P := by
    by_contra hem
    exact hP_unc (Set.countable_empty.mono fun x hx ↦ (hem ⟨⟨x, hx⟩⟩).elim)
  have hP_meag : IsMeagre (univ : Set P) :=
    isMeagre_univ_of_crowded_isSierpinskiSet hP_sierp hP_noIso
  have hP_not_meag : ¬ IsMeagre (univ : Set P) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    rintro ⟨ℱ, hℱ_nwd, hℱ_cnt, hℱ_cov⟩
    have hEmpty : (⋂ A ∈ ℱ, (closure A)ᶜ) = ∅ := by
      ext x
      simp only [mem_iInter, mem_compl_iff, mem_empty_iff_false, iff_false, not_forall, not_not]
      obtain ⟨A, hAℱ, hxA⟩ := mem_sUnion.mp (hℱ_cov (mem_univ x))
      exact ⟨A, hAℱ, subset_closure hxA⟩
    have hDense : Dense (⋂ A ∈ ℱ, (closure A)ᶜ) :=
      dense_biInter_of_isOpen (fun A _ ↦ isClosed_closure.isOpen_compl) hℱ_cnt
        (fun A hA ↦ by
          rw [← interior_eq_empty_iff_dense_compl]
          exact hℱ_nwd A hA)
    rw [hEmpty] at hDense
    have h := hDense (Classical.arbitrary P)
    simp at h
  exact hP_not_meag hP_meag

/-- **Sierpiński-set topological profile**: `ExistsSierpinskiSet` yields a crowded subspace of
`ℝ` of cardinality `ℵ₁` that is Hurewicz (hence Menger) and meagre in itself, yet not
Rothberger and not `σ`-compact. -/
theorem existsSierpinskiSet_exists_crowded_hurewicz_firstCategory_not_rothberger
    (hS : ExistsSierpinskiSet) :
    ∃ S : Set ℝ, #S = Cardinal.aleph 1 ∧ ¬ HasIsolatedPoint S ∧
      SelectionPrinciples.Hurewicz S ∧ CoverGames.Wins .point .fin .sequence S ∧
      IsMeagre (univ : Set S) ∧ ¬ CoverGames.Wins .point .one .sequence S ∧
      ¬ SigmaCompactSpace S := by
  classical
  obtain ⟨S₀, hS₀_unc, hS₀_null⟩ := hS
  have hle_S₀ : Cardinal.aleph 1 ≤ #S₀ := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt
      (lt_of_not_ge fun h ↦ hS₀_unc (Cardinal.le_aleph0_iff_set_countable.mp h))
  obtain ⟨S₁, hS₁_sub, hS₁_card⟩ := Cardinal.le_mk_iff_exists_subset.mp hle_S₀
  obtain ⟨B, hB_cnt, _, hB_basis⟩ := TopologicalSpace.exists_countable_basis ℝ
  let Bc : Set (Set ℝ) := {U ∈ B | (S₁ ∩ U).Countable}
  let W : Set ℝ := ⋃ U ∈ Bc, U
  have hS₁W_cnt : (S₁ ∩ W).Countable := by
    have heq : S₁ ∩ W = ⋃ U ∈ Bc, (S₁ ∩ U) := by ext x; simp [W]
    rw [heq]
    exact (hB_cnt.mono (s₁ := Bc) fun _ h ↦ h.1).biUnion fun _ h ↦ h.2
  let S : Set ℝ := S₁ \ W
  have hS_unc : ¬ S.Countable := fun hSc ↦ by
    have hS₁_cnt : S₁.Countable := (hSc.union hS₁W_cnt).mono fun x hx ↦
      if hxW : x ∈ W then Or.inr ⟨hx, hxW⟩ else Or.inl ⟨hx, hxW⟩
    have hle : #S₁ ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.mpr hS₁_cnt
    rw [hS₁_card] at hle
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  have hS_card : #S = Cardinal.aleph 1 := by
    apply le_antisymm
    · exact (Cardinal.mk_le_mk_of_subset sdiff_subset).trans hS₁_card.le
    · rw [← Cardinal.succ_aleph0]
      exact Order.succ_le_of_lt
        (lt_of_not_ge fun h ↦ hS_unc (Cardinal.le_aleph0_iff_set_countable.mp h))
  have hS_sierp : IsSierpinskiSet S :=
    ⟨hS_unc, fun N hN ↦
      (hS₀_null N hN).mono (inter_subset_inter_left N (sdiff_subset.trans hS₁_sub))⟩
  have hS_noIso : ¬ HasIsolatedPoint S := by
    rintro ⟨x, hxOpen⟩
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hxOpen
    have hxV : x.val ∈ V := by
      have : x ∈ (Subtype.val : S → ℝ) ⁻¹' V := hVeq.symm ▸ mem_singleton x
      exact this
    obtain ⟨U, hUB, hxU, hUV⟩ := hB_basis.mem_nhds_iff.mp (hVo.mem_nhds hxV)
    have hSU_cnt : (S ∩ U).Countable := by
      refine (countable_singleton x.val).mono fun y ⟨hyS, hyU⟩ ↦ ?_
      have hyV : (⟨y, hyS⟩ : S) ∈ (Subtype.val : S → ℝ) ⁻¹' V := hUV hyU
      rw [hVeq, mem_singleton_iff] at hyV
      exact congrArg Subtype.val hyV
    have hS₁U_cnt : (S₁ ∩ U).Countable := (hSU_cnt.union hS₁W_cnt).mono fun y ⟨hy1, hyU⟩ ↦
      if hyW : y ∈ W then Or.inr ⟨hy1, hyW⟩ else Or.inl ⟨⟨hy1, hyW⟩, hyU⟩
    have hxW : x.val ∈ W :=
      mem_biUnion (show U ∈ {U ∈ B | (S₁ ∩ U).Countable} from ⟨hUB, hS₁U_cnt⟩) hxU
    exact x.property.2 hxW
  have hHur : SelectionPrinciples.Hurewicz S := isHurewicz_of_isSierpinskiSet hS_sierp
  have hMeng : CoverGames.Wins .point .fin .sequence S := coverGames_menger_of_hurewicz hHur
  have hFirst : IsMeagre (univ : Set S) :=
    isMeagre_univ_of_crowded_isSierpinskiSet hS_sierp hS_noIso
  have hNotRoth : ¬ CoverGames.Wins .point .one .sequence S := fun hR ↦ by
    have hvol : volume S = 0 := volume_eq_zero_of_rothberger_real hR
    exact hS_unc (by simpa [inter_self] using hS_sierp.2 S hvol)
  have hNotSig : ¬ SigmaCompactSpace S := not_sigmaCompactSpace_of_isSierpinskiSet hS_sierp
  exact ⟨S, hS_card, hS_noIso, hHur, hMeng, hFirst, hNotRoth, hNotSig⟩

/-! ### Refutation of `CompactHausdorff.Cohen.Hypothesis` under `♦` -/

/-- Jensen's diamond principle refutes the two-column principle with coded initial families
(`CompactHausdorff.Cohen.Hypothesis`), witnessed by Fedorchuk's 1975 separable compactum of size
`2 ^ 𝔠` containing no copy of `βℕ`. -/
theorem not_cohenTwoColumns_of_diamond (hD : OrdinalCombinatorics.Diamond) :
    ¬ CompactHausdorff.Cohen.Hypothesis := fun hM ↦ by
  have _ : SeparableSpace (Fedorchuk.Space hD) := by
    have hHS := Fedorchuk.instHereditarilySeparableSpace hD
    have _ : SeparableSpace (univ : Set (Fedorchuk.Space hD)) := hHS.out univ
    have hd : DenseRange
        (Subtype.val : ↑(univ : Set (Fedorchuk.Space hD)) → Fedorchuk.Space hD) := by
      simp [DenseRange]
    exact hd.separableSpace continuous_subtypeVal
  have hbeta := CompactHausdorff.Cohen.containsBetaNat hM
    (X := Fedorchuk.Space hD) (Fedorchuk.not_cardinalityAtMostContinuum (h := hD))
  exact Fedorchuk.not_containsBetaNat hD hbeta

end TopologyByExample.CohenAndRandomTopology
