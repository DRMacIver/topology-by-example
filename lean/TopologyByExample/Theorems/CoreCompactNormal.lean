/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Refinements

/-!
# Core-compact spaces with a refinement or normality property

A core-compact space which is shrinking, paracompact or fully `T₄` is locally relatively compact,
and one which is hereditarily paracompact is locally compact. A completely normal core-compact space
is weakly locally compact. No separation axiom is assumed anywhere.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.SatQ

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A finite subfamily of a family of open sets covers the part of `V` outside an open set `E`,
when `V` is way below an open set covered by `E` and the family. -/
theorem exists_finset_of_wayBelowOpen {V U E : Set X} {ι : Type*} {c : ι → Set X}
    (hV : WayBelowOpen V U) (hE : IsOpen E) (hc : ∀ i, IsOpen (c i))
    (hcov : U ⊆ E ∪ ⋃ i, c i) : ∃ t : Finset ι, V \ E ⊆ ⋃ i ∈ t, c i := by
  classical
  let u : Option ι → Set X := fun o ↦ o.elim E c
  have hu : ∀ o, IsOpen (u o) := by
    intro o
    cases o with
    | none => exact hE
    | some i => exact hc i
  have hcov' : U ⊆ ⋃₀ (range u) := by
    intro x hx
    rcases hcov hx with h | h
    · exact ⟨u none, ⟨none, rfl⟩, h⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 h
      exact ⟨u (some i), ⟨some i, rfl⟩, hi⟩
  obtain ⟨ℱ, hℱ, hfin, hsub⟩ := hV.2 (range u) (by rintro _ ⟨o, rfl⟩; exact hu o) hcov'
  obtain ⟨T, -, hT, hVT⟩ := (Set.exists_subset_image_finite_and (f := u) (s := univ)
    (p := fun t ↦ V ⊆ ⋃₀ t)).1 ⟨ℱ, by simpa using hℱ, hfin, hsub⟩
  refine ⟨hT.toFinset.eraseNone, fun x hx ↦ ?_⟩
  obtain ⟨_, ⟨o, ho, rfl⟩, hxo⟩ := hVT hx.1
  cases o with
  | none => exact absurd hxo hx.2
  | some i =>
    exact mem_iUnion₂.2 ⟨i, Finset.mem_eraseNone.2 (hT.mem_toFinset.2 ho), hxo⟩

/-- A set contained in an open set way below `U` and relatively closed in `U` is compact. -/
theorem isCompact_of_wayBelowOpen {V U D : Set X} (hV : WayBelowOpen V U) (hDV : D ⊆ V)
    (hD : IsOpen (U \ D)) : IsCompact D := by
  refine isCompact_of_finite_subcover fun {ι} c hc hcov ↦ ?_
  obtain ⟨t, ht⟩ := exists_finset_of_wayBelowOpen hV hD hc (c := c) (by
    intro x hx
    by_cases hxD : x ∈ D
    · exact Or.inr (hcov hxD)
    · exact Or.inl ⟨hx, hxD⟩)
  exact ⟨t, fun x hx ↦ ht ⟨hDV hx, fun h ↦ h.2 hx⟩⟩

/-- A finite union of open sets each way below `U` is way below `U`. -/
theorem wayBelowOpen_finset_iUnion {ι : Type*} (s : Finset ι) {V : ι → Set X} {U : Set X}
    (h : ∀ i ∈ s, WayBelowOpen (V i) U) : WayBelowOpen (⋃ i ∈ s, V i) U := by
  exact (wayBelowOpen_biUnion (s := s) (U := fun _ ↦ U) h).mono subset_rfl
    (iUnion₂_subset fun _ _ ↦ subset_rfl)

