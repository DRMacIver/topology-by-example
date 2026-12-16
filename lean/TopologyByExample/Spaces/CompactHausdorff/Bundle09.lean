/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.CompactHausdorff.Bundle02
public import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
public import TopologyByExample.Spaces.CompactHausdorffBatch6SLSpaces
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
public import TopologyByExample.Theorems.CompactHausdorff.Bundle02
public import TopologyByExample.Theorems.CompactHausdorff.Bundle06
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.Separation

/-!
# `TopologyByExample.Spaces.CompactHausdorff.Bundle09`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
section _Consolidated_001

/-!
# Irreducible Suslin–Fedorchuk compactum under `ST ∧ 𝔰 = ℵ₁ ∧ 2^{ℵ₁} = 𝔠`

This file has two parts:

1. **ZFC general lemmas** (in `TopologyByExample.CompactHausdorff`):
   * `exists_minimal_closed_surj`: every continuous surjection `f : X → Y` from a compact space
     onto a `T₁` space restricts to an irreducible continuous surjection on a closed subset
     `K ⊆ X`.
   * `ccc_of_irreducible_surj`: an irreducible closed preimage of a ccc compact Hausdorff space
     satisfies the countable chain condition.
   * `not_separable_of_continuous_surj`: a continuous preimage of a non-separable space is
     non-separable.
   * `prod_not_hasNontrivialConvergentSequence`: a product of two spaces with no nontrivial
     convergent sequences has no nontrivial convergent sequence.
   * `ccc_prod_of_separable_right`: the product of a ccc space with a separable space is ccc.
   * `perfectlyNormalSpace_of_completelyNormalSpace_prod_of_infinite_compact` and
     `not_completelyNormalSpace_prod_of_not_perfectlyNormal_right`: Katětov's complete-normality
     obstruction for products with an infinite compact `T₁` factor (requiring no convergent
     sequence, only a non-closed countable subset).

2. **The irreducible Suslin–Fedorchuk compactum `TopologyByExample.IrredSuslinFedorchuk77.Space`**:
   Under `ST` (`SuslinLine.ExistsBinarySouslinTree`), `𝔰 = ℵ₁`, and `2^{ℵ₁} = 𝔠`, we run an
   `ω₁`-stage zero-dimensional Watson pullback-resolution starting from the compact, Hausdorff,
   first-countable, zero-dimensional, ccc, non-separable Suslin base space
   `S₀ = SuslinPartialDoubleArrow.Space hST`. Taking a minimal closed subset `K ⊆ X_{ω₁}`
   surjecting onto `S₀` yields a zero-dimensional compact Hausdorff ccc non-separable space of
   cardinality at most `𝔠` with no nontrivial convergent sequence. Taking its product with
   `Fedorchuk77SepZd.Space hs h2` produces a compact Hausdorff, zero-dimensional, ccc,
   non-separable space of cardinality and weight at most `𝔠` with no nontrivial convergent
   sequence, no copy of `βℕ`, no countable tightness, and failing complete normality.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open scoped Ordinal TopologyByExample

namespace TopologyByExample

open CardinalCharacteristics

/-! ## Part 1: ZFC irreducible-preimage, product `¬Conv`, product `ccc`, and Katětov lemmas -/

namespace CompactHausdorff

section ZfcLemmas

