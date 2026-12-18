/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Theorems.DomainProducts
public import TopologyByExample.Theorems.FullNormalityTransfers
public import TopologyByExample.Theorems.KCSquare
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Operators.LeafBundle001`

Sparse DAG bundle of 9 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Operators.CofiniteSober
section _Consolidated_001

/-!
# Sobriety and coherence of cofinite-point extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X]

/-- An irreducible closed subset meeting the old space has a dense trace there. -/
theorem soberSpace_iff : SoberSpace (CofinitePoint X) ↔ SoberSpace X := by
  constructor
  · intro h
    exact { toQuasiSober := openEmbedding.quasiSober, toT0Space := t0Space_iff.mp h.toT0Space }
  intro h
  refine { toT0Space := t0Space_iff.mpr h.toT0Space, sober := ?_ }
  intro F hir hc
  by_cases hm : (F ∩ range base).Nonempty
  · obtain ⟨x, hx⟩ := QuasiSober.sober (hir.preimage openEmbedding hm)
      (hc.preimage openEmbedding.continuous)
    refine ⟨base x, le_antisymm (hc.closure_subset_iff.mpr (singleton_subset_iff.mpr hx.mem)) ?_⟩
    rw [← image_singleton, ← closure_image_closure openEmbedding.continuous, hx.def,
      image_preimage_eq_inter_range]
    exact subset_closure_inter_of_isPreirreducible_of_isOpen hir.2 openEmbedding.isOpen_range hm
  have hsub : F ⊆ {point} := by
    rintro (_ | x) hx
    · rfl
    · exact (hm ⟨_, hx, x, rfl⟩).elim
  obtain ⟨x, hx⟩ := hir.nonempty
  exact ⟨point, le_antisymm (hc.closure_subset_iff.mpr
    (singleton_subset_iff.mpr ((show x = point from hsub hx) ▸ hx))) (hsub.trans subset_closure)⟩

/-- If the base is KC, coherence forces its compact subsets to be finite. -/
theorem anticompact_of_coherent [KCSpace X] (h : CoherentSpace (CofinitePoint X)) :
    AnticompactSpace X where
  finite_of_isCompact K hk := by
    have : T1Space X := ⟨fun x ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
    have : T1Space (CofinitePoint X) := t1Space_iff.mpr inferInstance
    have hd : IsDiscrete K := by
      apply isDiscrete_iff_forall_subset_exists_isOpen.mpr
      intro S hs
      have hc : IsCompact (K \ S) := by
        apply openEmbedding.isEmbedding.isCompact_iff.mpr
        have he : base '' (K \ S) = base '' K ∩ insert point (base '' (K \ S)) := by
          refine Subset.antisymm (subset_inter (image_mono sdiff_subset) (subset_insert _ _)) ?_
          rintro _ ⟨⟨x, _, rfl⟩, hx⟩
          exact hx.resolve_left (by simp)
        rw [he]
        exact h.isCompact_inter _ _ (hk.image openEmbedding.continuous)
          (SmythPowerdomain.isSaturated_of_t1Space _) (compact_of_mem (mem_insert _ _))
          (SmythPowerdomain.isSaturated_of_t1Space _)
      refine ⟨_, (KCSpace.isClosed_of_isCompact _ hc).isOpen_compl, ?_⟩
      grind
    have := isDiscrete_iff_discreteTopology.mp hd
    have := isCompact_iff_compactSpace.mp hk
    exact finite_coe_iff.mp finite_of_compact_of_discrete

/-- The extension is KC exactly when the original space is discrete. -/
theorem kcSpace_iff : KCSpace (CofinitePoint X) ↔ DiscreteTopology X := by
  constructor
  · intro h
    apply discreteTopology_iff_forall_isOpen.mpr
    intro S
    have hc := h.isClosed_of_isCompact (insert point (base '' Sᶜ)) (compact_of_mem (mem_insert _ _))
    have ho := hc.isOpen_compl.preimage openEmbedding.continuous
    simpa [preimage_compl, preimage_image_eq _ openEmbedding.injective,
      show base ⁻¹' insert point (base '' Sᶜ) = Sᶜ by
        ext x
        simp] using ho
  intro h
  have := t2Space_iff.mpr h
  exact ⟨fun _ hk ↦ hk.isClosed⟩

end TopologyByExample.CofinitePoint

end
end _Consolidated_001

-- Source: TopologyByExample.Operators.CoreCardinalityTransfers
section _Consolidated_002

/-!
# Bidirectional cardinality transfers under core operators

Reflection and equivalence lemmas for cardinality bounds (`#X ≤ 2^𝔠`, `#X = 𝔠`, `#X < 𝔠`)
under sums, products, open and closed extensions, one-point compactifications, and countable
powers.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.CoreCardinalityTransfers

universe u v

private theorem aleph0_le_two_power_continuum : ℵ₀ ≤ (2 : Cardinal.{u}) ^ 𝔠 :=
  aleph0_le_continuum.trans (cantor 𝔠).le

/-- Cardinality at most `2^𝔠` passes along any injection. -/
theorem cardinalityAtMostTwoToContinuum_of_injective {X : Type u} {Y : Type v}
    {f : X → Y} (hf : Function.Injective f) (hY : CardinalityAtMostTwoToContinuum Y) :
    CardinalityAtMostTwoToContinuum X := by
  unfold CardinalityAtMostTwoToContinuum at *
  have h1 : Cardinal.lift.{v} #X ≤ Cardinal.lift.{u} #Y := Cardinal.lift_mk_le'.2 ⟨⟨f, hf⟩⟩
  have h2 : Cardinal.lift.{u} #Y ≤ Cardinal.lift.{u} ((2 : Cardinal.{v}) ^ 𝔠) :=
    Cardinal.lift_le.2 hY
  have h3 := h1.trans h2
  rw [Cardinal.lift_power, Cardinal.lift_ofNat, Cardinal.lift_continuum] at h3
  have h4 : Cardinal.lift.{v} #X ≤ Cardinal.lift.{v} ((2 : Cardinal.{u}) ^ 𝔠) := by
    simpa only [lift_power, lift_ofNat, lift_continuum] using h3
  exact Cardinal.lift_le.1 h4

/-- A disjoint sum has cardinality at most `2^𝔠` iff both summands do. -/
theorem cardinalityAtMostTwoToContinuum_sum_iff {X : Type u} {Y : Type v} :
    CardinalityAtMostTwoToContinuum (X ⊕ Y) ↔
      CardinalityAtMostTwoToContinuum X ∧ CardinalityAtMostTwoToContinuum Y := by
  constructor
  · intro h
    exact ⟨cardinalityAtMostTwoToContinuum_of_injective Sum.inl_injective h,
      cardinalityAtMostTwoToContinuum_of_injective Sum.inr_injective h⟩
  · rintro ⟨hX, hY⟩
    unfold CardinalityAtMostTwoToContinuum at *
    rw [mk_sum]
    have hX' : Cardinal.lift.{v} #X ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
      simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{v}.2 hX
    have hY' : Cardinal.lift.{u} #Y ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
      simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{u}.2 hY
    exact (add_le_add hX' hY').trans_eq (add_eq_self aleph0_le_two_power_continuum)