/-- In a core-compact space, if the open subspace `U` is paracompact, each point of `U` has a
neighbourhood in `X` which is the image of a compact set closed in `U`. -/
theorem exists_compact_nhds_of_paracompact [CoreCompactSpace X] {U : Set X} (hU : IsOpen U)
    [ParacompactSpace U] {a : X} (ha : a ∈ U) :
    ∃ C : Set U, IsClosed C ∧ IsCompact (((↑) : U → X) '' C) ∧ (((↑) : U → X) '' C) ∈ 𝓝 a := by
  classical
  let ι := {V : Set X // IsOpen V ∧ WayBelowOpen V U}
  have hcov : ⋃ V : ι, (((↑) : U → X) ⁻¹' V.val) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨V, hV, hyV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen U hU y.val y.property
    exact mem_iUnion.2 ⟨⟨V, hV, hVU⟩, hyV⟩
  obtain ⟨β, t, hto, htc, htf, hts⟩ := ParacompactSpace.locallyFinite_refinement ι
    (fun V : ι ↦ (((↑) : U → X) ⁻¹' V.val))
    (fun V ↦ V.property.1.preimage continuous_subtypeVal) hcov
  choose g hg using hts
  obtain ⟨N, hN, hNfin⟩ := htf ⟨a, ha⟩
  set C : Set U := closure (interior N) with hC
  have hCsub : C ⊆ ⋃ b ∈ hNfin.toFinset, t b := by
    intro y hy
    obtain ⟨b, hb⟩ := mem_iUnion.1 ((htc ▸ mem_univ y : y ∈ ⋃ b, t b))
    have := mem_closure_iff.1 hy (t b) (hto b) hb
    obtain ⟨z, hzt, hzN⟩ := this
    exact mem_iUnion₂.2 ⟨b, hNfin.mem_toFinset.2 ⟨z, hzt, interior_subset hzN⟩, hb⟩
  have hW : WayBelowOpen (⋃ b ∈ hNfin.toFinset, (g b).val) U :=
    wayBelowOpen_finset_iUnion _ fun b _ ↦ (g b).property.2
  have hCW : ((↑) : U → X) '' C ⊆ ⋃ b ∈ hNfin.toFinset, (g b).val := by
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.1 (hCsub hy)
    exact mem_iUnion₂.2 ⟨b, hb, hg b hyb⟩
  have hopen : IsOpen (U \ (((↑) : U → X) '' C)) := by
    have : U \ (((↑) : U → X) '' C) = ((↑) : U → X) '' Cᶜ := by
      ext x
      constructor
      · rintro ⟨hx, hxC⟩
        exact ⟨⟨x, hx⟩, fun h ↦ hxC ⟨⟨x, hx⟩, h, rfl⟩, rfl⟩
      · rintro ⟨y, hy, rfl⟩
        exact ⟨y.property, fun h ↦ hy (Subtype.val_injective.mem_set_image.1 h)⟩
    rw [this]
    exact hU.isOpenMap_subtypeVal _ isClosed_closure.isOpen_compl
  refine ⟨C, isClosed_closure, isCompact_of_wayBelowOpen hW hCW hopen, ?_⟩
  have hopen' : IsOpen (((↑) : U → X) '' interior N) :=
    hU.isOpenMap_subtypeVal _ isOpen_interior
  refine mem_of_superset (hopen'.mem_nhds ⟨⟨a, ha⟩, mem_interior_iff_mem_nhds.2 hN, rfl⟩) ?_
  exact image_mono subset_closure

/-- A core-compact paracompact space is locally relatively compact. -/
theorem locallyRelativelyCompact_of_paracompact [CoreCompactSpace X] [ParacompactSpace X] :
    LocallyRelativelyCompactSpace X := by
  have : ParacompactSpace (univ : Set X) :=
    (Homeomorph.Set.univ X).isClosedEmbedding.paracompactSpace
  rw [locallyRelativelyCompactSpace_iff_closed]
  intro x
  obtain ⟨C, hC, hcpt, hnhds⟩ := exists_compact_nhds_of_paracompact isOpen_univ (mem_univ x)
  exact ⟨_, hnhds, (IsClosed.isClosedEmbedding_subtypeVal isClosed_univ).isClosedMap C hC, hcpt⟩

/-- A core-compact hereditarily paracompact space is locally compact. -/
theorem locallyCompact_of_hereditarilyParacompact [CoreCompactSpace X]
    [HereditarilyParacompactSpace X] : LocallyCompactSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have ha : x ∈ interior n := mem_interior_iff_mem_nhds.2 hn
  have := HereditarilyParacompactSpace.out (interior n)
  obtain ⟨C, -, hcpt, hnhds⟩ := exists_compact_nhds_of_paracompact isOpen_interior ha
  exact ⟨_, hnhds, (Subtype.coe_image_subset _ _).trans interior_subset, hcpt⟩

/-- A core-compact shrinking space is locally relatively compact. -/
theorem locallyRelativelyCompact_of_shrinking [CoreCompactSpace X] [ShrinkingSpace X] :
    LocallyRelativelyCompactSpace X := by
  refine ⟨fun a ↦ ?_⟩
  let 𝒰 : Set (Set X) := {V | IsOpen V ∧ WayBelowOpen V univ}
  obtain ⟨W, hW, hcov⟩ := ShrinkingSpace.shrink 𝒰 (fun u hu ↦ hu.1) (by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨V, hV, hxV, hVU⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x trivial
    exact ⟨V, ⟨hV, hVU⟩, hxV⟩)
  obtain ⟨u, hu, hau⟩ := hcov a
  refine ⟨W u, (hW u hu).1, hau, isCompact_of_wayBelowOpen hu.2 (hW u hu).2 ?_⟩
  simp [sdiff_eq]

/-- Two points of the closure of a point are comparable in the specialisation order, in a
completely normal space. -/
theorem specializes_total [CompletelyNormalSpace X] {a b c : X} (hb : a ⤳ b) (hc : a ⤳ c) :
    b ⤳ c ∨ c ⤳ b := by
  by_contra h
  push Not at h
  have h1 : Disjoint (closure {b}) {c} := by
    rw [Set.disjoint_singleton_right]
    exact fun hmem ↦ h.1 (specializes_iff_mem_closure.2 hmem)
  have h2 : Disjoint {b} (closure {c}) := by
    rw [Set.disjoint_singleton_left]
    exact fun hmem ↦ h.2 (specializes_iff_mem_closure.2 hmem)
  have := completely_normal h1 h2
  rw [nhdsSet_singleton, nhdsSet_singleton] at this
  obtain ⟨s, hs, t, ht, hst⟩ := Filter.disjoint_iff.1 this
  exact Set.disjoint_left.1 hst (mem_of_mem_nhds (hb.nhds_le_nhds hs))
    (mem_of_mem_nhds (hc.nhds_le_nhds ht))

/-- In a completely normal space, every neighbourhood of a point contains an open neighbourhood
whose closure lies in the neighbourhood together with the closure of the point. -/
theorem exists_open_closure_subset [CompletelyNormalSpace X] {U : Set X} (hU : IsOpen U) {a : X}
    (ha : a ∈ U) : ∃ O : Set X, IsOpen O ∧ a ∈ O ∧ O ⊆ U ∧ closure O ⊆ U ∪ closure {a} := by
  set E : Set X := Uᶜ \ closure {a} with hE
  have h1 : Disjoint (closure {a}) E :=
    Set.disjoint_left.2 fun x hx hxE ↦ hxE.2 hx
  have h2 : Disjoint {a} (closure E) := by
    rw [Set.disjoint_singleton_left]
    intro h
    exact (closure_minimal sdiff_subset hU.isClosed_compl h) ha
  obtain ⟨A, B, hA, hB, haA, hEB, hAB⟩ := separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  have hOB : A ∩ U ⊆ Bᶜ := fun x hx hxB ↦ Set.disjoint_left.1 hAB hx.1 hxB
  refine ⟨A ∩ U, hA.inter hU, ⟨haA rfl, ha⟩, inter_subset_right, fun x hx ↦ ?_⟩
  have hxB : x ∉ B := closure_minimal hOB hB.isClosed_compl hx
  by_contra hxn
  exact hxB (hEB ⟨fun h ↦ hxn (Or.inl h), fun h ↦ hxn (Or.inr h)⟩)

/-- The compactness step: a closed-and-bounded part of a neighbourhood, together with a compact set
absorbing the points of its closure that escape a smaller way-below set. -/
theorem isCompact_union_of_wayBelowOpen {V₁ V₂ O T : Set X} (hV : WayBelowOpen V₂ V₁)
    (hT : IsCompact T)
    (hS : ∀ s, IsOpen s → T ⊆ s → (closure O ∩ V₁) \ V₂ ⊆ s) :
    IsCompact ((closure O ∩ V₁) ∪ T) := by
  refine isCompact_of_finite_subcover fun {ι} c hc hcov ↦ ?_
  obtain ⟨t₀, ht₀⟩ := hT.elim_finite_subcover c hc (fun x hx ↦ hcov (Or.inr hx))
  obtain ⟨t, ht⟩ := exists_finset_of_wayBelowOpen hV isClosed_closure.isOpen_compl hc (c := c) (by
    intro x hx
    by_cases h : x ∈ closure O
    · exact Or.inr (hcov (Or.inl ⟨h, hx⟩))
    · exact Or.inl h)
  have hs : IsOpen (⋃ i ∈ t₀, c i) := isOpen_biUnion fun i _ ↦ hc i
  classical
  refine ⟨t₀ ∪ t, fun x hx ↦ ?_⟩
  rcases hx with hx | hx
  · by_cases h2 : x ∈ V₂
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht ⟨h2, fun h ↦ h hx.1⟩)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ hi, hxi⟩
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hS _ hs ht₀ ⟨hx, h2⟩)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hi, hxi⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht₀ hx)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hi, hxi⟩

/-- The common core of the proof for completely normal spaces: an open set `V₁` around `a` and a
compact set `T` such that `T` absorbs the points of the closure of `a` in `V₁` outside every
smaller open neighbourhood of `a`. -/
theorem exists_compact_nhds_aux [CompletelyNormalSpace X] [CoreCompactSpace X] {a : X}
    {V₁ T : Set X} (hV₁ : IsOpen V₁) (haV₁ : a ∈ V₁) (hT : IsCompact T)
    (hS : ∀ V₂ : Set X, IsOpen V₂ → a ∈ V₂ → V₂ ⊆ V₁ → ∀ σ ∈ (closure {a} ∩ V₁) \ V₂,
      ∀ s, IsOpen s → T ⊆ s → σ ∈ s) :
    ∃ K : Set X, IsCompact K ∧ K ∈ 𝓝 a := by
  obtain ⟨V₂, hV₂o, haV₂, hV₂V₁⟩ := CoreCompactSpace.exists_wayBelowOpen V₁ hV₁ a haV₁
  obtain ⟨O, hO, haO, hOV₂, hcl⟩ := exists_open_closure_subset hV₂o haV₂
  refine ⟨(closure O ∩ V₁) ∪ T, isCompact_union_of_wayBelowOpen hV₂V₁ hT ?_, ?_⟩
  · intro s hs hTs σ hσ
    have hσa : σ ∈ closure {a} := (hcl hσ.1.1).resolve_left hσ.2
    exact hS V₂ hV₂o haV₂ hV₂V₁.1 σ ⟨⟨hσa, hσ.1.2⟩, hσ.2⟩ s hs hTs
  · refine mem_of_superset (hO.mem_nhds haO) fun x hx ↦ Or.inl ⟨subset_closure hx, ?_⟩
    exact hV₂V₁.1 (hOV₂ hx)

/-- Completely normal core-compact spaces are weakly locally compact. -/
theorem weaklyLocallyCompact_of_completelyNormal [CompletelyNormalSpace X] [CoreCompactSpace X] :
    WeaklyLocallyCompactSpace X := by
  refine ⟨fun a ↦ ?_⟩
  by_cases h : ∃ V₁ : Set X, IsOpen V₁ ∧ a ∈ V₁ ∧ ∃ m ∈ closure {a}, m ∉ V₁
  · obtain ⟨V₁, hV₁, haV₁, m, hm, hmV⟩ := h
    have key : ∀ V₂ : Set X, IsOpen V₂ → a ∈ V₂ → V₂ ⊆ V₁ → ∀ σ ∈ (closure {a} ∩ V₁) \ V₂,
        ∀ s, IsOpen s → {m} ⊆ s → σ ∈ s := by
      intro V₂ _ _ _ σ hσ s hs hms
      have hσa : a ⤳ σ := specializes_iff_mem_closure.2 hσ.1.1
      have hma : a ⤳ m := specializes_iff_mem_closure.2 hm
      rcases specializes_total hσa hma with h | h
      · exact h.mem_open hs (hms rfl)
      · exact absurd (h.mem_open hV₁ hσ.1.2) hmV
    obtain ⟨K, hK, hKn⟩ := exists_compact_nhds_aux hV₁ haV₁ isCompact_singleton key
    exact ⟨K, hK, hKn⟩
  · push Not at h
    have key : ∀ V₂ : Set X, IsOpen V₂ → a ∈ V₂ → V₂ ⊆ univ → ∀ σ ∈ (closure {a} ∩ univ) \ V₂,
        ∀ s, IsOpen s → (∅ : Set X) ⊆ s → σ ∈ s :=
      fun V₂ hV₂ haV₂ _ σ hσ _ _ _ ↦ absurd (h V₂ hV₂ haV₂ σ hσ.1.1) hσ.2
    obtain ⟨K, hK, hKn⟩ := exists_compact_nhds_aux isOpen_univ (mem_univ a) isCompact_empty key
    exact ⟨K, hK, hKn⟩

end TopologyByExample.SatQ