/-- Every continuous surjection `f : X → Y` from a compact space onto a `T₁` space restricts to a
minimal (irreducible) closed subset `K ⊆ X` with `f '' K = Set.univ`. -/
theorem exists_minimal_closed_surj {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T1Space Y] {f : X → Y}
    (hf : Continuous f) (hsurj : Surjective f) :
    ∃ K : Set X, IsClosed K ∧ f '' K = Set.univ ∧
      ∀ K' : Set X, IsClosed K' → K' ⊆ K → f '' K' = Set.univ → K' = K := by
  classical
  let Fam : Set (Set X) := {K : Set X | IsClosed K ∧ f '' K = Set.univ}
  have huniv_mem : Set.univ ∈ Fam := ⟨isClosed_univ, by rw [image_univ, hsurj.range_eq]⟩
  have hchain : ∀ C ⊆ Fam, IsChain (· ⊆ ·) C → ∃ lb ∈ Fam, ∀ K ∈ C, lb ⊆ K := by
    intro C hCFam hCch
    by_cases hCne : C.Nonempty
    · refine ⟨⋂₀ C, ⟨isClosed_sInter fun K hK ↦ (hCFam hK).1, ?_⟩,
        fun K hK ↦ sInter_subset_of_mem hK⟩
      refine eq_univ_iff_forall.2 fun y ↦ ?_
      have hfib_cl : ∀ K : C, IsClosed (K.val ∩ f ⁻¹' {y}) := fun K ↦
        (hCFam K.property).1.inter (isClosed_singleton.preimage hf)
      have hne_iInter : (⋂ K : C, (K.val ∩ f ⁻¹' {y})).Nonempty := by
        refine CompactSpace.iInter_nonempty hfib_cl fun t ↦ ?_
        by_cases ht : t.Nonempty
        · have hmin : ∃ K₀ ∈ t, ∀ K ∈ t, K₀.val ⊆ K.val := by
            induction t using Finset.induction_on with
            | empty => exact False.elim (Finset.not_nonempty_empty ht)
            | insert a s ha ih =>
              by_cases hs : s.Nonempty
              · obtain ⟨b, hbs, hble⟩ := ih hs
                rcases hCch.total a.property b.property with hab | hba
                · refine ⟨a, Finset.mem_insert_self a s, fun K hK ↦ ?_⟩
                  rcases Finset.mem_insert.1 hK with rfl | hKs
                  · exact Subset.rfl
                  · exact hab.trans (hble K hKs)
                · refine ⟨b, Finset.mem_insert_of_mem hbs, fun K hK ↦ ?_⟩
                  rcases Finset.mem_insert.1 hK with rfl | hKs
                  · exact hba
                  · exact hble K hKs
              · rw [Finset.not_nonempty_iff_eq_empty.1 hs]
                exact ⟨a, Finset.mem_singleton_self a, fun K hK ↦ by
                  rw [Finset.mem_singleton.1 hK]⟩
          obtain ⟨K₀, _, hK₀⟩ := hmin
          have hy : y ∈ f '' K₀.val := by rw [(hCFam K₀.property).2]; exact mem_univ y
          obtain ⟨x, hxK₀, hfx⟩ := hy
          exact ⟨x, mem_iInter₂.2 fun K hKt ↦ ⟨hK₀ K hKt hxK₀, hfx⟩⟩
        · rw [Finset.not_nonempty_iff_eq_empty.1 ht]
          obtain ⟨x, _⟩ := hsurj y
          exact ⟨x, by simp⟩
      obtain ⟨x, hx⟩ := hne_iInter
      obtain ⟨K₀, hK₀⟩ := hCne
      have hxC : x ∈ ⋂₀ C := fun K hK ↦ (mem_iInter.1 hx ⟨K, hK⟩).1
      have hfx : f x = y := (mem_iInter.1 hx ⟨K₀, hK₀⟩).2
      exact ⟨x, hxC, hfx⟩
    · exact ⟨Set.univ, huniv_mem, fun K hK ↦ False.elim (hCne ⟨K, hK⟩)⟩
  obtain ⟨K, hKFam, hKmin⟩ := zorn_superset Fam hchain
  refine ⟨K, hKFam.1, hKFam.2, fun K' hK'cl hK'sub hK'surj ↦ ?_⟩
  exact Subset.antisymm hK'sub (hKmin ⟨hK'cl, hK'surj⟩ hK'sub)

/-- An irreducible closed preimage of a compact Hausdorff ccc space satisfies the countable chain
condition. -/
theorem ccc_of_irreducible_surj {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space Y] {f : X → Y} (hf : Continuous f)
    {K : Set X} (hKcl : IsClosed K)
    (hKsurj : f '' K = Set.univ)
    (hKmin : ∀ K' : Set X, IsClosed K' → K' ⊆ K → f '' K' = Set.univ → K' = K)
    (hYccc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hS hdisj
  let V : Set K → Set Y := fun s ↦ (f '' (K \ (Subtype.val '' s)))ᶜ
  have hK'cl : ∀ s ∈ S, IsClosed (K \ (Subtype.val '' s)) := by
    intro s hs
    have hEq : K \ (Subtype.val '' s) = Subtype.val '' (sᶜ : Set K) := by
      ext x
      constructor
      · rintro ⟨hxK, hxn⟩
        refine ⟨⟨x, hxK⟩, fun hxs ↦ hxn ⟨⟨x, hxK⟩, hxs, rfl⟩, rfl⟩
      · rintro ⟨⟨x, hxK⟩, hxs, rfl⟩
        refine ⟨hxK, fun ⟨⟨y, hyK⟩, hys, hyx⟩ ↦ ?_⟩
        have hEq' : (⟨y, hyK⟩ : K) = ⟨x, hxK⟩ := Subtype.ext hyx
        exact hxs (hEq' ▸ hys)
    rw [hEq]
    exact hKcl.isClosedEmbedding_subtypeVal.isClosedMap _ (hS s hs).1.isClosed_compl
  have hVo : ∀ s ∈ S, IsOpen (V s) := fun s hs ↦
    ((hK'cl s hs).isCompact.image hf).isClosed.isOpen_compl
  have hVne : ∀ s ∈ S, (V s).Nonempty := by
    intro s hs
    obtain ⟨⟨x, hxK⟩, hxs⟩ := (hS s hs).2
    have hne : K \ (Subtype.val '' s) ≠ K := by
      intro hEq
      have hmem : x ∈ K \ (Subtype.val '' s) := hEq.symm ▸ hxK
      exact hmem.2 ⟨⟨x, hxK⟩, hxs, rfl⟩
    have hnotuniv : f '' (K \ (Subtype.val '' s)) ≠ Set.univ := fun huniv ↦
      hne (hKmin _ (hK'cl s hs) sdiff_subset huniv)
    exact nonempty_compl.2 hnotuniv
  have hVsub : ∀ (s : Set K) {x : X} (hxK : x ∈ K), f x ∈ V s → (⟨x, hxK⟩ : K) ∈ s := by
    intro s x hxK hfx
    by_contra hxs
    apply hfx
    refine ⟨x, ⟨hxK, ?_⟩, rfl⟩
    rintro ⟨⟨y, hyK⟩, hys, hyx⟩
    have hEq' : (⟨y, hyK⟩ : K) = ⟨x, hxK⟩ := Subtype.ext hyx
    exact hxs (hEq' ▸ hys)
  have hVdisj : ∀ s₁ ∈ S, ∀ s₂ ∈ S, s₁ ≠ s₂ → Disjoint (V s₁) (V s₂) := by
    intro s₁ hs₁ s₂ hs₂ hne
    rw [disjoint_left]
    intro y hy₁ hy₂
    have hy : y ∈ f '' K := by rw [hKsurj]; exact mem_univ y
    obtain ⟨x, hxK, rfl⟩ := hy
    exact (disjoint_left.1 (hdisj hs₁ hs₂ hne)) (hVsub s₁ hxK hy₁) (hVsub s₂ hxK hy₂)
  have hVinj : InjOn V S := by
    intro s₁ hs₁ s₂ hs₂ hEq
    by_contra hne
    obtain ⟨y, hy⟩ := hVne s₁ hs₁
    exact (disjoint_left.1 (hVdisj s₁ hs₁ s₂ hs₂ hne)) hy (hEq ▸ hy)
  have hcnt : (V '' S).Countable := by
    refine hYccc (V '' S) ?_ ?_
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨hVo s hs, hVne s hs⟩
    · rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
      exact hVdisj s₁ hs₁ s₂ hs₂ fun h ↦ hne (congrArg V h)
  exact MapsTo.countable_of_injOn (mapsTo_image V S) hVinj hcnt

/-- A space mapping continuously and surjectively onto a non-separable space is non-separable. -/
theorem not_separable_of_continuous_surj {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : Continuous f) (hsurj : Surjective f)
    (hY : ¬SeparableSpace Y) : ¬SeparableSpace X :=
  fun _ ↦ hY (hsurj.denseRange.separableSpace hf)

/-- Every sequence with infinite range admits a strictly increasing subsequence on which it is
injective. -/
private theorem exists_injective_subseq_of_infinite_range {Z : Type*} {g : ℕ → Z}
    (hinf : (range g).Infinite) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Injective (g ∘ φ) := by
  classical
  have hstep : ∀ (n : ℕ) (prev : Fin n → ℕ),
      ∃ m : ℕ, (∀ k : Fin n, prev k < m) ∧ ∀ k : Fin n, g m ≠ g (prev k) := by
    intro n prev
    let B : ℕ := (Finset.univ.image prev).sup id
    let F : Set Z := range (g ∘ prev)
    have hFfin : F.Finite := Set.finite_range (g ∘ prev)
    have hex : ∃ m : ℕ, B < m ∧ g m ∉ F := by
      by_contra hno
      push Not at hno
      have hsub : range g ⊆ F ∪ (g '' Iic B) := by
        rintro _ ⟨m, rfl⟩
        by_cases hm : B < m
        · exact Or.inl (hno m hm)
        · exact Or.inr ⟨m, not_lt.1 hm, rfl⟩
      exact hinf ((hFfin.union ((Set.finite_le_nat B).image g)).subset hsub)
    obtain ⟨m, hmB, hmF⟩ := hex
    refine ⟨m, fun k ↦ lt_of_le_of_lt ?_ hmB, fun k hEq ↦ hmF ⟨k, hEq.symm⟩⟩
    exact Finset.le_sup (f := id) (Finset.mem_image.2 ⟨k, Finset.mem_univ k, rfl⟩)
  let φ : ℕ → ℕ :=
    WellFounded.fix Nat.lt_wfRel.wf fun n rec ↦
      Classical.choose (hstep n fun k : Fin n ↦ rec k.val k.isLt)
  have hφ_spec : ∀ n : ℕ, (∀ k : Fin n, φ k.val < φ n) ∧ ∀ k : Fin n, g (φ n) ≠ g (φ k.val) := by
    intro n
    have hEq : φ n = Classical.choose (hstep n fun k : Fin n ↦ φ k.val) := by
      dsimp only [φ]
      rw [WellFounded.fix_eq]
    rw [hEq]
    exact Classical.choose_spec (hstep n fun k : Fin n ↦ φ k.val)
  have hmono : StrictMono φ := fun i j hij ↦ (hφ_spec j).1 ⟨i, hij⟩
  have hinj : Injective (g ∘ φ) := by
    intro i j hij
    rcases lt_trichotomy i j with hlt | rfl | hgt
    · exact False.elim ((hφ_spec j).2 ⟨i, hlt⟩ hij.symm)
    · rfl
    · exact False.elim ((hφ_spec i).2 ⟨j, hgt⟩ hij)
  exact ⟨φ, hmono, hinj⟩

/-- If neither `X` nor `Y` has a nontrivial convergent sequence, then `X × Y` has no nontrivial
convergent sequence. -/
theorem prod_not_hasNontrivialConvergentSequence {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : ¬HasNontrivialConvergentSequence X)
    (hY : ¬HasNontrivialConvergentSequence Y) :
    ¬HasNontrivialConvergentSequence (X × Y) := by
  rintro ⟨⟨f, ⟨x, y⟩, hinj, htend⟩⟩
  by_cases h1 : (range (Prod.fst ∘ f)).Infinite
  · obtain ⟨φ, hφmono, hφinj⟩ := exists_injective_subseq_of_infinite_range h1
    have hftend : Tendsto ((Prod.fst ∘ f) ∘ φ) atTop (𝓝 x) :=
      ((continuous_fst.tendsto (x, y)).comp htend).comp hφmono.tendsto_atTop
    exact hX ⟨⟨(Prod.fst ∘ f) ∘ φ, x, hφinj, hftend⟩⟩
  · by_cases h2 : (range (Prod.snd ∘ f)).Infinite
    · obtain ⟨φ, hφmono, hφinj⟩ := exists_injective_subseq_of_infinite_range h2
      have hftend : Tendsto ((Prod.snd ∘ f) ∘ φ) atTop (𝓝 y) :=
        ((continuous_snd.tendsto (x, y)).comp htend).comp hφmono.tendsto_atTop
      exact hY ⟨⟨(Prod.snd ∘ f) ∘ φ, y, hφinj, hftend⟩⟩
    · have hf1 : (range (Prod.fst ∘ f)).Finite := Set.not_infinite.1 h1
      have hf2 : (range (Prod.snd ∘ f)).Finite := Set.not_infinite.1 h2
      have hsub : range f ⊆ range (Prod.fst ∘ f) ×ˢ range (Prod.snd ∘ f) := by
        rintro _ ⟨n, rfl⟩
        exact ⟨⟨n, rfl⟩, ⟨n, rfl⟩⟩
      exact (Set.infinite_range_of_injective hinj) ((hf1.prod hf2).subset hsub)

/-- The product of a space satisfying the countable chain condition with a separable space
satisfies the countable chain condition. -/
theorem ccc_prod_of_separable_right {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeparableSpace Y]
    (hX : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (X × Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  classical
  intro S hSo hSdisj
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense Y
  have hpick : ∀ s : S, ∃ (U : Set X) (d : D),
      IsOpen U ∧ U.Nonempty ∧ ∀ a ∈ U, (a, d.val) ∈ s.val := by
    intro s
    obtain ⟨⟨a, b⟩, hab⟩ := (hSo s.val s.property).2
    obtain ⟨U, V, hUo, hVo, haU, hbV, hUV⟩ :=
      isOpen_prod_iff.1 (hSo s.val s.property).1 a b hab
    obtain ⟨d, hdV, hdD⟩ := hDd.inter_open_nonempty V hVo ⟨b, hbV⟩
    exact ⟨U, ⟨d, hdD⟩, hUo, ⟨a, haU⟩, fun a' ha' ↦ hUV ⟨ha', hdV⟩⟩
  choose U d hUo hUne hUd using hpick
  have hfib : ∀ y : D, {s : S | d s = y}.Countable := by
    intro y
    let T : Set (Set X) := U '' {s : S | d s = y}
    have hdisjU : ∀ s₁ ∈ {s : S | d s = y}, ∀ s₂ ∈ {s : S | d s = y},
        s₁ ≠ s₂ → Disjoint (U s₁) (U s₂) := by
      intro s₁ hs₁ s₂ hs₂ hne
      rw [disjoint_left]
      intro a ha₁ ha₂
      have h1 : (a, y.val) ∈ s₁.val := hs₁ ▸ hUd s₁ a ha₁
      have h2 : (a, y.val) ∈ s₂.val := hs₂ ▸ hUd s₂ a ha₂
      exact (disjoint_left.1 (hSdisj s₁.property s₂.property (Subtype.coe_ne_coe.2 hne))) h1 h2
    have hTc : T.Countable := by
      refine hX T ?_ ?_
      · rintro _ ⟨s, _, rfl⟩
        exact ⟨hUo s, hUne s⟩
      · rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
        exact hdisjU s₁ hs₁ s₂ hs₂ fun h ↦ hne (congrArg U h)
    refine MapsTo.countable_of_injOn (mapsTo_image U _) ?_ hTc
    intro s₁ hs₁ s₂ hs₂ hEq
    by_contra hne
    obtain ⟨a, ha⟩ := hUne s₁
    exact (disjoint_left.1 (hdisjU s₁ hs₁ s₂ hs₂ hne)) ha (hEq ▸ ha)
  have : Countable D := hDc.to_subtype
  have hSc : (Set.univ : Set S).Countable := by
    have hsub : (Set.univ : Set S) ⊆ ⋃ y : D, {s : S | d s = y} := fun s _ ↦
      mem_iUnion.2 ⟨d s, rfl⟩
    exact (Set.countable_iUnion hfib).mono hsub
  exact Set.countable_coe_iff.1 (countable_univ_iff.1 hSc)

/-- Every infinite compact space contains a non-closed countable subset. -/
theorem exists_countable_not_isClosed_of_compact_infinite {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [Infinite Y] :
    ∃ (D : Set Y) (y₀ : Y), D.Countable ∧ y₀ ∈ closure D ∧ y₀ ∉ D := by
  classical
  let f : ℕ → Y := Infinite.natEmbedding Y
  have hf : Injective f := (Infinite.natEmbedding Y).injective
  let D : Set Y := range f
  have hDc : D.Countable := Set.countable_range f
  by_cases hDcl : IsClosed D
  · have hK : IsCompact D := hDcl.isCompact
    have hnot_iso : ∃ y₀ ∈ D, y₀ ∈ closure (D \ {y₀}) := by
      by_contra hall
      push Not at hall
      have hopen : ∀ y : D, ∃ U : Set Y, IsOpen U ∧ y.val ∈ U ∧ U ∩ D = {y.val} := by
        intro y
        have hnotcl : y.val ∉ closure (D \ {y.val}) := hall y.val y.property
        refine ⟨(closure (D \ {y.val}))ᶜ, isClosed_closure.isOpen_compl, hnotcl, ?_⟩
        ext z
        constructor
        · rintro ⟨hz1, hzD⟩
          by_contra hzy
          exact hz1 (subset_closure ⟨hzD, hzy⟩)
        · rintro rfl
          exact ⟨hnotcl, y.property⟩
      choose U hUo hyU hUD using hopen
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo fun y hy ↦
        mem_iUnion.2 ⟨⟨y, hy⟩, hyU ⟨y, hy⟩⟩
      have hsub : D ⊆ Subtype.val '' (t : Set D) := by
        intro y hyD
        obtain ⟨z, hzt, hyz⟩ := mem_iUnion₂.1 (ht hyD)
        have heq : y = z.val := mem_singleton_iff.1 (hUD z ▸ ⟨hyz, hyD⟩)
        exact ⟨z, hzt, heq.symm⟩
      exact (Set.infinite_range_of_injective hf) ((t.finite_toSet.image Subtype.val).subset hsub)
    obtain ⟨y₀, _, hy₀cl⟩ := hnot_iso
    exact ⟨D \ {y₀}, y₀, hDc.mono sdiff_subset, hy₀cl, fun h ↦ h.2 rfl⟩
  · have hstrict : ¬ closure D ⊆ D := fun h ↦ hDcl (closure_subset_iff_isClosed.1 h)
    obtain ⟨y₀, hy₀cl, hy₀not⟩ := Set.not_subset.1 hstrict
    exact ⟨D, y₀, hDc, hy₀cl, hy₀not⟩

/-- **Katětov's lemma (countable-closure form)**: if `X × Y` is completely normal, `Y` is `T₁`,
and `y₀ ∈ closure D \ D` for a countable set `D ⊆ Y`, then every closed subset of `X` is a
`G_δ` set. -/
theorem isGδ_of_completelyNormalSpace_prod_of_mem_closure_countable {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [CompletelyNormalSpace (X × Y)] [T1Space Y]
    {D : Set Y} {y₀ : Y} (hDc : D.Countable) (hycl : y₀ ∈ closure D) (hynot : y₀ ∉ D)
    {F : Set X} (hF : IsClosed F) : IsGδ F := by
  have h₁ : Disjoint (closure (Fᶜ ×ˢ ({y₀} : Set Y))) (F ×ˢ D) := by
    rw [closure_prod_eq, closure_singleton]
    exact disjoint_left.2 fun _ hpA hpB ↦ hynot (hpA.2 ▸ hpB.2)
  have h₂ : Disjoint (Fᶜ ×ˢ ({y₀} : Set Y)) (closure (F ×ˢ D)) := by
    rw [closure_prod_eq, hF.closure_eq]
    exact disjoint_left.2 fun _ hpA hpB ↦ hpA.1 hpB.1
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal h₁ h₂)
  let G : D → Set X := fun d ↦ {x : X | (x, d.val) ∈ V}
  have hGo : ∀ d : D, IsOpen (G d) := fun d ↦
    hV.preimage (continuous_id.prodMk (continuous_const (y := d.val)))
  have hFeq : F = ⋂ d : D, G d := by
    ext x
    simp only [G, mem_iInter, mem_ofPred_eq]
    refine ⟨fun hx d ↦ hBV ⟨hx, d.property⟩, fun hx ↦ by_contra fun hxF ↦ ?_⟩
    have hWo : IsOpen {y : Y | (x, y) ∈ U} :=
      hU.preimage ((continuous_const (y := x)).prodMk continuous_id)
    have hy₀W : y₀ ∈ {y : Y | (x, y) ∈ U} := hAU ⟨hxF, rfl⟩
    obtain ⟨d, hdW, hdD⟩ := mem_closure_iff.1 hycl _ hWo hy₀W
    exact (disjoint_left.1 hUV) hdW (hx ⟨d, hdD⟩)
  have : Countable D := hDc.to_subtype
  rw [hFeq]
  exact .iInter_of_isOpen hGo

/-- **Katětov's theorem for products with an infinite compact `T₁` factor**: if `X × Y` is
completely normal and `Y` is infinite, compact, and `T₁`, then `X` is perfectly normal. -/
theorem perfectlyNormalSpace_of_completelyNormalSpace_prod_of_infinite_compact {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [CompletelyNormalSpace (X × Y)]
    [CompactSpace Y] [T1Space Y] [Infinite Y] : PerfectlyNormalSpace X := by
  obtain ⟨D, y₀, hDc, hycl, hynot⟩ :=
    exists_countable_not_isClosed_of_compact_infinite (Y := Y)
  have : Nonempty Y := ⟨y₀⟩
  have := completelyNormalSpace_of_completelyNormalSpace_prod_left (X := X) (Y := Y)
  exact ⟨fun _ hF ↦ isGδ_of_completelyNormalSpace_prod_of_mem_closure_countable hDc hycl hynot hF⟩

/-- If `X` is infinite, compact, and `T₁`, and `Y` is not perfectly normal, then `X × Y` is not
completely normal. -/
theorem not_completelyNormalSpace_prod_of_not_perfectlyNormal_right {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [CompactSpace X] [T1Space X] [Infinite X]
    (hY : ¬PerfectlyNormalSpace Y) : ¬CompletelyNormalSpace (X × Y) := by
  intro _
  have : CompletelyNormalSpace (Y × X) :=
    (Homeomorph.completelyNormalSpace_iff (Homeomorph.prodComm X Y)).1 inferInstance
  exact hY
    (perfectlyNormalSpace_of_completelyNormalSpace_prod_of_infinite_compact (X := Y) (Y := X))

end ZfcLemmas

end CompactHausdorff

/-! ## Part 2: `ω₁`-stage zero-dimensional resolution over an arbitrary first-countable ZD base -/

namespace SuslinFedorchuk77Internal

/-! ### Ordinal scheduling, splitting family, and topology helpers -/

private theorem mk_omegaOne : #OmegaOne = Cardinal.aleph.{0} 1 := by
  change #(ω₁ : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem tendsto_comp_top {A B : Type} (τA : TopologicalSpace A) (τB : TopologicalSpace B)
    {f : A → B} (hf : @Continuous A B τA τB f) {g : ℕ → A} {z : A}
    (hg : @Tendsto ℕ A g atTop (@nhds A τA z)) :
    @Tendsto ℕ B (f ∘ g) atTop (@nhds B τB (f z)) := by
  let : TopologicalSpace A := τA
  let : TopologicalSpace B := τB
  exact (hf.tendsto z).comp hg

private theorem isOpen_sdiff_top {A : Type} (τA : TopologicalSpace A) {U V : Set A}
    (hU : @IsOpen A τA U) (hV : @IsClosed A τA V) : @IsOpen A τA (U \ V) := by
  let : TopologicalSpace A := τA
  exact hU.sdiff hV

private theorem continuous_comp_top {A B C : Type}
    (τA : TopologicalSpace A) (τB : TopologicalSpace B) (τC : TopologicalSpace C)
    {f : A → B} {g : B → C}
    (hg : @Continuous B C τB τC g) (hf : @Continuous A B τA τB f) :
    @Continuous A C τA τC (g ∘ f) := by
  let : TopologicalSpace A := τA
  let : TopologicalSpace B := τB
  let : TopologicalSpace C := τC
  exact hg.comp hf

private theorem isOpen_mem_nhds_top {A : Type} (τA : TopologicalSpace A)
    {U : Set A} {x : A} (hU : @IsOpen A τA U) (hx : x ∈ U) : U ∈ @nhds A τA x := by
  let : TopologicalSpace A := τA
  exact hU.mem_nhds hx

private theorem closedEmbedding_prod_invariants {A B C : Type}
    (τA : TopologicalSpace A) (τB : TopologicalSpace B) (τC : TopologicalSpace C)
    (hKB : @CompactSpace B τB) (hKC : @CompactSpace C τC)
    (hT2B : @T2Space B τB) (hT2C : @T2Space C τC)
    (hFCB : @FirstCountableTopology B τB) (hFCC : @FirstCountableTopology C τC)
    {f : A → B × C}
    (hf : @IsClosedEmbedding A (B × C) τA (@instTopologicalSpaceProd B C τB τC) f) :
    @CompactSpace A τA ∧ @T2Space A τA ∧ @FirstCountableTopology A τA ∧
      @Continuous A B τA τB (Prod.fst ∘ f) := by
  let : TopologicalSpace A := τA
  let : TopologicalSpace B := τB
  let : TopologicalSpace C := τC
  exact ⟨hf.compactSpace, hf.isEmbedding.t2Space, hf.isEmbedding.firstCountableTopology,
    continuous_fst.comp hf.continuous⟩

private theorem closedEmbedding_pi_compact {J A : Type} {Y : J → Type}
    (τA : TopologicalSpace A) (τY : ∀ i, TopologicalSpace (Y i))
    (hKY : ∀ i, @CompactSpace (Y i) (τY i))
    {f : A → ∀ i, Y i}
    (hf : @IsClosedEmbedding A (∀ i, Y i) τA (@Pi.topologicalSpace J Y τY) f) :
    @CompactSpace A τA := by
  let : TopologicalSpace A := τA
  let : ∀ i, TopologicalSpace (Y i) := τY
  exact hf.compactSpace

private theorem closedEmbedding_pi_t2 {J A : Type} {Y : J → Type}
    (τA : TopologicalSpace A) (τY : ∀ i, TopologicalSpace (Y i))
    (hT2Y : ∀ i, @T2Space (Y i) (τY i))
    {f : A → ∀ i, Y i}
    (hf : @IsClosedEmbedding A (∀ i, Y i) τA (@Pi.topologicalSpace J Y τY) f) :
    @T2Space A τA := by
  let : TopologicalSpace A := τA
  let : ∀ i, TopologicalSpace (Y i) := τY
  exact hf.isEmbedding.t2Space

private theorem closedEmbedding_pi_zeroDimensional {J A : Type} {Y : J → Type}
    (τA : TopologicalSpace A) (τY : ∀ i, TopologicalSpace (Y i))
    (hZDY : ∀ i, @ZeroDimensionalSpace (Y i) (τY i))
    {f : A → ∀ i, Y i}
    (hf : @IsClosedEmbedding A (∀ i, Y i) τA (@Pi.topologicalSpace J Y τY) f) :
    @ZeroDimensionalSpace A τA := by
  classical
  let : TopologicalSpace A := τA
  let : ∀ i, TopologicalSpace (Y i) := τY
  have : ZeroDimensionalSpace (∀ i, Y i) := by
    refine ZeroDimensionalSpace.of_isTopologicalBasis
      (u := {S : Set (∀ i, Y i) | ∃ (F : Finset J) (t : ∀ i, Set (Y i)),
        (∀ i ∈ F, IsClopen (t i)) ∧ S = Set.pi (F : Set J) t})
      (by
        rintro _ ⟨F, t, ht, rfl⟩
        have hEq : Set.pi (F : Set J) t = ⋂ i ∈ F, (fun g : ∀ i, Y i ↦ g i) ⁻¹' t i := by
          ext g; simp
        rw [hEq]
        exact isClopen_biInter_finset fun i hi ↦ (ht i hi).preimage (continuous_apply i)) ?_
    refine isTopologicalBasis_of_isOpen_of_nhds
      (by
        rintro _ ⟨F, t, ht, rfl⟩
        exact isOpen_set_pi F.finite_toSet fun i hi ↦ (ht i hi).isOpen) ?_
    intro g G hgG hGo
    obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 hGo g hgG
    have hcl : ∀ i : J, ∃ C : Set (Y i), (i ∈ F → IsClopen C ∧ g i ∈ C ∧ C ⊆ t i) := by
      intro i
      by_cases hi : i ∈ F
      · obtain ⟨C, hCc, hgC, hCt⟩ :=
          isTopologicalBasis_isClopen.exists_subset_of_mem_open (ht i hi).2 (ht i hi).1
        exact ⟨C, fun _ ↦ ⟨hCc, hgC, hCt⟩⟩
      · exact ⟨Set.univ, fun h ↦ False.elim (hi h)⟩
    choose C hC using hcl
    refine ⟨Set.pi (F : Set J) C, ⟨F, C, fun i hi ↦ (hC i hi).1, rfl⟩,
      fun i hi ↦ (hC i hi).2.1, fun g' hg' ↦ hFt fun i hi ↦ (hC i hi).2.2 (hg' i hi)⟩
  exact zeroDimensionalSpace_of_isInducing hf.isEmbedding.isInducing

private theorem closedEmbedding_prod_zeroDimensional {A B C : Type}
    (τA : TopologicalSpace A) (τB : TopologicalSpace B) (τC : TopologicalSpace C)
    (hZDB : @ZeroDimensionalSpace B τB) (hZDC : @ZeroDimensionalSpace C τC)
    {f : A → B × C}
    (hf : @IsClosedEmbedding A (B × C) τA (@instTopologicalSpaceProd B C τB τC) f) :
    @ZeroDimensionalSpace A τA := by
  let : TopologicalSpace A := τA
  let : TopologicalSpace B := τB
  let : TopologicalSpace C := τC
  have : ZeroDimensionalSpace (B × C) := by
    refine ZeroDimensionalSpace.of_isTopologicalBasis
      (u := {S : Set (B × C) | ∃ U V, IsClopen U ∧ IsClopen V ∧ S = U ×ˢ V})
      (by rintro _ ⟨U, V, hU, hV, rfl⟩; exact hU.prod hV) ?_
    refine isTopologicalBasis_of_isOpen_of_nhds
      (by rintro _ ⟨U, V, hU, hV, rfl⟩; exact hU.isOpen.prod hV.isOpen) ?_
    rintro ⟨b, c⟩ G hbc hGo
    obtain ⟨U, V, hUo, hVo, hbU, hcV, hUV⟩ := isOpen_prod_iff.1 hGo b c hbc
    obtain ⟨U', hU'c, hbU', hU's⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hbU hUo
    obtain ⟨V', hV'c, hcV', hV's⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open hcV hVo
    exact ⟨U' ×ˢ V', ⟨U', V', hU'c, hV'c, rfl⟩, ⟨hbU', hcV'⟩, (prod_mono hU's hV's).trans hUV⟩
  exact zeroDimensionalSpace_of_isInducing hf.isEmbedding.isInducing

private def equivOmegaOneProd : OmegaOne ≃ OmegaOne × OmegaOne := by
  have h : #OmegaOne = #(OmegaOne × OmegaOne) := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, mk_omegaOne,
      Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
  exact (Cardinal.eq.1 h).some

private def schedulePos : OmegaOne → OmegaOne :=
  WellFounded.fix wellFounded_lt fun ξ rec ↦
    max (equivOmegaOneProd ξ).1
      (sSup ((fun η : Iio ξ ↦ Order.succ (rec η.val η.property)) '' Set.univ))

private theorem schedulePos_eq (ξ : OmegaOne) :
    schedulePos ξ =
      max (equivOmegaOneProd ξ).1
        (sSup ((fun η : Iio ξ ↦ Order.succ (schedulePos η.val)) '' Set.univ)) := by
  conv_lhs => unfold schedulePos
  rw [WellFounded.fix_eq]
  rfl

private theorem schedulePos_strictMono : StrictMono schedulePos := by
  intro η ξ hlt
  have hcnt : ((fun ζ : Iio ξ ↦ Order.succ (schedulePos ζ.val)) '' Set.univ).Countable := by
    have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
    exact Set.countable_univ.image _
  have hbdd : BddAbove ((fun ζ : Iio ξ ↦ Order.succ (schedulePos ζ.val)) '' Set.univ) :=
    OmegaOne.bddAbove_of_countable hcnt
  have hmem : Order.succ (schedulePos η) ∈
      (fun ζ : Iio ξ ↦ Order.succ (schedulePos ζ.val)) '' Set.univ :=
    ⟨⟨η, hlt⟩, mem_univ _, rfl⟩
  have hle : Order.succ (schedulePos η) ≤ schedulePos ξ := by
    rw [schedulePos_eq ξ]
    exact (le_csSup hbdd hmem).trans (le_max_right _ _)
  exact lt_of_lt_of_le (Order.lt_succ (schedulePos η)) hle

private theorem fst_le_schedulePos (ξ : OmegaOne) :
    (equivOmegaOneProd ξ).1 ≤ schedulePos ξ := by
  rw [schedulePos_eq ξ]
  exact le_max_left _ _

private def pair (p : OmegaOne × OmegaOne) : OmegaOne :=
  schedulePos (equivOmegaOneProd.symm p)

private theorem pair_injective : Injective pair :=
  schedulePos_strictMono.injective.comp equivOmegaOneProd.symm.injective

private theorem fst_le_pair (p : OmegaOne × OmegaOne) : p.1 ≤ pair p := by
  have h := fst_le_schedulePos (equivOmegaOneProd.symm p)
  simpa only [pair, Equiv.apply_symm_apply] using h

private def unpair (β : OmegaOne) : OmegaOne × OmegaOne := by
  classical
  exact if h : ∃ p : OmegaOne × OmegaOne, pair p = β then Classical.choose h else (⊥, ⊥)

private theorem unpair_fst_le (β : OmegaOne) : (unpair β).1 ≤ β := by
  classical
  unfold unpair
  split_ifs with h
  · exact (fst_le_pair (Classical.choose h)).trans_eq (Classical.choose_spec h)
  · exact bot_le

private theorem unpair_pair (p : OmegaOne × OmegaOne) : unpair (pair p) = p := by
  classical
  have hex : ∃ q : OmegaOne × OmegaOne, pair q = pair p := ⟨p, rfl⟩
  unfold unpair
  rw [dite_eq_left hex]
  exact pair_injective (Classical.choose_spec hex)

private def chosenSplittingSet : Set (Set ℕ) :=
  Classical.choose exists_splitting_cardinal_eq

private theorem chosenSplittingSet_spec :
    IsSplitting chosenSplittingSet ∧ #chosenSplittingSet = splittingNumber :=
  Classical.choose_spec exists_splitting_cardinal_eq

private def splittingEquiv (hs : splittingNumber = Cardinal.aleph 1) :
    OmegaOne ≃ chosenSplittingSet :=
  (Cardinal.eq.1 (by rw [mk_omegaOne, chosenSplittingSet_spec.2, hs])).some

private def splittingFamily
    (hs : splittingNumber = Cardinal.aleph 1) (ξ : OmegaOne) : Set ℕ :=
  (splittingEquiv hs ξ).val

private theorem splittingFamily_splits (hs : splittingNumber = Cardinal.aleph 1)
    {A : Set ℕ} (hA : A.Infinite) : ∃ ξ : OmegaOne, Splits (splittingFamily hs ξ) A := by
  obtain ⟨S, hSmem, hSsplit⟩ := chosenSplittingSet_spec.1 A hA
  refine ⟨(splittingEquiv hs).symm ⟨S, hSmem⟩, ?_⟩
  simpa only [splittingFamily, Equiv.apply_symm_apply] using hSsplit

/-! ### Watson resolution `resTop` on `Z × Bool` -/

private def resNbhd {Z : Type} (h : Z → Z → Bool) (p : Z) (U : Set Z) (V : Set Bool) :
    Set (Z × Bool) :=
  {x | (x.1 = p ∧ x.2 ∈ V) ∨ (x.1 ∈ U ∧ x.1 ≠ p ∧ h p x.1 ∈ V)}

@[instance_reducible]
private def resTop {Z : Type} [TopologicalSpace Z]
    (h : Z → Z → Bool) : TopologicalSpace (Z × Bool) :=
  TopologicalSpace.generateFrom
    {S : Set (Z × Bool) | ∃ (p : Z) (U : Set Z) (V : Set Bool),
      IsOpen U ∧ p ∈ U ∧ IsOpen V ∧ S = resNbhd h p U V}

private theorem resNbhd_mono {Z : Type} {h : Z → Z → Bool} {p : Z}
    {U₁ U₂ : Set Z} {V₁ V₂ : Set Bool}
    (hU : U₁ ⊆ U₂) (hV : V₁ ⊆ V₂) :
    resNbhd h p U₁ V₁ ⊆ resNbhd h p U₂ V₂ := by
  rintro ⟨q, s⟩ (⟨rfl, hs⟩ | ⟨hqU, hqp, hhq⟩)
  · exact Or.inl ⟨rfl, hV hs⟩
  · exact Or.inr ⟨hU hqU, hqp, hV hhq⟩

private theorem resNbhd_inter_same {Z : Type} {h : Z → Z → Bool} {p : Z}
    {U₁ U₂ : Set Z} {V₁ V₂ : Set Bool} :
    resNbhd h p U₁ V₁ ∩ resNbhd h p U₂ V₂ = resNbhd h p (U₁ ∩ U₂) (V₁ ∩ V₂) := by
  ext ⟨q, s⟩
  simp only [mem_inter_iff, resNbhd, mem_ofPred_eq]
  by_cases hqp : q = p
  · subst hqp; simp
  · simp [hqp, and_assoc, and_left_comm]

private theorem resNbhd_univ_eq {Z : Type} {h : Z → Z → Bool} {p : Z} {U : Set Z} (hp : p ∈ U) :
    resNbhd h p U Set.univ = Prod.fst ⁻¹' U := by
  ext ⟨q, s⟩
  simp only [resNbhd, mem_ofPred_eq, mem_univ, and_true, mem_preimage]
  by_cases hqp : q = p
  · subst hqp; simp [hp]
  · simp [hqp]

section WatsonBool

variable {Z : Type} [TopologicalSpace Z]

private theorem resNbhd_open_refinement [T1Space Z] {h : Z → Z → Bool}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q)
    {p : Z} {U : Set Z} {V : Set Bool} (hUo : IsOpen U) (hpU : p ∈ U) (hVo : IsOpen V)
    {x : Z × Bool} (hx : x ∈ resNbhd h p U V) :
    ∃ (U' : Set Z) (V' : Set Bool),
      IsOpen U' ∧ x.1 ∈ U' ∧ IsOpen V' ∧ x.2 ∈ V' ∧ resNbhd h x.1 U' V' ⊆ resNbhd h p U V := by
  rcases hx with ⟨hxp, hxV⟩ | ⟨hxU, hxp, hhx⟩
  · refine ⟨U, V, hUo, hxp.symm ▸ hpU, hVo, hxV, ?_⟩
    rw [hxp]
  · have hopen1 : IsOpen (U \ {p}) := hUo.sdiff isClosed_singleton
    have hx1 : x.1 ∈ U \ {p} := ⟨hxU, hxp⟩
    have hnhd : (h p) ⁻¹' V ∈ 𝓝 x.1 := (hh p x.1 hxp).preimage_mem_nhds (hVo.mem_nhds hhx)
    obtain ⟨W, hWsub, hWo, hxW⟩ := mem_nhds_iff.1 hnhd
    let U' : Set Z := (U \ {p}) ∩ W
    have hU'o : IsOpen U' := hopen1.inter hWo
    have hxU' : x.1 ∈ U' := ⟨hx1, hxW⟩
    refine ⟨U', Set.univ, hU'o, hxU', isOpen_univ, mem_univ _, ?_⟩
    rw [resNbhd_univ_eq hxU']
    rintro ⟨q, s⟩ hqU'
    exact Or.inr ⟨hqU'.1.1, hqU'.1.2, hWsub hqU'.2⟩

private theorem isTopologicalBasis_resTop [T1Space Z] {h : Z → Z → Bool}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) :
    @IsTopologicalBasis (Z × Bool) (resTop h)
      {S : Set (Z × Bool) | ∃ (p : Z) (U : Set Z) (V : Set Bool),
        IsOpen U ∧ p ∈ U ∧ IsOpen V ∧ S = resNbhd h p U V} := by
  let : TopologicalSpace (Z × Bool) := resTop h
  refine ⟨?_, ?_, rfl⟩
  · rintro S₁ ⟨p₁, U₁, V₁, hU₁, hp₁, hV₁, rfl⟩ S₂ ⟨p₂, U₂, V₂, hU₂, hp₂, hV₂, rfl⟩ x ⟨hx₁, hx₂⟩
    obtain ⟨U₁', V₁', hU₁'o, hxU₁', hV₁'o, hxV₁', hsub₁⟩ :=
      resNbhd_open_refinement hh hU₁ hp₁ hV₁ hx₁
    obtain ⟨U₂', V₂', hU₂'o, hxU₂', hV₂'o, hxV₂', hsub₂⟩ :=
      resNbhd_open_refinement hh hU₂ hp₂ hV₂ hx₂
    refine ⟨resNbhd h x.1 (U₁' ∩ U₂') (V₁' ∩ V₂'),
      ⟨x.1, U₁' ∩ U₂', V₁' ∩ V₂', hU₁'o.inter hU₂'o, ⟨hxU₁', hxU₂'⟩, hV₁'o.inter hV₂'o, rfl⟩,
      Or.inl ⟨rfl, hxV₁', hxV₂'⟩, ?_⟩
    rw [← resNbhd_inter_same]
    exact inter_subset_inter hsub₁ hsub₂
  · ext x
    simp only [mem_sUnion, mem_univ, iff_true]
    exact ⟨resNbhd h x.1 Set.univ Set.univ,
      ⟨x.1, Set.univ, Set.univ, isOpen_univ, mem_univ _, isOpen_univ, rfl⟩,
      Or.inl ⟨rfl, mem_univ _⟩⟩

private theorem isOpen_resNbhd {h : Z → Z → Bool} {p : Z} {U : Set Z} {V : Set Bool}
    (hUo : IsOpen U) (hpU : p ∈ U) (hVo : IsOpen V) :
    @IsOpen (Z × Bool) (resTop h) (resNbhd h p U V) :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨p, U, V, hUo, hpU, hVo, rfl⟩

private theorem resNbhd_mem_nhds {h : Z → Z → Bool} {p : Z} {t : Bool} {U : Set Z} {V : Set Bool}
    (hUo : IsOpen U) (hpU : p ∈ U) (hVo : IsOpen V) (htV : t ∈ V) :
    resNbhd h p U V ∈ @nhds (Z × Bool) (resTop h) (p, t) :=
  @IsOpen.mem_nhds (Z × Bool) (resTop h) (p, t) (resNbhd h p U V)
    (isOpen_resNbhd hUo hpU hVo) (Or.inl ⟨rfl, htV⟩)

private theorem continuous_fst_resTop {h : Z → Z → Bool} :
    @Continuous (Z × Bool) Z (resTop h) _ Prod.fst := by
  let : TopologicalSpace (Z × Bool) := resTop h
  refine continuous_def.2 fun U hUo ↦ ?_
  by_cases hne : U.Nonempty
  · obtain ⟨p, hpU⟩ := hne
    rw [← resNbhd_univ_eq (h := h) hpU]
    exact isOpen_resNbhd hUo hpU isOpen_univ
  · rw [not_nonempty_iff_eq_empty.1 hne, preimage_empty]
    exact @isOpen_empty _ (resTop h)

private theorem t2Space_resTop [T2Space Z] {h : Z → Z → Bool} :
    @T2Space (Z × Bool) (resTop h) := by
  let : TopologicalSpace (Z × Bool) := resTop h
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases h1 : x.1 = y.1
  · have h2 : x.2 ≠ y.2 := fun h2 ↦ hxy (Prod.ext h1 h2)
    obtain ⟨V₁, V₂, hV₁o, hV₂o, hxV₁, hyV₂, hdisj⟩ := t2_separation h2
    refine ⟨resNbhd h x.1 Set.univ V₁, resNbhd h x.1 Set.univ V₂,
      isOpen_resNbhd isOpen_univ (mem_univ _) hV₁o,
      isOpen_resNbhd isOpen_univ (mem_univ _) hV₂o,
      Or.inl ⟨rfl, hxV₁⟩, Or.inl ⟨h1.symm, hyV₂⟩, ?_⟩
    rw [disjoint_left]
    rintro ⟨q, s⟩ (⟨rfl, hs₁⟩ | ⟨-, hqp, hhq₁⟩) (⟨hqp', hs₂⟩ | ⟨-, hqp', hhq₂⟩)
    · exact disjoint_left.1 hdisj hs₁ hs₂
    · exact hqp' rfl
    · exact hqp hqp'
    · exact disjoint_left.1 hdisj hhq₁ hhq₂
  · obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hyU₂, hdisj⟩ := t2_separation h1
    refine ⟨Prod.fst ⁻¹' U₁, Prod.fst ⁻¹' U₂,
      hU₁o.preimage continuous_fst_resTop, hU₂o.preimage continuous_fst_resTop,
      hxU₁, hyU₂, hdisj.preimage Prod.fst⟩

private theorem compactSpace_resTop [CompactSpace Z] [T2Space Z] {h : Z → Z → Bool}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) :
    @CompactSpace (Z × Bool) (resTop h) := by
  classical
  let : TopologicalSpace (Z × Bool) := resTop h
  have hB := isTopologicalBasis_resTop hh
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι G hGo hcov
  have hpt : ∀ (p : Z) (t : Bool),
      ∃ (i : ι) (U : Set Z) (V : Set Bool),
        IsOpen U ∧ p ∈ U ∧ IsOpen V ∧ t ∈ V ∧ resNbhd h p U V ⊆ G i := by
    intro p t
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (p, t)))
    obtain ⟨S, ⟨q, U, V, hUo, hqU, hVo, rfl⟩, hptS, hSG⟩ := hB.isOpen_iff.1 (hGo i) (p, t) hi
    obtain ⟨U', V', hU'o, hpU', hV'o, htV', hsub⟩ :=
      resNbhd_open_refinement hh hUo hqU hVo hptS
    exact ⟨i, U', V', hU'o, hpU', hV'o, htV', hsub.trans hSG⟩
  choose idx Uf Vf hUfo hpUf hVfo htVf hsubf using hpt
  have hfiber : ∀ p : Z,
      ∃ (U : Set Z) (s : Finset ι),
        IsOpen U ∧ p ∈ U ∧ Prod.fst ⁻¹' U ⊆ ⋃ i ∈ s, G i := by
    intro p
    obtain ⟨tF, htF⟩ := isCompact_univ.elim_finite_subcover (fun t : Bool ↦ Vf p t)
      (fun t ↦ hVfo p t) (fun t _ ↦ mem_iUnion.2 ⟨t, htVf p t⟩)
    refine ⟨⋂ t ∈ tF, Uf p t, tF.image (idx p),
      isOpen_biInter_finset fun t _ ↦ hUfo p t,
      mem_iInter₂.2 fun t _ ↦ hpUf p t, ?_⟩
    rintro ⟨q, s⟩ hqU
    have hq_all : ∀ t ∈ tF, q ∈ Uf p t := fun t ht ↦ mem_iInter₂.1 hqU t ht
    by_cases hqp : q = p
    · subst hqp
      obtain ⟨t, ht, hst⟩ := mem_iUnion₂.1 (htF (mem_univ s))
      exact mem_iUnion₂.2 ⟨idx q t, Finset.mem_image_of_mem _ ht, hsubf q t (Or.inl ⟨rfl, hst⟩)⟩
    · obtain ⟨t, ht, hht⟩ := mem_iUnion₂.1 (htF (mem_univ (h p q)))
      exact mem_iUnion₂.2 ⟨idx p t, Finset.mem_image_of_mem _ ht,
        hsubf p t (Or.inr ⟨hq_all t ht, hqp, hht⟩)⟩
  choose Up sp hUpo hpUp hsubp using hfiber
  obtain ⟨tZ, htZ⟩ := isCompact_univ.elim_finite_subcover Up hUpo
    (fun p _ ↦ mem_iUnion.2 ⟨p, hpUp p⟩)
  refine ⟨tZ.biUnion sp, fun x _ ↦ ?_⟩
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.1 (htZ (mem_univ x.1))
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hsubp p hxp)
  exact mem_iUnion₂.2 ⟨i, Finset.mem_biUnion.2 ⟨p, hp, hi⟩, hxi⟩

private theorem firstCountable_resTop [T2Space Z] [FirstCountableTopology Z] {h : Z → Z → Bool}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) :
    @FirstCountableTopology (Z × Bool) (resTop h) := by
  let : TopologicalSpace (Z × Bool) := resTop h
  have hB := isTopologicalBasis_resTop hh
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hU⟩ := exists_antitone_basis (𝓝 x.1)
  have hhas : HasAntitoneBasis (@nhds (Z × Bool) (resTop h) x)
      (fun n ↦ resNbhd h x.1 (interior (U n)) {x.2}) := by
    refine ⟨⟨fun s ↦ ?_⟩, fun m n hmn ↦
      resNbhd_mono (interior_mono (hU.antitone hmn)) Subset.rfl⟩
    constructor
    · intro hs
      obtain ⟨G, hGs, hGo, hxG⟩ := mem_nhds_iff.1 hs
      obtain ⟨S, ⟨q, U₀, V₀, hU₀o, hqU₀, hV₀o, rfl⟩, hxS, hSG⟩ := hB.isOpen_iff.1 hGo x hxG
      obtain ⟨U₁, V₁, hU₁o, hxU₁, _, hxV₁, hsub⟩ :=
        resNbhd_open_refinement hh hU₀o hqU₀ hV₀o hxS
      obtain ⟨n, hn⟩ := hU.mem_iff.1 (hU₁o.mem_nhds hxU₁)
      refine ⟨n, trivial, ?_⟩
      exact (resNbhd_mono (interior_subset.trans hn) (singleton_subset_iff.2 hxV₁)).trans
        (hsub.trans (hSG.trans hGs))
    · rintro ⟨n, -, hn⟩
      have hxU : x.1 ∈ interior (U n) := mem_interior_iff_mem_nhds.2 (hU.mem n)
      exact Filter.mem_of_superset
        (resNbhd_mem_nhds isOpen_interior hxU (isOpen_discrete _) rfl) hn
  exact hhas.isCountablyGenerated

private theorem isClopen_resNbhd {h : Z → Z → Bool} {p : Z} {U : Set Z} {V : Set Bool}
    (hUcl : IsClopen U) (hpU : p ∈ U) (hVcl : IsClopen V) :
    @IsClopen (Z × Bool) (resTop h) (resNbhd h p U V) := by
  let : TopologicalSpace (Z × Bool) := resTop h
  refine ⟨?_, isOpen_resNbhd hUcl.isOpen hpU hVcl.isOpen⟩
  rw [← isOpen_compl_iff]
  have hEq : (resNbhd h p U V)ᶜ = Prod.fst ⁻¹' Uᶜ ∪ resNbhd h p U Vᶜ := by
    ext ⟨q, s⟩
    simp only [mem_compl_iff, mem_union, mem_preimage, resNbhd, mem_ofPred_eq]
    by_cases hqp : q = p
    · subst hqp; simp [hpU]
    · by_cases hqU : q ∈ U
      · simp [hqp, hqU]
      · simp [hqp, hqU]
  rw [hEq]
  exact (continuous_fst_resTop.isOpen_preimage Uᶜ hUcl.isClosed.isOpen_compl).union
    (isOpen_resNbhd hUcl.isOpen hpU hVcl.isClosed.isOpen_compl)

private theorem zeroDimensional_resTop [T2Space Z] [ZeroDimensionalSpace Z] {h : Z → Z → Bool}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) :
    @ZeroDimensionalSpace (Z × Bool) (resTop h) := by
  let : TopologicalSpace (Z × Bool) := resTop h
  have hB := isTopologicalBasis_resTop hh
  let Bcl : Set (Set (Z × Bool)) :=
    {S | ∃ (p : Z) (U : Set Z) (V : Set Bool),
      IsClopen U ∧ p ∈ U ∧ IsClopen V ∧ S = resNbhd h p U V}
  have hBcl_clop : ∀ S ∈ Bcl, IsClopen S := by
    rintro _ ⟨p, U, V, hUcl, hpU, hVcl, rfl⟩
    exact isClopen_resNbhd hUcl hpU hVcl
  have hBcl_basis : IsTopologicalBasis Bcl := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun S hS ↦ (hBcl_clop S hS).isOpen) ?_
    intro x G hxG hGo
    obtain ⟨S, ⟨q, U, V, hUo, hqU, hVo, rfl⟩, hxS, hSG⟩ := hB.isOpen_iff.1 hGo x hxG
    obtain ⟨U₁, V₁, hU₁o, hxU₁, hV₁o, hxV₁, hsub⟩ :=
      resNbhd_open_refinement hh hUo hqU hVo hxS
    obtain ⟨U', hU'cl, hxU', hU'sub⟩ :=
      (isTopologicalBasis_isClopen (X := Z)).exists_subset_of_mem_open hxU₁ hU₁o
    refine ⟨resNbhd h x.1 U' {x.2},
      ⟨x.1, U', {x.2}, hU'cl, hxU', isClopen_discrete _, rfl⟩,
      Or.inl ⟨rfl, rfl⟩,
      (resNbhd_mono hU'sub (singleton_subset_iff.2 hxV₁)).trans (hsub.trans hSG)⟩
  exact ZeroDimensionalSpace.of_isTopologicalBasis hBcl_clop hBcl_basis

end WatsonBool

/-! ### Generic `ω₁`-stage zero-dimensional pullback-resolution over any first-countable ZD `X₀` -/

/-- Stage-`β` carrier `X₀ × (Iio β → Bool)`. -/
abbrev Carrier (X₀ : Type) (β : OmegaOne) : Type :=
  X₀ × (Iio β → Bool)

private def restrict {X₀ : Type} {α β : OmegaOne} (h : α ≤ β)
    (x : Carrier X₀ β) : Carrier X₀ α :=
  (x.1, fun ξ ↦ x.2 ⟨ξ.val, lt_of_lt_of_le ξ.property h⟩)

private def restrictTop {X₀ : Type} (α : OmegaOne)
    (x : X₀ × (OmegaOne → Bool)) : Carrier X₀ α :=
  (x.1, fun ξ ↦ x.2 ξ.val)

private def toRes {X₀ : Type} (δ : OmegaOne)
    (x : Carrier X₀ (Order.succ δ)) : Carrier X₀ (unpair δ).1 × Bool :=
  (restrict (unpair_fst_le δ) (restrict (Order.le_succ δ) x), x.2 ⟨δ, Order.lt_succ δ⟩)

private def toResTop {X₀ : Type} (δ : OmegaOne)
    (x : X₀ × (OmegaOne → Bool)) : Carrier X₀ (unpair δ).1 × Bool :=
  (restrictTop (unpair δ).1 x, x.2 δ)

private theorem restrict_restrictTop {X₀ : Type} {α β : OmegaOne}
    (h : α ≤ β) (x : X₀ × (OmegaOne → Bool)) :
    restrict h (restrictTop β x) = restrictTop α x := rfl

private theorem exists_clopen_antitone_basis {Z : Type} [TopologicalSpace Z]
    [FirstCountableTopology Z] [ZeroDimensionalSpace Z] (p : Z) :
    ∃ U : ℕ → Set Z, U 0 = Set.univ ∧ (∀ n, IsClopen (U n)) ∧ (∀ n, p ∈ U n) ∧
      Antitone U ∧ (∀ V ∈ 𝓝 p, ∃ n, U n ⊆ V) := by
  obtain ⟨B, hB⟩ := exists_antitone_basis (𝓝 p)
  have hcl : ∀ n : ℕ, ∃ C : Set Z, IsClopen C ∧ p ∈ C ∧ C ⊆ B n := by
    intro n
    obtain ⟨W, hWB, hWo, hpW⟩ := mem_nhds_iff.1 (hB.mem n)
    obtain ⟨C, hCcl, hpC, hCW⟩ :=
      (isTopologicalBasis_isClopen (X := Z)).exists_subset_of_mem_open hpW hWo
    exact ⟨C, hCcl, hpC, hCW.trans hWB⟩
  choose C hCcl hpC hCB using hcl
  let U : ℕ → Set Z := fun n ↦ Nat.rec Set.univ (fun k prev ↦ prev ∩ C k) n
  refine ⟨U, rfl, fun n ↦ ?_, fun n ↦ ?_, antitone_nat_of_succ_le fun _ ↦ inter_subset_left,
    fun V hV ↦ ?_⟩
  · induction n with
    | zero => exact isClopen_univ
    | succ k ih => exact ih.inter (hCcl k)
  · induction n with
    | zero => exact mem_univ p
    | succ k ih => exact ⟨ih, hpC k⟩
  · obtain ⟨n, hn⟩ := hB.mem_iff.1 hV
    exact ⟨n + 1, inter_subset_right.trans ((hCB n).trans hn)⟩

private def clopenBasis {X₀ : Type} (α : OmegaOne) (τ : TopologicalSpace (Carrier X₀ α))
    (p : Carrier X₀ α) (n : ℕ) : Set (Carrier X₀ α) := by
  classical
  exact if h : @T2Space _ τ ∧ @FirstCountableTopology _ τ ∧ @ZeroDimensionalSpace _ τ then
    @Classical.choose _ _ (@exists_clopen_antitone_basis _ τ h.2.1 h.2.2 p) n
  else
    Set.univ

private theorem clopenBasis_spec {X₀ : Type} (α : OmegaOne) (τ : TopologicalSpace (Carrier X₀ α))
    (hT2 : @T2Space _ τ) (hFC : @FirstCountableTopology _ τ) (hZD : @ZeroDimensionalSpace _ τ)
    (p : Carrier X₀ α) :
    clopenBasis α τ p 0 = Set.univ ∧
    (∀ n, @IsClopen _ τ (clopenBasis α τ p n)) ∧
    (∀ n, p ∈ clopenBasis α τ p n) ∧
    Antitone (clopenBasis α τ p) ∧
    (∀ V ∈ @nhds _ τ p, ∃ n, clopenBasis α τ p n ⊆ V) := by
  classical
  have hgood : @T2Space _ τ ∧ @FirstCountableTopology _ τ ∧ @ZeroDimensionalSpace _ τ :=
    ⟨hT2, hFC, hZD⟩
  have hEq : clopenBasis α τ p =
      @Classical.choose _ _ (@exists_clopen_antitone_basis _ τ hFC hZD p) := by
    funext n
    unfold clopenBasis
    rw [dite_eq_left hgood]
  rw [hEq]
  exact @Classical.choose_spec _ _ (@exists_clopen_antitone_basis _ τ hFC hZD p)

private def firstDiff {X₀ : Type} (α : OmegaOne) (τ : TopologicalSpace (Carrier X₀ α))
    (p q : Carrier X₀ α) : ℕ := by
  classical
  exact if h : ∃ n : ℕ, q ∉ clopenBasis α τ p n then Nat.find h - 1 else 0

private theorem firstDiff_spec {X₀ : Type} (α : OmegaOne) (τ : TopologicalSpace (Carrier X₀ α))
    (hT2 : @T2Space _ τ) (hFC : @FirstCountableTopology _ τ) (hZD : @ZeroDimensionalSpace _ τ)
    {p q : Carrier X₀ α} (hqp : q ≠ p) :
    q ∈ clopenBasis α τ p (firstDiff α τ p q) ∧
    q ∉ clopenBasis α τ p (firstDiff α τ p q + 1) := by
  classical
  obtain ⟨h0, -, -, -, hsub⟩ := clopenBasis_spec α τ hT2 hFC hZD p
  have hex : ∃ n, q ∉ clopenBasis α τ p n := by
    have hnhd : ({q}ᶜ : Set (Carrier X₀ α)) ∈ @nhds _ τ p :=
      @IsOpen.mem_nhds _ τ p _
        (@IsClosed.isOpen_compl _ τ _ (@isClosed_singleton _ τ (@T2Space.t1Space _ τ hT2) q))
        hqp.symm
    obtain ⟨n, hn⟩ := hsub {q}ᶜ hnhd
    exact ⟨n, fun hq ↦ hn hq rfl⟩
  have hval : firstDiff α τ p q = Nat.find hex - 1 := by
    unfold firstDiff
    exact dite_eq_left hex
  have hpos : 0 < Nat.find hex := by
    by_contra hle
    have hz : Nat.find hex = 0 := Nat.eq_zero_of_not_pos hle
    have hnot : q ∉ clopenBasis α τ p 0 := hz ▸ Nat.find_spec hex
    rw [h0] at hnot
    exact hnot (mem_univ q)
  rw [hval, Nat.sub_add_cancel hpos]
  exact ⟨not_not.1 (Nat.find_min hex (Nat.sub_lt hpos Nat.one_pos)), Nat.find_spec hex⟩

private theorem firstDiff_eq_of_mem_shell {X₀ : Type} (α : OmegaOne)
    (τ : TopologicalSpace (Carrier X₀ α))
    (hT2 : @T2Space _ τ) (hFC : @FirstCountableTopology _ τ) (hZD : @ZeroDimensionalSpace _ τ)
    {p q : Carrier X₀ α} {n : ℕ}
    (h1 : q ∈ clopenBasis α τ p n) (h2 : q ∉ clopenBasis α τ p (n + 1)) :
    firstDiff α τ p q = n := by
  classical
  obtain ⟨-, -, -, hanti, -⟩ := clopenBasis_spec α τ hT2 hFC hZD p
  have hex : ∃ m, q ∉ clopenBasis α τ p m := ⟨n + 1, h2⟩
  unfold firstDiff
  rw [dite_eq_left hex]
  have hfind : Nat.find hex = n + 1 := by
    refine le_antisymm (Nat.find_min' hex h2) ?_
    by_contra hlt
    exact Nat.find_spec hex (hanti (Nat.le_of_lt_succ (not_le.1 hlt)) h1)
  omega

/-- Splitting step rule on `Carrier X₀ α` parameterized by `hs : splittingNumber = ℵ₁`. -/
def suslinStepH (X₀ : Type) (hs : splittingNumber = Cardinal.aleph 1)
    (α γ : OmegaOne) (τ : TopologicalSpace (Carrier X₀ α)) (p q : Carrier X₀ α) : Bool := by
  classical
  exact if q = p then false else decide (firstDiff α τ p q ∈ splittingFamily hs γ)

private theorem suslinStepH_continuousAt {X₀ : Type} (hs : splittingNumber = Cardinal.aleph 1)
    (α γ : OmegaOne) (τ : TopologicalSpace (Carrier X₀ α))
    (hT2 : @T2Space _ τ) (hFC : @FirstCountableTopology _ τ) (hZD : @ZeroDimensionalSpace _ τ)
    (p q : Carrier X₀ α) (hqp : q ≠ p) :
    @ContinuousAt _ _ τ _ (suslinStepH X₀ hs α γ τ p) q := by
  classical
  obtain ⟨-, hcl, hpU, -, -⟩ := clopenBasis_spec α τ hT2 hFC hZD p
  set n := firstDiff α τ p q
  obtain ⟨hq1, hq2⟩ := firstDiff_spec α τ hT2 hFC hZD hqp
  let A : Set (Carrier X₀ α) := clopenBasis α τ p n \ clopenBasis α τ p (n + 1)
  have hAo : @IsOpen _ τ A := isOpen_sdiff_top τ (hcl n).isOpen (hcl (n + 1)).isClosed
  have hqA : q ∈ A := ⟨hq1, hq2⟩
  have hconst : ∀ q' ∈ A, suslinStepH X₀ hs α γ τ p q' = suslinStepH X₀ hs α γ τ p q := by
    intro q' hq'
    have hq'p : q' ≠ p := fun heq ↦ hq'.2 (heq ▸ hpU (n + 1))
    have hfd : firstDiff α τ p q' = n :=
      firstDiff_eq_of_mem_shell α τ hT2 hFC hZD hq'.1 hq'.2
    simp only [suslinStepH, ite_eq_right hq'p, ite_eq_right hqp, hfd]
    rfl
  exact (@continuousAt_const _ _ τ _ q (suslinStepH X₀ hs α γ τ p q)).congr
    (Filter.eventuallyEq_iff_exists_mem.2
      ⟨A, @IsOpen.mem_nhds _ τ q A hAo hqA, fun q' hq' ↦ (hconst q' hq').symm⟩)

@[instance_reducible]
private def stageTop {X₀ : Type} [TopologicalSpace X₀]
    (hs : splittingNumber = Cardinal.aleph 1) :
    ∀ β : OmegaOne, TopologicalSpace (Carrier X₀ β) := by
  classical
  exact WellFounded.fix wellFounded_lt fun β rec ↦
    if hbot : β = ⊥ then
      @instTopologicalSpaceProd X₀ (Iio β → Bool) _ Pi.topologicalSpace
    else if hsucc : ∃ δ : OmegaOne, β = Order.succ δ then
      let δ := Classical.choose hsucc
      have hβ : β = Order.succ δ := Classical.choose_spec hsucc
      have hδβ : δ < β := hβ ▸ Order.lt_succ δ
      have hαβ : (unpair δ).1 < β := lt_of_le_of_lt (unpair_fst_le δ) hδβ
      let τδ := rec δ hδβ
      let τα := rec (unpair δ).1 hαβ
      let τres := @resTop (Carrier X₀ (unpair δ).1) τα
        (suslinStepH X₀ hs (unpair δ).1 (unpair δ).2 τα)
      TopologicalSpace.induced (restrict (hβ ▸ Order.le_succ δ)) τδ ⊓
        TopologicalSpace.induced (fun x : Carrier X₀ β ↦ toRes δ (hβ ▸ x)) τres
    else
      ⨅ α : Iio β, TopologicalSpace.induced (restrict α.property.le) (rec α.val α.property)

private theorem stageTop_bot {X₀ : Type} [TopologicalSpace X₀]
    (hs : splittingNumber = Cardinal.aleph 1) :
    stageTop (X₀ := X₀) hs ⊥ =
      @instTopologicalSpaceProd X₀ (Iio (⊥ : OmegaOne) → Bool) _ Pi.topologicalSpace := by
  classical
  conv_lhs => unfold stageTop
  rw [WellFounded.fix_eq]
  exact dite_eq_left rfl

private theorem stageTop_succ_cast {X₀ : Type} [TopologicalSpace X₀]
    (hs : splittingNumber = Cardinal.aleph 1) (δ : OmegaOne)
    (rec : ∀ y, y < Order.succ δ → TopologicalSpace (Carrier X₀ y))
    (hrec : ∀ y (hy : y < Order.succ δ), rec y hy = stageTop (X₀ := X₀) hs y)
    {δ' : OmegaOne} (hδ' : δ' = δ) (hβ : Order.succ δ = Order.succ δ') :
    let hδβ : δ' < Order.succ δ := hβ ▸ Order.lt_succ δ'
    let hαβ : (unpair δ').1 < Order.succ δ := lt_of_le_of_lt (unpair_fst_le δ') hδβ
    let τδ := rec δ' hδβ
    let τα := rec (unpair δ').1 hαβ
    let τres := @resTop (Carrier X₀ (unpair δ').1) τα
      (suslinStepH X₀ hs (unpair δ').1 (unpair δ').2 τα)
    TopologicalSpace.induced (restrict (hβ ▸ Order.le_succ δ')) τδ ⊓
      TopologicalSpace.induced (fun x : Carrier X₀ (Order.succ δ) ↦ toRes δ' (hβ ▸ x)) τres =
    TopologicalSpace.induced (restrict (Order.le_succ δ)) (stageTop (X₀ := X₀) hs δ) ⊓
      TopologicalSpace.induced (toRes δ)
        (@resTop (Carrier X₀ (unpair δ).1) (stageTop (X₀ := X₀) hs (unpair δ).1)
          (suslinStepH X₀ hs (unpair δ).1 (unpair δ).2 (stageTop (X₀ := X₀) hs (unpair δ).1))) := by
  subst hδ'
  dsimp only
  rw [hrec δ' (Order.lt_succ δ'),
    hrec (unpair δ').1 (lt_of_le_of_lt (unpair_fst_le δ') (Order.lt_succ δ'))]

private theorem stageTop_succ {X₀ : Type} [TopologicalSpace X₀]
    (hs : splittingNumber = Cardinal.aleph 1) (δ : OmegaOne) :
    stageTop (X₀ := X₀) hs (Order.succ δ) =
      TopologicalSpace.induced (restrict (Order.le_succ δ)) (stageTop (X₀ := X₀) hs δ) ⊓
        TopologicalSpace.induced (toRes δ)
          (@resTop (Carrier X₀ (unpair δ).1) (stageTop (X₀ := X₀) hs (unpair δ).1)
            (suslinStepH X₀ hs (unpair δ).1 (unpair δ).2
              (stageTop (X₀ := X₀) hs (unpair δ).1))) := by
  classical
  conv_lhs => unfold stageTop
  rw [WellFounded.fix_eq]
  have hbot : Order.succ δ ≠ ⊥ := (Order.lt_succ δ).ne_bot
  have hsucc : ∃ δ' : OmegaOne, Order.succ δ = Order.succ δ' := ⟨δ, rfl⟩
  rw [dite_eq_right hbot, dite_eq_left hsucc]
  exact stageTop_succ_cast hs δ _ (fun _ _ ↦ rfl)
    (Order.succ_injective (Classical.choose_spec hsucc).symm) (Classical.choose_spec hsucc)

private theorem stageTop_limit {X₀ : Type} [TopologicalSpace X₀]
    (hs : splittingNumber = Cardinal.aleph 1) {β : OmegaOne} (hbot : β ≠ ⊥)
    (hlim : ∀ α < β, Order.succ α < β) :
    stageTop (X₀ := X₀) hs β =
      ⨅ α : Iio β, TopologicalSpace.induced (restrict α.property.le)
        (stageTop (X₀ := X₀) hs α.val) := by
  classical
  conv_lhs => unfold stageTop
  rw [WellFounded.fix_eq]
  have hnsucc : ¬ ∃ δ : OmegaOne, β = Order.succ δ := by
    rintro ⟨δ, rfl⟩
    exact lt_irrefl (Order.succ δ) (hlim δ (Order.lt_succ δ))
  rw [dite_eq_right hbot, dite_eq_right hnsucc]
  rfl

/-- The `ω₁`-inverse-limit resolution topology on `X₀ × (OmegaOne → Bool)`. -/
@[instance_reducible]
def topTop (X₀ : Type) [TopologicalSpace X₀]
    (hs : splittingNumber = Cardinal.aleph 1) : TopologicalSpace (X₀ × (OmegaOne → Bool)) :=
  ⨅ α : OmegaOne, TopologicalSpace.induced (restrictTop α) (stageTop (X₀ := X₀) hs α)

private theorem stage_succ_isClosedEmbedding {X₀ : Type} {δ : OmegaOne}
    {τδ : TopologicalSpace (Carrier X₀ δ)}
    {τα : TopologicalSpace (Carrier X₀ (unpair δ).1)}
    (hT2α : @T2Space (Carrier X₀ (unpair δ).1) τα)
    (hcont : @Continuous _ _ τδ τα (restrict (unpair_fst_le δ)))
    (h : Carrier X₀ (unpair δ).1 → Carrier X₀ (unpair δ).1 → Bool) :
    @IsClosedEmbedding (Carrier X₀ (Order.succ δ))
      (Carrier X₀ δ × (Carrier X₀ (unpair δ).1 × Bool))
      (TopologicalSpace.induced (restrict (Order.le_succ δ)) τδ ⊓
        TopologicalSpace.induced (toRes δ) (@resTop (Carrier X₀ (unpair δ).1) τα h))
      (@instTopologicalSpaceProd _ _ τδ (@resTop (Carrier X₀ (unpair δ).1) τα h))
      (fun x ↦ (restrict (Order.le_succ δ) x, toRes δ x)) := by
  let τres := @resTop (Carrier X₀ (unpair δ).1) τα h
  let τsucc := TopologicalSpace.induced (restrict (Order.le_succ δ)) τδ ⊓
    TopologicalSpace.induced (toRes δ) τres
  let Φ : Carrier X₀ (Order.succ δ) →
      Carrier X₀ δ × (Carrier X₀ (unpair δ).1 × Bool) :=
    fun x ↦ (restrict (Order.le_succ δ) x, toRes δ x)
  have hind : @IsInducing _ _ τsucc (@instTopologicalSpaceProd _ _ τδ τres) Φ := by
    refine ⟨?_⟩
    change τsucc = TopologicalSpace.induced Φ
      (TopologicalSpace.induced Prod.fst τδ ⊓ TopologicalSpace.induced Prod.snd τres)
    rw [induced_inf, induced_compose, induced_compose]
    rfl
  have hinj : Injective Φ := by
    intro x y hxy
    have h1 : restrict (Order.le_succ δ) x = restrict (Order.le_succ δ) y := congrArg Prod.fst hxy
    have h2 : toRes δ x = toRes δ y := congrArg Prod.snd hxy
    refine Prod.ext (Prod.ext_iff.1 h1).1 (funext fun ξ ↦ ?_)
    have hle : ξ.val ≤ δ := Order.le_of_lt_succ ξ.property
    rcases lt_or_eq_of_le hle with hlt | heq
    · exact congrFun (Prod.ext_iff.1 h1).2 ⟨ξ.val, hlt⟩
    · have hξ : ξ = ⟨δ, Order.lt_succ δ⟩ := Subtype.ext heq
      rw [hξ]
      exact (Prod.ext_iff.1 h2).2
  have hrange : range Φ =
      {p : Carrier X₀ δ × (Carrier X₀ (unpair δ).1 × Bool) |
        restrict (unpair_fst_le δ) p.1 = p.2.1} := by
    classical
    ext ⟨u, r, t⟩
    constructor
    · rintro ⟨x, hx⟩
      have h1 : restrict (Order.le_succ δ) x = u := congrArg Prod.fst hx
      have h2 : toRes δ x = (r, t) := congrArg Prod.snd hx
      change restrict (unpair_fst_le δ) u = r
      rw [← h1]
      exact (Prod.ext_iff.1 h2).1
    · intro heq
      change restrict (unpair_fst_le δ) u = r at heq
      let x0 : Carrier X₀ (Order.succ δ) :=
        (u.1, fun ξ ↦ if hξ : ξ.val < δ then u.2 ⟨ξ.val, hξ⟩ else t)
      have hrest : restrict (Order.le_succ δ) x0 = u := by
        refine Prod.ext rfl (funext fun ξ ↦ ?_)
        exact dite_eq_left ξ.property
      refine ⟨x0, Prod.ext hrest (Prod.ext ?_ ?_)⟩
      · change restrict (unpair_fst_le δ) (restrict (Order.le_succ δ) x0) = r
        rw [hrest, heq]
      · exact dite_eq_right (lt_irrefl δ)
  have hcl : @IsClosed _ (@instTopologicalSpaceProd _ _ τδ τres) (range Φ) := by
    rw [hrange]
    have hf1 : @Continuous _ _ (@instTopologicalSpaceProd _ _ τδ τres) τα
        (fun p : Carrier X₀ δ × (Carrier X₀ (unpair δ).1 × Bool) ↦
          restrict (unpair_fst_le δ) p.1) :=
      hcont.comp (@continuous_fst _ _ τδ τres)
    have hf2 : @Continuous _ _ (@instTopologicalSpaceProd _ _ τδ τres) τα
        (fun p : Carrier X₀ δ × (Carrier X₀ (unpair δ).1 × Bool) ↦ p.2.1) :=
      (@continuous_fst_resTop _ τα h).comp (@continuous_snd _ _ τδ τres)
    exact @isClosed_eq (Carrier X₀ (unpair δ).1)
      (Carrier X₀ δ × (Carrier X₀ (unpair δ).1 × Bool))
      τα (@instTopologicalSpaceProd _ _ τδ τres) hT2α _ _ hf1 hf2
  exact ⟨⟨hind, hinj⟩, hcl⟩

private theorem stage_limit_isClosedEmbedding {X₀ : Type}
    {β : OmegaOne} (hbot : β ≠ ⊥) (hlim : ∀ α < β, Order.succ α < β)
    (τ : ∀ α : Iio β, TopologicalSpace (Carrier X₀ α.val))
    (hT2 : ∀ α : Iio β, @T2Space (Carrier X₀ α.val) (τ α))
    (hcont : ∀ (α γ : Iio β) (h : α.val ≤ γ.val), @Continuous _ _ (τ γ) (τ α) (restrict h)) :
    @IsClosedEmbedding (Carrier X₀ β) (∀ α : Iio β, Carrier X₀ α.val)
      (⨅ α : Iio β, TopologicalSpace.induced (restrict α.property.le) (τ α))
      (@Pi.topologicalSpace (Iio β) (fun α ↦ Carrier X₀ α.val) τ)
      (fun x α ↦ restrict α.property.le x) := by
  let : ∀ α : Iio β, TopologicalSpace (Carrier X₀ α.val) := τ
  have : ∀ α : Iio β, T2Space (Carrier X₀ α.val) := hT2
  let Ψ : Carrier X₀ β → (∀ α : Iio β, Carrier X₀ α.val) :=
    fun x α ↦ restrict α.property.le x
  let τlim := ⨅ α : Iio β, TopologicalSpace.induced (restrict α.property.le) (τ α)
  have hind : @IsInducing _ _ τlim Pi.topologicalSpace Ψ := by
    refine ⟨?_⟩
    change τlim = TopologicalSpace.induced Ψ
      (⨅ α : Iio β, TopologicalSpace.induced (fun f ↦ f α) (τ α))
    rw [induced_iInf]
    refine iInf_congr fun α ↦ ?_
    rw [induced_compose]
    rfl
  have hbot_lt : (⊥ : OmegaOne) < β := bot_lt_iff_ne_bot.2 hbot
  have hinj : Injective Ψ := by
    intro x y hxy
    refine Prod.ext ?_ (funext fun ξ ↦ ?_)
    · have h0 : restrict bot_le x = restrict bot_le y := congrFun hxy ⟨⊥, hbot_lt⟩
      exact (Prod.ext_iff.1 h0).1
    · have hsucc_lt : Order.succ ξ.val < β := hlim ξ.val ξ.property
      have h1 : restrict hsucc_lt.le x = restrict hsucc_lt.le y :=
        congrFun hxy ⟨Order.succ ξ.val, hsucc_lt⟩
      exact congrFun (Prod.ext_iff.1 h1).2 ⟨ξ.val, Order.lt_succ ξ.val⟩
  have hrange : range Ψ =
      {f : ∀ α : Iio β, Carrier X₀ α.val |
        ∀ (α γ : Iio β) (h : α.val ≤ γ.val), restrict h (f γ) = f α} := by
    ext f
    constructor
    · rintro ⟨x, rfl⟩ α γ h; rfl
    · intro hcoh
      let x : Carrier X₀ β :=
        ((f ⟨⊥, hbot_lt⟩).1,
          fun ξ ↦ (f ⟨Order.succ ξ.val, hlim ξ.val ξ.property⟩).2 ⟨ξ.val, Order.lt_succ ξ.val⟩)
      refine ⟨x, funext fun α ↦ Prod.ext ?_ (funext fun ξ ↦ ?_)⟩
      · have h1 : restrict bot_le (f α) = f ⟨⊥, hbot_lt⟩ := hcoh ⟨⊥, hbot_lt⟩ α bot_le
        exact (Prod.ext_iff.1 h1).1.symm
      · have hle : Order.succ ξ.val ≤ α.val := Order.succ_le_of_lt ξ.property
        have h1 : restrict hle (f α) =
            f ⟨Order.succ ξ.val, hlim ξ.val (lt_trans ξ.property α.property)⟩ :=
          hcoh ⟨Order.succ ξ.val, hlim ξ.val (lt_trans ξ.property α.property)⟩ α hle
        exact (congrFun (Prod.ext_iff.1 h1).2 ⟨ξ.val, Order.lt_succ ξ.val⟩).symm
  have hcl : IsClosed (range Ψ) := by
    rw [hrange]
    have hEq : {f : ∀ α : Iio β, Carrier X₀ α.val |
        ∀ (α γ : Iio β) (h : α.val ≤ γ.val), restrict h (f γ) = f α} =
        ⋂ (α : Iio β) (γ : Iio β) (h : α.val ≤ γ.val),
          {f : ∀ α : Iio β, Carrier X₀ α.val | restrict h (f γ) = f α} := by
      ext f; simp
    rw [hEq]
    refine isClosed_iInter fun α ↦ isClosed_iInter fun γ ↦ isClosed_iInter fun h ↦ ?_
    exact isClosed_eq ((hcont α γ h).comp (continuous_apply γ)) (continuous_apply α)
  exact ⟨⟨hind, hinj⟩, hcl⟩

private theorem topTop_isClosedEmbedding_aux {X₀ : Type}
    (τ : ∀ α : OmegaOne, TopologicalSpace (Carrier X₀ α))
    (hT2 : ∀ α : OmegaOne, @T2Space (Carrier X₀ α) (τ α))
    (hcont : ∀ (α γ : OmegaOne) (h : α ≤ γ), @Continuous _ _ (τ γ) (τ α) (restrict h)) :
    @IsClosedEmbedding (X₀ × (OmegaOne → Bool)) (∀ α : OmegaOne, Carrier X₀ α)
      (⨅ α : OmegaOne, TopologicalSpace.induced (restrictTop α) (τ α))
      (@Pi.topologicalSpace OmegaOne (fun α ↦ Carrier X₀ α) τ)
      (fun x α ↦ restrictTop α x) := by
  let : ∀ α : OmegaOne, TopologicalSpace (Carrier X₀ α) := τ
  have : ∀ α : OmegaOne, T2Space (Carrier X₀ α) := hT2
  let Ψ : X₀ × (OmegaOne → Bool) → (∀ α : OmegaOne, Carrier X₀ α) :=
    fun x α ↦ restrictTop α x
  let τtop := ⨅ α : OmegaOne, TopologicalSpace.induced (restrictTop α) (τ α)
  have hind : @IsInducing _ _ τtop Pi.topologicalSpace Ψ := by
    refine ⟨?_⟩
    change τtop = TopologicalSpace.induced Ψ
      (⨅ α : OmegaOne, TopologicalSpace.induced (fun f ↦ f α) (τ α))
    rw [induced_iInf]
    refine iInf_congr fun α ↦ ?_
    rw [induced_compose]
    rfl
  have hinj : Injective Ψ := by
    intro x y hxy
    refine Prod.ext ?_ (funext fun ξ ↦ ?_)
    · have h0 : restrictTop ⊥ x = restrictTop ⊥ y := congrFun hxy ⊥
      exact (Prod.ext_iff.1 h0).1
    · have h1 : restrictTop (Order.succ ξ) x = restrictTop (Order.succ ξ) y :=
        congrFun hxy (Order.succ ξ)
      exact congrFun (Prod.ext_iff.1 h1).2 ⟨ξ, Order.lt_succ ξ⟩
  have hrange : range Ψ =
      {f : ∀ α : OmegaOne, Carrier X₀ α |
        ∀ (α γ : OmegaOne) (h : α ≤ γ), restrict h (f γ) = f α} := by
    ext f
    constructor
    · rintro ⟨x, rfl⟩ α γ h; rfl
    · intro hcoh
      let x : X₀ × (OmegaOne → Bool) :=
        ((f ⊥).1, fun ξ ↦ (f (Order.succ ξ)).2 ⟨ξ, Order.lt_succ ξ⟩)
      refine ⟨x, funext fun α ↦ Prod.ext ?_ (funext fun ξ ↦ ?_)⟩
      · have h1 : restrict bot_le (f α) = f ⊥ := hcoh ⊥ α bot_le
        exact (Prod.ext_iff.1 h1).1.symm
      · have hle : Order.succ ξ.val ≤ α := Order.succ_le_of_lt ξ.property
        have h1 : restrict hle (f α) = f (Order.succ ξ.val) := hcoh (Order.succ ξ.val) α hle
        exact (congrFun (Prod.ext_iff.1 h1).2 ⟨ξ.val, Order.lt_succ ξ.val⟩).symm
  have hcl : IsClosed (range Ψ) := by
    rw [hrange]
    have hEq : {f : ∀ α : OmegaOne, Carrier X₀ α |
        ∀ (α γ : OmegaOne) (h : α ≤ γ), restrict h (f γ) = f α} =
        ⋂ (α : OmegaOne) (γ : OmegaOne) (h : α ≤ γ),
          {f : ∀ α : OmegaOne, Carrier X₀ α | restrict h (f γ) = f α} := by
      ext f; simp
    rw [hEq]
    refine isClosed_iInter fun α ↦ isClosed_iInter fun γ ↦ isClosed_iInter fun h ↦ ?_
    exact isClosed_eq ((hcont α γ h).comp (continuous_apply γ)) (continuous_apply α)
  exact ⟨⟨hind, hinj⟩, hcl⟩

private theorem exists_stage_ne_of_injective_tendsto {X₀ : Type} [TopologicalSpace X₀]
    (hs : splittingNumber = Cardinal.aleph 1)
    {f : ℕ → X₀ × (OmegaOne → Bool)} {z : X₀ × (OmegaOne → Bool)}
    (hinj : Injective f)
    (htend : @Tendsto ℕ (X₀ × (OmegaOne → Bool)) f atTop (@nhds _ (topTop X₀ hs) z)) :
    ∃ (g : ℕ → X₀ × (OmegaOne → Bool)) (α : OmegaOne),
      (∀ k, restrictTop α (g k) ≠ restrictTop α z) ∧
      @Tendsto ℕ (X₀ × (OmegaOne → Bool)) g atTop (@nhds _ (topTop X₀ hs) z) := by
  classical
  have hshift : ∃ N : ℕ, ∀ k, f (k + N) ≠ z := by
    by_cases h : ∃ k₀ : ℕ, f k₀ = z
    · rcases h with ⟨k₀, hk₀⟩
      refine ⟨k₀ + 1, fun k hk ↦ ?_⟩
      have : k + (k₀ + 1) = k₀ := hinj (hk.trans hk₀.symm)
      omega
    · push Not at h
      exact ⟨0, fun k ↦ h (k + 0)⟩
  obtain ⟨N, hN⟩ := hshift
  let g : ℕ → X₀ × (OmegaOne → Bool) := fun k ↦ f (k + N)
  have hg_tend : @Tendsto ℕ (X₀ × (OmegaOne → Bool)) g atTop (@nhds _ (topTop X₀ hs) z) :=
    htend.comp (tendsto_add_atTop_nat N)
  have hsep : ∀ k : ℕ, ∃ α : OmegaOne, restrictTop α (g k) ≠ restrictTop α z := by
    intro k
    by_cases h1 : (g k).1 ≠ z.1
    · exact ⟨⊥, fun heq ↦ h1 (Prod.ext_iff.1 heq).1⟩
    · push Not at h1
      have h2 : ∃ ξ : OmegaOne, (g k).2 ξ ≠ z.2 ξ := by
        by_contra hall
        push Not at hall
        exact hN k (Prod.ext h1 (funext hall))
      obtain ⟨ξ, hξ⟩ := h2
      refine ⟨Order.succ ξ, fun heq ↦ hξ ?_⟩
      exact congrFun (Prod.ext_iff.1 heq).2 ⟨ξ, Order.lt_succ ξ⟩
  choose αk hαk using hsep
  obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range αk)
  refine ⟨g, α, fun k heq ↦ hαk k ?_, hg_tend⟩
  have hle : αk k ≤ α := hα ⟨k, rfl⟩
  rw [← restrict_restrictTop hle (g k), ← restrict_restrictTop hle z, heq]

section GenericBase

variable {X₀ : Type} [TopologicalSpace X₀]
  [CompactSpace X₀] [T2Space X₀] [FirstCountableTopology X₀] [ZeroDimensionalSpace X₀]

private theorem stage_invariants (hs : splittingNumber = Cardinal.aleph 1) :
    ∀ β : OmegaOne,
      @CompactSpace _ (stageTop (X₀ := X₀) hs β) ∧
      @T2Space _ (stageTop (X₀ := X₀) hs β) ∧
      @FirstCountableTopology _ (stageTop (X₀ := X₀) hs β) ∧
      @ZeroDimensionalSpace _ (stageTop (X₀ := X₀) hs β) ∧
      (∀ α (h : α ≤ β),
        @Continuous _ _ (stageTop (X₀ := X₀) hs β) (stageTop (X₀ := X₀) hs α) (restrict h)) := by
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    by_cases hbot : β = ⊥
    · subst hbot
      rw [stageTop_bot]
      let : TopologicalSpace (Carrier X₀ ⊥) :=
        @instTopologicalSpaceProd X₀ (Iio (⊥ : OmegaOne) → Bool) _ Pi.topologicalSpace
      have : Countable (Iio (⊥ : OmegaOne)) := (OmegaOne.countable_Iio ⊥).to_subtype
      refine ⟨inferInstance, inferInstance, inferInstance, inferInstance, fun α hle ↦ ?_⟩
      have hα : α = ⊥ := le_bot_iff.1 hle
      subst hα
      rw [stageTop_bot]
      exact continuous_id
    · by_cases hsucc : ∃ δ : OmegaOne, β = Order.succ δ
      · rcases hsucc with ⟨δ, rfl⟩
        have hδ := ih δ (Order.lt_succ δ)
        have hα := ih (unpair δ).1 (lt_of_le_of_lt (unpair_fst_le δ) (Order.lt_succ δ))
        rcases hδ with ⟨hKδ, hT2δ, hFCδ, hZDδ, hcontδ⟩
        rcases hα with ⟨hKα, hT2α, hFCα, hZDα, -⟩
        have hh : ∀ p q, q ≠ p →
            @ContinuousAt _ _ (stageTop (X₀ := X₀) hs (unpair δ).1) _
              (suslinStepH X₀ hs (unpair δ).1 (unpair δ).2
                (stageTop (X₀ := X₀) hs (unpair δ).1) p) q :=
          suslinStepH_continuousAt hs (unpair δ).1 (unpair δ).2 _ hT2α hFCα hZDα
        let τres := @resTop (Carrier X₀ (unpair δ).1)
          (stageTop (X₀ := X₀) hs (unpair δ).1)
          (suslinStepH X₀ hs (unpair δ).1 (unpair δ).2 (stageTop (X₀ := X₀) hs (unpair δ).1))
        have hKres : @CompactSpace _ τres := @compactSpace_resTop _
          (stageTop (X₀ := X₀) hs (unpair δ).1) hKα hT2α _ hh
        have hT2res : @T2Space _ τres := @t2Space_resTop _
          (stageTop (X₀ := X₀) hs (unpair δ).1) hT2α _
        have hFCres : @FirstCountableTopology _ τres := @firstCountable_resTop _
          (stageTop (X₀ := X₀) hs (unpair δ).1) hT2α hFCα _ hh
        have hZDres : @ZeroDimensionalSpace _ τres := @zeroDimensional_resTop _
          (stageTop (X₀ := X₀) hs (unpair δ).1) hT2α hZDα _ hh
        have hemb := stage_succ_isClosedEmbedding hT2α (hcontδ (unpair δ).1 (unpair_fst_le δ))
          (suslinStepH X₀ hs (unpair δ).1 (unpair δ).2 (stageTop (X₀ := X₀) hs (unpair δ).1))
        rw [← stageTop_succ] at hemb
        obtain ⟨hKsucc, hT2succ, hFCsucc, hcont_step⟩ :=
          closedEmbedding_prod_invariants (stageTop (X₀ := X₀) hs (Order.succ δ))
            (stageTop (X₀ := X₀) hs δ) τres hKδ hKres hT2δ hT2res hFCδ hFCres hemb
        have hZDsucc : @ZeroDimensionalSpace _ (stageTop (X₀ := X₀) hs (Order.succ δ)) :=
          closedEmbedding_prod_zeroDimensional (stageTop (X₀ := X₀) hs (Order.succ δ))
            (stageTop (X₀ := X₀) hs δ) τres hZDδ hZDres hemb
        refine ⟨hKsucc, hT2succ, hFCsucc, hZDsucc, fun α hle ↦ ?_⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact @continuous_id _ (stageTop (X₀ := X₀) hs (Order.succ δ))
        · have hαδ : α ≤ δ := Order.le_of_lt_succ hlt
          exact continuous_comp_top (stageTop (X₀ := X₀) hs (Order.succ δ))
            (stageTop (X₀ := X₀) hs δ) (stageTop (X₀ := X₀) hs α) (hcontδ α hαδ) hcont_step
      · have hlim : ∀ α < β, Order.succ α < β := fun α hα ↦
          lt_of_le_of_ne (Order.succ_le_of_lt hα) (fun heq ↦ hsucc ⟨α, heq.symm⟩)
        have hemb := stage_limit_isClosedEmbedding hbot hlim
          (fun α : Iio β ↦ stageTop (X₀ := X₀) hs α.val)
          (fun α ↦ (ih α.val α.property).2.1)
          (fun α γ h ↦ (ih γ.val γ.property).2.2.2.2 α.val h)
        rw [← stageTop_limit (X₀ := X₀) hs hbot hlim] at hemb
        let : ∀ α : Iio β, TopologicalSpace (Carrier X₀ α.val) :=
          fun α ↦ stageTop (X₀ := X₀) hs α.val
        have : ∀ α : Iio β, CompactSpace (Carrier X₀ α.val) :=
          fun α ↦ (ih α.val α.property).1
        have : ∀ α : Iio β, T2Space (Carrier X₀ α.val) :=
          fun α ↦ (ih α.val α.property).2.1
        have : ∀ α : Iio β, FirstCountableTopology (Carrier X₀ α.val) :=
          fun α ↦ (ih α.val α.property).2.2.1
        have : ∀ α : Iio β, ZeroDimensionalSpace (Carrier X₀ α.val) :=
          fun α ↦ (ih α.val α.property).2.2.2.1
        have : Countable (Iio β) := (OmegaOne.countable_Iio β).to_subtype
        let : TopologicalSpace (Carrier X₀ β) := stageTop (X₀ := X₀) hs β
        refine ⟨hemb.compactSpace, hemb.isEmbedding.t2Space,
          hemb.isEmbedding.firstCountableTopology,
          zeroDimensionalSpace_of_isInducing hemb.isEmbedding.isInducing, fun α hle ↦ ?_⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact continuous_id
        · exact (continuous_apply (⟨α, hlt⟩ : Iio β)).comp hemb.continuous

private theorem topTop_isClosedEmbedding (hs : splittingNumber = Cardinal.aleph 1) :
    @IsClosedEmbedding (X₀ × (OmegaOne → Bool)) (∀ α : OmegaOne, Carrier X₀ α)
      (topTop X₀ hs)
      (@Pi.topologicalSpace OmegaOne (fun α ↦ Carrier X₀ α)
        (fun α ↦ stageTop (X₀ := X₀) hs α))
      (fun x α ↦ restrictTop α x) :=
  topTop_isClosedEmbedding_aux
    (fun α ↦ stageTop (X₀ := X₀) hs α)
    (fun α ↦ (stage_invariants (X₀ := X₀) hs α).2.1)
    (fun α γ h ↦ (stage_invariants (X₀ := X₀) hs γ).2.2.2.2 α h)

/-- `topTop X₀ hs` is compact. -/
theorem topTop_compactSpace (hs : splittingNumber = Cardinal.aleph 1) :
    @CompactSpace (X₀ × (OmegaOne → Bool)) (topTop X₀ hs) :=
  closedEmbedding_pi_compact (topTop X₀ hs)
    (fun α ↦ stageTop (X₀ := X₀) hs α)
    (fun α ↦ (stage_invariants (X₀ := X₀) hs α).1)
    (topTop_isClosedEmbedding (X₀ := X₀) hs)

/-- `topTop X₀ hs` is Hausdorff. -/
theorem topTop_t2Space (hs : splittingNumber = Cardinal.aleph 1) :
    @T2Space (X₀ × (OmegaOne → Bool)) (topTop X₀ hs) :=
  closedEmbedding_pi_t2 (topTop X₀ hs)
    (fun α ↦ stageTop (X₀ := X₀) hs α)
    (fun α ↦ (stage_invariants (X₀ := X₀) hs α).2.1)
    (topTop_isClosedEmbedding (X₀ := X₀) hs)

/-- `topTop X₀ hs` is zero-dimensional. -/
theorem topTop_zeroDimensionalSpace (hs : splittingNumber = Cardinal.aleph 1) :
    @ZeroDimensionalSpace (X₀ × (OmegaOne → Bool)) (topTop X₀ hs) :=
  closedEmbedding_pi_zeroDimensional (topTop X₀ hs)
    (fun α ↦ stageTop (X₀ := X₀) hs α)
    (fun α ↦ (stage_invariants (X₀ := X₀) hs α).2.2.2.1)
    (topTop_isClosedEmbedding (X₀ := X₀) hs)

omit [CompactSpace X₀] [T2Space X₀] [FirstCountableTopology X₀] [ZeroDimensionalSpace X₀] in
/-- The projection `Prod.fst : X₀ × (OmegaOne → Bool) → X₀` is continuous for `topTop X₀ hs`. -/
theorem topTop_continuous_fst (hs : splittingNumber = Cardinal.aleph 1) :
    @Continuous (X₀ × (OmegaOne → Bool)) X₀ (topTop X₀ hs) _ Prod.fst := by
  have h1 : @Continuous _ _ (topTop X₀ hs) (stageTop (X₀ := X₀) hs ⊥) (restrictTop ⊥) :=
    continuous_iff_le_induced.2 (iInf_le _ ⊥)
  have h2 : @Continuous (Carrier X₀ ⊥) X₀ (stageTop (X₀ := X₀) hs ⊥) _ Prod.fst := by
    rw [stageTop_bot]
    exact @continuous_fst X₀ (Iio (⊥ : OmegaOne) → Bool) _ Pi.topologicalSpace
  exact continuous_comp_top (topTop X₀ hs) (stageTop (X₀ := X₀) hs ⊥) _ h2 h1

omit [CompactSpace X₀] [T2Space X₀] [FirstCountableTopology X₀] [ZeroDimensionalSpace X₀] in
private theorem topTop_continuous_toResTop (hs : splittingNumber = Cardinal.aleph 1)
    (β : OmegaOne) :
    @Continuous _ _ (topTop X₀ hs)
      (@resTop (Carrier X₀ (unpair β).1)
        (stageTop (X₀ := X₀) hs (unpair β).1)
        (suslinStepH X₀ hs (unpair β).1 (unpair β).2 (stageTop (X₀ := X₀) hs (unpair β).1)))
      (toResTop β) := by
  have h1 : @Continuous _ _ (topTop X₀ hs) (stageTop (X₀ := X₀) hs (Order.succ β))
      (restrictTop (Order.succ β)) :=
    continuous_iff_le_induced.2 (iInf_le _ (Order.succ β))
  have h2 : @Continuous _ _ (stageTop (X₀ := X₀) hs (Order.succ β))
      (@resTop (Carrier X₀ (unpair β).1)
        (stageTop (X₀ := X₀) hs (unpair β).1)
        (suslinStepH X₀ hs (unpair β).1 (unpair β).2 (stageTop (X₀ := X₀) hs (unpair β).1)))
      (toRes β) := by
    rw [continuous_iff_le_induced, stageTop_succ]
    exact inf_le_right
  exact continuous_comp_top (topTop X₀ hs) (stageTop (X₀ := X₀) hs (Order.succ β)) _ h2 h1

/-- `topTop X₀ hs` admits no nontrivial convergent sequence. -/
theorem topTop_not_hasNontrivialConvergentSequence (hs : splittingNumber = Cardinal.aleph 1) :
    ¬@HasNontrivialConvergentSequence (X₀ × (OmegaOne → Bool)) (topTop X₀ hs) := by
  classical
  rintro ⟨⟨f, z, hinj, htend⟩⟩
  obtain ⟨g, α, hne, hg_tend⟩ := exists_stage_ne_of_injective_tendsto (X₀ := X₀) hs hinj htend
  have hinv := stage_invariants (X₀ := X₀) hs α
  rcases hinv with ⟨-, hT2α, hFCα, hZDα, -⟩
  let p := restrictTop α z
  let q : ℕ → Carrier X₀ α := fun k ↦ restrictTop α (g k)
  have hq_tend : @Tendsto ℕ _ q atTop (@nhds _ (stageTop (X₀ := X₀) hs α) p) := by
    have hcont : @Continuous _ _ (topTop X₀ hs) (stageTop (X₀ := X₀) hs α)
        (restrictTop α) := continuous_iff_le_induced.2 (iInf_le _ α)
    exact tendsto_comp_top (topTop X₀ hs) (stageTop (X₀ := X₀) hs α) hcont hg_tend
  let nSeq : ℕ → ℕ := fun k ↦ firstDiff α (stageTop (X₀ := X₀) hs α) p (q k)
  obtain ⟨-, hcl, hpU, hanti, -⟩ :=
    clopenBasis_spec α (stageTop (X₀ := X₀) hs α) hT2α hFCα hZDα p
  have hn_top : Tendsto nSeq atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro N
    have hev : ∀ᶠ k in atTop, q k ∈ clopenBasis α (stageTop (X₀ := X₀) hs α) p N :=
      hq_tend.eventually (isOpen_mem_nhds_top (stageTop (X₀ := X₀) hs α)
        (@IsClopen.isOpen _ (stageTop (X₀ := X₀) hs α) _ (hcl N)) (hpU N))
    obtain ⟨K, hK⟩ := eventually_atTop.1 hev
    refine ⟨K, fun k hk ↦ ?_⟩
    have hqmem := hK k hk
    have hnot := (firstDiff_spec α (stageTop (X₀ := X₀) hs α) hT2α hFCα hZDα (hne k)).2
    by_contra hlt
    exact hnot (hanti (Nat.succ_le_of_lt (not_le.1 hlt)) hqmem)
  have hAinf : (range nSeq).Infinite := by
    intro hfin
    obtain ⟨M, hM⟩ := hfin.bddAbove
    obtain ⟨K, hK⟩ := tendsto_atTop_atTop.1 hn_top (M + 1)
    have h1 : M + 1 ≤ nSeq K := hK K le_rfl
    have h2 : nSeq K ≤ M := hM ⟨K, rfl⟩
    omega
  obtain ⟨γ, hγsplit⟩ := splittingFamily_splits hs hAinf
  let β : OmegaOne := pair (α, γ)
  have hunp : unpair β = (α, γ) := unpair_pair (α, γ)
  have hres_tend := tendsto_comp_top (topTop X₀ hs)
    (@resTop _ (stageTop (X₀ := X₀) hs (unpair β).1)
      (suslinStepH X₀ hs (unpair β).1 (unpair β).2 (stageTop (X₀ := X₀) hs (unpair β).1)))
    (topTop_continuous_toResTop (X₀ := X₀) hs β) hg_tend
  let b : Bool := z.2 β
  have hWnhd : resNbhd (suslinStepH X₀ hs (unpair β).1 (unpair β).2
        (stageTop (X₀ := X₀) hs (unpair β).1))
      (restrictTop (unpair β).1 z) Set.univ {b} ∈
      @nhds _ (@resTop _ (stageTop (X₀ := X₀) hs (unpair β).1)
        (suslinStepH X₀ hs (unpair β).1 (unpair β).2 (stageTop (X₀ := X₀) hs (unpair β).1)))
        (toResTop β z) :=
    @resNbhd_mem_nhds _ (stageTop (X₀ := X₀) hs (unpair β).1) _ _ _ _ _
      (@isOpen_univ _ (stageTop (X₀ := X₀) hs (unpair β).1)) (mem_univ _) (isOpen_discrete _) rfl
  obtain ⟨K, hK⟩ := eventually_atTop.1 (hres_tend.eventually hWnhd)
  have hev_dec : ∀ k ≥ K, decide (nSeq k ∈ splittingFamily hs γ) = b := by
    intro k hk
    have hmem := hK k hk
    have hαeq : (unpair β).1 = α := congrArg Prod.fst hunp
    have hγeq : (unpair β).2 = γ := congrArg Prod.snd hunp
    have hne' : restrictTop (unpair β).1 (g k) ≠ restrictTop (unpair β).1 z := by
      revert hne; intro hne; rw [hαeq]; exact hne k
    rcases hmem with ⟨heq, -⟩ | ⟨-, -, hdec⟩
    · exact False.elim (hne' heq)
    · change suslinStepH X₀ hs (unpair β).1 (unpair β).2 (stageTop (X₀ := X₀) hs (unpair β).1)
        (restrictTop (unpair β).1 z) (restrictTop (unpair β).1 (g k)) = b at hdec
      revert hdec hne'
      generalize (unpair β).1 = α' at hαeq
      generalize (unpair β).2 = γ' at hγeq
      subst hαeq; subst hγeq
      intro hne' hdec
      change (if restrictTop α' (g k) = restrictTop α' z then false
        else decide (firstDiff α' (stageTop (X₀ := X₀) hs α')
          (restrictTop α' z) (restrictTop α' (g k)) ∈ splittingFamily hs γ')) = b at hdec
      rw [ite_eq_right hne'] at hdec
      exact hdec
  cases hb : b with
  | true =>
    have hsub : range nSeq \ splittingFamily hs γ ⊆ nSeq '' Iio K := by
      rintro _ ⟨⟨k, rfl⟩, hnot⟩
      refine ⟨k, ?_, rfl⟩
      by_contra hge
      have hdec := hev_dec k (not_lt.1 hge)
      rw [hb, decide_eq_true_eq] at hdec
      exact hnot hdec
    exact hγsplit.2 (((Set.finite_lt_nat K).image nSeq).subset hsub)
  | false =>
    have hsub : range nSeq ∩ splittingFamily hs γ ⊆ nSeq '' Iio K := by
      rintro _ ⟨⟨k, rfl⟩, hmem⟩
      refine ⟨k, ?_, rfl⟩
      by_contra hge
      have hdec := hev_dec k (not_lt.1 hge)
      rw [hb, decide_eq_false_iff_not] at hdec
      exact hdec hmem
    exact hγsplit.1 (((Set.finite_lt_nat K).image nSeq).subset hsub)

end GenericBase

end SuslinFedorchuk77Internal

/-! ## Part 3: The irreducible Suslin–Fedorchuk compactum `IrredSuslinFedorchuk77.Space` -/

namespace IrredSuslinFedorchuk77

open SuslinFedorchuk77Internal

/-- The Suslin zero-dimensional base space `S₀ = SuslinPartialDoubleArrow.Space hST`. -/
abbrev Base (hST : SuslinLine.ExistsBinarySouslinTree) : Type :=
  SuslinPartialDoubleArrow.Space hST

/-- The full `ω₁`-stage resolution carrier `S₀ × (OmegaOne → Bool)` over `Base hST`. -/
abbrev FullCarrier (hST : SuslinLine.ExistsBinarySouslinTree) : Type :=
  Base hST × (OmegaOne → Bool)

/-- The `ω₁`-stage resolution topology on `FullCarrier hST`. -/
@[instance_reducible]
def fullTop (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : TopologicalSpace (FullCarrier hST) :=
  topTop (Base hST) hs

private theorem fullTop_compactSpace (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    @CompactSpace (FullCarrier hST) (fullTop hST hs) :=
  have : CompactSpace (Base hST) := SuslinPartialDoubleArrow.compactSpace hST
  have : T2Space (Base hST) := SuslinPartialDoubleArrow.t2Space hST
  have : ZeroDimensionalSpace (Base hST) := SuslinPartialDoubleArrow.zeroDimensionalSpace hST
  topTop_compactSpace (X₀ := Base hST) hs

private theorem fullTop_t2Space (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    @T2Space (FullCarrier hST) (fullTop hST hs) :=
  have : CompactSpace (Base hST) := SuslinPartialDoubleArrow.compactSpace hST
  have : T2Space (Base hST) := SuslinPartialDoubleArrow.t2Space hST
  have : ZeroDimensionalSpace (Base hST) := SuslinPartialDoubleArrow.zeroDimensionalSpace hST
  topTop_t2Space (X₀ := Base hST) hs

private theorem fullTop_zeroDimensionalSpace (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    @ZeroDimensionalSpace (FullCarrier hST) (fullTop hST hs) :=
  have : CompactSpace (Base hST) := SuslinPartialDoubleArrow.compactSpace hST
  have : T2Space (Base hST) := SuslinPartialDoubleArrow.t2Space hST
  have : ZeroDimensionalSpace (Base hST) := SuslinPartialDoubleArrow.zeroDimensionalSpace hST
  topTop_zeroDimensionalSpace (X₀ := Base hST) hs

private theorem fullTop_continuous_fst (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    @Continuous (FullCarrier hST) (Base hST) (fullTop hST hs) _ Prod.fst :=
  have : CompactSpace (Base hST) := SuslinPartialDoubleArrow.compactSpace hST
  have : T2Space (Base hST) := SuslinPartialDoubleArrow.t2Space hST
  have : ZeroDimensionalSpace (Base hST) := SuslinPartialDoubleArrow.zeroDimensionalSpace hST
  topTop_continuous_fst (X₀ := Base hST) hs

private theorem fullTop_not_hasNontrivialConvergentSequence
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    ¬@HasNontrivialConvergentSequence (FullCarrier hST) (fullTop hST hs) :=
  have : CompactSpace (Base hST) := SuslinPartialDoubleArrow.compactSpace hST
  have : T2Space (Base hST) := SuslinPartialDoubleArrow.t2Space hST
  have : ZeroDimensionalSpace (Base hST) := SuslinPartialDoubleArrow.zeroDimensionalSpace hST
  topTop_not_hasNontrivialConvergentSequence (X₀ := Base hST) hs

private theorem exists_irredSet (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    ∃ K : Set (FullCarrier hST),
      @IsClosed _ (fullTop hST hs) K ∧ Prod.fst '' K = Set.univ ∧
        ∀ K' : Set (FullCarrier hST),
          @IsClosed _ (fullTop hST hs) K' → K' ⊆ K → Prod.fst '' K' = Set.univ → K' = K := by
  let : TopologicalSpace (FullCarrier hST) := fullTop hST hs
  have : CompactSpace (FullCarrier hST) := fullTop_compactSpace hST hs
  have : T2Space (Base hST) := SuslinPartialDoubleArrow.t2Space hST
  exact CompactHausdorff.exists_minimal_closed_surj (fullTop_continuous_fst hST hs)
    (fun s ↦ ⟨(s, fun _ ↦ false), rfl⟩)

/-- Minimal closed subset of `FullCarrier hST` surjecting onto `Base hST`. -/
def irredSet (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : Set (FullCarrier hST) :=
  (exists_irredSet hST hs).choose

private theorem irredSet_spec (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    @IsClosed _ (fullTop hST hs) (irredSet hST hs) ∧
      Prod.fst '' (irredSet hST hs) = Set.univ ∧
      ∀ K' : Set (FullCarrier hST),
        @IsClosed _ (fullTop hST hs) K' → K' ⊆ irredSet hST hs →
          Prod.fst '' K' = Set.univ → K' = irredSet hST hs :=
  (exists_irredSet hST hs).choose_spec

/-- The irreducible closed Suslin–Fedorchuk factor `K ⊆ X_{ω₁}` under `ST ∧ 𝔰 = ℵ₁`. -/
structure IrredFactor (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : Type where
  /-- Underlying point in `FullCarrier hST`. -/
  val : FullCarrier hST
  /-- Membership in the minimal closed surjecting subset `irredSet hST hs`. -/
  property : val ∈ irredSet hST hs

/-- Equivalence between `IrredFactor hST hs` and the subtype `irredSet hST hs`. -/
private def irredFactorEquiv (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    IrredFactor hST hs ≃ {x : FullCarrier hST // x ∈ irredSet hST hs} where
  toFun := fun x ↦ ⟨x.val, x.property⟩
  invFun := fun x ↦ ⟨x.val, x.property⟩
  left_inv := fun ⟨_, _⟩ ↦ rfl
  right_inv := fun ⟨_, _⟩ ↦ rfl

/-- Subspace topology on `IrredFactor hST hs`. -/
instance instTopologicalSpaceIrredFactor (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : TopologicalSpace (IrredFactor hST hs) :=
  TopologicalSpace.induced IrredFactor.val (fullTop hST hs)

private def irredFactorHomeo (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    letI : TopologicalSpace (FullCarrier hST) := fullTop hST hs
    IrredFactor hST hs ≃ₜ {x : FullCarrier hST // x ∈ irredSet hST hs} := by
  letI : TopologicalSpace (FullCarrier hST) := fullTop hST hs
  exact
    { toEquiv := irredFactorEquiv hST hs
      continuous_toFun := continuous_induced_rng.2 continuous_induced_dom
      continuous_invFun := continuous_induced_rng.2 continuous_subtypeVal }

/-- Projection `IrredFactor hST hs → Base hST`. -/
def irredProj (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) (x : IrredFactor hST hs) : Base hST :=
  x.val.1

private theorem continuous_irredProj (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : Continuous (irredProj hST hs) := by
  let : TopologicalSpace (FullCarrier hST) := fullTop hST hs
  exact (fullTop_continuous_fst hST hs).comp continuous_induced_dom

private theorem surjective_irredProj (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : Surjective (irredProj hST hs) := by
  intro y
  have hy : y ∈ Prod.fst '' irredSet hST hs := by
    rw [(irredSet_spec hST hs).2.1]
    exact mem_univ y
  obtain ⟨x, hx, rfl⟩ := hy
  exact ⟨⟨x, hx⟩, rfl⟩

/-- `IrredFactor hST hs` is compact. -/
instance instCompactSpaceIrredFactor (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : CompactSpace (IrredFactor hST hs) := by
  let : TopologicalSpace (FullCarrier hST) := fullTop hST hs
  have : CompactSpace (FullCarrier hST) := fullTop_compactSpace hST hs
  have : CompactSpace {x : FullCarrier hST // x ∈ irredSet hST hs} :=
    isCompact_iff_compactSpace.1 (irredSet_spec hST hs).1.isCompact
  exact (Homeomorph.compactSpace_iff (irredFactorHomeo hST hs)).2 inferInstance

/-- `IrredFactor hST hs` is Hausdorff. -/
instance instT2SpaceIrredFactor (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : T2Space (IrredFactor hST hs) := by
  let : TopologicalSpace (FullCarrier hST) := fullTop hST hs
  have : T2Space (FullCarrier hST) := fullTop_t2Space hST hs
  exact (Homeomorph.t2Space_iff (irredFactorHomeo hST hs)).2 inferInstance

/-- `IrredFactor hST hs` is zero-dimensional. -/
theorem irredFactor_zeroDimensionalSpace (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : ZeroDimensionalSpace (IrredFactor hST hs) := by
  let : TopologicalSpace (FullCarrier hST) := fullTop hST hs
  have : ZeroDimensionalSpace (FullCarrier hST) := fullTop_zeroDimensionalSpace hST hs
  exact zeroDimensionalSpace_of_isInducing (f := IrredFactor.val) ⟨rfl⟩

/-- `IrredFactor hST hs` is nonempty. -/
theorem irredFactor_nonempty (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : Nonempty (IrredFactor hST hs) := by
  obtain ⟨y⟩ := SuslinPartialDoubleArrow.nonempty hST
  obtain ⟨x, _⟩ := surjective_irredProj hST hs y
  exact ⟨x⟩

/-- `IrredFactor hST hs` is not separable. -/
theorem irredFactor_not_separableSpace (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : ¬SeparableSpace (IrredFactor hST hs) :=
  CompactHausdorff.not_separable_of_continuous_surj
    (continuous_irredProj hST hs) (surjective_irredProj hST hs)
    (SuslinPartialDoubleArrow.not_separableSpace hST)

/-- `IrredFactor hST hs` is infinite. -/
theorem irredFactor_infinite (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) : Infinite (IrredFactor hST hs) := by
  refine not_finite_iff_infinite.1 fun _ ↦ ?_
  exact irredFactor_not_separableSpace hST hs inferInstance

/-- `IrredFactor hST hs` satisfies the countable chain condition. -/
theorem irredFactor_ccc (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    ∀ S : Set (Set (IrredFactor hST hs)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  let : TopologicalSpace (FullCarrier hST) := fullTop hST hs
  have : CompactSpace (FullCarrier hST) := fullTop_compactSpace hST hs
  have : T2Space (Base hST) := SuslinPartialDoubleArrow.t2Space hST
  have hsub_ccc : ∀ S : Set (Set {x : FullCarrier hST // x ∈ irredSet hST hs}),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    CompactHausdorff.ccc_of_irreducible_surj (fullTop_continuous_fst hST hs)
      (irredSet_spec hST hs).1 (irredSet_spec hST hs).2.1 (irredSet_spec hST hs).2.2
      (SuslinPartialDoubleArrow.countableChainCondition hST)
  exact ccc_of_continuous_surjective (irredFactorHomeo hST hs).symm.continuous
    (irredFactorHomeo hST hs).symm.surjective hsub_ccc

/-- `IrredFactor hST hs` has no nontrivial convergent sequence. -/
theorem irredFactor_not_hasNontrivialConvergentSequence
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1) :
    ¬HasNontrivialConvergentSequence (IrredFactor hST hs) := by
  let : TopologicalSpace (FullCarrier hST) := fullTop hST hs
  rintro ⟨⟨f, x, hinj, htend⟩⟩
  have hval_inj : Injective (IrredFactor.val (hST := hST) (hs := hs)) := fun ⟨_, _⟩ ⟨_, _⟩ h ↦ by
    cases h; rfl
  have hval_cont : Continuous (IrredFactor.val (hST := hST) (hs := hs)) := continuous_induced_dom
  exact fullTop_not_hasNontrivialConvergentSequence hST hs
    ⟨⟨IrredFactor.val ∘ f, x.val, hval_inj.comp hinj, (hval_cont.tendsto x).comp htend⟩⟩

/-- Under `2^{ℵ₁} = 𝔠`, `IrredFactor hST hs` has cardinality at most `𝔠`. -/
theorem irredFactor_cardinalityAtMostContinuum
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CardinalityAtMostContinuum (IrredFactor hST hs) := by
  change #(IrredFactor hST hs) ≤ 𝔠
  have hinj : Injective (IrredFactor.val (hST := hST) (hs := hs)) := fun ⟨_, _⟩ ⟨_, _⟩ h ↦ by
    cases h; rfl
  have hBase : #(Base hST) ≤ 𝔠 := by
    have : CompactSpace (Base hST) := SuslinPartialDoubleArrow.compactSpace hST
    have : T2Space (Base hST) := SuslinPartialDoubleArrow.t2Space hST
    exact CompactHausdorff.arhangelskii_firstCountable_compact_t2
  have hPow : #(OmegaOne → Bool) = 𝔠 := by
    rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool,
      SuslinFedorchuk77Internal.mk_omegaOne, h2]
  calc
    #(IrredFactor hST hs) ≤ #(FullCarrier hST) := Cardinal.mk_le_of_injective hinj
    _ = #(Base hST) * #(OmegaOne → Bool) := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' hBase hPow.le
    _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le

/-! ### The product space `IrredSuslinFedorchuk77.Space` -/

/-- The irreducible Suslin–Fedorchuk compactum `K × Fedorchuk77SepZd` under
`ST ∧ 𝔰 = ℵ₁ ∧ 2^{ℵ₁} = 𝔠`. -/
structure Space
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) : Type where
  /-- First coordinate in the irreducible Suslin–Fedorchuk factor `K`. -/
  fst : IrredFactor hST hs
  /-- Second coordinate in the separable Fedorchuk (1977) compactum. -/
  snd : Fedorchuk77SepZd.Space hs h2

/-- Underlying bijection `Space hST hs h2 ≃ IrredFactor hST hs × Fedorchuk77SepZd.Space hs h2`. -/
private def equivProd
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Space hST hs h2 ≃ IrredFactor hST hs × Fedorchuk77SepZd.Space hs h2 where
  toFun := fun x ↦ (x.fst, x.snd)
  invFun := fun p ↦ ⟨p.1, p.2⟩
  left_inv := fun ⟨_, _⟩ ↦ rfl
  right_inv := fun ⟨_, _⟩ ↦ rfl

/-- Product topology on `IrredSuslinFedorchuk77.Space hST hs h2`. -/
instance instTopologicalSpace
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    TopologicalSpace (Space hST hs h2) :=
  TopologicalSpace.induced (fun x : Space hST hs h2 ↦ (x.fst, x.snd)) inferInstance

/-- Homeomorphism between `Space hST hs h2` and
`IrredFactor hST hs × Fedorchuk77SepZd.Space hs h2`. -/
private def homeoProd
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Space hST hs h2 ≃ₜ IrredFactor hST hs × Fedorchuk77SepZd.Space hs h2 where
  toEquiv := equivProd hST hs h2
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.2 continuous_id

/-- `IrredSuslinFedorchuk77.Space hST hs h2` is compact. -/
instance instCompactSpace
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CompactSpace (Space hST hs h2) :=
  (Homeomorph.compactSpace_iff (homeoProd hST hs h2)).2 inferInstance

/-- `IrredSuslinFedorchuk77.Space hST hs h2` is compact. -/
theorem compactSpace
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CompactSpace (Space hST hs h2) := instCompactSpace hST hs h2

/-- `IrredSuslinFedorchuk77.Space hST hs h2` is Hausdorff. -/
instance instT2Space
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    T2Space (Space hST hs h2) :=
  (Homeomorph.t2Space_iff (homeoProd hST hs h2)).2 inferInstance

/-- `IrredSuslinFedorchuk77.Space hST hs h2` is Hausdorff. -/
theorem t2Space
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    T2Space (Space hST hs h2) := instT2Space hST hs h2

/-- `IrredSuslinFedorchuk77.Space hST hs h2` is nonempty. -/
theorem nonempty
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Nonempty (Space hST hs h2) := by
  obtain ⟨x⟩ := irredFactor_nonempty hST hs
  obtain ⟨y⟩ := Fedorchuk77SepZd.nonempty hs h2
  exact ⟨⟨x, y⟩⟩

/-- `IrredSuslinFedorchuk77.Space hST hs h2` is nontrivial. -/
theorem nontrivial
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    Nontrivial (Space hST hs h2) := by
  obtain ⟨x⟩ := irredFactor_nonempty hST hs
  obtain ⟨y₁, y₂, hyne⟩ := Fedorchuk77SepZd.nontrivial hs h2
  exact ⟨⟨⟨x, y₁⟩, ⟨x, y₂⟩, fun h ↦ hyne (congrArg Space.snd h)⟩⟩

/-- `IrredSuslinFedorchuk77.Space hST hs h2` is zero-dimensional. -/
theorem zeroDimensionalSpace
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ZeroDimensionalSpace (Space hST hs h2) := by
  have : ZeroDimensionalSpace (IrredFactor hST hs) := irredFactor_zeroDimensionalSpace hST hs
  have : ZeroDimensionalSpace (Fedorchuk77SepZd.Space hs h2) :=
    Fedorchuk77SepZd.zeroDimensionalSpace hs h2
  exact (Homeomorph.zeroDimensionalSpace_iff (homeoProd hST hs h2)).2 inferInstance

/-- `IrredSuslinFedorchuk77.Space hST hs h2` has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    CardinalityAtMostContinuum (Space hST hs h2) := by
  change #(Space hST hs h2) ≤ 𝔠
  have h1 : #(IrredFactor hST hs) ≤ 𝔠 := irredFactor_cardinalityAtMostContinuum hST hs h2
  have h2' : #(Fedorchuk77SepZd.Space hs h2) ≤ 𝔠 :=
    Fedorchuk77SepZd.cardinalityAtMostContinuum hs h2
  calc
    #(Space hST hs h2) = #(IrredFactor hST hs × Fedorchuk77SepZd.Space hs h2) :=
      Cardinal.mk_congr (equivProd hST hs h2)
    _ = #(IrredFactor hST hs) * #(Fedorchuk77SepZd.Space hs h2) := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' h1 h2'
    _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le

/-- `IrredSuslinFedorchuk77.Space hST hs h2` has weight at most `𝔠`. -/
theorem weightAtMostContinuum
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    WeightAtMostContinuum (Space hST hs h2) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum hST hs h2)

/-- `IrredSuslinFedorchuk77.Space hST hs h2` satisfies the countable chain condition. -/
theorem ccc
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ∀ S : Set (Set (Space hST hs h2)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have : SeparableSpace (Fedorchuk77SepZd.Space hs h2) := Fedorchuk77SepZd.separableSpace hs h2
  have hprod := CompactHausdorff.ccc_prod_of_separable_right
    (Y := Fedorchuk77SepZd.Space hs h2) (irredFactor_ccc hST hs)
  exact ccc_of_continuous_surjective (homeoProd hST hs h2).symm.continuous
    (homeoProd hST hs h2).symm.surjective hprod

/-- `IrredSuslinFedorchuk77.Space hST hs h2` is not separable. -/
theorem not_separableSpace
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬SeparableSpace (Space hST hs h2) := by
  obtain ⟨y₀⟩ := Fedorchuk77SepZd.nonempty hs h2
  exact CompactHausdorff.not_separable_of_continuous_surj
    (continuous_fst.comp (homeoProd hST hs h2).continuous)
    (fun x ↦ ⟨⟨x, y₀⟩, rfl⟩)
    (irredFactor_not_separableSpace hST hs)

/-- `IrredSuslinFedorchuk77.Space hST hs h2` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬HasNontrivialConvergentSequence (Space hST hs h2) := fun h ↦
  CompactHausdorff.prod_not_hasNontrivialConvergentSequence
    (irredFactor_not_hasNontrivialConvergentSequence hST hs)
    (Fedorchuk77SepZd.not_hasNontrivialConvergentSequence hs h2)
    ((Homeomorph.hasNontrivialConvergentSequence_iff (homeoProd hST hs h2)).1 h)

/-- `IrredSuslinFedorchuk77.Space hST hs h2` contains no copy of `βℕ`. -/
theorem not_containsBetaNat
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬ContainsBetaNat (Space hST hs h2) := fun hβ ↦
  @CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum (Space hST hs h2) _ hβ
    (cardinalityAtMostContinuum hST hs h2)

/-- `IrredSuslinFedorchuk77.Space hST hs h2` does not have countable tightness. -/
theorem not_countablyTightSpace
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬CountablyTightSpace (Space hST hs h2) := by
  intro hCT
  have : Nonempty (IrredFactor hST hs) := irredFactor_nonempty hST hs
  have : CountablyTightSpace (IrredFactor hST hs × Fedorchuk77SepZd.Space hs h2) :=
    (Homeomorph.countablyTightSpace_iff (homeoProd hST hs h2)).1 hCT
  exact Fedorchuk77SepZd.not_countablyTightSpace hs h2
    (CompactHausdorff.product_countablyTight_right (X := IrredFactor hST hs))

/-- `IrredSuslinFedorchuk77.Space hST hs h2` is not completely normal. -/
theorem not_completelyNormalSpace
    (hST : SuslinLine.ExistsBinarySouslinTree)
    (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬CompletelyNormalSpace (Space hST hs h2) := by
  intro hCN
  have : Infinite (IrredFactor hST hs) := irredFactor_infinite hST hs
  have : CompletelyNormalSpace (IrredFactor hST hs × Fedorchuk77SepZd.Space hs h2) :=
    (Homeomorph.completelyNormalSpace_iff (homeoProd hST hs h2)).1 hCN
  have hnotPN : ¬PerfectlyNormalSpace (Fedorchuk77SepZd.Space hs h2) := by
    intro _
    have : FirstCountableTopology (Fedorchuk77SepZd.Space hs h2) :=
      firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace
    have : CountablyTightSpace (Fedorchuk77SepZd.Space hs h2) :=
      CompactHausdorff.sequential_countablyTight
    exact Fedorchuk77SepZd.not_countablyTightSpace hs h2 this
  exact CompactHausdorff.not_completelyNormalSpace_prod_of_not_perfectlyNormal_right
    (X := IrredFactor hST hs) hnotPN inferInstance

end IrredSuslinFedorchuk77

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompactHausdorffBatch7ChCorsonVariants
section _Consolidated_002

/-!
# Batch 7 Parcel A: Šneider's theorem and CH ccc Corson compacta (`K^3`, `(K × K) / Δ × (ω + 1)`)

This file proves Šneider's classical ZFC metrization theorem and builds two CH `ccc` Corson
compacta from `KunenChCorson.Space h` resolving all four triples of Cluster 6
(`Cor ∧ ccc ∧ ¬T₆* / ¬hPar / ¬T₅* / ¬C₁`):

1. **Šneider's theorem (1945)** (`TopologyByExample.CompactHausdorff`, ZFC):
   * `compact_t2_gDelta_diagonal_metrizable`: every compact Hausdorff space with a `G_δ` diagonal
     is metrizable.
   * `compact_t2_not_metrizable_prod_not_perfectlyNormal`: if `X` is compact Hausdorff and not
     metrizable, then `X × X` is not perfectly normal (`¬T₆*`).
2. **Generic diagonal quotient of a Corson compactum** (`TopologyByExample.CorsonDiagQuot`):
   For any Corson compactum `X ↪ Σ(ℝ^Γ)`, the map
   `Φ(x, y) = (e x - e y, (e x - e y) ⊗ e x, (e x - e y) ⊗ e y)` realizes `(X × X) / Δ_X`
   directly inside a Σ-product of lines, preserving Corson compactness, zero-dimensionality, and
   `ccc` (from `X × X`), while failing first countability at the collapsed diagonal whenever `X`
   is non-metrizable (by Šneider's theorem).
3. **CH `ccc` Corson compacta** (under `ContinuumHypothesis`):
   * `TopologyByExample.KunenChCorsonCube.Space h`: `(K × K) × K`, which is `Cor`, `ccc`, `C₁`,
     `ZD`, `|X| ≤ 𝔠`, `w ≤ 𝔠`, `¬Sep`, and `¬T₅*` (by Katětov on `K² × K`).
   * `TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space h`: `CorsonDiagQuot K × OnePoint ℕ`,
     which is `Cor`, `ccc`, `¬C₁`, `¬T₅*`, `ZD`, `|X| ≤ 𝔠`, `w ≤ 𝔠`, `¬Sep`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function

namespace TopologyByExample

universe u

/-! ## Part 1: Šneider's theorem (1945) in ZFC -/

namespace CompactHausdorff

/-- **Šneider's theorem (1945)**: every compact Hausdorff space whose diagonal is a `G_δ` set in
`X × X` is metrizable. -/
theorem compact_t2_gDelta_diagonal_metrizable {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hΔ : IsGδ (Set.diagonal X)) : MetrizableSpace X := by
  classical
  obtain ⟨𝒲, h𝒲o, h𝒲cnt, h𝒲eq⟩ := hΔ
  -- For each `W ∈ 𝒲`, cover compact `X` by finitely many open sets `U` with `cl(U) × cl(U) ⊆ W`.
  have hfin : ∀ W ∈ 𝒲, ∃ F : Finset (Set X),
      (∀ U ∈ F, IsOpen U ∧ closure U ×ˢ closure U ⊆ W) ∧ Set.univ ⊆ ⋃ U ∈ F, U := by
    intro W hW
    have hWo : IsOpen W := h𝒲o W hW
    have hpt : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ closure U ×ˢ closure U ⊆ W := by
      intro x
      have hxW : (x, x) ∈ W := h𝒲eq ▸ (rfl : (x, x) ∈ Set.diagonal X) |> fun h ↦
        mem_sInter.1 h W hW
      obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hxU₂, hU₁₂⟩ := isOpen_prod_iff.1 hWo x x hxW
      have hnhd : U₁ ∩ U₂ ∈ 𝓝 x := (hU₁o.inter hU₂o).mem_nhds ⟨hxU₁, hxU₂⟩
      obtain ⟨K, hKnhd, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset hnhd
      obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.1 hKnhd
      refine ⟨V, hVo, hxV, ?_⟩
      have hclV : closure V ⊆ U₁ ∩ U₂ := (closure_minimal hVK hKc).trans hKU
      rintro ⟨a, b⟩ ⟨ha, hb⟩
      exact hU₁₂ ⟨(hclV ha).1, (hclV hb).2⟩
    choose U hUo hxU hUcl using hpt
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hUo fun x _ ↦ mem_iUnion.2 ⟨x, hxU x⟩
    refine ⟨t.image U, ?_, ?_⟩
    · intro V hV
      rcases Finset.mem_image.1 hV with ⟨x, _, rfl⟩
      exact ⟨hUo x, hUcl x⟩
    · intro x _
      obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.1 (ht (mem_univ x))
      exact mem_iUnion₂.2 ⟨U y, Finset.mem_image.2 ⟨y, hyt, rfl⟩, hxy⟩
  have hpick : ∀ W : 𝒲, ∃ F : Finset (Set X),
      (∀ U ∈ F, IsOpen U ∧ closure U ×ˢ closure U ⊆ W.val) ∧ Set.univ ⊆ ⋃ U ∈ F, U :=
    fun W ↦ hfin W.val W.property
  choose F hF hFcov using hpick
  let ℬ₀ : Set (Set X) := ⋃ W : 𝒲, (F W : Set (Set X))
  have hℬ₀cnt : ℬ₀.Countable := by
    have : Countable 𝒲 := h𝒲cnt.to_subtype
    exact countable_iUnion fun W ↦ (F W).countable_toSet
  let ℬ : Set (Set X) := range fun G : Finset ℬ₀ ↦ ⋂ U ∈ G, U.val
  have hℬcnt : ℬ.Countable := by
    have : Countable ℬ₀ := hℬ₀cnt.to_subtype
    exact countable_range _
  have hℬbasis : IsTopologicalBasis ℬ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨G, rfl⟩
      refine isOpen_biInter_finset fun U _ ↦ ?_
      rcases mem_iUnion.1 U.property with ⟨W, hUW⟩
      exact (hF W U.val hUW).1
    · intro x O hxO hOo
      have hK : IsCompact Oᶜ := hOo.isClosed_compl.isCompact
      -- For every `y ∈ Oᶜ`, `(x, y) ∉ Δ`, so some `W ∈ 𝒲` misses `(x, y)`, and a member `U ∈ F W`
      -- containing `x` has `y ∉ closure U`.
      have hsep : ∀ y ∈ Oᶜ, ∃ U ∈ ℬ₀, x ∈ U ∧ y ∉ closure U := by
        intro y hy
        have hxy : x ≠ y := fun h ↦ hy (h ▸ hxO)
        have hnotΔ : (x, y) ∉ ⋂₀ 𝒲 := by rw [← h𝒲eq]; exact hxy
        simp only [mem_sInter, not_forall] at hnotΔ
        obtain ⟨W, hW𝒲, hnotW⟩ := hnotΔ
        obtain ⟨U, hUF, hxU⟩ := mem_iUnion₂.1 (hFcov ⟨W, hW𝒲⟩ (mem_univ x))
        refine ⟨U, mem_iUnion.2 ⟨⟨W, hW𝒲⟩, hUF⟩, hxU, fun hycl ↦ hnotW ?_⟩
        exact (hF ⟨W, hW𝒲⟩ U hUF).2 ⟨subset_closure hxU, hycl⟩
      have hcov : Oᶜ ⊆ ⋃ U : {U ∈ ℬ₀ | x ∈ U}, (closure U.val)ᶜ := fun y hy ↦ by
        obtain ⟨U, hUℬ, hxU, hycl⟩ := hsep y hy
        exact mem_iUnion.2 ⟨⟨U, hUℬ, hxU⟩, hycl⟩
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun U : {U ∈ ℬ₀ | x ∈ U} ↦ (closure U.val)ᶜ)
        (fun _ ↦ isClosed_closure.isOpen_compl) hcov
      let G : Finset ℬ₀ := t.image fun V ↦ ⟨V.val, V.property.1⟩
      refine ⟨⋂ U ∈ G, U.val, ⟨G, rfl⟩, ?_, ?_⟩
      · refine mem_iInter₂.2 fun U hUG ↦ ?_
        rcases Finset.mem_image.1 hUG with ⟨V, _, hVU⟩
        have hEq : V.val = U.val := congrArg Subtype.val hVU
        exact hEq ▸ V.property.2
      · intro z hz
        by_contra hzO
        obtain ⟨V, hVt, hzV⟩ := mem_iUnion₂.1 (ht hzO)
        have hzU : z ∈ V.val := mem_iInter₂.1 hz ⟨V.val, V.property.1⟩
          (Finset.mem_image.2 ⟨V, hVt, rfl⟩)
        exact hzV (subset_closure hzU)
  have : SecondCountableTopology X := ⟨⟨ℬ, hℬcnt, hℬbasis.eq_generateFrom⟩⟩
  exact TopologicalSpace.metrizableSpace_of_t3_secondCountable X

/-- If a compact Hausdorff space `X` is not metrizable, then `X × X` is not perfectly normal. -/
theorem compact_t2_not_metrizable_prod_not_perfectlyNormal {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hnm : ¬MetrizableSpace X) : ¬PerfectlyNormalSpace (X × X) := by
  intro hpn
  exact hnm (compact_t2_gDelta_diagonal_metrizable (hpn.closed_gdelta isClosed_diagonal))

/-- Binary product of Corson compacta is Corson compact. -/
theorem corsonCompact_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [hX : CorsonCompactSpace X] [hY : CorsonCompactSpace Y] : CorsonCompactSpace (X × Y) := by
  obtain ⟨_, _, Γ₁, e₁, he₁, hsupp₁⟩ := hX.out
  obtain ⟨_, _, Γ₂, e₂, he₂, hsupp₂⟩ := hY.out
  have : CompactSpace X := hX.out.1
  have : CompactSpace Y := hY.out.1
  have : T2Space X := hX.out.2.1
  have : T2Space Y := hY.out.2.1
  let e : X × Y → (Γ₁ ⊕ Γ₂ → ℝ) := fun p ↦ Sum.elim (e₁ p.1) (e₂ p.2)
  have he_cont : Continuous e := by
    refine continuous_pi fun s ↦ ?_
    rcases s with γ₁ | γ₂
    · exact (continuous_apply γ₁).comp (he₁.continuous.comp continuous_fst)
    · exact (continuous_apply γ₂).comp (he₂.continuous.comp continuous_snd)
  have he_inj : Injective e := by
    intro p q hEq
    exact Prod.ext
      (he₁.injective (funext fun γ₁ ↦ congrFun hEq (Sum.inl γ₁)))
      (he₂.injective (funext fun γ₂ ↦ congrFun hEq (Sum.inr γ₂)))
  refine ⟨inferInstance, inferInstance, Γ₁ ⊕ Γ₂, e, (he_cont.isClosedEmbedding he_inj).isEmbedding,
    fun p ↦ ?_⟩
  have hsub : {s : Γ₁ ⊕ Γ₂ | e p s ≠ 0} ⊆
      (Sum.inl '' {γ₁ | e₁ p.1 γ₁ ≠ 0}) ∪ (Sum.inr '' {γ₂ | e₂ p.2 γ₂ ≠ 0}) := by
    rintro (γ₁ | γ₂) hs
    · exact Or.inl ⟨γ₁, hs, rfl⟩
    · exact Or.inr ⟨γ₂, hs, rfl⟩
  exact (((hsupp₁ p.1).image _).union ((hsupp₂ p.2).image _)).mono hsub

end CompactHausdorff

/-! ## Part 2: Generic diagonal quotient of a Corson compactum -/

namespace CorsonDiagQuot

variable {X : Type u} [TopologicalSpace X]

/-- Explicit Σ-product map collapsing the diagonal of `X × X` to `0` using a Corson embedding
`e : X → (Γ → ℝ)`. -/
def phi {Γ : Type u} (e : X → (Γ → ℝ)) (p : X × X) :
    (Γ ⊕ (Γ × Γ) ⊕ (Γ × Γ)) → ℝ
  | Sum.inl γ => e p.1 γ - e p.2 γ
  | Sum.inr (Sum.inl (γ, δ)) => (e p.1 γ - e p.2 γ) * e p.1 δ
  | Sum.inr (Sum.inr (γ, δ)) => (e p.1 γ - e p.2 γ) * e p.2 δ

theorem continuous_phi {Γ : Type u} {e : X → (Γ → ℝ)} (he : Continuous e) :
    Continuous (phi e) := by
  refine continuous_pi fun s ↦ ?_
  rcases s with γ | ⟨γ, δ⟩ | ⟨γ, δ⟩
  · exact ((continuous_apply γ).comp (he.comp continuous_fst)).sub
      ((continuous_apply γ).comp (he.comp continuous_snd))
  · exact (((continuous_apply γ).comp (he.comp continuous_fst)).sub
      ((continuous_apply γ).comp (he.comp continuous_snd))).mul
      ((continuous_apply δ).comp (he.comp continuous_fst))
  · exact (((continuous_apply γ).comp (he.comp continuous_fst)).sub
      ((continuous_apply γ).comp (he.comp continuous_snd))).mul
      ((continuous_apply δ).comp (he.comp continuous_snd))

omit [TopologicalSpace X] in
theorem phi_eq_zero_iff {Γ : Type u} {e : X → (Γ → ℝ)} (he_inj : Injective e) (p : X × X) :
    phi e p = 0 ↔ p.1 = p.2 := by
  constructor
  · intro h0
    apply he_inj
    funext γ
    have hγ := congrFun h0 (Sum.inl γ)
    change e p.1 γ - e p.2 γ = 0 at hγ
    linarith
  · intro hEq
    funext s
    rcases s with γ | ⟨γ, δ⟩ | ⟨γ, δ⟩ <;> simp [phi, hEq]

omit [TopologicalSpace X] in
theorem phi_eq_iff {Γ : Type u} {e : X → (Γ → ℝ)} (he_inj : Injective e) (p q : X × X) :
    phi e p = phi e q ↔ p = q ∨ (p.1 = p.2 ∧ q.1 = q.2) := by
  constructor
  · intro hEq
    by_cases hp : p.1 = p.2
    · right
      have h0 : phi e p = 0 := (phi_eq_zero_iff he_inj p).2 hp
      exact ⟨hp, (phi_eq_zero_iff he_inj q).1 (hEq.symm.trans h0)⟩
    · left
      have hne_e : e p.1 ≠ e p.2 := fun h ↦ hp (he_inj h)
      have hex : ∃ γ : Γ, e p.1 γ - e p.2 γ ≠ 0 := by
        by_contra hall
        push Not at hall
        exact hne_e (funext fun γ ↦ sub_eq_zero.1 (hall γ))
      obtain ⟨γ, hγ⟩ := hex
      have hdiff : e p.1 γ - e p.2 γ = e q.1 γ - e q.2 γ := congrFun hEq (Sum.inl γ)
      have h1 : p.1 = q.1 := he_inj <| funext fun δ ↦ by
        have h := congrFun hEq (Sum.inr (Sum.inl (γ, δ)))
        change (e p.1 γ - e p.2 γ) * e p.1 δ = (e q.1 γ - e q.2 γ) * e q.1 δ at h
        rw [← hdiff] at h
        exact mul_left_cancel₀ hγ h
      have h2 : p.2 = q.2 := he_inj <| funext fun δ ↦ by
        have h := congrFun hEq (Sum.inr (Sum.inr (γ, δ)))
        change (e p.1 γ - e p.2 γ) * e p.2 δ = (e q.1 γ - e q.2 γ) * e q.2 δ at h
        rw [← hdiff] at h
        exact mul_left_cancel₀ hγ h
      exact Prod.ext h1 h2
  · rintro (rfl | ⟨hp, hq⟩)
    · rfl
    · rw [(phi_eq_zero_iff he_inj p).2 hp, (phi_eq_zero_iff he_inj q).2 hq]

omit [TopologicalSpace X] in
theorem countable_support_phi {Γ : Type u} {e : X → (Γ → ℝ)}
    (hsupp : ∀ x : X, {γ : Γ | e x γ ≠ 0}.Countable) (p : X × X) :
    {s : Γ ⊕ (Γ × Γ) ⊕ (Γ × Γ) | phi e p s ≠ 0}.Countable := by
  let S₁ := {γ : Γ | e p.1 γ ≠ 0}
  let S₂ := {γ : Γ | e p.2 γ ≠ 0}
  let S := S₁ ∪ S₂
  have hScnt : S.Countable := (hsupp p.1).union (hsupp p.2)
  have hsub : {s : Γ ⊕ (Γ × Γ) ⊕ (Γ × Γ) | phi e p s ≠ 0} ⊆
      (Sum.inl '' S) ∪
      ((fun q ↦ Sum.inr (Sum.inl q)) '' (S ×ˢ S₁)) ∪
      ((fun q ↦ Sum.inr (Sum.inr q)) '' (S ×ˢ S₂)) := by
    rintro (γ | ⟨γ, δ⟩ | ⟨γ, δ⟩) hs
    · refine Or.inl (Or.inl ⟨γ, ?_, rfl⟩)
      by_contra hnot
      simp only [S, S₁, S₂, mem_union, mem_ofPred_eq, not_or, not_not] at hnot
      exact hs (by simp [phi, hnot.1, hnot.2])
    · refine Or.inl (Or.inr ⟨(γ, δ), ⟨?_, ?_⟩, rfl⟩)
      · by_contra hnot
        simp only [S, S₁, S₂, mem_union, mem_ofPred_eq, not_or, not_not] at hnot
        exact hs (by simp [phi, hnot.1, hnot.2])
      · intro h0; exact hs (by simp [phi, h0])
    · refine Or.inr ⟨(γ, δ), ⟨?_, ?_⟩, rfl⟩
      · by_contra hnot
        simp only [S, S₁, S₂, mem_union, mem_ofPred_eq, not_or, not_not] at hnot
        exact hs (by simp [phi, hnot.1, hnot.2])
      · intro h0; exact hs (by simp [phi, h0])
  exact (((hScnt.image _).union ((hScnt.prod (hsupp p.1)).image _)).union
    ((hScnt.prod (hsupp p.2)).image _)).mono hsub

/-- Chosen Σ-product index type for a Corson compactum `X`. -/
def Idx (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] : Type u :=
  Classical.choose hX.out.2.2

/-- Chosen Corson embedding for `X`. -/
def emb (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] : X → (Idx X → ℝ) :=
  Classical.choose (Classical.choose_spec hX.out.2.2)

theorem isEmbedding_emb (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] :
    IsEmbedding (emb X) :=
  (Classical.choose_spec (Classical.choose_spec hX.out.2.2)).1

theorem countable_support_emb (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X]
    (x : X) : {γ : Idx X | emb X x γ ≠ 0}.Countable :=
  (Classical.choose_spec (Classical.choose_spec hX.out.2.2)).2 x

/-- The diagonal quotient `(X × X) / Δ_X` of a Corson compactum `X`, realized as the image of
`phi (emb X)` inside `Σ(ℝ^{Γ'})`. -/
def Space (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] : Type u :=
  range (phi (emb X))

instance instTopologicalSpace (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] :
    TopologicalSpace (Space X) :=
  inferInstanceAs (TopologicalSpace (range (phi (emb X))))

/-- The canonical continuous surjection `X × X → Space X`. -/
def quot (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] (p : X × X) : Space X :=
  ⟨phi (emb X) p, p, rfl⟩

theorem continuous_quot (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] :
    Continuous (quot X) :=
  Continuous.subtype_mk (continuous_phi (isEmbedding_emb X).continuous) _

theorem surjective_quot (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] :
    Surjective (quot X) := by
  rintro ⟨_, p, rfl⟩
  exact ⟨p, rfl⟩

theorem compactSpace (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] :
    CompactSpace (Space X) := by
  have := hX.out.1
  rw [← isCompact_univ_iff, ← (surjective_quot X).range_eq, ← image_univ]
  exact (isCompact_univ : IsCompact (Set.univ : Set (X × X))).image (continuous_quot X)

instance instCompactSpace (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] :
    CompactSpace (Space X) := compactSpace X

theorem t2Space (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] :
    T2Space (Space X) :=
  inferInstanceAs (T2Space (range (phi (emb X))))

instance instT2Space (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] :
    T2Space (Space X) := t2Space X

theorem corsonCompactSpace (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] :
    CorsonCompactSpace (Space X) :=
  ⟨compactSpace X, t2Space X, Idx X ⊕ (Idx X × Idx X) ⊕ (Idx X × Idx X), Subtype.val,
    IsEmbedding.subtypeVal, fun ⟨_, p, hp⟩ ↦ hp ▸ countable_support_phi (countable_support_emb X) p⟩

theorem zeroDimensionalSpace (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X]
    [ZeroDimensionalSpace X] : ZeroDimensionalSpace (Space X) := by
  have := hX.out.1
  have := hX.out.2.1
  have : ZeroDimensionalSpace (X × X) := inferInstance
  -- Every compact Hausdorff totally separated space is zero-dimensional.
  have hts : TotallySeparatedSpace (Space X) := ⟨fun z₁ _ z₂ _ hne ↦ by
    obtain ⟨p₁, rfl⟩ := surjective_quot X z₁
    obtain ⟨p₂, rfl⟩ := surjective_quot X z₂
    -- At least one of `p₁, p₂` lies off the diagonal; WLOG find a clopen `W ⊆ X × X` saturated
    -- under `quot X` separating `p₁` from `p₂`.
    have hsat_sep : ∀ (a b : X × X), quot X a ≠ quot X b → a.1 ≠ a.2 →
        ∃ U V : Set (Space X), IsOpen U ∧ IsOpen V ∧
          quot X a ∈ U ∧ quot X b ∈ V ∧ Set.univ ⊆ U ∪ V ∧ Disjoint U V := by
      intro a b hab ha_off
      -- Separate `a` from the compact closed set `Δ ∪ {b}` by a clopen set `W` in `X × X`.
      let F : Set (X × X) := Set.diagonal X ∪ {b}
      have hFc : IsClosed F := isClosed_diagonal.union isClosed_singleton
      have haF : a ∉ F := by
        rintro (hΔ | rfl)
        · exact ha_off hΔ
        · exact hab rfl
      obtain ⟨W, hWclop, haW, hWF⟩ :=
        exists_isClopen_mem_of_isOpen hFc.isOpen_compl haF
      -- Because `W` is disjoint from `Δ`, `W` is saturated for `quot X`!
      have hWsat : quot X ⁻¹' (quot X '' W) = W := by
        ext p
        constructor
        · rintro ⟨w, hwW, hwEq⟩
          have hphi : phi (emb X) w = phi (emb X) p := congrArg Subtype.val hwEq
          rcases (phi_eq_iff (isEmbedding_emb X).injective w p).1 hphi with rfl | ⟨hwΔ, _⟩
          · exact hwW
          · exact False.elim (hWF hwW (Or.inl hwΔ))
        · intro hp; exact ⟨p, hp, rfl⟩
      have hclosed_q : IsClosedMap (quot X) := (continuous_quot X).isClosedMap
      have hU_cl : IsClosed (quot X '' W) := hclosed_q W hWclop.1
      have hV_cl : IsClosed (quot X '' Wᶜ) := hclosed_q Wᶜ hWclop.2.isClosed_compl
      have hdisj : Disjoint (quot X '' W) (quot X '' Wᶜ) := by
        rw [disjoint_left]
        rintro _ ⟨w₁, hw₁, rfl⟩ ⟨w₂, hw₂, hEq⟩
        have hw₂W : w₂ ∈ quot X ⁻¹' (quot X '' W) := ⟨w₁, hw₁, hEq.symm⟩
        rw [hWsat] at hw₂W
        exact hw₂ hw₂W
      have huniv : (Set.univ : Set (Space X)) = (quot X '' W) ∪ (quot X '' Wᶜ) := by
        ext z
        simp only [mem_univ, mem_union, true_iff]
        obtain ⟨p, rfl⟩ := surjective_quot X z
        by_cases hp : p ∈ W
        · exact Or.inl ⟨p, hp, rfl⟩
        · exact Or.inr ⟨p, hp, rfl⟩
      have hU_o : IsOpen (quot X '' W) := by
        have : quot X '' W = (quot X '' Wᶜ)ᶜ := by
          ext z; constructor
          · intro h1 h2; exact disjoint_left.1 hdisj h1 h2
          · intro hnot
            have : z ∈ (quot X '' W) ∪ (quot X '' Wᶜ) := huniv ▸ mem_univ z
            exact this.resolve_right hnot
        rw [this]; exact hV_cl.isOpen_compl
      have hV_o : IsOpen (quot X '' Wᶜ) := by
        have : quot X '' Wᶜ = (quot X '' W)ᶜ := by
          ext z; constructor
          · intro h2 h1; exact disjoint_left.1 hdisj h1 h2
          · intro hnot
            have : z ∈ (quot X '' W) ∪ (quot X '' Wᶜ) := huniv ▸ mem_univ z
            exact this.resolve_left hnot
        rw [this]; exact hU_cl.isOpen_compl
      have hbW : b ∉ W := fun hb ↦ hWF hb (Or.inr rfl)
      exact ⟨quot X '' W, quot X '' Wᶜ, hU_o, hV_o, ⟨a, haW, rfl⟩, ⟨b, hbW, rfl⟩,
        huniv.subset, hdisj⟩
    by_cases hp1 : p₁.1 = p₁.2
    · have hp2 : p₂.1 ≠ p₂.2 := fun h ↦ hne (Subtype.ext
        ((phi_eq_iff (isEmbedding_emb X).injective p₁ p₂).2 (Or.inr ⟨hp1, h⟩)))
      obtain ⟨U, V, hUo, hVo, h2U, h1V, hcov, hdisj⟩ := hsat_sep p₂ p₁ hne.symm hp2
      exact ⟨V, U, hVo, hUo, h1V, h2U, by rwa [union_comm], hdisj.symm⟩
    · exact hsat_sep p₁ p₂ hne hp1⟩
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

theorem not_firstCountableTopology (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X]
    [Nonempty X] (hnm : ¬MetrizableSpace X) : ¬FirstCountableTopology (Space X) := by
  intro hfc
  have := hX.out.1
  have := hX.out.2.1
  let x₀ : X := Classical.arbitrary X
  let z₀ : Space X := quot X (x₀, x₀)
  have hz₀_gdelta : IsGδ ({z₀} : Set (Space X)) := by
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 z₀)
    refine ⟨range (fun n ↦ interior (U n)), ?_, countable_range _, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact isOpen_interior
    · rw [sInter_range]
      ext y
      simp only [mem_singleton_iff, mem_iInter]
      constructor
      · rintro rfl n
        exact mem_interior_iff_mem_nhds.2 (hU.mem n)
      · intro hy
        by_contra hne
        obtain ⟨n, hn⟩ := hU.mem_iff.1
          (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
        exact hn (interior_subset (hy n)) rfl
  have hpre : quot X ⁻¹' {z₀} = Set.diagonal X := by
    ext p
    simp only [mem_preimage, mem_singleton_iff, Set.mem_diagonal_iff]
    constructor
    · intro hEq
      have hphi : phi (emb X) p = phi (emb X) (x₀, x₀) := congrArg Subtype.val hEq
      have h0 : phi (emb X) p = 0 :=
        hphi.trans ((phi_eq_zero_iff (isEmbedding_emb X).injective _).2 rfl)
      exact (phi_eq_zero_iff (isEmbedding_emb X).injective p).1 h0
    · intro hp
      exact Subtype.ext ((phi_eq_iff (isEmbedding_emb X).injective p (x₀, x₀)).2 (Or.inr ⟨hp, rfl⟩))
  have hΔ : IsGδ (Set.diagonal X) := hpre ▸ hz₀_gdelta.preimage (continuous_quot X)
  exact hnm (CompactHausdorff.compact_t2_gDelta_diagonal_metrizable hΔ)

end CorsonDiagQuot

/-! ## Part 3: CH ccc Corson compacta resolving Cluster 6 (`#37, #38, #45, #46`) -/

section ChCorsonVariants

open KunenChCorson

/-! ### Cube `(K × K) × K` under `CH`: `Cor ∧ ccc ∧ C₁ ∧ ¬T₅* ∧ ZD` -/

namespace KunenChCorsonCube

/-- The cube `(K × K) × K` of Kunen's CH ccc Corson compactum. -/
def Space (h : ContinuumHypothesis) : Type :=
  (KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h

instance instTopologicalSpace (h : ContinuumHypothesis) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))

theorem compactSpace {h : ContinuumHypothesis} : CompactSpace (Space h) :=
  inferInstanceAs (CompactSpace
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem t2Space {h : ContinuumHypothesis} : T2Space (Space h) :=
  inferInstanceAs (T2Space
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem nonempty {h : ContinuumHypothesis} : Nonempty (Space h) :=
  have := KunenChCorson.instNonempty h
  inferInstanceAs (Nonempty
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem nontrivial {h : ContinuumHypothesis} : Nontrivial (Space h) :=
  have := KunenChCorson.instNontrivial h
  inferInstanceAs (Nontrivial
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem zeroDimensionalSpace {h : ContinuumHypothesis} : ZeroDimensionalSpace (Space h) :=
  inferInstanceAs (ZeroDimensionalSpace
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem firstCountableTopology {h : ContinuumHypothesis} : FirstCountableTopology (Space h) :=
  have := KunenChCorson.firstCountableTopology (h := h)
  inferInstanceAs (FirstCountableTopology
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem corsonCompactSpace {h : ContinuumHypothesis} : CorsonCompactSpace (Space h) := by
  have := KunenChCorson.instCorsonCompactSpace h
  have : CorsonCompactSpace (KunenChCorson.Space h × KunenChCorson.Space h) :=
    CompactHausdorff.corsonCompact_prod
  exact CompactHausdorff.corsonCompact_prod
theorem ccc {h : ContinuumHypothesis} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  KunenChCorson.countableChainCondition_cube (h := h)
theorem not_completelyNormalSpace {h : ContinuumHypothesis} :
    ¬CompletelyNormalSpace (Space h) := by
  intro hcn
  have : CompletelyNormalSpace
      ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h) := hcn
  have hpn : PerfectlyNormalSpace (KunenChCorson.Space h × KunenChCorson.Space h) :=
    CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal
      (KunenChCorson.not_finite (h := h))
  exact CompactHausdorff.compact_t2_not_metrizable_prod_not_perfectlyNormal
    (KunenChCorson.not_metrizableSpace (h := h)) hpn
theorem not_separableSpace {h : ContinuumHypothesis} : ¬SeparableSpace (Space h) := by
  intro hsep
  have : SeparableSpace
      ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h) := hsep
  have hsep_univ : IsSeparable (Set.univ : Set (KunenChCorson.Space h)) := by
    have h1 := (TopologicalSpace.isSeparable_univ_iff.2 this).image continuous_snd
    rwa [image_univ, Prod.snd_surjective.range_eq] at h1
  exact KunenChCorson.not_separableSpace (h := h)
    (TopologicalSpace.isSeparable_univ_iff.1 hsep_univ)
theorem weightAtMostContinuum {h : ContinuumHypothesis} : WeightAtMostContinuum (Space h) := by
  have := KunenChCorson.weightAtMostContinuum (h := h)
  have : WeightAtMostContinuum (KunenChCorson.Space h × KunenChCorson.Space h) :=
    CompactHausdorff.weightAtMostContinuum_prod
  exact CompactHausdorff.weightAtMostContinuum_prod

end KunenChCorsonCube

/-! ### `(K × K) / Δ × (ω + 1)` under `CH`: `Cor ∧ ccc ∧ ¬C₁ ∧ ¬T₅* ∧ ZD` -/

namespace KunenChCorsonDiagQuotProdSeq

/-- The product of `(K × K) / Δ` with the convergent sequence `OnePoint ℕ` under `CH`. -/
def Space (h : ContinuumHypothesis) : Type :=
  CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ

instance instTopologicalSpace (h : ContinuumHypothesis) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ))

private theorem secondCountable_onePointNat : SecondCountableTopology (OnePoint ℕ) := by
  let ℬ : Set (Set (OnePoint ℕ)) :=
    (range fun n : ℕ ↦ {((n : ℕ) : OnePoint ℕ)}) ∪
    (range fun n : ℕ ↦ (((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | k < n})ᶜ)
  have hℬcnt : ℬ.Countable := (countable_range _).union (countable_range _)
  have hℬbasis : IsTopologicalBasis ℬ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨n, rfl⟩ | ⟨n, rfl⟩)
      · exact (OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _)
      · exact ((Set.finite_lt_nat n).image _).isClosed.isOpen_compl
    · rintro x U hxU hUo
      rcases x with _ | n
      · rw [OnePoint.isOpen_iff_of_mem hxU] at hUo
        have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ.Finite :=
          (isCompact_iff_finite).1 hUo.2
        obtain ⟨N, hN⟩ := hfin.bddAbove
        refine ⟨(((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | k < N + 1})ᶜ,
          Or.inr ⟨N + 1, rfl⟩, ?_, ?_⟩
        · rintro ⟨k, _, hk⟩; exact OnePoint.coe_ne_infty k hk
        · rintro (_ | k) hk
          · exact hxU
          · by_contra hkU
            have hk_le : k ≤ N := hN hkU
            exact hk ⟨k, Nat.lt_succ_of_le hk_le, rfl⟩
      · refine ⟨{((n : ℕ) : OnePoint ℕ)}, Or.inl ⟨n, rfl⟩, rfl, ?_⟩
        rintro _ rfl; exact hxU
  exact ⟨⟨ℬ, hℬcnt, hℬbasis.eq_generateFrom⟩⟩

theorem compactSpace {h : ContinuumHypothesis} : CompactSpace (Space h) :=
  inferInstanceAs (CompactSpace (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ))
theorem t2Space {h : ContinuumHypothesis} : T2Space (Space h) :=
  inferInstanceAs (T2Space (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ))
theorem nonempty {h : ContinuumHypothesis} : Nonempty (Space h) :=
  have := KunenChCorson.instNonempty h
  ⟨(CorsonDiagQuot.quot _ (Classical.arbitrary _, Classical.arbitrary _), OnePoint.infty)⟩
theorem nontrivial {h : ContinuumHypothesis} : Nontrivial (Space h) :=
  have := nonempty (h := h)
  ⟨⟨((Classical.arbitrary (Space h)).1, OnePoint.infty),
    ((Classical.arbitrary (Space h)).1, ((0 : ℕ) : OnePoint ℕ)),
    fun hEq ↦ OnePoint.infty_ne_coe 0 (congrArg Prod.snd hEq)⟩⟩
theorem zeroDimensionalSpace {h : ContinuumHypothesis} : ZeroDimensionalSpace (Space h) := by
  have := CorsonDiagQuot.zeroDimensionalSpace (KunenChCorson.Space h)
  have : ZeroDimensionalSpace (OnePoint ℕ) := by
    have : TotallySeparatedSpace (OnePoint ℕ) := inferInstance
    exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
  exact inferInstanceAs (ZeroDimensionalSpace
    (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ))
theorem corsonCompactSpace {h : ContinuumHypothesis} : CorsonCompactSpace (Space h) := by
  have := CorsonDiagQuot.corsonCompactSpace (KunenChCorson.Space h)
  have : MetrizableSpace (OnePoint ℕ) := by
    have := secondCountable_onePointNat
    exact TopologicalSpace.metrizableSpace_of_t3_secondCountable (OnePoint ℕ)
  have : CorsonCompactSpace (OnePoint ℕ) :=
    CompactHausdorff.eberleinCompact_corsonCompact
      (h := CompactHausdorff.compact_metrizable_eberleinCompact)
  exact CompactHausdorff.corsonCompact_prod
theorem ccc {h : ContinuumHypothesis} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have hQccc : ∀ S : Set (Set (CorsonDiagQuot.Space (KunenChCorson.Space h))),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    ccc_of_continuous_surjective (CorsonDiagQuot.continuous_quot _)
      (CorsonDiagQuot.surjective_quot _) (KunenChCorson.countableChainCondition_prod (h := h))
  -- Product of a ccc space with a separable space (`OnePoint ℕ`) is ccc.
  classical
  intro S hSo hSdisj
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense (OnePoint ℕ)
  have hpick : ∀ s : S, ∃ (U : Set (CorsonDiagQuot.Space (KunenChCorson.Space h)))
      (V : Set (OnePoint ℕ)), IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧ U ×ˢ V ⊆ s.val := by
    intro s
    obtain ⟨⟨x, y⟩, hxy⟩ := (hSo s.val s.property).2
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := isOpen_prod_iff.1 (hSo s.val s.property).1 x y hxy
    exact ⟨U, V, hUo, hVo, ⟨x, hxU⟩, ⟨y, hyV⟩, hUV⟩
  choose U V hUo hVo hUne hVne hUV using hpick
  have hd_ex : ∀ s : S, ∃ d ∈ D, d ∈ V s := fun s ↦ by
    obtain ⟨d, hdV, hdD⟩ := hDdense.inter_open_nonempty (V s) (hVo s) (hVne s)
    exact ⟨d, hdD, hdV⟩
  choose d hdD hdV using hd_ex
  have : Countable D := hDcnt.to_subtype
  have hfiber : ∀ y : D, ({s : S | d s = y.val}).Countable := by
    intro y
    let T := (fun s : S ↦ U s) '' {s : S | d s = y.val}
    have hTcnt : T.Countable := by
      refine hQccc T ?_ ?_
      · rintro _ ⟨s, _, rfl⟩; exact ⟨hUo s, hUne s⟩
      · rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
        change Disjoint (U s₁) (U s₂)
        rw [disjoint_left]
        intro x hx₁ hx₂
        have hy1 : y.val ∈ V s₁ := by have h := hdV s₁; rwa [hs₁] at h
        have hy2 : y.val ∈ V s₂ := by have h := hdV s₂; rwa [hs₂] at h
        have hp1 : (x, y.val) ∈ s₁.val := hUV s₁ ⟨hx₁, hy1⟩
        have hp2 : (x, y.val) ∈ s₂.val := hUV s₂ ⟨hx₂, hy2⟩
        exact disjoint_left.1 (hSdisj s₁.property s₂.property
          (fun heq ↦ hne (congrArg (fun s ↦ U s) (Subtype.ext heq)))) hp1 hp2
    have : Countable T := hTcnt.to_subtype
    have hinj : Injective (fun s : {s : S | d s = y.val} ↦
        (⟨U s.val, ⟨s.val, s.property, rfl⟩⟩ : T)) := by
      intro s₁ s₂ heq
      by_contra hne
      obtain ⟨x, hx⟩ := hUne s₁.val
      have heq' : U s₁.val = U s₂.val := congrArg Subtype.val heq
      have hy1 : y.val ∈ V s₁.val := by
        have h := hdV s₁.val; have e : d s₁.val = y.val := s₁.property; rwa [e] at h
      have hy2 : y.val ∈ V s₂.val := by
        have h := hdV s₂.val; have e : d s₂.val = y.val := s₂.property; rwa [e] at h
      have hp1 : (x, y.val) ∈ s₁.val.val := hUV s₁.val ⟨hx, hy1⟩
      have hp2 : (x, y.val) ∈ s₂.val.val := hUV s₂.val ⟨by rw [← heq']; exact hx, hy2⟩
      exact disjoint_left.1 (hSdisj s₁.val.property s₂.val.property
        (fun h ↦ hne (Subtype.ext (Subtype.ext h)))) hp1 hp2
    exact Set.countable_coe_iff.1 hinj.countable
  have hScov : (Set.univ : Set S) = ⋃ y : D, {s : S | d s = y.val} := by
    ext s; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]; exact ⟨⟨d s, hdD s⟩, rfl⟩
  have : Countable S := Set.countable_univ_iff.1 (hScov ▸ countable_iUnion hfiber)
  exact Set.to_countable S

theorem not_firstCountableTopology {h : ContinuumHypothesis} :
    ¬FirstCountableTopology (Space h) := by
  intro hfc
  have : FirstCountableTopology (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ) := hfc
  have := KunenChCorson.instNonempty h
  let f : CorsonDiagQuot.Space (KunenChCorson.Space h) →
      CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ := fun z ↦ (z, OnePoint.infty)
  have hf_ind : IsInducing f :=
    IsInducing.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsInducing.id
  have : FirstCountableTopology (CorsonDiagQuot.Space (KunenChCorson.Space h)) :=
    hf_ind.firstCountableTopology
  exact CorsonDiagQuot.not_firstCountableTopology (KunenChCorson.Space h)
    (KunenChCorson.not_metrizableSpace (h := h)) this

theorem not_completelyNormalSpace {h : ContinuumHypothesis} :
    ¬CompletelyNormalSpace (Space h) := by
  intro hcn
  have : CompletelyNormalSpace (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ) := hcn
  have hinf : ¬Finite (OnePoint ℕ) := by
    have : Infinite (OnePoint ℕ) :=
      Infinite.of_injective ((↑) : ℕ → OnePoint ℕ) OnePoint.coe_injective
    exact fun h ↦ @not_finite (OnePoint ℕ) this h
  have hpn : PerfectlyNormalSpace (CorsonDiagQuot.Space (KunenChCorson.Space h)) :=
    CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf
  have := KunenChCorson.instNonempty h
  let x₀ : KunenChCorson.Space h := Classical.arbitrary _
  let z₀ := CorsonDiagQuot.quot (KunenChCorson.Space h) (x₀, x₀)
  have hz₀_gdelta : IsGδ ({z₀} : Set (CorsonDiagQuot.Space (KunenChCorson.Space h))) :=
    hpn.closed_gdelta isClosed_singleton
  have hpre : CorsonDiagQuot.quot (KunenChCorson.Space h) ⁻¹' {z₀} =
      Set.diagonal (KunenChCorson.Space h) := by
    ext p
    simp only [mem_preimage, mem_singleton_iff, Set.mem_diagonal_iff]
    constructor
    · intro hEq
      have hphi : CorsonDiagQuot.phi (CorsonDiagQuot.emb (KunenChCorson.Space h)) p =
          CorsonDiagQuot.phi (CorsonDiagQuot.emb (KunenChCorson.Space h)) (x₀, x₀) :=
        congrArg Subtype.val hEq
      have h0 : CorsonDiagQuot.phi (CorsonDiagQuot.emb (KunenChCorson.Space h)) p = 0 :=
        hphi.trans ((CorsonDiagQuot.phi_eq_zero_iff
          (CorsonDiagQuot.isEmbedding_emb _).injective _).2 rfl)
      exact (CorsonDiagQuot.phi_eq_zero_iff (CorsonDiagQuot.isEmbedding_emb _).injective p).1 h0
    · intro hp
      exact Subtype.ext ((CorsonDiagQuot.phi_eq_iff
        (CorsonDiagQuot.isEmbedding_emb _).injective p (x₀, x₀)).2 (Or.inr ⟨hp, rfl⟩))
  have hΔ : IsGδ (Set.diagonal (KunenChCorson.Space h)) :=
    hpre ▸ hz₀_gdelta.preimage (CorsonDiagQuot.continuous_quot _)
  exact KunenChCorson.not_metrizableSpace (h := h)
    (CompactHausdorff.compact_t2_gDelta_diagonal_metrizable hΔ)

theorem not_separableSpace {h : ContinuumHypothesis} : ¬SeparableSpace (Space h) := by
  intro hsep
  have := corsonCompactSpace (h := h)
  have hmet : MetrizableSpace (Space h) := CompactHausdorff.corsonCompact_separable_metrizable
  exact not_firstCountableTopology (h := h) inferInstance

theorem weightAtMostContinuum {h : ContinuumHypothesis} : WeightAtMostContinuum (Space h) := by
  have := compactSpace (h := h)
  have := t2Space (h := h)
  have := corsonCompactSpace (h := h)
  have hccc := ccc (h := h)
  have hnoβ : ¬ContainsBetaNat (Space h) := by
    have : FrechetUrysohnSpace (Space h) := CompactHausdorff.corsonCompact_frechetUrysohn
    have : SequentialSpace (Space h) := inferInstance
    have : CountablyTightSpace (Space h) := CompactHausdorff.sequential_countablyTight
    exact fun hβ ↦ CompactHausdorff.containsBetaNat_not_countablyTight (h := hβ) this
  exact CompactHausdorff.compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum hccc hnoβ

end KunenChCorsonDiagQuotProdSeq

end ChCorsonVariants

end TopologyByExample

end

end _Consolidated_002