/-- A product of two spaces each of cardinality at most `2^𝔠` has cardinality at most `2^𝔠`. -/
theorem cardinalityAtMostTwoToContinuum_prod_univ {X : Type u} {Y : Type v}
    (hX : CardinalityAtMostTwoToContinuum X) (hY : CardinalityAtMostTwoToContinuum Y) :
    CardinalityAtMostTwoToContinuum (X × Y) := by
  unfold CardinalityAtMostTwoToContinuum at *
  rw [mk_prod]
  have hX' : Cardinal.lift.{v} #X ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
    simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{v}.2 hX
  have hY' : Cardinal.lift.{u} #Y ≤ (2 : Cardinal.{max u v}) ^ 𝔠 := by
    simpa [lift_power, lift_ofNat, lift_continuum] using lift_le.{u}.2 hY
  exact (mul_le_mul' hX' hY').trans_eq (mul_eq_self aleph0_le_two_power_continuum)

/-- A product of nonempty spaces has cardinality at most `2^𝔠` iff both factors do. -/
theorem cardinalityAtMostTwoToContinuum_prod_iff {X : Type u} {Y : Type v}
    [Nonempty X] [Nonempty Y] :
    CardinalityAtMostTwoToContinuum (X × Y) ↔
      CardinalityAtMostTwoToContinuum X ∧ CardinalityAtMostTwoToContinuum Y := by
  constructor
  · intro h
    refine ⟨cardinalityAtMostTwoToContinuum_of_injective (f := fun x ↦ (x, Classical.arbitrary Y))
        (fun _ _ hxy ↦ (Prod.mk.inj hxy).1) h,
      cardinalityAtMostTwoToContinuum_of_injective (f := fun y ↦ (Classical.arbitrary X, y))
        (fun _ _ hxy ↦ (Prod.mk.inj hxy).2) h⟩
  · rintro ⟨hX, hY⟩
    exact cardinalityAtMostTwoToContinuum_prod_univ hX hY

/-- An open extension has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_openExtension_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (OpenExtension X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (Option.some_injective X),
    cardinalityAtMostTwoToContinuum_openExtension⟩

/-- A closed extension has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_closedExtension_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (ClosedExtension X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (Option.some_injective X),
    cardinalityAtMostTwoToContinuum_closedExtension⟩

/-- A one-point compactification has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_onePoint_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (OnePoint X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (Option.some_injective X),
    cardinalityAtMostTwoToContinuum_onePoint⟩

/-- A countable power has cardinality at most `2^𝔠` iff the base space does. -/
theorem cardinalityAtMostTwoToContinuum_power_iff {X : Type u} :
    CardinalityAtMostTwoToContinuum (ℕ → X) ↔
      CardinalityAtMostTwoToContinuum X :=
  ⟨cardinalityAtMostTwoToContinuum_of_injective (f := fun x _ ↦ x)
      (fun _ _ h ↦ congrFun h 0),
    cardinalityAtMostTwoToContinuum_power⟩

/-- Adding a single point preserves and reflects cardinality `< 𝔠`. -/
theorem cardinalityLessThanContinuum_option_iff {X : Type u} :
    CardinalityLessThanContinuum (Option X) ↔ CardinalityLessThanContinuum X := by
  refine ⟨fun h ↦ ?_, ExactCardinalityTransfers.option_less⟩
  unfold CardinalityLessThanContinuum at *
  exact (Cardinal.mk_le_of_injective (Option.some_injective X)).trans_lt h

/-- Adding a single point preserves and reflects continuum cardinality. -/
theorem cardinalityContinuum_option_iff {X : Type u} :
    CardinalityContinuum (Option X) ↔ CardinalityContinuum X := by
  refine ⟨fun h ↦ ?_, ExactCardinalityTransfers.option⟩
  unfold CardinalityContinuum at *
  have hle : #X ≤ 𝔠 := (Cardinal.mk_le_of_injective (Option.some_injective X)).trans h.le
  rcases hle.lt_or_eq with hlt | heq
  · exfalso
    have : #(Option X) < 𝔠 := ExactCardinalityTransfers.option_less hlt
    exact this.ne h
  · exact heq

/-- An open extension has cardinality `𝔠` iff the base space does. -/
theorem cardinalityContinuum_openExtension_iff {X : Type u} :
    CardinalityContinuum (OpenExtension X) ↔ CardinalityContinuum X :=
  cardinalityContinuum_option_iff

/-- An open extension has cardinality `< 𝔠` iff the base space does. -/
theorem cardinalityLessThanContinuum_openExtension_iff {X : Type u} :
    CardinalityLessThanContinuum (OpenExtension X) ↔ CardinalityLessThanContinuum X :=
  cardinalityLessThanContinuum_option_iff

/-- A closed extension has cardinality `𝔠` iff the base space does. -/
theorem cardinalityContinuum_closedExtension_iff {X : Type u} :
    CardinalityContinuum (ClosedExtension X) ↔ CardinalityContinuum X :=
  cardinalityContinuum_option_iff

/-- A closed extension has cardinality `< 𝔠` iff the base space does. -/
theorem cardinalityLessThanContinuum_closedExtension_iff {X : Type u} :
    CardinalityLessThanContinuum (ClosedExtension X) ↔ CardinalityLessThanContinuum X :=
  cardinalityLessThanContinuum_option_iff

end TopologyByExample.CoreCardinalityTransfers

end
end _Consolidated_002

-- Source: TopologyByExample.Operators.DuplicateSeparation
section _Consolidated_003

/-!
# Well-filteredness and coherence of Alexandroff duplicates

The inner copy controls filtered intersections of compact saturated sets,
since compact sets contained in the isolated outer layer are finite.
Distinct limits of a sequence in a T₁ space yield a noncompact intersection
of compact saturated sets in its duplicate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

private theorem finite_outer {K : Set (AlexandroffDuplicate X)}
    (hk : IsCompact K) (h : ∀ x, inner x ∉ K) : K.Finite := by
  have hc : K ⊆ ⋃ x, ({outer x} : Set (AlexandroffDuplicate X)) := by
    intro p hp
    induction p using induction with
    | inner x => exact (h x hp).elim
    | outer x => exact mem_iUnion.mpr ⟨x, rfl⟩
  obtain ⟨I, hi⟩ := hk.elim_finite_subcover _ isOpen_singleton_outer hc
  exact (I.finite_toSet.biUnion fun _ _ ↦ finite_singleton _).subset hi

private theorem saturated_inner {K : Set X} (h : IsSaturated K) : IsSaturated (inner '' K) := by
  apply isSaturated_iff_forall_specLE.mpr
  rintro _ ⟨x, hx, rfl⟩ p hp
  induction p using induction with
  | outer y =>
    exact (specLE_iff_forall_isOpen.mp hp _ (isOpen_compl_singleton_outer y)
      (inner_ne_outer x y) rfl).elim
  | inner y =>
    refine ⟨y, isSaturated_iff_forall_specLE.mp h x hx y ?_, rfl⟩
    exact specLE_iff_forall_isOpen.mpr fun U hu ↦
      specLE_iff_forall_isOpen.mp hp _ (isOpen_fst_preimage hu)

private theorem saturated_trace {K : Set (AlexandroffDuplicate X)} (h : IsSaturated K) :
    IsSaturated (inner ⁻¹' K) := by
  apply isSaturated_iff_forall_specLE.mpr
  intro x hx y hy
  refine isSaturated_iff_forall_specLE.mp h (inner x) hx (inner y) ?_
  exact specLE_iff_forall_isOpen.mpr fun U hu ↦
    specLE_iff_forall_isOpen.mp hy _ (hu.preimage continuous_inner)

private theorem refine_away {Y : Type*} {𝒦 : Set (Set Y)} (hn : 𝒦.Nonempty)
    (hd : DirectedOn (· ⊇ ·) 𝒦) {S : Set Y} (hf : S.Finite)
    (hs : ∀ x ∈ S, x ∉ ⋂₀ 𝒦) : ∃ K ∈ 𝒦, ∀ x ∈ S, x ∉ K := by
  induction S, hf using Set.Finite.induction_on with
  | empty =>
    obtain ⟨K, hk⟩ := hn
    exact ⟨K, hk, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨K, hk, hx⟩ := ih fun z hz ↦ hs z (mem_insert_of_mem _ hz)
    obtain ⟨L, hl, hxl⟩ := not_forall.mp (hs x (mem_insert _ _)) |>.imp
      (fun _ ↦ not_imp.mp)
    obtain ⟨M, hm, hmk, hml⟩ := hd _ hk _ hl
    refine ⟨M, hm, ?_⟩
    rintro _ (rfl | hz) h
    · exact hxl (hml h)
    · exact hx _ hz (hmk h)

/-- Well-filteredness passes in both directions. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (AlexandroffDuplicate X) ↔ WellFilteredSpace X := by
  constructor
  · intro h
    constructor
    intro 𝒦 hn hd hk U hu hsub
    let 𝒜 := image inner '' 𝒦
    have had : DirectedOn (· ⊇ ·) 𝒜 := by
      rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
      obtain ⟨M, hm, hmk, hml⟩ := hd K hK L hL
      exact ⟨_, ⟨M, hm, rfl⟩, image_mono hmk, image_mono hml⟩
    have hap : ∀ A ∈ 𝒜, IsCompact A ∧ IsSaturated A := by
      rintro _ ⟨K, hK, rfl⟩
      exact ⟨(hk K hK).1.image continuous_inner, saturated_inner (hk K hK).2⟩
    have hsu : ⋂₀ 𝒜 ⊆ fst ⁻¹' U := by
      intro p hp
      apply hsub
      intro K hK
      obtain ⟨x, hx, rfl⟩ := hp _ (mem_image_of_mem _ hK)
      exact hx
    obtain ⟨_, ⟨K, hK, rfl⟩, hku⟩ := h.exists_subset_of_sInter_subset 𝒜 (hn.image _) had hap
      _ (isOpen_fst_preimage hu) hsu
    exact ⟨K, hK, fun x hx ↦ hku (mem_image_of_mem _ hx)⟩
  intro h
  constructor
  intro 𝒦 hn hd hk U hu hsub
  let 𝒜 := preimage inner '' 𝒦
  have had : DirectedOn (· ⊇ ·) 𝒜 := by
    rintro _ ⟨K, hK, rfl⟩ _ ⟨L, hL, rfl⟩
    obtain ⟨M, hm, hmk, hml⟩ := hd K hK L hL
    exact ⟨_, ⟨M, hm, rfl⟩, preimage_mono hmk, preimage_mono hml⟩
  have hap : ∀ A ∈ 𝒜, IsCompact A ∧ IsSaturated A := by
    rintro _ ⟨K, hK, rfl⟩
    exact ⟨closedInnerEmbedding.isCompact_preimage (hk K hK).1, saturated_trace (hk K hK).2⟩
  have hsu : ⋂₀ 𝒜 ⊆ inner ⁻¹' U := fun x hx ↦
    hsub fun K hK ↦ hx _ (mem_image_of_mem _ hK)
  obtain ⟨_, ⟨K, hK, rfl⟩, hku⟩ := h.exists_subset_of_sInter_subset 𝒜 (hn.image _) had hap
    _ (hu.preimage continuous_inner) hsu
  have hf := finite_outer ((hk K hK).1.inter_right hu.isClosed_compl) fun x hx ↦ hx.2 (hku hx.1)
  obtain ⟨L, hl, hav⟩ := refine_away hn hd hf fun _ hx hc ↦ hx.2 (hsub hc)
  obtain ⟨M, hm, hmk, hml⟩ := hd K hK L hl
  exact ⟨M, hm, fun x hx ↦ by_contra fun he ↦ hav x ⟨hmk hx, he⟩ (hml hx)⟩

private theorem lifted_limit [T1Space X] {u : ℕ → X} {x y : X} (hx : Tendsto u atTop (𝓝 x))
    (hy : Tendsto u atTop (𝓝 y)) (hne : x ≠ y) :
    Tendsto (outer ∘ u) atTop (𝓝 (inner x)) := by
  intro W hw
  obtain ⟨V, hv, hs⟩ := mem_nhds_inner_iff.mp hw
  have ne : ∀ᶠ n in atTop, u n ≠ x :=
    hy (isOpen_compl_singleton.mem_nhds (show y ∈ ({x} : Set X)ᶜ from hne.symm))
  have hu : ∀ᶠ n in atTop, u n ∈ V := hx hv
  exact (hu.and ne).mono fun n hn ↦ hs (outer (u n)) hn.1 (fun h ↦ hn.2 (outer_inj.mp h))

/-- Coherence of a duplicate over a T₁ space forces unique sequential limits in the base. -/
theorem uniqueSequentialLimitsSpace_of_coherent [T1Space X]
    (h : CoherentSpace (AlexandroffDuplicate X)) : UniqueSequentialLimitsSpace X where
  eq_of_tendsto {u x y} hx hy := by
    by_contra hne
    have h₁ := lifted_limit hx hy hne
    have h₂ := lifted_limit hy hx (Ne.symm hne)
    have : T1Space (AlexandroffDuplicate X) := t1Space_iff.mpr inferInstance
    have hsat (A : Set (AlexandroffDuplicate X)) : IsSaturated A :=
      isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
        have : a = b := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
            IsClosed.closure_eq, mem_singleton_iff] using hab
        exact this ▸ ha
    let S := range (outer ∘ u)
    have hc := h.isCompact_inter _ _ h₁.isCompact_insert_range (hsat _)
      h₂.isCompact_insert_range (hsat _)
    have he : insert (inner x) S ∩ insert (inner y) S = S := by
      have hxy := mt inner_inj.mp hne
      ext z
      simp only [mem_inter_iff, mem_insert_iff]
      grind
    rw [he] at hc
    have hp (z : X) : inner z ∉ S := by
      rintro ⟨i, hi⟩
      exact outer_ne_inner _ _ hi
    have hf := finite_outer hc hp
    obtain ⟨n, hn⟩ := (h₁.eventually (hf.isClosed.isOpen_compl.eventually_mem (hp x))).exists
    exact hn (mem_range_self n)
end TopologyByExample.AlexandroffDuplicate

end
end _Consolidated_003

-- Source: TopologyByExample.Operators.DuplicateKC
section _Consolidated_004

/-!
# Compact closed sets and sobriety in Alexandroff duplicates

Deleting one outer point before projecting a compact set separates it from
the corresponding missing inner point whenever compact sets are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

/-- Sobriety passes to the closed inner copy. -/
theorem reflectSoberSpace (h : SoberSpace (AlexandroffDuplicate X)) : SoberSpace X :=
  { toQuasiSober := closedInnerEmbedding.quasiSober
    toT0Space := t0Space_iff.mp h.toT0Space }

/-- Compact sets are closed in the duplicate exactly when they are closed in the base. -/
theorem kcSpace_iff : KCSpace (AlexandroffDuplicate X) ↔ KCSpace X := by
  constructor
  · intro h
    refine ⟨fun K hk ↦ ?_⟩
    have hc := h.isClosed_of_isCompact _ (hk.image continuous_inner)
    simpa only [preimage_image_eq _ innerEmbedding.injective] using hc.preimage continuous_inner
  intro h
  refine ⟨fun K hk ↦ isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr ?_)⟩
  intro p
  induction p using induction with
  | outer x =>
    intro hx
    exact ⟨{outer x}, singleton_subset_iff.mpr hx, isOpen_singleton_outer x, rfl⟩
  | inner x =>
    intro hx
    let A := K \ {outer x}
    have hc := h.isClosed_of_isCompact (fst '' A)
      ((hk.diff (isOpen_singleton_outer x)).image continuous_fst)
    refine ⟨(fst ⁻¹' (fst '' A)ᶜ) \ {outer x}, fun y hy hyk ↦
      hy.1 (mem_image_of_mem _ (show y ∈ A from ⟨hyk, hy.2⟩)),
      (isOpen_fst_preimage hc.isOpen_compl).sdiff (isClopen_singleton_outer x).1,
      ?_, inner_ne_outer x x⟩
    rintro ⟨q, hq, he⟩
    induction q using induction with
    | inner y =>
      have : y = x := he
      exact hx (this ▸ hq.1)
    | outer y =>
      have : y = x := he
      exact hq.2 (congrArg outer this)

end TopologyByExample.AlexandroffDuplicate

end
end _Consolidated_004

-- Source: TopologyByExample.Operators.CoreDuplicateTransfers
section _Consolidated_005

/-!
# Core transfer theorems and counterexamples for the Alexandroff duplicate

Establishes preservation, reflection, and anti-transfer results for `AlexandroffDuplicate X`
across separation, connectedness, metrizability, tightness, dispersion, and covering properties,
together with counterexample witnesses for the non-transferring directions.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

/-! ### Basic open blocks -/

private def block (U F : Set X) : Set (AlexandroffDuplicate X) :=
  (fst ⁻¹' U) \ (outer '' F)

private theorem isOpen_block {U F : Set X} (hu : IsOpen U) (hf : F.Finite) :
    IsOpen (block U F) := by
  apply (isOpen_fst_preimage hu).sdiff
  rw [← biUnion_of_singleton (outer '' F)]
  exact (hf.image outer).isClosed_biUnion
    (by rintro _ ⟨x, _, rfl⟩; exact (isClopen_singleton_outer x).1)

private theorem exists_block {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W)
    {x : X} (hx : inner x ∈ W) :
    ∃ U F : Set X, IsOpen U ∧ x ∈ U ∧ F.Finite ∧ block U F ⊆ W := by
  change GenerateOpen (generators X) W at hw
  induction hw with
  | basic W h =>
    rcases h with (⟨U, hu, rfl⟩ | ⟨y, rfl⟩) | ⟨y, rfl⟩
    · exact ⟨U, ∅, hu, hx, finite_empty, sdiff_subset⟩
    · exact (inner_ne_outer x y hx).elim
    · exact ⟨univ, {y}, isOpen_univ, trivial, finite_singleton y, fun _ h he ↦
        h.2 ⟨y, rfl, (show _ = outer y from he).symm⟩⟩
  | univ => exact ⟨univ, ∅, isOpen_univ, trivial, finite_empty, subset_univ _⟩
  | inter A B _ _ ha hb =>
    obtain ⟨U, F, hu, hxu, hf, huA⟩ := ha hx.1
    obtain ⟨V, G, hv, hxv, hg, hvB⟩ := hb hx.2
    refine ⟨U ∩ V, F ∪ G, hu.inter hv, ⟨hxu, hxv⟩, hf.union hg, fun p hp ↦ ?_⟩
    exact ⟨huA ⟨hp.1.1, fun h ↦ hp.2 (image_mono subset_union_left h)⟩,
      hvB ⟨hp.1.2, fun h ↦ hp.2 (image_mono subset_union_right h)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨W, hw, hx⟩ := hx
    obtain ⟨U, F, hu, hxu, hf, h⟩ := ih W hw hx
    exact ⟨U, F, hu, hxu, hf, h.trans (subset_sUnion_of_mem hw)⟩

private theorem subset_range_inner_of_isPreconnected {C : Set (AlexandroffDuplicate X)}
    (hC : IsPreconnected C) {x : X} (hx : inner x ∈ C) :
    C ⊆ range inner := by
  intro p hp
  induction p using induction with
  | inner y => exact ⟨y, rfl⟩
  | outer y =>
    have hcl : IsClopen ({outer y} : Set (AlexandroffDuplicate X)) := isClopen_singleton_outer y
    have hne : (C ∩ {outer y}).Nonempty := ⟨outer y, hp, rfl⟩
    have hsub : C ⊆ {outer y} := hC.subset_isClopen hcl hne
    exact (inner_ne_outer x y (hsub hx)).elim

/-! ### Metrizability, perfect normality, and σ-locally finite bases (reflection) -/

/-- Metrizability passes from the duplicate to the base space. -/
theorem metrizableSpace_of_duplicate (h : MetrizableSpace (AlexandroffDuplicate X)) :
    MetrizableSpace X :=
  innerEmbedding.metrizableSpace

/-- Complete metrizability passes from the duplicate to the base space. -/
theorem isCompletelyMetrizableSpace_of_duplicate
    (h : IsCompletelyMetrizableSpace (AlexandroffDuplicate X)) :
    IsCompletelyMetrizableSpace X :=
  closedInnerEmbedding.IsCompletelyMetrizableSpace

/-- Perfect normality passes from the duplicate to the base space. -/
theorem perfectlyNormalSpace_of_duplicate
    (h : PerfectlyNormalSpace (AlexandroffDuplicate X)) :
    PerfectlyNormalSpace X := by
  let : NormalSpace (AlexandroffDuplicate X) := h.toNormalSpace
  let : NormalSpace X := closedInnerEmbedding.normalSpace
  refine ⟨fun s hs ↦ ?_⟩
  have hcl : IsClosed (inner '' s) := closedInnerEmbedding.isClosedMap s hs
  have hgd : IsGδ (inner '' s) := h.closed_gdelta hcl
  have hpre : inner ⁻¹' (inner '' s) = s := preimage_image_eq s innerEmbedding.injective
  rw [← hpre]
  exact hgd.preimage continuous_inner

/-- Having a σ-locally finite base passes from the duplicate to the base space. -/
theorem sigmaLocallyFiniteBase_of_duplicate
    (h : SigmaLocallyFiniteBase (AlexandroffDuplicate X)) :
    SigmaLocallyFiniteBase X :=
  sigmaLocallyFiniteBase_of_isInducing innerEmbedding.isInducing

/-! ### Full T₄ and full normality (reflection) -/

/-- Full `T₄` passes from the duplicate to the base space. -/
theorem fullyT4Space_of_duplicate (h : FullyT4Space (AlexandroffDuplicate X)) :
    FullyT4Space X :=
  fullyT4Space_of_isClosedEmbedding closedInnerEmbedding

/-- Full normality passes from the duplicate to the base space. -/
theorem fullyNormalSpace_of_duplicate (h : FullyNormalSpace (AlexandroffDuplicate X)) :
    FullyNormalSpace X :=
  ⟨fullyT4Space_of_duplicate h.1, t1Space_iff.mp h.2⟩

/-! ### Extremal disconnectedness (reflection) -/

/-- Extremal disconnectedness passes from the duplicate to the base space. -/
theorem extremallyDisconnected_of_duplicate
    (h : ExtremallyDisconnected (AlexandroffDuplicate X)) :
    ExtremallyDisconnected X := by
  refine ⟨fun U hU ↦ ?_⟩
  have hW : IsOpen (closure (fst ⁻¹' U : Set (AlexandroffDuplicate X))) :=
    h.open_closure _ (isOpen_fst_preimage hU)
  have heq : inner ⁻¹' closure (fst ⁻¹' U : Set (AlexandroffDuplicate X)) = closure U := by
    ext x
    constructor
    · intro hx
      have h1 : fst (inner x) ∈ fst '' closure (fst ⁻¹' U) := mem_image_of_mem fst hx
      have h2 : fst '' closure (fst ⁻¹' U) ⊆ closure (fst '' (fst ⁻¹' U)) :=
        image_closure_subset_closure_image continuous_fst
      have h3 : closure (fst '' (fst ⁻¹' U)) ⊆ closure U :=
        closure_mono (image_preimage_subset fst U)
      exact h3 (h2 h1)
    · intro hx
      have h1 : inner x ∈ inner '' closure U := mem_image_of_mem inner hx
      have h2 : inner '' closure U ⊆ closure (inner '' U) :=
        image_closure_subset_closure_image continuous_inner
      have h3 : closure (inner '' U) ⊆ closure (fst ⁻¹' U) :=
        closure_mono (by rintro _ ⟨y, hy, rfl⟩; exact hy)
      exact h3 (h2 h1)
  rw [← heq]
  exact hW.preimage continuous_inner

/-! ### Local connectedness properties (reflection) -/

/-- Local connectedness passes from the duplicate to the base space. -/
theorem locallyConnectedSpace_of_duplicate
    (h : LocallyConnectedSpace (AlexandroffDuplicate X)) :
    LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hU ↦ ?_
  obtain ⟨W, hWnhds, hWconn, hWU⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp h (inner x) (fst ⁻¹' U)
      (continuous_fst.continuousAt.preimage_mem_nhds hU)
  refine ⟨fst '' W, ?_, hWconn.image fst continuous_fst.continuousOn, image_subset_iff.mpr hWU⟩
  exact Filter.mem_of_superset (continuous_inner.continuousAt.preimage_mem_nhds hWnhds)
    fun z hz ↦ ⟨inner z, hz, rfl⟩

/-- Local path connectedness passes from the duplicate to the base space. -/
theorem locallyPathConnectedSpace_of_duplicate
    (h : LocallyPathConnectedSpace (AlexandroffDuplicate X)) :
    LocallyPathConnectedSpace X := by
  refine ⟨fun x ↦ ?_⟩
  rw [Filter.hasBasis_self]
  intro U hU
  obtain ⟨W, hWnhds, hWpc, hWU⟩ :=
    (Filter.hasBasis_self.mp (h.path_connected_basis (inner x))) (fst ⁻¹' U)
      (continuous_fst.continuousAt.preimage_mem_nhds hU)
  refine ⟨fst '' W, ?_, hWpc.image continuous_fst, image_subset_iff.mpr hWU⟩
  exact Filter.mem_of_superset (continuous_inner.continuousAt.preimage_mem_nhds hWnhds)
    fun z hz ↦ ⟨inner z, hz, rfl⟩

/-- Local arc connectedness passes from the duplicate to the base space. -/
theorem locallyInjectivelyPathConnectedSpace_of_duplicate
    (h : LocallyInjectivelyPathConnectedSpace (AlexandroffDuplicate X)) :
    LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hU hxU ↦ ?_⟩
  obtain ⟨W, hW, hxW, hWU, hWarc⟩ :=
    h.exists_open (inner x) (fst ⁻¹' U) (isOpen_fst_preimage hU) hxU
  let : InjectivelyPathConnectedSpace W := hWarc
  let : Nonempty W := ⟨⟨inner x, hxW⟩⟩
  have hWpc : IsPreconnected W :=
    (isPathConnected_iff_pathConnectedSpace.mpr
      PathPreconnectedSpace.pathConnectedSpace).isConnected.isPreconnected
  have hsub : W ⊆ range inner := subset_range_inner_of_isPreconnected hWpc hxW
  refine ⟨inner ⁻¹' W, hW.preimage continuous_inner, hxW, fun y hy ↦ hWU hy, ?_⟩
  have hinv_mem : ∀ p : W, fst p.val ∈ inner ⁻¹' W := fun p ↦ by
    obtain ⟨z, hz⟩ := hsub p.property
    have hp : p.val = inner z := hz.symm
    simpa only [hp, fst_inner, mem_preimage] using p.property
  let e : (inner ⁻¹' W : Set X) ≃ₜ W :=
    { toFun := fun y ↦ ⟨inner y.val, y.property⟩
      invFun := fun p ↦ ⟨fst p.val, hinv_mem p⟩
      left_inv := fun y ↦ by ext; rfl
      right_inv := fun p ↦ by
        ext
        obtain ⟨z, hz⟩ := hsub p.property
        have hp : p.val = inner z := hz.symm
        simp only [hp, fst_inner]
      continuous_toFun := (continuous_inner.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_fst.comp continuous_subtypeVal).subtype_mk hinv_mem }
  exact (Homeomorph.injectivelyPathConnectedSpace_iff e).mpr hWarc

/-! ### Countable tightness (iff) -/

/-- Countable tightness passes in both directions for the Alexandroff duplicate. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (AlexandroffDuplicate X) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : inner x ∈ closure (inner '' A) :=
      image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hx)
    obtain ⟨C, hCA, hCc, hxC⟩ := h.out (inner '' A) (inner x) hx'
    refine ⟨inner ⁻¹' C, fun y hy ↦ ?_, hCc.preimage innerEmbedding.injective, ?_⟩
    · obtain ⟨z, hzA, hzy⟩ := hCA hy
      exact (inner_inj.mp hzy) ▸ hzA
    · have h1 : fst (inner x) ∈ fst '' closure C := mem_image_of_mem fst hxC
      have h2 : fst '' closure C ⊆ closure (fst '' C) :=
        image_closure_subset_closure_image continuous_fst
      have h3 : fst '' C ⊆ inner ⁻¹' C := by
        rintro _ ⟨p, hpC, rfl⟩
        obtain ⟨z, _, rfl⟩ := hCA hpC
        simpa only [fst_inner, mem_preimage] using hpC
      exact closure_mono h3 (h2 h1)
  · intro h
    classical
    refine ⟨fun S p hp ↦ ?_⟩
    induction p using induction with
    | outer x =>
      have hxS : outer x ∈ S := by
        rw [mem_closure_iff] at hp
        obtain ⟨q, hq1, hq2⟩ := hp {outer x} (isOpen_singleton_outer x) rfl
        exact (mem_singleton_iff.mp hq1) ▸ hq2
      exact ⟨{outer x}, singleton_subset_iff.mpr hxS, countable_singleton _,
        subset_closure (mem_singleton _)⟩
    | inner x =>
      by_cases hxi : x ∈ closure (inner ⁻¹' S)
      · obtain ⟨C, hCS, hCc, hxC⟩ := h.out (inner ⁻¹' S) x hxi
        refine ⟨inner '' C, image_subset_iff.mpr hCS, hCc.image _, ?_⟩
        exact image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hxC)
      · obtain ⟨U₀, hU₀, hxU₀, hU₀disj⟩ :
            ∃ U₀ : Set X, IsOpen U₀ ∧ x ∈ U₀ ∧ Disjoint U₀ (inner ⁻¹' S) := by
          rw [mem_closure_iff] at hxi
          push Not at hxi
          obtain ⟨U₀, hU₀, hxU₀, hempty⟩ := hxi
          exact ⟨U₀, hU₀, hxU₀, disjoint_iff_inter_eq_empty.mpr hempty⟩
        let B : Set X := outer ⁻¹' S
        have hB : ∀ F : Set X, F.Finite → x ∈ closure (B \ F) := by
          intro F hF
          rw [mem_closure_iff]
          intro U hU hxU
          have hblk : IsOpen (block (U ∩ U₀) F) := isOpen_block (hU.inter hU₀) hF
          have hmem : inner x ∈ block (U ∩ U₀) F := ⟨⟨hxU, hxU₀⟩, by simp⟩
          obtain ⟨q, hqblk, hqS⟩ := mem_closure_iff.mp hp _ hblk hmem
          induction q using induction with
          | inner y =>
            exact (Set.disjoint_left.mp hU₀disj hqblk.1.2 hqS).elim
          | outer y =>
            refine ⟨y, hqblk.1.1, hqS, fun hyF ↦ hqblk.2 ⟨y, hyF, rfl⟩⟩
        have hD : ∀ F : Set X, F.Finite → ∃ D ⊆ B \ F, D.Countable ∧ x ∈ closure D :=
          fun F hF ↦ h.out (B \ F) x (hB F hF)
        choose! D hDB hDc hxD using hD
        let step : Set X → Set X := fun A ↦
          A ∪ ⋃ F ∈ {F : Set X | F ⊆ A ∧ F.Finite}, D F
        let seq : ℕ → Set X := fun n ↦ step^[n] ∅
        have hseq_sub : ∀ n, seq n ⊆ B := by
          intro n
          induction n with
          | zero => exact empty_subset B
          | succ n ih =>
            rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
            refine union_subset ih (iUnion₂_subset fun F hF ↦ ?_)
            exact (hDB F hF.2).trans sdiff_subset
        have hseq_cnt : ∀ n, (seq n).Countable := by
          intro n
          induction n with
          | zero => exact countable_empty
          | succ n ih =>
            rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
            refine ih.union ?_
            have hfin_cnt : {F : Set X | F ⊆ seq n ∧ F.Finite}.Countable := by
              have hsub : {F : Set X | F ⊆ seq n ∧ F.Finite} ⊆
                  (fun s : Finset (seq n) ↦ (Subtype.val '' (s : Set (seq n)))) '' univ := by
                intro F ⟨hFA, hFf⟩
                refine ⟨hFf.toFinset.attach.map
                  ⟨fun a ↦ ⟨a.val, hFA (hFf.mem_toFinset.mp a.property)⟩,
                    fun a b hab ↦ Subtype.ext (Subtype.mk.inj hab)⟩,
                  mem_univ _, ?_⟩
                ext y
                simp only [mem_image, Finset.mem_coe, Finset.mem_map, Finset.mem_attach,
                  true_and, Subtype.exists]
                constructor
                · rintro ⟨w, _, ⟨z, hz, hze⟩, rfl⟩
                  have hzw : z = w := Subtype.mk.inj hze
                  exact hzw ▸ hFf.mem_toFinset.mp hz
                · intro hy
                  exact ⟨y, hFA hy, ⟨y, hFf.mem_toFinset.mpr hy, rfl⟩, rfl⟩
              let : Countable (seq n) := ih.to_subtype
              exact (countable_univ.image _).mono hsub
            exact hfin_cnt.biUnion fun F hF ↦ hDc F hF.2
        have hseq_mono : Monotone seq := monotone_nat_of_le_succ fun n ↦ by
          rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
          exact subset_union_left
        let C : Set X := ⋃ n, seq n
        have hCB : C ⊆ B := iUnion_subset hseq_sub
        have hCc : C.Countable := countable_iUnion hseq_cnt
        refine ⟨outer '' C, image_subset_iff.mpr hCB, hCc.image _, ?_⟩
        rw [mem_closure_iff]
        intro W hW hxW
        obtain ⟨U, F, hU, hxU, hF, hblkW⟩ := exists_block hW hxW
        let F' : Set X := F ∩ C
        have hF'fin : F'.Finite := hF.subset inter_subset_left
        have hF'ex : ∃ n, F' ⊆ seq n := by
          have hmem : ∀ y ∈ F', ∃ n, y ∈ seq n := fun y hy ↦ mem_iUnion.mp hy.2
          choose idx hidx using hmem
          refine ⟨hF'fin.toFinset.sup (fun y ↦ if hy : y ∈ F' then idx y hy else 0),
            fun y hy ↦ hseq_mono ?_ (hidx y hy)⟩
          have hle := Finset.le_sup (f := fun y ↦ if hy : y ∈ F' then idx y hy else 0)
            (hF'fin.mem_toFinset.mpr hy)
          simpa only [ge_iff_le, hy, ↓reduceDIte] using hle
        obtain ⟨n, hF'n⟩ := hF'ex
        have hDF'sub : D F' ⊆ C := by
          refine Subset.trans ?_ (subset_iUnion seq (n + 1))
          rw [show seq (n + 1) = step (seq n) from Function.iterate_succ_apply' step n ∅]
          exact subset_union_of_subset_right
            (subset_biUnion_of_mem (show F' ∈ {G : Set X | G ⊆ seq n ∧ G.Finite} from
              ⟨hF'n, hF'fin⟩)) _
        obtain ⟨y, hyU, hyD⟩ := mem_closure_iff.mp (hxD F' hF'fin) U hU hxU
        have hyC : y ∈ C := hDF'sub hyD
        have hyNotF : y ∉ F := fun hyF ↦ (hDB F' hF'fin hyD).2 ⟨hyF, hyC⟩
        refine ⟨outer y, hblkW ⟨hyU, fun h ↦ ?_⟩, mem_image_of_mem outer hyC⟩
        obtain ⟨z, hzF, hzy⟩ := h
        exact hyNotF (outer_inj.mp hzy ▸ hzF)

/-! ### Functionally Hausdorff (iff) -/

/-- Functional Hausdorffness passes in both directions for the Alexandroff duplicate. -/
theorem functionallyHausdorffSpace_iff :
    FunctionallyHausdorffSpace (AlexandroffDuplicate X) ↔ FunctionallyHausdorffSpace X := by
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨f, hf0, hf1⟩ := h.exists_continuousMap (inner x) (inner y) (mt inner_inj.mp hxy)
    exact ⟨f.comp ⟨inner, continuous_inner⟩, hf0, hf1⟩
  · intro h
    classical
    refine ⟨fun p q hpq ↦ ?_⟩
    induction p using induction with
    | outer x =>
      let f : AlexandroffDuplicate X → unitInterval :=
        fun r ↦ if r = outer x then 0 else 1
      have hf : Continuous f := by
        refine continuous_iff_isClosed.mpr fun s _ ↦ ?_
        by_cases h0 : (0 : unitInterval) ∈ s <;> by_cases h1 : (1 : unitInterval) ∈ s
        · convert isClosed_univ
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
        · convert (isClopen_singleton_outer x).1
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
        · convert (isClopen_singleton_outer x).2.isClosed_compl
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
        · convert isClosed_empty
          ext r; by_cases hr : r = outer x <;> simp [f, hr, h0, h1]
      exact ⟨⟨f, hf⟩, by simp [f], by simp [f, hpq.symm]⟩
    | inner x =>
      induction q using induction with
      | outer y =>
        let f : AlexandroffDuplicate X → unitInterval :=
          fun r ↦ if r = outer y then 1 else 0
        have hf : Continuous f := by
          refine continuous_iff_isClosed.mpr fun s _ ↦ ?_
          by_cases h0 : (0 : unitInterval) ∈ s <;> by_cases h1 : (1 : unitInterval) ∈ s
          · convert isClosed_univ
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
          · convert (isClopen_singleton_outer y).2.isClosed_compl
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
          · convert (isClopen_singleton_outer y).1
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
          · convert isClosed_empty
            ext r; by_cases hr : r = outer y <;> simp [f, hr, h0, h1]
        exact ⟨⟨f, hf⟩, by simp [f, hpq], by simp [f]⟩
      | inner y =>
        obtain ⟨f, hf0, hf1⟩ := h.exists_continuousMap x y (mt inner_inj.mpr hpq)
        exact ⟨f.comp ⟨fst, continuous_fst⟩, hf0, hf1⟩

/-! ### Countable dispersion set (iff) -/

/-- Having a countable dispersion set passes in both directions for the Alexandroff duplicate. -/
theorem hasCountableDispersionSet_iff :
    HasCountableDispersionSet (AlexandroffDuplicate X) ↔ HasCountableDispersionSet X := by
  constructor
  · intro h
    obtain ⟨S, hSc, hSt⟩ := h.exists_set
    refine ⟨inner ⁻¹' S, hSc.preimage innerEmbedding.injective, ?_⟩
    intro C hC hCconn
    have himg : inner '' C ⊆ Sᶜ := by
      rintro _ ⟨x, hx, rfl⟩
      exact hC hx
    have hsub : (inner '' C).Subsingleton :=
      hSt (inner '' C) himg (hCconn.image inner continuous_inner.continuousOn)
    intro x hx y hy
    exact innerEmbedding.injective (hsub (mem_image_of_mem inner hx) (mem_image_of_mem inner hy))
  · intro h
    obtain ⟨D, hDc, hDt⟩ := h.exists_set
    refine ⟨inner '' D, hDc.image _, ?_⟩
    intro C hC hCconn
    by_cases hne : C.Nonempty
    · obtain ⟨p, hp⟩ := hne
      induction p using induction with
      | outer x =>
        exact subsingleton_singleton.anti
          (hCconn.subset_isClopen (isClopen_singleton_outer x) ⟨outer x, hp, rfl⟩)
      | inner x =>
        have hsub : C ⊆ range inner := subset_range_inner_of_isPreconnected hCconn hp
        have hfsub : fst '' C ⊆ Dᶜ := by
          rintro _ ⟨q, hqC, rfl⟩ hqD
          obtain ⟨z, rfl⟩ := hsub hqC
          exact hC hqC ⟨z, hqD, rfl⟩
        have hfsing : (fst '' C).Subsingleton :=
          hDt (fst '' C) hfsub (hCconn.image fst continuous_fst.continuousOn)
        intro a ha b hb
        obtain ⟨y, rfl⟩ := hsub ha
        obtain ⟨z, rfl⟩ := hsub hb
        exact congrArg inner (hfsing (mem_image_of_mem fst ha) (mem_image_of_mem fst hb))
    · rw [not_nonempty_iff_eq_empty.mp hne]
      exact subsingleton_empty

/-! ### KC square (iff) -/

/-- Having a KC square passes in both directions for the Alexandroff duplicate. -/
theorem kcSquare_iff :
    KCSquare (AlexandroffDuplicate X) ↔ KCSquare X := by
  constructor
  · intro h
    rw [TopologyByExample.kcSquare_iff] at h ⊢
    intro K hK
    have ⟨hcl, ht2⟩ := h (inner '' K) (hK.image continuous_inner)
    refine ⟨?_, ?_⟩
    · simpa only [preimage_image_eq _ innerEmbedding.injective] using hcl.preimage continuous_inner
    · let f : K → (inner '' K : Set (AlexandroffDuplicate X)) :=
        fun x ↦ ⟨inner x.val, mem_image_of_mem inner x.property⟩
      have hf : Continuous f := (continuous_inner.comp continuous_subtypeVal).subtype_mk _
      have hinj : Function.Injective f := fun a b hab ↦
        Subtype.ext (inner_inj.mp (congrArg Subtype.val hab))
      exact T2Space.of_injective_continuous hinj hf
  · intro h
    have hKC : KCSpace (AlexandroffDuplicate X) :=
      kcSpace_iff.mpr (kcSpace_of_kcSquare (X := X))
    rw [TopologyByExample.kcSquare_iff] at h ⊢
    intro K hK
    refine ⟨hKC.isClosed_of_isCompact K hK, ?_⟩
    have hbaseT2 : T2Space (fst '' K : Set X) := (h (fst '' K) (hK.image continuous_fst)).2
    refine ⟨fun a b hab ↦ ?_⟩
    rcases a with ⟨p, hp⟩
    rcases b with ⟨q, hq⟩
    have hpq : p ≠ q := fun heq ↦ hab (Subtype.ext heq)
    induction p using induction with
    | outer x =>
      refine ⟨Subtype.val ⁻¹' {outer x}, Subtype.val ⁻¹' {outer x}ᶜ,
        (isOpen_singleton_outer x).preimage continuous_subtypeVal,
        (isOpen_compl_singleton_outer x).preimage continuous_subtypeVal,
        rfl, hpq.symm, disjoint_compl_right.preimage _⟩
    | inner x =>
      induction q using induction with
      | outer y =>
        refine ⟨Subtype.val ⁻¹' {outer y}ᶜ, Subtype.val ⁻¹' {outer y},
          (isOpen_compl_singleton_outer y).preimage continuous_subtypeVal,
          (isOpen_singleton_outer y).preimage continuous_subtypeVal,
          hpq, rfl, disjoint_compl_left.preimage _⟩
      | inner y =>
        have hxy : (⟨x, ⟨inner x, hp, rfl⟩⟩ : (fst '' K : Set X)) ≠
            ⟨y, ⟨inner y, hq, rfl⟩⟩ := fun heq ↦ hpq (congrArg inner (congrArg Subtype.val heq))
        obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
        let g : K → (fst '' K : Set X) := fun r ↦ ⟨fst r.val, mem_image_of_mem fst r.property⟩
        have hg : Continuous g := (continuous_fst.comp continuous_subtypeVal).subtype_mk _
        exact ⟨g ⁻¹' U, g ⁻¹' V, hU.preimage hg, hV.preimage hg, hxU, hyV, hUV.preimage g⟩

/-! ### Semiregularity (preservation) -/

/-- Semiregularity passes from the base space to its Alexandroff duplicate. -/
theorem semiregularSpace_of_base (h : SemiregularSpace X) :
    SemiregularSpace (AlexandroffDuplicate X) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro W hW
    rw [← hW]
    exact isOpen_interior
  · intro p W hp hW
    induction p using induction with
    | outer x =>
      refine ⟨{outer x}, ?_, rfl, singleton_subset_iff.mpr hp⟩
      change interior (closure ({outer x} : Set (AlexandroffDuplicate X))) = {outer x}
      rw [(isClopen_singleton_outer x).1.closure_eq, (isClopen_singleton_outer x).2.interior_eq]
    | inner x =>
      obtain ⟨U, F, hU, hxU, hF, hblk⟩ := exists_block hW hp
      obtain ⟨V, hVreg, hxV, hVU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxU hU
      have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
      refine ⟨block V F, ?_, ⟨hxV, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hVU) subset_rfl).trans hblk⟩
      refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_block hVo hF))
      intro q hq
      induction q using induction with
      | outer y =>
        have hcl : outer y ∈ closure (block V F) := interior_subset hq
        obtain ⟨r, hr1, hr2⟩ := mem_closure_iff.mp hcl {outer y} (isOpen_singleton_outer y) rfl
        exact (mem_singleton_iff.mp hr1) ▸ hr2
      | inner y =>
        have hO : IsOpen (inner ⁻¹' interior (closure (block V F))) :=
          isOpen_interior.preimage continuous_inner
        have hOsub : inner ⁻¹' interior (closure (block V F)) ⊆ closure V := by
          intro z hz
          have hcl : inner z ∈ closure (block V F) := interior_subset hz
          have h1 : fst (inner z) ∈ fst '' closure (block V F) := mem_image_of_mem fst hcl
          have h2 : fst '' closure (block V F) ⊆ closure (fst '' block V F) :=
            image_closure_subset_closure_image continuous_fst
          have h3 : fst '' block V F ⊆ V := by
            rintro _ ⟨r, hr, rfl⟩
            exact hr.1
          exact closure_mono h3 (h2 h1)
        have hyV : y ∈ V := by
          rw [← hVreg]
          exact interior_maximal hOsub hO hq
        exact ⟨hyV, by simp⟩

/-! ### Total disconnectedness and total path disconnectedness (iff) -/

/-- Total disconnectedness passes in both directions for the Alexandroff duplicate. -/
theorem totallyDisconnectedSpace_iff :
    TotallyDisconnectedSpace (AlexandroffDuplicate X) ↔ TotallyDisconnectedSpace X := by
  constructor
  · intro h
    refine ⟨fun C _ hC ↦ ?_⟩
    have hsub : (inner '' C).Subsingleton :=
      h.isTotallyDisconnected_univ _ (subset_univ _) (hC.image inner continuous_inner.continuousOn)
    intro x hx y hy
    exact innerEmbedding.injective (hsub (mem_image_of_mem inner hx) (mem_image_of_mem inner hy))
  · intro h
    refine ⟨fun C _ hC ↦ ?_⟩
    by_cases hne : C.Nonempty
    · obtain ⟨p, hp⟩ := hne
      induction p using induction with
      | outer x =>
        exact subsingleton_singleton.anti
          (hC.subset_isClopen (isClopen_singleton_outer x) ⟨outer x, hp, rfl⟩)
      | inner x =>
        have hsub : C ⊆ range inner := subset_range_inner_of_isPreconnected hC hp
        have hfsing : (fst '' C).Subsingleton :=
          h.isTotallyDisconnected_univ _ (subset_univ _) (hC.image fst continuous_fst.continuousOn)
        intro a ha b hb
        obtain ⟨y, rfl⟩ := hsub ha
        obtain ⟨z, rfl⟩ := hsub hb
        exact congrArg inner (hfsing (mem_image_of_mem fst ha) (mem_image_of_mem fst hb))
    · rw [not_nonempty_iff_eq_empty.mp hne]
      exact subsingleton_empty

/-- Total path disconnectedness passes in both directions for the Alexandroff duplicate. -/
theorem totallyPathDisconnectedSpace_iff :
    TotallyPathDisconnectedSpace (AlexandroffDuplicate X) ↔ TotallyPathDisconnectedSpace X := by
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    exact inner_inj.mp (h.eq_of_joined (inner x) (inner y) (hxy.map continuous_inner))
  · intro h
    refine ⟨fun p q hpq ↦ ?_⟩
    obtain ⟨γ⟩ := hpq
    have hC : IsPreconnected (range γ) := by
      simpa only [image_univ] using isPreconnected_univ.image γ γ.continuous.continuousOn
    induction p using induction with
    | outer x =>
      have hsub : range γ ⊆ {outer x} :=
        hC.subset_isClopen (isClopen_singleton_outer x) ⟨outer x, ⟨0, γ.source⟩, rfl⟩
      exact (hsub ⟨1, γ.target⟩).symm
    | inner x =>
      have hsub : range γ ⊆ range inner :=
        subset_range_inner_of_isPreconnected hC ⟨0, γ.source⟩
      obtain ⟨y, hy⟩ := hsub ⟨1, γ.target⟩
      have hq : q = inner y := hy.symm
      subst hq
      have hxy : Joined x y := ⟨γ.map continuous_fst⟩
      exact congrArg inner (h.eq_of_joined x y hxy)

/-! ### Ultraconnectedness (anti-transfer) -/

/-- No Alexandroff duplicate of a nonempty space is ultraconnected. -/
theorem not_ultraconnectedSpace [Nonempty X] :
    ¬ UltraconnectedSpace (AlexandroffDuplicate X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨p, hp1, hp2⟩ := h.closure_inter_closure_nonempty (inner x) (outer x)
  have hout : closure ({outer x} : Set (AlexandroffDuplicate X)) = {outer x} :=
    (isClopen_singleton_outer x).1.closure_eq
  rw [hout, mem_singleton_iff] at hp2
  subst hp2
  have hcl : closure ({inner x} : Set (AlexandroffDuplicate X)) ⊆ {outer x}ᶜ :=
    closure_minimal (singleton_subset_iff.mpr (inner_ne_outer x x))
      (isClopen_singleton_outer x).2.isClosed_compl
  exact hcl hp1 rfl

/-! ### Urysohn (`T25Space`) and zero-dimensionality (iff) -/

/-- Being Urysohn (`T25Space`) passes in both directions for the Alexandroff duplicate. -/
theorem t25Space_iff :
    T25Space (AlexandroffDuplicate X) ↔ T25Space X := by
  constructor
  · intro h
    refine ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨U, hU, V, hV, hUV⟩ := exists_nhds_disjoint_closure (mt inner_inj.mp hxy)
    rw [(𝓝 x).basis_sets.lift'_closure.disjoint_iff (𝓝 y).basis_sets.lift'_closure]
    refine ⟨inner ⁻¹' U, continuous_inner.continuousAt.preimage_mem_nhds hU,
      inner ⁻¹' V, continuous_inner.continuousAt.preimage_mem_nhds hV, ?_⟩
    rw [Set.disjoint_left]
    intro z hzU hzV
    have h1 : inner z ∈ closure U :=
      (closure_mono (image_preimage_subset inner U))
        (image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hzU))
    have h2 : inner z ∈ closure V :=
      (closure_mono (image_preimage_subset inner V))
        (image_closure_subset_closure_image continuous_inner (mem_image_of_mem inner hzV))
    exact Set.disjoint_left.mp hUV h1 h2
  · intro h
    refine ⟨fun p q hpq ↦ ?_⟩
    rw [(𝓝 p).basis_sets.lift'_closure.disjoint_iff (𝓝 q).basis_sets.lift'_closure]
    induction p using induction with
    | outer x =>
      refine ⟨{outer x}, (isOpen_singleton_outer x).mem_nhds rfl,
        {outer x}ᶜ, (isOpen_compl_singleton_outer x).mem_nhds hpq.symm, ?_⟩
      simp only [id_eq]
      rw [(isClopen_singleton_outer x).1.closure_eq,
        (isClopen_singleton_outer x).2.isClosed_compl.closure_eq]
      exact disjoint_compl_right
    | inner x =>
      induction q using induction with
      | outer y =>
        refine ⟨{outer y}ᶜ, (isOpen_compl_singleton_outer y).mem_nhds hpq,
          {outer y}, (isOpen_singleton_outer y).mem_nhds rfl, ?_⟩
        simp only [id_eq]
        rw [(isClopen_singleton_outer y).2.isClosed_compl.closure_eq,
          (isClopen_singleton_outer y).1.closure_eq]
        exact disjoint_compl_left
      | inner y =>
        obtain ⟨U, hU, V, hV, hUV⟩ := exists_nhds_disjoint_closure (mt inner_inj.mpr hpq)
        refine ⟨fst ⁻¹' U, continuous_fst.continuousAt.preimage_mem_nhds hU,
          fst ⁻¹' V, continuous_fst.continuousAt.preimage_mem_nhds hV, ?_⟩
        exact (hUV.preimage fst).mono (continuous_fst.closure_preimage_subset U)
          (continuous_fst.closure_preimage_subset V)

/-- Zero-dimensionality passes in both directions for the Alexandroff duplicate. -/
theorem zeroDimensionalSpace_iff :
    ZeroDimensionalSpace (AlexandroffDuplicate X) ↔ ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen,
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  constructor
  · intro h
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hcl ↦ hcl.2) fun x U hxU hU ↦ ?_
    obtain ⟨W, hWcl, hxW, hWU⟩ :=
      h.exists_subset_of_mem_open (show inner x ∈ fst ⁻¹' U from hxU) (isOpen_fst_preimage hU)
    exact ⟨inner ⁻¹' W, hWcl.preimage continuous_inner, hxW, fun y hy ↦ hWU hy⟩
  · intro h
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hcl ↦ hcl.2) fun p W hp hW ↦ ?_
    induction p using induction with
    | outer x =>
      exact ⟨{outer x}, isClopen_singleton_outer x, rfl, singleton_subset_iff.mpr hp⟩
    | inner x =>
      obtain ⟨U, F, hU, hxU, hF, hblk⟩ := exists_block hW hp
      obtain ⟨V, hVcl, hxV, hVU⟩ := h.exists_subset_of_mem_open hxU hU
      have hopenF : IsOpen (outer '' F) := by
        rw [← biUnion_of_singleton (outer '' F)]
        exact isOpen_biUnion fun _ ⟨y, _, hy⟩ ↦ hy ▸ isOpen_singleton_outer y
      have hcl : IsClopen (block V F) :=
        ⟨(hVcl.1.preimage continuous_fst).sdiff hopenF, isOpen_block hVcl.2 hF⟩
      exact ⟨block V F, hcl, ⟨hxV, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hVU) subset_rfl).trans hblk⟩

/-! ### Counterexamples for non-transferring directions -/

/-- The Alexandroff duplicate of the cofinite topology on `ℕ` is not extremally disconnected. -/
theorem not_extremallyDisconnected_cofiniteNat :
    ¬ ExtremallyDisconnected (AlexandroffDuplicate (CofiniteTopology ℕ)) := by
  intro h
  let E : Set (CofiniteTopology ℕ) := {n | Even (CofiniteTopology.of.symm n)}
  let U : Set (AlexandroffDuplicate (CofiniteTopology ℕ)) := outer '' E
  have hUo : IsOpen U := by
    rw [← biUnion_of_singleton U]
    exact isOpen_biUnion fun _ ⟨n, _, hn⟩ ↦ hn ▸ isOpen_singleton_outer n
  have hcl_open : IsOpen (closure U) := h.open_closure U hUo
  have h0cl : inner (CofiniteTopology.of 0) ∈ closure U := by
    rw [mem_closure_iff]
    intro W hW h0W
    obtain ⟨V, F, hVo, h0V, hF, hblk⟩ := exists_block hW h0W
    have hVfin : Vᶜ.Finite := (CofiniteTopology.isOpen_iff.mp hVo) ⟨_, h0V⟩
    have hEvInf : E.Infinite :=
      Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ CofiniteTopology.of (2 * k))
        (fun a b hab ↦ by
          have := congrArg CofiniteTopology.of.symm hab
          simp only [Equiv.symm_apply_apply] at this
          omega)
        (fun k ↦ ⟨k, by simp [two_mul]⟩)
    obtain ⟨n, hnE, hnNot⟩ := (hEvInf.sdiff (hVfin.union hF)).nonempty
    have hnV : n ∈ V := by_contra fun hnv ↦ hnNot (Or.inl hnv)
    have hnF : n ∉ F := fun hnf ↦ hnNot (Or.inr hnf)
    exact ⟨outer n, hblk ⟨hnV, fun ⟨m, hmF, hmn⟩ ↦ hnF (outer_inj.mp hmn ▸ hmF)⟩,
      mem_image_of_mem outer hnE⟩
  obtain ⟨V, F, hVo, h0V, hF, hblk⟩ := exists_block hcl_open h0cl
  have hVfin : Vᶜ.Finite := (CofiniteTopology.isOpen_iff.mp hVo) ⟨_, h0V⟩
  have hOddInf : Eᶜ.Infinite :=
    Set.infinite_of_injective_forall_mem (f := fun k : ℕ ↦ CofiniteTopology.of (2 * k + 1))
      (fun a b hab ↦ by
        have := congrArg CofiniteTopology.of.symm hab
        simp only [Equiv.symm_apply_apply] at this
        omega)
      (fun k ⟨m, hm⟩ ↦ by
        have : 2 * k + 1 = m + m := by simpa only [Equiv.symm_apply_apply] using hm
        omega)
  obtain ⟨n, hnOdd, hnNot⟩ := (hOddInf.sdiff (hVfin.union hF)).nonempty
  have hnV : n ∈ V := by_contra fun hnv ↦ hnNot (Or.inl hnv)
  have hnF : n ∉ F := fun hnf ↦ hnNot (Or.inr hnf)
  have hmem : outer n ∈ closure U :=
    hblk ⟨hnV, fun ⟨m, hmF, hmn⟩ ↦ hnF (outer_inj.mp hmn ▸ hmF)⟩
  obtain ⟨r, hr1, hr2⟩ := mem_closure_iff.mp hmem {outer n} (isOpen_singleton_outer n) rfl
  rw [mem_singleton_iff.mp hr1] at hr2
  obtain ⟨m, hmE, hmn⟩ := hr2
  exact hnOdd (outer_inj.mp hmn ▸ hmE)

/-- The Alexandroff duplicate of the indiscrete real line is not first countable. -/
theorem not_firstCountableTopology_indiscreteReal :
    ¬ FirstCountableTopology (AlexandroffDuplicate (WithTopology ℝ ⊤)) := by
  intro h
  let x₀ : WithTopology ℝ ⊤ := (WithTopology.equiv ℝ ⊤).symm (0 : ℝ)
  let : (𝓝 (inner x₀)).IsCountablyGenerated := h.nhds_generated_countable (inner x₀)
  obtain ⟨b, hb⟩ := Filter.exists_antitone_basis (𝓝 (inner x₀))
  have hF : ∀ n, ∃ F : Set (WithTopology ℝ ⊤), F.Finite ∧ block univ F ⊆ b n := by
    intro n
    obtain ⟨W, hWb, hWo, h0W⟩ := mem_nhds_iff.mp (hb.mem_iff.mpr ⟨n, Subset.rfl⟩)
    obtain ⟨U, F, hUo, h0U, hF, hblk⟩ := exists_block hWo h0W
    have hUuniv : U = univ := by
      have hUo' : @IsOpen ℝ ⊤ ((WithTopology.equiv ℝ ⊤).symm ⁻¹' U) :=
        (WithTopology.isOpen_iff (t := ⊤)).mp hUo
      rcases (TopologicalSpace.isOpen_top_iff _).mp hUo' with hE | hU
      · have : (0 : ℝ) ∈ (WithTopology.equiv ℝ ⊤).symm ⁻¹' U := h0U
        rw [hE] at this
        exact this.elim
      · ext z
        simp only [mem_univ, iff_true]
        have : WithTopology.equiv ℝ ⊤ z ∈ (WithTopology.equiv ℝ ⊤).symm ⁻¹' U :=
          hU ▸ mem_univ _
        exact (Equiv.symm_apply_apply (WithTopology.equiv ℝ ⊤) z) ▸ this
    exact ⟨F, hF, hUuniv ▸ hblk.trans hWb⟩
  choose F hFfin hFsub using hF
  have hcnt : (⋃ n, F n).Countable := countable_iUnion fun n ↦ (hFfin n).countable
  have hunc : ¬ (univ : Set (WithTopology ℝ ⊤)).Countable := by
    intro hc
    have hct : Countable (WithTopology ℝ ⊤) := countable_univ_iff.mp hc
    exact Cardinal.not_countable_real
      (countable_univ_iff.mpr (WithTopology.equiv ℝ ⊤).symm.injective.countable)
  obtain ⟨y, _, hy⟩ := Set.not_subset.mp fun hsub ↦ hunc (hcnt.mono hsub)
  have hnhd : ({outer y}ᶜ : Set (AlexandroffDuplicate (WithTopology ℝ ⊤))) ∈ 𝓝 (inner x₀) :=
    (isOpen_compl_singleton_outer y).mem_nhds (inner_ne_outer _ _)
  obtain ⟨n, hn⟩ := hb.mem_iff.mp hnhd
  have hout : outer y ∈ block univ (F n) :=
    ⟨trivial, fun ⟨z, hzF, hzy⟩ ↦ hy (mem_iUnion.mpr ⟨n, outer_inj.mp hzy ▸ hzF⟩)⟩
  exact hn (hFsub n hout) rfl

private theorem isRegularOpen_block_of_infinite_diff {B F : Set X} (hBo : IsOpen B) (hF : F.Finite)
    (hinf : ∀ y ∉ B, ∀ O : Set X, IsOpen O → y ∈ O → (O \ B).Infinite) :
    interior (closure (block B F)) = block B F := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_block hBo hF))
  intro p hp
  induction p using induction with
  | outer y =>
    obtain ⟨r, hr1, hr2⟩ :=
      mem_closure_iff.mp (interior_subset hp) {outer y} (isOpen_singleton_outer y) rfl
    exact (mem_singleton_iff.mp hr1) ▸ hr2
  | inner y =>
    by_contra hy
    have hyB : y ∉ B := fun hyB ↦ hy ⟨hyB, by simp⟩
    obtain ⟨O, G, hOo, hyO, hG, hblk⟩ := exists_block isOpen_interior hp
    obtain ⟨z, ⟨hzO, hzB⟩, hzG⟩ := ((hinf y hyB O hOo hyO).sdiff hG).nonempty
    have hcl : outer z ∈ closure (block B F) :=
      interior_subset (hblk ⟨hzO, fun ⟨w, hwG, hwz⟩ ↦ hzG (outer_inj.mp hwz ▸ hwG)⟩)
    obtain ⟨r, hr1, hr2⟩ := mem_closure_iff.mp hcl {outer z} (isOpen_singleton_outer z) rfl
    rw [mem_singleton_iff.mp hr1] at hr2
    exact hzB hr2.1

/-- The Alexandroff duplicate of the indiscrete irrational extension of `ℝ` is semiregular,
even though the base space is not. -/
theorem semiregularSpace_indiscreteIrrationalExtension :
    SemiregularSpace (AlexandroffDuplicate IndiscreteIrrationalExtension) := by
  let D : Set ℝ := {x : ℝ | Irrational x}
  have hDdense : Dense D := dense_irrational
  have hDcdense : Dense Dᶜ := by
    have : Dᶜ = range (Rat.cast : ℚ → ℝ) := by
      ext x
      simp only [Irrational, mem_range, not_exists, mem_compl_iff, mem_ofPred_eq, not_forall,
          Decidable.not_not, D]
    rw [this]
    exact Rat.denseRange_cast
  have hinf_dense : ∀ {S : Set ℝ}, Dense S → ∀ {a b : ℝ}, a < b → (S ∩ Ioo a b).Infinite := by
    intro S hS a b hab hfin
    have hopen : IsOpen (Ioo a b \ (S ∩ Ioo a b)) := isOpen_Ioo.sdiff hfin.isClosed
    have hne : (Ioo a b \ (S ∩ Ioo a b)).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
      exact (Set.Ioo_infinite hab) (hfin.subset hempty)
    obtain ⟨x, hx1, hx2⟩ := hS.inter_open_nonempty _ hopen hne
    exact hx1.2 ⟨hx2, hx1.1⟩
  have hpre_inf : ∀ {S : Set ℝ}, S.Infinite →
      (IndiscreteExtension.toReal ⁻¹' S : Set IndiscreteIrrationalExtension).Infinite :=
    fun hS ↦ hS.preimage (fun x _ ↦ IndiscreteExtension.toReal.surjective x)
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ by rw [← h]; exact isOpen_interior) ?_⟩
  intro p W hp hW
  induction p using induction with
  | outer x =>
    refine ⟨{outer x}, ?_, rfl, singleton_subset_iff.mpr hp⟩
    change interior (closure ({outer x} :
        Set (AlexandroffDuplicate IndiscreteIrrationalExtension))) = {outer x}
    rw [(isClopen_singleton_outer x).1.closure_eq, (isClopen_singleton_outer x).2.interior_eq]
  | inner x =>
    obtain ⟨U, F, hUo, hxU, hF, hblk⟩ := exists_block hW hp
    by_cases hxD : IndiscreteExtension.toReal x ∈ D
    · obtain ⟨V, hVnhd, hVU⟩ := IndiscreteExtension.exists_subset_of_mem_nhds (hUo.mem_nhds hxU)
      obtain ⟨a, b, hab_mem, hab_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hVnhd
      let B : Set IndiscreteIrrationalExtension :=
        IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo a b)
      have hBo : IsOpen B := IndiscreteExtension.isOpen_preimage_inter isOpen_Ioo
      have hBsub : B ⊆ U := fun z hz ↦ hVU ⟨hz.1, hab_sub hz.2⟩
      refine ⟨block B F, isRegularOpen_block_of_infinite_diff hBo hF ?_,
        ⟨⟨hxD, hab_mem⟩, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hBsub) subset_rfl).trans hblk⟩
      intro y hyB O hOo hyO
      by_cases hyIoo : IndiscreteExtension.toReal y ∈ Ioo a b
      · have hyNotD : IndiscreteExtension.toReal y ∉ D := fun h ↦ hyB ⟨h, hyIoo⟩
        have hnhd : O ∈ @nhds IndiscreteIrrationalExtension
            (induced IndiscreteExtension.toReal inferInstance) y := by
          have h1 : O ∈ 𝓝 y := hOo.mem_nhds hyO
          have h2 : 𝓝 y = @nhds IndiscreteIrrationalExtension
              (induced IndiscreteExtension.toReal inferInstance) y ⊓
              @nhds IndiscreteIrrationalExtension
                (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) y :=
            nhds_inf (t₁ := induced IndiscreteExtension.toReal inferInstance)
              (t₂ := generateFrom {IndiscreteExtension.toReal ⁻¹' D})
          have h3 : @nhds IndiscreteIrrationalExtension
              (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) y = ⊤ := by
            rw [nhds_generateFrom]
            refine iInf₂_eq_top.mpr fun s ⟨hys, hs⟩ ↦ ?_
            rw [mem_singleton_iff.mp hs] at hys
            exact (hyNotD hys).elim
          rw [h2, h3, inf_top_eq] at h1
          exact h1
        rw [nhds_induced] at hnhd
        obtain ⟨V', hV'nhd, hV'O⟩ := mem_comap.mp hnhd
        obtain ⟨c, d, hcd_mem, hcd_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV'nhd
        have hcd : c < d := lt_trans hcd_mem.1 hcd_mem.2
        have hsub : IndiscreteExtension.toReal ⁻¹' (Dᶜ ∩ Ioo c d) ⊆ O \ B := by
          intro z ⟨hzDc, hzIoo⟩
          exact ⟨hV'O (hcd_sub hzIoo), fun hzB ↦ hzDc hzB.1⟩
        exact (hpre_inf (hinf_dense hDcdense hcd)).mono hsub
      · obtain ⟨V', hV'nhd, hV'O⟩ :=
          IndiscreteExtension.exists_subset_of_mem_nhds (hOo.mem_nhds hyO)
        obtain ⟨c, d, hcd_mem, hcd_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV'nhd
        have hle : IndiscreteExtension.toReal y ≤ a ∨ b ≤ IndiscreteExtension.toReal y := by
          simp only [mem_Ioo, not_and_or, not_lt] at hyIoo
          exact hyIoo
        rcases hle with hya | hby
        · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo c (IndiscreteExtension.toReal y)) ⊆
              O \ B := by
            intro z ⟨hzD, hzIoo⟩
            exact ⟨hV'O ⟨hzD, hcd_sub ⟨hzIoo.1, lt_trans hzIoo.2 hcd_mem.2⟩⟩,
              fun hzB ↦ not_lt.mpr hya (lt_trans hzB.2.1 hzIoo.2)⟩
          exact (hpre_inf (hinf_dense hDdense hcd_mem.1)).mono hsub
        · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo (IndiscreteExtension.toReal y) d) ⊆
              O \ B := by
            intro z ⟨hzD, hzIoo⟩
            exact ⟨hV'O ⟨hzD, hcd_sub ⟨lt_trans hcd_mem.1 hzIoo.1, hzIoo.2⟩⟩,
              fun hzB ↦ not_lt.mpr hby (lt_trans hzIoo.1 hzB.2.2)⟩
          exact (hpre_inf (hinf_dense hDdense hcd_mem.2)).mono hsub
    · have hnhd : U ∈ @nhds IndiscreteIrrationalExtension
          (induced IndiscreteExtension.toReal inferInstance) x := by
        have h1 : U ∈ 𝓝 x := hUo.mem_nhds hxU
        have h2 : 𝓝 x = @nhds IndiscreteIrrationalExtension
            (induced IndiscreteExtension.toReal inferInstance) x ⊓
            @nhds IndiscreteIrrationalExtension
              (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) x :=
          nhds_inf (t₁ := induced IndiscreteExtension.toReal inferInstance)
            (t₂ := generateFrom {IndiscreteExtension.toReal ⁻¹' D})
        have h3 : @nhds IndiscreteIrrationalExtension
            (generateFrom {IndiscreteExtension.toReal ⁻¹' D}) x = ⊤ := by
          rw [nhds_generateFrom]
          refine iInf₂_eq_top.mpr fun s ⟨hxs, hs⟩ ↦ ?_
          rw [mem_singleton_iff.mp hs] at hxs
          exact (hxD hxs).elim
        rw [h2, h3, inf_top_eq] at h1
        exact h1
      rw [nhds_induced] at hnhd
      obtain ⟨V, hVnhd, hVU⟩ := mem_comap.mp hnhd
      obtain ⟨a, b, hab_mem, hab_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hVnhd
      let B : Set IndiscreteIrrationalExtension := IndiscreteExtension.toReal ⁻¹' Ioo a b
      have hBo : IsOpen B := isOpen_Ioo.preimage IndiscreteExtension.continuous_toReal
      have hBsub : B ⊆ U := fun z hz ↦ hVU (hab_sub hz)
      refine ⟨block B F, isRegularOpen_block_of_infinite_diff hBo hF ?_,
        ⟨hab_mem, by simp⟩,
        (sdiff_subset_sdiff (preimage_mono hBsub) subset_rfl).trans hblk⟩
      intro y hyB O hOo hyO
      obtain ⟨V', hV'nhd, hV'O⟩ :=
        IndiscreteExtension.exists_subset_of_mem_nhds (hOo.mem_nhds hyO)
      obtain ⟨c, d, hcd_mem, hcd_sub⟩ := mem_nhds_iff_exists_Ioo_subset.mp hV'nhd
      have hle : IndiscreteExtension.toReal y ≤ a ∨ b ≤ IndiscreteExtension.toReal y := by
        simp only [B, mem_preimage, mem_Ioo, not_and_or, not_lt] at hyB
        exact hyB
      rcases hle with hya | hby
      · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo c (IndiscreteExtension.toReal y)) ⊆
            O \ B := by
          intro z ⟨hzD, hzIoo⟩
          exact ⟨hV'O ⟨hzD, hcd_sub ⟨hzIoo.1, lt_trans hzIoo.2 hcd_mem.2⟩⟩,
            fun hzB ↦ not_lt.mpr hya (lt_trans hzB.1 hzIoo.2)⟩
        exact (hpre_inf (hinf_dense hDdense hcd_mem.1)).mono hsub
      · have hsub : IndiscreteExtension.toReal ⁻¹' (D ∩ Ioo (IndiscreteExtension.toReal y) d) ⊆
            O \ B := by
          intro z ⟨hzD, hzIoo⟩
          exact ⟨hV'O ⟨hzD, hcd_sub ⟨lt_trans hcd_mem.1 hzIoo.1, hzIoo.2⟩⟩,
            fun hzB ↦ not_lt.mpr hby (lt_trans hzIoo.1 hzB.2)⟩
        exact (hpre_inf (hinf_dense hDdense hcd_mem.2)).mono hsub

end TopologyByExample.AlexandroffDuplicate

end
end _Consolidated_005

-- Source: TopologyByExample.Operators.CoreSumTransfers
section _Consolidated_006

/-!
# Remaining transfer theorems for disjoint sums

Proves that disjoint sums preserve and reflect full `T₄` normality and having a
sigma-locally finite base.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoreSumTransfers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Disjoint sums of fully `T₄` spaces are fully `T₄`. -/
theorem fullyT4Space_sum [FullyT4Space X] [FullyT4Space Y] : FullyT4Space (X ⊕ Y) := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  obtain ⟨VX, hVXo, hVX, hVXstar⟩ := FullyT4Space.pointStar_refinement (X := X)
    ((fun u ↦ Sum.inl ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inl)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.1 (hU ▸ mem_univ (Sum.inl x))
      exact mem_sUnion.2 ⟨Sum.inl ⁻¹' u, mem_image_of_mem _ hu, hxu⟩)
  obtain ⟨VY, hVYo, hVY, hVYstar⟩ := FullyT4Space.pointStar_refinement (X := Y)
    ((fun u ↦ Sum.inr ⁻¹' u) '' U)
    (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).preimage continuous_inr)
    (eq_univ_of_forall fun y ↦ by
      obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hU ▸ mem_univ (Sum.inr y))
      exact mem_sUnion.2 ⟨Sum.inr ⁻¹' u, mem_image_of_mem _ hu, hyu⟩)
  refine ⟨((fun v ↦ Sum.inl '' v) '' VX) ∪ ((fun v ↦ Sum.inr '' v) '' VY), ?_, ?_, ?_⟩
  · rintro w (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩)
    · exact isOpenMap_inl _ (hVXo v hv)
    · exact isOpenMap_inr _ (hVYo v hv)
  · refine eq_univ_of_forall fun z ↦ ?_
    rcases z with x | y
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.1 (hVX ▸ mem_univ x)
      exact mem_sUnion.2 ⟨Sum.inl '' v, Or.inl (mem_image_of_mem _ hv), mem_image_of_mem _ hxv⟩
    · obtain ⟨v, hv, hyv⟩ := mem_sUnion.1 (hVY ▸ mem_univ y)
      exact mem_sUnion.2 ⟨Sum.inr '' v, Or.inr (mem_image_of_mem _ hv), mem_image_of_mem _ hyv⟩
  · intro z
    rcases z with x | y
    · obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hVXstar x
      refine ⟨u, hu, ?_⟩
      rintro w (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩) hxw z' hz'w
      · rcases hxw with ⟨x', hx', hxx'⟩
        rcases hz'w with ⟨x'', hx'', rfl⟩
        have hx : x ∈ v := (Sum.inl_injective hxx') ▸ hx'
        exact hsub v hv hx hx''
      · rcases hxw with ⟨y', _, hy'⟩
        exact (Sum.inr_ne_inl hy').elim
    · obtain ⟨_, ⟨u, hu, rfl⟩, hsub⟩ := hVYstar y
      refine ⟨u, hu, ?_⟩
      rintro w (⟨v, hv, rfl⟩ | ⟨v, hv, rfl⟩) hyw z' hz'w
      · rcases hyw with ⟨x', _, hx'⟩
        exact (Sum.inl_ne_inr hx').elim
      · rcases hyw with ⟨y', hy', hyy'⟩
        rcases hz'w with ⟨y'', hy'', rfl⟩
        have hy : y ∈ v := (Sum.inr_injective hyy') ▸ hy'
        exact hsub v hv hy hy''

/-- A disjoint sum is fully `T₄` iff both summands are. -/
theorem fullyT4Space_sum_iff :
    FullyT4Space (X ⊕ Y) ↔ FullyT4Space X ∧ FullyT4Space Y := by
  constructor
  · intro h
    exact ⟨fullyT4Space_of_isClosedEmbedding (e := (Sum.inl : X → X ⊕ Y)) IsClosedEmbedding.inl,
      fullyT4Space_of_isClosedEmbedding (e := (Sum.inr : Y → X ⊕ Y)) IsClosedEmbedding.inr⟩
  · rintro ⟨hX, hY⟩
    exact fullyT4Space_sum

/-- Disjoint sums preserve having a sigma-locally finite base. -/
theorem sigmaLocallyFiniteBase_sum [SigmaLocallyFiniteBase X] [SigmaLocallyFiniteBase Y] :
    SigmaLocallyFiniteBase (X ⊕ Y) := by
  obtain ⟨B, hB, hbf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  obtain ⟨C, hC, hcf⟩ := SigmaLocallyFiniteBase.exists_basis (X := Y)
  let F : ℕ → Set (Set (X ⊕ Y)) := fun n ↦
    ((fun u ↦ Sum.inl '' u) '' B n) ∪ ((fun v ↦ Sum.inr '' v) '' C n)
  refine ⟨⟨F, ?_, ?_⟩⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · intro w hw
      obtain ⟨n, hn⟩ := mem_iUnion.1 hw
      rcases hn with ⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩
      · exact isOpenMap_inl _ (hB.isOpen (mem_iUnion.2 ⟨n, hu⟩))
      · exact isOpenMap_inr _ (hC.isOpen (mem_iUnion.2 ⟨n, hv⟩))
    · intro z s hz hs
      rcases z with x | y
      · obtain ⟨u, hu, hxu, hus⟩ := hB.exists_subset_of_mem_open hz (hs.preimage continuous_inl)
        obtain ⟨n, hn⟩ := mem_iUnion.1 hu
        refine ⟨Sum.inl '' u, mem_iUnion.2 ⟨n, Or.inl (mem_image_of_mem _ hn)⟩,
          mem_image_of_mem _ hxu, image_subset_iff.2 hus⟩
      · obtain ⟨v, hv, hyv, hvs⟩ := hC.exists_subset_of_mem_open hz (hs.preimage continuous_inr)
        obtain ⟨n, hn⟩ := mem_iUnion.1 hv
        refine ⟨Sum.inr '' v, mem_iUnion.2 ⟨n, Or.inr (mem_image_of_mem _ hn)⟩,
          mem_image_of_mem _ hyv, image_subset_iff.2 hvs⟩
  · intro n z
    rcases z with x | y
    · obtain ⟨u, hu, huf⟩ := hbf n x
      refine ⟨Sum.inl '' u, isOpenMap_inl.image_mem_nhds hu, ?_⟩
      have hsub : {w : F n | ((w : Set (X ⊕ Y)) ∩ Sum.inl '' u).Nonempty} ⊆
          (fun b : B n ↦ (⟨Sum.inl '' (b : Set X),
            Or.inl (mem_image_of_mem _ b.property)⟩ : F n)) ''
            {b : B n | ((b : Set X) ∩ u).Nonempty} := by
        rintro ⟨w, hw⟩ ⟨z', hz'w, x', hx'u, rfl⟩
        rcases hw with ⟨b, hb, rfl⟩ | ⟨c, hc, rfl⟩
        · rcases hz'w with ⟨x'', hx''b, hxx⟩
          have hx'b : x' ∈ b := (Sum.inl_injective hxx) ▸ hx''b
          exact ⟨⟨b, hb⟩, ⟨x', hx'b, hx'u⟩, rfl⟩
        · rcases hz'w with ⟨y', _, hy'⟩
          exact (Sum.inr_ne_inl hy').elim
      exact (huf.image _).subset hsub
    · obtain ⟨v, hv, hvf⟩ := hcf n y
      refine ⟨Sum.inr '' v, isOpenMap_inr.image_mem_nhds hv, ?_⟩
      have hsub : {w : F n | ((w : Set (X ⊕ Y)) ∩ Sum.inr '' v).Nonempty} ⊆
          (fun c : C n ↦ (⟨Sum.inr '' (c : Set Y),
            Or.inr (mem_image_of_mem _ c.property)⟩ : F n)) ''
            {c : C n | ((c : Set Y) ∩ v).Nonempty} := by
        rintro ⟨w, hw⟩ ⟨z', hz'w, y', hy'v, rfl⟩
        rcases hw with ⟨b, hb, rfl⟩ | ⟨c, hc, rfl⟩
        · rcases hz'w with ⟨x', _, hx'⟩
          exact (Sum.inl_ne_inr hx').elim
        · rcases hz'w with ⟨y'', hy''c, hyy⟩
          have hy'c : y' ∈ c := (Sum.inr_injective hyy) ▸ hy''c
          exact ⟨⟨c, hc⟩, ⟨y', hy'c, hy'v⟩, rfl⟩
      exact (hvf.image _).subset hsub

/-- A disjoint sum has a sigma-locally finite base iff both summands do. -/
theorem sigmaLocallyFiniteBase_sum_iff :
    SigmaLocallyFiniteBase (X ⊕ Y) ↔ SigmaLocallyFiniteBase X ∧ SigmaLocallyFiniteBase Y := by
  constructor
  · intro h
    exact ⟨sigmaLocallyFiniteBase_of_isInducing
        (f := (Sum.inl : X → X ⊕ Y)) IsEmbedding.inl.isInducing,
      sigmaLocallyFiniteBase_of_isInducing
        (f := (Sum.inr : Y → X ⊕ Y)) IsEmbedding.inr.isInducing⟩
  · rintro ⟨hX, hY⟩
    exact sigmaLocallyFiniteBase_sum

end TopologyByExample.CoreSumTransfers

end
end _Consolidated_006

-- Source: TopologyByExample.Operators.DomainPowers
section _Consolidated_007

/-!
# Specialisation in countable powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Monotone convergence descends along continuous retractions. -/
theorem dSpace_of_retract (s : X → Y) (r : Y → X) (hs : Continuous s)
    (hr : Continuous r) (he : Function.LeftInverse r s) [DSpace Y] : DSpace X where
  t0 := by
    have : T0Space Y := DSpace.t0
    exact (he.isEmbedding hr hs).t0Space
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨y, hy, hc⟩ := DSpace.exists_lub_and_mem_closure _ (hn.image s)
      (directed_image_spec hs hd)
    have hh : r y ∈ closure D := by
      have := image_closure_subset_closure_image hr (mem_image_of_mem r hc)
      rwa [image_image, show (fun x ↦ r (s x)) = id from funext he, image_id] at this
    refine ⟨_, ⟨fun x hx ↦ ?_, fun z hz ↦ ?_⟩, hh⟩
    · simpa only [he x] using (hy.1 _ (mem_image_of_mem s hx)).map hr
    · exact closure_minimal (show D ⊆ closure {z} from fun x hx ↦ hz x hx) isClosed_closure hh

section Pi

variable {ι : Type*} {Z : ι → Type*} [∀ i, TopologicalSpace (Z i)]

private theorem le_pi {x y : ∀ i, Z i} :
    SpecLE x y ↔ ∀ i, SpecLE (x i) (y i) := by
  simp only [specLE_iff_specializes, specializes_pi]

private theorem lub_pi {D : Set (∀ i, Z i)} {s : ∀ i, Z i} :
    IsSpecLUB D s ↔ ∀ i, IsSpecLUB ((fun f ↦ f i) '' D) (s i) := by
  classical
  constructor
  · intro h i
    refine ⟨?_, fun z hz ↦ ?_⟩
    · rintro _ ⟨x, hx, rfl⟩
      exact le_pi.mp (h.1 x hx) i
    have hu : SpecLE s (Function.update s i z) := by
      apply h.2
      intro x hx
      apply le_pi.mpr
      intro j
      by_cases hji : j = i
      · subst j
        simpa using hz (x i) ⟨x, hx, rfl⟩
      simpa only [ne_eq, hji, not_false_eq_true, Function.update_of_ne] using le_pi.mp (h.1 x hx) j
    simpa only [Function.update_self] using le_pi.mp hu i
  intro h
  refine ⟨fun x hx ↦ le_pi.mpr fun i ↦ (h i).1 _ ⟨x, hx, rfl⟩, fun z hz ↦ le_pi.mpr fun i ↦ ?_⟩
  apply (h i).2
  rintro _ ⟨x, hx, rfl⟩
  exact le_pi.mp (hz x hx) i

private theorem closure_of_directed_pi {D : Set (∀ i, Z i)} (hn : D.Nonempty)
    (hd : DirectedOn SpecLE D) {x : ∀ i, Z i}
    (hc : ∀ i, x i ∈ closure ((fun f ↦ f i) '' D)) : x ∈ closure D := by
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hu
  have hits (J : Finset ι) (hJ : J ⊆ I) : ∃ f ∈ D, ∀ i ∈ J, f i ∈ V i := by
    classical
    induction J using Finset.induction_on with
    | empty =>
      obtain ⟨z, hz⟩ := hn
      exact ⟨z, hz, by simp⟩
    | @insert i J hi ih =>
      obtain ⟨f, hf, hf'⟩ := ih (Finset.Subset.trans (Finset.subset_insert i J) hJ)
      obtain ⟨hoi, hxi⟩ := hv i (hJ (Finset.mem_insert_self i J))
      obtain ⟨_, hgi, g, hg, rfl⟩ := mem_closure_iff.mp (hc i) _ hoi hxi
      obtain ⟨z, hz, hfz, hgz⟩ := hd f hf g hg
      refine ⟨z, hz, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj'
      · exact specLE_iff_forall_isOpen.mp (le_pi.mp hgz _) _ hoi hgi
      exact specLE_iff_forall_isOpen.mp (le_pi.mp hfz j) _ (hv j (hJ hj)).1 (hf' j hj')
  obtain ⟨f, hf, hf'⟩ := hits I (Finset.Subset.refl _)
  exact ⟨f, hsub hf', hf⟩

/-- Arbitrary products preserve monotone convergence. -/
theorem dSpace_pi [∀ i, DSpace (Z i)] : DSpace (∀ i, Z i) where
  t0 := by
    have : ∀ i, T0Space (Z i) := fun _ ↦ DSpace.t0
    infer_instance
  exists_lub_and_mem_closure D hn hd := by
    choose x hx hc using fun i : ι ↦ DSpace.exists_lub_and_mem_closure _
      (hn.image fun f ↦ f i) (directed_image_spec (continuous_apply i) hd)
    exact ⟨x, lub_pi.mpr hx, closure_of_directed_pi hn hd hc⟩

end Pi

/-- A countable power is a d-space exactly when its factor is. -/
theorem dSpace_countablePower_iff : DSpace (ℕ → X) ↔ DSpace X :=
  ⟨fun _ ↦ dSpace_of_retract (fun x _ ↦ x) (fun f ↦ f (0 : ℕ))
    (continuous_pi fun _ ↦ continuous_id) (continuous_apply _) (fun _ ↦ rfl),
    fun _ ↦ dSpace_pi⟩

private theorem fresh {x : ℕ → X} {U : Set (ℕ → X)} (ho : IsOpen U) (hu : x ∈ U) :
    ∃ n, ∀ y : X, Function.update x n y ∈ U := by
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hu
  obtain ⟨n, hn⟩ := I.finite_toSet.exists_notMem
  refine ⟨n, fun y ↦ hsub fun i hi ↦ ?_⟩
  have : i ≠ n := by rintro rfl; exact hn hi
  simpa only [ne_eq, this, not_false_eq_true, Function.update_of_ne] using (hv i hi).2

/-- Local closedness of points in a countable power is equivalent to T₁ of the factor. -/
theorem tdSpace_countablePower_iff : TDSpace (ℕ → X) ↔ T1Space X := by
  refine ⟨fun h ↦ t1Space_iff_specializes_imp_eq.mpr fun x y hxy ↦ ?_,
    fun _ ↦ tdSpace_of_t1Space⟩
  let f : ℕ → X := fun _ ↦ x
  obtain ⟨U, F, ho, hc, he⟩ := h.isLocallyClosed_singleton f
  have hf : f ∈ U ∩ F := by rw [← he]; exact mem_singleton _
  obtain ⟨n, hn⟩ := fresh ho hf.1
  have hspec : f ⤳ Function.update f n y := by
    apply specializes_pi.mpr
    intro i
    by_cases hi : i = n
    · subst i; simpa only [Function.update_self] using hxy
    simpa only [ne_eq, hi, not_false_eq_true, Function.update_of_ne] using specializes_refl (f i)
  have heq : Function.update f n y = f := show Function.update f n y ∈ ({f} : Set (ℕ → X)) by
    rw [he]
    exact ⟨hn _, hspec.mem_closed hc hf.2⟩
  simpa only [Function.update_self] using congrFun heq.symm n

private theorem open_of_scott_power [ScottTopologySpace (ℕ → X)] {U : Set X}
    (h : IsScottOpenSpec U) : IsOpen U := by
  let p : (ℕ → X) → X := fun f ↦ f 0
  have ho : IsOpen (p ⁻¹' U) := by
    apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
    refine ⟨isSaturated_iff_forall_specLE.mpr fun f hf g hfg ↦
      isSaturated_iff_forall_specLE.mp h.1 _ hf _ (le_pi.mp hfg 0), ?_⟩
    intro D hn hd s hs hu
    obtain ⟨_, ⟨f, hf, rfl⟩, hm⟩ := h.2 _ (hn.image p)
      (directed_image_spec (continuous_apply 0) hd) _ (lub_pi.mp hs 0) hu
    exact ⟨f, hf, hm⟩
  exact ho.preimage (show Continuous (fun x : X ↦ fun _ : ℕ ↦ x) from
    continuous_pi fun _ ↦ continuous_id)

/-- The Scott topology on a countable power forces the Scott topology on its factor. -/
theorem scott_of_countablePower (h : ScottTopologySpace (ℕ → X)) :
    ScottTopologySpace X where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨fun (ho : IsOpen U) ↦ ⟨IsOpen.isSaturated ho, ?_⟩, open_of_scott_power⟩
    intro D hn hd s hs hu
    let c : X → ℕ → X := fun x _ ↦ x
    have hcs : Continuous c := continuous_pi fun _ ↦ continuous_id
    have ha : IsSpecLUB (c '' D) (c s) := by
      apply lub_pi.mpr
      intro i
      rw [image_image, show (fun x ↦ c x i) = id from rfl, image_id]
      exact hs
    have hU := (h.isOpen_iff_isScottOpenSpec _).mp (ho.preimage (continuous_apply (0 : ℕ)))
    obtain ⟨_, ⟨x, hx, rfl⟩, hxu⟩ := hU.2 _ (hn.image c) (directed_image_spec hcs hd) _ ha hu
    exact ⟨x, hx, hxu⟩

/-- A Scott countable power has an ultraconnected factor. Distinct modifications of a
constant sequence would otherwise generate disjoint principal lower sets whose union
is Scott closed but misses its limit. -/
theorem ultraconnected_of_scott_countablePower (h : ScottTopologySpace (ℕ → X)) :
    UltraconnectedSpace X := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro a b
  by_contra hab
  let f : ℕ → X := fun _ ↦ a
  let g (n : ℕ) := Function.update f n b
  have disj {x : ℕ → X} {m n : ℕ} (hm : SpecLE x (g m)) (hn : SpecLE x (g n)) :
      m = n := by
    by_contra hne
    apply hab
    refine ⟨x n, specLE_iff_specializes.mp ?_, specLE_iff_specializes.mp ?_⟩
    · simpa [g, f, Ne.symm hne] using le_pi.mp hm n
    simpa [g] using le_pi.mp hn n
  let U := {x | ¬∃ n, SpecLE x (g n)}
  have ho : IsOpen U := by
    apply (h.isOpen_iff_isScottOpenSpec _).mpr
    refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
    · rintro x hx y hxy ⟨n, hn⟩
      exact hx ⟨n, hxy.trans hn⟩
    intro D hn hd s hs hu
    by_contra hbad
    have inside (x) (hx : x ∈ D) : ∃ n, SpecLE x (g n) :=
      by_contra fun h' ↦ hbad ⟨x, hx, h'⟩
    obtain ⟨x, hx⟩ := hn
    obtain ⟨n, hxn⟩ := inside x hx
    refine hu ⟨n, hs.2 _ fun y hy ↦ ?_⟩
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    obtain ⟨m, hm⟩ := inside z hz
    rw [disj hxn (hxz.trans hm)]
    exact hyz.trans hm
  have hf : f ∈ U := by
    rintro ⟨n, hn⟩
    apply hab
    exact ⟨a, specializes_refl _, specLE_iff_specializes.mp (by simpa [g, f] using le_pi.mp hn n)⟩
  obtain ⟨n, hn⟩ := fresh ho hf
  exact hn b ⟨n, specLE_refl _⟩


private theorem sat_pi {x y : ℕ → X} :
    x ∈ saturation {y} ↔ ∀ i, x i ∈ saturation {y i} := by
  simp only [saturation_singleton_eq, mem_ofPred_eq, le_pi]

private theorem principal_box [CompactSpace X] [UltraconnectedSpace X] (strong : Prop)
    (hh : ∀ V : Set X, IsOpen V → ∀ a ∈ V, ∃ b ∈ V, a ∈ interior (saturation {b}) ∧
      (strong → IsOpen (saturation {b}))) (U : Set (ℕ → X)) (ho : IsOpen U) (x : ℕ → X)
    (hx : x ∈ U) : ∃ y ∈ U, x ∈ interior (saturation {y}) ∧
      (strong → IsOpen (saturation {y})) := by
  have : Nonempty X := ⟨x 0⟩
  obtain ⟨b, hb⟩ := exists_forall_specializes_of_compactSpace_of_ultraconnectedSpace (X := X)
  obtain ⟨I, V, hv, hsub⟩ := isOpen_pi_iff.mp ho x hx
  choose a ha ha' ha'' using fun i hi ↦ hh _ (hv i hi).1 _ (hv i hi).2
  let y : ℕ → X := fun i ↦ if hi : i ∈ I then a i hi else b
  have he : saturation {y} = (I : Set ℕ).pi (fun i ↦ saturation {y i}) := by
    ext z
    rw [sat_pi]
    refine ⟨fun h i _ ↦ h i, fun h i ↦ ?_⟩
    by_cases hi : i ∈ I
    · exact h i hi
    simpa [y, hi, saturation_singleton_eq] using specLE_iff_specializes.mpr (hb (z i))
  refine ⟨y, hsub fun i hi ↦ ?_, ?_, ?_⟩
  · simpa [y, show i ∈ I from hi] using ha i hi
  · rw [he]
    let W := fun i ↦ interior (saturation {y i})
    have hw := isOpen_set_pi (s := W) I.finite_toSet (fun _ _ ↦ isOpen_interior)
    have hs : (I : Set ℕ).pi W ⊆ (I : Set ℕ).pi (fun i ↦ saturation {y i}) :=
      fun _ hz i hi ↦ interior_subset (hz i hi)
    apply interior_maximal hs hw
    intro i hi
    simpa [W, y, show i ∈ I from hi] using ha' i hi
  · intro h
    rw [he]
    exact isOpen_set_pi I.finite_toSet fun i hi ↦ by
      simpa only [show i ∈ I from hi, ↓reduceDIte, y] using ha'' i hi h

private theorem least_of_cPower (h : CSpace (ℕ → X)) [Nonempty X] :
    ∃ b : X, ∀ x : X, x ⤳ b := by
  obtain ⟨y, -, hy⟩ := h.exists_mem_interior_saturation univ isOpen_univ
    (fun _ ↦ Classical.arbitrary X) trivial
  obtain ⟨n, hn⟩ := fresh isOpen_interior hy
  refine ⟨y n, fun x ↦ ?_⟩
  have hh := sat_pi.mp (interior_subset (hn x)) n
  simpa only [saturation_singleton_eq, specLE_iff_specializes, Function.update_self,
      mem_ofPred_eq] using hh

private theorem compact_ultra_of_cPower (h : CSpace (ℕ → X)) :
    CompactSpace X ∧ UltraconnectedSpace X := by
  cases isEmpty_or_nonempty X with
  | inl he =>
    exact ⟨inferInstance, ultraconnectedSpace_iff_exists_specializes.mpr
      fun x ↦ isEmptyElim x⟩
  | inr hn =>
    obtain ⟨b, hb⟩ := least_of_cPower h
    have he : saturation {b} = univ :=
      eq_univ_of_forall fun x ↦ mem_saturation_iff.mpr ⟨b, rfl, specLE_iff_specializes.mpr (hb x)⟩
    exact ⟨⟨he ▸ IsCompact.saturation (isCompact_singleton (x := b))⟩,
      ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ⟨b, hb x, hb y⟩⟩

private theorem proj_sat (y : ℕ → X) :
    (fun x : ℕ → X ↦ x 0) '' saturation {y} = saturation {y 0} := by
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    exact sat_pi.mp hx 0
  intro z hz
  refine ⟨Function.update y 0 z, sat_pi.mpr fun i ↦ ?_, by simp⟩
  by_cases hi : i = 0
  · subst i; simpa only [Function.update_self] using hz
  simpa only [ne_eq, hi, not_false_eq_true,
      Function.update_of_ne] using mem_saturation_singleton (y i)

/-- Countable powers with a base of open principal upper sets. -/
theorem bSpace_countablePower_iff :
    BSpace (ℕ → X) ↔ BSpace X ∧ CompactSpace X ∧ UltraconnectedSpace X := by
  constructor
  · intro h
    refine ⟨⟨fun U ho x hx ↦ ?_⟩, compact_ultra_of_cPower cSpace_of_bSpace⟩
    obtain ⟨y, hy, hy', hh⟩ := h.exists_open_saturation _
      (ho.preimage (continuous_apply (0 : ℕ))) (fun _ ↦ x) hx
    refine ⟨y 0, hy, ?_, sat_pi.mp hh 0⟩
    rw [← proj_sat]
    exact isOpenMap_eval 0 _ hy'
  rintro ⟨h, _, _⟩
  refine ⟨fun U ho x hx ↦ ?_⟩
  have hh (V : Set X) (hv : IsOpen V) (a : X) (ha : a ∈ V) :
      ∃ b ∈ V, a ∈ interior (saturation {b}) ∧ (True → IsOpen (saturation {b})) := by
    obtain ⟨b, hb, hb', hm⟩ := h.exists_open_saturation V hv a ha
    exact ⟨b, hb, hb'.interior_eq.symm ▸ hm, fun _ ↦ hb'⟩
  obtain ⟨y, hy, hy', hyo⟩ := principal_box True hh U ho x hx
  exact ⟨y, hy, hyo trivial, interior_subset hy'⟩

/-- Countable powers with a neighbourhood base of principal upper sets. -/
theorem cSpace_countablePower_iff :
    CSpace (ℕ → X) ↔ CSpace X ∧ CompactSpace X ∧ UltraconnectedSpace X := by
  constructor
  · intro h
    refine ⟨⟨fun U ho x hx ↦ ?_⟩, compact_ultra_of_cPower h⟩
    obtain ⟨y, hy, hy'⟩ := h.exists_mem_interior_saturation _
      (ho.preimage (continuous_apply (0 : ℕ))) (fun _ ↦ x) hx
    refine ⟨y 0, hy, ?_⟩
    rw [← proj_sat, mem_interior_iff_mem_nhds]
    exact (isOpenMap_eval 0).image_mem_nhds (mem_interior_iff_mem_nhds.mp hy')
  rintro ⟨h, _, _⟩
  refine ⟨fun U ho x hx ↦ ?_⟩
  have hh (V : Set X) (hv : IsOpen V) (a : X) (ha : a ∈ V) :
      ∃ b ∈ V, a ∈ interior (saturation {b}) ∧ (False → IsOpen (saturation {b})) := by
    obtain ⟨b, hb, hm⟩ := h.exists_mem_interior_saturation V hv a ha
    exact ⟨b, hb, hm, False.elim⟩
  obtain ⟨y, hy, hy', -⟩ := principal_box False hh U ho x hx
  exact ⟨y, hy, hy'⟩


/-- A product of indiscrete factors is indiscrete. -/
theorem indiscrete_countablePower (h : IndiscreteTopology X) : IndiscreteTopology (ℕ → X) :=
  indiscrete_iff_forall_inseparable.mpr fun _ _ ↦
    (specializes_pi.mpr fun _ ↦ (Inseparable.all _ _).specializes).antisymm
      (specializes_pi.mpr fun _ ↦ (Inseparable.all _ _).specializes)

private theorem indiscrete_of_shift
    (h : ∀ U : Set X, IsOpen U → ∀ a ∈ U, ∀ b : X, b ∈ U) : IndiscreteTopology X :=
  indiscrete_iff_forall_inseparable.mpr fun x y ↦
    (specLE_iff_specializes.mp (specLE_iff_forall_isOpen.mpr fun U ho hy ↦ h U ho y hy x)).antisymm
      (specLE_iff_specializes.mp (specLE_iff_forall_isOpen.mpr fun U ho hx ↦ h U ho x hx y))

/-- A countable power which is a P-space has an indiscrete factor. -/
theorem indiscrete_of_pSpace_countablePower (h : PSpace (ℕ → X)) : IndiscreteTopology X := by
  apply indiscrete_of_shift
  intro U ho a ha b
  let V (n : ℕ) := {f : ℕ → X | f n ∈ U}
  have hv : IsOpen (⋂ n, V n) := PSpace.isOpen_iInter V fun n ↦ ho.preimage (continuous_apply n)
  obtain ⟨n, hn⟩ := fresh (x := fun _ ↦ a) hv (mem_iInter.mpr fun _ ↦ ha)
  simpa [V] using mem_iInter.mp (hn b) n

/-- A Noetherian countable power has an indiscrete factor. -/
theorem indiscrete_of_noetherian_countablePower (h : NoetherianSpace (ℕ → X)) :
    IndiscreteTopology X := by
  apply indiscrete_of_shift
  intro U ho a ha b
  let V (n : ℕ) := {f : ℕ → X | f n ∈ U}
  obtain ⟨I, hi⟩ := (NoetherianSpace.isCompact (⋃ n, V n)).elim_finite_subcover V
    (fun n ↦ ho.preimage (continuous_apply n)) Subset.rfl
  obtain ⟨n, hn⟩ := I.finite_toSet.exists_notMem
  let f := Function.update (fun _ : ℕ ↦ b) n a
  have hf : f ∈ V n := by simpa [V, f] using ha
  obtain ⟨i, him, hfi⟩ := mem_iUnion₂.mp (hi (mem_iUnion.mpr ⟨n, hf⟩))
  have hne : i ≠ n := by rintro rfl; exact hn him
  simpa [V, f, hne] using hfi


private theorem mixed_cylinders {f : X → Y} {a b : X} {U V : Set Y}
    (hu : IsOpen U) (hv : IsOpen V) (ha : f a ∈ U) (hb : f b ∈ V) (hd : Disjoint U V) :
    ∃ A B : Set (ℕ → Y), IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧
      (fun _ : ℕ ↦ a) ∈ closure ((fun x : ℕ → X ↦ f ∘ x) ⁻¹' A) ∧
      (fun _ : ℕ ↦ a) ∈ closure ((fun x : ℕ → X ↦ f ∘ x) ⁻¹' B) := by
  let S (W : Set Y) := ⋃ n : ℕ, ((Finset.range n : Set ℕ).pi fun _ ↦ U) ∩
    {z : ℕ → Y | z n ∈ V} ∩ {z : ℕ → Y | z (n+1) ∈ W}
  have hopen (W) (hw : IsOpen W) : IsOpen (S W) :=
    isOpen_iUnion fun n ↦ ((isOpen_set_pi (Finset.range n).finite_toSet fun _ _ ↦ hu).inter
      (hv.preimage (continuous_apply n))).inter (hw.preimage (continuous_apply (n+1)))
  have hcl (c : X) (W : Set Y) (hc : f c ∈ W) :
      (fun _ : ℕ ↦ a) ∈ closure ((fun x : ℕ → X ↦ f ∘ x) ⁻¹' S W) := by
    apply mem_closure_iff.mpr
    intro O ho hmem
    obtain ⟨I, T, ht, hsub⟩ := isOpen_pi_iff.mp ho _ hmem
    let n := I.sup id + 1
    let z (i : ℕ) := if i < n then a else if i = n then b else c
    refine ⟨z, hsub fun i hi ↦ ?_, mem_iUnion.mpr ⟨n, ⟨?_, ?_⟩, ?_⟩⟩
    · have hlt : i < n := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
      simpa [z, hlt] using (ht i hi).2
    · intro i hi
      simpa [z, Finset.mem_range.mp hi] using ha
    · simpa [z] using hb
    · simpa [z] using hc
  refine ⟨S U, S V, hopen U hu, hopen V hv, disjoint_left.mpr ?_, hcl a U ha, hcl b V hb⟩
  intro z h₁ h₂
  obtain ⟨m, ⟨hm, hm'⟩, hmw⟩ := mem_iUnion.mp h₁
  obtain ⟨n, ⟨hn, hn'⟩, hnw⟩ := mem_iUnion.mp h₂
  rcases lt_trichotomy m n with h|rfl|h
  · exact disjoint_left.mp hd (hn m (Finset.mem_range.mpr h)) hm'
  · exact disjoint_left.mp hd hmw hnw
  exact disjoint_left.mp hd (hm n (Finset.mem_range.mpr h)) hn'

/-- Extremal disconnectedness of a countable power is equivalent to hyperconnectedness
of the factor. -/
theorem extremallyDisconnected_countablePower_iff :
    ExtremallyDisconnected (ℕ → X) ↔ PreirreducibleSpace X := by
  refine ⟨fun h ↦ ⟨?_⟩, fun hx ↦ @extremallyDisconnected_of_preirreducibleSpace _ _
    (preirreducibleSpace_pi_nat_iff.mpr hx)⟩
  rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
  by_contra hn
  have hd : Disjoint U V := disjoint_left.mpr fun z hz hz' ↦ hn ⟨z, trivial, hz, hz'⟩
  obtain ⟨A, B, ha, hb, hd', hA, hB⟩ := mixed_cylinders (f := id) (a := x) (b := y)
    hu hv hx hy hd
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd' ha hb)
    hA hB

private theorem pullback_cozero {f : X → ℝ} (hf : Continuous f) {A : Set (ℕ → ℝ)}
    (ha : IsOpen A) : ∃ g : C((ℕ → X), ℝ), {x | g x ≠ 0} = (fun x ↦ f ∘ x) ⁻¹' A := by
  rcases Aᶜ.eq_empty_or_nonempty with he | hn
  · refine ⟨⟨fun _ ↦ 1, continuous_const⟩, ?_⟩
    simp only [ContinuousMap.coe_mk, ne_eq, one_ne_zero, not_false_eq_true, ofPred_true,
        compl_empty_iff.mp he, preimage_univ]
  have h : Continuous (fun x : ℕ → X ↦ f ∘ x) :=
    continuous_pi fun i ↦ hf.comp (continuous_apply i)
  let : MetricSpace (ℕ → ℝ) := metrizableSpaceMetric (ℕ → ℝ)
  refine ⟨⟨_, (Metric.continuous_infDist_pt Aᶜ).comp h⟩, ?_⟩
  ext x
  change Metric.infDist (f ∘ x) Aᶜ ≠ 0 ↔ f ∘ x ∈ A
  rw [Ne, ← ha.isClosed_compl.mem_iff_infDist_zero hn, mem_compl_iff, not_not]

/-- The F-space condition on the power forces every continuous real function on the
factor to be constant. -/
theorem stronglyConnected_of_fSpace_countablePower (h : FSpace (ℕ → X)) :
    StronglyConnectedSpace X where
  apply_eq_apply f x y := by
    by_contra hne
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hne
    obtain ⟨A, B, ha, hb, hd', hA, hB⟩ := mixed_cylinders hu hv hx hy hd
    obtain ⟨u, hu'⟩ := pullback_cozero f.continuous ha
    obtain ⟨v, hv'⟩ := pullback_cozero f.continuous hb
    have := h.out u v
    rw [hu', hv'] at this
    exact disjoint_left.mp (this (hd'.preimage _)) hA hB


private theorem principal_basis [CSpace X] [FirstCountableTopology X] (x : X) :
    ∃ a : ℕ → X, (𝓝 x).HasAntitoneBasis fun n ↦ saturation {a n} := by
  have h : (𝓝 x).HasBasis (fun a : X ↦ x ∈ interior (saturation {a}))
      (fun a ↦ saturation {a}) := by
    constructor
    intro S
    refine ⟨fun hs ↦ ?_, fun ⟨a, ha, hsub⟩ ↦
      Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp ha) hsub⟩
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨a, ha, hh⟩ := CSpace.exists_mem_interior_saturation V ho x hx
    exact ⟨a, hh, fun _ hz ↦ hv (hz V ⟨ho, singleton_subset_iff.mpr ha⟩)⟩
  obtain ⟨a, -, ha⟩ := h.exists_antitone_subbasis
  exact ⟨a, ha⟩

private theorem finite_lower [UltraconnectedSpace X] (a : X) (f : ℕ → X) (n : ℕ) :
    ∃ b, SpecLE b a ∧ ∀ i < n, SpecLE b (f i) := by
  induction n with
  | zero => exact ⟨a, specLE_refl _, by simp⟩
  | succ n ih =>
    obtain ⟨b, hba, hb⟩ := ih
    obtain ⟨c, hc, hc'⟩ := UltraconnectedSpace.exists_specializes b (f n)
    have hcb := specLE_iff_specializes.mpr hc
    refine ⟨c, hcb.trans hba, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h|rfl
    · exact hcb.trans (hb i h)
    exact specLE_iff_specializes.mpr hc'

private theorem open_of_scott_cPower [CSpace X] [FirstCountableTopology X]
    [UltraconnectedSpace X] {U : Set (ℕ → X)} (h : IsScottOpenSpec U) : IsOpen U := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  choose a ha using fun i ↦ principal_basis (x i)
  have ha' (i n : ℕ) : saturation {a i n} ∈ 𝓝 (x i) :=
    (ha i).mem_iff.mpr ⟨n, Subset.rfl⟩
  by_contra hbad
  have misses (n : ℕ) : ∃ y ∉ U, ∀ i ≤ n, SpecLE (a i n) (y i) := by
    let W (i : ℕ) := interior (saturation {a i n})
    let O := (Finset.range (n+1) : Set ℕ).pi W
    have ho : IsOpen O := isOpen_set_pi (Finset.range _).finite_toSet fun _ _ ↦ isOpen_interior
    have hm : x ∈ O := fun i _ ↦ mem_interior_iff_mem_nhds.mpr (ha' i n)
    obtain ⟨y, hy, hy'⟩ := not_subset.mp (show ¬ O ⊆ U from fun hh ↦
      hbad (Filter.mem_of_superset (ho.mem_nhds hm) hh))
    refine ⟨y, hy', fun i hi ↦ ?_⟩
    simpa [saturation_singleton_eq] using
      (interior_subset (hy i (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))) :
        y i ∈ saturation {a i n})
  choose y hy hy' using misses
  choose b hb hb' using fun i ↦ finite_lower (a i 0) (fun n ↦ y n i) i
  let z (n i : ℕ) := if i ≤ n then a i n else b i
  have hmono {n m} (hnm : n ≤ m) : SpecLE (z n) (z m) := by
    apply le_pi.mpr
    intro i
    have hm : ∀ k ≤ m, SpecLE (a i k) (a i m) := by
      intro k hk
      simpa [saturation_singleton_eq] using
        (ha i).antitone hk (mem_saturation_singleton (a i m))
    dsimp [z]
    split_ifs with h₁ h₂
    · exact hm n hnm
    · omega
    · exact (hb i).trans (hm 0 (Nat.zero_le _))
    exact specLE_refl _
  have hd : DirectedOn SpecLE (range z) := by
    rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
    exact ⟨_, mem_range_self (max n m), hmono (le_max_left _ _), hmono (le_max_right _ _)⟩
  have hl : IsSpecLUB (range z) x := by
    constructor
    · rintro _ ⟨n, rfl⟩
      apply le_pi.mpr
      intro i
      have ht (k) : SpecLE (a i k) (x i) := by
        simpa only [saturation_singleton_eq, mem_ofPred_eq] using mem_of_mem_nhds (ha' i k)
      dsimp only [z]
      split
      · exact ht _
      exact (hb i).trans (ht _)
    intro u hu
    apply le_pi.mpr
    intro i
    apply specLE_iff_forall_isOpen.mpr
    intro V hv hm
    obtain ⟨n, hn⟩ := (ha i).mem_iff.mp (hv.mem_nhds hm)
    apply hn
    apply (ha i).antitone (le_max_left n i)
    simpa [z, le_max_right, saturation_singleton_eq] using
      le_pi.mp (hu _ (mem_range_self (max n i))) i
  obtain ⟨_, ⟨n, rfl⟩, hz⟩ := h.2 _ (range_nonempty _) hd _ hl hx
  apply hy n
  apply isSaturated_iff_forall_specLE.mp h.1 _ hz
  apply le_pi.mpr
  intro i
  dsimp only [z]
  split
  · exact hy' n i ‹_›
  exact hb' i n (by omega)

private theorem isScottOpenSpec_power (h : ScottTopologySpace X)
    {U : Set (ℕ → X)} (ho : IsOpen U) : IsScottOpenSpec U := by
  refine ⟨IsOpen.isSaturated ho, ?_⟩
  intro D hn hd s hs hu
  have hc : s ∈ closure D := by
    apply closure_of_directed_pi hn hd
    intro i
    apply mem_closure_iff.mpr
    intro V hv hsi
    obtain ⟨x, hx, hx'⟩ := ((h.isOpen_iff_isScottOpenSpec V).mp hv).2 _
      (hn.image fun f ↦ f i) (directed_image_spec (continuous_apply i) hd) _
      (lub_pi.mp hs i) hsi
    exact ⟨x, hx', hx⟩
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff.mp hc U ho hu
  exact ⟨x, hx', hx⟩

/-- A diagonal approximation, generalizing Lucas Wiman's argument in TBE-OP-5126.
The factor need not have a least element. -/
theorem scott_countablePower_of_firstCountable_cSpace (h : ScottTopologySpace X)
    (_ : FirstCountableTopology X) (_ : CSpace X) (_ : UltraconnectedSpace X) :
    ScottTopologySpace (ℕ → X) where
  isOpen_iff_isScottOpenSpec _ := ⟨isScottOpenSpec_power h, open_of_scott_cPower⟩

omit [TopologicalSpace X] in
private theorem const_lub {D : Set X} (hn : D.Nonempty) (y : Y) :
    IsSpecLUB ((fun _ ↦ y) '' D) y := by
  obtain ⟨d, hd⟩ := hn
  refine ⟨?_, fun z hz ↦ hz _ ⟨d, hd, rfl⟩⟩
  rintro _ ⟨_, -, rfl⟩
  exact specLE_refl _

private theorem scott_update {U : Set (ℕ → X)} (h : IsScottOpenSpec U)
    (x : ℕ → X) (i : ℕ) : IsScottOpenSpec (Function.update x i ⁻¹' U) := by
  apply h.preimage_of_lub (Function.update x i) (continuous_const.update i continuous_id)
  intro D hn s hs
  apply lub_pi.mpr
  intro j
  rw [image_image]
  by_cases hj : j = i
  · subst j
    simpa only [Function.update_self, image_id'] using hs
  simpa only [ne_eq, hj, not_false_eq_true, Function.update_of_ne] using const_lub hn (x j)

private theorem scott_update_section [CoreCompactSpace X] [ScottTopologySpace X]
    {U : Set (ℕ → X)} (h : IsScottOpenSpec U) (i : ℕ) (V : Set X) :
    IsScottOpenSpec {x | WayBelowOpen V {a | Function.update x i a ∈ U}} := by
  apply isScottOpenSpec_wayBelow (R := fun a x ↦ Function.update x i a ∈ U) _ _ V
  · exact fun x ↦ scott_update h x i
  · intro a
    apply h.preimage_of_lub (fun x ↦ Function.update x i a)
      (continuous_id.update i continuous_const)
    intro D hn s hs
    apply lub_pi.mpr
    intro j
    rw [image_image]
    by_cases hj : j = i
    · subst j
      simpa only [Function.update_self] using const_lub hn a
    simpa only [ne_eq, hj, not_false_eq_true, Function.update_of_ne] using lub_pi.mp hs j

private def pad (b : X) (n : ℕ) (x : ℕ → X) (i : ℕ) := if i < n then x i else b

private theorem open_pad [CoreCompactSpace X] [ScottTopologySpace X] (b : X) (n : ℕ)
    {U : Set (ℕ → X)} (h : IsScottOpenSpec U) : IsOpen (pad b n ⁻¹' U) := by
  induction n generalizing U with
  | zero =>
    have eq (x : ℕ → X) : pad b 0 x = fun _ ↦ b := by ext i; simp only [pad, not_lt_zero,
        ↓reduceIte]
    simp only [show pad b 0 = fun _ _ ↦ b from funext eq]
    by_cases he : (fun _ : ℕ ↦ b) ∈ U <;> simp [preimage, he]
  | succ n ih =>
    have he (x : ℕ → X) : pad b (n + 1) x = Function.update (pad b n x) n (x n) := by
      ext i
      by_cases hi : i = n
      · subst i; simp only [pad, lt_add_iff_pos_right, Order.lt_one_iff, ↓reduceIte,
          Function.update_self]
      simp only [pad, Order.lt_add_one_iff, le_iff_lt_or_eq, hi, or_false, ne_eq,
          not_false_eq_true, Function.update_of_ne]
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    let f : X → ℕ → X := Function.update (pad b n x) n
    have ho : IsOpen (f ⁻¹' U) := by
      apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
      exact scott_update h (pad b n x) n
    have hm : x n ∈ f ⁻¹' U := by
      change Function.update (pad b n x) n (x n) ∈ U
      rw [← he]
      exact hx
    obtain ⟨V, hv, hvx, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho _ hm
    have hA := ih (scott_update_section h n V)
    refine Filter.mem_of_superset (Filter.inter_mem (hA.mem_nhds hw)
      ((hv.preimage (continuous_apply n)).mem_nhds hvx)) ?_
    intro y hy
    rw [mem_preimage, he]
    exact hy.1.1 hy.2

/-- Finite truncations witness Scott openness in a countable power of a compact,
ultraconnected, core-compact Scott space. -/
theorem scott_countablePower_of_coreCompact (h : ScottTopologySpace X)
    (_ : CoreCompactSpace X) (_ : CompactSpace X) (_ : UltraconnectedSpace X) :
    ScottTopologySpace (ℕ → X) where
  isOpen_iff_isScottOpenSpec U := by
    refine ⟨isScottOpenSpec_power h, fun hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_⟩
    have : Nonempty X := ⟨x 0⟩
    obtain ⟨b, hb⟩ := exists_forall_specializes_of_compactSpace_of_ultraconnectedSpace (X := X)
    let z (n : ℕ) := pad b n x
    have hmono {m n} (hmn : m ≤ n) : SpecLE (z m) (z n) := by
      apply le_pi.mpr
      intro i
      dsimp only [pad, z]
      split_ifs
      · exact specLE_refl _
      · omega
      · exact specLE_iff_specializes.mpr (hb _)
      exact specLE_refl _
    have hd : DirectedOn SpecLE (range z) := by
      rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
      exact ⟨_, mem_range_self (max n m), hmono (le_max_left _ _), hmono (le_max_right _ _)⟩
    have hl (n) (y : ℕ → X) : SpecLE (pad b n y) y := by
      apply le_pi.mpr
      intro i
      unfold pad
      split
      · exact specLE_refl _
      exact specLE_iff_specializes.mpr (hb _)
    have hs : IsSpecLUB (range z) x := by
      refine ⟨?_, fun u hub ↦ le_pi.mpr fun i ↦ ?_⟩
      · rintro _ ⟨n, rfl⟩
        exact hl n x
      simpa [z, pad] using le_pi.mp (hub _ (mem_range_self (i+1))) i
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hu.2 _ (range_nonempty _) hd _ hs hx
    exact Filter.mem_of_superset ((open_pad b n hu).mem_nhds hn)
      fun y hy ↦ isSaturated_iff_forall_specLE.mp hu.1 _ hy _ (hl n y)

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Operators.UniqueSequentialLimitsPower
section _Consolidated_008

/-!
# Unique sequential limits in products

Every product of spaces with unique sequential limits has unique sequential limits.
For a power indexed by a nonempty type, the converse follows from the diagonal map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Topology

namespace TopologyByExample

/-- In a product, uniqueness of sequential limits can be checked coordinatewise. -/
theorem uniqueSequentialLimitsSpace_pi {ι : Type*} {Y : ι → Type*}
    [∀ i, TopologicalSpace (Y i)] [∀ i, UniqueSequentialLimitsSpace (Y i)] :
    UniqueSequentialLimitsSpace (∀ i, Y i) := by
  refine ⟨fun {u a b} ha hb ↦ funext fun i ↦ ?_⟩
  exact UniqueSequentialLimitsSpace.eq_of_tendsto
    (tendsto_pi_nhds.mp ha i) (tendsto_pi_nhds.mp hb i)

/-- A power with a nonempty index set has unique sequential limits exactly when its base does. -/
theorem uniqueSequentialLimitsSpace_power_iff {ι X : Type*} [Nonempty ι] [TopologicalSpace X] :
    UniqueSequentialLimitsSpace (ι → X) ↔ UniqueSequentialLimitsSpace X := by
  refine ⟨fun h ↦ ⟨fun {u a b} ha hb ↦ ?_⟩, fun _ ↦ uniqueSequentialLimitsSpace_pi⟩
  have hd : Continuous (fun x : X ↦ fun _ : ι ↦ x) := continuous_pi fun _ ↦ continuous_id
  have he := h.eq_of_tendsto ((hd.tendsto a).comp ha) ((hd.tendsto b).comp hb)
  exact congrFun he (Classical.arbitrary ι)

/-- A countable power has unique sequential limits exactly when its base does. -/
theorem uniqueSequentialLimitsSpace_pi_nat_iff {X : Type*} [TopologicalSpace X] :
    UniqueSequentialLimitsSpace (ℕ → X) ↔ UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_power_iff

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Operators.WedgeDomain
section _Consolidated_009

/-!
# Domain-theoretic properties of a closed-point wedge

Irreducible and directed sets lie in one closed arm. Compact saturated sets
have compact saturated traces in both arms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

namespace WedgeAt

private theorem in_arm {S A B : Set Z} (hi : IsPreirreducible S)
    (ha : IsClosed A) (hb : IsClosed B) (he : A ∪ B = univ) : S ⊆ A ∨ S ⊆ B := by
  by_contra! h
  obtain ⟨x, hx, hx'⟩ := not_subset.mp h.1
  obtain ⟨y, hy, hy'⟩ := not_subset.mp h.2
  obtain ⟨z, _, hz, hz'⟩ :=
    hi Aᶜ Bᶜ ha.isOpen_compl hb.isOpen_compl ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  exact (show z ∈ A ∪ B by rw [he]; trivial).elim hz hz'

private theorem generic [SoberSpace X] {f : X → Z} {r : Z → X}
    (hf : Continuous f) (hr : Continuous r) (hinv : Function.LeftInverse r f)
    {S : Set Z} (hi : IsIrreducible S) (hc : IsClosed S) (hs : S ⊆ range f) :
    ∃ z, IsGenericPoint z S := by
  obtain ⟨x, hx⟩ := QuasiSober.sober (hi.image r hr.continuousOn).closure isClosed_closure
  have he : f '' (r '' S) = S := by
    rw [image_image]
    refine (image_congr (g := id) ?_).trans (image_id S)
    intro z hz
    obtain ⟨y, rfl⟩ := hs hz
    exact congrArg f (hinv y)
  exact ⟨f x, by simpa only [closure_image_closure hf, he, hc.closure_eq] using hx.image hf⟩

private theorem lub [DSpace X] {f : X → Z} {r : Z → X}
    (hf : Continuous f) (hr : Continuous r) {D : Set Z}
    (hne : D.Nonempty) (hd : DirectedOn SpecLE D) (he : ∀ z ∈ D, f (r z) = z) :
    ∃ s, IsSpecLUB D s ∧ s ∈ closure D := by
  have hd' : DirectedOn SpecLE (r '' D) := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, hzx, hzy⟩ := hd x hx y hy
    exact ⟨_, mem_image_of_mem _ hz, hzx.map hr, hzy.map hr⟩
  obtain ⟨x, hx, hc⟩ := DSpace.exists_lub_and_mem_closure _ (hne.image r) hd'
  have hm : f x ∈ closure D := by
    apply closure_mono (s := f '' (r '' D)) _ (image_closure_subset_closure_image hf
      (mem_image_of_mem f hc))
    rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
    rwa [he z hz]
  refine ⟨_, ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, hm⟩
  · simpa only [he z hz] using (hx.1 (r z) (mem_image_of_mem r hz)).map hf
  · exact closure_minimal (show D ⊆ closure {u} from fun z hz ↦ hu z hz) isClosed_closure hm

private theorem saturated {f : X → Z} (hf : Continuous f) {K : Set Z}
    (hs : IsSaturated K) : IsSaturated (f ⁻¹' K) :=
  isSaturated_iff_forall_specLE.mpr fun _ hx _ hy ↦
    isSaturated_iff_forall_specLE.mp hs _ hx _ (hy.map hf)

private theorem trace [WellFilteredSpace X] {f : X → Z} (hf : IsClosedEmbedding f)
    {F : Set (Set Z)} (hn : F.Nonempty) (hd : DirectedOn (· ⊇ ·) F)
    (hk : ∀ K ∈ F, IsCompact K ∧ IsSaturated K) {U : Set Z}
    (ho : IsOpen U) (hu : ⋂₀ F ⊆ U) : ∃ K ∈ F, f ⁻¹' K ⊆ f ⁻¹' U := by
  have hd' : DirectedOn (· ⊇ ·) (preimage f '' F) := by
    rintro _ ⟨A, ha, rfl⟩ _ ⟨B, hb, rfl⟩
    obtain ⟨C, hc, hca, hcb⟩ := hd A ha B hb
    exact ⟨_, mem_image_of_mem _ hc, preimage_mono hca, preimage_mono hcb⟩
  have hk' : ∀ K ∈ preimage f '' F, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨K, hK, rfl⟩
    exact ⟨hf.isCompact_preimage (hk K hK).1, saturated hf.continuous (hk K hK).2⟩
  obtain ⟨_, ⟨K, hK, rfl⟩, hsub⟩ := WellFilteredSpace.exists_subset_of_sInter_subset _
    (hn.image _) hd' hk' _ (ho.preimage hf.continuous)
    (fun _ hx ↦ hu fun _ hK ↦ hx _ (mem_image_of_mem _ hK))
  exact ⟨K, hK, hsub⟩

private theorem compact_trace [CoherentSpace X] {f : X → Z} (hf : IsClosedEmbedding f)
    {K L : Set Z} (hk : IsCompact K) (hs : IsSaturated K) (hl : IsCompact L)
    (ht : IsSaturated L) : IsCompact ((K ∩ L) ∩ range f) := by
  rw [← image_preimage_eq_inter_range, preimage_inter]
  exact (CoherentSpace.isCompact_inter _ _ (hf.isCompact_preimage hk)
    (saturated hf.continuous hs) (hf.isCompact_preimage hl)
    (saturated hf.continuous ht)).image hf.continuous

variable {x : X} {y : Y} (hx : IsClosed ({x} : Set X)) (hy : IsClosed ({y} : Set Y))

include hx hy in
/-- Sobriety of a wedge at closed points. -/
theorem soberSpace_iff : SoberSpace (WedgeAt X Y x y) ↔ SoberSpace X ∧ SoberSpace Y := by
  have hL := isClosedEmbedding_inl (x₀ := x) hy
  have hR := isClosedEmbedding_inr (y₀ := y) hx
  constructor
  · intro h
    exact ⟨soberSpace_of_retract _ _ hL.continuous continuous_retractLeft retractLeft_inl,
      soberSpace_of_retract _ _ hR.continuous continuous_retractRight retractRight_inr⟩
  rintro ⟨hX, hY⟩
  refine { toT0Space := (t0Space_iff hx hy).mpr ⟨hX.toT0Space, hY.toT0Space⟩, sober := ?_ }
  intro F hi hc
  rcases in_arm hi.2 hL.isClosed_range hR.isClosed_range range_inl_union_range_inr with h | h
  · exact generic hL.continuous continuous_retractLeft retractLeft_inl hi hc h
  · exact generic hR.continuous continuous_retractRight retractRight_inr hi hc h

include hx hy in
/-- Directed completeness with convergence on a wedge at closed points. -/
theorem dSpace_iff : DSpace (WedgeAt X Y x y) ↔ DSpace X ∧ DSpace Y := by
  have hL := isClosedEmbedding_inl (x₀ := x) hy
  have hR := isClosedEmbedding_inr (y₀ := y) hx
  constructor
  · intro h
    obtain ⟨hl, hr⟩ := (t0Space_iff hx hy).mp h.t0
    exact ⟨⟨hl, fun _ hn hd ↦ lub continuous_retractLeft hL.continuous hn hd
      fun _ _ ↦ retractLeft_inl _⟩, ⟨hr, fun _ hn hd ↦
      lub continuous_retractRight hR.continuous hn hd fun _ _ ↦ retractRight_inr _⟩⟩
  rintro ⟨hX, hY⟩
  refine ⟨(t0Space_iff hx hy).mpr ⟨hX.t0, hY.t0⟩, fun D hn hd ↦ ?_⟩
  have hi : IsPreirreducible D := by
    rintro U V hu hv ⟨a, ha, ha'⟩ ⟨b, hb, hb'⟩
    obtain ⟨z, hz, haz, hbz⟩ := hd a ha b hb
    exact ⟨z, hz, specLE_iff_forall_isOpen.mp haz _ hu ha',
      specLE_iff_forall_isOpen.mp hbz _ hv hb'⟩
  rcases in_arm hi hL.isClosed_range hR.isClosed_range range_inl_union_range_inr with h | h
  · refine lub hL.continuous continuous_retractLeft hn hd fun z hz ↦ ?_
    obtain ⟨a, rfl⟩ := h hz
    rw [retractLeft_inl]
  · refine lub hR.continuous continuous_retractRight hn hd fun z hz ↦ ?_
    obtain ⟨a, rfl⟩ := h hz
    rw [retractRight_inr]

include hx hy in
/-- Well-filteredness of a wedge at closed points. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (WedgeAt X Y x y) ↔ WellFilteredSpace X ∧ WellFilteredSpace Y := by
  have hL := isClosedEmbedding_inl (x₀ := x) hy
  have hR := isClosedEmbedding_inr (y₀ := y) hx
  constructor
  · intro h
    exact ⟨wellFilteredSpace_of_retract _ _ hL.continuous continuous_retractLeft retractLeft_inl,
      wellFilteredSpace_of_retract _ _ hR.continuous continuous_retractRight retractRight_inr⟩
  rintro ⟨hX, hY⟩
  refine ⟨fun F hn hd hk U ho hu ↦ ?_⟩
  obtain ⟨A, ha, ha'⟩ := trace hL hn hd hk ho hu
  obtain ⟨B, hb, hb'⟩ := trace hR hn hd hk ho hu
  obtain ⟨C, hc, hca, hcb⟩ := hd A ha B hb
  refine ⟨C, hc, fun z hz ↦ ?_⟩
  have h : z ∈ range inl ∪ range inr := by rw [range_inl_union_range_inr]; trivial
  rcases h with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · exact ha' (hca hz)
  · exact hb' (hcb hz)

include hx hy in
/-- The intersection of compact saturated sets is compact on each of the two closed arms. -/
theorem coherentSpace [CoherentSpace X] [CoherentSpace Y] : CoherentSpace (WedgeAt X Y x y) where
  isCompact_inter K L hk hs hl ht := by
    have hL := isClosedEmbedding_inl (x₀ := x) hy
    have hR := isClosedEmbedding_inr (y₀ := y) hx
    have h := (compact_trace hL hk hs hl ht).union (compact_trace hR hk hs hl ht)
    rwa [← inter_union_distrib_left, range_inl_union_range_inr, inter_univ] at h

end WedgeAt

namespace ClosedPointWedge

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- A closed-point wedge is sober exactly when both summands are. -/
theorem soberSpace_iff : SoberSpace (ClosedPointWedge X Y) ↔ SoberSpace X ∧ SoberSpace Y :=
  (Homeomorph.soberSpace_iff equivWedgeAt).trans
    (WedgeAt.soberSpace_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is a d-space exactly when both summands are. -/
theorem dSpace_iff : DSpace (ClosedPointWedge X Y) ↔ DSpace X ∧ DSpace Y :=
  (Homeomorph.dSpace_iff equivWedgeAt).trans
    (WedgeAt.dSpace_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge is well-filtered exactly when both summands are. -/
theorem wellFilteredSpace_iff :
    WellFilteredSpace (ClosedPointWedge X Y) ↔ WellFilteredSpace X ∧ WellFilteredSpace Y :=
  (Homeomorph.wellFilteredSpace_iff equivWedgeAt).trans
    (WedgeAt.wellFilteredSpace_iff (isClosed_canonicalBasepoint hX)
      (isClosed_canonicalBasepoint hY))

/-- A closed-point wedge of coherent spaces is coherent. -/
theorem coherentSpace [CoherentSpace X] [CoherentSpace Y] :
    CoherentSpace (ClosedPointWedge X Y) :=
  (Homeomorph.coherentSpace_iff equivWedgeAt).mpr
    (WedgeAt.coherentSpace (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

end ClosedPointWedge

end TopologyByExample

end
end _Consolidated_009
