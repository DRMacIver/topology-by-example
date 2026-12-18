/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CHBouquetProfiles
public import TopologyByExample.Spaces.CofiniteChains
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces
public import TopologyByExample.Spaces.TightNovak
public import TopologyByExample.Theorems.CorkscrewMillerMainClosures
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for Balogh, Cantor, bouquet, Novak, and cofinite-chain spaces

This file proves remaining main-property values for the base spaces in
`TopologyByExample.Spaces.BaloghSpaces`, `TopologyByExample.Spaces.CompactCantorBiconnected`,
`TopologyByExample.Spaces.HausdorffNormalCompactParacompactSpaces`,
`TopologyByExample.Spaces.CHBouquetProfiles`, `TopologyByExample.Spaces.TightNovak`, and
`TopologyByExample.Spaces.CofiniteChains`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.MainClosures

/-! ### 1. `CofiniteChains` -/

section CofiniteChains

/-- Every subset of `glueStar n` in `CofiniteChain α` is compact. -/
theorem cofiniteChain_isCompact_of_subset_glueStar {α : Type*} (n : ℤ)
    {K : Set (CofiniteChain α)} (hK : K ⊆ CofiniteChain.glueStar n) : IsCompact K := by
  classical
  refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hKcov ↦ ?_
  have hlink (m : ℤ) : ∃ s : Finset ι, (K ∩ CofiniteChain.linkInterior m) ⊆ ⋃ i ∈ s, U i := by
    by_cases hne : (K ∩ CofiniteChain.linkInterior m).Nonempty
    · obtain ⟨x, hxK, a, rfl⟩ := hne
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hKcov hxK)
      have hfin : {b : α | CofiniteChain.link m b ∉ U i₀}.Finite :=
        (hUo i₀).2 m a hi₀
      let rem : Set (CofiniteChain α) := (K ∩ CofiniteChain.linkInterior m) \ U i₀
      have hrem_fin : rem.Finite := by
        refine (hfin.image (CofiniteChain.link m)).subset ?_
        rintro _ ⟨⟨_, b, rfl⟩, hbU⟩
        exact ⟨b, hbU, rfl⟩
      have hpick : ∀ y : rem, ∃ i : ι, y.val ∈ U i :=
        fun y ↦ mem_iUnion.mp (hKcov y.property.1.1)
      choose f hf using hpick
      have : Fintype rem := hrem_fin.fintype
      refine ⟨insert i₀ (Finset.univ.image f), ?_⟩
      intro y hy
      by_cases hy0 : y ∈ U i₀
      · exact mem_biUnion (Finset.mem_insert_self i₀ _) hy0
      · exact mem_biUnion
          (Finset.mem_insert_of_mem (Finset.mem_image_of_mem f (Finset.mem_univ ⟨y, hy, hy0⟩)))
          (hf ⟨y, hy, hy0⟩)
    · rw [not_nonempty_iff_eq_empty] at hne
      exact ⟨∅, by simp only [hne, Finset.notMem_empty, iUnion_of_empty, iUnion_empty, Std.le_refl]⟩
  obtain ⟨s₁, hs₁⟩ := hlink (n - 1)
  obtain ⟨s₂, hs₂⟩ := hlink n
  by_cases hg : CofiniteChain.glue n ∈ K
  · obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hKcov hg)
    refine ⟨insert i₀ (s₁ ∪ s₂), fun x hx ↦ ?_⟩
    rcases hK hx with rfl | ⟨a, rfl | rfl⟩
    · exact mem_biUnion (Finset.mem_insert_self i₀ _) hi₀
    · have hmem := hs₁ ⟨hx, a, rfl⟩
      rw [mem_iUnion₂] at hmem ⊢
      obtain ⟨i, hi, hxi⟩ := hmem
      exact ⟨i, Finset.mem_insert_of_mem (Finset.mem_union_left _ hi), hxi⟩
    · have hmem := hs₂ ⟨hx, a, rfl⟩
      rw [mem_iUnion₂] at hmem ⊢
      obtain ⟨i, hi, hxi⟩ := hmem
      exact ⟨i, Finset.mem_insert_of_mem (Finset.mem_union_right _ hi), hxi⟩
  · refine ⟨s₁ ∪ s₂, fun x hx ↦ ?_⟩
    rcases hK hx with rfl | ⟨a, rfl | rfl⟩
    · exact (hg hx).elim
    · have hmem := hs₁ ⟨hx, a, rfl⟩
      rw [mem_iUnion₂] at hmem ⊢
      obtain ⟨i, hi, hxi⟩ := hmem
      exact ⟨i, Finset.mem_union_left _ hi, hxi⟩
    · have hmem := hs₂ ⟨hx, a, rfl⟩
      rw [mem_iUnion₂] at hmem ⊢
      obtain ⟨i, hi, hxi⟩ := hmem
      exact ⟨i, Finset.mem_union_right _ hi, hxi⟩

/-- Every `CofiniteChain α` is locally compact. -/
theorem cofiniteChain_locallyCompactSpace {α : Type*} :
    LocallyCompactSpace (CofiniteChain α) := by
  refine ⟨fun x l hl ↦ ?_⟩
  obtain ⟨U, hUl, hUo, hUx⟩ := mem_nhds_iff.mp hl
  cases x with
  | glue n =>
    refine ⟨U ∩ CofiniteChain.glueStar n,
      (hUo.inter (CofiniteChain.isOpen_glueStar n)).mem_nhds ⟨hUx, Or.inl rfl⟩,
      inter_subset_left.trans hUl,
      cofiniteChain_isCompact_of_subset_glueStar n inter_subset_right⟩
  | link n a =>
    refine ⟨U ∩ CofiniteChain.glueStar n,
      (hUo.inter (CofiniteChain.isOpen_glueStar n)).mem_nhds ⟨hUx, Or.inr ⟨a, Or.inr rfl⟩⟩,
      inter_subset_left.trans hUl,
      cofiniteChain_isCompact_of_subset_glueStar n inter_subset_right⟩

/-- Every `CofiniteChain α` is locally relatively compact: the closure of `glueStar n` lies in
`glueStar (n - 1) ∪ glueStar n ∪ glueStar (n + 1)`, hence is compact. -/
theorem cofiniteChain_locallyRelativelyCompactSpace {α : Type*} :
    LocallyRelativelyCompactSpace (CofiniteChain α) := by
  refine ⟨fun x ↦ ?_⟩
  have hcl_comp (n : ℤ) : IsCompact (closure (CofiniteChain.glueStar (α := α) n)) := by
    let S : Set (CofiniteChain α) := closure (CofiniteChain.glueStar n)
    have hsub : S ⊆ CofiniteChain.glueStar (n - 1) ∪ CofiniteChain.glueStar n ∪
        CofiniteChain.glueStar (n + 1) := by
      intro y hy
      cases y with
      | glue m =>
        by_cases h1 : m = n - 1
        · subst h1; exact Or.inl (Or.inl (Or.inl rfl))
        · by_cases h2 : m = n
          · subst h2; exact Or.inl (Or.inr (Or.inl rfl))
          · by_cases h3 : m = n + 1
            · subst h3; exact Or.inr (Or.inl rfl)
            · exfalso
              obtain ⟨z, hzm, hzn⟩ := mem_closure_iff.mp hy (CofiniteChain.glueStar m)
                (CofiniteChain.isOpen_glueStar m) (Or.inl rfl)
              cases z with
              | glue k =>
                simp only [CofiniteChain.glueStar, mem_ofPred_eq, CofiniteChain.glue.injEq,
                  reduceCtorEq, or_false, exists_false] at hzm hzn
                omega
              | link k a =>
                simp only [CofiniteChain.glueStar, mem_ofPred_eq, reduceCtorEq,
                  CofiniteChain.link.injEq, false_or] at hzm hzn
                omega
      | link m a =>
        by_cases h1 : m = n - 1
        · subst h1; exact Or.inl (Or.inr (Or.inr ⟨a, Or.inl rfl⟩))
        · by_cases h2 : m = n
          · subst h2; exact Or.inl (Or.inr (Or.inr ⟨a, Or.inr rfl⟩))
          · exfalso
            let U : Set (CofiniteChain α) :=
              CofiniteChain.glueStar m ∩ CofiniteChain.glueStar (m + 1)
            have hUo : IsOpen U :=
              (CofiniteChain.isOpen_glueStar m).inter (CofiniteChain.isOpen_glueStar (m + 1))
            have hyU : CofiniteChain.link m a ∈ U :=
              ⟨Or.inr ⟨a, Or.inr rfl⟩, Or.inr ⟨a, Or.inl (by rw [add_sub_cancel_right])⟩⟩
            obtain ⟨z, ⟨hzm, hzm1⟩, hzn⟩ := mem_closure_iff.mp hy U hUo hyU
            cases z with
            | glue k =>
              simp only [CofiniteChain.glueStar, mem_ofPred_eq, CofiniteChain.glue.injEq,
                reduceCtorEq, or_false, exists_false] at hzm hzm1
              omega
            | link k b =>
              simp only [CofiniteChain.glueStar, mem_ofPred_eq, reduceCtorEq,
                CofiniteChain.link.injEq, false_or] at hzm hzm1 hzn
              omega
    have heq : S = (S ∩ CofiniteChain.glueStar (n - 1)) ∪ (S ∩ CofiniteChain.glueStar n) ∪
        (S ∩ CofiniteChain.glueStar (n + 1)) := by
      ext y; constructor
      · intro hyS
        rcases hsub hyS with (h | h) | h
        · exact Or.inl (Or.inl ⟨hyS, h⟩)
        · exact Or.inl (Or.inr ⟨hyS, h⟩)
        · exact Or.inr ⟨hyS, h⟩
      · rintro ((⟨h, _⟩ | ⟨h, _⟩) | ⟨h, _⟩) <;> exact h
    change IsCompact S
    rw [heq]
    exact ((cofiniteChain_isCompact_of_subset_glueStar (n - 1) inter_subset_right).union
      (cofiniteChain_isCompact_of_subset_glueStar n inter_subset_right)).union
      (cofiniteChain_isCompact_of_subset_glueStar (n + 1) inter_subset_right)
  cases x with
  | glue n =>
    exact ⟨CofiniteChain.glueStar n, CofiniteChain.isOpen_glueStar n, Or.inl rfl, hcl_comp n⟩
  | link n a =>
    exact ⟨CofiniteChain.glueStar n, CofiniteChain.isOpen_glueStar n, Or.inr ⟨a, Or.inr rfl⟩,
      hcl_comp n⟩

/-- Every `CofiniteChain α` is σ-compact. -/
theorem cofiniteChain_sigmaCompactSpace {α : Type*} :
    SigmaCompactSpace (CofiniteChain α) := by
  refine ⟨⟨fun n ↦ CofiniteChain.glueStar (Equiv.intEquivNat.symm n),
    fun n ↦ cofiniteChain_isCompact_of_subset_glueStar _ subset_rfl, ?_⟩⟩
  refine eq_univ_of_forall fun x ↦ ?_
  cases x with
  | glue m =>
    refine mem_iUnion.mpr ⟨Equiv.intEquivNat m, ?_⟩
    rw [Equiv.symm_apply_apply]
    exact Or.inl rfl
  | link m a =>
    refine mem_iUnion.mpr ⟨Equiv.intEquivNat m, ?_⟩
    rw [Equiv.symm_apply_apply]
    exact Or.inr ⟨a, Or.inr rfl⟩

/-- Every `CofiniteChain α` is coherent: every subset of a compact set is compact. -/
theorem cofiniteChain_coherentSpace {α : Type*} :
    CoherentSpace (CofiniteChain α) := by
  refine ⟨fun K₁ K₂ hK₁ _ _ _ ↦ ?_⟩
  have hcov : K₁ ⊆ ⋃ n : ℤ, CofiniteChain.glueStar (α := α) n := fun x _ ↦ by
    cases x with
    | glue n => exact mem_iUnion.mpr ⟨n, Or.inl rfl⟩
    | link n a => exact mem_iUnion.mpr ⟨n, Or.inr ⟨a, Or.inr rfl⟩⟩
  obtain ⟨s, hs⟩ := hK₁.elim_finite_subcover (CofiniteChain.glueStar (α := α))
    CofiniteChain.isOpen_glueStar hcov
  have heq : K₁ ∩ K₂ = ⋃ n ∈ s, (K₁ ∩ K₂) ∩ CofiniteChain.glueStar n := by
    ext x
    simp only [mem_iUnion, mem_inter_iff]
    constructor
    · intro ⟨hx1, hx2⟩
      obtain ⟨n, hns, hxn⟩ := mem_iUnion₂.mp (hs hx1)
      exact ⟨n, hns, ⟨hx1, hx2⟩, hxn⟩
    · rintro ⟨_, _, hx, _⟩
      exact hx
  rw [heq]
  exact s.isCompact_biUnion fun n _ ↦
    cofiniteChain_isCompact_of_subset_glueStar n inter_subset_right

/-- For infinite `α`, `CofiniteChain α` fails unique sequential limits. -/
theorem cofiniteChain_not_uniqueSequentialLimitsSpace {α : Type*} [Infinite α] :
    ¬UniqueSequentialLimitsSpace (CofiniteChain α) := by
  intro hUS
  let e : ℕ ↪ α := Infinite.natEmbedding α
  let u : ℕ → CofiniteChain α := fun k ↦ CofiniteChain.link 0 (e k)
  have ht0 : Tendsto u atTop (𝓝 (CofiniteChain.glue 0)) := by
    rw [tendsto_nhds]
    intro U hUo h0U
    have hfin : {a : α | CofiniteChain.link 0 a ∉ U}.Finite := (hUo.1 0 h0U).2
    have hpre : (e ⁻¹' {a : α | CofiniteChain.link 0 a ∉ U}).Finite :=
      hfin.preimage e.injective.injOn
    obtain ⟨N, hN⟩ := hpre.bddAbove
    refine eventually_atTop.mpr ⟨N + 1, fun k hk ↦ ?_⟩
    by_contra hnot
    have : k ≤ N := hN hnot
    omega
  have ht1 : Tendsto u atTop (𝓝 (CofiniteChain.glue 1)) := by
    rw [tendsto_nhds]
    intro U hUo h1U
    have hfin : {a : α | CofiniteChain.link 0 a ∉ U}.Finite := by
      simpa only [sub_self] using (hUo.1 1 h1U).1
    have hpre : (e ⁻¹' {a : α | CofiniteChain.link 0 a ∉ U}).Finite :=
      hfin.preimage e.injective.injOn
    obtain ⟨N, hN⟩ := hpre.bddAbove
    refine eventually_atTop.mpr ⟨N + 1, fun k hk ↦ ?_⟩
    by_contra hnot
    have : k ≤ N := hN hnot
    omega
  have heq : (CofiniteChain.glue 0 : CofiniteChain α) = CofiniteChain.glue 1 :=
    hUS.eq_of_tendsto ht0 ht1
  have : (0 : ℤ) = 1 := CofiniteChain.glue.inj heq
  omega

/-- For infinite `α`, `CofiniteChain α` is not anticompact. -/
theorem cofiniteChain_not_anticompactSpace {α : Type*} [Infinite α] :
    ¬AnticompactSpace (CofiniteChain α) := by
  intro hAC
  have hK : IsCompact (CofiniteChain.linkInterior (α := α) 0) :=
    cofiniteChain_isCompact_of_subset_glueStar 0 fun x ⟨a, ha⟩ ↦ ha ▸ Or.inr ⟨a, Or.inr rfl⟩
  have hfin := hAC.finite_of_isCompact _ hK
  have hinj : Function.Injective (CofiniteChain.link (α := α) 0) :=
    fun _ _ h ↦ (CofiniteChain.link.inj h).2
  have hinf : (CofiniteChain.linkInterior (α := α) 0).Infinite := by
    have : CofiniteChain.linkInterior (α := α) 0 = range (CofiniteChain.link 0) := by
      ext x; simp only [CofiniteChain.linkInterior, mem_ofPred_eq, mem_range, eq_comm]
    rw [this]
    exact infinite_range_of_injective hinj
  exact hinf hfin

/-- For infinite `α`, `CofiniteChain α` is not semiregular. -/
theorem cofiniteChain_not_semiregularSpace {α : Type*} [Infinite α] :
    ¬SemiregularSpace (CofiniteChain α) := by
  intro hSR
  obtain ⟨a₀, a₁, hne⟩ := exists_pair_ne α
  let U : Set (CofiniteChain α) := CofiniteChain.linkInterior 0 \ {CofiniteChain.link 0 a₀}
  have hUo : IsOpen U := (CofiniteChain.isOpen_linkInterior 0).sdiff isClosed_singleton
  have ha₁ : CofiniteChain.link 0 a₁ ∈ U :=
    ⟨⟨a₁, rfl⟩, fun h ↦ hne ((CofiniteChain.link.inj h).2).symm⟩
  obtain ⟨W, hWreg, ha₁W, hWU⟩ :=
    hSR.isTopologicalBasis.exists_subset_of_mem_open ha₁ hUo
  have hWo : IsOpen W := by
    rw [← hWreg]
    exact isOpen_interior
  have hsub : CofiniteChain.linkInterior (α := α) 0 ⊆ closure W := by
    rintro _ ⟨b, rfl⟩
    rw [mem_closure_iff]
    intro V hVo hbV
    have hfin1 : {c : α | CofiniteChain.link 0 c ∉ V}.Finite := hVo.2 0 b hbV
    have hfin2 : {c : α | CofiniteChain.link 0 c ∉ W}.Finite := hWo.2 0 a₁ ha₁W
    obtain ⟨c, hc⟩ := (hfin1.union hfin2).infinite_compl.nonempty
    exact ⟨CofiniteChain.link 0 c, not_not.mp fun h ↦ hc (Or.inl h),
      not_not.mp fun h ↦ hc (Or.inr h)⟩
  have ha₀W : CofiniteChain.link 0 a₀ ∈ W := by
    rw [← hWreg]
    exact interior_maximal hsub (CofiniteChain.isOpen_linkInterior 0) ⟨a₀, rfl⟩
  exact (hWU ha₀W).2 rfl

/-- For infinite `α`, `CofiniteChain α` is separable. -/
theorem cofiniteChain_separableSpace {α : Type*} [Infinite α] :
    TopologicalSpace.SeparableSpace (CofiniteChain α) := by
  let e : ℕ ↪ α := Infinite.natEmbedding α
  let D : Set (CofiniteChain α) := range fun p : ℤ × ℕ ↦ CofiniteChain.link p.1 (e p.2)
  refine ⟨⟨D, countable_range _, fun x ↦ ?_⟩⟩
  rw [mem_closure_iff]
  intro U hUo hxU
  cases x with
  | glue n =>
    have hfin : {a : α | CofiniteChain.link n a ∉ U}.Finite := (hUo.1 n hxU).2
    have hpre : (e ⁻¹' {a : α | CofiniteChain.link n a ∉ U}).Finite :=
      hfin.preimage e.injective.injOn
    obtain ⟨k, hk⟩ := hpre.infinite_compl.nonempty
    exact ⟨CofiniteChain.link n (e k), not_not.mp hk, ⟨(n, k), rfl⟩⟩
  | link n a =>
    have hfin : {b : α | CofiniteChain.link n b ∉ U}.Finite := hUo.2 n a hxU
    have hpre : (e ⁻¹' {b : α | CofiniteChain.link n b ∉ U}).Finite :=
      hfin.preimage e.injective.injOn
    obtain ⟨k, hk⟩ := hpre.infinite_compl.nonempty
    exact ⟨CofiniteChain.link n (e k), not_not.mp hk, ⟨(n, k), rfl⟩⟩

/-- For any `α`, `CofiniteChain α` is Fréchet–Urysohn. -/
theorem cofiniteChain_frechetUrysohnSpace {α : Type*} :
    FrechetUrysohnSpace (CofiniteChain α) := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ hxA, tendsto_const_nhds⟩
  · have hlink_seq (m : ℤ) (hinf : {a : α | CofiniteChain.link m a ∈ A}.Infinite)
        (hlim : ∀ U : Set (CofiniteChain α), IsOpen U → x ∈ U →
          {a : α | CofiniteChain.link m a ∉ U}.Finite) :
        ∃ u : ℕ → CofiniteChain α, (∀ n, u n ∈ A) ∧ Tendsto u atTop (𝓝 x) := by
      have : Infinite {a : α // CofiniteChain.link m a ∈ A} := hinf.to_subtype
      let e : ℕ ↪ {a : α // CofiniteChain.link m a ∈ A} := Infinite.natEmbedding _
      refine ⟨fun k ↦ CofiniteChain.link m (e k).val, fun k ↦ (e k).property, ?_⟩
      rw [tendsto_nhds]
      intro U hUo hxU
      have hfin := hlim U hUo hxU
      have hpre : ((fun k ↦ (e k).val) ⁻¹' {a : α | CofiniteChain.link m a ∉ U}).Finite :=
        hfin.preimage (Subtype.val_injective.comp e.injective).injOn
      obtain ⟨N, hN⟩ := hpre.bddAbove
      refine eventually_atTop.mpr ⟨N + 1, fun k hk ↦ ?_⟩
      by_contra hnot
      have : k ≤ N := hN hnot
      omega
    cases x with
    | link n a =>
      have hinf : {b : α | CofiniteChain.link n b ∈ A}.Infinite := by
        by_contra hfin
        rw [Set.not_infinite] at hfin
        let U : Set (CofiniteChain α) := CofiniteChain.linkInterior n \ A
        have hUo : IsOpen U := by
          refine ⟨fun m hm ↦ ?_, fun m b hm ↦ ?_⟩
          · rcases hm.1 with ⟨_, h⟩; cases h
          · rcases hm.1 with ⟨_, h⟩
            have hmn : m = n := (CofiniteChain.link.inj h).1
            subst hmn
            refine hfin.subset fun c hc ↦ ?_
            by_contra hcA
            exact hc ⟨⟨c, rfl⟩, hcA⟩
        have hmem := mem_closure_iff.mp hx U hUo ⟨⟨a, rfl⟩, hxA⟩
        obtain ⟨_, ⟨_, hyA⟩, hyA'⟩ := hmem
        exact hyA hyA'
      exact hlink_seq n hinf fun U hUo hxU ↦ hUo.2 n a hxU
    | glue n =>
      by_cases h1 : {a : α | CofiniteChain.link (n - 1) a ∈ A}.Infinite
      · exact hlink_seq (n - 1) h1 fun U hUo hxU ↦ (hUo.1 n hxU).1
      · by_cases h2 : {a : α | CofiniteChain.link n a ∈ A}.Infinite
        · exact hlink_seq n h2 fun U hUo hxU ↦ (hUo.1 n hxU).2
        · exfalso
          rw [Set.not_infinite] at h1 h2
          let U : Set (CofiniteChain α) := CofiniteChain.glueStar n \ A
          have hUo : IsOpen U := by
            refine ⟨fun m hm ↦ ?_, fun m b hm ↦ ?_⟩
            · have hmn : m = n := by
                rcases hm.1 with h | ⟨_, h | h⟩
                · exact CofiniteChain.glue.inj h
                · cases h
                · cases h
              subst hmn
              exact ⟨h1.subset fun c hc ↦ by_contra fun hcA ↦ hc ⟨Or.inr ⟨c, Or.inl rfl⟩, hcA⟩,
                h2.subset fun c hc ↦ by_contra fun hcA ↦ hc ⟨Or.inr ⟨c, Or.inr rfl⟩, hcA⟩⟩
            · rcases hm.1 with h | ⟨_, h | h⟩
              · cases h
              · have hmn : m = n - 1 := (CofiniteChain.link.inj h).1
                subst hmn
                exact h1.subset fun c hc ↦ by_contra fun hcA ↦ hc ⟨Or.inr ⟨c, Or.inl rfl⟩, hcA⟩
              · have hmn : m = n := (CofiniteChain.link.inj h).1
                subst hmn
                exact h2.subset fun c hc ↦ by_contra fun hcA ↦ hc ⟨Or.inr ⟨c, Or.inr rfl⟩, hcA⟩
          obtain ⟨_, ⟨_, hyA⟩, hyA'⟩ := mem_closure_iff.mp hx U hUo ⟨Or.inl rfl, hxA⟩
          exact hyA hyA'

/-- `CofiniteNatChain` is second countable. -/
theorem cofiniteNatChain_secondCountableTopology :
    SecondCountableTopology CofiniteNatChain := by
  let B₁ : Set (Set CofiniteNatChain) :=
    range fun p : ℤ × Finset ℕ ↦
      CofiniteChain.linkInterior p.1 \ (CofiniteChain.link p.1 '' (p.2 : Set ℕ))
  let B₂ : Set (Set CofiniteNatChain) :=
    range fun p : ℤ × Finset ℕ × Finset ℕ ↦
      CofiniteChain.glueStar p.1 \
        ((CofiniteChain.link (p.1 - 1) '' (p.2.1 : Set ℕ)) ∪
         (CofiniteChain.link p.1 '' (p.2.2 : Set ℕ)))
  refine ⟨⟨B₁ ∪ B₂, (countable_range _).union (countable_range _), ?_⟩⟩
  refine (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_).eq_generateFrom
  · rintro _ (⟨⟨n, F⟩, rfl⟩ | ⟨⟨n, F₁, F₂⟩, rfl⟩)
    · exact (CofiniteChain.isOpen_linkInterior n).sdiff
        (F.finite_toSet.image _).isClosed
    · exact (CofiniteChain.isOpen_glueStar n).sdiff
        ((F₁.finite_toSet.image _).isClosed.union (F₂.finite_toSet.image _).isClosed)
  · intro x U hxU hUo
    cases x with
    | link n a =>
      have hfin : {b : ℕ | CofiniteChain.link n b ∉ U}.Finite := hUo.2 n a hxU
      refine ⟨CofiniteChain.linkInterior n \ (CofiniteChain.link n '' hfin.toFinset),
        Or.inl ⟨(n, hfin.toFinset), rfl⟩, ?_, ?_⟩
      · refine ⟨⟨a, rfl⟩, ?_⟩
        rintro ⟨b, hb, hba⟩
        have heq : b = a := (CofiniteChain.link.inj hba).2
        subst heq
        exact (hfin.mem_toFinset.mp hb) hxU
      · rintro _ ⟨⟨b, rfl⟩, hbnot⟩
        by_contra hbU
        exact hbnot ⟨b, hfin.mem_toFinset.mpr hbU, rfl⟩
    | glue n =>
      have hfin1 : {b : ℕ | CofiniteChain.link (n - 1) b ∉ U}.Finite := (hUo.1 n hxU).1
      have hfin2 : {b : ℕ | CofiniteChain.link n b ∉ U}.Finite := (hUo.1 n hxU).2
      refine ⟨CofiniteChain.glueStar n \
        ((CofiniteChain.link (n - 1) '' hfin1.toFinset) ∪
         (CofiniteChain.link n '' hfin2.toFinset)),
        Or.inr ⟨(n, hfin1.toFinset, hfin2.toFinset), rfl⟩, ?_, ?_⟩
      · refine ⟨Or.inl rfl, ?_⟩
        rintro (⟨_, _, h⟩ | ⟨_, _, h⟩) <;> cases h
      · rintro _ ⟨rfl | ⟨b, rfl | rfl⟩, hbnot⟩
        · exact hxU
        · by_contra hbU
          exact hbnot (Or.inl ⟨b, hfin1.mem_toFinset.mpr hbU, rfl⟩)
        · by_contra hbU
          exact hbnot (Or.inr ⟨b, hfin2.mem_toFinset.mpr hbU, rfl⟩)

/-- `CofiniteRealChain` has cardinality `𝔠`. -/
theorem cofiniteRealChain_cardinal_eq :
    Cardinal.mk CofiniteRealChain = Cardinal.continuum := by
  have heq : CofiniteRealChain ≃ ℤ ⊕ (ℤ × ℝ) :=
    { toFun := fun x ↦ match x with
        | .glue n => Sum.inl n
        | .link n a => Sum.inr (n, a)
      invFun := fun s ↦ match s with
        | Sum.inl n => .glue n
        | Sum.inr (n, a) => .link n a
      left_inv := fun x ↦ by cases x <;> rfl
      right_inv := fun s ↦ by rcases s with n | ⟨n, a⟩ <;> rfl }
  rw [Cardinal.mk_congr heq, Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.mk_int,
    Cardinal.mk_real, Cardinal.lift_id, Cardinal.lift_id, Cardinal.lift_id]
  have h1 : ℵ₀ * Cardinal.continuum = Cardinal.continuum :=
    Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum (by simp)
  rw [h1]
  exact Cardinal.add_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum

/-- `CofiniteRealChain` is not first countable. -/
theorem cofiniteRealChain_not_firstCountableTopology :
    ¬FirstCountableTopology CofiniteRealChain := by
  intro hFC
  obtain ⟨u, huo, hub⟩ :=
    (nhds_basis_opens (CofiniteChain.glue (α := ℝ) 0)).exists_antitone_subbasis
  have hfin (k : ℕ) : {a : ℝ | CofiniteChain.link 0 a ∉ u k}.Finite :=
    ((huo k).2.1 0 (huo k).1).2
  have hcnt : (⋃ k : ℕ, {a : ℝ | CofiniteChain.link 0 a ∉ u k}).Countable :=
    countable_iUnion fun k ↦ (hfin k).countable
  have hunc : ¬(univ : Set ℝ).Countable := by
    rw [countable_univ_iff]
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_real]
      exact Cardinal.aleph0_lt_continuum)
  obtain ⟨a₀, -, ha₀⟩ : ∃ a₀ ∈ (univ : Set ℝ),
      a₀ ∉ ⋃ k : ℕ, {a : ℝ | CofiniteChain.link 0 a ∉ u k} := by
    by_contra! hall
    exact hunc (hcnt.mono hall)
  let W : Set CofiniteRealChain := CofiniteChain.glueStar 0 \ {CofiniteChain.link 0 a₀}
  have hWo : IsOpen W := (CofiniteChain.isOpen_glueStar 0).sdiff isClosed_singleton
  have hWmem : W ∈ 𝓝 (CofiniteChain.glue (α := ℝ) 0) :=
    hWo.mem_nhds ⟨Or.inl rfl, fun h ↦ by cases h⟩
  obtain ⟨k, hk⟩ := hub.mem_iff.mp hWmem
  have hnot : CofiniteChain.link 0 a₀ ∉ u k := fun h ↦ (hk h).2 rfl
  exact ha₀ (mem_iUnion.mpr ⟨k, hnot⟩)

/-- `CofiniteRealChain` has no countable dispersion set. -/
theorem cofiniteRealChain_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet CofiniteRealChain := by
  intro ⟨D, hDc, hDt⟩
  let S : Set CofiniteRealChain := CofiniteChain.linkInterior 0 \ D
  have hSsub : S ⊆ Dᶜ := fun _ h ↦ h.2
  have hSinf : S.Infinite := by
    intro hSfin
    have hcnt : (CofiniteChain.linkInterior (α := ℝ) 0).Countable := by
      have : CofiniteChain.linkInterior (α := ℝ) 0 ⊆ S ∪ D := fun x hx ↦
        or_iff_not_imp_right.mpr fun hxD ↦ ⟨hx, hxD⟩
      exact (hSfin.countable.union hDc).mono this
    have hinj : Function.Injective (CofiniteChain.link (α := ℝ) 0) :=
      fun _ _ h ↦ (CofiniteChain.link.inj h).2
    have hRcnt : (univ : Set ℝ).Countable := by
      refine (hcnt.preimage hinj).mono fun a _ ↦ ?_
      exact ⟨a, rfl⟩
    rw [countable_univ_iff] at hRcnt
    exact (not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_real]
      exact Cardinal.aleph0_lt_continuum)) hRcnt
  have hSconn : IsPreconnected S := by
    intro U V hUo hVo hSsubUV ⟨x, hxS, hxU⟩ ⟨y, hyS, hyV⟩
    obtain ⟨a, rfl⟩ := hxS.1
    obtain ⟨b, rfl⟩ := hyS.1
    have hfinU : {c : ℝ | CofiniteChain.link 0 c ∉ U}.Finite := hUo.2 0 a hxU
    have hfinV : {c : ℝ | CofiniteChain.link 0 c ∉ V}.Finite := hVo.2 0 b hyV
    have hbad : (CofiniteChain.link (α := ℝ) 0 ''
        ({c : ℝ | CofiniteChain.link 0 c ∉ U} ∪ {c : ℝ | CofiniteChain.link 0 c ∉ V})).Finite :=
      (hfinU.union hfinV).image _
    obtain ⟨z, hzS, hznot⟩ := (hSinf.sdiff hbad).nonempty
    obtain ⟨c, rfl⟩ := hzS.1
    refine ⟨CofiniteChain.link 0 c, hzS, ?_, ?_⟩
    · by_contra hcU
      exact hznot ⟨c, Or.inl hcU, rfl⟩
    · by_contra hcV
      exact hznot ⟨c, Or.inr hcV, rfl⟩
  obtain ⟨x, hxS, y, hyS, hxy⟩ := hSinf.nontrivial
  exact hxy (hDt S hSsub hSconn hxS hyS)

/-- `CofiniteRealChain` is of second category (not meagre). -/
theorem cofiniteRealChain_not_isMeagre_univ :
    ¬IsMeagre (univ : Set CofiniteRealChain) := by
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnd, hSc, hcov⟩ := hm
  have hfin (s : Set CofiniteRealChain) (hs : IsNowhereDense s) :
      {a : ℝ | CofiniteChain.link 0 a ∈ s}.Finite := by
    by_contra hinf
    have hinf' : {a : ℝ | CofiniteChain.link 0 a ∈ s}.Infinite := hinf
    have hsub : CofiniteChain.linkInterior (α := ℝ) 0 ⊆ closure s := by
      rintro _ ⟨a, rfl⟩
      rw [mem_closure_iff]
      intro U hUo haU
      have hfinU : {b : ℝ | CofiniteChain.link 0 b ∉ U}.Finite := hUo.2 0 a haU
      obtain ⟨b, hbs, hbU⟩ := (hinf'.sdiff hfinU).nonempty
      exact ⟨CofiniteChain.link 0 b, not_not.mp hbU, hbs⟩
    have hne : (interior (closure s)).Nonempty :=
      ⟨CofiniteChain.link 0 0, interior_maximal hsub (CofiniteChain.isOpen_linkInterior 0) ⟨0, rfl⟩⟩
    rw [IsNowhereDense] at hs
    rw [hs] at hne
    exact hne.ne_empty rfl
  have hcnt : (univ : Set ℝ).Countable := by
    have hsub : (univ : Set ℝ) ⊆ ⋃ s ∈ S, {a : ℝ | CofiniteChain.link 0 a ∈ s} := by
      intro a _
      obtain ⟨s, hsS, has⟩ := mem_sUnion.mp (hcov (mem_univ (CofiniteChain.link 0 a)))
      exact mem_biUnion hsS has
    exact (hSc.biUnion fun s hs ↦ (hfin s (hSnd s hs)).countable).mono hsub
  rw [countable_univ_iff] at hcnt
  exact (not_countable_iff.mpr (by
    rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_real]
    exact Cardinal.aleph0_lt_continuum)) hcnt

end CofiniteChains

/-! ### 2. `CompactCantorBiconnected` -/

section CompactCantorBiconnected

/-- The binary sequence `(true, false, false, ...)`, with `cantorToUnit = 1/2`. -/
def cantorHalf1 : ℕ → Bool := fun n ↦ decide (n = 0)

/-- The binary sequence `(false, true, true, ...)`, with `cantorToUnit = 1/2`. -/
def cantorHalf2 : ℕ → Bool := fun n ↦ decide (n ≠ 0)

private theorem cantorHalf1_ne_cantorHalf2 : cantorHalf1 ≠ cantorHalf2 := fun h ↦ by
  have := congrFun h 0
  simp only [cantorHalf1, decide_true, cantorHalf2, ne_eq, not_true_eq_false, decide_false,
      Bool.true_eq_false] at this

private theorem cantorHalf1_ne_top : cantorHalf1 ≠ cantorTop := fun h ↦ by
  have := congrFun h 1
  simp only [cantorHalf1, one_ne_zero, decide_false, cantorTop, Bool.false_eq_true] at this

private theorem cantorHalf2_ne_top : cantorHalf2 ≠ cantorTop := fun h ↦ by
  have := congrFun h 0
  simp only [cantorHalf2, ne_eq, not_true_eq_false, decide_false, cantorTop,
      Bool.false_eq_true] at this

private theorem cantorToUnit_half1 : cantorToUnit cantorHalf1 = 1 / 2 := by
  unfold cantorToUnit cantorHalf1
  rw [tsum_eq_single 0]
  · norm_num
  · intro n hn
    simp only [hn, decide_false, Bool.false_eq_true, ↓reduceIte]

private theorem cantorToUnit_half2 : cantorToUnit cantorHalf2 = 1 / 2 := by
  have htop : cantorToUnit cantorTop = 1 := cantorToUnit_top
  have hsum : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1)) 1 := by
    have h0 : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ n) 2 := by
      simpa only [one_div, inv_pow] using hasSum_geometric_two
    have h1 := h0.mul_left (1 / 2)
    simpa only [one_div, pow_succ', inv_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
        inv_mul_cancel₀] using h1
  have hsplit := hsum.tsum_eq
  rw [hsum.summable.tsum_eq_zero_add] at hsplit
  have h2 : cantorToUnit cantorHalf2 =
      ∑' n : ℕ, ((1 : ℝ) / 2) ^ (n + 1 + 1) := by
    unfold cantorToUnit cantorHalf2
    have hsumm : Summable (fun n : ℕ ↦ if decide (n ≠ 0) then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
      Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
        (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
    rw [hsumm.tsum_eq_zero_add]
    simp only [ne_eq, not_true_eq_false, decide_false, Bool.false_eq_true, ↓reduceIte,
        Nat.add_eq_zero_iff, one_ne_zero, and_false, not_false_eq_true, decide_true, one_div,
        inv_pow, zero_add]
  rw [h2]
  linarith [show ((1 : ℝ) / 2) ^ (0 + 1) = 1 / 2 by norm_num]

/-- Cylinder set in `ℕ → Bool` fixing the first `n` coordinates. -/
private def cantorCyl (c : ℕ → Bool) (n : ℕ) : Set (ℕ → Bool) :=
  {d | ∀ i < n, d i = c i}

private theorem isOpen_cantorCyl (c : ℕ → Bool) (n : ℕ) : IsOpen (cantorCyl c n) := by
  have heq : cantorCyl c n = ⋂ i ∈ Finset.range n, (fun d : ℕ → Bool ↦ d i) ⁻¹' {c i} := by
    ext d
    simp only [cantorCyl, mem_ofPred_eq, Finset.mem_range, mem_iInter, mem_preimage,
        mem_singleton_iff]
  rw [heq]
  exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i)

private theorem mem_cantorCyl (c : ℕ → Bool) (n : ℕ) : c ∈ cantorCyl c n :=
  fun _ _ ↦ rfl

private theorem exists_cantorCyl_subset {c : ℕ → Bool} {U : Set (ℕ → Bool)}
    (hUo : IsOpen U) (hcU : c ∈ U) : ∃ n : ℕ, cantorCyl c n ⊆ U := by
  obtain ⟨I, V, hVo, hsub⟩ := isOpen_pi_iff.mp hUo c hcU
  refine ⟨I.sup id + 1, fun d hd ↦ hsub fun i hi ↦ ?_⟩
  have hilt : i < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  rw [hd i hilt]
  exact (hVo i hi).2

private theorem exists_ne_in_cantorCyl (c : ℕ → Bool) (n : ℕ) :
    ∃ d ∈ cantorCyl c n, d ≠ c := by
  refine ⟨Function.update c n (!c n), fun i hi ↦ ?_, fun h ↦ ?_⟩
  · simp only [Function.update_of_ne (Nat.ne_of_lt hi)]
  · have := congrFun h n
    simp only [Function.update_self, Bool.not_eq_eq_eq_not, Bool.eq_not_self] at this

/-- Basic open neighbourhood in `CantorFiberSpace`. -/
private def cfBasic (p : CantorFiberSpace) (n m k : ℕ) : Set CantorFiberSpace :=
  {q | (q.fst = p.fst ∧ q.snd ∈ cantorCyl p.snd m ∧
        cantorToUnit q.snd ∈ Metric.ball (cantorToUnit p.snd) (1 / ((k : ℝ) + 1))) ∨
       (q.fst ∈ cantorCyl p.fst n ∧ q.fst ≠ p.fst ∧
        cantorToUnit q.snd ∈ Metric.ball (cantorToUnit p.snd) (1 / ((k : ℝ) + 1)))}

private theorem isOpen_cfBasic (p : CantorFiberSpace) (n m k : ℕ) :
    IsOpen (cfBasic p n m k) := by
  rw [CantorFiberSpace.isOpen_iff]
  intro q hq
  rcases hq with ⟨hxf, hys, hyJ⟩ | ⟨hxf, hxne, hyJ⟩
  · refine ⟨cantorCyl p.fst n,
      cantorCyl p.snd m ∩ cantorToUnit ⁻¹' Metric.ball (cantorToUnit p.snd) (1 / ((k : ℝ) + 1)),
      Metric.ball (cantorToUnit p.snd) (1 / ((k : ℝ) + 1)),
      isOpen_cantorCyl p.fst n, hxf ▸ mem_cantorCyl p.fst n,
      (isOpen_cantorCyl p.snd m).inter (Metric.isOpen_ball.preimage continuous_cantorToUnit),
      ⟨hys, hyJ⟩, Metric.isOpen_ball, hyJ,
      fun y' hy' ↦ Or.inl ⟨hxf, hy'.1, hy'.2⟩,
      fun x' hx' hne y' hy' ↦ Or.inr ⟨hx', hxf ▸ hne, hy'⟩⟩
  · refine ⟨cantorCyl p.fst n \ {p.fst},
      cantorToUnit ⁻¹' Metric.ball (cantorToUnit p.snd) (1 / ((k : ℝ) + 1)),
      Metric.ball (cantorToUnit p.snd) (1 / ((k : ℝ) + 1)),
      (isOpen_cantorCyl p.fst n).sdiff isClosed_singleton, ⟨hxf, hxne⟩,
      Metric.isOpen_ball.preimage continuous_cantorToUnit, hyJ,
      Metric.isOpen_ball, hyJ,
      fun y' hy' ↦ Or.inr ⟨hxf, hxne, hy'⟩,
      fun x' hx' _ y' hy' ↦ Or.inr ⟨hx'.1, hx'.2, hy'⟩⟩

private theorem mem_cfBasic (p : CantorFiberSpace) (n m k : ℕ) : p ∈ cfBasic p n m k :=
  Or.inl ⟨rfl, mem_cantorCyl p.snd m, Metric.mem_ball_self (by positivity)⟩

/-- `CantorFiberSpace` is first countable. -/
theorem cantorFiberSpace_firstCountableTopology :
    FirstCountableTopology CantorFiberSpace := by
  refine ⟨fun p ↦ ?_⟩
  have hbasis : (𝓝 p).HasBasis (fun _ : ℕ × ℕ × ℕ ↦ True)
      (fun t ↦ cfBasic p t.1 t.2.1 t.2.2) := by
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨⟨n, m, k⟩, _, hsub⟩ ↦
      mem_of_superset ((isOpen_cfBasic p n m k).mem_nhds (mem_cfBasic p n m k)) hsub⟩⟩
    obtain ⟨V, hVU, hVo, hpV⟩ := mem_nhds_iff.mp hU
    obtain ⟨A, B, J, hAo, hpA, hBo, hpB, hJo, hpJ, hV, hH⟩ :=
      CantorFiberSpace.isOpen_iff.mp hVo p hpV
    obtain ⟨n, hn⟩ := exists_cantorCyl_subset hAo hpA
    obtain ⟨m, hm⟩ := exists_cantorCyl_subset hBo hpB
    obtain ⟨ε, hε, hJε⟩ := Metric.isOpen_iff.mp hJo _ hpJ
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨(n, m, k), trivial, fun q hq ↦ hVU ?_⟩
    rcases hq with ⟨hxf, hys, _⟩ | ⟨hxf, hxne, hyJ⟩
    · have : q = ⟨p.fst, q.snd⟩ := by cases q; simpa only [CantorFiberSpace.mk.injEq,
        and_true] using hxf
      rw [this]
      exact hV q.snd (hm hys)
    · have : q = ⟨q.fst, q.snd⟩ := rfl
      rw [this]
      exact hH q.fst (hn hxf) hxne q.snd (hJε (Metric.ball_subset_ball hk.le hyJ))
  exact hbasis.isCountablyGenerated

/-- `CantorFiberSpace` is sequentially compact. -/
theorem cantorFiberSpace_seqCompactSpace : SeqCompactSpace CantorFiberSpace := by
  rw [← isSeqCompact_univ_iff]
  have hrange : range (fun p : (ℕ → Bool) × (ℕ → Bool) ↦ (⟨p.1, p.2⟩ : CantorFiberSpace)) = univ :=
    eq_univ_of_forall fun ⟨x, y⟩ ↦ ⟨(x, y), rfl⟩
  rw [← hrange, ← image_univ]
  exact isCompact_univ.isSeqCompact.image CantorFiberSpace.continuous_ofProd.seqContinuous

/-- `CantorFiberSpace` is separable. -/
theorem cantorFiberSpace_separableSpace : TopologicalSpace.SeparableSpace CantorFiberSpace := by
  have hsurj : Function.Surjective
      (fun p : (ℕ → Bool) × (ℕ → Bool) ↦ (⟨p.1, p.2⟩ : CantorFiberSpace)) :=
    fun ⟨x, y⟩ ↦ ⟨(x, y), rfl⟩
  exact hsurj.denseRange.separableSpace CantorFiberSpace.continuous_ofProd

/-- `CompactDispersionCantor` has cardinality `𝔠`. -/
theorem compactDispersionCantor_cardinal_eq :
    Cardinal.mk CompactDispersionCantor = Cardinal.continuum := by
  apply le_antisymm
  · have hsurj : Function.Surjective
        (fun p : (ℕ → Bool) × (ℕ → Bool) ↦ CompactDispersionCantor.mk ⟨p.1, p.2⟩) :=
      fun q ↦ Quotient.inductionOn q fun ⟨x, y⟩ ↦ ⟨(x, y), rfl⟩
    calc Cardinal.mk CompactDispersionCantor
        ≤ Cardinal.mk ((ℕ → Bool) × (ℕ → Bool)) := Cardinal.mk_le_of_surjective hsurj
      _ = Cardinal.continuum * Cardinal.continuum := by
          rw [Cardinal.mk_prod]
          have hc : Cardinal.mk (ℕ → Bool) = Cardinal.continuum := by
            rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
            simp only [Cardinal.lift_eq_id, id_eq, Cardinal.two_power_aleph0]
          simp only [Cardinal.lift_eq_id, hc, id_eq, Cardinal.continuum_mul_self]
      _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  · have hinj : Function.Injective
        (fun x : ℕ → Bool ↦ CompactDispersionCantor.mk ⟨x, cantorBot⟩) := by
      intro x₁ x₂ h
      have hne : cantorBot ≠ cantorTop := fun e ↦ by
        have := congrFun e 0; simp only [cantorBot, cantorTop, Bool.false_eq_true] at this
      have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top hne).mp h
      exact congrArg CantorFiberSpace.fst heq
    calc Cardinal.continuum
        = Cardinal.mk (ℕ → Bool) := by
            rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
            simp only [Cardinal.lift_eq_id, id_eq, Cardinal.two_power_aleph0]
      _ ≤ Cardinal.mk CompactDispersionCantor := Cardinal.mk_le_of_injective hinj

/-- `CompactDispersionCantor` is separable. -/
theorem compactDispersionCantor_separableSpace :
    TopologicalSpace.SeparableSpace CompactDispersionCantor := by
  have := cantorFiberSpace_separableSpace
  exact Quotient.mk_surjective.denseRange.separableSpace CompactDispersionCantor.continuous_mk

/-- `CompactDispersionCantor` is sequentially compact. -/
theorem compactDispersionCantor_seqCompactSpace :
    SeqCompactSpace CompactDispersionCantor := by
  rw [← isSeqCompact_univ_iff]
  have hrange : range CompactDispersionCantor.mk = univ := Quotient.mk_surjective.range_eq
  rw [← hrange, ← image_univ]
  have := cantorFiberSpace_seqCompactSpace
  exact isSeqCompact_univ.image CompactDispersionCantor.continuous_mk.seqContinuous

private theorem cantorToUnit_lt_of_false {c : ℕ → Bool} {j : ℕ} (hj : c j = false) :
    cantorToUnit c ≤ 1 - ((1 : ℝ) / 2) ^ (j + 1) := by
  have hsum : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1)) 1 := by
    have h0 : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ n) 2 := by
      simpa only [one_div, inv_pow] using hasSum_geometric_two
    have h1 := h0.mul_left (1 / 2)
    simpa only [one_div, pow_succ', inv_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
        inv_mul_cancel₀] using h1
  have hsumm_c : Summable (fun n : ℕ ↦ if c n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
    Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
      (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
  have hdiff : Summable (fun n : ℕ ↦
      ((1 : ℝ) / 2) ^ (n + 1) - (if c n then ((1 : ℝ) / 2) ^ (n + 1) else 0)) :=
    hsum.summable.sub hsumm_c
  have hge : ((1 : ℝ) / 2) ^ (j + 1) ≤
      ∑' n : ℕ, (((1 : ℝ) / 2) ^ (n + 1) - (if c n then ((1 : ℝ) / 2) ^ (n + 1) else 0)) := by
    have hle := hdiff.le_tsum j (fun n _ ↦ by
      split_ifs
      · simp only [one_div, inv_pow, sub_self, Std.le_refl]
      · rw [sub_zero]; positivity)
    simpa only [one_div, inv_pow, ge_iff_le, hj, Bool.false_eq_true, ↓reduceIte, sub_zero] using hle
  rw [hsum.summable.tsum_sub hsumm_c, hsum.tsum_eq] at hge
  unfold cantorToUnit
  linarith

/-- `CompactDispersionCantor` is first countable. -/
theorem compactDispersionCantor_firstCountableTopology :
    FirstCountableTopology CompactDispersionCantor := by
  refine ⟨fun q ↦ ?_⟩
  refine Quotient.inductionOn q fun p ↦ ?_
  by_cases htop : p.snd = cantorTop
  · have hq : Quotient.mk cantorDispersionSetoid p = CompactDispersionCantor.apex :=
      (CompactDispersionCantor.mk_eq_apex_iff p).mpr htop
    rw [hq]
    have hbasis : (𝓝 CompactDispersionCantor.apex).HasBasis (fun _ : ℕ ↦ True)
        (fun k ↦ CompactDispersionCantor.height ⁻¹' Ioi (1 - 1 / ((k : ℝ) + 1))) := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨k, _, hsub⟩ ↦ mem_of_superset
        ((isOpen_Ioi.preimage CompactDispersionCantor.continuous_height).mem_nhds (by
          rw [mem_preimage, CompactDispersionCantor.height_apex, mem_Ioi]
          have : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
          linarith)) hsub⟩⟩
      obtain ⟨V, hVU, hVo, haV⟩ := mem_nhds_iff.mp hU
      have hpre : IsOpen (CompactDispersionCantor.mk ⁻¹' V) :=
        hVo.preimage CompactDispersionCantor.continuous_mk
      have hcover (x : ℕ → Bool) :
          ∃ (A : Set (ℕ → Bool)) (N : ℕ) (ε : ℝ),
            IsOpen A ∧ x ∈ A ∧ 0 < ε ∧
            (∀ y' ∈ cantorCyl cantorTop N,
              CompactDispersionCantor.mk ⟨x, y'⟩ ∈ V) ∧
            (∀ x' ∈ A, x' ≠ x → ∀ y' : ℕ → Bool,
              cantorToUnit y' ∈ Metric.ball 1 ε →
              CompactDispersionCantor.mk ⟨x', y'⟩ ∈ V) := by
        have hxV : (⟨x, cantorTop⟩ : CantorFiberSpace) ∈ CompactDispersionCantor.mk ⁻¹' V := by
          change CompactDispersionCantor.mk ⟨x, cantorTop⟩ ∈ V
          rw [(CompactDispersionCantor.mk_eq_apex_iff _).mpr rfl]
          exact haV
        obtain ⟨A, B, J, hAo, hxA, hBo, htB, hJo, htJ, hV, hH⟩ :=
          CantorFiberSpace.isOpen_iff.mp hpre ⟨x, cantorTop⟩ hxV
        obtain ⟨N, hN⟩ := exists_cantorCyl_subset hBo htB
        rw [cantorToUnit_top] at htJ
        obtain ⟨ε, hε, hJε⟩ := Metric.isOpen_iff.mp hJo 1 htJ
        exact ⟨A, N, ε, hAo, hxA, hε, fun y' hy' ↦ hV y' (hN hy'),
          fun x' hx' hne y' hy' ↦ hH x' hx' hne y' (hJε hy')⟩
      choose A N ε hAo hxA hε hV hH using hcover
      obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover A hAo fun x _ ↦
        mem_iUnion.mpr ⟨x, hxA x⟩
      let δs : Finset ℝ :=
        insert 1 (s.image (fun x ↦ min (ε x) (((1 : ℝ) / 2) ^ (N x))))
      have hδ_pos : ∀ r ∈ δs, 0 < r := by
        intro r hr
        rcases Finset.mem_insert.mp hr with rfl | hr
        · exact one_pos
        · obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hr
          exact lt_min (hε x) (by positivity)
      let δ : ℝ := δs.min' (Finset.insert_nonempty _ _)
      have hδpos : 0 < δ := hδ_pos δ (Finset.min'_mem _ _)
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hδpos
      refine ⟨k, trivial, fun r hr ↦ hVU ?_⟩
      revert hr
      refine Quotient.inductionOn r fun z hz ↦ ?_
      change 1 - 1 / ((k : ℝ) + 1) < cantorToUnit z.snd at hz
      have hgtδ : 1 - δ < cantorToUnit z.snd := by linarith
      obtain ⟨x, hxs, hzx⟩ := mem_iUnion₂.mp (hs (mem_univ z.fst))
      have hδle : δ ≤ min (ε x) (((1 : ℝ) / 2) ^ (N x)) :=
        Finset.min'_le _ _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hxs))
      by_cases hzx_eq : z.fst = x
      · have hcyl : z.snd ∈ cantorCyl cantorTop (N x) := by
          intro j hj
          by_contra hne
          have hfalse : z.snd j = false := by cases h : z.snd j <;> simp_all [cantorTop]
          have hle1 := cantorToUnit_lt_of_false hfalse
          have hpow : ((1 : ℝ) / 2) ^ (N x) ≤ ((1 : ℝ) / 2) ^ (j + 1) :=
            pow_le_pow_of_le_one (by positivity) (by norm_num) hj
          have hle2 : δ ≤ ((1 : ℝ) / 2) ^ (N x) := hδle.trans (min_le_right _ _)
          linarith
        have : z = ⟨x, z.snd⟩ := by cases z; simpa only [CantorFiberSpace.mk.injEq,
            and_true] using hzx_eq
        rw [this]
        exact hV x z.snd hcyl
      · have hball : cantorToUnit z.snd ∈ Metric.ball 1 (ε x) := by
          rw [Metric.mem_ball, Real.dist_eq, abs_lt]
          have hle1 : cantorToUnit z.snd ≤ 1 := cantorToUnit_le_one z.snd
          have hle2 : δ ≤ ε x := hδle.trans (min_le_left _ _)
          constructor <;> linarith
        exact hH x z.fst hzx hzx_eq z.snd hball
    exact hbasis.isCountablyGenerated
  · have hlt : cantorToUnit p.snd < 1 :=
      lt_of_le_of_ne (cantorToUnit_le_one p.snd) (fun h ↦ htop (cantorToUnit_eq_one_iff.mp h))
    let W (n m k : ℕ) : Set CompactDispersionCantor :=
      CompactDispersionCantor.mk ''
        (cfBasic p n m k ∩ {r : CantorFiberSpace | cantorToUnit r.snd < 1})
    have hpreW (n m k : ℕ) :
        CompactDispersionCantor.mk ⁻¹' W n m k =
          cfBasic p n m k ∩ {r : CantorFiberSpace | cantorToUnit r.snd < 1} := by
      ext r
      constructor
      · rintro ⟨s, hs, hsr⟩
        have hsne : s.snd ≠ cantorTop := fun h ↦ by
          have hlt' : cantorToUnit s.snd < 1 := hs.2
          rw [h, cantorToUnit_top] at hlt'; exact lt_irrefl _ hlt'
        have heq : s = r := (CompactDispersionCantor.mk_eq_mk_of_ne_top hsne).mp hsr
        exact heq ▸ hs
      · intro hr
        exact ⟨r, hr, rfl⟩
    have hWo (n m k : ℕ) : IsOpen (W n m k) := by
      change IsOpen (CompactDispersionCantor.mk ⁻¹' W n m k)
      rw [hpreW]
      exact (isOpen_cfBasic p n m k).inter
        (isOpen_Iio.preimage CantorFiberSpace.continuous_height)
    have hbasis : (𝓝 (CompactDispersionCantor.mk p)).HasBasis (fun _ : ℕ × ℕ × ℕ ↦ True)
        (fun t ↦ W t.1 t.2.1 t.2.2) := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨⟨n, m, k⟩, _, hsub⟩ ↦ mem_of_superset
        ((hWo n m k).mem_nhds ⟨p, ⟨mem_cfBasic p n m k, hlt⟩, rfl⟩) hsub⟩⟩
      obtain ⟨V, hVU, hVo, hpV⟩ := mem_nhds_iff.mp hU
      obtain ⟨A, B, J, hAo, hpA, hBo, hpB, hJo, hpJ, hV, hH⟩ :=
        CantorFiberSpace.isOpen_iff.mp (hVo.preimage CompactDispersionCantor.continuous_mk) p hpV
      obtain ⟨n, hn⟩ := exists_cantorCyl_subset hAo hpA
      obtain ⟨m, hm⟩ := exists_cantorCyl_subset hBo hpB
      obtain ⟨ε, hε, hJε⟩ := Metric.isOpen_iff.mp hJo _ hpJ
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
      refine ⟨(n, m, k), trivial, ?_⟩
      rintro _ ⟨q, ⟨hq, -⟩, rfl⟩
      apply hVU
      rcases hq with ⟨hxf, hys, _⟩ | ⟨hxf, hxne, hyJ⟩
      · have : q = ⟨p.fst, q.snd⟩ := by cases q; simpa only [CantorFiberSpace.mk.injEq,
          and_true] using hxf
        rw [this]
        exact hV q.snd (hm hys)
      · exact hH q.fst (hn hxf) hxne q.snd (hJε (Metric.ball_subset_ball hk.le hyJ))
    exact hbasis.isCountablyGenerated

/-- `CompactDispersionCantor` fails unique sequential limits. -/
theorem compactDispersionCantor_not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace CompactDispersionCantor := by
  intro hUS
  let xSeq : ℕ → (ℕ → Bool) := fun n ↦ Function.update cantorBot n true
  let u : ℕ → CompactDispersionCantor :=
    fun n ↦ CompactDispersionCantor.mk ⟨xSeq n, cantorHalf1⟩
  have hlim (y : ℕ → Bool) (hy : cantorToUnit y = 1 / 2) :
      Tendsto u atTop (𝓝 (CompactDispersionCantor.mk ⟨cantorBot, y⟩)) := by
    rw [tendsto_nhds]
    intro U hUo hyU
    obtain ⟨A, _, J, hAo, hbA, _, _, hJo, hyJ, _, hH⟩ :=
      CantorFiberSpace.isOpen_iff.mp (hUo.preimage CompactDispersionCantor.continuous_mk)
        ⟨cantorBot, y⟩ hyU
    obtain ⟨N, hN⟩ := exists_cantorCyl_subset hAo hbA
    refine eventually_atTop.mpr ⟨N, fun n hn ↦ ?_⟩
    have hxA : xSeq n ∈ A := hN fun i hi ↦ by
      simp only [Function.update_of_ne (Nat.ne_of_lt (lt_of_lt_of_le hi hn)), xSeq]
    have hxne : xSeq n ≠ cantorBot := fun h ↦ by
      have := congrFun h n; simp only [Function.update_self, cantorBot, Bool.true_eq_false,
          xSeq] at this
    exact hH (xSeq n) hxA hxne cantorHalf1 (by rw [cantorToUnit_half1, ← hy]; exact hyJ)
  have heq := hUS.eq_of_tendsto (hlim cantorHalf1 cantorToUnit_half1)
    (hlim cantorHalf2 cantorToUnit_half2)
  have heq' := (CompactDispersionCantor.mk_eq_mk_of_ne_top cantorHalf1_ne_top).mp heq
  exact cantorHalf1_ne_cantorHalf2 (congrArg CantorFiberSpace.snd heq')

/-- `CompactDispersionCantor` is not locally compact. -/
theorem compactDispersionCantor_not_locallyCompactSpace :
    ¬LocallyCompactSpace CompactDispersionCantor := by
  intro hLC
  let p : CantorFiberSpace := ⟨cantorBot, cantorHalf1⟩
  let B : Set (ℕ → Bool) := {z | z 0 = true}
  have hBo : IsOpen B :=
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) 0)
  let U : Set CompactDispersionCantor :=
    {q | ∀ r : CantorFiberSpace, CompactDispersionCantor.mk r = q →
      r.fst = cantorBot → r.snd ∈ B}
  have hUo : IsOpen U := by
    change IsOpen (CompactDispersionCantor.mk ⁻¹' U)
    have hpre : CompactDispersionCantor.mk ⁻¹' U =
        {r : CantorFiberSpace | r.fst = cantorBot → r.snd ∈ B} := by
      ext r
      constructor
      · intro hr hfst
        exact hr r rfl hfst
      · intro hr s hsr hsfst
        by_cases htop : s.snd = cantorTop
        · rw [htop]; rfl
        · have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top htop).mp hsr
          exact hr (heq ▸ hsfst) |> (heq ▸ ·)
    rw [hpre]
    exact CantorFiberSpace.isOpen_slice_imp cantorBot hBo
  have hpU : CompactDispersionCantor.mk p ∈ U := by
    intro r hr hfst
    have hne : p.snd ≠ cantorTop := cantorHalf1_ne_top
    have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top hne).mp hr.symm
    subst heq
    rfl
  obtain ⟨K, hKmem, hKU, hKcomp⟩ :=
    hLC.local_compact_nhds (CompactDispersionCantor.mk p) U (hUo.mem_nhds hpU)
  obtain ⟨V, hVK, hVo, hpV⟩ := mem_nhds_iff.mp hKmem
  obtain ⟨A, _, J, hAo, hbA, _, _, hJo, hpJ, _, hH⟩ :=
    CantorFiberSpace.isOpen_iff.mp (hVo.preimage CompactDispersionCantor.continuous_mk) p hpV
  rw [cantorToUnit_half1] at hpJ
  obtain ⟨ε, hε, hJε⟩ := Metric.isOpen_iff.mp hJo (1 / 2) hpJ
  let t : ℝ := max 0 (1 / 2 - ε / 2)
  have ht0 : 0 ≤ t := le_max_left _ _
  have htlt : t < 1 / 2 := max_lt (by norm_num) (by linarith)
  have htJ : t ∈ J := hJε (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have : 1 / 2 - ε / 2 ≤ t := le_max_right _ _
    constructor <;> linarith)
  have htrange : t ∈ range cantorToUnit := by
    rw [range_cantorToUnit]
    exact ⟨ht0, by linarith⟩
  obtain ⟨z₀, hz₀⟩ := htrange
  let W : ℕ → Set CompactDispersionCantor := fun n ↦
    (CompactDispersionCantor.height ⁻¹' Ioi t) ∪
    {q | ∃ r : CantorFiberSpace, CompactDispersionCantor.mk r = q ∧
      r.snd ≠ cantorTop ∧ ∃ k < n, r.fst k ≠ cantorBot k}
  have hWo (n : ℕ) : IsOpen (W n) := by
    rw [isOpen_coinduced]
    have hpre : CompactDispersionCantor.mk ⁻¹' W n =
        ((fun r : CantorFiberSpace ↦ cantorToUnit r.snd) ⁻¹' Ioi t) ∪
        {r : CantorFiberSpace | ∃ k < n, r.fst k ≠ cantorBot k} := by
      ext r
      constructor
      · rintro (hr | ⟨s, hsr, hsne, k, hkn, hfk⟩)
        · exact Or.inl hr
        · have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top hsne).mp hsr
          exact Or.inr (heq ▸ ⟨k, hkn, hfk⟩)
      · rintro (hr | ⟨k, hkn, hfk⟩)
        · exact Or.inl hr
        · by_cases htop : r.snd = cantorTop
          · left
            change t < cantorToUnit r.snd
            rw [htop, cantorToUnit_top]
            linarith
          · exact Or.inr ⟨r, rfl, htop, k, hkn, hfk⟩
    change IsOpen (CompactDispersionCantor.mk ⁻¹' W n)
    rw [hpre]
    refine (isOpen_Ioi.preimage CantorFiberSpace.continuous_height).union ?_
    have hopen : IsOpen {x : ℕ → Bool | ∃ k < n, x k ≠ cantorBot k} := by
      have : {x : ℕ → Bool | ∃ k < n, x k ≠ cantorBot k} =
          ⋃ k ∈ Finset.range n, (fun x : ℕ → Bool ↦ x k) ⁻¹' ({cantorBot k}ᶜ : Set Bool) := by
        ext x; simp only [cantorBot, ne_eq, Bool.not_eq_false, mem_ofPred_eq, Finset.mem_range,
            Bool.compl_singleton, Bool.not_false, mem_iUnion, mem_preimage, mem_singleton_iff,
            exists_prop]
      rw [this]
      exact isOpen_biUnion fun k _ ↦
        (isOpen_discrete ({cantorBot k}ᶜ : Set Bool)).preimage
          (continuous_apply (A := fun _ : ℕ ↦ Bool) k)
    exact hopen.preimage CantorFiberSpace.continuous_fst
  have hKcov : K ⊆ ⋃ n : ℕ, W n := by
    intro q hqK
    refine Quotient.inductionOn q (fun r hrK ↦ ?_) hqK
    by_cases htop : r.snd = cantorTop
    · refine mem_iUnion.mpr ⟨0, Or.inl ?_⟩
      change t < cantorToUnit r.snd
      rw [htop, cantorToUnit_top]; linarith
    · by_cases hfst : r.fst = cantorBot
      · refine mem_iUnion.mpr ⟨0, Or.inl ?_⟩
        have hrB : r.snd 0 = true := hKU hrK r rfl hfst
        change t < cantorToUnit r.snd
        have hge : (1 : ℝ) / 2 ≤ cantorToUnit r.snd := by
          have hsum : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1)) 1 := by
            have h0 : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ n) 2 := by
              simpa only [one_div, inv_pow] using hasSum_geometric_two
            have h1 := h0.mul_left (1 / 2)
            simpa only [one_div, pow_succ', inv_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
                inv_mul_cancel₀] using h1
          have hsumm : Summable (fun n : ℕ ↦ if r.snd n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
            Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
              (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
          have h0le := hsumm.le_tsum 0 (fun _ _ ↦ by split_ifs <;> positivity)
          unfold cantorToUnit
          simpa only [one_div, inv_pow, ge_iff_le, hrB, ↓reduceIte, zero_add, pow_one] using h0le
        linarith
      · have hex : ∃ k : ℕ, r.fst k ≠ cantorBot k := by
          by_contra! hall
          exact hfst (funext hall)
        obtain ⟨k, hk⟩ := hex
        exact mem_iUnion.mpr ⟨k + 1, Or.inr ⟨r, rfl, htop, k, Nat.lt_succ_self k, hk⟩⟩
  obtain ⟨s, hs⟩ := hKcomp.elim_finite_subcover W hWo hKcov
  let N : ℕ := s.sup id
  obtain ⟨M, hM⟩ := exists_cantorCyl_subset hAo hbA
  obtain ⟨x', hx'cyl, hx'ne⟩ := exists_ne_in_cantorCyl cantorBot (max M N)
  have hx'A : x' ∈ A := hM fun i hi ↦ hx'cyl i (lt_of_lt_of_le hi (le_max_left M N))
  have hmemK : CompactDispersionCantor.mk ⟨x', z₀⟩ ∈ K :=
    hVK (hH x' hx'A hx'ne z₀ (hz₀.symm ▸ htJ))
  obtain ⟨n, hns, hmemW⟩ := mem_iUnion₂.mp (hs hmemK)
  have hnle : n ≤ N := Finset.le_sup (f := id) hns
  rcases hmemW with hgt | ⟨r, hr, hrne, k, hkn, hfk⟩
  · change t < cantorToUnit z₀ at hgt
    rw [hz₀] at hgt
    exact lt_irrefl t hgt
  · have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top hrne).mp hr
    subst heq
    exact hfk (hx'cyl k (lt_of_lt_of_le (lt_of_lt_of_le hkn hnle) (le_max_right M N)))

/-- `CompactDispersionCantor` is not semiregular. -/
theorem compactDispersionCantor_not_semiregularSpace :
    ¬SemiregularSpace CompactDispersionCantor := by
  intro hSR
  let p : CantorFiberSpace := ⟨cantorBot, cantorHalf1⟩
  let B : Set (ℕ → Bool) := {z | z 0 = true}
  have hBo : IsOpen B :=
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) 0)
  let U : Set CompactDispersionCantor :=
    {q | ∀ r : CantorFiberSpace, CompactDispersionCantor.mk r = q →
      r.fst = cantorBot → r.snd ∈ B}
  have hUo : IsOpen U := by
    change IsOpen (CompactDispersionCantor.mk ⁻¹' U)
    have hpre : CompactDispersionCantor.mk ⁻¹' U =
        {r : CantorFiberSpace | r.fst = cantorBot → r.snd ∈ B} := by
      ext r
      constructor
      · intro hr hfst; exact hr r rfl hfst
      · intro hr s hsr hsfst
        by_cases htop : s.snd = cantorTop
        · rw [htop]; rfl
        · have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top htop).mp hsr
          exact hr (heq ▸ hsfst) |> (heq ▸ ·)
    rw [hpre]
    exact CantorFiberSpace.isOpen_slice_imp cantorBot hBo
  have hpU : CompactDispersionCantor.mk p ∈ U := by
    intro r hr _
    have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top cantorHalf1_ne_top).mp hr.symm
    subst heq; rfl
  obtain ⟨W, hWreg, hpW, hWU⟩ :=
    hSR.isTopologicalBasis.exists_subset_of_mem_open hpU hUo
  have hWo : IsOpen W := by rw [← hWreg]; exact isOpen_interior
  obtain ⟨A, _, J, hAo, hbA, _, _, hJo, hpJ, _, hH⟩ :=
    CantorFiberSpace.isOpen_iff.mp (hWo.preimage CompactDispersionCantor.continuous_mk) p hpW
  let J' : Set ℝ := J ∩ Iio 1
  have hJ'o : IsOpen J' := hJo.inter isOpen_Iio
  have hpJ' : cantorToUnit cantorHalf1 ∈ J' :=
    ⟨hpJ, by rw [cantorToUnit_half1]; norm_num⟩
  let O : Set CompactDispersionCantor :=
    CompactDispersionCantor.mk '' {r : CantorFiberSpace | r.fst ∈ A ∧ cantorToUnit r.snd ∈ J'}
  have hpreO : CompactDispersionCantor.mk ⁻¹' O =
      {r : CantorFiberSpace | r.fst ∈ A ∧ cantorToUnit r.snd ∈ J'} := by
    ext r
    constructor
    · rintro ⟨s, hs, hsr⟩
      have hsne : s.snd ≠ cantorTop := fun h ↦ by
        have := hs.2.2; rw [h, cantorToUnit_top] at this; exact lt_irrefl _ this
      exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hsne).mp hsr ▸ hs
    · intro hr; exact ⟨r, hr, rfl⟩
  have hOo : IsOpen O := by
    change IsOpen (CompactDispersionCantor.mk ⁻¹' O)
    rw [hpreO]
    exact (hAo.preimage CantorFiberSpace.continuous_fst).inter
      (hJ'o.preimage CantorFiberSpace.continuous_height)
  have hOsub : O ⊆ closure W := by
    rintro _ ⟨r, ⟨hrA, hrJ'⟩, rfl⟩
    rw [mem_closure_iff]
    intro V hVo hrV
    obtain ⟨A', _, J'', hA'o, hrA', _, _, hJ''o, hrJ'', _, hH'⟩ :=
      CantorFiberSpace.isOpen_iff.mp (hVo.preimage CompactDispersionCantor.continuous_mk) r hrV
    obtain ⟨M, hM⟩ := exists_cantorCyl_subset (hAo.inter hA'o) ⟨hrA, hrA'⟩
    obtain ⟨x', hx'cyl, hx'ne⟩ := exists_ne_in_cantorCyl r.fst M
    by_cases hx'b : x' = cantorBot
    · obtain ⟨M', hM'⟩ := exists_cantorCyl_subset
        ((hAo.inter hA'o).sdiff isClosed_singleton) ⟨⟨hrA, hrA'⟩, by
          intro h; exact hx'ne (hx'b.trans h.symm)⟩
      obtain ⟨x'', hx''cyl, hx''ne⟩ := exists_ne_in_cantorCyl r.fst M'
      have hx'' := hM' hx''cyl
      exact ⟨CompactDispersionCantor.mk ⟨x'', r.snd⟩,
        hH' x'' hx''.1.2 hx''ne r.snd hrJ'',
        hH x'' hx''.1.1 hx''.2 r.snd hrJ'.1⟩
    · have hx' := hM hx'cyl
      exact ⟨CompactDispersionCantor.mk ⟨x', r.snd⟩,
        hH' x' hx'.2 hx'ne r.snd hrJ'',
        hH x' hx'.1 hx'b r.snd hrJ'.1⟩
  have hmem2 : CompactDispersionCantor.mk ⟨cantorBot, cantorHalf2⟩ ∈ W := by
    rw [← hWreg]
    exact interior_maximal hOsub hOo
      ⟨⟨cantorBot, cantorHalf2⟩,
        ⟨hbA, by rw [cantorToUnit_half2, ← cantorToUnit_half1]; exact hpJ'⟩, rfl⟩
  have hbad : cantorHalf2 ∈ B := hWU hmem2 ⟨cantorBot, cantorHalf2⟩ rfl rfl
  simp only [mem_ofPred_eq, cantorHalf2, ne_eq, not_true_eq_false, decide_false,
      Bool.false_eq_true, B] at hbad

/-- `CompactDispersionCantor` has no σ-locally-finite base. -/
theorem compactDispersionCantor_not_sigmaLocallyFiniteBase :
    ¬SigmaLocallyFiniteBase CompactDispersionCantor := by
  intro ⟨B, hBbas, hBlf⟩
  let U (x : ℕ → Bool) : Set CompactDispersionCantor :=
    {q | ∀ r : CantorFiberSpace, CompactDispersionCantor.mk r = q → r.fst = x → r.snd 0 = true}
  have hUo (x : ℕ → Bool) : IsOpen (U x) := by
    rw [isOpen_coinduced]
    have hpre : CompactDispersionCantor.mk ⁻¹' U x =
        {r : CantorFiberSpace | r.fst = x → r.snd 0 = true} := by
      ext r
      constructor
      · intro hr hfst; exact hr r rfl hfst
      · intro hr s hsr hsfst
        by_cases htop : s.snd = cantorTop
        · rw [htop]; rfl
        · have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top htop).mp hsr
          exact hr (heq ▸ hsfst) |> (heq ▸ ·)
    change IsOpen (CompactDispersionCantor.mk ⁻¹' U x)
    rw [hpre]
    exact CantorFiberSpace.isOpen_slice_imp x
      ((isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) 0))
  have hpick (x : ℕ → Bool) :
      ∃ n : ℕ, ∃ V ∈ B n, CompactDispersionCantor.mk ⟨x, cantorHalf1⟩ ∈ V ∧ V ⊆ U x := by
    have hxU : CompactDispersionCantor.mk ⟨x, cantorHalf1⟩ ∈ U x := by
      intro r hr _
      have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top cantorHalf1_ne_top).mp hr.symm
      subst heq; rfl
    obtain ⟨V, hVB, hxV, hVU⟩ := hBbas.exists_subset_of_mem_open hxU (hUo x)
    obtain ⟨n, hVn⟩ := mem_iUnion.mp hVB
    exact ⟨n, V, hVn, hxV, hVU⟩
  choose nf Vf hVfmem hxVf hVfU using hpick
  have hunc_all : ¬(univ : Set (ℕ → Bool)).Countable := by
    rw [countable_univ_iff]
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
      simp [Cardinal.two_power_aleph0, Cardinal.aleph0_lt_continuum])
  have hex_n : ∃ n : ℕ, ¬{x : ℕ → Bool | nf x = n}.Countable := by
    by_contra! hall
    refine hunc_all ((countable_iUnion hall).mono fun x _ ↦ mem_iUnion.mpr ⟨nf x, rfl⟩)
  obtain ⟨n, hn_unc⟩ := hex_n
  -- In the second-countable space `ℕ → Bool`, an uncountable set has a condensation point.
  have hcond : ∃ x₀ ∈ {x : ℕ → Bool | nf x = n},
      ∀ A : Set (ℕ → Bool), IsOpen A → x₀ ∈ A → ¬(A ∩ {x : ℕ → Bool | nf x = n}).Countable := by
    by_contra! hall
    let S := {x : ℕ → Bool | nf x = n}
    obtain ⟨b, hbc, -, hbb⟩ := TopologicalSpace.exists_countable_basis (ℕ → Bool)
    let b' := {W ∈ b | (W ∩ S).Countable}
    have hcov : S ⊆ ⋃ W ∈ b', W ∩ S := by
      intro x hx
      obtain ⟨A, hAo, hxA, hcnt⟩ := hall x hx
      obtain ⟨W, hWb, hxW, hWA⟩ := hbb.exists_subset_of_mem_open hxA hAo
      exact mem_biUnion ⟨hWb, hcnt.mono (inter_subset_inter_left S hWA)⟩ ⟨hxW, hx⟩
    exact hn_unc (((hbc.mono fun _ (h : _ ∈ b') ↦ h.1).biUnion fun _ (h : _ ∈ b') ↦ h.2).mono hcov)
  obtain ⟨x₀, hx₀n, hx₀cond⟩ := hcond
  obtain ⟨W, hWmem, hWfin⟩ := hBlf n (CompactDispersionCantor.mk ⟨x₀, cantorHalf1⟩)
  obtain ⟨W', hW'W, hW'o, hx₀W'⟩ := mem_nhds_iff.mp hWmem
  obtain ⟨A, _, J, hAo, hx₀A, _, _, hJo, hpJ, _, hH⟩ :=
    CantorFiberSpace.isOpen_iff.mp (hW'o.preimage CompactDispersionCantor.continuous_mk)
      ⟨x₀, cantorHalf1⟩ hx₀W'
  let T : Set (ℕ → Bool) := (A ∩ {x : ℕ → Bool | nf x = n}) \ {x₀}
  have hTunc : ¬T.Countable := fun hTc ↦
    hx₀cond A hAo hx₀A ((hTc.union (countable_singleton x₀)).mono fun x hx ↦
      or_iff_not_imp_right.mpr fun hne ↦ ⟨hx, hne⟩)
  -- Only finitely many sets in `B n` meet `W`, so some `V ∈ B n` serves uncountably many `x ∈ T`.
  have hfin_vals : (Vf '' T).Finite := by
    refine (hWfin.image Subtype.val).subset ?_
    rintro _ ⟨x, hxT, rfl⟩
    have hnx : nf x = n := hxT.1.2
    refine ⟨⟨Vf x, hnx ▸ hVfmem x⟩, ?_, rfl⟩
    exact ⟨CompactDispersionCantor.mk ⟨x, cantorHalf1⟩, hxVf x,
      hW'W (hH x hxT.1.1 hxT.2 cantorHalf1 hpJ)⟩
  have hexV : ∃ V ∈ Vf '' T, ¬{x ∈ T | Vf x = V}.Countable := by
    by_contra! hall
    have hcov : T ⊆ ⋃ V ∈ Vf '' T, {x ∈ T | Vf x = V} := fun x hx ↦
      mem_biUnion (show Vf x ∈ Vf '' T from ⟨x, hx, rfl⟩) ⟨hx, rfl⟩
    exact hTunc ((hfin_vals.countable.biUnion hall).mono hcov)
  obtain ⟨V, ⟨x₁_witness, hx₁wT, rfl⟩, hS'unc⟩ := hexV
  let S' := {x ∈ T | Vf x = Vf x₁_witness}
  have hcond' : ∃ x₁ ∈ S', ∀ A₁ : Set (ℕ → Bool), IsOpen A₁ → x₁ ∈ A₁ →
      (A₁ ∩ (S' \ {x₁})).Nonempty := by
    by_contra! hall
    obtain ⟨b, hbc, -, hbb⟩ := TopologicalSpace.exists_countable_basis (ℕ → Bool)
    have hcov : S' ⊆ ⋃ W ∈ {W ∈ b | (W ∩ S').Subsingleton}, W ∩ S' := by
      intro x hx
      obtain ⟨A₁, hA₁o, hxA₁, hemp⟩ := hall x hx
      obtain ⟨W₁, hW₁b, hxW₁, hW₁A₁⟩ := hbb.exists_subset_of_mem_open hxA₁ hA₁o
      refine mem_biUnion ⟨hW₁b, fun y hy z hz ↦ ?_⟩ ⟨hxW₁, hx⟩
      have hyx : y = x := by
        by_contra hne
        exact (Set.eq_empty_iff_forall_notMem.mp hemp) y ⟨hW₁A₁ hy.1, hy.2, hne⟩
      have hzx : z = x := by
        by_contra hne
        exact (Set.eq_empty_iff_forall_notMem.mp hemp) z ⟨hW₁A₁ hz.1, hz.2, hne⟩
      rw [hyx, hzx]
    exact hS'unc (((hbc.mono fun _ (h : _ ∈ {W ∈ b | (W ∩ S').Subsingleton}) ↦ h.1).biUnion
      fun _ (h : _ ∈ {W ∈ b | (W ∩ S').Subsingleton}) ↦ h.2.countable).mono hcov)
  obtain ⟨x₁, hx₁S', hx₁lim⟩ := hcond'
  have hVopen : IsOpen (Vf x₁_witness) :=
    hBbas.isOpen (mem_iUnion.mpr ⟨nf x₁_witness, hVfmem x₁_witness⟩)
  have hx₁inV : CompactDispersionCantor.mk ⟨x₁, cantorHalf1⟩ ∈ Vf x₁_witness :=
    hx₁S'.2 ▸ hxVf x₁
  obtain ⟨A₁, _, J₁, hA₁o, hx₁A₁, _, _, _, hpJ₁, _, hH₁⟩ :=
    CantorFiberSpace.isOpen_iff.mp (hVopen.preimage CompactDispersionCantor.continuous_mk)
      ⟨x₁, cantorHalf1⟩ hx₁inV
  obtain ⟨x₂, hx₂A₁, hx₂S', hx₂ne⟩ := hx₁lim A₁ hA₁o hx₁A₁
  have hmem2 : CompactDispersionCantor.mk ⟨x₂, cantorHalf2⟩ ∈ Vf x₂ := by
    rw [hx₂S'.2]
    exact hH₁ x₂ hx₂A₁ hx₂ne cantorHalf2
      (by rw [cantorToUnit_half2, ← cantorToUnit_half1]; exact hpJ₁)
  have hbad := hVfU x₂ hmem2 ⟨x₂, cantorHalf2⟩ rfl rfl
  simp only [cantorHalf2, ne_eq, not_true_eq_false, decide_false, Bool.false_eq_true] at hbad

/-- `CompactDispersionCantor` is not coherent. -/
theorem compactDispersionCantor_not_coherentSpace :
    ¬CoherentSpace CompactDispersionCantor := by
  intro hCoh
  let baseHalf : Set CompactDispersionCantor :=
    CompactDispersionCantor.mk ''
      {r : CantorFiberSpace | r.fst ≠ cantorBot ∧ cantorToUnit r.snd = 1 / 2}
  let K₁ : Set CompactDispersionCantor :=
    insert (CompactDispersionCantor.mk ⟨cantorBot, cantorHalf1⟩) baseHalf
  let K₂ : Set CompactDispersionCantor :=
    insert (CompactDispersionCantor.mk ⟨cantorBot, cantorHalf2⟩) baseHalf
  have hcomp (y : ℕ → Bool) (hy : cantorToUnit y = 1 / 2) :
      IsCompact (insert (CompactDispersionCantor.mk ⟨cantorBot, y⟩) baseHalf) := by
    refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
    obtain ⟨A, _, J, hAo, hbA, _, _, _, hyJ, _, hH⟩ :=
      CantorFiberSpace.isOpen_iff.mp ((hUo i₀).preimage CompactDispersionCantor.continuous_mk)
        ⟨cantorBot, y⟩ hi₀
    let S : Set ((ℕ → Bool) × (ℕ → Bool)) :=
      Aᶜ ×ˢ (cantorToUnit ⁻¹' {1 / 2})
    have hScomp : IsCompact S :=
      (isClosed_compl_iff.mpr hAo).isCompact.prod
        (isClosed_singleton.preimage continuous_cantorToUnit).isCompact
    have hKrem : IsCompact ((fun p : (ℕ → Bool) × (ℕ → Bool) ↦
        CompactDispersionCantor.mk ⟨p.1, p.2⟩) '' S) :=
      hScomp.image (CompactDispersionCantor.continuous_mk.comp CantorFiberSpace.continuous_ofProd)
    have hrem_cov : ((fun p : (ℕ → Bool) × (ℕ → Bool) ↦
        CompactDispersionCantor.mk ⟨p.1, p.2⟩) '' S) ⊆ ⋃ i, U i := by
      rintro _ ⟨⟨x, z⟩, ⟨hxA, hz⟩, rfl⟩
      exact hcov (Or.inr ⟨⟨x, z⟩, ⟨fun (h : x = cantorBot) ↦ hxA (h ▸ hbA), hz⟩, rfl⟩)
    obtain ⟨s, hs⟩ := hKrem.elim_finite_subcover U hUo hrem_cov
    classical
    refine ⟨insert i₀ s, fun q hq ↦ ?_⟩
    rcases hq with rfl | ⟨r, ⟨hrne, hr12⟩, rfl⟩
    · exact mem_biUnion (Finset.mem_insert_self i₀ s) hi₀
    · by_cases hrA : r.fst ∈ A
      · exact mem_biUnion (Finset.mem_insert_self i₀ s)
          (hH r.fst hrA hrne r.snd (by rw [hr12, ← hy]; exact hyJ))
      · have hmem := hs ⟨(r.fst, r.snd), ⟨hrA, hr12⟩, rfl⟩
        rw [mem_iUnion₂] at hmem ⊢
        obtain ⟨i, hi, hri⟩ := hmem
        exact ⟨i, Finset.mem_insert_of_mem hi, hri⟩
  have hK₁comp : IsCompact K₁ := hcomp cantorHalf1 cantorToUnit_half1
  have hK₂comp : IsCompact K₂ := hcomp cantorHalf2 cantorToUnit_half2
  have hsat (K : Set CompactDispersionCantor) : IsSaturated K := by
    rw [isSaturated_iff_forall_specLE]
    intro x hxK y hxy
    have hmem : x ∈ ({y} : Set CompactDispersionCantor) :=
      hxy {y} ⟨isClosed_singleton, Subset.rfl⟩
    exact (mem_singleton_iff.mp hmem) ▸ hxK
  have hinter_comp : IsCompact (K₁ ∩ K₂) :=
    hCoh.isCompact_inter K₁ K₂ hK₁comp (hsat K₁) hK₂comp (hsat K₂)
  have hinter_eq : K₁ ∩ K₂ = baseHalf := by
    ext q
    constructor
    · rintro ⟨(rfl | h1), (h2 | h2)⟩
      · exfalso
        have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top cantorHalf1_ne_top).mp h2
        exact cantorHalf1_ne_cantorHalf2 (congrArg CantorFiberSpace.snd heq)
      · exact h2
      · exact h1
      · exact h1
    · intro h
      exact ⟨Or.inr h, Or.inr h⟩
  rw [hinter_eq] at hinter_comp
  let W : ℕ → Set CompactDispersionCantor := fun n ↦
    CompactDispersionCantor.mk ''
      {r : CantorFiberSpace | r.snd ≠ cantorTop ∧ ∃ k < n, r.fst k ≠ cantorBot k}
  have hpreW (n : ℕ) : CompactDispersionCantor.mk ⁻¹' W n =
      {r : CantorFiberSpace | r.snd ≠ cantorTop ∧ ∃ k < n, r.fst k ≠ cantorBot k} := by
    ext r
    constructor
    · rintro ⟨s, hs, hsr⟩
      exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hs.1).mp hsr ▸ hs
    · intro hr; exact ⟨r, hr, rfl⟩
  have hWo (n : ℕ) : IsOpen (W n) := by
    change IsOpen (CompactDispersionCantor.mk ⁻¹' W n)
    rw [hpreW]
    have h1 : IsOpen {r : CantorFiberSpace | r.snd ≠ cantorTop} := by
      have : {r : CantorFiberSpace | r.snd ≠ cantorTop} =
          (fun r : CantorFiberSpace ↦ cantorToUnit r.snd) ⁻¹' Iio 1 := by
        ext r
        simp only [mem_ofPred_eq, mem_preimage, mem_Iio]
        exact ⟨fun h ↦ lt_of_le_of_ne (cantorToUnit_le_one _)
            (fun e ↦ h (cantorToUnit_eq_one_iff.mp e)),
          fun h e ↦ by rw [e, cantorToUnit_top] at h; exact lt_irrefl _ h⟩
      rw [this]
      exact isOpen_Iio.preimage CantorFiberSpace.continuous_height
    have h2 : IsOpen {x : ℕ → Bool | ∃ k < n, x k ≠ cantorBot k} := by
      have : {x : ℕ → Bool | ∃ k < n, x k ≠ cantorBot k} =
          ⋃ k ∈ Finset.range n, (fun x : ℕ → Bool ↦ x k) ⁻¹' ({cantorBot k}ᶜ : Set Bool) := by
        ext x; simp only [cantorBot, ne_eq, Bool.not_eq_false, mem_ofPred_eq, Finset.mem_range,
            Bool.compl_singleton, Bool.not_false, mem_iUnion, mem_preimage, mem_singleton_iff,
            exists_prop]
      rw [this]
      exact isOpen_biUnion fun k _ ↦
        (isOpen_discrete ({cantorBot k}ᶜ : Set Bool)).preimage
          (continuous_apply (A := fun _ : ℕ ↦ Bool) k)
    exact h1.inter (h2.preimage CantorFiberSpace.continuous_fst)
  have hcov : baseHalf ⊆ ⋃ n : ℕ, W n := by
    rintro _ ⟨r, ⟨hrne, hr12⟩, rfl⟩
    have hex : ∃ k : ℕ, r.fst k ≠ cantorBot k := by
      by_contra! hall; exact hrne (funext hall)
    obtain ⟨k, hk⟩ := hex
    have hne : r.snd ≠ cantorTop := fun h ↦ by
      rw [h, cantorToUnit_top] at hr12; norm_num at hr12
    exact mem_iUnion.mpr ⟨k + 1, r, ⟨hne, k, Nat.lt_succ_self k, hk⟩, rfl⟩
  obtain ⟨s, hs⟩ := hinter_comp.elim_finite_subcover W hWo hcov
  let N : ℕ := s.sup id
  obtain ⟨x', hx'cyl, hx'ne⟩ := exists_ne_in_cantorCyl cantorBot N
  have hmem : CompactDispersionCantor.mk ⟨x', cantorHalf1⟩ ∈ baseHalf :=
    ⟨⟨x', cantorHalf1⟩, ⟨hx'ne, cantorToUnit_half1⟩, rfl⟩
  obtain ⟨n, hns, r, ⟨hrne, k, hkn, hfk⟩, hr⟩ := mem_iUnion₂.mp (hs hmem)
  have heq := (CompactDispersionCantor.mk_eq_mk_of_ne_top hrne).mp hr
  subst heq
  exact hfk (hx'cyl k (lt_of_lt_of_le hkn (Finset.le_sup (f := id) hns)))

/-- `CompactDispersionCantor` is of second category (not meagre). -/
theorem compactDispersionCantor_not_isMeagre_univ :
    ¬IsMeagre (univ : Set CompactDispersionCantor) := by
  intro hm
  rw [isMeagre_iff_countable_union_isNowhereDense] at hm
  obtain ⟨S, hSnd, hSc, hcov⟩ := hm
  let g : (ℕ → Bool) × (ℕ → Bool) → CompactDispersionCantor :=
    fun p ↦ CompactDispersionCantor.mk ⟨p.1, p.2⟩
  have hg : Continuous g :=
    CompactDispersionCantor.continuous_mk.comp CantorFiberSpace.continuous_ofProd
  have hnd (s : Set CompactDispersionCantor) (hs : IsNowhereDense s) :
      IsNowhereDense (g ⁻¹' closure s) := by
    rw [IsNowhereDense, (isClosed_closure.preimage hg).closure_eq]
    refine eq_empty_iff_forall_notMem.mpr fun p hp ↦ ?_
    obtain ⟨U, hUsub, hUo, hpU⟩ := mem_interior.mp hp
    obtain ⟨A, B, hAo, hBo, hpA, hpB, hAB⟩ := isOpen_prod_iff.mp hUo p.1 p.2 hpU
    obtain ⟨m, hmB⟩ := exists_cantorCyl_subset hBo hpB
    -- On `cantorCyl p.2 m`, `cantorToUnit` maps onto a closed dyadic interval `[a, a + 2^{-m}]`.
    let c₀ : ℕ → Bool := fun k ↦ if k < m then p.2 k else false
    let c₁ : ℕ → Bool := fun k ↦ if k < m then p.2 k else true
    let a : ℝ := cantorToUnit c₀
    let b : ℝ := cantorToUnit c₁
    have hltab : a < b := by
      have hsum : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1)) 1 := by
        have h0 : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ n) 2 := by
          simpa only [one_div, inv_pow] using hasSum_geometric_two
        have h1 := h0.mul_left (1 / 2)
        simpa only [one_div, pow_succ', inv_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
            inv_mul_cancel₀] using h1
      have hs0 : Summable (fun n : ℕ ↦ if c₀ n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
        Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
          (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
      have hs1 : Summable (fun n : ℕ ↦ if c₁ n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
        Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
          (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
      exact hs0.tsum_lt_tsum (i := m) (fun k ↦ by
        by_cases hk : k < m
        · simp only [Bool.ite_false_right, hk, decide_true, Bool.true_and, one_div, inv_pow,
            Bool.ite_true_right, Bool.not_true, Bool.false_or, Std.le_refl, c₀, c₁]
        · simp only [c₀, c₁, hk, ↓reduceIte, Bool.false_eq_true]
          positivity)
        (by simp [c₀, c₁]) hs1
    have hb1 : b ≤ 1 := cantorToUnit_le_one c₁
    have hsurj_ab : ∀ t ∈ Ioo a b, ∃ y ∈ cantorCyl p.2 m, cantorToUnit y = t := by
      intro t ⟨hat, htb⟩
      -- Shift `t - a` by `2^m` to lie in `[0, 1]`, expand in binary, and prepend `p.2` on `< m`.
      have hba : b - a = ((1 : ℝ) / 2) ^ m := by
        have hsum : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1)) 1 := by
          have h0 : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ n) 2 := by
            simpa only [one_div, inv_pow] using hasSum_geometric_two
          have h1 := h0.mul_left (1 / 2)
          simpa only [one_div, pow_succ', inv_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
              inv_mul_cancel₀] using h1
        have hs0 : Summable (fun n : ℕ ↦ if c₀ n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
          Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
            (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
        have hs1 : Summable (fun n : ℕ ↦ if c₁ n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
          Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
            (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
        have hsub : b - a = ∑' n : ℕ, if m ≤ n then ((1 : ℝ) / 2) ^ (n + 1) else 0 := by
          unfold a b cantorToUnit
          rw [← hs1.tsum_sub hs0]
          congr 1; ext n
          by_cases hn : n < m
          · have hnot : ¬ m ≤ n := not_le.mpr hn
            simp only [Bool.ite_true_right, hn, decide_true, Bool.not_true, Bool.false_or, one_div,
                inv_pow, Bool.ite_false_right, Bool.true_and, sub_self, hnot, ↓reduceIte, c₁, c₀]
          · have hge : m ≤ n := not_lt.mp hn
            simp only [Bool.ite_true_right, hn, decide_false, Bool.not_false, Bool.true_or,
                ↓reduceIte, one_div, inv_pow, Bool.ite_false_right, Bool.false_and,
                Bool.false_eq_true, sub_zero, hge, c₁, c₀]
        rw [hsub]
        have htail : HasSum (fun k : ℕ ↦ ((1 : ℝ) / 2) ^ (m + k + 1)) (((1 : ℝ) / 2) ^ m) := by
          have hmul := hsum.mul_left (((1 : ℝ) / 2) ^ m)
          rw [mul_one] at hmul
          refine hmul.congr_fun fun k ↦ ?_
          rw [← pow_add]; ring_nf
        have hfull : HasSum (fun n : ℕ ↦ if m ≤ n then ((1 : ℝ) / 2) ^ (n + 1) else 0)
            (((1 : ℝ) / 2) ^ m) := by
          rw [← hasSum_nat_add_iff' m]
          have hzero : ∑ i ∈ Finset.range m, (if m ≤ i then ((1 : ℝ) / 2) ^ (i + 1) else 0) = 0 :=
            Finset.sum_eq_zero fun i hi ↦ by
              have hlt : ¬ m ≤ i := not_le.mpr (Finset.mem_range.mp hi)
              simp only [hlt, ↓reduceIte]
          rw [hzero, sub_zero]
          refine htail.congr_fun fun k ↦ ?_
          have hge : m ≤ k + m := Nat.le_add_left m k
          simp only [Nat.add_comm, le_add_iff_nonneg_right, zero_le, ↓reduceIte, one_div, inv_pow]
        exact hfull.tsum_eq
      let u : ℝ := (t - a) * (2 : ℝ) ^ m
      have hu0 : 0 ≤ u := mul_nonneg (by linarith) (by positivity)
      have hu1 : u ≤ 1 := by
        have h1 : t - a ≤ ((1 : ℝ) / 2) ^ m := by linarith
        calc (t - a) * (2 : ℝ) ^ m
            ≤ ((1 : ℝ) / 2) ^ m * (2 : ℝ) ^ m := mul_le_mul_of_nonneg_right h1 (by positivity)
          _ = 1 := by rw [← mul_pow]; norm_num
      have hurange : u ∈ range cantorToUnit := by
        rw [range_cantorToUnit]; exact ⟨hu0, hu1⟩
      obtain ⟨w, hw⟩ := hurange
      let y : ℕ → Bool := fun k ↦ if hk : k < m then p.2 k else w (k - m)
      refine ⟨y, fun k hk ↦ by simp only [dite_eq_ite, hk, ↓reduceIte, y], ?_⟩
      have hsum : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1)) 1 := by
        have h0 : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ n) 2 := by
          simpa only [one_div, inv_pow] using hasSum_geometric_two
        have h1 := h0.mul_left (1 / 2)
        simpa only [one_div, pow_succ', inv_pow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
            inv_mul_cancel₀] using h1
      have hs0 : Summable (fun n : ℕ ↦ if c₀ n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
        Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
          (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
      have hsy : Summable (fun n : ℕ ↦ if y n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
        Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
          (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
      have hdiff : cantorToUnit y - a = ((1 : ℝ) / 2) ^ m * cantorToUnit w := by
        unfold a cantorToUnit
        rw [← hsy.tsum_sub hs0]
        have hsw : Summable (fun k : ℕ ↦ if w k then ((1 : ℝ) / 2) ^ (k + 1) else 0) :=
          Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
            (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
        have hfull : HasSum (fun n : ℕ ↦
            (if y n = true then ((1 : ℝ) / 2) ^ (n + 1) else 0) -
              (if c₀ n = true then ((1 : ℝ) / 2) ^ (n + 1) else 0))
            (((1 : ℝ) / 2) ^ m * ∑' k : ℕ, if w k then ((1 : ℝ) / 2) ^ (k + 1) else 0) := by
          rw [← hasSum_nat_add_iff' m]
          have hzero : ∑ i ∈ Finset.range m,
              ((if y i = true then ((1 : ℝ) / 2) ^ (i + 1) else 0) -
                (if c₀ i = true then ((1 : ℝ) / 2) ^ (i + 1) else 0)) = 0 :=
            Finset.sum_eq_zero fun i hi ↦ by
              have hlt : i < m := Finset.mem_range.mp hi
              simp only [dite_eq_ite, hlt, ↓reduceIte, one_div, inv_pow, Bool.ite_false_right,
                  decide_true, Bool.true_and, sub_self, y, c₀]
          rw [hzero, sub_zero]
          refine (hsw.hasSum.mul_left (((1 : ℝ) / 2) ^ m)).congr_fun fun k ↦ ?_
          have hnot : ¬ k + m < m := by omega
          simp only [y, c₀, hnot, ↓reduceDIte, ↓reduceIte, Bool.false_eq_true, sub_zero,
            Nat.add_sub_cancel]
          split_ifs
          · rw [← pow_add, show m + (k + 1) = k + m + 1 by omega]
          · ring
        exact hfull.tsum_eq
      rw [hw] at hdiff
      have hmul : ((1 : ℝ) / 2) ^ m * u = t - a := by
        unfold u
        rw [mul_comm (t - a), ← mul_assoc, ← mul_pow]
        norm_num
      linarith
    let O : Set CompactDispersionCantor :=
      CompactDispersionCantor.mk ''
        {r : CantorFiberSpace | r.fst ∈ A ∧ cantorToUnit r.snd ∈ Ioo a b}
    have hpreO : CompactDispersionCantor.mk ⁻¹' O =
        {r : CantorFiberSpace | r.fst ∈ A ∧ cantorToUnit r.snd ∈ Ioo a b} := by
      ext r
      constructor
      · rintro ⟨q, hq, hqr⟩
        have hqne : q.snd ≠ cantorTop := fun h ↦ by
          have := hq.2.2; rw [h, cantorToUnit_top] at this; linarith
        exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hqne).mp hqr ▸ hq
      · intro hr; exact ⟨r, hr, rfl⟩
    have hOo : IsOpen O := by
      change IsOpen (CompactDispersionCantor.mk ⁻¹' O)
      rw [hpreO]
      exact (hAo.preimage CantorFiberSpace.continuous_fst).inter
        (isOpen_Ioo.preimage CantorFiberSpace.continuous_height)
    have hOsub : O ⊆ closure s := by
      rintro _ ⟨r, ⟨hrA, hrab⟩, rfl⟩
      rw [mem_closure_iff]
      intro V hVo hrV
      obtain ⟨A', _, J', hA'o, hrA', _, _, _, hrJ', _, hH'⟩ :=
        CantorFiberSpace.isOpen_iff.mp (hVo.preimage CompactDispersionCantor.continuous_mk) r hrV
      obtain ⟨M, hM⟩ := exists_cantorCyl_subset (hAo.inter hA'o) ⟨hrA, hrA'⟩
      obtain ⟨x', hx'cyl, hx'ne⟩ := exists_ne_in_cantorCyl r.fst M
      obtain ⟨y', hy'cyl, hy't⟩ := hsurj_ab (cantorToUnit r.snd) hrab
      have hmemV : CompactDispersionCantor.mk ⟨x', y'⟩ ∈ V :=
        hH' x' (hM hx'cyl).2 hx'ne y' (hy't.symm ▸ hrJ')
      have hmemCl : CompactDispersionCantor.mk ⟨x', y'⟩ ∈ closure s :=
        hUsub (hAB (show (x', y') ∈ A ×ˢ B from ⟨(hM hx'cyl).1, hmB hy'cyl⟩))
      exact mem_closure_iff.mp hmemCl V hVo hmemV
    obtain ⟨y₀, _, hy₀⟩ := hsurj_ab ((a + b) / 2) ⟨by linarith, by linarith⟩
    have hne : (interior (closure s)).Nonempty :=
      ⟨CompactDispersionCantor.mk ⟨p.1, y₀⟩,
        interior_maximal hOsub hOo ⟨⟨p.1, y₀⟩, ⟨hpA, by rw [hy₀]; constructor <;> linarith⟩, rfl⟩⟩
    rw [IsNowhereDense] at hs
    rw [hs] at hne
    exact hne.ne_empty rfl
  have hmeagre : IsMeagre (univ : Set ((ℕ → Bool) × (ℕ → Bool))) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun s ↦ g ⁻¹' closure s) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨s, hsS, rfl⟩
      exact hnd s (hSnd s hsS)
    · intro p _
      obtain ⟨s, hsS, hps⟩ := mem_sUnion.mp (hcov (mem_univ (g p)))
      exact mem_sUnion.mpr ⟨g ⁻¹' closure s, ⟨s, hsS, rfl⟩, subset_closure hps⟩
  have hres : (∅ : Set ((ℕ → Bool) × (ℕ → Bool))) ∈ residual ((ℕ → Bool) × (ℕ → Bool)) := by
    simpa only [IsMeagre, compl_univ] using hmeagre
  exact (dense_of_mem_residual hres).nonempty.ne_empty rfl

/-! #### `AttachedCompactDispersionCantor` -/

/-- `AttachedCompactDispersionCantor` has cardinality continuum. -/
theorem attachedCompactDispersionCantor_cardinal_eq :
    #AttachedCompactDispersionCantor = 𝔠 := by
  apply le_antisymm
  · have hinj : Function.Injective (fun z : AttachedCompactDispersionCantor ↦
        (z.val.1, z.val.2)) := fun a b h ↦
      Subtype.ext (Prod.ext (congrArg Prod.fst h) (congrArg Prod.snd h))
    calc #AttachedCompactDispersionCantor
        ≤ #(CompactDispersionCantor × Prop) := Cardinal.mk_le_of_injective hinj
      _ = #CompactDispersionCantor * #Prop := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id,
          id_eq, Cardinal.mk_fintype, Fintype.card_prop, Nat.cast_ofNat]
      _ = 𝔠 * 2 := by
        rw [compactDispersionCantor_cardinal_eq]
        have hprop : #Prop = 2 := by
          have e : Prop ≃ Bool := Equiv.propEquivBool
          rw [Cardinal.mk_congr e, Cardinal.mk_bool]
        rw [hprop]
      _ = 𝔠 := by
        apply le_antisymm
        · have h2 : (2 : Cardinal) ≤ 𝔠 :=
            (Cardinal.natCast_le_aleph0 (n := 2)).trans Cardinal.aleph0_le_continuum
          calc 𝔠 * 2 ≤ 𝔠 * 𝔠 := mul_le_mul_right h2 𝔠
            _ = 𝔠 := Cardinal.continuum_mul_self
        · exact le_mul_of_one_le_right zero_le (by norm_num)
  · rw [← compactDispersionCantor_cardinal_eq]
    have hinj : Function.Injective (PointAttachment.base CompactDispersionCantor.apex) :=
      fun a b h ↦ congrArg (fun z : AttachedCompactDispersionCantor ↦ z.val.1) h
    exact Cardinal.mk_le_of_injective hinj

/-- `AttachedCompactDispersionCantor` is separable. -/
theorem attachedCompactDispersionCantor_separableSpace :
    TopologicalSpace.SeparableSpace AttachedCompactDispersionCantor := by
  have _ : TopologicalSpace.SeparableSpace CompactDispersionCantor :=
    compactDispersionCantor_separableSpace
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense CompactDispersionCantor
  refine ⟨⟨insert (PointAttachment.point CompactDispersionCantor.apex)
      (PointAttachment.base CompactDispersionCantor.apex '' D),
    (hDc.image _).insert _, fun z ↦ ?_⟩⟩
  rcases PointAttachment.eq_base_or_point CompactDispersionCantor.apex z with ⟨x, rfl⟩ | rfl
  · have hx : x ∈ closure D := hDd x
    have hmem : PointAttachment.base CompactDispersionCantor.apex x ∈
        closure (PointAttachment.base CompactDispersionCantor.apex '' D) :=
      image_closure_subset_closure_image (PointAttachment.continuous_base _) ⟨x, hx, rfl⟩
    exact closure_mono (subset_insert _ _) hmem
  · exact subset_closure (mem_insert _ _)

/-- `AttachedCompactDispersionCantor` is sequentially compact. -/
theorem attachedCompactDispersionCantor_seqCompactSpace :
    SeqCompactSpace AttachedCompactDispersionCantor := by
  have _ : SeqCompactSpace CompactDispersionCantor := compactDispersionCantor_seqCompactSpace
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hinf : {n : ℕ | u n = PointAttachment.point CompactDispersionCantor.apex}.Infinite
  · let φ : ℕ → ℕ := Nat.nth (fun n ↦ u n = PointAttachment.point CompactDispersionCantor.apex)
    have hφmono : StrictMono φ := Nat.nth_strictMono hinf
    refine ⟨PointAttachment.point CompactDispersionCantor.apex, mem_univ _, φ, hφmono, ?_⟩
    exact tendsto_const_nhds.congr fun n ↦ (Nat.nth_mem_of_infinite hinf n).symm
  · rw [Set.not_infinite] at hinf
    obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ n ≥ N,
        u n ≠ PointAttachment.point CompactDispersionCantor.apex := by
      rcases hinf.bddAbove with ⟨M, hM⟩
      exact ⟨M + 1, fun n hn heq ↦ by have := hM heq; omega⟩
    let v : ℕ → CompactDispersionCantor := fun n ↦ (u (n + N)).val.1
    obtain ⟨x, -, φ, hφmono, hφ⟩ := isSeqCompact_univ (x := v) (fun _ ↦ mem_univ _)
    refine ⟨PointAttachment.base CompactDispersionCantor.apex x, mem_univ _,
      fun k ↦ φ k + N, hφmono.add_const N, ?_⟩
    have hcont :=
      (PointAttachment.continuous_base CompactDispersionCantor.apex).continuousAt.tendsto.comp hφ
    refine hcont.congr fun k ↦ ?_
    rcases PointAttachment.eq_base_or_point CompactDispersionCantor.apex (u (φ k + N)) with
      ⟨y, hy⟩ | hpt
    · change PointAttachment.base _ (u (φ k + N)).val.1 = u (φ k + N)
      rw [hy]; rfl
    · exact (hN (φ k + N) (Nat.le_add_left N (φ k)) hpt).elim

/-- `AttachedCompactDispersionCantor` is first countable. -/
theorem attachedCompactDispersionCantor_firstCountableTopology :
    FirstCountableTopology AttachedCompactDispersionCantor := by
  let : FirstCountableTopology CompactDispersionCantor :=
    compactDispersionCantor_firstCountableTopology
  let : FirstCountableTopology Prop := by
    refine ⟨fun x ↦ ?_⟩
    have : Countable (Set Prop) := inferInstance
    have hbas : (𝓝 x).HasBasis (fun U : Set Prop ↦ U ∈ 𝓝 x) id := Filter.basis_sets (𝓝 x)
    exact Filter.HasCountableBasis.isCountablyGenerated ⟨hbas, Set.to_countable _⟩
  exact IsInducing.firstCountableTopology (f := Subtype.val) ⟨rfl⟩

/-- `AttachedCompactDispersionCantor` is of second category: the attached point is isolated. -/
theorem attachedCompactDispersionCantor_not_isMeagre_univ :
    ¬IsMeagre (univ : Set AttachedCompactDispersionCantor) := by
  have hopen : IsOpen ({PointAttachment.point CompactDispersionCantor.apex} :
      Set AttachedCompactDispersionCantor) := by
    have heq : ({PointAttachment.point CompactDispersionCantor.apex} :
        Set AttachedCompactDispersionCantor) =
        Subtype.val ⁻¹' (univ ×ˢ {True}) := by
      ext z
      rcases z with ⟨⟨x, p⟩, hp⟩
      constructor
      · intro h
        have h2 : p = True := congrArg (fun w : AttachedCompactDispersionCantor ↦ w.val.2) h
        exact ⟨trivial, h2⟩
      · rintro ⟨-, h2⟩
        apply Subtype.ext
        exact Prod.ext (hp (h2.symm ▸ trivial)) h2
    rw [heq]
    have htrue : IsOpen ({True} : Set Prop) := isOpen_singleton_true
    exact (isOpen_univ.prod htrue).preimage continuous_subtypeVal
  intro hmeagre
  rw [isMeagre_iff_countable_union_isNowhereDense] at hmeagre
  obtain ⟨S, hSnd, _, hcov⟩ := hmeagre
  obtain ⟨s, hsS, hpt⟩ :=
    mem_sUnion.mp (hcov (mem_univ (PointAttachment.point CompactDispersionCantor.apex)))
  have hsub : ({PointAttachment.point CompactDispersionCantor.apex} :
      Set AttachedCompactDispersionCantor) ⊆ closure s :=
    singleton_subset_iff.mpr (subset_closure hpt)
  have hmem : PointAttachment.point CompactDispersionCantor.apex ∈ interior (closure s) :=
    interior_maximal hsub hopen (mem_singleton _)
  have hemp := hSnd s hsS
  rw [IsNowhereDense] at hemp
  rw [hemp] at hmem
  exact hmem

/-- `AttachedCompactDispersionCantor` is not locally compact, not semiregular, not coherent, and
has no σ-locally finite base, because `{z | z.val.1 ≠ apex}` is an open copy of
`CompactDispersionCantor \ {apex}`. -/
private theorem attachedCompactDispersionCantor_isOpenEmbedding_nonApex :
    IsOpenEmbedding (fun x : {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} ↦
      PointAttachment.base CompactDispersionCantor.apex x.val) := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rw [isInducing_iff]
    ext s
    constructor
    · intro hs
      obtain ⟨U, hUo, hUs⟩ := isOpen_induced_iff.mp hs
      refine ⟨Subtype.val ⁻¹' ((U ∩ {CompactDispersionCantor.apex}ᶜ) ×ˢ univ),
        ((hUo.inter isClosed_singleton.isOpen_compl).prod isOpen_univ).preimage
          continuous_subtypeVal, ?_⟩
      ext ⟨y, hy⟩
      exact ⟨fun h ↦ by rw [← hUs]; exact h.1.1,
        fun h ↦ ⟨⟨by rw [← hUs] at h; exact h, hy⟩, trivial⟩⟩
    · rintro ⟨V, hVo, rfl⟩
      exact hVo.preimage ((PointAttachment.continuous_base _).comp continuous_subtypeVal)
  · intro a b h
    exact Subtype.ext (congrArg (fun z : AttachedCompactDispersionCantor ↦ z.val.1) h)
  · have hr : range (fun x : {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} ↦
        PointAttachment.base CompactDispersionCantor.apex x.val) =
        Subtype.val ⁻¹'
          (({CompactDispersionCantor.apex}ᶜ : Set CompactDispersionCantor) ×ˢ univ) := by
      ext z
      rcases z with ⟨⟨x, p⟩, hp⟩
      constructor
      · rintro ⟨⟨y, hy⟩, h⟩
        have h1 : y = x := congrArg (fun w : AttachedCompactDispersionCantor ↦ w.val.1) h
        exact ⟨h1 ▸ hy, trivial⟩
      · rintro ⟨hne, -⟩
        have hpF : p = False := eq_false fun ht ↦ hne (hp ht)
        refine ⟨⟨x, hne⟩, Subtype.ext (Prod.ext rfl hpF.symm)⟩
    rw [hr]
    exact (isClosed_singleton.isOpen_compl.prod isOpen_univ).preimage continuous_subtypeVal

/-- `AttachedCompactDispersionCantor` has no σ-locally finite base. -/
theorem attachedCompactDispersionCantor_not_sigmaLocallyFiniteBase :
    ¬SigmaLocallyFiniteBase AttachedCompactDispersionCantor := by
  intro hSLFB
  have hemb : IsInducing (PointAttachment.base CompactDispersionCantor.apex) := by
    rw [isInducing_iff]
    ext U
    constructor
    · intro hU
      refine ⟨Subtype.val ⁻¹' (U ×ˢ univ), (hU.prod isOpen_univ).preimage continuous_subtypeVal, ?_⟩
      ext x; exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, trivial⟩⟩
    · rintro ⟨V, hVo, rfl⟩
      exact hVo.preimage (PointAttachment.continuous_base _)
  exact compactDispersionCantor_not_sigmaLocallyFiniteBase
    (sigmaLocallyFiniteBase_of_isInducing hemb)

/-- Test open set around `⟨cantorBot, cantorHalf1⟩` used to refute local compactness. -/
private def nonApexTestOpen : Set CompactDispersionCantor :=
  CompactDispersionCantor.mk ''
    ({p : CantorFiberSpace | p.fst = cantorBot → p.snd 0 = true} ∩ {p | p.snd ≠ cantorTop})

private theorem isOpen_nonApexTestOpen : IsOpen nonApexTestOpen := by
  have hpreW : CompactDispersionCantor.mk ⁻¹' nonApexTestOpen =
      {p : CantorFiberSpace | p.fst = cantorBot → p.snd 0 = true} ∩ {p | p.snd ≠ cantorTop} := by
    ext p
    constructor
    · rintro ⟨q, ⟨hq1, hq2⟩, hqp⟩
      exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hq2).mp hqp ▸ ⟨hq1, hq2⟩
    · exact fun hp ↦ ⟨p, hp, rfl⟩
  change IsOpen (CompactDispersionCantor.mk ⁻¹' nonApexTestOpen)
  rw [hpreW]
  have hB : IsOpen {y : ℕ → Bool | y 0 = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) 0)
  have hnt : IsOpen {p : CantorFiberSpace | p.snd ≠ cantorTop} := by
    have : {p : CantorFiberSpace | p.snd ≠ cantorTop} =
        (fun p : CantorFiberSpace ↦ cantorToUnit p.snd) ⁻¹' ({1}ᶜ : Set ℝ) := by
      ext p; simp only [ne_eq, mem_ofPred_eq, preimage_compl, mem_compl_iff, mem_preimage,
          mem_singleton_iff, cantorToUnit_eq_one_iff]
    rw [this]
    exact isClosed_singleton.isOpen_compl.preimage CantorFiberSpace.continuous_height
  exact (CantorFiberSpace.isOpen_slice_imp cantorBot hB).inter hnt

/-- `{y : CompactDispersionCantor // y ≠ apex}` is not locally compact. -/
private theorem not_locallyCompactSpace_nonApex :
    ¬LocallyCompactSpace {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} := by
  intro hLCsub
  let x₀ : ℕ → Bool := cantorBot
  let y₁ : ℕ → Bool := cantorHalf1
  let y₁_ne : y₁ ≠ cantorTop := fun h ↦ by
    have := congrFun h 1; simp [y₁, cantorHalf1, cantorTop] at this
  let p₀ : {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} :=
    ⟨CompactDispersionCantor.mk ⟨x₀, y₁⟩,
      fun h ↦ y₁_ne ((CompactDispersionCantor.mk_eq_apex_iff _).mp h)⟩
  obtain ⟨K, hKnhds, hKW, hKcomp⟩ := hLCsub.local_compact_nhds p₀
    (Subtype.val ⁻¹' nonApexTestOpen)
    ((isOpen_nonApexTestOpen.preimage continuous_subtypeVal).mem_nhds
      ⟨⟨x₀, y₁⟩, ⟨fun _ ↦ rfl, y₁_ne⟩, rfl⟩)
  obtain ⟨V, hVK, hVo, hp₀V⟩ := mem_nhds_iff.mp hKnhds
  let V' : Set CompactDispersionCantor := Subtype.val '' V
  have hV'o : IsOpen V' := (isOpen_compl_iff.mpr isClosed_singleton).isOpenMap_subtypeVal V hVo
  have hp₀V' : CompactDispersionCantor.mk ⟨x₀, y₁⟩ ∈ V' := ⟨p₀, hp₀V, rfl⟩
  obtain ⟨A, _, J, hAo, hx₀A, _, _, hJo, hy₁J, _, hH⟩ :=
    CantorFiberSpace.isOpen_iff.mp
      (hV'o.preimage CompactDispersionCantor.continuous_mk) ⟨x₀, y₁⟩ hp₀V'
  rw [cantorToUnit_half1] at hy₁J
  obtain ⟨δ, hδpos, hδsub⟩ := Metric.isOpen_iff.mp hJo (1 / 2) hy₁J
  let t : ℝ := max (1 / 4) (1 / 2 - δ / 2)
  have ht_lt : t < 1 / 2 := max_lt (by norm_num) (by linarith)
  have ht_pos : 0 < t := lt_of_lt_of_le (by norm_num) (le_max_left _ _)
  have htJ : t ∈ J := hδsub (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have hge : 1 / 2 - δ / 2 ≤ t := le_max_right _ _
    constructor <;> linarith)
  have htrange : t ∈ range cantorToUnit := by
    rw [range_cantorToUnit]; exact ⟨ht_pos.le, by linarith⟩
  obtain ⟨y₀, hy₀⟩ := htrange
  have hy₀_ne_top : y₀ ≠ cantorTop := fun h ↦ by rw [h, cantorToUnit_top] at hy₀; linarith
  obtain ⟨N, hN⟩ := exists_cantorCyl_subset hAo hx₀A
  let seq : ℕ → ℕ → Bool := fun n k ↦ if k = N + n then true else x₀ k
  have hseq_cyl : ∀ n, seq n ∈ cantorCyl x₀ N := fun n k hk ↦ by
    have : k ≠ N + n := by omega
    simp only [Bool.ite_true_left, this, decide_false, Bool.false_or, seq]
  have hseq_ne : ∀ n, seq n ≠ x₀ := fun n h ↦ by
    have := congrFun h (N + n)
    simp [seq, x₀, cantorBot] at this
  let pts : ℕ → {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} :=
    fun n ↦ ⟨CompactDispersionCantor.mk ⟨seq n, y₀⟩,
      fun h ↦ hy₀_ne_top ((CompactDispersionCantor.mk_eq_apex_iff _).mp h)⟩
  have hpts_in_K : ∀ n, pts n ∈ K := fun n ↦ by
    have hmemV' : CompactDispersionCantor.mk ⟨seq n, y₀⟩ ∈ V' :=
      hH (seq n) (hN (hseq_cyl n)) (hseq_ne n) y₀ (hy₀.symm ▸ htJ)
    obtain ⟨q, hqV, hqeq⟩ := hmemV'
    have : q = pts n := Subtype.ext hqeq
    exact hVK (this ▸ hqV)
  -- Cover `K` by `height⁻¹' {t}ᶜ`, `{z | z.fst = seq n} ∩ ...`? Even simpler:
  -- Each `pts n` is isolated in `K` and `range pts` is closed in `K`!
  let U0 : Set {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} :=
    Subtype.val ⁻¹' (CompactDispersionCantor.height ⁻¹' ({t}ᶜ : Set ℝ))
  have hU0o : IsOpen U0 :=
    (isClosed_singleton.isOpen_compl.preimage CompactDispersionCantor.continuous_height).preimage
      continuous_subtypeVal
  let U_rest : Set {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} :=
    Subtype.val ⁻¹' (CompactDispersionCantor.mk ''
      ({p : CantorFiberSpace | p.fst ∉ insert x₀ (range seq)} ∩ {p | p.snd ≠ cantorTop}))
  have hseq_closed : IsClosed (insert x₀ (range seq)) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    have hx_ne : x ≠ x₀ := fun h ↦ hx (Or.inl h)
    obtain ⟨k, hk⟩ : ∃ k, x k ≠ x₀ k := by
      by_contra h; push Not at h; exact hx_ne (funext h)
    by_cases hkn : k < N
    · refine ⟨{z | z k = x k}, ?_,
        (isOpen_discrete ({x k} : Set Bool)).preimage
          (continuous_apply (A := fun _ : ℕ ↦ Bool) k), rfl⟩
      rintro w hwk (rfl | ⟨n, rfl⟩)
      · exact hk hwk.symm
      · have : seq n k = x₀ k := hseq_cyl n k hkn
        exact hk (hwk.symm.trans this)
    · let m : ℕ := k - N
      have hkm : k = N + m := by omega
      have hxm : x ≠ seq m := fun h ↦ hx (Or.inr ⟨m, h.symm⟩)
      obtain ⟨j, hj⟩ : ∃ j, x j ≠ seq m j := by
        by_contra h; push Not at h; exact hxm (funext h)
      refine ⟨{z | z k = x k ∧ z j = x j}, ?_,
        ((isOpen_discrete ({x k} : Set Bool)).preimage
          (continuous_apply (A := fun _ : ℕ ↦ Bool) k)).inter
        ((isOpen_discrete ({x j} : Set Bool)).preimage
          (continuous_apply (A := fun _ : ℕ ↦ Bool) j)),
        ⟨rfl, rfl⟩⟩
      rintro w ⟨hwk, hwj⟩ (rfl | ⟨n, rfl⟩)
      · exact hk hwk.symm
      · by_cases hnm : n = m
        · subst hnm; exact hj hwj.symm
        · have hneq : k ≠ N + n := by omega
          have hseqk : seq n k = x₀ k := by simp [seq, hneq]
          exact hk (hwk.symm.trans hseqk)
  have hU_rest_o : IsOpen U_rest := by
    refine IsOpen.preimage continuous_subtypeVal ?_
    change IsOpen (CompactDispersionCantor.mk ⁻¹' _)
    have hpre : CompactDispersionCantor.mk ⁻¹' (CompactDispersionCantor.mk ''
        ({p : CantorFiberSpace | p.fst ∉ insert x₀ (range seq)} ∩ {p | p.snd ≠ cantorTop})) =
        {p : CantorFiberSpace | p.fst ∉ insert x₀ (range seq)} ∩ {p | p.snd ≠ cantorTop} := by
      ext p; constructor
      · rintro ⟨q, ⟨hq1, hq2⟩, hqp⟩
        exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hq2).mp hqp ▸ ⟨hq1, hq2⟩
      · exact fun hp ↦ ⟨p, hp, rfl⟩
    rw [hpre]
    have hnt : IsOpen {p : CantorFiberSpace | p.snd ≠ cantorTop} := by
      have : {p : CantorFiberSpace | p.snd ≠ cantorTop} =
          (fun p : CantorFiberSpace ↦ cantorToUnit p.snd) ⁻¹' ({1}ᶜ : Set ℝ) := by
        ext p; simp [cantorToUnit_eq_one_iff]
      rw [this]
      exact isClosed_singleton.isOpen_compl.preimage CantorFiberSpace.continuous_height
    exact (hseq_closed.isOpen_compl.preimage CantorFiberSpace.continuous_fst).inter hnt
  let U_n (n : ℕ) : Set {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} :=
    Subtype.val ⁻¹' (CompactDispersionCantor.mk ''
      ({p : CantorFiberSpace | p.fst (N + n) = true} ∩ {p | p.snd ≠ cantorTop}))
  have hUn_o (n : ℕ) : IsOpen (U_n n) := by
    refine IsOpen.preimage continuous_subtypeVal ?_
    change IsOpen (CompactDispersionCantor.mk ⁻¹' _)
    have hpre : CompactDispersionCantor.mk ⁻¹' (CompactDispersionCantor.mk ''
        ({p : CantorFiberSpace | p.fst (N + n) = true} ∩ {p | p.snd ≠ cantorTop})) =
        {p : CantorFiberSpace | p.fst (N + n) = true} ∩ {p | p.snd ≠ cantorTop} := by
      ext p; constructor
      · rintro ⟨q, ⟨hq1, hq2⟩, hqp⟩
        exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hq2).mp hqp ▸ ⟨hq1, hq2⟩
      · exact fun hp ↦ ⟨p, hp, rfl⟩
    rw [hpre]
    have hnt : IsOpen {p : CantorFiberSpace | p.snd ≠ cantorTop} := by
      have : {p : CantorFiberSpace | p.snd ≠ cantorTop} =
          (fun p : CantorFiberSpace ↦ cantorToUnit p.snd) ⁻¹' ({1}ᶜ : Set ℝ) := by
        ext p; simp [cantorToUnit_eq_one_iff]
      rw [this]
      exact isClosed_singleton.isOpen_compl.preimage CantorFiberSpace.continuous_height
    have hA : IsOpen {z : ℕ → Bool | z (N + n) = true} :=
      (isOpen_discrete ({true} : Set Bool)).preimage
        (continuous_apply (A := fun _ : ℕ ↦ Bool) (N + n))
    exact (hA.preimage CantorFiberSpace.continuous_fst).inter hnt
  let cov : Option (Option ℕ) →
      Set {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex}
    | none => U0
    | some none => U_rest
    | some (some n) => U_n n
  have hcov_o : ∀ i, IsOpen (cov i) := by
    rintro (_ | _ | n)
    · exact hU0o
    · exact hU_rest_o
    · exact hUn_o n
  have hKcov : K ⊆ ⋃ i, cov i := by
    intro z hzK
    have hzW : z.val ∈ nonApexTestOpen := hKW hzK
    obtain ⟨p, ⟨hp1, hp2⟩, hpz⟩ := hzW
    by_cases ht' : cantorToUnit p.snd = t
    · by_cases hx' : p.fst = x₀
      · exfalso
        have h0 : p.snd 0 = true := hp1 hx'
        have hge : (1 : ℝ) / 2 ≤ cantorToUnit p.snd := by
          have hsum : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ (n + 1)) 1 := by
            have h0' : HasSum (fun n : ℕ ↦ ((1 : ℝ) / 2) ^ n) 2 := by
              simpa only [one_div, inv_pow] using hasSum_geometric_two
            have h1 := h0'.mul_left (1 / 2)
            simpa [pow_succ', mul_comm] using h1
          have hsy : Summable (fun n : ℕ ↦ if p.snd n then ((1 : ℝ) / 2) ^ (n + 1) else 0) :=
            Summable.of_nonneg_of_le (fun _ ↦ by split_ifs <;> positivity)
              (fun _ ↦ by split_ifs <;> [exact le_rfl; positivity]) hsum.summable
          have hle := hsy.le_tsum 0 (fun _ _ ↦ by split_ifs <;> positivity)
          simpa [cantorToUnit, h0] using hle
        linarith
      · by_cases hmem : p.fst ∈ range seq
        · obtain ⟨n, hn⟩ := hmem
          refine mem_iUnion.mpr ⟨some (some n), ?_⟩
          change z.val ∈ CompactDispersionCantor.mk '' _
          rw [← hpz]
          exact ⟨p, ⟨by simp [← hn, seq], hp2⟩, rfl⟩
        · refine mem_iUnion.mpr ⟨some none, ?_⟩
          change z.val ∈ CompactDispersionCantor.mk '' _
          rw [← hpz]
          exact ⟨p, ⟨fun h ↦ h.elim hx' hmem, hp2⟩, rfl⟩
    · refine mem_iUnion.mpr ⟨none, ?_⟩
      change CompactDispersionCantor.height z.val ≠ t
      rw [← hpz]
      exact ht'
  obtain ⟨s, hs⟩ := hKcomp.elim_finite_subcover cov hcov_o hKcov
  let sN : Finset ℕ := s.filterMap (fun i ↦ match i with | some (some n) => some n | _ => none)
    (fun a b c ha hb ↦ by rcases a with _ | _ | a <;> rcases b with _ | _ | b <;> simp_all)
  let M : ℕ := sN.sup id + 1
  have hM_not : some (some M) ∉ s := fun hMs ↦ by
    have hmem : M ∈ sN := by
      simp only [sN, Finset.mem_filterMap]
      exact ⟨some (some M), hMs, rfl⟩
    have : M ≤ sN.sup id := Finset.le_sup (f := id) hmem
    omega
  obtain ⟨i, his, hiM⟩ := mem_iUnion₂.mp (hs (hpts_in_K M))
  rcases i with _ | _ | n
  · exact hiM hy₀
  · obtain ⟨q, ⟨hq1, hq2⟩, hqeq⟩ := hiM
    have heq : q = ⟨seq M, y₀⟩ := (CompactDispersionCantor.mk_eq_mk_of_ne_top hq2).mp hqeq
    exact hq1 (Or.inr ⟨M, by rw [heq]⟩)
  · obtain ⟨q, ⟨hq1, hq2⟩, hqeq⟩ := hiM
    have heq : q = ⟨seq M, y₀⟩ := (CompactDispersionCantor.mk_eq_mk_of_ne_top hq2).mp hqeq
    rw [heq] at hq1
    have hneq : N + n ≠ N + M := fun h ↦ hM_not ((show n = M by omega) ▸ his)
    change (if N + n = N + M then true else x₀ (N + n)) = true at hq1
    rw [ite_eq_right_iff.mpr (fun h ↦ (hneq h).elim)] at hq1
    simp only [cantorBot, Bool.false_eq_true, x₀] at hq1

/-- `AttachedCompactDispersionCantor` is not locally compact. -/
theorem attachedCompactDispersionCantor_not_locallyCompactSpace :
    ¬LocallyCompactSpace AttachedCompactDispersionCantor := fun _ ↦
  not_locallyCompactSpace_nonApex
    attachedCompactDispersionCantor_isOpenEmbedding_nonApex.locallyCompactSpace

/-- `AttachedCompactDispersionCantor` is not semiregular. -/
theorem attachedCompactDispersionCantor_not_semiregularSpace :
    ¬SemiregularSpace AttachedCompactDispersionCantor := by
  intro hSR
  let x₀ : ℕ → Bool := cantorBot
  let y₁ : ℕ → Bool := cantorHalf1
  let y₂ : ℕ → Bool := cantorHalf2
  let y₁_ne : y₁ ≠ cantorTop := fun h ↦ by
    have := congrFun h 1; simp [y₁, cantorHalf1, cantorTop] at this
  let y₂_ne : y₂ ≠ cantorTop := fun h ↦ by
    have := congrFun h 0; simp [y₂, cantorHalf2, cantorTop] at this
  let q₁ : AttachedCompactDispersionCantor :=
    PointAttachment.base CompactDispersionCantor.apex (CompactDispersionCantor.mk ⟨x₀, y₁⟩)
  let q₂ : AttachedCompactDispersionCantor :=
    PointAttachment.base CompactDispersionCantor.apex (CompactDispersionCantor.mk ⟨x₀, y₂⟩)
  have hq_ne : q₁ ≠ q₂ := fun h ↦ by
    have h1 := congrArg (fun z : AttachedCompactDispersionCantor ↦ z.val.1) h
    have h2 := (CompactDispersionCantor.mk_eq_mk_of_ne_top y₁_ne).mp h1
    have h3 := congrFun (congrArg CantorFiberSpace.snd h2) 0
    simp [y₁, y₂, cantorHalf1, cantorHalf2] at h3
  have hW_open : IsOpen ({q₂}ᶜ : Set AttachedCompactDispersionCantor) := by
    have heq : ({q₂}ᶜ : Set AttachedCompactDispersionCantor) =
        Subtype.val ⁻¹'
          (({CompactDispersionCantor.mk ⟨x₀, y₂⟩}ᶜ : Set CompactDispersionCantor) ×ˢ univ) := by
      ext z
      rcases z with ⟨⟨x, p⟩, hp⟩
      constructor
      · intro h
        refine ⟨fun hx ↦ h ?_, trivial⟩
        have hpF : p = False := eq_false fun ht ↦ by
          have := hp ht
          rw [hx] at this
          exact y₂_ne ((CompactDispersionCantor.mk_eq_apex_iff _).mp this)
        exact Subtype.ext (Prod.ext hx hpF)
      · rintro ⟨hx, -⟩ h
        exact hx (congrArg (fun w : AttachedCompactDispersionCantor ↦ w.val.1) h)
    rw [heq]
    exact (isClosed_singleton.isOpen_compl.prod isOpen_univ).preimage continuous_subtypeVal
  obtain ⟨V, hVreg, hq₁V, hVW⟩ :=
    hSR.isTopologicalBasis.mem_nhds_iff.mp (hW_open.mem_nhds hq_ne)
  have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  let V₀ : Set CompactDispersionCantor := PointAttachment.base CompactDispersionCantor.apex ⁻¹' V
  have hV₀o : IsOpen V₀ := hVo.preimage (PointAttachment.continuous_base _)
  obtain ⟨A, _, J, hAo, hx₀A, _, _, hJo, hy₁J, _, hH⟩ :=
    CantorFiberSpace.isOpen_iff.mp
      (hV₀o.preimage CompactDispersionCantor.continuous_mk) ⟨x₀, y₁⟩ hq₁V
  let J' : Set ℝ := J ∩ Iio 1
  have hJ'o : IsOpen J' := hJo.inter isOpen_Iio
  have hy₁J' : cantorToUnit y₁ ∈ J' := ⟨hy₁J, by rw [cantorToUnit_half1]; norm_num⟩
  let U : Set AttachedCompactDispersionCantor :=
    Subtype.val ⁻¹' ((CompactDispersionCantor.mk ''
      {p : CantorFiberSpace | p.fst ∈ A ∧ cantorToUnit p.snd ∈ J'}) ×ˢ univ)
  have hUo : IsOpen U := by
    have hpre : CompactDispersionCantor.mk ⁻¹' (CompactDispersionCantor.mk ''
        {p : CantorFiberSpace | p.fst ∈ A ∧ cantorToUnit p.snd ∈ J'}) =
        {p : CantorFiberSpace | p.fst ∈ A ∧ cantorToUnit p.snd ∈ J'} := by
      ext p; constructor
      · rintro ⟨q, hq, hqp⟩
        have hqne : q.snd ≠ cantorTop := fun h ↦ by
          have := hq.2.2; rw [h, cantorToUnit_top] at this; exact lt_irrefl 1 this
        exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hqne).mp hqp ▸ hq
      · exact fun hp ↦ ⟨p, hp, rfl⟩
    have hopen1 : IsOpen (CompactDispersionCantor.mk ''
        {p : CantorFiberSpace | p.fst ∈ A ∧ cantorToUnit p.snd ∈ J'}) := by
      change IsOpen (CompactDispersionCantor.mk ⁻¹' _)
      rw [hpre]
      exact (hAo.preimage CantorFiberSpace.continuous_fst).inter
        (hJ'o.preimage CantorFiberSpace.continuous_height)
    exact (hopen1.prod isOpen_univ).preimage continuous_subtypeVal
  have hUsub : U ⊆ closure V := by
    rintro ⟨⟨z, p⟩, hp⟩ hzU
    obtain ⟨r, ⟨hrA, hrJ'⟩, hrz⟩ := hzU.1
    have hrne : r.snd ≠ cantorTop := fun h ↦ by
      have := hrJ'.2; rw [h, cantorToUnit_top] at this; exact lt_irrefl 1 this
    have hpF : p = False := eq_false fun ht ↦ by
      have := hp ht
      rw [← hrz] at this
      exact hrne ((CompactDispersionCantor.mk_eq_apex_iff _).mp this)
    have hzeq : (⟨(z, p), hp⟩ : AttachedCompactDispersionCantor) =
        PointAttachment.base CompactDispersionCantor.apex (CompactDispersionCantor.mk r) :=
      Subtype.ext (Prod.ext hrz.symm hpF)
    rw [hzeq, mem_closure_iff]
    intro O hOo hrO
    obtain ⟨A', _, J'', hA'o, hrA', _, _, _, hrJ'', _, hH'⟩ :=
      CantorFiberSpace.isOpen_iff.mp
        ((hOo.preimage (PointAttachment.continuous_base _)).preimage
          CompactDispersionCantor.continuous_mk)
        r hrO
    obtain ⟨M, hM⟩ := exists_cantorCyl_subset (hAo.inter hA'o) ⟨hrA, hrA'⟩
    obtain ⟨x', hx'cyl, hx'ne⟩ := exists_ne_in_cantorCyl r.fst M
    by_cases hx'0 : x' = x₀
    · obtain ⟨M', hM'⟩ := exists_cantorCyl_subset
        ((hAo.inter hA'o).inter isClosed_singleton.isOpen_compl) ⟨⟨hrA, hrA'⟩,
          fun h ↦ hx'ne (hx'0.trans h.symm)⟩
      obtain ⟨x'', hx''cyl, hx''ne⟩ := exists_ne_in_cantorCyl r.fst M'
      exact ⟨PointAttachment.base _ (CompactDispersionCantor.mk ⟨x'', r.snd⟩),
        hH' x'' (hM' hx''cyl).1.2 hx''ne r.snd hrJ'',
        hH x'' (hM' hx''cyl).1.1 (hM' hx''cyl).2 r.snd hrJ'.1⟩
    · exact ⟨PointAttachment.base _ (CompactDispersionCantor.mk ⟨x', r.snd⟩),
        hH' x' (hM hx'cyl).2 hx'ne r.snd hrJ'',
        hH x' (hM hx'cyl).1 hx'0 r.snd hrJ'.1⟩
  have hq₂U : q₂ ∈ U :=
    ⟨⟨⟨x₀, y₂⟩,
      ⟨hx₀A, by rw [cantorToUnit_half2, ← cantorToUnit_half1]; exact hy₁J'⟩, rfl⟩, trivial⟩
  have hq₂V : q₂ ∈ V := by
    rw [← hVreg]
    exact interior_maximal hUsub hUo hq₂U
  exact hVW hq₂V rfl

/-- `AttachedCompactDispersionCantor` is not coherent. -/
theorem attachedCompactDispersionCantor_not_coherentSpace :
    ¬CoherentSpace AttachedCompactDispersionCantor := by
  intro hCoh
  let x₀ : ℕ → Bool := cantorBot
  let y₁ : ℕ → Bool := cantorHalf1
  let y₂ : ℕ → Bool := cantorHalf2
  let y₁_ne : y₁ ≠ cantorTop := fun h ↦ by
    have := congrFun h 1; simp only [cantorHalf1, one_ne_zero, decide_false, cantorTop,
        Bool.false_eq_true, y₁] at this
  let y₂_ne : y₂ ≠ cantorTop := fun h ↦ by
    have := congrFun h 0; simp only [cantorHalf2, ne_eq, not_true_eq_false, decide_false,
        cantorTop, Bool.false_eq_true, y₂] at this
  let seq : ℕ → ℕ → Bool := fun n k ↦ if k = n then true else false
  let f : ℕ → AttachedCompactDispersionCantor :=
    fun n ↦ PointAttachment.base CompactDispersionCantor.apex
      (CompactDispersionCantor.mk ⟨seq n, y₁⟩)
  let a₁ : AttachedCompactDispersionCantor :=
    PointAttachment.base CompactDispersionCantor.apex (CompactDispersionCantor.mk ⟨x₀, y₁⟩)
  let a₂ : AttachedCompactDispersionCantor :=
    PointAttachment.base CompactDispersionCantor.apex (CompactDispersionCantor.mk ⟨x₀, y₂⟩)
  have hconv : ∀ y : ℕ → Bool, cantorToUnit y = 1 / 2 →
      Tendsto f atTop (𝓝 (PointAttachment.base CompactDispersionCantor.apex
        (CompactDispersionCantor.mk ⟨x₀, y⟩))) := by
    intro y hy
    rw [tendsto_nhds]
    intro U hUo hyU
    obtain ⟨A, _, J, hAo, hx₀A, _, _, _, hyJ, _, hH⟩ :=
      CantorFiberSpace.isOpen_iff.mp
        ((hUo.preimage (PointAttachment.continuous_base _)).preimage
          CompactDispersionCantor.continuous_mk)
        ⟨x₀, y⟩ hyU
    obtain ⟨M, hM⟩ := exists_cantorCyl_subset hAo hx₀A
    filter_upwards [Filter.eventually_ge_atTop M] with n hn
    have hcyl : seq n ∈ cantorCyl x₀ M := fun k hk ↦ by
      have : k ≠ n := by omega
      simp only [Bool.ite_false_right, Bool.and_true, this, decide_false, cantorBot, seq, x₀]
    have hne : seq n ≠ x₀ := fun h ↦ by
      have := congrFun h n; simp only [Bool.ite_false_right, Bool.and_true, decide_true, cantorBot,
          Bool.true_eq_false, seq, x₀] at this
    exact hH (seq n) (hM hcyl) hne y₁ (by rw [cantorToUnit_half1, ← hy]; exact hyJ)
  have hcomp : ∀ a : AttachedCompactDispersionCantor, Tendsto f atTop (𝓝 a) →
      IsCompact (insert a (range f)) := by
    classical
    intro a ha
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert a _))
    have hev : ∀ᶠ n in atTop, f n ∈ U i₀ := tendsto_nhds.mp ha (U i₀) (hUo i₀) hi₀
    rw [Filter.eventually_atTop] at hev
    obtain ⟨N, hN⟩ := hev
    have hpick : ∀ k : Fin N, ∃ i : ι, f k.val ∈ U i :=
      fun k ↦ mem_iUnion.mp (hcov (mem_insert_of_mem a (mem_range_self k.val)))
    choose g hg using hpick
    refine ⟨insert i₀ (Finset.univ.image g), fun z hz ↦ ?_⟩
    rcases mem_insert_iff.mp hz with rfl | ⟨n, rfl⟩
    · exact mem_biUnion (Finset.mem_insert_self i₀ _) hi₀
    · by_cases hlt : n < N
      · exact mem_biUnion
          (Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (Finset.mem_univ ⟨n, hlt⟩)))
          (hg ⟨n, hlt⟩)
      · exact mem_biUnion (Finset.mem_insert_self i₀ _) (hN n (not_lt.mp hlt))
  have hsat : ∀ K : Set AttachedCompactDispersionCantor,
      (∀ z ∈ K, z.val.1 ≠ CompactDispersionCantor.apex) → IsSaturated K := by
    intro K hK
    rw [isSaturated_iff_forall_specLE]
    intro w hw z hspec
    have hwa : w.val.1 ≠ CompactDispersionCantor.apex := hK w hw
    have hwp : w.val.2 = False := eq_false fun ht ↦ hwa (w.property ht)
    have hclosed : IsClosed (Subtype.val ⁻¹' ({z.val.1} ×ˢ univ) :
        Set AttachedCompactDispersionCantor) :=
      (isClosed_singleton.prod isClosed_univ).preimage continuous_subtypeVal
    have hzeq1 : w.val.1 = z.val.1 :=
      (hspec _ ⟨hclosed, singleton_subset_iff.mpr ⟨rfl, trivial⟩⟩).1
    have hzp : z.val.2 = False := eq_false fun ht ↦ hwa (hzeq1.trans (z.property ht))
    have hzw : z = w := Subtype.ext (Prod.ext hzeq1.symm (hzp.trans hwp.symm))
    exact hzw ▸ hw
  let K₁ : Set AttachedCompactDispersionCantor := insert a₁ (range f)
  let K₂ : Set AttachedCompactDispersionCantor := insert a₂ (range f)
  have hK₁comp : IsCompact K₁ := hcomp a₁ (hconv y₁ cantorToUnit_half1)
  have hK₂comp : IsCompact K₂ := hcomp a₂ (hconv y₂ cantorToUnit_half2)
  have hK₁sat : IsSaturated K₁ := hsat K₁ fun z hz ↦ by
    rcases mem_insert_iff.mp hz with rfl | ⟨n, rfl⟩
    · exact fun h ↦ y₁_ne ((CompactDispersionCantor.mk_eq_apex_iff _).mp h)
    · exact fun h ↦ y₁_ne ((CompactDispersionCantor.mk_eq_apex_iff _).mp h)
  have hK₂sat : IsSaturated K₂ := hsat K₂ fun z hz ↦ by
    rcases mem_insert_iff.mp hz with rfl | ⟨n, rfl⟩
    · exact fun h ↦ y₂_ne ((CompactDispersionCantor.mk_eq_apex_iff _).mp h)
    · exact fun h ↦ y₁_ne ((CompactDispersionCantor.mk_eq_apex_iff _).mp h)
  have hInter : K₁ ∩ K₂ = range f := by
    ext z
    constructor
    · rintro ⟨hz1, hz2⟩
      rcases mem_insert_iff.mp hz1 with rfl | hf1
      · rcases mem_insert_iff.mp hz2 with h12 | ⟨n, hn⟩
        · exfalso
          have h1 := congrArg (fun w : AttachedCompactDispersionCantor ↦ w.val.1) h12
          have h2 := (CompactDispersionCantor.mk_eq_mk_of_ne_top y₁_ne).mp h1
          have h3 := congrFun (congrArg CantorFiberSpace.snd h2) 0
          simp only [cantorHalf1, decide_true, cantorHalf2, ne_eq, not_true_eq_false, decide_false,
              Bool.true_eq_false, y₁, y₂] at h3
        · exact ⟨n, hn⟩
      · exact hf1
    · rintro ⟨n, rfl⟩
      exact ⟨mem_insert_of_mem _ (mem_range_self n), mem_insert_of_mem _ (mem_range_self n)⟩
  have hFcomp : IsCompact (range f) :=
    hInter ▸ hCoh.isCompact_inter K₁ K₂ hK₁comp hK₁sat hK₂comp hK₂sat
  let U (n : ℕ) : Set AttachedCompactDispersionCantor :=
    Subtype.val ⁻¹' ((CompactDispersionCantor.mk ''
      ({p : CantorFiberSpace | p.fst n = true} ∩ {p | p.snd ≠ cantorTop})) ×ˢ univ)
  have hUo (n : ℕ) : IsOpen (U n) := by
    have hpre : CompactDispersionCantor.mk ⁻¹' (CompactDispersionCantor.mk ''
        ({p : CantorFiberSpace | p.fst n = true} ∩ {p | p.snd ≠ cantorTop})) =
        {p : CantorFiberSpace | p.fst n = true} ∩ {p | p.snd ≠ cantorTop} := by
      ext p; constructor
      · rintro ⟨q, ⟨hq1, hq2⟩, hqp⟩
        exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hq2).mp hqp ▸ ⟨hq1, hq2⟩
      · exact fun hp ↦ ⟨p, hp, rfl⟩
    have hopen1 : IsOpen (CompactDispersionCantor.mk ''
        ({p : CantorFiberSpace | p.fst n = true} ∩ {p | p.snd ≠ cantorTop})) := by
      change IsOpen (CompactDispersionCantor.mk ⁻¹' _)
      rw [hpre]
      have hnt : IsOpen {p : CantorFiberSpace | p.snd ≠ cantorTop} := by
        have : {p : CantorFiberSpace | p.snd ≠ cantorTop} =
            (fun p : CantorFiberSpace ↦ cantorToUnit p.snd) ⁻¹' ({1}ᶜ : Set ℝ) := by
          ext p; simp only [ne_eq, mem_ofPred_eq, preimage_compl, mem_compl_iff, mem_preimage,
              mem_singleton_iff, cantorToUnit_eq_one_iff]
        rw [this]
        exact isClosed_singleton.isOpen_compl.preimage CantorFiberSpace.continuous_height
      have hA : IsOpen {z : ℕ → Bool | z n = true} :=
        (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) n)
      exact (hA.preimage CantorFiberSpace.continuous_fst).inter hnt
    exact (hopen1.prod isOpen_univ).preimage continuous_subtypeVal
  have hFcov : range f ⊆ ⋃ n : ℕ, U n := by
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, ⟨⟨⟨seq n, y₁⟩, ⟨by simp [seq], y₁_ne⟩, rfl⟩, trivial⟩⟩
  obtain ⟨s, hs⟩ := hFcomp.elim_finite_subcover U hUo hFcov
  let M : ℕ := s.sup id + 1
  have hM : M ∉ s := fun h ↦ by
    have hle : M ≤ s.sup id := Finset.le_sup (f := id) h
    omega
  obtain ⟨n, hns, hnM⟩ := mem_iUnion₂.mp (hs (mem_range_self M))
  obtain ⟨q, ⟨hq1, hq2⟩, hqeq⟩ := hnM.1
  have heq : q = ⟨seq M, y₁⟩ := (CompactDispersionCantor.mk_eq_mk_of_ne_top hq2).mp hqeq
  rw [heq] at hq1
  have hne : n ≠ M := fun h ↦ hM (h ▸ hns)
  simp only [Bool.ite_false_right, Bool.and_true, mem_ofPred_eq, hne, decide_false,
      Bool.false_eq_true, seq] at hq1

/-! #### `CompactUltrafilterCantor` -/

/-- `CompactUltrafilterCantor.pt` is a topological embedding of `CantorFiberSpace`. -/
private theorem compactUltrafilterCantor_isEmbedding_pt :
    IsEmbedding CompactUltrafilterCantor.pt := by
  refine ⟨⟨?_⟩, fun _ _ h ↦ CompactUltrafilterCantor.pt.inj h⟩
  ext V
  constructor
  · intro hV
    let U : Set CompactUltrafilterCantor :=
      {z | match z with | .infty => True | .nat _ => True | .pt p => p ∈ V}
    refine ⟨U, ?_, by ext p; rfl⟩
    refine ⟨fun _ ↦ Filter.univ_mem, fun _ ↦ by simp [U], hV, fun _ _ ↦ Filter.univ_mem⟩
  · rintro ⟨U, hUo, rfl⟩
    exact hUo.2.2.1

/-- `CompactUltrafilterCantor` has cardinality continuum. -/
theorem compactUltrafilterCantor_cardinal_eq : #CompactUltrafilterCantor = 𝔠 := by
  apply le_antisymm
  · let e : CompactUltrafilterCantor → Unit ⊕ ℕ ⊕ ((ℕ → Bool) × (ℕ → Bool))
      | .infty => Sum.inl ()
      | .nat n => Sum.inr (Sum.inl n)
      | .pt p => Sum.inr (Sum.inr (p.fst, p.snd))
    have hinj : Function.Injective e := by
      rintro (a | a | ⟨a1, a2⟩) (b | b | ⟨b1, b2⟩) h <;>
        simp only [e, Sum.inl.injEq, Sum.inr.injEq, Prod.mk.injEq, reduceCtorEq] at h
      · rfl
      · exact congrArg CompactUltrafilterCantor.nat h
      · rcases h with ⟨rfl, rfl⟩; rfl
    have hc : #((ℕ → Bool) × (ℕ → Bool)) = 𝔠 := by
      rw [Cardinal.mk_prod]
      have h1 : #(ℕ → Bool) = 𝔠 := by
        rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
        simp only [Cardinal.lift_eq_id, id_eq, Cardinal.two_power_aleph0]
      simp only [Cardinal.lift_eq_id, h1, id_eq, Cardinal.continuum_mul_self]
    calc #CompactUltrafilterCantor
        ≤ #(Unit ⊕ ℕ ⊕ ((ℕ → Bool) × (ℕ → Bool))) := Cardinal.mk_le_of_injective hinj
      _ = 1 + (ℵ₀ + 𝔠) := by simp only [Cardinal.mk_sum, Cardinal.lift_eq_id, Cardinal.mk_fintype,
          Fintype.card_unique, Nat.cast_one, id_eq, Cardinal.mk_eq_aleph0, hc,
          Cardinal.aleph0_add_continuum]
      _ = 𝔠 := by
        rw [Cardinal.add_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum]
        exact Cardinal.add_eq_right Cardinal.aleph0_le_continuum
          (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
  · have hinj : Function.Injective (fun x : ℕ → Bool ↦
        CompactUltrafilterCantor.pt ⟨x, cantorBot⟩) :=
      fun _ _ h ↦ congrArg CantorFiberSpace.fst (CompactUltrafilterCantor.pt.inj h)
    calc 𝔠 = #(ℕ → Bool) := by
          rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
          simp only [Cardinal.lift_eq_id, id_eq, Cardinal.two_power_aleph0]
      _ ≤ #CompactUltrafilterCantor := Cardinal.mk_le_of_injective hinj

/-- `CompactUltrafilterCantor` is separable. -/
theorem compactUltrafilterCantor_separableSpace :
    TopologicalSpace.SeparableSpace CompactUltrafilterCantor := by
  have _ : TopologicalSpace.SeparableSpace CantorFiberSpace := cantorFiberSpace_separableSpace
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense CantorFiberSpace
  let S : Set CompactUltrafilterCantor :=
    insert CompactUltrafilterCantor.infty
      (range CompactUltrafilterCantor.nat ∪ (CompactUltrafilterCantor.pt '' D))
  refine ⟨⟨S, ((countable_range _).union (hDc.image _)).insert _, fun z ↦ ?_⟩⟩
  cases z with
  | infty => exact subset_closure (mem_insert _ _)
  | nat n => exact subset_closure (Or.inr (Or.inl (mem_range_self n)))
  | pt p =>
    have hmem : CompactUltrafilterCantor.pt p ∈ closure (CompactUltrafilterCantor.pt '' D) :=
      image_closure_subset_closure_image CompactUltrafilterCantor.continuous_pt ⟨p, hDd p, rfl⟩
    exact closure_mono (subset_union_right.trans (subset_insert _ _)) hmem

/-- `CompactUltrafilterCantor` is sequentially compact. -/
theorem compactUltrafilterCantor_seqCompactSpace :
    SeqCompactSpace CompactUltrafilterCantor := by
  have _ : SeqCompactSpace CantorFiberSpace := cantorFiberSpace_seqCompactSpace
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hpt : {n : ℕ | ∃ p : CantorFiberSpace, u n = CompactUltrafilterCantor.pt p}.Infinite
  · let φ : ℕ → ℕ := Nat.nth fun n ↦ ∃ p, u n = CompactUltrafilterCantor.pt p
    have hφm : StrictMono φ := Nat.nth_strictMono hpt
    have hφp : ∀ k, ∃ p, u (φ k) = CompactUltrafilterCantor.pt p :=
      fun k ↦ Nat.nth_mem_of_infinite hpt k
    choose v hv using hφp
    obtain ⟨p, -, ψ, hψm, hψ⟩ := isSeqCompact_univ (x := v) (fun _ ↦ mem_univ _)
    refine ⟨CompactUltrafilterCantor.pt p, mem_univ _, φ ∘ ψ, hφm.comp hψm, ?_⟩
    have hcont := CompactUltrafilterCantor.continuous_pt.continuousAt.tendsto.comp hψ
    exact hcont.congr fun k ↦ (hv (ψ k)).symm
  · by_cases hinf : {n : ℕ | u n = CompactUltrafilterCantor.infty}.Infinite
    · let φ : ℕ → ℕ := Nat.nth fun n ↦ u n = CompactUltrafilterCantor.infty
      refine ⟨CompactUltrafilterCantor.infty, mem_univ _, φ, Nat.nth_strictMono hinf, ?_⟩
      exact tendsto_const_nhds.congr fun k ↦ (Nat.nth_mem_of_infinite hinf k).symm
    · rw [Set.not_infinite] at hpt hinf
      obtain ⟨N₁, hN₁⟩ := hpt.bddAbove
      obtain ⟨N₂, hN₂⟩ := hinf.bddAbove
      let N : ℕ := max N₁ N₂ + 1
      have hnat : ∀ n ≥ N, ∃ m : ℕ, u n = CompactUltrafilterCantor.nat m := by
        intro n hn
        cases h : u n with
        | infty => have := hN₂ h; omega
        | nat m => exact ⟨m, rfl⟩
        | pt p => have := hN₁ ⟨p, h⟩; omega
      choose f hf using fun k : ℕ ↦ hnat (k + N) (Nat.le_add_left N k)
      by_cases hfr : (range f).Finite
      · have hpi : ∃ m ∈ range f, {k : ℕ | f k = m}.Infinite := by
          by_contra! hall
          have hcnt : (univ : Set ℕ).Finite := by
            have hcov : (univ : Set ℕ) ⊆ ⋃ m ∈ range f, {k : ℕ | f k = m} :=
              fun k _ ↦ mem_biUnion (mem_range_self k) rfl
            exact (hfr.biUnion fun m hm ↦ hall m hm).subset hcov
          exact Set.infinite_univ hcnt
        obtain ⟨m, -, hmi⟩ := hpi
        let φ : ℕ → ℕ := Nat.nth fun k ↦ f k = m
        refine ⟨CompactUltrafilterCantor.nat m, mem_univ _, fun k ↦ φ k + N,
          (Nat.nth_strictMono hmi).add_const N, ?_⟩
        exact tendsto_const_nhds.congr fun k ↦ by
          dsimp only [Function.comp_apply]
          rw [hf (φ k), Nat.nth_mem_of_infinite hmi k]
      · have hinf_r : (range f).Infinite := hfr
        -- Pick a strictly increasing index subsequence with pairwise distinct `f`-values
        have hex : ∀ k : ℕ, ∃ j > k, ∀ i ≤ k, f j ≠ f i := by
          intro k
          have hfin : (f '' (Finset.range (k + 1) : Set ℕ)).Finite :=
            (Finset.finite_toSet _).image f
          obtain ⟨m, ⟨j, rfl⟩, hm⟩ := (hinf_r.sdiff hfin).nonempty
          have hgt : k < j := by
            by_contra hle
            exact hm ⟨j, Finset.mem_range.mpr (by omega), rfl⟩
          exact ⟨j, hgt, fun i hi heq ↦ hm ⟨i, Finset.mem_range.mpr (by omega), heq.symm⟩⟩
        let φ : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ (hex prev).choose
        have hφm : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ (hex (φ k)).choose_spec.1
        have hφinj : Function.Injective (f ∘ φ) := by
          intro a b hab
          rcases lt_trichotomy a b with h | rfl | h
          · exfalso
            rcases Nat.exists_eq_succ_of_ne_zero (by omega : b ≠ 0) with ⟨c, rfl⟩
            have hac : a ≤ c := by omega
            have hle : φ a ≤ φ c := hφm.monotone hac
            exact (hex (φ c)).choose_spec.2 (φ a) hle hab.symm
          · rfl
          · exfalso
            rcases Nat.exists_eq_succ_of_ne_zero (by omega : a ≠ 0) with ⟨c, rfl⟩
            have hbc : b ≤ c := by omega
            have hle : φ b ≤ φ c := hφm.monotone hbc
            exact (hex (φ c)).choose_spec.2 (φ b) hle hab
        refine ⟨CompactUltrafilterCantor.infty, mem_univ _, fun k ↦ φ k + N,
          hφm.add_const N, ?_⟩
        rw [tendsto_nhds]
        intro U hUo hinfU
        have hbad : {m : ℕ | CompactUltrafilterCantor.nat m ∉ U}.Finite := hUo.2.1 hinfU
        have hbadk : {k : ℕ | CompactUltrafilterCantor.nat (f (φ k)) ∉ U}.Finite :=
          hbad.preimage hφinj.injOn
        obtain ⟨M, hM⟩ := hbadk.bddAbove
        filter_upwards [Filter.eventually_ge_atTop (M + 1)] with k hk
        change u (φ k + N) ∈ U
        rw [hf (φ k)]
        by_contra hnot
        have : k ≤ M := hM hnot
        omega

/-- `CompactUltrafilterCantor` has countable tightness. -/
theorem compactUltrafilterCantor_countablyTightSpace :
    CountablyTightSpace CompactUltrafilterCantor := by
  let : FirstCountableTopology CantorFiberSpace := cantorFiberSpace_firstCountableTopology
  refine ⟨fun A z hz ↦ ?_⟩
  cases z with
  | infty =>
    by_cases h : CompactUltrafilterCantor.infty ∈ A
    · exact ⟨{CompactUltrafilterCantor.infty}, singleton_subset_iff.mpr h,
        countable_singleton _, subset_closure (mem_singleton _)⟩
    · refine ⟨A ∩ range CompactUltrafilterCantor.nat, inter_subset_left,
        (countable_range _).mono inter_subset_right, ?_⟩
      rw [mem_closure_iff]
      intro U hUo hinfU
      have hU' : IsOpen (U ∩ (insert CompactUltrafilterCantor.infty
          (range CompactUltrafilterCantor.nat))) := by
        refine ⟨fun ⟨n, hn⟩ ↦ ?_, fun hinf' ↦ ?_, ?_, fun x hx ↦ ?_⟩
        · have heq : {k : ℕ | CompactUltrafilterCantor.nat k ∈ U ∩
              insert CompactUltrafilterCantor.infty (range CompactUltrafilterCantor.nat)} =
              {k : ℕ | CompactUltrafilterCantor.nat k ∈ U} := by
            ext k; simp only [mem_inter_iff, mem_insert_iff, reduceCtorEq, mem_range,
                CompactUltrafilterCantor.nat.injEq, exists_eq, or_true, and_true, mem_ofPred_eq]
          rw [heq]; exact hUo.1 ⟨n, hn.1⟩
        · have heq : {k : ℕ | CompactUltrafilterCantor.nat k ∉ U ∩
              insert CompactUltrafilterCantor.infty (range CompactUltrafilterCantor.nat)} =
              {k : ℕ | CompactUltrafilterCantor.nat k ∉ U} := by
            ext k; simp only [mem_inter_iff, mem_insert_iff, reduceCtorEq, mem_range,
                CompactUltrafilterCantor.nat.injEq, exists_eq, or_true, and_true, mem_ofPred_eq]
          rw [heq]; exact hUo.2.1 hinf'.1
        · have hpre : CompactUltrafilterCantor.pt ⁻¹' (U ∩
              insert CompactUltrafilterCantor.infty (range CompactUltrafilterCantor.nat)) = ∅ := by
            ext p; simp only [preimage_inter, mem_inter_iff, mem_preimage, mem_insert_iff,
                reduceCtorEq, mem_range, exists_const, or_self, and_false, mem_empty_iff_false]
          rw [hpre]; exact isOpen_empty
        · exfalso
          rcases hx.2 with h1 | ⟨_, h2⟩
          · cases h1
          · cases h2
      obtain ⟨w, ⟨hwU, hwS⟩, hwA⟩ := mem_closure_iff.mp hz _ hU' ⟨hinfU, Or.inl rfl⟩
      rcases hwS with rfl | hwnat
      · exact (h hwA).elim
      · exact ⟨w, hwU, hwA, hwnat⟩
  | nat n =>
    refine ⟨A ∩ range CompactUltrafilterCantor.nat, inter_subset_left,
      (countable_range _).mono inter_subset_right, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hnU
    have hU' : IsOpen (U ∩ range CompactUltrafilterCantor.nat) := by
      refine ⟨fun ⟨m, hm⟩ ↦ ?_, fun hinf' ↦ ?_, ?_, fun x hx ↦ ?_⟩
      · have heq : {k : ℕ | CompactUltrafilterCantor.nat k ∈ U ∩
            range CompactUltrafilterCantor.nat} =
            {k : ℕ | CompactUltrafilterCantor.nat k ∈ U} := by
          ext k; simp only [mem_inter_iff, mem_range, CompactUltrafilterCantor.nat.injEq,
              exists_eq, and_true, mem_ofPred_eq]
        rw [heq]; exact hUo.1 ⟨m, hm.1⟩
      · rcases hinf'.2 with ⟨_, h2⟩; cases h2
      · have hpre : CompactUltrafilterCantor.pt ⁻¹' (U ∩
            range CompactUltrafilterCantor.nat) = ∅ := by
          ext p; simp only [preimage_inter, mem_inter_iff, mem_preimage, mem_range, reduceCtorEq,
              exists_const, and_false, mem_empty_iff_false]
        rw [hpre]; exact isOpen_empty
      · rcases hx.2 with ⟨_, h2⟩; cases h2
    obtain ⟨w, ⟨hwU, hwnat⟩, hwA⟩ := mem_closure_iff.mp hz _ hU' ⟨hnU, mem_range_self n⟩
    exact ⟨w, hwU, hwA, hwnat⟩
  | pt p =>
    by_cases hnat : CompactUltrafilterCantor.pt p ∈
        closure (A ∩ range CompactUltrafilterCantor.nat)
    · exact ⟨A ∩ range CompactUltrafilterCantor.nat, inter_subset_left,
        (countable_range _).mono inter_subset_right, hnat⟩
    · have hpcl : p ∈ closure (CompactUltrafilterCantor.pt ⁻¹' A) := by
        rw [mem_closure_iff]
        intro V hVo hpV
        rw [mem_closure_iff] at hnat
        push Not at hnat
        obtain ⟨W, hWo, hpW, hWdisj⟩ := hnat
        let U : Set CompactUltrafilterCantor :=
          {z | match z with
            | .infty => z ∈ W
            | .nat _ => z ∈ W
            | .pt q => q ∈ V ∧ CompactUltrafilterCantor.pt q ∈ W}
        have hUo : IsOpen U := by
          refine ⟨fun ⟨m, hm⟩ ↦ hWo.1 ⟨m, hm⟩, fun hinf' ↦ hWo.2.1 hinf', ?_, fun x hx ↦ ?_⟩
          · exact hVo.inter hWo.2.2.1
          · exact hWo.2.2.2 x hx.2
        obtain ⟨w, hwU, hwA⟩ := mem_closure_iff.mp hz U hUo ⟨hpV, hpW⟩
        cases w with
        | infty =>
          -- `U` can be intersected with `{infty}ᶜ` since `CompactUltrafilterCantor` is T₁
          have hUo' : IsOpen (U ∩ {CompactUltrafilterCantor.infty}ᶜ) :=
            hUo.inter isClosed_singleton.isOpen_compl
          obtain ⟨w', ⟨hw'U, hw'ne⟩, hw'A⟩ :=
            mem_closure_iff.mp hz _ hUo' ⟨⟨hpV, hpW⟩, fun h ↦ by cases h⟩
          cases w' with
          | infty => exact (hw'ne rfl).elim
          | nat m => exact (Set.eq_empty_iff_forall_notMem.mp hWdisj
              (CompactUltrafilterCantor.nat m) ⟨hw'U, hw'A, mem_range_self m⟩).elim
          | pt q => exact ⟨q, hw'U.1, hw'A⟩
        | nat m =>
          exact (Set.eq_empty_iff_forall_notMem.mp hWdisj
            (CompactUltrafilterCantor.nat m) ⟨hwU, hwA, mem_range_self m⟩).elim
        | pt q => exact ⟨q, hwU.1, hwA⟩
      obtain ⟨B, hB⟩ := exists_antitone_basis (𝓝 p)
      have hpick : ∀ n : ℕ, ∃ q ∈ B n, q ∈ CompactUltrafilterCantor.pt ⁻¹' A := fun n ↦ by
        obtain ⟨V, hVB, hVo, hpV⟩ := mem_nhds_iff.mp (hB.mem n)
        obtain ⟨q, hqV, hqA⟩ := mem_closure_iff.mp hpcl V hVo hpV
        exact ⟨q, hVB hqV, hqA⟩
      choose q hqB hqA using hpick
      refine ⟨CompactUltrafilterCantor.pt '' range q, ?_, (countable_range q).image _, ?_⟩
      · rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩; exact hqA n
      · rw [mem_closure_iff]
        intro U hUo hpU
        obtain ⟨n, hn⟩ :=
          hB.mem_iff.mp ((hUo.preimage CompactUltrafilterCantor.continuous_pt).mem_nhds hpU)
        exact ⟨CompactUltrafilterCantor.pt (q n), hn (hqB n), q n, mem_range_self n, rfl⟩

/-- `CompactUltrafilterCantor` is not sequential: `{infty} ∪ range nat` is sequentially closed
but not closed. -/
theorem compactUltrafilterCantor_not_sequentialSpace :
    ¬SequentialSpace CompactUltrafilterCantor := by
  intro hSeq
  let A : Set CompactUltrafilterCantor :=
    insert CompactUltrafilterCantor.infty (range CompactUltrafilterCantor.nat)
  have hAsc : IsSeqClosed A := by
    intro u z hu hlim
    by_contra hzA
    cases z with
    | infty => exact hzA (Or.inl rfl)
    | nat n => exact hzA (Or.inr (mem_range_self n))
    | pt p =>
      have hne_inf : ∀ᶠ k in atTop, u k ≠ CompactUltrafilterCantor.infty :=
        tendsto_nhds.mp hlim ({CompactUltrafilterCantor.infty}ᶜ)
          isClosed_singleton.isOpen_compl (fun h ↦ by cases h)
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hne_inf
      have hnat : ∀ k ≥ N, ∃ m : ℕ, u k = CompactUltrafilterCantor.nat m := by
        intro k hk
        rcases hu k with hinf | ⟨m, hm⟩
        · exact (hN k hk hinf).elim
        · exact ⟨m, hm.symm⟩
      choose f hf using fun k : ℕ ↦ hnat (k + N) (Nat.le_add_left N k)
      by_cases hfin : (range f).Finite
      · have hU : IsOpen ((CompactUltrafilterCantor.nat '' range f)ᶜ) :=
          (hfin.image _).isClosed.isOpen_compl
        have hpU : CompactUltrafilterCantor.pt p ∈ (CompactUltrafilterCantor.nat '' range f)ᶜ := by
          rintro ⟨_, _, h⟩; cases h
        have hev : ∀ᶠ k in atTop, u k ∈ (CompactUltrafilterCantor.nat '' range f)ᶜ :=
          tendsto_nhds.mp hlim _ hU hpU
        obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp hev
        have hbad := hM (M + N) (by omega)
        rw [hf M] at hbad
        exact hbad ⟨f M, mem_range_self M, rfl⟩
      · have hinf_r : (range f).Infinite := hfin
        -- Partition `range f` into two infinite subsets; one is not in `hyperfilter ℕ`
        have hex : ∀ k : ℕ, ∃ j > k, ∀ i ≤ k, f j ≠ f i := by
          intro k
          have hfin' : (f '' (Finset.range (k + 1) : Set ℕ)).Finite :=
            (Finset.finite_toSet _).image f
          obtain ⟨m, ⟨j, rfl⟩, hm⟩ := (hinf_r.sdiff hfin').nonempty
          have hgt : k < j := by
            by_contra hle; exact hm ⟨j, Finset.mem_range.mpr (by omega), rfl⟩
          exact ⟨j, hgt, fun i hi heq ↦ hm ⟨i, Finset.mem_range.mpr (by omega), heq.symm⟩⟩
        let φ : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ (hex prev).choose
        have hφm : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ (hex (φ k)).choose_spec.1
        have hφinj : Function.Injective (f ∘ φ) := by
          intro a b hab
          rcases lt_trichotomy a b with h | rfl | h
          · exfalso
            rcases Nat.exists_eq_succ_of_ne_zero (by omega : b ≠ 0) with ⟨c, rfl⟩
            exact (hex (φ c)).choose_spec.2 (φ a) (hφm.monotone (by omega)) hab.symm
          · rfl
          · exfalso
            rcases Nat.exists_eq_succ_of_ne_zero (by omega : a ≠ 0) with ⟨c, rfl⟩
            exact (hex (φ c)).choose_spec.2 (φ b) (hφm.monotone (by omega)) hab
        let S₁ : Set ℕ := {m | ∃ k : ℕ, f (φ (2 * k)) = m}
        let S₂ : Set ℕ := {m | ∃ k : ℕ, f (φ (2 * k + 1)) = m}
        have hdisj : Disjoint S₁ S₂ := by
          refine Set.disjoint_left.mpr ?_
          rintro m ⟨k₁, rfl⟩ ⟨k₂, heq⟩
          have := hφinj (show (f ∘ φ) (2 * k₁) = (f ∘ φ) (2 * k₂ + 1) from heq.symm)
          omega
        have hex_not : ∃ S : Set ℕ, Sᶜ ∈ (hyperfilter ℕ : Filter ℕ) ∧
            ∀ M : ℕ, ∃ k ≥ M, f (φ k) ∈ S := by
          rcases (hyperfilter ℕ).mem_or_compl_mem S₁ with h1 | h1c
          · refine ⟨S₂, Filter.mem_of_superset h1 (Set.disjoint_left.mp hdisj), fun M ↦ ?_⟩
            exact ⟨2 * M + 1, by omega, ⟨M, rfl⟩⟩
          · refine ⟨S₁, h1c, fun M ↦ ?_⟩
            exact ⟨2 * M, by omega, ⟨M, rfl⟩⟩
        obtain ⟨S, hSc, hSfreq⟩ := hex_not
        let U : Set CompactUltrafilterCantor :=
          {z | match z with | .infty => False | .nat m => m ∉ S | .pt _ => True}
        have hUo : IsOpen U :=
          ⟨fun _ ↦ hSc, fun h ↦ h.elim, isOpen_univ, fun _ _ ↦ hSc⟩
        have hev : ∀ᶠ k in atTop, u k ∈ U := tendsto_nhds.mp hlim U hUo trivial
        obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp hev
        obtain ⟨k, hkM, hkS⟩ := hSfreq M
        have hge : M ≤ φ k + N := le_trans hkM (le_trans (hφm.id_le k) (Nat.le_add_right _ _))
        have hin := hM (φ k + N) hge
        rw [hf (φ k)] at hin
        exact hin hkS
  have hAc : IsClosed A := hAsc.isClosed
  have hAo : IsOpen Aᶜ := hAc.isOpen_compl
  have hpt_in : CompactUltrafilterCantor.pt ⟨cantorBot, cantorTop⟩ ∈ Aᶜ := by
    rintro (h | ⟨_, h⟩) <;> cases h
  have hmem : {n : ℕ | CompactUltrafilterCantor.nat n ∈ Aᶜ} ∈ (hyperfilter ℕ : Filter ℕ) :=
    hAo.2.2.2 cantorBot hpt_in
  have hemp : {n : ℕ | CompactUltrafilterCantor.nat n ∈ Aᶜ} = ∅ := by
    ext n; simp only [mem_compl_iff, mem_insert_iff, reduceCtorEq, mem_range,
        CompactUltrafilterCantor.nat.injEq, exists_eq, or_true, not_true_eq_false, ofPred_false,
        mem_empty_iff_false, A]
  rw [hemp] at hmem
  exact Filter.empty_notMem _ hmem

/-- `CompactUltrafilterCantor` does not have unique sequential limits. -/
theorem compactUltrafilterCantor_not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace CompactUltrafilterCantor := by
  intro hUS
  let xSeq : ℕ → ℕ → Bool := fun n k ↦ if k = n then true else false
  let f : ℕ → CompactUltrafilterCantor :=
    fun n ↦ CompactUltrafilterCantor.pt ⟨xSeq n, cantorHalf1⟩
  have hlim (y : ℕ → Bool) (hy : cantorToUnit y = 1 / 2) :
      Tendsto f atTop (𝓝 (CompactUltrafilterCantor.pt ⟨cantorBot, y⟩)) := by
    rw [tendsto_nhds]
    intro U hUo hyU
    obtain ⟨A, _, J, hAo, hbA, _, _, _, hyJ, _, hH⟩ :=
      CantorFiberSpace.isOpen_iff.mp hUo.2.2.1 ⟨cantorBot, y⟩ hyU
    obtain ⟨M, hM⟩ := exists_cantorCyl_subset hAo hbA
    filter_upwards [Filter.eventually_ge_atTop M] with n hn
    have hcyl : xSeq n ∈ cantorCyl cantorBot M := fun k hk ↦ by
      have : k ≠ n := by omega
      simp only [Bool.ite_false_right, Bool.and_true, this, decide_false, cantorBot, xSeq]
    have hne : xSeq n ≠ cantorBot := fun h ↦ by
      have := congrFun h n; simp only [Bool.ite_false_right, Bool.and_true, decide_true, cantorBot,
          Bool.true_eq_false, xSeq] at this
    exact hH (xSeq n) (hM hcyl) hne cantorHalf1 (by rw [cantorToUnit_half1, ← hy]; exact hyJ)
  have heq := hUS.eq_of_tendsto (hlim cantorHalf1 cantorToUnit_half1)
    (hlim cantorHalf2 cantorToUnit_half2)
  exact cantorHalf1_ne_cantorHalf2
    (congrArg CantorFiberSpace.snd (CompactUltrafilterCantor.pt.inj heq))

/-- Open embedding of `CompactDispersionCantor \ {apex}` into `CompactUltrafilterCantor`. -/
private theorem compactUltrafilterCantor_isOpenEmbedding_nonTop :
    IsOpenEmbedding (fun p : {r : CantorFiberSpace // r.snd ≠ cantorTop} ↦
      CompactUltrafilterCantor.pt p.val) := by
  refine ⟨⟨?_, fun a b h ↦ Subtype.ext (CompactUltrafilterCantor.pt.inj h)⟩, ?_⟩
  · exact compactUltrafilterCantor_isEmbedding_pt.isInducing.comp ⟨rfl⟩
  · have hnt : IsOpen {r : CantorFiberSpace | r.snd ≠ cantorTop} := by
      have : {r : CantorFiberSpace | r.snd ≠ cantorTop} =
          (fun r : CantorFiberSpace ↦ cantorToUnit r.snd) ⁻¹' ({1}ᶜ : Set ℝ) := by
        ext r; simp only [ne_eq, mem_ofPred_eq, preimage_compl, mem_compl_iff, mem_preimage,
            mem_singleton_iff, cantorToUnit_eq_one_iff]
      rw [this]
      exact isClosed_singleton.isOpen_compl.preimage CantorFiberSpace.continuous_height
    refine ⟨(fun ⟨_, h⟩ ↦ by rcases h with ⟨⟨_, _⟩, h⟩; cases h),
      (fun h ↦ by rcases h with ⟨⟨_, _⟩, h⟩; cases h), ?_,
      (fun x hx ↦ by
        rcases hx with ⟨⟨r, hr⟩, heq⟩
        have := CompactUltrafilterCantor.pt.inj heq
        exact (hr (congrArg CantorFiberSpace.snd this)).elim)⟩
    have hpre : CompactUltrafilterCantor.pt ⁻¹'
        range (fun p : {r : CantorFiberSpace // r.snd ≠ cantorTop} ↦
          CompactUltrafilterCantor.pt p.val) = {r : CantorFiberSpace | r.snd ≠ cantorTop} := by
      ext r; constructor
      · rintro ⟨⟨s, hs⟩, heq⟩; exact (CompactUltrafilterCantor.pt.inj heq) ▸ hs
      · intro hr; exact ⟨⟨r, hr⟩, rfl⟩
    rw [hpre]
    exact hnt

/-- `CompactUltrafilterCantor` is not locally compact. -/
theorem compactUltrafilterCantor_not_locallyCompactSpace :
    ¬LocallyCompactSpace CompactUltrafilterCantor := by
  intro hLC
  have hLCsub : LocallyCompactSpace {r : CantorFiberSpace // r.snd ≠ cantorTop} :=
    compactUltrafilterCantor_isOpenEmbedding_nonTop.locallyCompactSpace
  -- Transfer via the homeomorphism with `{y : CompactDispersionCantor // y ≠ apex}`
  let e : {r : CantorFiberSpace // r.snd ≠ cantorTop} ≃ₜ
      {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} := by
    let toFun : {r : CantorFiberSpace // r.snd ≠ cantorTop} →
        {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} :=
      fun p ↦ ⟨CompactDispersionCantor.mk p.val,
        fun h ↦ p.property ((CompactDispersionCantor.mk_eq_apex_iff _).mp h)⟩
    have hbij : Function.Bijective toFun := by
      constructor
      · intro a b h
        have h1 : CompactDispersionCantor.mk a.val = CompactDispersionCantor.mk b.val :=
          congrArg Subtype.val h
        exact Subtype.ext ((CompactDispersionCantor.mk_eq_mk_of_ne_top a.property).mp h1)
      · rintro ⟨q, hq⟩
        refine Quotient.inductionOn q (fun p hp ↦ ?_) hq
        have hpne : p.snd ≠ cantorTop :=
          fun h ↦ hp ((CompactDispersionCantor.mk_eq_apex_iff p).mpr h)
        exact ⟨⟨p, hpne⟩, rfl⟩
    have hind : IsInducing toFun := by
      rw [isInducing_iff]
      ext U
      constructor
      · intro hU
        obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hU
        let W : Set CompactDispersionCantor :=
          CompactDispersionCantor.mk '' (V ∩ {r : CantorFiberSpace | r.snd ≠ cantorTop})
        have hpreW : CompactDispersionCantor.mk ⁻¹' W =
            V ∩ {r : CantorFiberSpace | r.snd ≠ cantorTop} := by
          ext r; constructor
          · rintro ⟨s, ⟨hsV, hsne⟩, hsr⟩
            exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hsne).mp hsr ▸ ⟨hsV, hsne⟩
          · exact fun hr ↦ ⟨r, hr, rfl⟩
        have hWo : IsOpen W := by
          change IsOpen (CompactDispersionCantor.mk ⁻¹' W)
          rw [hpreW]
          have hnt : IsOpen {r : CantorFiberSpace | r.snd ≠ cantorTop} := by
            have : {r : CantorFiberSpace | r.snd ≠ cantorTop} =
                (fun r : CantorFiberSpace ↦ cantorToUnit r.snd) ⁻¹' ({1}ᶜ : Set ℝ) := by
              ext r; simp only [ne_eq, mem_ofPred_eq, preimage_compl, mem_compl_iff, mem_preimage,
                  mem_singleton_iff, cantorToUnit_eq_one_iff]
            rw [this]
            exact isClosed_singleton.isOpen_compl.preimage CantorFiberSpace.continuous_height
          exact hVo.inter hnt
        refine ⟨Subtype.val ⁻¹' W, hWo.preimage continuous_subtypeVal, ?_⟩
        ext ⟨p, hp⟩
        simp only [mem_preimage, toFun, W]
        constructor
        · rintro ⟨s, ⟨hsV, hsne⟩, hsp⟩
          exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hsne).mp hsp ▸ hsV
        · exact fun hpV ↦ ⟨p, ⟨hpV, hp⟩, rfl⟩
      · rintro ⟨W, hWo, rfl⟩
        exact hWo.preimage (Continuous.subtype_mk
          (CompactDispersionCantor.continuous_mk.comp continuous_subtypeVal) _)
    exact
      { toEquiv := Equiv.ofBijective toFun hbij
        continuous_toFun := hind.continuous
        continuous_invFun := by
          rw [continuous_def]
          intro U hUo
          obtain ⟨W, hWo, hWU⟩ := hind.isOpen_iff.mp hUo
          convert hWo using 1
          ext y
          have hy : toFun ((Equiv.ofBijective toFun hbij).symm y) = y :=
            (Equiv.ofBijective toFun hbij).apply_symm_apply y
          change (Equiv.ofBijective toFun hbij).symm y ∈ U ↔ y ∈ W
          rw [← hWU, mem_preimage, hy] }
  -- Contradict `attachedCompactDispersionCantor_not_locallyCompactSpace`? Better:
  -- `{y : CompactDispersionCantor // y ≠ apex}` is NOT locally compact!
  have _ : LocallyCompactSpace {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} :=
    e.symm.isOpenEmbedding.locallyCompactSpace
  exact not_locallyCompactSpace_nonApex inferInstance

/-- `CompactUltrafilterCantor` is not semiregular. -/
theorem compactUltrafilterCantor_not_semiregularSpace :
    ¬SemiregularSpace CompactUltrafilterCantor := by
  intro hSR
  let q₁ : CompactUltrafilterCantor := CompactUltrafilterCantor.pt ⟨cantorBot, cantorHalf1⟩
  let q₂ : CompactUltrafilterCantor := CompactUltrafilterCantor.pt ⟨cantorBot, cantorHalf2⟩
  have hq_ne : q₁ ≠ q₂ := fun h ↦
    cantorHalf1_ne_cantorHalf2 (congrArg CantorFiberSpace.snd (CompactUltrafilterCantor.pt.inj h))
  obtain ⟨V, hVreg, hq₁V, hVW⟩ :=
    hSR.isTopologicalBasis.mem_nhds_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds hq_ne)
  have hVo : IsOpen V := by rw [← hVreg]; exact isOpen_interior
  obtain ⟨A, _, J, hAo, hbA, _, _, hJo, hy₁J, _, hH⟩ :=
    CantorFiberSpace.isOpen_iff.mp hVo.2.2.1 ⟨cantorBot, cantorHalf1⟩ hq₁V
  let J' : Set ℝ := J ∩ Iio 1
  have hJ'o : IsOpen J' := hJo.inter isOpen_Iio
  have hy₁J' : cantorToUnit cantorHalf1 ∈ J' := ⟨hy₁J, by rw [cantorToUnit_half1]; norm_num⟩
  let U : Set CompactUltrafilterCantor :=
    CompactUltrafilterCantor.pt ''
      {p : CantorFiberSpace | p.fst ∈ A ∧ cantorToUnit p.snd ∈ J'}
  have hUo : IsOpen U := by
    refine ⟨(fun ⟨_, h⟩ ↦ by rcases h with ⟨_, _, h⟩; cases h),
      (fun h ↦ by rcases h with ⟨_, _, h⟩; cases h), ?_,
      (fun x hx ↦ by
        rcases hx with ⟨p, ⟨_, hpJ'⟩, heq⟩
        have htop : p.snd = cantorTop :=
          congrArg CantorFiberSpace.snd (CompactUltrafilterCantor.pt.inj heq)
        have := hpJ'.2; rw [htop, cantorToUnit_top] at this; exact (lt_irrefl 1 this).elim)⟩
    have hpre : CompactUltrafilterCantor.pt ⁻¹' U =
        {p : CantorFiberSpace | p.fst ∈ A ∧ cantorToUnit p.snd ∈ J'} := by
      ext p; constructor
      · rintro ⟨q, hq, hqp⟩; exact (CompactUltrafilterCantor.pt.inj hqp) ▸ hq
      · exact fun hp ↦ ⟨p, hp, rfl⟩
    rw [hpre]
    exact (hAo.preimage CantorFiberSpace.continuous_fst).inter
      (hJ'o.preimage CantorFiberSpace.continuous_height)
  have hUsub : U ⊆ closure V := by
    rintro _ ⟨r, ⟨hrA, hrJ'⟩, rfl⟩
    rw [mem_closure_iff]
    intro O hOo hrO
    obtain ⟨A', _, J'', hA'o, hrA', _, _, _, hrJ'', _, hH'⟩ :=
      CantorFiberSpace.isOpen_iff.mp hOo.2.2.1 r hrO
    obtain ⟨M, hM⟩ := exists_cantorCyl_subset (hAo.inter hA'o) ⟨hrA, hrA'⟩
    obtain ⟨x', hx'cyl, hx'ne⟩ := exists_ne_in_cantorCyl r.fst M
    by_cases hx'0 : x' = cantorBot
    · obtain ⟨M', hM'⟩ := exists_cantorCyl_subset
        ((hAo.inter hA'o).inter isClosed_singleton.isOpen_compl)
        ⟨⟨hrA, hrA'⟩, fun h ↦ hx'ne (hx'0.trans h.symm)⟩
      obtain ⟨x'', hx''cyl, hx''ne⟩ := exists_ne_in_cantorCyl r.fst M'
      exact ⟨CompactUltrafilterCantor.pt ⟨x'', r.snd⟩,
        hH' x'' (hM' hx''cyl).1.2 hx''ne r.snd hrJ'',
        hH x'' (hM' hx''cyl).1.1 (hM' hx''cyl).2 r.snd hrJ'.1⟩
    · exact ⟨CompactUltrafilterCantor.pt ⟨x', r.snd⟩,
        hH' x' (hM hx'cyl).2 hx'ne r.snd hrJ'',
        hH x' (hM hx'cyl).1 hx'0 r.snd hrJ'.1⟩
  have hq₂U : q₂ ∈ U :=
    ⟨⟨cantorBot, cantorHalf2⟩,
      ⟨hbA, by rw [cantorToUnit_half2, ← cantorToUnit_half1]; exact hy₁J'⟩, rfl⟩
  have hq₂V : q₂ ∈ V := by rw [← hVreg]; exact interior_maximal hUsub hUo hq₂U
  exact hVW hq₂V rfl

/-- `CompactUltrafilterCantor` is not coherent. -/
theorem compactUltrafilterCantor_not_coherentSpace :
    ¬CoherentSpace CompactUltrafilterCantor := by
  intro hCoh
  let seq : ℕ → ℕ → Bool := fun n k ↦ if k = n then true else false
  let f : ℕ → CompactUltrafilterCantor :=
    fun n ↦ CompactUltrafilterCantor.pt ⟨seq n, cantorHalf1⟩
  let a₁ : CompactUltrafilterCantor := CompactUltrafilterCantor.pt ⟨cantorBot, cantorHalf1⟩
  let a₂ : CompactUltrafilterCantor := CompactUltrafilterCantor.pt ⟨cantorBot, cantorHalf2⟩
  have hconv : ∀ y : ℕ → Bool, cantorToUnit y = 1 / 2 →
      Tendsto f atTop (𝓝 (CompactUltrafilterCantor.pt ⟨cantorBot, y⟩)) := by
    intro y hy
    rw [tendsto_nhds]
    intro U hUo hyU
    obtain ⟨A, _, J, hAo, hbA, _, _, _, hyJ, _, hH⟩ :=
      CantorFiberSpace.isOpen_iff.mp hUo.2.2.1 ⟨cantorBot, y⟩ hyU
    obtain ⟨M, hM⟩ := exists_cantorCyl_subset hAo hbA
    filter_upwards [Filter.eventually_ge_atTop M] with n hn
    have hcyl : seq n ∈ cantorCyl cantorBot M := fun k hk ↦ by
      have : k ≠ n := by omega
      simp only [Bool.ite_false_right, Bool.and_true, this, decide_false, cantorBot, seq]
    have hne : seq n ≠ cantorBot := fun h ↦ by
      have := congrFun h n; simp only [Bool.ite_false_right, Bool.and_true, decide_true, cantorBot,
          Bool.true_eq_false, seq] at this
    exact hH (seq n) (hM hcyl) hne cantorHalf1 (by rw [cantorToUnit_half1, ← hy]; exact hyJ)
  have hcomp : ∀ a : CompactUltrafilterCantor, Tendsto f atTop (𝓝 a) →
      IsCompact (insert a (range f)) := by
    classical
    intro a ha
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_insert a _))
    have hev : ∀ᶠ n in atTop, f n ∈ U i₀ := tendsto_nhds.mp ha (U i₀) (hUo i₀) hi₀
    rw [Filter.eventually_atTop] at hev
    obtain ⟨N, hN⟩ := hev
    have hpick : ∀ k : Fin N, ∃ i : ι, f k.val ∈ U i :=
      fun k ↦ mem_iUnion.mp (hcov (mem_insert_of_mem a (mem_range_self k.val)))
    choose g hg using hpick
    refine ⟨insert i₀ (Finset.univ.image g), fun z hz ↦ ?_⟩
    rcases mem_insert_iff.mp hz with rfl | ⟨n, rfl⟩
    · exact mem_biUnion (Finset.mem_insert_self i₀ _) hi₀
    · by_cases hlt : n < N
      · exact mem_biUnion
          (Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (Finset.mem_univ ⟨n, hlt⟩)))
          (hg ⟨n, hlt⟩)
      · exact mem_biUnion (Finset.mem_insert_self i₀ _) (hN n (not_lt.mp hlt))
  have hsat (K : Set CompactUltrafilterCantor) : IsSaturated K := by
    rw [isSaturated_iff_forall_specLE]
    intro x hxK y hxy
    have hmem : x ∈ ({y} : Set CompactUltrafilterCantor) :=
      hxy {y} ⟨isClosed_singleton, Subset.rfl⟩
    exact (mem_singleton_iff.mp hmem) ▸ hxK
  let K₁ : Set CompactUltrafilterCantor := insert a₁ (range f)
  let K₂ : Set CompactUltrafilterCantor := insert a₂ (range f)
  have hInter : K₁ ∩ K₂ = range f := by
    ext z; constructor
    · rintro ⟨hz1, hz2⟩
      rcases mem_insert_iff.mp hz1 with rfl | hf1
      · rcases mem_insert_iff.mp hz2 with h12 | ⟨n, hn⟩
        · exact (cantorHalf1_ne_cantorHalf2
            (congrArg CantorFiberSpace.snd (CompactUltrafilterCantor.pt.inj h12))).elim
        · exact ⟨n, hn⟩
      · exact hf1
    · rintro ⟨n, rfl⟩
      exact ⟨mem_insert_of_mem _ (mem_range_self n), mem_insert_of_mem _ (mem_range_self n)⟩
  have hFcomp : IsCompact (range f) :=
    hInter ▸ hCoh.isCompact_inter K₁ K₂ (hcomp a₁ (hconv cantorHalf1 cantorToUnit_half1))
      (hsat K₁) (hcomp a₂ (hconv cantorHalf2 cantorToUnit_half2)) (hsat K₂)
  let U (n : ℕ) : Set CompactUltrafilterCantor :=
    CompactUltrafilterCantor.pt ''
      ({p : CantorFiberSpace | p.fst n = true} ∩ {p | p.snd ≠ cantorTop})
  have hUo (n : ℕ) : IsOpen (U n) := by
    refine ⟨(fun ⟨_, h⟩ ↦ by rcases h with ⟨_, _, h⟩; cases h),
      (fun h ↦ by rcases h with ⟨_, _, h⟩; cases h), ?_,
      (fun x hx ↦ by
        rcases hx with ⟨p, ⟨_, hpne⟩, heq⟩
        exact (hpne (congrArg CantorFiberSpace.snd (CompactUltrafilterCantor.pt.inj heq))).elim)⟩
    have hpre : CompactUltrafilterCantor.pt ⁻¹' U n =
        {p : CantorFiberSpace | p.fst n = true} ∩ {p | p.snd ≠ cantorTop} := by
      ext p; constructor
      · rintro ⟨q, hq, hqp⟩; exact (CompactUltrafilterCantor.pt.inj hqp) ▸ hq
      · exact fun hp ↦ ⟨p, hp, rfl⟩
    rw [hpre]
    have hnt : IsOpen {p : CantorFiberSpace | p.snd ≠ cantorTop} := by
      have : {p : CantorFiberSpace | p.snd ≠ cantorTop} =
          (fun p : CantorFiberSpace ↦ cantorToUnit p.snd) ⁻¹' ({1}ᶜ : Set ℝ) := by
        ext p; simp only [ne_eq, mem_ofPred_eq, preimage_compl, mem_compl_iff, mem_preimage,
            mem_singleton_iff, cantorToUnit_eq_one_iff]
      rw [this]
      exact isClosed_singleton.isOpen_compl.preimage CantorFiberSpace.continuous_height
    have hA : IsOpen {z : ℕ → Bool | z n = true} :=
      (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : ℕ ↦ Bool) n)
    exact (hA.preimage CantorFiberSpace.continuous_fst).inter hnt
  have hFcov : range f ⊆ ⋃ n : ℕ, U n := by
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, ⟨seq n, cantorHalf1⟩, ⟨by simp [seq], cantorHalf1_ne_top⟩, rfl⟩
  obtain ⟨s, hs⟩ := hFcomp.elim_finite_subcover U hUo hFcov
  let M : ℕ := s.sup id + 1
  have hM : M ∉ s := fun h ↦ by
    have hle : M ≤ s.sup id := Finset.le_sup (f := id) h
    omega
  obtain ⟨n, hns, q, ⟨hq1, _⟩, hqeq⟩ := mem_iUnion₂.mp (hs (mem_range_self M))
  have heq : q = ⟨seq M, cantorHalf1⟩ := CompactUltrafilterCantor.pt.inj hqeq
  rw [heq] at hq1
  have hne : n ≠ M := fun h ↦ hM (h ▸ hns)
  simp only [Bool.ite_false_right, Bool.and_true, mem_ofPred_eq, hne, decide_false,
      Bool.false_eq_true, seq] at hq1

/-- `CompactUltrafilterCantor` is of second category: its open subspace
`pt '' {p | p.snd ≠ cantorTop}` is homeomorphic to the open dense subspace
`CompactDispersionCantor \ {apex}` of `CompactDispersionCantor`. -/
theorem compactUltrafilterCantor_not_isMeagre_univ :
    ¬IsMeagre (univ : Set CompactUltrafilterCantor) := by
  intro hM
  rw [isMeagre_iff_countable_union_isNowhereDense] at hM
  obtain ⟨S, hSnd, hSc, hcov⟩ := hM
  let nonTop : Set CompactDispersionCantor := {CompactDispersionCantor.apex}ᶜ
  have hnt_open : IsOpen nonTop := isClosed_singleton.isOpen_compl
  let toU : {y : CompactDispersionCantor // y ≠ CompactDispersionCantor.apex} →
      CompactUltrafilterCantor := fun y ↦
    CompactUltrafilterCantor.pt (Quotient.out y.val)
  -- Even simpler: map `{p : CantorFiberSpace | p.snd ≠ cantorTop}` into BOTH spaces!
  let ι₁ : {p : CantorFiberSpace // p.snd ≠ cantorTop} → CompactUltrafilterCantor :=
    fun p ↦ CompactUltrafilterCantor.pt p.val
  let ι₂ : {p : CantorFiberSpace // p.snd ≠ cantorTop} → CompactDispersionCantor :=
    fun p ↦ CompactDispersionCantor.mk p.val
  have hι₁ : IsOpenEmbedding ι₁ := compactUltrafilterCantor_isOpenEmbedding_nonTop
  have hι₂ : IsOpenEmbedding ι₂ := by
    refine ⟨⟨?_, fun a b h ↦
      Subtype.ext ((CompactDispersionCantor.mk_eq_mk_of_ne_top a.property).mp h)⟩, ?_⟩
    · rw [isInducing_iff]
      ext U; constructor
      · intro hU
        obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hU
        let W : Set CompactDispersionCantor :=
          CompactDispersionCantor.mk '' (V ∩ {p : CantorFiberSpace | p.snd ≠ cantorTop})
        have hpreW : CompactDispersionCantor.mk ⁻¹' W =
            V ∩ {p : CantorFiberSpace | p.snd ≠ cantorTop} := by
          ext p; constructor
          · rintro ⟨q, ⟨hqV, hqne⟩, hqp⟩
            exact (CompactDispersionCantor.mk_eq_mk_of_ne_top hqne).mp hqp ▸ ⟨hqV, hqne⟩
          · exact fun hp ↦ ⟨p, hp, rfl⟩
        have hWo : IsOpen W := by
          change IsOpen (CompactDispersionCantor.mk ⁻¹' W)
          rw [hpreW]
          have hnt : IsOpen {p : CantorFiberSpace | p.snd ≠ cantorTop} := by
            have : {p : CantorFiberSpace | p.snd ≠ cantorTop} =
                (fun p : CantorFiberSpace ↦ cantorToUnit p.snd) ⁻¹' ({1}ᶜ : Set ℝ) := by
              ext p; simp only [ne_eq, mem_ofPred_eq, preimage_compl, mem_compl_iff, mem_preimage,
                  mem_singleton_iff, cantorToUnit_eq_one_iff]
            rw [this]
            exact isClosed_singleton.isOpen_compl.preimage CantorFiberSpace.continuous_height
          exact hVo.inter hnt
        refine ⟨W, hWo, ?_⟩
        ext ⟨p, hp⟩
        simp only [mem_preimage, ι₂, W]
        exact ⟨fun ⟨q, ⟨hqV, hqne⟩, hqp⟩ ↦
            (CompactDispersionCantor.mk_eq_mk_of_ne_top hqne).mp hqp ▸ hqV,
          fun hpV ↦ ⟨p, ⟨hpV, hp⟩, rfl⟩⟩
      · rintro ⟨W, hWo, rfl⟩
        exact hWo.preimage (CompactDispersionCantor.continuous_mk.comp continuous_subtypeVal)
    · have hr : range ι₂ = {CompactDispersionCantor.apex}ᶜ := by
        ext q; refine Quotient.inductionOn q fun p ↦ ?_
        constructor
        · rintro ⟨⟨r, hr⟩, heq⟩ h
          rw [← heq] at h
          exact hr ((CompactDispersionCantor.mk_eq_apex_iff r).mp h)
        · intro h
          have hpne : p.snd ≠ cantorTop :=
            fun e ↦ h ((CompactDispersionCantor.mk_eq_apex_iff p).mpr e)
          exact ⟨⟨p, hpne⟩, rfl⟩
      rw [hr]
      exact isClosed_singleton.isOpen_compl
  have hnd : ∀ s ∈ S, IsNowhereDense (ι₂ '' (ι₁ ⁻¹' s)) := by
    intro s hsS
    rw [IsNowhereDense]
    refine eq_empty_iff_forall_notMem.mpr fun q hq ↦ ?_
    obtain ⟨U, hUsub, hUo, hqU⟩ := mem_interior.mp hq
    -- `U ∩ range ι₂` is nonempty because `q ∈ closure (ι₂ '' (ι₁ ⁻¹' s))`
    have hqcl : q ∈ closure (ι₂ '' (ι₁ ⁻¹' s)) := interior_subset hq
    obtain ⟨_, hxU, x, -, rfl⟩ := mem_closure_iff.mp hqcl U hUo hqU
    let W : Set CompactUltrafilterCantor := ι₁ '' (ι₂ ⁻¹' U)
    have hWo : IsOpen W := hι₁.isOpenMap _ (hUo.preimage hι₂.continuous)
    have hWsub : W ⊆ closure s := by
      rintro _ ⟨y, hyU, rfl⟩
      rw [mem_closure_iff]
      intro V hVo hyV
      let V' : Set CompactDispersionCantor := ι₂ '' (ι₁ ⁻¹' V) ∩ U
      have hV'o : IsOpen V' := (hι₂.isOpenMap _ (hVo.preimage hι₁.continuous)).inter hUo
      have hyV' : ι₂ y ∈ V' := ⟨⟨y, hyV, rfl⟩, hyU⟩
      obtain ⟨_, ⟨⟨z, hzV, rfl⟩, _⟩, hmem_s⟩ := mem_closure_iff.mp (hUsub hyU) V' hV'o hyV'
      obtain ⟨w, hws, hwz⟩ := hmem_s
      have hweq : w = z := hι₂.injective hwz
      exact ⟨ι₁ z, hzV, hweq ▸ hws⟩
    have hmem : ι₁ x ∈ interior (closure s) := interior_maximal hWsub hWo ⟨x, hxU, rfl⟩
    have hemp := hSnd s hsS
    rw [IsNowhereDense] at hemp
    rw [hemp] at hmem
    exact hmem
  have hapex_nd :
      IsNowhereDense ({CompactDispersionCantor.apex} : Set CompactDispersionCantor) := by
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    refine eq_empty_iff_forall_notMem.mpr fun q hq ↦ ?_
    obtain ⟨U, hUsub, hUo, hqU⟩ := mem_interior.mp hq
    have hqa : q = CompactDispersionCantor.apex := hUsub hqU
    subst hqa
    obtain ⟨_, _, J, _, _, _, _, hJo, h1J, _, hH⟩ :=
      CantorFiberSpace.isOpen_iff.mp (hUo.preimage CompactDispersionCantor.continuous_mk)
        ⟨cantorBot, cantorTop⟩ hqU
    rw [cantorToUnit_top] at h1J
    obtain ⟨δ, hδpos, hδsub⟩ := Metric.isOpen_iff.mp hJo 1 h1J
    let t : ℝ := max 0 (1 - δ / 2)
    have htlt : t < 1 := max_lt zero_lt_one (by linarith)
    have ht0 : 0 ≤ t := le_max_left _ _
    obtain ⟨y, hy⟩ : t ∈ range cantorToUnit := by rw [range_cantorToUnit]; exact ⟨ht0, htlt.le⟩
    have hmemU : CompactDispersionCantor.mk ⟨cantorTop, y⟩ ∈ U := by
      -- Pick `x' ∈ A \ {cantorBot}`
      obtain ⟨A, _, J', hAo, hbA, _, _, hJ'o, h1J', _, hH'⟩ :=
        CantorFiberSpace.isOpen_iff.mp (hUo.preimage CompactDispersionCantor.continuous_mk)
          ⟨cantorBot, cantorTop⟩ hqU
      rw [cantorToUnit_top] at h1J'
      obtain ⟨δ', hδ'pos, hδ'sub⟩ := Metric.isOpen_iff.mp hJ'o 1 h1J'
      let t' : ℝ := max 0 (1 - δ' / 2)
      have ht'lt : t' < 1 := max_lt zero_lt_one (by linarith)
      obtain ⟨y', hy'⟩ : t' ∈ range cantorToUnit := by
        rw [range_cantorToUnit]; exact ⟨le_max_left _ _, ht'lt.le⟩
      obtain ⟨M, hM⟩ := exists_cantorCyl_subset hAo hbA
      obtain ⟨x', hx'cyl, hx'ne⟩ := exists_ne_in_cantorCyl cantorBot M
      have ht'J' : cantorToUnit y' ∈ J' := hδ'sub (by
        rw [hy', Metric.mem_ball, Real.dist_eq, abs_lt]
        have : 1 - δ' / 2 ≤ t' := le_max_right _ _
        constructor <;> linarith)
      have hin := hH' x' (hM hx'cyl) hx'ne y' ht'J'
      have hbad : CompactDispersionCantor.mk ⟨x', y'⟩ = CompactDispersionCantor.apex := hUsub hin
      have htop' : y' = cantorTop := (CompactDispersionCantor.mk_eq_apex_iff _).mp hbad
      rw [htop', cantorToUnit_top] at hy'
      linarith
    exact (lt_irrefl 1 (by
      have hbad := hUsub hmemU
      have htop : y = cantorTop := (CompactDispersionCantor.mk_eq_apex_iff _).mp hbad
      rw [htop, cantorToUnit_top] at hy; linarith))
  apply compactDispersionCantor_not_isMeagre_univ
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨insert ({CompactDispersionCantor.apex} : Set CompactDispersionCantor)
      ((fun s ↦ ι₂ '' (ι₁ ⁻¹' s)) '' S), ?_, (hSc.image _).insert _, ?_⟩
  · rintro _ (rfl | ⟨s, hsS, rfl⟩)
    · exact hapex_nd
    · exact hnd s hsS
  · intro q _
    by_cases hqa : q = CompactDispersionCantor.apex
    · exact mem_sUnion.mpr ⟨{CompactDispersionCantor.apex}, mem_insert _ _, hqa⟩
    · refine Quotient.inductionOn q (fun p hp ↦ ?_) hqa
      have hpne : p.snd ≠ cantorTop := fun h ↦ hp ((CompactDispersionCantor.mk_eq_apex_iff p).mpr h)
      obtain ⟨s, hsS, hps⟩ := mem_sUnion.mp (hcov (mem_univ (ι₁ ⟨p, hpne⟩)))
      exact mem_sUnion.mpr ⟨ι₂ '' (ι₁ ⁻¹' s), mem_insert_of_mem _ ⟨s, hsS, rfl⟩,
        ⟨⟨p, hpne⟩, hps, rfl⟩⟩

/-- `CompactUltrafilterCantor` has a countable dispersion set: `{infty} ∪ range nat`. -/
theorem compactUltrafilterCantor_hasCountableDispersionSet :
    HasCountableDispersionSet CompactUltrafilterCantor := by
  let D : Set CompactUltrafilterCantor :=
    insert CompactUltrafilterCantor.infty (range CompactUltrafilterCantor.nat)
  refine ⟨D, (countable_range _).insert _, ?_⟩
  intro S hSsub hSconn z₁ hz₁ z₂ hz₂
  have hSpt : ∀ z ∈ S, ∃ p : CantorFiberSpace, CompactUltrafilterCantor.pt p = z := by
    intro z hz
    cases z with
    | infty => exact (hSsub hz (Or.inl rfl)).elim
    | nat n => exact (hSsub hz (Or.inr (mem_range_self n))).elim
    | pt p => exact ⟨p, rfl⟩
  let T : Set CantorFiberSpace := CompactUltrafilterCantor.pt ⁻¹' S
  have hTconn : IsPreconnected T := by
    intro V₁ V₂ hV₁o hV₂o hTcov ⟨p₁, hp₁T, hp₁V₁⟩ ⟨p₂, hp₂T, hp₂V₂⟩
    obtain ⟨U₁, hU₁o, hU₁pre⟩ :=
      compactUltrafilterCantor_isEmbedding_pt.isInducing.isOpen_iff.mp hV₁o
    obtain ⟨U₂, hU₂o, hU₂pre⟩ :=
      compactUltrafilterCantor_isEmbedding_pt.isInducing.isOpen_iff.mp hV₂o
    have hScov : S ⊆ U₁ ∪ U₂ := by
      intro z hz
      obtain ⟨p, rfl⟩ := hSpt z hz
      rcases hTcov hz with h1 | h2
      · exact Or.inl (by rwa [← hU₁pre] at h1)
      · exact Or.inr (by rwa [← hU₂pre] at h2)
    obtain ⟨z, hzS, hz₁', hz₂'⟩ := hSconn U₁ U₂ hU₁o hU₂o hScov
      ⟨CompactUltrafilterCantor.pt p₁, hp₁T, by rwa [← hU₁pre] at hp₁V₁⟩
      ⟨CompactUltrafilterCantor.pt p₂, hp₂T, by rwa [← hU₂pre] at hp₂V₂⟩
    obtain ⟨p, rfl⟩ := hSpt z hzS
    exact ⟨p, hzS, by rwa [← hU₁pre], by rwa [← hU₂pre]⟩
  obtain ⟨p₁, rfl⟩ := hSpt z₁ hz₁
  obtain ⟨p₂, rfl⟩ := hSpt z₂ hz₂
  have heq : p₁ = p₂ :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ T (subset_univ _) hTconn hz₁ hz₂
  exact congrArg CompactUltrafilterCantor.pt heq

end CompactCantorBiconnected

/-! ### 3. `TightNovak` and `DoubleTightNovak` -/

section TightNovakSpaces

/-- `TightNovak.Space` has cardinality `2 ^ 𝔠`. -/
theorem tightNovak_cardinal_eq : #TightNovak.Space = 2 ^ 𝔠 := by
  rw [Cardinal.mk_congr CountableModification.of.symm]
  exact NovakSpace.cardinal_carrier

/-- `TightNovak.Space` has cardinality at most `2 ^ 𝔠`. -/
theorem tightNovak_cardinal_le : #TightNovak.Space ≤ 2 ^ 𝔠 :=
  tightNovak_cardinal_eq.le

/-- `TightNovak.Space` does not have cardinality `𝔠`. -/
theorem tightNovak_not_cardinal_eq_continuum : #TightNovak.Space ≠ 𝔠 := by
  rw [tightNovak_cardinal_eq]
  exact (Cardinal.cantor 𝔠).ne'

/-- `TightNovak.Space` does not have cardinality less than `𝔠`. -/
theorem tightNovak_not_cardinal_lt_continuum : ¬(#TightNovak.Space < 𝔠) := by
  rw [tightNovak_cardinal_eq]
  exact not_lt.mpr (Cardinal.cantor 𝔠).le

/-- `TightNovak.Space` is separable: the principal ultrafilters remain countable and dense. -/
theorem tightNovak_separableSpace : TopologicalSpace.SeparableSpace TightNovak.Space := by
  let f : ℕ → NovakSpace.Carrier := fun n ↦ ⟨pure n, Or.inl (mem_range_self n)⟩
  refine ⟨⟨CountableModification.of '' range f, (countable_range f).image _, fun y ↦ ?_⟩⟩
  obtain ⟨x, rfl⟩ := CountableModification.of.surjective y
  rw [CountableModification.mem_closure_countable (countable_range f)]
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
  exact denseRange_pure x.val

/-- `TightNovak.Space` is of second category: `{of ⟨pure 0, _⟩}` is isolated. -/
theorem tightNovak_not_isMeagre_univ : ¬IsMeagre (univ : Set TightNovak.Space) := by
  let p0 : NovakSpace.Carrier := ⟨pure 0, Or.inl (mem_range_self 0)⟩
  have hopen_novak : IsOpen ({p0} : Set NovakSpace.Carrier) := by
    have heq : ({p0} : Set NovakSpace.Carrier) =
        Subtype.val ⁻¹' {u : Ultrafilter ℕ | ({0} : Set ℕ) ∈ u} := by
      ext ⟨u, hu⟩
      change (⟨u, hu⟩ : NovakSpace.Carrier) = p0 ↔ ({0} : Set ℕ) ∈ u
      refine ⟨fun h ↦ by
        have h' : u = pure 0 := congrArg Subtype.val h
        rw [h']; exact mem_singleton 0, fun h ↦ ?_⟩
      apply Subtype.ext
      apply Ultrafilter.ext; intro s
      have h0 : ({0} : Set ℕ) ∈ u := h
      exact ⟨fun hs ↦ by
        obtain ⟨a, ha0, has⟩ := u.nonempty_of_mem (Filter.inter_mem h0 hs)
        dsimp only [p0]
        exact (mem_singleton_iff.mp ha0) ▸ has,
        fun h0s ↦ u.mem_of_superset h0 (singleton_subset_iff.mpr h0s)⟩
    rw [heq]
    exact (ultrafilter_isOpen_basic {0}).preimage continuous_subtypeVal
  have hopen : IsOpen ({CountableModification.of p0} : Set TightNovak.Space) := by
    have heq : ({CountableModification.of p0} : Set TightNovak.Space) =
        CountableModification.of.symm ⁻¹' {p0} := by
      ext y; simp only [mem_singleton_iff, mem_preimage, Equiv.symm_apply_eq]
    rw [heq]
    exact hopen_novak.preimage CountableModification.continuous_symm
  intro hM
  rw [isMeagre_iff_countable_union_isNowhereDense] at hM
  obtain ⟨S, hSnd, _, hcov⟩ := hM
  obtain ⟨s, hsS, hp0⟩ := mem_sUnion.mp (hcov (mem_univ (CountableModification.of p0)))
  have hmem : CountableModification.of p0 ∈ interior (closure s) :=
    interior_maximal (singleton_subset_iff.mpr (subset_closure hp0)) hopen (mem_singleton _)
  have hemp := hSnd s hsS
  rw [IsNowhereDense] at hemp
  rw [hemp] at hmem
  exact hmem

/-- `TightNovak.Space` is functionally Hausdorff, as it continuously injects into `βℕ`. -/
theorem tightNovak_functionallyHausdorffSpace : FunctionallyHausdorffSpace TightNovak.Space := by
  let g : TightNovak.Space → Ultrafilter ℕ := Subtype.val ∘ CountableModification.of.symm
  have hg_cont : Continuous g := continuous_subtypeVal.comp CountableModification.continuous_symm
  have hg_inj : Function.Injective g :=
    Subtype.val_injective.comp CountableModification.of.symm.injective
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : g x ≠ g y := fun h ↦ hxy (hg_inj h)
  obtain ⟨f, hfx, hfy⟩ := FunctionallyHausdorffSpace.exists_continuousMap (g x) (g y) hne
  exact ⟨f.comp ⟨g, hg_cont⟩, hfx, hfy⟩

/-- `TightNovak.Space` is totally separated, as it continuously injects into `βℕ`. -/
theorem tightNovak_totallySeparatedSpace : TotallySeparatedSpace TightNovak.Space := by
  let g : TightNovak.Space → Ultrafilter ℕ := Subtype.val ∘ CountableModification.of.symm
  have hg_cont : Continuous g := continuous_subtypeVal.comp CountableModification.continuous_symm
  have hg_inj : Function.Injective g :=
    Subtype.val_injective.comp CountableModification.of.symm.injective
  refine ⟨fun x _ y _ hxy ↦ ?_⟩
  have hne : g x ≠ g y := fun h ↦ hxy (hg_inj h)
  obtain ⟨U, V, hUo, hVo, hgx, hgy, hcov, hdisj⟩ :=
    TotallySeparatedSpace.isTotallySeparated_univ (mem_univ (g x)) (mem_univ (g y)) hne
  refine ⟨g ⁻¹' U, g ⁻¹' V, hUo.preimage hg_cont, hVo.preimage hg_cont, hgx, hgy,
    fun z _ ↦ hcov (mem_univ (g z)), ?_⟩
  exact Set.disjoint_left.mpr fun z hzu hzv ↦ Set.disjoint_left.mp hdisj hzu hzv

/-- For any open `U ⊆ TightNovak.Space`, its closure is open in `NovakSpace.Carrier`. -/
private theorem tightNovak_closure_isOpen_in_novak {U : Set TightNovak.Space} (hUo : IsOpen U) :
    IsOpen (CountableModification.of ⁻¹' closure U) := by
  let f : ℕ → NovakSpace.Carrier := fun n ↦ ⟨pure n, Or.inl (mem_range_self n)⟩
  let E : Set ℕ := {n : ℕ | CountableModification.of (f n) ∈ U}
  have hcl_beta : closure (Subtype.val '' (f '' E)) = {u : Ultrafilter ℕ | E ∈ u} := by
    have himg : Subtype.val '' (f '' E) = pure '' E := by ext u; simp only [mem_image,
        exists_exists_and_eq_and, f]
    rw [himg]
    apply subset_antisymm
    · refine closure_minimal (fun u hu ↦ ?_) (ultrafilter_isClosed_basic E)
      obtain ⟨n, hn, rfl⟩ := hu; exact hn
    · intro u hu
      rw [mem_closure_iff]
      intro W hWo huW
      obtain ⟨_, ⟨F, rfl⟩, hFu, hFW⟩ :=
        ultrafilterBasis_is_basis.mem_nhds_iff.mp (hWo.mem_nhds huW)
      obtain ⟨n, hnE, hnF⟩ := u.nonempty_of_mem (Filter.inter_mem hu hFu)
      exact ⟨pure n, hFW hnF, n, hnE, rfl⟩
  have hcl_eq : CountableModification.of ⁻¹' closure U =
      Subtype.val ⁻¹' {u : Ultrafilter ℕ | E ∈ u} := by
    ext x
    constructor
    · intro hx
      have hUdense : U ⊆ closure (U ∩ (CountableModification.of '' range f)) := by
        intro z hz
        rw [mem_closure_iff]
        intro V hVo hzV
        have hopen : IsOpen (U ∩ V) := hUo.inter hVo
        have hdense : Dense (CountableModification.of '' range f) := by
          intro w
          obtain ⟨a, rfl⟩ := CountableModification.of.surjective w
          rw [CountableModification.mem_closure_countable (countable_range f)]
          rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, ← range_comp]
          exact denseRange_pure a.val
        obtain ⟨w, hwUV, hwf⟩ := hdense.inter_open_nonempty (U ∩ V) hopen ⟨z, hz, hzV⟩
        exact ⟨w, hwUV.2, hwUV.1, hwf⟩
      have hx' : CountableModification.of x ∈ closure (CountableModification.of '' (f '' E)) := by
        have hsub : U ∩ (CountableModification.of '' range f) ⊆
            CountableModification.of '' (f '' E) := by
          rintro _ ⟨hwU, _, ⟨n, rfl⟩, rfl⟩
          exact ⟨f n, ⟨n, hwU, rfl⟩, rfl⟩
        exact closure_mono hsub (closure_minimal hUdense isClosed_closure hx)
      rw [CountableModification.mem_closure_countable
        ((countable_range f).mono (image_subset_range f E))] at hx'
      rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image] at hx'
      exact hcl_beta ▸ hx'
    · intro hx
      have hx' : x ∈ closure (f '' E) := by
        rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image, hcl_beta]
        exact hx
      have hx'' : CountableModification.of x ∈
          closure (CountableModification.of '' (f '' E) : Set TightNovak.Space) :=
        (CountableModification.mem_closure_countable
          ((countable_range f).mono (image_subset_range f E))).mpr hx'
      have hsub : (CountableModification.of '' (f '' E) : Set TightNovak.Space) ⊆ U := by
        rintro _ ⟨_, ⟨n, hnE, rfl⟩, rfl⟩
        exact hnE
      exact closure_mono hsub hx''
  rw [hcl_eq]
  exact (ultrafilter_isOpen_basic E).preimage continuous_subtypeVal

/-- `TightNovak.Space` is extremally disconnected. -/
theorem tightNovak_extremallyDisconnected : ExtremallyDisconnected TightNovak.Space := by
  refine ⟨fun U hUo ↦ ?_⟩
  have h1 : IsOpen (CountableModification.of ⁻¹' closure U) :=
    tightNovak_closure_isOpen_in_novak hUo
  have h2 : IsOpen (CountableModification.of.symm ⁻¹' (CountableModification.of ⁻¹' closure U)) :=
    h1.preimage CountableModification.continuous_symm
  have heq : closure U =
      CountableModification.of.symm ⁻¹' (CountableModification.of ⁻¹' closure U) := by
    ext y; simp only [Equiv.symm_preimage_preimage]
  rwa [heq]

/-- `TightNovak.Space` is not semiregular: its regular open sets are open in `NovakSpace.Carrier`,
so semiregularity would make `CountableModification.of` a homeomorphism, contradicting that
`NovakSpace.Carrier` is not countably tight. -/
theorem tightNovak_not_semiregularSpace : ¬SemiregularSpace TightNovak.Space := by
  intro hSR
  have hcont_of :
      Continuous (CountableModification.of : NovakSpace.Carrier → TightNovak.Space) := by
    rw [continuous_def]
    intro U hUo
    have hreg_open : ∀ V : Set TightNovak.Space, interior (closure V) = V →
        IsOpen (CountableModification.of ⁻¹' V) := by
      intro V hV
      have hVo : IsOpen V := by rw [← hV]; exact isOpen_interior
      have hcl_open : IsOpen (closure V) :=
        tightNovak_extremallyDisconnected.open_closure V hVo
      have hVeq : V = closure V := hV.symm.trans hcl_open.interior_eq
      rw [hVeq]
      exact tightNovak_closure_isOpen_in_novak hVo
    obtain ⟨𝒮, h𝒮sub, rfl⟩ := hSR.isTopologicalBasis.open_iff_eq_sUnion.mp hUo
    rw [preimage_sUnion]
    exact isOpen_biUnion fun V hV ↦ hreg_open V (h𝒮sub hV)
  let e : NovakSpace.Carrier ≃ₜ TightNovak.Space :=
    { toEquiv := CountableModification.of
      continuous_toFun := hcont_of
      continuous_invFun := CountableModification.continuous_symm }
  let e2 : DoubleNovak.Space ≃ₜ DoubleTightNovak.Space :=
    WithOrigins.congr e rfl
  let : CountablyTightSpace DoubleTightNovak.Space := DoubleTightNovak.countablyTightSpace
  have hct : CountablyTightSpace DoubleNovak.Space := by
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : e2 x ∈ closure (e2 '' A) :=
      image_closure_subset_closure_image e2.continuous ⟨x, hx, rfl⟩
    obtain ⟨C, hCsub, hCc, hxC⟩ := CountablyTightSpace.out (e2 '' A) (e2 x) hx'
    refine ⟨e2.symm '' C, ?_, hCc.image _, ?_⟩
    · rintro _ ⟨y, hyC, rfl⟩
      obtain ⟨a, haA, rfl⟩ := hCsub hyC
      simpa only [Homeomorph.symm_apply_apply] using haA
    · have hmem := image_closure_subset_closure_image e2.symm.continuous ⟨e2 x, hxC, rfl⟩
      simpa only [Homeomorph.symm_apply_apply] using hmem
  exact DoubleNovak.not_countablyTightSpace hct

/-- `DoubleTightNovak.Space` has cardinality `2 ^ 𝔠`. -/
theorem doubleTightNovak_cardinal_eq : #DoubleTightNovak.Space = 2 ^ 𝔠 := by
  apply le_antisymm
  · let f : Bool × TightNovak.Space → DoubleTightNovak.Space := fun p ↦ WithOrigins.chart p.1 p.2
    have hsurj : Function.Surjective f := fun q ↦ by
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk q
      exact ⟨(i, x), rfl⟩
    calc #DoubleTightNovak.Space
        ≤ #(Bool × TightNovak.Space) := Cardinal.mk_le_of_surjective hsurj
      _ = 2 * 2 ^ 𝔠 := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_fintype,
          Fintype.card_bool, Nat.cast_ofNat, id_eq, tightNovak_cardinal_eq]
      _ = 2 ^ 𝔠 := by
        apply le_antisymm
        · have h2 : (2 : Cardinal) ≤ 2 ^ 𝔠 :=
            (Cardinal.natCast_le_aleph0 (n := 2)).trans
              (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
          calc 2 * 2 ^ 𝔠 ≤ 2 ^ 𝔠 * 2 ^ 𝔠 := mul_le_mul_left h2 (2 ^ 𝔠)
            _ = 2 ^ 𝔠 := Cardinal.mul_eq_self
                (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le)
        · exact le_mul_of_one_le_left zero_le (by norm_num)
  · rw [← tightNovak_cardinal_eq]
    exact Cardinal.mk_le_of_injective (WithOrigins.chart_injective false)

/-- `DoubleTightNovak.Space` has cardinality at most `2 ^ 𝔠`. -/
theorem doubleTightNovak_cardinal_le : #DoubleTightNovak.Space ≤ 2 ^ 𝔠 :=
  doubleTightNovak_cardinal_eq.le

/-- `DoubleTightNovak.Space` does not have cardinality `𝔠`. -/
theorem doubleTightNovak_not_cardinal_eq_continuum : #DoubleTightNovak.Space ≠ 𝔠 := by
  rw [doubleTightNovak_cardinal_eq]
  exact (Cardinal.cantor 𝔠).ne'

/-- `DoubleTightNovak.Space` does not have cardinality less than `𝔠`. -/
theorem doubleTightNovak_not_cardinal_lt_continuum : ¬(#DoubleTightNovak.Space < 𝔠) := by
  rw [doubleTightNovak_cardinal_eq]
  exact not_lt.mpr (Cardinal.cantor 𝔠).le

/-- `DoubleTightNovak.Space` is separable. -/
theorem doubleTightNovak_separableSpace :
    TopologicalSpace.SeparableSpace DoubleTightNovak.Space := by
  have _ : TopologicalSpace.SeparableSpace TightNovak.Space := tightNovak_separableSpace
  have _ : (𝓝[≠] DoubleTightNovak.point).NeBot := DoubleTightNovak.point_neBot
  exact WithOrigins.separableSpace

/-- `DoubleTightNovak.Space` is not semiregular. -/
theorem doubleTightNovak_not_semiregularSpace : ¬SemiregularSpace DoubleTightNovak.Space := by
  have _ : (𝓝[≠] DoubleTightNovak.point).NeBot := DoubleTightNovak.point_neBot
  exact WithOrigins.not_semiregularSpace

/-- `DoubleTightNovak.Space` is of second category: the principal point `0` on sheet `false` is
isolated. -/
theorem doubleTightNovak_not_isMeagre_univ : ¬IsMeagre (univ : Set DoubleTightNovak.Space) := by
  let p0 : NovakSpace.Carrier := ⟨pure 0, Or.inl (mem_range_self 0)⟩
  have hopen_novak : IsOpen ({p0} : Set NovakSpace.Carrier) := by
    have heq : ({p0} : Set NovakSpace.Carrier) =
        Subtype.val ⁻¹' {u : Ultrafilter ℕ | ({0} : Set ℕ) ∈ u} := by
      ext ⟨u, hu⟩
      change (⟨u, hu⟩ : NovakSpace.Carrier) = p0 ↔ ({0} : Set ℕ) ∈ u
      refine ⟨fun h ↦ by
        have h' : u = pure 0 := congrArg Subtype.val h
        rw [h']; exact mem_singleton 0, fun h ↦ ?_⟩
      apply Subtype.ext
      apply Ultrafilter.ext; intro s
      have h0 : ({0} : Set ℕ) ∈ u := h
      exact ⟨fun hs ↦ by
        obtain ⟨a, ha0, has⟩ := u.nonempty_of_mem (Filter.inter_mem h0 hs)
        dsimp only [p0]
        exact (mem_singleton_iff.mp ha0) ▸ has,
        fun h0s ↦ u.mem_of_superset h0 (singleton_subset_iff.mpr h0s)⟩
    rw [heq]
    exact (ultrafilter_isOpen_basic {0}).preimage continuous_subtypeVal
  have hopen_tn : IsOpen ({CountableModification.of p0} : Set TightNovak.Space) := by
    have heq : ({CountableModification.of p0} : Set TightNovak.Space) =
        CountableModification.of.symm ⁻¹' {p0} := by
      ext y; simp only [mem_singleton_iff, mem_preimage, Equiv.symm_apply_eq]
    rw [heq]
    exact hopen_novak.preimage CountableModification.continuous_symm
  let q0 : DoubleTightNovak.Space := WithOrigins.chart false (CountableModification.of p0)
  have hopen : IsOpen ({q0} : Set DoubleTightNovak.Space) := by
    have heq : ({q0} : Set DoubleTightNovak.Space) =
        WithOrigins.chart false '' {CountableModification.of p0} := by simp only [
            WithOrigins.chart_apply, image_singleton, q0]
    rw [heq]
    exact WithOrigins.isOpenMap_chart false _ hopen_tn
  intro hM
  rw [isMeagre_iff_countable_union_isNowhereDense] at hM
  obtain ⟨S, hSnd, _, hcov⟩ := hM
  obtain ⟨s, hsS, hq0⟩ := mem_sUnion.mp (hcov (mem_univ q0))
  have hmem : q0 ∈ interior (closure s) :=
    interior_maximal (singleton_subset_iff.mpr (subset_closure hq0)) hopen (mem_singleton _)
  have hemp := hSnd s hsS
  rw [IsNowhereDense] at hemp
  rw [hemp] at hmem
  exact hmem

/-- `DoubleTightNovak.Space` is totally disconnected. -/
theorem doubleTightNovak_totallyDisconnectedSpace :
    TotallyDisconnectedSpace DoubleTightNovak.Space := by
  have _ : TotallySeparatedSpace TightNovak.Space := tightNovak_totallySeparatedSpace
  refine ⟨fun S _ hS q₁ hq₁ q₂ hq₂ ↦ ?_⟩
  have hproj : WithOrigins.proj q₁ = WithOrigins.proj q₂ :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hS.image _ WithOrigins.continuous_proj.continuousOn)
      (mem_image_of_mem _ hq₁) (mem_image_of_mem _ hq₂)
  by_contra hne
  -- Since `DoubleTightNovak.Space` is T₁ and `proj q₁ = proj q₂`, `S` lies inside a 2-point fibre
  -- `{origin false, origin true}`, which is discrete!
  have hsub_fin : ∀ q ∈ S, q = q₁ ∨ q = q₂ := by
    intro q hq
    have hpq : WithOrigins.proj q = WithOrigins.proj q₁ :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
        (hS.image _ WithOrigins.continuous_proj.continuousOn)
        (mem_image_of_mem _ hq) (mem_image_of_mem _ hq₁)
    obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk q
    obtain ⟨x₁, i₁, rfl⟩ := WithOrigins.exists_mk q₁
    obtain ⟨x₂, i₂, rfl⟩ := WithOrigins.exists_mk q₂
    simp only [WithOrigins.proj_mk] at hpq hproj
    subst hpq; subst hproj
    have hne_i : i₁ ≠ i₂ := fun h ↦ hne (by subst h; rfl)
    cases i <;> cases i₁ <;> cases i₂ <;> simp_all
  have hU₁ : IsOpen ({q₂}ᶜ : Set DoubleTightNovak.Space) := isClosed_singleton.isOpen_compl
  have hU₂ : IsOpen ({q₁}ᶜ : Set DoubleTightNovak.Space) := isClosed_singleton.isOpen_compl
  have hcov : S ⊆ {q₂}ᶜ ∪ {q₁}ᶜ := fun q _ ↦ by
    by_cases h : q = q₁
    · exact Or.inl (h ▸ hne)
    · exact Or.inr h
  obtain ⟨q, hqS, hq1, hq2⟩ := hS _ _ hU₁ hU₂ hcov ⟨q₁, hq₁, hne⟩ ⟨q₂, hq₂, Ne.symm hne⟩
  rcases hsub_fin q hqS with rfl | rfl
  · exact hq2 rfl
  · exact hq1 rfl

/-- `DoubleTightNovak.Space` is extremally disconnected. -/
theorem doubleTightNovak_extremallyDisconnected :
    ExtremallyDisconnected DoubleTightNovak.Space := by
  have _ : (𝓝[≠] DoubleTightNovak.point).NeBot := DoubleTightNovak.point_neBot
  refine ⟨fun U hUo ↦ ?_⟩
  let V : Set TightNovak.Space := WithOrigins.chart false ⁻¹' U
  have hVo : IsOpen V := hUo.preimage (WithOrigins.continuous_chart false)
  have hcl_eq : closure U = WithOrigins.proj ⁻¹' closure V := by
    have hVcl_open : IsOpen (closure V) := tightNovak_extremallyDisconnected.open_closure V hVo
    ext q
    constructor
    · intro hq
      have hsub : U ⊆ WithOrigins.proj ⁻¹' closure V := by
        intro z hz
        obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
        simp only [mem_preimage, WithOrigins.proj_mk]
        by_cases hx : x = DoubleTightNovak.point
        · subst hx
          -- `WithOrigins.origin i ∈ U` implies `DoubleTightNovak.point ∈ closure V`
          rw [mem_closure_iff]
          intro W hWo hpW
          have hWU : IsOpen (WithOrigins.chart i '' W ∩ U) :=
            (WithOrigins.isOpenMap_chart i W hWo).inter hUo
          have horig : WithOrigins.origin i ∈ WithOrigins.chart i '' W ∩ U :=
            ⟨⟨DoubleTightNovak.point, hpW, rfl⟩, hz⟩
          have hnhds : WithOrigins.chart i '' W ∩ U ∈ 𝓝 (WithOrigins.origin i) :=
            hWU.mem_nhds horig
          have hmem_nhds : WithOrigins.chart i ⁻¹' (WithOrigins.chart i '' W ∩ U) ∈
              𝓝 DoubleTightNovak.point :=
            (WithOrigins.continuous_chart i).continuousAt.preimage_mem_nhds hnhds
          obtain ⟨y, hy, hyne⟩ :=
            (Filter.nonempty_of_mem
              (Filter.inter_mem (mem_nhdsWithin_of_mem_nhds hmem_nhds) self_mem_nhdsWithin) :
              (WithOrigins.chart i ⁻¹' (WithOrigins.chart i '' W ∩ U) ∩
                {DoubleTightNovak.point}ᶜ).Nonempty)
          have hchart_eq : (WithOrigins.chart false y : DoubleTightNovak.Space) =
              WithOrigins.chart i y := by
            simp only [WithOrigins.chart_apply]
            exact WithOrigins.mk_eq_mk_of_ne hyne false i
          have hyW : y ∈ W := by
            obtain ⟨w, hwW, hwy⟩ := hy.1
            exact (WithOrigins.chart_injective i hwy) ▸ hwW
          exact ⟨y, hyW, show WithOrigins.chart false y ∈ U by rw [hchart_eq]; exact hy.2⟩
        · exact subset_closure (by
            change (WithOrigins.chart false x : DoubleTightNovak.Space) ∈ U
            have hchart_eq : (WithOrigins.chart false x : DoubleTightNovak.Space) =
                WithOrigins.mk x i := by
              rw [WithOrigins.chart_apply]
              exact WithOrigins.mk_eq_mk_of_ne hx false i
            rw [hchart_eq]
            exact hz)
      exact closure_minimal hsub (isClosed_closure.preimage WithOrigins.continuous_proj) hq
    · intro hq
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk q
      simp only [mem_preimage, WithOrigins.proj_mk] at hq
      rw [mem_closure_iff]
      intro W hWo hqW
      have hWi : IsOpen (WithOrigins.chart i ⁻¹' W) := hWo.preimage (WithOrigins.continuous_chart i)
      by_cases hx : x = DoubleTightNovak.point
      · subst hx
        have hopen_inter : IsOpen (WithOrigins.chart i ⁻¹' W ∩ V) := hWi.inter hVo
        obtain ⟨y₀, hy₀W, hy₀V⟩ := mem_closure_iff.mp hq _ hWi hqW
        by_cases hy₀ : y₀ = DoubleTightNovak.point
        · subst hy₀
          have hnhds : WithOrigins.chart i ⁻¹' W ∩ V ∈ 𝓝 DoubleTightNovak.point :=
            hopen_inter.mem_nhds ⟨hy₀W, hy₀V⟩
          obtain ⟨y, ⟨hyW, hyV⟩, hyne⟩ :=
            (Filter.nonempty_of_mem
              (Filter.inter_mem (mem_nhdsWithin_of_mem_nhds hnhds) self_mem_nhdsWithin) :
              ((WithOrigins.chart i ⁻¹' W ∩ V) ∩ {DoubleTightNovak.point}ᶜ).Nonempty)
          exact ⟨WithOrigins.chart false y, by
            have hce : (WithOrigins.chart false y : DoubleTightNovak.Space) =
                WithOrigins.chart i y := by
              simp only [WithOrigins.chart_apply]; exact WithOrigins.mk_eq_mk_of_ne hyne false i
            rw [hce]; exact hyW, hyV⟩
        · exact ⟨WithOrigins.chart false y₀, by
            have hce : (WithOrigins.chart false y₀ : DoubleTightNovak.Space) =
                WithOrigins.chart i y₀ := by
              simp only [WithOrigins.chart_apply]; exact WithOrigins.mk_eq_mk_of_ne hy₀ false i
            rw [hce]; exact hy₀W, hy₀V⟩
      · have hWi' : IsOpen (WithOrigins.chart i ⁻¹' W ∩ {DoubleTightNovak.point}ᶜ) :=
          hWi.inter isClosed_singleton.isOpen_compl
        obtain ⟨y, ⟨hyW, hyne⟩, hyV⟩ := mem_closure_iff.mp hq _ hWi' ⟨hqW, hx⟩
        exact ⟨WithOrigins.chart false y, by
          have hce : (WithOrigins.chart false y : DoubleTightNovak.Space) =
              WithOrigins.chart i y := by
            simp only [WithOrigins.chart_apply]; exact WithOrigins.mk_eq_mk_of_ne hyne false i
          rw [hce]; exact hyW, hyV⟩
  rw [hcl_eq]
  exact (tightNovak_extremallyDisconnected.open_closure V hVo).preimage WithOrigins.continuous_proj

end TightNovakSpaces

/-! ### 4. `LongLexicographicRay` -/

section LongLexicographicRayClosures

/-- `LongLexicographicRay` has cardinality continuum. -/
theorem longLexicographicRay_cardinal_eq : #LongLexicographicRay = 𝔠 := by
  apply le_antisymm
  · have hω₁ : #OmegaOne ≤ 𝔠 := by
      have h1 : #OmegaOne = Cardinal.aleph 1 := by
        change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
        rw [Cardinal.mk_toType, Ordinal.card_omega]
      rw [h1]
      exact Cardinal.aleph_one_le_continuum
    have hcube : #LexicographicHilbertCube ≤ 𝔠 := by
      have e : LexicographicHilbertCube ≃ (ℕ → unitInterval) := Equiv.refl _
      rw [Cardinal.mk_congr e, Cardinal.mk_arrow, Cardinal.mk_nat]
      simp only [Cardinal.lift_id]
      calc (#unitInterval) ^ ℵ₀
          ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right
            ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real)
        _ = 𝔠 := Cardinal.continuum_power_aleph0
    have hblk : #LongLexicographicBlock ≤ 𝔠 :=
      (Cardinal.mk_subtype_le _).trans hcube
    calc #LongLexicographicRay
        = #OmegaOne * #LongLexicographicBlock := by
          change #(OmegaOne ×ₗ LongLexicographicBlock) = _
          rw [Cardinal.mk_congr toLex.symm, Cardinal.mk_prod]
          simp only [Cardinal.lift_eq_id, id_eq, Cardinal.mul_mk_eq_max]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' hω₁ hblk
      _ = 𝔠 := Cardinal.continuum_mul_self
  · let f : (ℕ → Bool) → LongLexicographicRay := fun x ↦
      let c : LexicographicHilbertCube :=
        toLex (fun n : ℕ ↦ if x n then ⟨1 / 2, by norm_num, by norm_num⟩ else 0)
      have hc : c < ⊤ := by
        refine lt_of_le_of_ne le_top fun h ↦ ?_
        have h1 : (ofLex c) 0 = (ofLex (⊤ : LexicographicHilbertCube)) 0 :=
          congrFun (congrArg ofLex h) 0
        have h2 : ((ofLex c) 0 : ℝ) = 1 := congrArg Subtype.val h1
        dsimp only [Pi.ofLex_apply, Pi.toLex_apply, c] at h2
        split_ifs at h2 <;> norm_num at h2
      toLex ((⊥ : OmegaOne), ⟨c, hc⟩)
    have hinj : Function.Injective f := by
      intro x₁ x₂ h
      funext n
      have h1 : (ofLex (ofLex (f x₁)).2.val) n = (ofLex (ofLex (f x₂)).2.val) n :=
        congrFun (congrArg ofLex (congrArg (fun p : LongLexicographicRay ↦ (ofLex p).2.val) h)) n
      have h2 : ((ofLex (ofLex (f x₁)).2.val) n : ℝ) = ((ofLex (ofLex (f x₂)).2.val) n : ℝ) :=
        congrArg Subtype.val h1
      dsimp only [ofLex_toLex, Pi.ofLex_apply, Pi.toLex_apply, f] at h2
      cases hx₁ : x₁ n <;> cases hx₂ : x₂ n <;> simp [hx₁, hx₂] at h2 ⊢
    calc 𝔠 = #(ℕ → Bool) := by
          rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
          simp only [Cardinal.lift_eq_id, id_eq, Cardinal.two_power_aleph0]
      _ ≤ #LongLexicographicRay := Cardinal.mk_le_of_injective hinj

/-- `LongLexicographicRay` is first countable. -/
theorem longLexicographicRay_firstCountableTopology :
    FirstCountableTopology LongLexicographicRay := by
  let : TopologicalSpace LongLexicographicBlock :=
    inferInstanceAs (TopologicalSpace (Iio (⊤ : LexicographicHilbertCube)))
  have : OrderTopology LongLexicographicBlock :=
    orderTopology_of_ordConnected (t := Iio (⊤ : LexicographicHilbertCube))
  have : FirstCountableTopology LongLexicographicBlock :=
    inferInstanceAs (FirstCountableTopology (Iio (⊤ : LexicographicHilbertCube)))
  have hleft (p : LongLexicographicRay) : (𝓝[Iio p] p).IsCountablyGenerated := by
    by_cases hemp : (Iio p).Nonempty
    · obtain ⟨⟨α, t⟩, rfl⟩ := toLex.surjective p
      obtain ⟨q₀, hq₀⟩ := hemp
      by_cases ht : t = ⊥
      · subst ht
        have hcnt : (Iio α).Countable := OmegaOne.countable_Iio α
        let topSeq (β : OmegaOne) (n : ℕ) : LongLexicographicRay :=
          let c : LexicographicHilbertCube := toLex (fun k : ℕ ↦ if k < n then 1 else 0)
          have hc : c < ⊤ := lt_of_le_of_ne le_top fun h ↦ by
            have h1 : ((ofLex c) n : ℝ) = 1 :=
              congrArg Subtype.val (congrFun (congrArg ofLex h) n)
            dsimp only [Pi.ofLex_apply, Pi.toLex_apply, lt_self_iff_false, c] at h1
            simp only [lt_self_iff_false, ↓reduceIte, Icc.coe_zero, zero_ne_one] at h1
          toLex (β, ⟨c, hc⟩)
        let T : Set LongLexicographicRay := ⋃ β ∈ Iio α, range (topSeq β)
        have hTcnt : T.Countable := hcnt.biUnion fun β _ ↦ countable_range (topSeq β)
        let p0 : LongLexicographicRay := toLex (α, (⊥ : LongLexicographicBlock))
        have hTlt : ∀ q ∈ T, q < p0 := by
          intro q hq
          obtain ⟨β, hβα, n, rfl⟩ := mem_iUnion₂.mp hq
          exact Prod.Lex.toLex_lt_toLex.mpr (Or.inl hβα)
        have hTcof : ∀ q < p0, ∃ r ∈ T, q < r := by
          intro q hq
          obtain ⟨⟨β, s⟩, rfl⟩ := toLex.surjective q
          have hβα : β < α := by
            rcases Prod.Lex.toLex_lt_toLex.mp hq with h | ⟨_, h⟩
            · exact h
            · exact (not_lt_of_ge bot_le h).elim
          have hs_ne_top : (s : LexicographicHilbertCube) ≠ ⊤ := s.property.ne
          obtain ⟨n, hn⟩ : ∃ n : ℕ, (ofLex (s : LexicographicHilbertCube)) n < 1 := by
            by_contra! hall
            apply hs_ne_top
            apply ofLex.injective
            funext k
            exact le_antisymm (unitInterval.le_one _) (hall k)
          refine ⟨topSeq β (n + 1), mem_biUnion hβα (mem_range_self (n + 1)), ?_⟩
          refine Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, ?_⟩)
          change (s : LexicographicHilbertCube) < _
          let P : ℕ → Prop := fun m ↦ (ofLex (s : LexicographicHilbertCube)) m < 1
          have hexP : ∃ m, P m := ⟨n, hn⟩
          classical
          let k := Nat.find hexP
          have hklt : (ofLex (s : LexicographicHilbertCube)) k < 1 := Nat.find_spec hexP
          have hkle : k ≤ n := Nat.find_min' hexP hn
          refine ⟨k, fun j hj ↦ ?_, ?_⟩
          · have hge : ¬ P j := Nat.find_min hexP hj
            have h1 : (ofLex (s : LexicographicHilbertCube)) j = 1 :=
              le_antisymm (unitInterval.le_one _) (not_lt.mp hge)
            have hjlt : j < n + 1 := by omega
            change (ofLex (s : LexicographicHilbertCube)) j =
              (if j < n + 1 then (1 : unitInterval) else 0)
            simp only [hjlt, ↓reduceIte]; exact h1
          · have hklt' : k < n + 1 := by omega
            change (ofLex (s : LexicographicHilbertCube)) k <
              (if k < n + 1 then (1 : unitInterval) else 0)
            simp only [hklt', ↓reduceIte]; exact hklt
        have hbas : (𝓝[<] p0).HasBasis
            (fun r : LongLexicographicRay ↦ r ∈ T) (fun r ↦ Ioo r p0) := by
          refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨r, hrT, hrU⟩ ↦ ?_⟩⟩
          · obtain ⟨q, hq, hqU⟩ := (mem_nhdsLT_iff_exists_Ioo_subset' hq₀).mp hU
            obtain ⟨r, hrT, hqr⟩ := hTcof q hq
            exact ⟨r, hrT, (Ioo_subset_Ioo_left hqr.le).trans hqU⟩
          · exact (mem_nhdsLT_iff_exists_Ioo_subset' hq₀).mpr ⟨r, hTlt r hrT, hrU⟩
        exact Filter.HasCountableBasis.isCountablyGenerated ⟨hbas, hTcnt⟩
      · let emb : LongLexicographicBlock → LongLexicographicRay := fun s ↦ toLex (α, s)
        have hstrict : StrictMono emb := fun _ _ h ↦ Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, h⟩)
        have hbot_lt : (⊥ : LongLexicographicBlock) < t := lt_of_le_of_ne bot_le (Ne.symm ht)
        obtain ⟨U, hU⟩ := exists_antitone_basis (𝓝[<] t)
        have hpick : ∀ n : ℕ, ∃ s : LongLexicographicBlock, s < t ∧ Ioo s t ⊆ U n := fun n ↦
          (mem_nhdsLT_iff_exists_Ioo_subset' hbot_lt).mp (hU.mem n)
        choose s hs_lt hs_sub using hpick
        let p0 : LongLexicographicRay := toLex (α, t)
        have hbas : (𝓝[<] p0).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ Ioo (emb (s n)) p0) := by
          refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨n, _, hnW⟩ ↦ ?_⟩⟩
          · obtain ⟨q, hq, hqW⟩ := (mem_nhdsLT_iff_exists_Ioo_subset' hq₀).mp hW
            have hmem : emb ⁻¹' Ioo q p0 ∈ 𝓝[<] t := by
              rw [mem_nhdsLT_iff_exists_Ioo_subset' hbot_lt]
              obtain ⟨⟨β, u⟩, rfl⟩ := toLex.surjective q
              rcases Prod.Lex.toLex_lt_toLex.mp hq with hβα | ⟨rfl, hut⟩
              · exact ⟨⊥, hbot_lt, fun v hv ↦
                  ⟨Prod.Lex.toLex_lt_toLex.mpr (Or.inl hβα),
                   Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, hv.2⟩)⟩⟩
              · exact ⟨u, hut, fun v hv ↦
                  ⟨Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, hv.1⟩),
                   Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, hv.2⟩)⟩⟩
            obtain ⟨n, hn⟩ := hU.mem_iff.mp hmem
            exact ⟨n, trivial, fun z hz ↦ hqW (by
              obtain ⟨⟨β, v⟩, rfl⟩ := toLex.surjective z
              have hβα : β = α := le_antisymm
                (by rcases Prod.Lex.toLex_lt_toLex.mp hz.2 with h | ⟨h, _⟩ <;> exact h.le)
                (by rcases Prod.Lex.toLex_lt_toLex.mp hz.1 with h | ⟨h, _⟩ <;> exact h.le)
              subst hβα
              have hv : v ∈ Ioo (s n) t :=
                ⟨(Prod.Lex.toLex_lt_toLex.mp hz.1).resolve_left (lt_irrefl _) |>.2,
                 (Prod.Lex.toLex_lt_toLex.mp hz.2).resolve_left (lt_irrefl _) |>.2⟩
              exact hn (hs_sub n hv))⟩
          · exact (mem_nhdsLT_iff_exists_Ioo_subset' hq₀).mpr ⟨emb (s n), hstrict (hs_lt n), hnW⟩
        exact hbas.isCountablyGenerated
    · rw [not_nonempty_iff_eq_empty.mp hemp, nhdsWithin_empty]
      exact inferInstance
  have hright (p : LongLexicographicRay) : (𝓝[Ioi p] p).IsCountablyGenerated := by
    obtain ⟨⟨α, t⟩, rfl⟩ := toLex.surjective p
    let emb : LongLexicographicBlock → LongLexicographicRay := fun s ↦ toLex (α, s)
    have hstrict : StrictMono emb := fun _ _ h ↦ Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, h⟩)
    let p0 : LongLexicographicRay := toLex (α, t)
    obtain ⟨U, hU⟩ := exists_antitone_basis (𝓝[>] t)
    have hpick : ∀ n : ℕ, ∃ s : LongLexicographicBlock, t < s ∧ Ioo t s ⊆ U n := fun n ↦
      (mem_nhdsGT_iff_exists_Ioo_subset).mp (hU.mem n)
    choose s hs_gt hs_sub using hpick
    have hbas : (𝓝[>] p0).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ Ioo p0 (emb (s n))) := by
      refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨n, _, hnW⟩ ↦ ?_⟩⟩
      · obtain ⟨q, hq, hqW⟩ := (mem_nhdsGT_iff_exists_Ioo_subset).mp hW
        have hmem : emb ⁻¹' Ioo p0 q ∈ 𝓝[>] t := by
          rw [mem_nhdsGT_iff_exists_Ioo_subset]
          obtain ⟨⟨β, u⟩, rfl⟩ := toLex.surjective q
          rcases Prod.Lex.toLex_lt_toLex.mp hq with hαβ | ⟨rfl, htu⟩
          · obtain ⟨v, htv⟩ := exists_gt t
            exact ⟨v, htv, fun w hw ↦
              ⟨Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, hw.1⟩),
               Prod.Lex.toLex_lt_toLex.mpr (Or.inl hαβ)⟩⟩
          · exact ⟨u, htu, fun w hw ↦
              ⟨Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, hw.1⟩),
               Prod.Lex.toLex_lt_toLex.mpr (Or.inr ⟨rfl, hw.2⟩)⟩⟩
        obtain ⟨n, hn⟩ := hU.mem_iff.mp hmem
        exact ⟨n, trivial, fun z hz ↦ hqW (by
          obtain ⟨⟨β, v⟩, rfl⟩ := toLex.surjective z
          have hβα : β = α := le_antisymm
            (by rcases Prod.Lex.toLex_lt_toLex.mp hz.2 with h | ⟨h, _⟩ <;> exact h.le)
            (by rcases Prod.Lex.toLex_lt_toLex.mp hz.1 with h | ⟨h, _⟩ <;> exact h.le)
          subst hβα
          have hv : v ∈ Ioo t (s n) :=
            ⟨(Prod.Lex.toLex_lt_toLex.mp hz.1).resolve_left (lt_irrefl _) |>.2,
             (Prod.Lex.toLex_lt_toLex.mp hz.2).resolve_left (lt_irrefl _) |>.2⟩
          exact hn (hs_sub n hv))⟩
      · exact (mem_nhdsGT_iff_exists_Ioo_subset).mpr ⟨emb (s n), hstrict (hs_gt n), hnW⟩
    exact hbas.isCountablyGenerated
  refine ⟨fun p ↦ ?_⟩
  have h1 := hleft p
  have h2 := hright p
  have hnhds : 𝓝 p = 𝓝[Iio p] p ⊔ pure p ⊔ 𝓝[Ioi p] p := by
    rw [← nhdsWithin_singleton, ← nhdsWithin_union, ← nhdsWithin_union]
    have huniv : Iio p ∪ {p} ∪ Ioi p = univ := by
      ext q; simp only [mem_union, mem_Iio, mem_singleton_iff, mem_Ioi, mem_univ, iff_true]
      rcases lt_trichotomy q p with h | rfl | h
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr rfl)
      · exact Or.inr h
    rw [huniv, nhdsWithin_univ]
  rw [hnhds]
  infer_instance

/-- `LongLexicographicRay` has no countable dispersion set. -/
theorem longLexicographicRay_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet LongLexicographicRay := by
  intro ⟨D, hDc, hDt⟩
  have hproj_cnt : ((fun p : LongLexicographicRay ↦ (ofLex p).1) '' D).Countable := hDc.image _
  have hunc : ¬(univ : Set OmegaOne).Countable := by
    rw [countable_univ_iff]
    exact not_countable_iff.mpr inferInstance
  have hex : ∃ α : OmegaOne, α ∉ (fun p : LongLexicographicRay ↦ (ofLex p).1) '' D := by
    by_contra! hall
    exact hunc (hproj_cnt.mono fun α _ ↦ hall α)
  obtain ⟨α, hα⟩ := hex
  let S : Set LongLexicographicRay := Ioo (LongLexicographicRay.ofOmegaOne α)
    (LongLexicographicRay.ofOmegaOne (Order.succ α))
  have hSsub : S ⊆ Dᶜ := fun p hp hpD ↦
    hα ⟨p, hpD, LongLexicographicRay.fst_eq_of_mem_Ioo hp⟩
  have hSconn : IsPreconnected S := isPreconnected_Ioo
  have hSsub_sing : S.Subsingleton := hDt S hSsub hSconn
  have hlt : LongLexicographicRay.ofOmegaOne α <
      LongLexicographicRay.ofOmegaOne (Order.succ α) :=
    LongLexicographicRay.strictMono_ofOmegaOne (Order.lt_succ α)
  obtain ⟨p₁, hp₁l, hp₁r⟩ := exists_between hlt
  obtain ⟨p₂, hp₂l, hp₂r⟩ := exists_between hp₁r
  have heq : p₁ = p₂ := hSsub_sing ⟨hp₁l, hp₁r⟩ ⟨hp₁l.trans hp₂l, hp₂r⟩
  exact hp₂l.ne heq

end LongLexicographicRayClosures

/-! ### 5. `BaloghSpaces` -/

section BaloghClosures

/-- Any space with an uncountable family of pairwise disjoint nonempty open sets fails CCC. -/
private theorem not_ccc_of_uncountable_disjoint {X ι : Type*} [TopologicalSpace X]
    (U : ι → Set X) (hUnc : ¬(univ : Set ι).Countable)
    (hUo : ∀ i, IsOpen (U i)) (hUne : ∀ i, (U i).Nonempty)
    (hUdisj : Pairwise fun i j ↦ Disjoint (U i) (U j)) :
    ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hCCC
  have hinj : Function.Injective U := fun i j h ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := hUne i
    exact Set.disjoint_left.mp (hUdisj hne) hx (h ▸ hx)
  have hrcnt : (range U).Countable := by
    refine hCCC (range U) ?_ ?_
    · rintro _ ⟨i, rfl⟩; exact ⟨hUo i, hUne i⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
      exact hUdisj fun h ↦ hne (congrArg U h)
  exact hUnc ((hrcnt.preimage hinj).mono fun _ _ ↦ mem_range_self _)

/-- Helper: any space containing a nonempty open Baire subspace is of second category. -/
private theorem not_isMeagre_univ_of_open_baire {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [Nonempty Y] [BaireSpace Y] {f : Y → X} (hf : IsOpenEmbedding f) :
    ¬IsMeagre (univ : Set X) := by
  intro hM
  rw [isMeagre_iff_countable_union_isNowhereDense] at hM
  obtain ⟨S, hSnd, hSc, hcov⟩ := hM
  have hnd : ∀ s ∈ S, IsNowhereDense (f ⁻¹' s) := by
    intro s hsS
    rw [IsNowhereDense]
    refine eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_
    obtain ⟨U, hUsub, hUo, hyU⟩ := mem_interior.mp hy
    have hfo : IsOpen (f '' U) := hf.isOpenMap U hUo
    have hfsub : f '' U ⊆ closure s := by
      rintro _ ⟨z, hzU, rfl⟩
      exact closure_mono (image_preimage_subset f s)
        (image_closure_subset_closure_image hf.continuous ⟨z, hUsub hzU, rfl⟩)
    have hmem : f y ∈ interior (closure s) := interior_maximal hfsub hfo ⟨y, hyU, rfl⟩
    have hemp := hSnd s hsS
    rw [IsNowhereDense] at hemp
    rw [hemp] at hmem
    exact hmem
  have hmeagreY : IsMeagre (univ : Set Y) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun s ↦ f ⁻¹' s) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨s, hsS, rfl⟩; exact hnd s hsS
    · intro y _
      obtain ⟨s, hsS, hys⟩ := mem_sUnion.mp (hcov (mem_univ (f y)))
      exact mem_sUnion.mpr ⟨f ⁻¹' s, ⟨s, hsS, rfl⟩, hys⟩
  have hres : (∅ : Set Y) ∈ residual Y := by simpa only [IsMeagre, compl_univ] using hmeagreY
  exact (dense_of_mem_residual hres).nonempty.ne_empty rfl

/-- `Balogh.Space` has cardinality continuum. -/
theorem baloghDowker_cardinal_eq : #Balogh.Space = 𝔠 := by
  let e : Balogh.Space ≃ Set ℕ × ℕ :=
    { toFun := fun x ↦ (x.index, x.height)
      invFun := fun p ↦ ⟨p.1, p.2⟩
      left_inv := fun ⟨_, _⟩ ↦ rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.mk_set_nat, Cardinal.mk_nat]
  simp only [Cardinal.lift_id]
  exact Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
    (Cardinal.aleph0_ne_zero)

/-- `Balogh.Space` fails the countable chain condition: layer `0` has `𝔠`-many isolated points. -/
theorem baloghDowker_not_ccc :
    ¬(∀ S : Set (Set Balogh.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  have hunc : ¬(univ : Set (Set ℕ)).Countable := by
    rw [countable_univ_iff]
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set_nat]
      exact Cardinal.aleph0_lt_continuum)
  refine not_ccc_of_uncountable_disjoint (fun a : Set ℕ ↦ ({⟨a, 0⟩} : Set Balogh.Space)) hunc
    (fun a ↦ ?_) (fun a ↦ ⟨⟨a, 0⟩, rfl⟩) (fun a b hab ↦ ?_)
  · intro c n h
    exact (Nat.succ_ne_zero n (congrArg Balogh.Layers.height h)).elim
  · exact Set.disjoint_singleton.mpr fun h ↦ hab (congrArg Balogh.Layers.index h)

/-- `Balogh.Arcs` has cardinality continuum. -/
theorem baloghArcs_cardinal_eq : #Balogh.Arcs = 𝔠 := by
  apply le_antisymm
  · change #(Balogh.Space ⊕ (CompleteArcSpace.Edge Balogh.Space × CompleteArcSpace.OpenI)) ≤ 𝔠
    have hEdge : #(CompleteArcSpace.Edge Balogh.Space) ≤ 𝔠 := by
      calc #(CompleteArcSpace.Edge Balogh.Space)
          ≤ #(Balogh.Space × Balogh.Space) := Cardinal.mk_subtype_le _
        _ = 𝔠 * 𝔠 := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, baloghDowker_cardinal_eq,
            id_eq, Cardinal.continuum_mul_self]
        _ = 𝔠 := Cardinal.continuum_mul_self
    have hOpenI : #CompleteArcSpace.OpenI ≤ 𝔠 :=
      (Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real
    rw [Cardinal.mk_sum, Cardinal.mk_prod]
    simp only [Cardinal.lift_id, baloghDowker_cardinal_eq]
    calc 𝔠 + #(CompleteArcSpace.Edge Balogh.Space) * #CompleteArcSpace.OpenI
        ≤ 𝔠 + 𝔠 * 𝔠 := add_le_add le_rfl (mul_le_mul' hEdge hOpenI)
      _ = 𝔠 + 𝔠 := by rw [Cardinal.continuum_mul_self]
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_le_continuum
  · rw [← baloghDowker_cardinal_eq]
    exact Cardinal.mk_le_of_injective CompleteArcSpace.vertex_injective

/-- `Balogh.Arcs` fails the countable chain condition: there are `𝔠`-many pairwise disjoint
open edges. -/
theorem baloghArcs_not_ccc :
    ¬(∀ S : Set (Set Balogh.Arcs), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  let x₀ : Balogh.Space := ⟨∅, 0⟩
  let eOf (a : {s : Set ℕ // s ≠ ∅}) : CompleteArcSpace.Edge Balogh.Space :=
    ⟨(x₀, ⟨a.val, 0⟩), fun h ↦ a.property (congrArg Balogh.Layers.index h).symm⟩
  have hunc : ¬(univ : Set {s : Set ℕ // s ≠ ∅}).Countable := by
    intro hc
    have h1 : (univ : Set (Set ℕ)).Countable := by
      have hsub : (univ : Set (Set ℕ)) ⊆
          insert ∅ (Subtype.val '' (univ : Set {s : Set ℕ // s ≠ ∅})) := by
        intro s _; by_cases hs : s = ∅
        · exact Or.inl hs
        · exact Or.inr ⟨⟨s, hs⟩, trivial, rfl⟩
      exact ((hc.image Subtype.val).insert ∅).mono hsub
    rw [countable_univ_iff] at h1
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set_nat]
      exact Cardinal.aleph0_lt_continuum) h1
  let mid : CompleteArcSpace.OpenI := ⟨1 / 2, by norm_num, by norm_num⟩
  refine not_ccc_of_uncountable_disjoint
    (fun a : {s : Set ℕ // s ≠ ∅} ↦ range (CompleteArcSpace.edgePt (eOf a))) hunc
    (fun a ↦ (CompleteArcSpace.isOpenEmbedding_edgePt (eOf a)).isOpen_range)
    (fun a ↦ ⟨CompleteArcSpace.edgePt (eOf a) mid, mem_range_self mid⟩)
    (fun a b hab ↦ ?_)
  refine Set.disjoint_left.mpr ?_
  rintro _ ⟨t₁, rfl⟩ ⟨t₂, heq⟩
  have h1 := (CompleteArcSpace.edgePt_eq_iff.mp heq).1
  have h2 := congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2.index) h1
  exact hab (Subtype.ext h2.symm)

/-- `Balogh.Arcs` is of second category: each open edge is homeomorphic to `(0, 1)`. -/
theorem baloghArcs_not_isMeagre_univ : ¬IsMeagre (univ : Set Balogh.Arcs) := by
  let e : CompleteArcSpace.Edge Balogh.Space :=
    ⟨(⟨∅, 0⟩, ⟨univ, 0⟩), fun h ↦ Set.empty_ne_univ (congrArg Balogh.Layers.index h)⟩
  have _ : Nonempty CompleteArcSpace.OpenI := ⟨⟨1 / 2, by norm_num, by norm_num⟩⟩
  have _ : BaireSpace CompleteArcSpace.OpenI := isOpen_Ioo.baireSpace
  exact not_isMeagre_univ_of_open_baire (CompleteArcSpace.isOpenEmbedding_edgePt e)

/-- `Balogh.Arcs` has no countable dispersion set. -/
theorem baloghArcs_not_hasCountableDispersionSet : ¬HasCountableDispersionSet Balogh.Arcs := by
  intro ⟨D, hDc, hDt⟩
  let x₀ : Balogh.Space := ⟨∅, 0⟩
  let eOf (a : {s : Set ℕ // s ≠ ∅}) : CompleteArcSpace.Edge Balogh.Space :=
    ⟨(x₀, ⟨a.val, 0⟩), fun h ↦ a.property (congrArg Balogh.Layers.index h).symm⟩
  have hunc : ¬(univ : Set {s : Set ℕ // s ≠ ∅}).Countable := by
    intro hc
    have h1 : (univ : Set (Set ℕ)).Countable := by
      have hsub : (univ : Set (Set ℕ)) ⊆
          insert ∅ (Subtype.val '' (univ : Set {s : Set ℕ // s ≠ ∅})) := by
        intro s _; by_cases hs : s = ∅
        · exact Or.inl hs
        · exact Or.inr ⟨⟨s, hs⟩, trivial, rfl⟩
      exact ((hc.image Subtype.val).insert ∅).mono hsub
    rw [countable_univ_iff] at h1
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set_nat]
      exact Cardinal.aleph0_lt_continuum) h1
  let hit (z : Balogh.Arcs) : Option {s : Set ℕ // s ≠ ∅} :=
    match z with
    | Sum.inl _ => none
    | Sum.inr (e, _) =>
      if h : e.val.2.index ≠ ∅ then some ⟨e.val.2.index, h⟩ else none
  have hex : ∃ a : {s : Set ℕ // s ≠ ∅}, Disjoint (range (CompleteArcSpace.edgePt (eOf a))) D := by
    by_contra! hall
    have hsub : (univ : Set {s : Set ℕ // s ≠ ∅}) ⊆
        {a | some a ∈ hit '' D} := by
      intro a _
      obtain ⟨z, ⟨t, rfl⟩, hzD⟩ := Set.not_disjoint_iff.mp (hall a)
      exact ⟨CompleteArcSpace.edgePt (eOf a) t, hzD,
        by simp [hit, CompleteArcSpace.edgePt, eOf, a.property]⟩
    have hcnt : {a : {s : Set ℕ // s ≠ ∅} | some a ∈ hit '' D}.Countable :=
      (hDc.image hit).preimage (Option.some_injective _)
    exact hunc (hcnt.mono hsub)
  obtain ⟨a, haDisj⟩ := hex
  have hconn : IsPreconnected (range (CompleteArcSpace.edgePt (eOf a))) := by
    rw [← image_univ]
    have hpre : IsPreconnected (univ : Set CompleteArcSpace.OpenI) := by
      have : ConnectedSpace CompleteArcSpace.OpenI := Subtype.connectedSpace
        ⟨⟨1 / 2, by norm_num, by norm_num⟩, isPreconnected_Ioo⟩
      exact isPreconnected_univ
    exact hpre.image _ (CompleteArcSpace.isOpenEmbedding_edgePt (eOf a)).continuous.continuousOn
  have hsub := hDt _ (Set.disjoint_left.mp haDisj) hconn
  let t₁ : CompleteArcSpace.OpenI := ⟨1 / 3, by norm_num, by norm_num⟩
  let t₂ : CompleteArcSpace.OpenI := ⟨2 / 3, by norm_num, by norm_num⟩
  have heq := hsub (mem_range_self t₁) (mem_range_self t₂)
  have hval := congrArg Subtype.val (CompleteArcSpace.edgePt_injective (eOf a) heq)
  norm_num [t₁, t₂] at hval

/-- `Balogh.Arcs` is not first countable: diagonalize over countably many incident edges at an
isolated vertex. -/
theorem baloghArcs_not_firstCountableTopology : ¬FirstCountableTopology Balogh.Arcs := by
  intro hFC
  let x₀ : Balogh.Space := ⟨∅, 0⟩
  have hx₀_open : IsOpen ({x₀} : Set Balogh.Space) := by
    intro c n h; exact (Nat.succ_ne_zero n (congrArg Balogh.Layers.height h)).elim
  obtain ⟨U, hU⟩ := exists_antitone_basis (𝓝 (CompleteArcSpace.vertex x₀))
  let y (n : ℕ) : Balogh.Space := ⟨{n}, 0⟩
  have hne (n : ℕ) : x₀ ≠ y n := fun h ↦ by
    have h1 : (∅ : Set ℕ) = {n} := congrArg Balogh.Layers.index h
    exact Set.notMem_empty n (h1.symm ▸ mem_singleton n)
  have hε : ∀ n : ℕ, ∃ ε : ℝ, 0 < ε ∧ ε < 1 ∧
      ∀ t : CompleteArcSpace.OpenI, t.val < ε →
        CompleteArcSpace.edgePt ⟨(x₀, y n), hne n⟩ t ∈ U n := by
    intro n
    obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp (hU.mem n)
    obtain ⟨ε, hεpos, hε⟩ := (hVo.2.2.1 x₀ hxV (y n) (hne n)).1
    refine ⟨min ε (1 / 2), lt_min hεpos (by norm_num),
      lt_of_le_of_lt (min_le_right _ _) (by norm_num),
      fun t ht ↦ hVU (hε t (lt_of_lt_of_le ht (min_le_left _ _)))⟩
  choose ε hεpos hεlt hεin using hε
  let bad : Set Balogh.Arcs :=
    {z | ∃ n : ℕ, z = CompleteArcSpace.edgePt ⟨(x₀, y n), hne n⟩
      ⟨ε n / 2, by linarith [hεpos n], by linarith [hεlt n]⟩}
  let W : Set Balogh.Arcs := badᶜ
  have hWo : IsOpen W := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · have : CompleteArcSpace.vertex ⁻¹' W = univ := by
        ext v; simp only [mem_preimage, mem_univ, iff_true, W, bad, mem_compl_iff]
        rintro ⟨n, h⟩; exact CompleteArcSpace.vertex_ne_edgePt _ _ _ h
      rw [this]; exact isOpen_univ
    · intro e
      by_cases hex : ∃ n : ℕ, e = ⟨(x₀, y n), hne n⟩
      · obtain ⟨n, rfl⟩ := hex
        let t0 : CompleteArcSpace.OpenI := ⟨ε n / 2, by linarith [hεpos n], by linarith [hεlt n]⟩
        have hpre : CompleteArcSpace.edgePt ⟨(x₀, y n), hne n⟩ ⁻¹' W = {t0}ᶜ := by
          ext t; simp only [mem_preimage, W, bad, mem_compl_iff, mem_singleton_iff]
          constructor
          · intro h ht; apply h; exact ⟨n, congrArg _ ht⟩
          · rintro h ⟨m, hm⟩
            have h1 := CompleteArcSpace.edgePt_eq_iff.mp hm
            have hnm : n = m := by
              have h2 : ({n} : Set ℕ) = {m} :=
                congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2.index) h1.1
              exact mem_singleton_iff.mp (h2 ▸ mem_singleton n)
            subst hnm
            exact h h1.2
        rw [hpre]; exact isClosed_singleton.isOpen_compl
      · have hpre : CompleteArcSpace.edgePt e ⁻¹' W = univ := by
          ext t; simp only [mem_preimage, mem_univ, iff_true, W, bad, mem_compl_iff]
          rintro ⟨n, hn⟩; exact hex ⟨n, (CompleteArcSpace.edgePt_eq_iff.mp hn).1⟩
        rw [hpre]; exact isOpen_univ
    · intro v _ w hvw
      constructor
      · by_cases hv : v = x₀
        · subst hv
          by_cases hw : ∃ n : ℕ, w = y n
          · obtain ⟨n, rfl⟩ := hw
            refine ⟨ε n / 2, by linarith [hεpos n], fun t ht ⟨m, hm⟩ ↦ ?_⟩
            have h1 := CompleteArcSpace.edgePt_eq_iff.mp hm
            have hnm : n = m := by
              have h2 : ({n} : Set ℕ) = {m} :=
                congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2.index) h1.1
              exact mem_singleton_iff.mp (h2 ▸ mem_singleton n)
            subst hnm
            have htval := congrArg Subtype.val h1.2
            dsimp only at htval; linarith
          · refine ⟨1, one_pos, fun t _ ⟨m, hm⟩ ↦ hw ⟨m, ?_⟩⟩
            exact congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2)
              (CompleteArcSpace.edgePt_eq_iff.mp hm).1
        · refine ⟨1, one_pos, fun t _ ⟨m, hm⟩ ↦ hv ?_⟩
          exact congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.1)
            (CompleteArcSpace.edgePt_eq_iff.mp hm).1
      · by_cases hw : w = x₀
        · subst hw
          by_cases hv : ∃ n : ℕ, v = y n
          · obtain ⟨n, rfl⟩ := hv
            refine ⟨1 - ε n / 2, by linarith [hεlt n], fun t ht ⟨m, hm⟩ ↦ ?_⟩
            have h1 := CompleteArcSpace.edgePt_eq_iff.mp hm
            have hnm : n = m := by
              have h2 : ({n} : Set ℕ) = {m} :=
                congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2.index) h1.1
              exact mem_singleton_iff.mp (h2 ▸ mem_singleton n)
            subst hnm
            have htval := congrArg Subtype.val h1.2
            dsimp only at htval; linarith
          · refine ⟨1, one_pos, fun t _ ⟨m, hm⟩ ↦ hv ⟨m, ?_⟩⟩
            exact congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2)
              (CompleteArcSpace.edgePt_eq_iff.mp hm).1
        · refine ⟨1, one_pos, fun t _ ⟨m, hm⟩ ↦ hw ?_⟩
          exact congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.1)
            (CompleteArcSpace.edgePt_eq_iff.mp hm).1
    · intro v _
      by_cases hv : v = x₀
      · subst hv
        refine ⟨{x₀}, hx₀_open, rfl, fun u hu ↦ by
          rintro ⟨n, hn⟩; exact CompleteArcSpace.vertex_ne_edgePt _ _ _ hn,
          fun u hu w hw huw _ ↦
            (huw ((mem_singleton_iff.mp hu).trans (mem_singleton_iff.mp hw).symm)).elim⟩
      · refine ⟨{x₀}ᶜ, isClosed_singleton.isOpen_compl, hv, fun u _ ↦ by
          rintro ⟨n, hn⟩; exact CompleteArcSpace.vertex_ne_edgePt _ _ _ hn,
          fun u hu w _ _ _ ⟨n, hn⟩ ↦
            hu (congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.1)
            (CompleteArcSpace.edgePt_eq_iff.mp hn).1)⟩
  have hx₀W : CompleteArcSpace.vertex x₀ ∈ W := by
    rintro ⟨n, hn⟩; exact CompleteArcSpace.vertex_ne_edgePt _ _ _ hn
  obtain ⟨n, hn⟩ := hU.mem_iff.mp (hWo.mem_nhds hx₀W)
  let t0 : CompleteArcSpace.OpenI := ⟨ε n / 2, by linarith [hεpos n], by linarith [hεlt n]⟩
  have hin : CompleteArcSpace.edgePt ⟨(x₀, y n), hne n⟩ t0 ∈ U n :=
    hεin n t0 (by dsimp only [t0]; linarith [hεpos n])
  exact hn hin ⟨n, rfl⟩

/-- `Balogh.Arcs` is not weakly locally compact. -/
theorem baloghArcs_not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace Balogh.Arcs := by
  intro hWLC
  let x₀ : Balogh.Space := ⟨∅, 0⟩
  have hx₀_open : IsOpen ({x₀} : Set Balogh.Space) := by
    intro c n h; exact (Nat.succ_ne_zero n (congrArg Balogh.Layers.height h)).elim
  obtain ⟨K, hKcomp, hKnhds⟩ := hWLC.exists_compact_mem_nhds (CompleteArcSpace.vertex x₀)
  obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.mp hKnhds
  let y (n : ℕ) : Balogh.Space := ⟨{n}, 0⟩
  have hne (n : ℕ) : x₀ ≠ y n := fun h ↦ by
    have h1 : (∅ : Set ℕ) = {n} := congrArg Balogh.Layers.index h
    exact Set.notMem_empty n (h1.symm ▸ mem_singleton n)
  have hε : ∀ n : ℕ, ∃ ε : ℝ, 0 < ε ∧ ε < 1 ∧
      ∀ t : CompleteArcSpace.OpenI, t.val < ε →
        CompleteArcSpace.edgePt ⟨(x₀, y n), hne n⟩ t ∈ V := by
    intro n
    obtain ⟨ε, hεpos, hε⟩ := (hVo.2.2.1 x₀ hxV (y n) (hne n)).1
    exact ⟨min ε (1 / 2), lt_min hεpos (by norm_num),
      lt_of_le_of_lt (min_le_right _ _) (by norm_num),
      fun t ht ↦ hε t (lt_of_lt_of_le ht (min_le_left _ _))⟩
  choose ε hεpos hεlt hεin using hε
  let pt (n : ℕ) : Balogh.Arcs :=
    CompleteArcSpace.edgePt ⟨(x₀, y n), hne n⟩
      ⟨ε n / 2, by linarith [hεpos n], by linarith [hεlt n]⟩
  have hptK (n : ℕ) : pt n ∈ K := hVK (hεin n _ (by dsimp only; linarith [hεpos n]))
  -- Cover `K` by `W_base = (range pt)ᶜ` and `range (edgePt (x₀, y n))`!
  have hopen_compl : IsOpen (range pt)ᶜ := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · have : CompleteArcSpace.vertex ⁻¹' (range pt)ᶜ = univ := by
        ext v; simp only [mem_preimage, mem_univ, iff_true, mem_compl_iff]
        rintro ⟨n, hn⟩; exact CompleteArcSpace.vertex_ne_edgePt _ _ _ hn.symm
      rw [this]; exact isOpen_univ
    · intro e
      by_cases hex : ∃ n : ℕ, e = ⟨(x₀, y n), hne n⟩
      · obtain ⟨n, rfl⟩ := hex
        let t0 : CompleteArcSpace.OpenI := ⟨ε n / 2, by linarith [hεpos n], by linarith [hεlt n]⟩
        have hpre : CompleteArcSpace.edgePt ⟨(x₀, y n), hne n⟩ ⁻¹' (range pt)ᶜ = {t0}ᶜ := by
          ext t; simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
          constructor
          · intro h ht; apply h; exact ⟨n, by simp only [ne_eq, ht, pt, t0]⟩
          · rintro h ⟨m, hm⟩
            have h1 := CompleteArcSpace.edgePt_eq_iff.mp hm.symm
            have hnm : n = m := by
              have h2 : ({n} : Set ℕ) = {m} :=
                congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2.index) h1.1
              exact mem_singleton_iff.mp (h2 ▸ mem_singleton n)
            subst hnm
            exact h h1.2
        rw [hpre]; exact isClosed_singleton.isOpen_compl
      · have hpre : CompleteArcSpace.edgePt e ⁻¹' (range pt)ᶜ = univ := by
          ext t; simp only [mem_preimage, mem_univ, iff_true, mem_compl_iff]
          rintro ⟨n, hn⟩; exact hex ⟨n, (CompleteArcSpace.edgePt_eq_iff.mp hn.symm).1⟩
        rw [hpre]; exact isOpen_univ
    · intro v _ w hvw
      constructor
      · by_cases hv : v = x₀
        · subst hv
          by_cases hw : ∃ n : ℕ, w = y n
          · obtain ⟨n, rfl⟩ := hw
            refine ⟨ε n / 2, by linarith [hεpos n], fun t ht ⟨m, hm⟩ ↦ ?_⟩
            have h1 := CompleteArcSpace.edgePt_eq_iff.mp hm.symm
            have hnm : n = m := by
              have h2 : ({n} : Set ℕ) = {m} :=
                congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2.index) h1.1
              exact mem_singleton_iff.mp (h2 ▸ mem_singleton n)
            subst hnm
            have htval := congrArg Subtype.val h1.2
            dsimp only at htval; linarith
          · refine ⟨1, one_pos, fun t _ ⟨m, hm⟩ ↦ hw ⟨m, ?_⟩⟩
            exact congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2)
              (CompleteArcSpace.edgePt_eq_iff.mp hm.symm).1
        · refine ⟨1, one_pos, fun t _ ⟨m, hm⟩ ↦ hv ?_⟩
          exact congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.1)
            (CompleteArcSpace.edgePt_eq_iff.mp hm.symm).1
      · by_cases hw : w = x₀
        · subst hw
          by_cases hv : ∃ n : ℕ, v = y n
          · obtain ⟨n, rfl⟩ := hv
            refine ⟨1 - ε n / 2, by linarith [hεlt n], fun t ht ⟨m, hm⟩ ↦ ?_⟩
            have h1 := CompleteArcSpace.edgePt_eq_iff.mp hm.symm
            have hnm : n = m := by
              have h2 : ({n} : Set ℕ) = {m} :=
                congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2.index) h1.1
              exact mem_singleton_iff.mp (h2 ▸ mem_singleton n)
            subst hnm
            have htval := congrArg Subtype.val h1.2
            dsimp only at htval; linarith
          · refine ⟨1, one_pos, fun t _ ⟨m, hm⟩ ↦ hv ⟨m, ?_⟩⟩
            exact congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2)
              (CompleteArcSpace.edgePt_eq_iff.mp hm.symm).1
        · refine ⟨1, one_pos, fun t _ ⟨m, hm⟩ ↦ hw ?_⟩
          exact congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.1)
            (CompleteArcSpace.edgePt_eq_iff.mp hm.symm).1
    · intro v _
      by_cases hv : v = x₀
      · subst hv
        refine ⟨{x₀}, hx₀_open, rfl, fun u hu ⟨n, hn⟩ ↦
          CompleteArcSpace.vertex_ne_edgePt _ _ _ hn.symm,
          fun u hu w hw huw _ ↦
            (huw ((mem_singleton_iff.mp hu).trans (mem_singleton_iff.mp hw).symm)).elim⟩
      · refine ⟨{x₀}ᶜ, isClosed_singleton.isOpen_compl, hv, fun u _ ⟨n, hn⟩ ↦
          CompleteArcSpace.vertex_ne_edgePt _ _ _ hn.symm,
          fun u hu _ _ _ _ ⟨n, hn⟩ ↦
            hu (congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.1)
            (CompleteArcSpace.edgePt_eq_iff.mp hn.symm).1)⟩
  let cov : Option ℕ → Set Balogh.Arcs
    | none => (range pt)ᶜ
    | some n => range (CompleteArcSpace.edgePt ⟨(x₀, y n), hne n⟩)
  have hcov_o : ∀ i, IsOpen (cov i) := by
    rintro (_ | n)
    · exact hopen_compl
    · exact (CompleteArcSpace.isOpenEmbedding_edgePt _).isOpen_range
  have hKcov : K ⊆ ⋃ i, cov i := by
    intro z _
    by_cases hz : z ∈ range pt
    · obtain ⟨n, rfl⟩ := hz
      exact mem_iUnion.mpr ⟨some n, mem_range_self _⟩
    · exact mem_iUnion.mpr ⟨none, hz⟩
  obtain ⟨s, hs⟩ := hKcomp.elim_finite_subcover cov hcov_o hKcov
  let sN : Finset ℕ := s.filterMap id (fun _ _ _ ha hb ↦ ha.trans hb.symm)
  let M : ℕ := sN.sup id + 1
  have hM_not : some M ∉ s := fun hMs ↦ by
    have hmem : M ∈ sN := by simp only [sN, Finset.mem_filterMap]; exact ⟨some M, hMs, rfl⟩
    have : M ≤ sN.sup id := Finset.le_sup (f := id) hmem
    omega
  obtain ⟨i, his, hiM⟩ := mem_iUnion₂.mp (hs (hptK M))
  rcases i with _ | n
  · exact hiM (mem_range_self M)
  · obtain ⟨t, ht⟩ := hiM
    have h1 := (CompleteArcSpace.edgePt_eq_iff.mp ht).1
    have h2 : ({n} : Set ℕ) = {M} :=
      congrArg (fun e : CompleteArcSpace.Edge Balogh.Space ↦ e.val.2.index) h1
    have hnm : n = M := mem_singleton_iff.mp (h2 ▸ mem_singleton n)
    exact hM_not (hnm ▸ his)

/-- `Balogh.Bernstein` has cardinality continuum. -/
theorem baloghBernstein_cardinal_eq : #Balogh.Bernstein = 𝔠 := by
  apply le_antisymm
  · change #(Balogh.Space ⊕ (CompleteBernsteinSpace.Edge Balogh.Space ×
        CompleteBernsteinSpace.OpenB)) ≤ 𝔠
    have hEdge : #(CompleteBernsteinSpace.Edge Balogh.Space) ≤ 𝔠 := by
      calc #(CompleteBernsteinSpace.Edge Balogh.Space)
          ≤ #(Balogh.Space × Balogh.Space) := Cardinal.mk_subtype_le _
        _ = 𝔠 * 𝔠 := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, baloghDowker_cardinal_eq,
            id_eq, Cardinal.continuum_mul_self]
        _ = 𝔠 := Cardinal.continuum_mul_self
    have hOB : #CompleteBernsteinSpace.OpenB ≤ 𝔠 := by
      calc #CompleteBernsteinSpace.OpenB
          ≤ #BernsteinPlane.carrier := Cardinal.mk_subtype_le _
        _ ≤ #(ℝ × ℝ) := Cardinal.mk_subtype_le _
        _ = 𝔠 * 𝔠 := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_real, id_eq,
            Cardinal.continuum_mul_self]
        _ = 𝔠 := Cardinal.continuum_mul_self
    rw [Cardinal.mk_sum, Cardinal.mk_prod]
    simp only [Cardinal.lift_id, baloghDowker_cardinal_eq]
    calc 𝔠 + #(CompleteBernsteinSpace.Edge Balogh.Space) * #CompleteBernsteinSpace.OpenB
        ≤ 𝔠 + 𝔠 * 𝔠 := add_le_add le_rfl (mul_le_mul' hEdge hOB)
      _ = 𝔠 + 𝔠 := by rw [Cardinal.continuum_mul_self]
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_le_continuum
  · rw [← baloghDowker_cardinal_eq]
    exact Cardinal.mk_le_of_injective CompleteBernsteinSpace.vertex_injective

/-- `Balogh.Bernstein` fails the countable chain condition. -/
theorem baloghBernstein_not_ccc :
    ¬(∀ S : Set (Set Balogh.Bernstein), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  let x₀ : Balogh.Space := ⟨∅, 0⟩
  let eOf (a : {s : Set ℕ // s ≠ ∅}) : CompleteBernsteinSpace.Edge Balogh.Space :=
    ⟨(x₀, ⟨a.val, 0⟩), fun h ↦ a.property (congrArg Balogh.Layers.index h).symm⟩
  have hunc : ¬(univ : Set {s : Set ℕ // s ≠ ∅}).Countable := by
    intro hc
    have h1 : (univ : Set (Set ℕ)).Countable := by
      have hsub : (univ : Set (Set ℕ)) ⊆
          insert ∅ (Subtype.val '' (univ : Set {s : Set ℕ // s ≠ ∅})) := by
        intro s _; by_cases hs : s = ∅
        · exact Or.inl hs
        · exact Or.inr ⟨⟨s, hs⟩, trivial, rfl⟩
      exact ((hc.image Subtype.val).insert ∅).mono hsub
    rw [countable_univ_iff] at h1
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set_nat]
      exact Cardinal.aleph0_lt_continuum) h1
  let w0 : CompleteBernsteinSpace.Bernstein :=
    ⟨(BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.2⟩
  have hw0_fst : w0.val.1 = 2 :=
    (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.1
  let w : CompleteBernsteinSpace.OpenB :=
    ⟨w0, fun h ↦ by
        have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
        rw [hw0_fst, CompleteBernsteinSpace.p₀_fst] at h1; norm_num at h1,
      fun h ↦ by
        have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
        rw [hw0_fst, CompleteBernsteinSpace.p₁_fst] at h1; norm_num at h1⟩
  refine not_ccc_of_uncountable_disjoint
    (fun a : {s : Set ℕ // s ≠ ∅} ↦ range (CompleteBernsteinSpace.edgePt (eOf a))) hunc
    (fun a ↦ (CompleteBernsteinSpace.isOpenEmbedding_edgePt (eOf a)).isOpen_range)
    (fun a ↦ ⟨CompleteBernsteinSpace.edgePt (eOf a) w, mem_range_self w⟩)
    (fun a b hab ↦ ?_)
  refine Set.disjoint_left.mpr ?_
  rintro _ ⟨t₁, rfl⟩ ⟨t₂, heq⟩
  have h1 := (CompleteBernsteinSpace.edgePt_eq_iff.mp heq).1
  have h2 := congrArg (fun e : CompleteBernsteinSpace.Edge Balogh.Space ↦ e.val.2.index) h1
  exact hab (Subtype.ext h2.symm)

/-- `Balogh.Bernstein` has no countable dispersion set. -/
theorem baloghBernstein_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet Balogh.Bernstein := by
  intro ⟨D, hDc, hDt⟩
  let x₀ : Balogh.Space := ⟨∅, 0⟩
  let eOf (a : {s : Set ℕ // s ≠ ∅}) : CompleteBernsteinSpace.Edge Balogh.Space :=
    ⟨(x₀, ⟨a.val, 0⟩), fun h ↦ a.property (congrArg Balogh.Layers.index h).symm⟩
  have hunc : ¬(univ : Set {s : Set ℕ // s ≠ ∅}).Countable := by
    intro hc
    have h1 : (univ : Set (Set ℕ)).Countable := by
      have hsub : (univ : Set (Set ℕ)) ⊆
          insert ∅ (Subtype.val '' (univ : Set {s : Set ℕ // s ≠ ∅})) := by
        intro s _; by_cases hs : s = ∅
        · exact Or.inl hs
        · exact Or.inr ⟨⟨s, hs⟩, trivial, rfl⟩
      exact ((hc.image Subtype.val).insert ∅).mono hsub
    rw [countable_univ_iff] at h1
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_set_nat]
      exact Cardinal.aleph0_lt_continuum) h1
  let hit (z : Balogh.Bernstein) : Option {s : Set ℕ // s ≠ ∅} :=
    match z with
    | Sum.inl _ => none
    | Sum.inr (e, _) =>
      if h : e.val.2.index ≠ ∅ then some ⟨e.val.2.index, h⟩ else none
  have hex : ∃ a : {s : Set ℕ // s ≠ ∅},
      Disjoint (range (CompleteBernsteinSpace.edgePt (eOf a))) D := by
    by_contra! hall
    have hsub : (univ : Set {s : Set ℕ // s ≠ ∅}) ⊆ {a | some a ∈ hit '' D} := by
      intro a _
      obtain ⟨z, ⟨t, rfl⟩, hzD⟩ := Set.not_disjoint_iff.mp (hall a)
      exact ⟨CompleteBernsteinSpace.edgePt (eOf a) t, hzD,
        by simp [hit, CompleteBernsteinSpace.edgePt, eOf, a.property]⟩
    have hcnt : {a : {s : Set ℕ // s ≠ ∅} | some a ∈ hit '' D}.Countable :=
      (hDc.image hit).preimage (Option.some_injective _)
    exact hunc (hcnt.mono hsub)
  obtain ⟨a, haDisj⟩ := hex
  let w0 : CompleteBernsteinSpace.Bernstein :=
    ⟨(BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.2⟩
  have hw0_fst : w0.val.1 = 2 :=
    (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.1
  have hw0_ne0 : w0 ≠ CompleteBernsteinSpace.p₀ := fun h ↦ by
    have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
    rw [hw0_fst, CompleteBernsteinSpace.p₀_fst] at h1; norm_num at h1
  have hw0_ne1 : w0 ≠ CompleteBernsteinSpace.p₁ := fun h ↦ by
    have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
    rw [hw0_fst, CompleteBernsteinSpace.p₁_fst] at h1; norm_num at h1
  let r : ℝ := min (dist w0 CompleteBernsteinSpace.p₀) (dist w0 CompleteBernsteinSpace.p₁) / 2
  have hr_pos : 0 < r := by
    have h1 : 0 < dist w0 CompleteBernsteinSpace.p₀ := dist_pos.mpr hw0_ne0
    have h2 : 0 < dist w0 CompleteBernsteinSpace.p₁ := dist_pos.mpr hw0_ne1
    dsimp only [r]; positivity
  let S : Set Balogh.Bernstein :=
    CompleteBernsteinSpace.edgeMap (eOf a) '' Metric.ball w0 r
  have hSsub_rng : S ⊆ range (CompleteBernsteinSpace.edgePt (eOf a)) := by
    rintro _ ⟨z, hz, rfl⟩
    have hz0 : z ≠ CompleteBernsteinSpace.p₀ := fun h ↦ by
      rw [Metric.mem_ball, h] at hz
      have hle : r ≤ dist w0 CompleteBernsteinSpace.p₀ / 2 := by
        dsimp only [r]; linarith [min_le_left (dist w0 CompleteBernsteinSpace.p₀)
          (dist w0 CompleteBernsteinSpace.p₁)]
      rw [dist_comm] at hz; linarith [dist_pos.mpr hw0_ne0]
    have hz1 : z ≠ CompleteBernsteinSpace.p₁ := fun h ↦ by
      rw [Metric.mem_ball, h] at hz
      have hle : r ≤ dist w0 CompleteBernsteinSpace.p₁ / 2 := by
        dsimp only [r]; linarith [min_le_right (dist w0 CompleteBernsteinSpace.p₀)
          (dist w0 CompleteBernsteinSpace.p₁)]
      rw [dist_comm] at hz; linarith [dist_pos.mpr hw0_ne1]
    exact ⟨⟨z, hz0, hz1⟩, by simp [CompleteBernsteinSpace.edgeMap, hz0, hz1]⟩
  have hSconn : IsPreconnected S :=
    (CompleteBernsteinSpace.isPreconnected_ball w0 r).image _
      (CompleteBernsteinSpace.continuous_edgeMap (eOf a)).continuousOn
  have hSsub_sing : S.Subsingleton :=
    hDt S (hSsub_rng.trans (Set.disjoint_left.mp haDisj)) hSconn
  have hopen_ball : IsOpen (Metric.ball w0.val r \ {w0.val}) :=
    Metric.isOpen_ball.sdiff isClosed_singleton
  have hne_ball : (Metric.ball w0.val r \ {w0.val}).Nonempty := by
    refine ⟨(w0.val.1 + r / 2, w0.val.2), ?_, ?_⟩
    · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [add_sub_cancel_left, sub_self, abs_zero]
      rw [max_eq_left (abs_nonneg _), abs_of_pos (by positivity)]
      linarith
    · intro h; have h1 := congrArg Prod.fst h; dsimp only at h1; linarith
  obtain ⟨q, hqball, hqcar⟩ :=
    BernsteinPlane.dense_carrier.inter_open_nonempty _ hopen_ball hne_ball
  let w1 : CompleteBernsteinSpace.Bernstein := ⟨q, hqcar⟩
  have hw1_mem : w1 ∈ Metric.ball w0 r := hqball.1
  have hw1_ne : w1 ≠ w0 := fun h ↦ hqball.2 (congrArg Subtype.val h)
  have heq : CompleteBernsteinSpace.edgeMap (eOf a) w0 =
      CompleteBernsteinSpace.edgeMap (eOf a) w1 :=
    hSsub_sing ⟨w0, Metric.mem_ball_self hr_pos, rfl⟩ ⟨w1, hw1_mem, rfl⟩
  have hw1_ne0 : w1 ≠ CompleteBernsteinSpace.p₀ := fun h ↦ by
    rw [Metric.mem_ball, h] at hw1_mem
    have hle : r ≤ dist w0 CompleteBernsteinSpace.p₀ / 2 := by
      dsimp only [r]; linarith [min_le_left (dist w0 CompleteBernsteinSpace.p₀)
        (dist w0 CompleteBernsteinSpace.p₁)]
    rw [dist_comm] at hw1_mem; linarith [dist_pos.mpr hw0_ne0]
  have hw1_ne1 : w1 ≠ CompleteBernsteinSpace.p₁ := fun h ↦ by
    rw [Metric.mem_ball, h] at hw1_mem
    have hle : r ≤ dist w0 CompleteBernsteinSpace.p₁ / 2 := by
      dsimp only [r]; linarith [min_le_right (dist w0 CompleteBernsteinSpace.p₀)
        (dist w0 CompleteBernsteinSpace.p₁)]
    rw [dist_comm] at hw1_mem; linarith [dist_pos.mpr hw0_ne1]
  simp only [CompleteBernsteinSpace.edgeMap, hw0_ne0, hw0_ne1, hw1_ne0, hw1_ne1,
    ↓reduceDIte] at heq
  exact hw1_ne (congrArg Subtype.val (CompleteBernsteinSpace.edgePt_injective (eOf a) heq).symm)

/-- `Balogh.Bernstein` is not sequentially discrete. -/
theorem baloghBernstein_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace Balogh.Bernstein := by
  intro hSD
  let e : CompleteBernsteinSpace.Edge Balogh.Space :=
    ⟨(⟨∅, 0⟩, ⟨univ, 0⟩), fun h ↦ Set.empty_ne_univ (congrArg Balogh.Layers.index h)⟩
  let w0 : CompleteBernsteinSpace.Bernstein :=
    ⟨(BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.2⟩
  have hw0_fst : w0.val.1 = 2 :=
    (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.1
  have hw0_ne0 : w0 ≠ CompleteBernsteinSpace.p₀ := fun h ↦ by
    have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
    rw [hw0_fst, CompleteBernsteinSpace.p₀_fst] at h1; norm_num at h1
  have hw0_ne1 : w0 ≠ CompleteBernsteinSpace.p₁ := fun h ↦ by
    have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
    rw [hw0_fst, CompleteBernsteinSpace.p₁_fst] at h1; norm_num at h1
  let r : ℝ := min (dist w0 CompleteBernsteinSpace.p₀) (dist w0 CompleteBernsteinSpace.p₁) / 2
  have hr_pos : 0 < r := by
    have h1 : 0 < dist w0 CompleteBernsteinSpace.p₀ := dist_pos.mpr hw0_ne0
    have h2 : 0 < dist w0 CompleteBernsteinSpace.p₁ := dist_pos.mpr hw0_ne1
    dsimp only [r]; positivity
  have hpick : ∀ n : ℕ, ∃ z : CompleteBernsteinSpace.Bernstein,
      dist z w0 < r / ((n : ℝ) + 1) ∧ z ≠ w0 := by
    intro n
    have hrn : 0 < r / ((n : ℝ) + 1) := by positivity
    have hopen : IsOpen (Metric.ball w0.val (r / ((n : ℝ) + 1)) \ {w0.val}) :=
      Metric.isOpen_ball.sdiff isClosed_singleton
    have hne : (Metric.ball w0.val (r / ((n : ℝ) + 1)) \ {w0.val}).Nonempty := by
      refine ⟨(w0.val.1 + r / (2 * ((n : ℝ) + 1)), w0.val.2), ?_, ?_⟩
      · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp only [add_sub_cancel_left, sub_self, abs_zero]
        rw [max_eq_left (abs_nonneg _), abs_of_pos (by positivity)]
        have : r / (2 * ((n : ℝ) + 1)) = (r / ((n : ℝ) + 1)) / 2 := by field_simp
        linarith
      · intro h; have h1 := congrArg Prod.fst h; dsimp only at h1
        have hpos : 0 < r / (2 * ((n : ℝ) + 1)) := by positivity
        linarith
    obtain ⟨q, hqball, hqcar⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty _ hopen hne
    exact ⟨⟨q, hqcar⟩, hqball.1, fun h ↦ hqball.2 (congrArg Subtype.val h)⟩
  choose seq hseq_dist hseq_ne using hpick
  have hlim_seq : Tendsto seq atTop (𝓝 w0) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (r / ε)
    refine ⟨N, fun n hn ↦ ?_⟩
    have h1 : r / ((n : ℝ) + 1) < ε := by
      rw [div_lt_iff₀ (by positivity)]
      have h2 : r / ε < (n : ℝ) + 1 := lt_of_lt_of_le hN (by
        have : (N : ℝ) ≤ n := Nat.cast_le.mpr hn; linarith)
      rw [div_lt_iff₀ hε] at h2
      linarith
    exact (hseq_dist n).trans h1
  let u : ℕ → Balogh.Bernstein := fun n ↦ CompleteBernsteinSpace.edgeMap e (seq n)
  let limPt : Balogh.Bernstein := CompleteBernsteinSpace.edgeMap e w0
  have hlim : Tendsto u atTop (𝓝 limPt) :=
    (CompleteBernsteinSpace.continuous_edgeMap e).continuousAt.tendsto.comp hlim_seq
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hSD.eventually_eq_of_tendsto u limPt hlim)
  have hdistN : dist (seq N) w0 < r := (hseq_dist N).trans_le
    (div_le_self hr_pos.le (by linarith [Nat.cast_nonneg (α := ℝ) N]))
  have hne0 : seq N ≠ CompleteBernsteinSpace.p₀ := fun h ↦ by
    rw [h, dist_comm] at hdistN
    have hle : r ≤ dist w0 CompleteBernsteinSpace.p₀ / 2 := by
      dsimp only [r]; linarith [min_le_left (dist w0 CompleteBernsteinSpace.p₀)
        (dist w0 CompleteBernsteinSpace.p₁)]
    linarith [dist_pos.mpr hw0_ne0]
  have hne1 : seq N ≠ CompleteBernsteinSpace.p₁ := fun h ↦ by
    rw [h, dist_comm] at hdistN
    have hle : r ≤ dist w0 CompleteBernsteinSpace.p₁ / 2 := by
      dsimp only [r]; linarith [min_le_right (dist w0 CompleteBernsteinSpace.p₀)
        (dist w0 CompleteBernsteinSpace.p₁)]
    linarith [dist_pos.mpr hw0_ne1]
  have heq := hN N le_rfl
  simp only [u, limPt, CompleteBernsteinSpace.edgeMap, hw0_ne0, hw0_ne1, hne0, hne1,
    ↓reduceDIte] at heq
  exact hseq_ne N (congrArg Subtype.val (CompleteBernsteinSpace.edgePt_injective e heq))

/-- `KnasterOmegaOnePlusOneBouquet` has cardinality continuum. -/
theorem knasterOmegaOnePlusOneBouquet_cardinal_eq :
    #KnasterOmegaOnePlusOneBouquet = 𝔠 := by
  apply le_antisymm
  · let e : KnasterOmegaOnePlusOneBouquet →
        Unit ⊕ OnePoint OmegaOne ⊕ (OnePoint OmegaOne × KnasterDowkerBouquet.KInner)
      | .apex => Sum.inl ()
      | .base d => Sum.inr (Sum.inl d)
      | .petal d z => Sum.inr (Sum.inr (d, z))
    have hinj : Function.Injective e := by
      rintro (_ | d₁ | ⟨d₁, z₁⟩) (_ | d₂ | ⟨d₂, z₂⟩) h <;>
        simp only [e, Sum.inl.injEq, Sum.inr.injEq, Prod.mk.injEq, reduceCtorEq] at h
      · rfl
      · exact congrArg KnasterDowkerBouquet.base h
      · rcases h with ⟨rfl, rfl⟩; rfl
    have hD : #(OnePoint OmegaOne) ≤ 𝔠 := by
      have hω₁ : #OmegaOne ≤ 𝔠 := by
        change #(Ordinal.omega 1 : Ordinal.{0}).ToType ≤ 𝔠
        rw [Cardinal.mk_toType, Ordinal.card_omega]
        exact Cardinal.aleph_one_le_continuum
      calc #(OnePoint OmegaOne)
          = #OmegaOne + 1 := by
            change #(Option OmegaOne) = _
            rw [Cardinal.mk_option]
        _ ≤ 𝔠 + 1 := add_le_add hω₁ le_rfl
        _ = 𝔠 := Cardinal.add_eq_left Cardinal.aleph0_le_continuum
            (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
    have hK : #KnasterDowkerBouquet.KInner ≤ 𝔠 := by
      calc #KnasterDowkerBouquet.KInner
          ≤ #KnasterKuratowskiFan := Cardinal.mk_subtype_le _
        _ ≤ #(ℝ × ℝ) := Cardinal.mk_subtype_le _
        _ = 𝔠 * 𝔠 := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_real, id_eq,
            Cardinal.continuum_mul_self]
        _ = 𝔠 := Cardinal.continuum_mul_self
    calc #KnasterOmegaOnePlusOneBouquet
        ≤ #(Unit ⊕ OnePoint OmegaOne ⊕ (OnePoint OmegaOne × KnasterDowkerBouquet.KInner)) :=
          Cardinal.mk_le_of_injective hinj
      _ = 1 + (#(OnePoint OmegaOne) + #(OnePoint OmegaOne) * #KnasterDowkerBouquet.KInner) := by
          simp only [Cardinal.mk_sum, Cardinal.lift_eq_id, Cardinal.mk_fintype,
              Fintype.card_unique, Nat.cast_one, id_eq, Cardinal.mk_prod]
      _ ≤ 1 + (𝔠 + 𝔠 * 𝔠) := add_le_add_right (add_le_add hD (mul_le_mul' hD hK)) 1
      _ = 1 + (𝔠 + 𝔠) := by rw [Cardinal.continuum_mul_self]
      _ = 1 + 𝔠 := by rw [Cardinal.add_eq_self Cardinal.aleph0_le_continuum]
      _ = 𝔠 := Cardinal.add_eq_right Cardinal.aleph0_le_continuum
          (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
  · let f : {c : ℝ // c ∈ cantorSet} → KnasterDowkerBouquet.KInner := fun c ↦ by
      classical
      let t : ℝ := if c.val ∈ KnasterKuratowski.endpoints then 1 / 4 else Real.sqrt 2 / 4
      have ht0 : 0 < t := by
        dsimp only [t]; split_ifs
        · norm_num
        · positivity
      have ht1 : t < 1 / 2 := by
        dsimp only [t]; split_ifs
        · norm_num
        · have hsq : Real.sqrt 2 < 2 := by
            rw [Real.sqrt_lt' (by norm_num)]; norm_num
          linarith
      have hcond : c.val ∈ KnasterKuratowski.endpoints ↔ ∃ q : ℚ, (q : ℝ) = t := by
        dsimp only [t]; split_ifs with hc
        · exact iff_of_true hc ⟨1 / 4, by norm_num⟩
        · refine iff_of_false hc ?_
          rintro ⟨q, hq⟩
          have hirr : Irrational (Real.sqrt 2) := irrational_sqrt_two
          exact hirr ⟨4 * q, by push_cast; linarith⟩
      let p : KnasterKuratowski.params := ⟨(c.val, t), c.property, ⟨ht0.le, ht1⟩, hcond⟩
      refine ⟨KnasterKuratowski.toFan p, ?_, ?_⟩
      · have h := mem_range_self (f := KnasterKuratowski.toFan) p
        rw [KnasterKuratowski.range_toFan] at h; exact h
      · intro h
        have h1 := KnasterKuratowski.isEmbedding_toFan.injective h
        have h2 := congrArg (fun q : KnasterKuratowski.params ↦ q.val.2) h1
        have h3 : t = 0 := by simpa only [KnasterKuratowski.baseParam] using h2
        linarith
    have hinj : Function.Injective
        (fun c ↦ KnasterDowkerBouquet.petal (OnePoint.infty : OnePoint OmegaOne) (f c)) := by
      intro a b h
      have h1 := KnasterKuratowski.isEmbedding_toFan.injective
        (congrArg Subtype.val (KnasterDowkerBouquet.petal.inj h).2)
      have h2 := congrArg (fun q : KnasterKuratowski.params ↦ q.val.1) h1
      exact Subtype.ext h2
    have hcantor : 𝔠 ≤ #{c : ℝ // c ∈ cantorSet} := by
      have h1 : #(ℕ → Bool) = 𝔠 := by
        rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat]
        simp only [Cardinal.lift_eq_id, id_eq, Cardinal.two_power_aleph0]
      rw [← h1, Cardinal.mk_congr cantorSetHomeomorphNatToBool.toEquiv.symm]
    exact hcantor.trans (Cardinal.mk_le_of_injective hinj)

/-- `KnasterDowkerBouquet D` fails CCC whenever `D` is uncountable. -/
theorem knasterDowkerBouquet_not_ccc {D : Type*} [TopologicalSpace D]
    (hD : ¬(univ : Set D).Countable) :
    ¬(∀ S : Set (Set (KnasterDowkerBouquet D)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  refine not_ccc_of_uncountable_disjoint
    (fun d : D ↦ range (KnasterDowkerBouquet.petal d)) hD
    (fun d ↦ (KnasterDowkerBouquet.isOpenEmbedding_petal d).isOpen_range)
    (fun d ↦ ⟨KnasterDowkerBouquet.petal d KnasterDowkerBouquet.witnessInner, mem_range_self _⟩)
    (fun d₁ d₂ hne ↦ ?_)
  refine Set.disjoint_left.mpr ?_
  rintro _ ⟨z₁, rfl⟩ ⟨z₂, h⟩
  exact hne (KnasterDowkerBouquet.petal.inj h).1.symm

/-- `KnasterDowkerBouquet D` is of second category whenever `D` is nonempty, since each open
petal `KInner` is a nonempty open subspace of the Baire space `KnasterKuratowskiFan`. -/
theorem knasterDowkerBouquet_not_isMeagre_univ {D : Type*} [TopologicalSpace D] [Nonempty D] :
    ¬IsMeagre (univ : Set (KnasterDowkerBouquet D)) := by
  obtain ⟨d₀⟩ := ‹Nonempty D›
  have _ : BaireSpace KnasterKuratowskiFan := KnasterKuratowskiFan.baireSpace
  have hopen_inner : IsOpen {z : KnasterKuratowskiFan |
      z ≠ KnasterDowkerBouquet.kApex ∧ z ≠ KnasterDowkerBouquet.kBase} :=
    isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl
  have _ : BaireSpace KnasterDowkerBouquet.KInner := hopen_inner.baireSpace
  have _ : Nonempty KnasterDowkerBouquet.KInner := ⟨KnasterDowkerBouquet.witnessInner⟩
  exact not_isMeagre_univ_of_open_baire (KnasterDowkerBouquet.isOpenEmbedding_petal d₀)

/-- `KnasterDowkerBouquet D` is not sequentially discrete whenever `D` is nonempty. -/
theorem knasterDowkerBouquet_not_sequentiallyDiscreteSpace {D : Type*} [TopologicalSpace D]
    [Nonempty D] : ¬SequentiallyDiscreteSpace (KnasterDowkerBouquet D) := by
  intro hSD
  obtain ⟨d₀⟩ := ‹Nonempty D›
  -- Sequence along the segment over `someEndpoint` at rational heights `1/4 + 1/(4*(n+2)) → 1/4`
  let param (n : ℕ) : KnasterKuratowski.params :=
    ⟨(KnasterKuratowski.someEndpoint, 1 / 4 + 1 / (4 * ((n : ℝ) + 2))),
      KnasterKuratowski.someEndpoint_mem.1,
      ⟨by positivity, by
        have h1 : (1 : ℝ) / (4 * ((n : ℝ) + 2)) ≤ 1 / 8 := by
          rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith
        linarith⟩,
      iff_of_true KnasterKuratowski.someEndpoint_mem
        ⟨1 / 4 + 1 / (4 * ((n : ℚ) + 2)), by push_cast; ring⟩⟩
  let z (n : ℕ) : KnasterDowkerBouquet.KInner :=
    ⟨KnasterKuratowski.toFan (param n), by
      refine ⟨?_, ?_⟩
      · have h := mem_range_self (f := KnasterKuratowski.toFan) (param n)
        rw [KnasterKuratowski.range_toFan] at h; exact h
      · intro h
        have h1 := KnasterKuratowski.isEmbedding_toFan.injective h
        have h2 := congrArg (fun q : KnasterKuratowski.params ↦ q.val.2) h1
        dsimp only [KnasterKuratowski.baseParam, param] at h2
        have hpos : (0 : ℝ) < 1 / 4 + 1 / (4 * ((n : ℝ) + 2)) := by positivity
        linarith⟩
  let u : ℕ → KnasterDowkerBouquet D := fun n ↦ KnasterDowkerBouquet.petal d₀ (z n)
  let limPt : KnasterDowkerBouquet D :=
    KnasterDowkerBouquet.petal d₀ KnasterDowkerBouquet.witnessInner
  have hlim_param : Tendsto param atTop (𝓝 KnasterDowkerBouquet.witnessParam) := by
    rw [tendsto_subtype_rng, Prod.tendsto_iff]
    refine ⟨tendsto_const_nhds, ?_⟩
    have hzero : Tendsto (fun n : ℕ ↦ (1 : ℝ) / (4 * ((n : ℝ) + 2))) atTop (𝓝 0) := by
      have h1 : Tendsto (fun n : ℕ ↦ (4 : ℝ) * ((n : ℝ) + 2)) atTop atTop :=
        (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds).const_mul_atTop (by norm_num)
      exact tendsto_const_nhds.div_atTop h1
    have hadd : Tendsto (fun n : ℕ ↦ (1 : ℝ) / 4 + 1 / (4 * ((n : ℝ) + 2)))
        atTop (𝓝 ((1 : ℝ) / 4 + 0)) :=
      tendsto_const_nhds.add hzero
    simpa [param, KnasterDowkerBouquet.witnessParam] using hadd
  have hlim_z : Tendsto z atTop (𝓝 KnasterDowkerBouquet.witnessInner) := by
    rw [tendsto_subtype_rng]
    exact KnasterKuratowski.isEmbedding_toFan.continuous.continuousAt.tendsto.comp hlim_param
  have hlim : Tendsto u atTop (𝓝 limPt) :=
    (KnasterDowkerBouquet.isOpenEmbedding_petal d₀).continuous.continuousAt.tendsto.comp hlim_z
  have hev : ∀ᶠ n in atTop, u n = limPt := hSD.eventually_eq_of_tendsto u limPt hlim
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hev
  have h1 := KnasterKuratowski.isEmbedding_toFan.injective
    (congrArg Subtype.val (KnasterDowkerBouquet.petal.inj (hN N le_rfl)).2)
  have h2 := congrArg (fun q : KnasterKuratowski.params ↦ q.val.2) h1
  have h3 : (1 : ℝ) / 4 + 1 / (4 * ((N : ℝ) + 2)) = 1 / 4 := by
    simpa [param, KnasterDowkerBouquet.witnessParam] using h2
  have hpos : (0 : ℝ) < 1 / (4 * ((N : ℝ) + 2)) := by positivity
  linarith

/-- `Balogh.Bouquet` has cardinality continuum. -/
theorem baloghBouquet_cardinal_eq : #Balogh.Bouquet = 𝔠 := by
  apply le_antisymm
  · let e : Balogh.Bouquet → Unit ⊕ Balogh.Space ⊕ (Balogh.Space × KnasterDowkerBouquet.KInner)
      | .apex => Sum.inl ()
      | .base d => Sum.inr (Sum.inl d)
      | .petal d z => Sum.inr (Sum.inr (d, z))
    have hinj : Function.Injective e := by
      rintro (_ | d₁ | ⟨d₁, z₁⟩) (_ | d₂ | ⟨d₂, z₂⟩) h <;>
        simp only [e, Sum.inl.injEq, Sum.inr.injEq, Prod.mk.injEq, reduceCtorEq] at h
      · rfl
      · exact congrArg KnasterDowkerBouquet.base h
      · rcases h with ⟨rfl, rfl⟩; rfl
    have hK : #KnasterDowkerBouquet.KInner ≤ 𝔠 := by
      calc #KnasterDowkerBouquet.KInner
          ≤ #KnasterKuratowskiFan := Cardinal.mk_subtype_le _
        _ ≤ #(ℝ × ℝ) := Cardinal.mk_subtype_le _
        _ = 𝔠 * 𝔠 := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_real, id_eq,
            Cardinal.continuum_mul_self]
        _ = 𝔠 := Cardinal.continuum_mul_self
    calc #Balogh.Bouquet
        ≤ #(Unit ⊕ Balogh.Space ⊕ (Balogh.Space × KnasterDowkerBouquet.KInner)) :=
          Cardinal.mk_le_of_injective hinj
      _ = 1 + (𝔠 + 𝔠 * #KnasterDowkerBouquet.KInner) := by
          simp only [Cardinal.mk_sum, Cardinal.lift_eq_id, Cardinal.mk_fintype,
              Fintype.card_unique, Nat.cast_one, id_eq, baloghDowker_cardinal_eq, Cardinal.mk_prod]
      _ ≤ 1 + (𝔠 + 𝔠 * 𝔠) := add_le_add_right (add_le_add_right (mul_le_mul_right hK 𝔠) 𝔠) 1
      _ = 1 + (𝔠 + 𝔠) := by rw [Cardinal.continuum_mul_self]
      _ = 1 + 𝔠 := by rw [Cardinal.add_eq_self Cardinal.aleph0_le_continuum]
      _ = 𝔠 := Cardinal.add_eq_right Cardinal.aleph0_le_continuum
          (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
  · rw [← baloghDowker_cardinal_eq]
    exact Cardinal.mk_le_of_injective fun _ _ h ↦ KnasterDowkerBouquet.base.inj h

/-- `Balogh.Bouquet` fails the countable chain condition. -/
theorem baloghBouquet_not_ccc :
    ¬(∀ S : Set (Set Balogh.Bouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  knasterDowkerBouquet_not_ccc (by
    rw [countable_univ_iff]
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, baloghDowker_cardinal_eq]
      exact Cardinal.aleph0_lt_continuum))

/-- `Balogh.Bouquet` is of second category. -/
theorem baloghBouquet_not_isMeagre_univ : ¬IsMeagre (univ : Set Balogh.Bouquet) :=
  knasterDowkerBouquet_not_isMeagre_univ

/-- `Balogh.Bouquet` is not sequentially discrete. -/
theorem baloghBouquet_not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace Balogh.Bouquet :=
  knasterDowkerBouquet_not_sequentiallyDiscreteSpace

end BaloghClosures

/-! ### 6. `HausdorffNormalCompactParacompactSpaces` (`KnasterOmegaOnePlusOneBouquet`,
`MillerStoneCechNaturals`, `MillerDiamondSum`) -/

section HNCPClosures

/-- `KnasterOmegaOnePlusOneBouquet` fails the countable chain condition. -/
theorem knasterOmegaOnePlusOneBouquet_not_ccc :
    ¬(∀ S : Set (Set KnasterOmegaOnePlusOneBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  refine knasterDowkerBouquet_not_ccc fun hc ↦ ?_
  have h1 : (univ : Set OmegaOne).Countable :=
    (hc.preimage (OnePoint.coe_injective)).mono fun _ _ ↦ trivial
  rw [countable_univ_iff] at h1
  exact not_countable_iff.mpr inferInstance h1

/-- `KnasterOmegaOnePlusOneBouquet` is of second category. -/
theorem knasterOmegaOnePlusOneBouquet_not_isMeagre_univ :
    ¬IsMeagre (univ : Set KnasterOmegaOnePlusOneBouquet) :=
  knasterDowkerBouquet_not_isMeagre_univ

/-- `KnasterOmegaOnePlusOneBouquet` is not sequentially discrete. -/
theorem knasterOmegaOnePlusOneBouquet_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace KnasterOmegaOnePlusOneBouquet :=
  knasterDowkerBouquet_not_sequentiallyDiscreteSpace

/-- `KnasterOmegaOnePlusOneBouquet` is not countably tight, since `[0, ω₁]` embeds as a closed
subspace and is not countably tight. -/
theorem knasterOmegaOnePlusOneBouquet_not_countablyTightSpace :
    ¬CountablyTightSpace KnasterOmegaOnePlusOneBouquet := by
  intro hCT
  have hCT1 : CountablyTightSpace (OnePoint OmegaOne) := by
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : KnasterDowkerBouquet.base x ∈ closure (KnasterDowkerBouquet.base '' A) :=
      image_closure_subset_closure_image KnasterDowkerBouquet.isClosedEmbedding_base.continuous
        ⟨x, hx, rfl⟩
    obtain ⟨C, hCsub, hCc, hxC⟩ := CountablyTightSpace.out _ _ hx'
    refine ⟨KnasterDowkerBouquet.base ⁻¹' C, fun y hy ↦ ?_,
      hCc.preimage (fun _ _ h ↦ KnasterDowkerBouquet.base.inj h), ?_⟩
    · obtain ⟨a, haA, haeq⟩ := hCsub hy
      exact (KnasterDowkerBouquet.base.inj haeq) ▸ haA
    · rw [KnasterDowkerBouquet.isClosedEmbedding_base.isInducing.closure_eq_preimage_closure_image]
      have hCeq : C ⊆ KnasterDowkerBouquet.base '' (KnasterDowkerBouquet.base ⁻¹' C) := by
        intro z hzC
        obtain ⟨a, _, rfl⟩ := hCsub hzC
        exact ⟨a, hzC, rfl⟩
      exact closure_mono hCeq hxC
  have hinf : (OnePoint.infty : OnePoint OmegaOne) ∈
      closure (range (OnePoint.some : OmegaOne → OnePoint OmegaOne)) := by
    rw [mem_closure_iff]
    intro U hUo hinfU
    rw [OnePoint.isOpen_iff_of_mem hinfU] at hUo
    have hcomp : IsCompact ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' U)ᶜ := hUo.2
    by_contra h
    have hemp : U ∩ range (OnePoint.some : OmegaOne → OnePoint OmegaOne) = ∅ :=
      Set.eq_empty_iff_forall_notMem.mpr fun z ⟨hzU, α, hα⟩ ↦ h ⟨z, hzU, α, hα⟩
    have huniv :
        ((OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' U)ᶜ = (univ : Set OmegaOne) := by
      ext α; simp only [mem_compl_iff, mem_preimage, mem_univ, iff_true]
      intro hαU; exact Set.eq_empty_iff_forall_notMem.mp hemp _ ⟨hαU, α, rfl⟩
    rw [huniv, isCompact_univ_iff] at hcomp
    exact OmegaOne.not_compactSpace hcomp
  obtain ⟨C, hCsub, hCc, hinfC⟩ := hCT1.out _ _ hinf
  let A : Set OmegaOne := (OnePoint.some : OmegaOne → OnePoint OmegaOne) ⁻¹' C
  have hAc : A.Countable := hCc.preimage OnePoint.coe_injective
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hAc
  have hKcomp : IsCompact (Iic β) := by
    have heq : Iic β = Icc (⊥ : OmegaOne) β := by ext α; simp only [mem_Iic, Icc_bot]
    rw [heq]
    exact isCompact_Icc
  have hUopen : IsOpen (((OnePoint.some : OmegaOne → OnePoint OmegaOne) '' Iic β)ᶜ :
      Set (OnePoint OmegaOne)) :=
    (hKcomp.image OnePoint.continuous_coe).isClosed.isOpen_compl
  have hinfU : (OnePoint.infty : OnePoint OmegaOne) ∈
      ((OnePoint.some : OmegaOne → OnePoint OmegaOne) '' Iic β)ᶜ := by
    rintro ⟨α, _, h⟩; exact OnePoint.coe_ne_infty α h
  obtain ⟨z, hzU, hzC⟩ := mem_closure_iff.mp hinfC _ hUopen hinfU
  obtain ⟨α, rfl⟩ := hCsub hzC
  exact hzU ⟨α, hβ hzC, rfl⟩

/-- `KnasterOmegaOnePlusOneBouquet` is not Lindelöf. -/
theorem knasterOmegaOnePlusOneBouquet_not_lindelofSpace :
    ¬LindelofSpace KnasterOmegaOnePlusOneBouquet := by
  intro hL
  let w : KnasterDowkerBouquet.KInner := KnasterDowkerBouquet.witnessInner
  let r : ℝ := min (dist w.val KnasterDowkerBouquet.kApex)
    (dist w.val KnasterDowkerBouquet.kBase) / 2
  have hr_pos : 0 < r := by
    have h1 := KnasterDowkerBouquet.dist_kApex_pos w
    have h2 := KnasterDowkerBouquet.dist_kBase_pos w
    have hmin : 0 < min (dist w.val KnasterDowkerBouquet.kApex)
        (dist w.val KnasterDowkerBouquet.kBase) := lt_min h1 h2
    dsimp only [ne_eq, r]; linarith
  let U0 : Set KnasterOmegaOnePlusOneBouquet := KnasterDowkerBouquet.apexBall r
  let U1 : Set KnasterOmegaOnePlusOneBouquet := KnasterDowkerBouquet.baseNbhd univ r
  let cov : Option (Option (OnePoint OmegaOne)) → Set KnasterOmegaOnePlusOneBouquet
    | none => U0
    | some none => U1
    | some (some d) => range (KnasterDowkerBouquet.petal d)
  have hcov_o : ∀ i, IsOpen (cov i) := by
    rintro (_ | _ | d)
    · exact KnasterDowkerBouquet.isOpen_apexBall hr_pos
    · exact KnasterDowkerBouquet.isOpen_baseNbhd isOpen_univ hr_pos
    · exact (KnasterDowkerBouquet.isOpenEmbedding_petal d).isOpen_range
  have hcov_u : (univ : Set KnasterOmegaOnePlusOneBouquet) ⊆ ⋃ i, cov i := by
    intro x _
    cases x with
    | apex => exact mem_iUnion.mpr ⟨none, trivial⟩
    | base d => exact mem_iUnion.mpr ⟨some none, trivial⟩
    | petal d z => exact mem_iUnion.mpr ⟨some (some d), mem_range_self z⟩
  obtain ⟨S, hSc, hScov⟩ := isLindelof_univ.elim_countable_subcover cov hcov_o hcov_u
  have hnot_u0 (d : OnePoint OmegaOne) : KnasterDowkerBouquet.petal d w ∉ U0 := by
    change ¬(dist w.val KnasterDowkerBouquet.kApex < r)
    have hle : r ≤ dist w.val KnasterDowkerBouquet.kApex / 2 := by
      dsimp only [ne_eq, r]; linarith [min_le_left (dist w.val KnasterDowkerBouquet.kApex)
        (dist w.val KnasterDowkerBouquet.kBase)]
    linarith [KnasterDowkerBouquet.dist_kApex_pos w]
  have hnot_u1 (d : OnePoint OmegaOne) : KnasterDowkerBouquet.petal d w ∉ U1 := by
    change ¬(True ∧ dist w.val KnasterDowkerBouquet.kBase < r)
    rintro ⟨-, hlt⟩
    have hle : r ≤ dist w.val KnasterDowkerBouquet.kBase / 2 := by
      dsimp only [ne_eq, r]; linarith [min_le_right (dist w.val KnasterDowkerBouquet.kApex)
        (dist w.val KnasterDowkerBouquet.kBase)]
    linarith [KnasterDowkerBouquet.dist_kBase_pos w]
  have hsub : (univ : Set OmegaOne) ⊆
      {α : OmegaOne | some (some ((α : OnePoint OmegaOne))) ∈ S} := by
    intro α _
    obtain ⟨i, hiS, hiw⟩ :=
      mem_iUnion₂.mp (hScov (mem_univ (KnasterDowkerBouquet.petal (α : OnePoint OmegaOne) w)))
    rcases i with _ | _ | d
    · exact (hnot_u0 _ hiw).elim
    · exact (hnot_u1 _ hiw).elim
    · obtain ⟨z, hz⟩ := hiw
      have hd : d = (α : OnePoint OmegaOne) := (KnasterDowkerBouquet.petal.inj hz).1
      change some (some (α : OnePoint OmegaOne)) ∈ S
      rwa [← hd]
  have hcnt : (univ : Set OmegaOne).Countable :=
    (hSc.preimage (Option.some_injective _ |>.comp
      (Option.some_injective _ |>.comp OnePoint.coe_injective))).mono hsub
  rw [countable_univ_iff] at hcnt
  exact not_countable_iff.mpr inferInstance hcnt

/-- `MillerStoneCechNaturals` is separable. -/
theorem millerStoneCechNaturals_separableSpace (hCH : 𝔠 = Cardinal.aleph 1) :
    TopologicalSpace.SeparableSpace (S2MillerRefinements.MillerStoneCechNaturals hCH) := by
  let : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := StoneCechNaturals.separableSpace
  exact CorkscrewMillerMainClosures.millerAttach_separableSpace

/-- `MillerStoneCechNaturals` is Lindelöf. -/
theorem millerStoneCechNaturals_lindelofSpace (hCH : 𝔠 = Cardinal.aleph 1) :
    LindelofSpace (S2MillerRefinements.MillerStoneCechNaturals hCH) := by
  let : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := StoneCechNaturals.separableSpace
  rw [← isLindelof_univ_iff]
  have huniv : (univ : Set (S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ))) =
      range S2MillerRefinements.MillerAttach.old ∪ range S2MillerRefinements.MillerAttach.rem := by
    ext x; cases x <;> simp
  change IsLindelof (univ : Set (S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ)))
  rw [huniv]
  have h1 : IsLindelof (range (S2MillerRefinements.MillerAttach.old :
      S2MillerRefinements.Punctured hCH →
        S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ))) := by
    rw [← image_univ]
    exact isLindelof_univ.image S2MillerRefinements.MillerAttach.continuous_old
  have h2 : IsLindelof (range (S2MillerRefinements.MillerAttach.rem :
      Ultrafilter ℕ → S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ))) := by
    rw [← image_univ]
    exact (isCompact_univ.image
      S2MillerRefinements.MillerAttach.isClosedEmbedding_rem.continuous).isLindelof
  exact h1.union h2

/-- `MillerStoneCechNaturals` is not sequentially discrete. -/
theorem millerStoneCechNaturals_not_sequentiallyDiscreteSpace (hCH : 𝔠 = Cardinal.aleph 1) :
    ¬SequentiallyDiscreteSpace (S2MillerRefinements.MillerStoneCechNaturals hCH) := by
  let : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := StoneCechNaturals.separableSpace
  exact CorkscrewMillerMainClosures.millerAttach_not_sequentiallyDiscreteSpace

/-- `MillerStoneCechNaturals` has a countable dispersion set. -/
theorem millerStoneCechNaturals_hasCountableDispersionSet (hCH : 𝔠 = Cardinal.aleph 1) :
    HasCountableDispersionSet (S2MillerRefinements.MillerStoneCechNaturals hCH) := by
  let : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := StoneCechNaturals.separableSpace
  exact CorkscrewMillerMainClosures.millerAttach_hasCountableDispersionSet

/-- `MillerStoneCechNaturals` has cardinality `2 ^ 𝔠`. -/
theorem millerStoneCechNaturals_cardinal_eq (hCH : 𝔠 = Cardinal.aleph 1) :
    #(S2MillerRefinements.MillerStoneCechNaturals hCH) = 2 ^ 𝔠 := by
  apply le_antisymm
  · let e : S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ) →
        S2MillerRefinements.Punctured hCH ⊕ Ultrafilter ℕ
      | .old x => Sum.inl x
      | .rem d => Sum.inr d
    have hinj : Function.Injective e := by
      rintro (x | d) (x' | d') h <;>
        simp only [e, Sum.inl.injEq, Sum.inr.injEq, reduceCtorEq] at h
      · exact congrArg S2MillerRefinements.MillerAttach.old h
      · exact congrArg S2MillerRefinements.MillerAttach.rem h
    have hP : #(S2MillerRefinements.Punctured hCH) ≤ 𝔠 := by
      have hM : #MillerBiconnectedSet ≤ 𝔠 := by
        have h1 : #MillerBiconnectedSet ≤ #MillerPlane.carrier := Cardinal.mk_subtype_le _
        have h2 : #MillerPlane.carrier ≤ #(ℝ × ℝ) := Cardinal.mk_subtype_le _
        have h3 : #(ℝ × ℝ) = 𝔠 := by
          rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id,
            Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
        exact h1.trans (h2.trans h3.le)
      exact (Cardinal.mk_subtype_le _).trans hM
    have hβ : #(Ultrafilter ℕ) = 2 ^ 𝔠 := NovakAccumulation.cardinal_ambient
    change #(S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ)) ≤ 2 ^ 𝔠
    calc #(S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ))
        ≤ #(S2MillerRefinements.Punctured hCH ⊕ Ultrafilter ℕ) := Cardinal.mk_le_of_injective hinj
      _ = #(S2MillerRefinements.Punctured hCH) + 2 ^ 𝔠 := by
          simp only [Cardinal.mk_sum, Cardinal.lift_eq_id, id_eq, hβ]
      _ ≤ 𝔠 + 2 ^ 𝔠 := add_le_add hP le_rfl
      _ = 2 ^ 𝔠 := Cardinal.add_eq_right
          (Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le) (Cardinal.cantor 𝔠).le
  · have hβ : #(Ultrafilter ℕ) = 2 ^ 𝔠 := NovakAccumulation.cardinal_ambient
    rw [← hβ]
    change #(Ultrafilter ℕ) ≤ #(S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ))
    exact Cardinal.mk_le_of_injective
      (f := (S2MillerRefinements.MillerAttach.rem :
        Ultrafilter ℕ → S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ)))
      fun _ _ h ↦ S2MillerRefinements.MillerAttach.rem.inj h

/-- `MillerStoneCechNaturals` has cardinality at most `2 ^ 𝔠`. -/
theorem millerStoneCechNaturals_cardinal_le (hCH : 𝔠 = Cardinal.aleph 1) :
    #(S2MillerRefinements.MillerStoneCechNaturals hCH) ≤ 2 ^ 𝔠 :=
  (millerStoneCechNaturals_cardinal_eq hCH).le

/-- `MillerStoneCechNaturals` does not have cardinality `𝔠`. -/
theorem millerStoneCechNaturals_not_cardinal_eq_continuum (hCH : 𝔠 = Cardinal.aleph 1) :
    #(S2MillerRefinements.MillerStoneCechNaturals hCH) ≠ 𝔠 := by
  rw [millerStoneCechNaturals_cardinal_eq hCH]
  exact (Cardinal.cantor 𝔠).ne'

/-- `MillerStoneCechNaturals` is not countably tight, since `βℕ` embeds as a closed subspace. -/
theorem millerStoneCechNaturals_not_countablyTightSpace (hCH : 𝔠 = Cardinal.aleph 1) :
    ¬CountablyTightSpace (S2MillerRefinements.MillerStoneCechNaturals hCH) := by
  let : TopologicalSpace.SeparableSpace (Ultrafilter ℕ) := StoneCechNaturals.separableSpace
  intro hCT
  have hCT_beta : CountablyTightSpace (Ultrafilter ℕ) := by
    let rem : Ultrafilter ℕ → S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ) :=
      S2MillerRefinements.MillerAttach.rem
    have hrem : IsClosedEmbedding rem := S2MillerRefinements.MillerAttach.isClosedEmbedding_rem
    have : CountablyTightSpace (S2MillerRefinements.MillerAttach hCH (Ultrafilter ℕ)) := hCT
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : rem x ∈ closure (rem '' A) :=
      image_closure_subset_closure_image hrem.continuous ⟨x, hx, rfl⟩
    obtain ⟨C, hCsub, hCc, hxC⟩ := CountablyTightSpace.out _ _ hx'
    refine ⟨rem ⁻¹' C, fun y hy ↦ ?_, hCc.preimage hrem.injective, ?_⟩
    · obtain ⟨a, haA, haeq⟩ := hCsub hy
      exact (hrem.injective haeq) ▸ haA
    · rw [hrem.isInducing.closure_eq_preimage_closure_image]
      have hCeq : C ⊆ rem '' (rem ⁻¹' C) := by
        intro z hzC; obtain ⟨a, _, rfl⟩ := hCsub hzC; exact ⟨a, hzC, rfl⟩
      exact closure_mono hCeq hxC
  have : CountablyTightSpace NovakSpace.Carrier := by
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : x.val ∈ closure (Subtype.val '' A) :=
      image_closure_subset_closure_image continuous_subtypeVal ⟨x, hx, rfl⟩
    obtain ⟨C, hCsub, hCc, hxC⟩ := hCT_beta.out _ _ hx'
    refine ⟨Subtype.val ⁻¹' C, fun y hy ↦ ?_, hCc.preimage Subtype.val_injective, ?_⟩
    · obtain ⟨a, haA, haeq⟩ := hCsub hy
      exact (Subtype.val_injective haeq) ▸ haA
    · rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
      have hCeq : C ⊆ (Subtype.val : NovakSpace.Carrier → Ultrafilter ℕ) ''
          ((Subtype.val : NovakSpace.Carrier → Ultrafilter ℕ) ⁻¹' C) := by
        intro z hzC; obtain ⟨a, _, rfl⟩ := hCsub hzC; exact ⟨a, hzC, rfl⟩
      exact closure_mono hCeq hxC
  exact DoubleNovak.not_countablyTightSpace WithOrigins.countablyTightSpace

/-- `MillerDiamondSum` is separable. -/
theorem millerDiamondSum_separableSpace (hdiam : OrdinalCombinatorics.Diamond) :
    TopologicalSpace.SeparableSpace (S2MillerRefinements.MillerDiamondSum hdiam) := by
  let D := Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData hdiam)
  let : TopologicalSpace.SeparableSpace (S2MillerRefinements.DiamondSumRemainder D) := by
    let : TopologicalSpace.SeparableSpace (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceOnePoint D
    let : TopologicalSpace.SeparableSpace (Conj3ScatteredNormalZD.SpaceOf D) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceSpaceOf D
    infer_instance
  exact CorkscrewMillerMainClosures.millerAttach_separableSpace

/-- `MillerDiamondSum` is not sequentially discrete. -/
theorem millerDiamondSum_not_sequentiallyDiscreteSpace (hdiam : OrdinalCombinatorics.Diamond) :
    ¬SequentiallyDiscreteSpace (S2MillerRefinements.MillerDiamondSum hdiam) := by
  let D := Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData hdiam)
  let : TopologicalSpace.SeparableSpace (S2MillerRefinements.DiamondSumRemainder D) := by
    let : TopologicalSpace.SeparableSpace (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceOnePoint D
    let : TopologicalSpace.SeparableSpace (Conj3ScatteredNormalZD.SpaceOf D) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceSpaceOf D
    infer_instance
  exact CorkscrewMillerMainClosures.millerAttach_not_sequentiallyDiscreteSpace

/-- `MillerDiamondSum` has a countable dispersion set. -/
theorem millerDiamondSum_hasCountableDispersionSet (hdiam : OrdinalCombinatorics.Diamond) :
    HasCountableDispersionSet (S2MillerRefinements.MillerDiamondSum hdiam) := by
  let D := Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData hdiam)
  let : TopologicalSpace.SeparableSpace (S2MillerRefinements.DiamondSumRemainder D) := by
    let : TopologicalSpace.SeparableSpace (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceOnePoint D
    let : TopologicalSpace.SeparableSpace (Conj3ScatteredNormalZD.SpaceOf D) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceSpaceOf D
    infer_instance
  let : TotallyDisconnectedSpace (S2MillerRefinements.DiamondSumRemainder D) := by
    let : TotallyDisconnectedSpace (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
      S2MillerRefinements.DiamondCompact.instTotallyDisconnectedSpaceOnePoint D
    infer_instance
  exact CorkscrewMillerMainClosures.millerAttach_hasCountableDispersionSet

/-- `MillerDiamondSum` is not limit-point compact. -/
theorem millerDiamondSum_not_limitPointCompact (hdiam : OrdinalCombinatorics.Diamond) :
    ¬(∀ s : Set (S2MillerRefinements.MillerDiamondSum hdiam), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  let D := Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData hdiam)
  let : TopologicalSpace.SeparableSpace (S2MillerRefinements.DiamondSumRemainder D) := by
    let : TopologicalSpace.SeparableSpace (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceOnePoint D
    let : TopologicalSpace.SeparableSpace (Conj3ScatteredNormalZD.SpaceOf D) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceSpaceOf D
    infer_instance
  exact CorkscrewMillerMainClosures.millerAttach_not_limitPointCompact

/-- `MillerDiamondSum` is not pseudocompact. -/
theorem millerDiamondSum_not_pseudocompactSpace (hdiam : OrdinalCombinatorics.Diamond) :
    ¬PseudocompactSpace (S2MillerRefinements.MillerDiamondSum hdiam) := by
  let D := Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData hdiam)
  let : TopologicalSpace.SeparableSpace (S2MillerRefinements.DiamondSumRemainder D) := by
    let : TopologicalSpace.SeparableSpace (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceOnePoint D
    let : TopologicalSpace.SeparableSpace (Conj3ScatteredNormalZD.SpaceOf D) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceSpaceOf D
    infer_instance
  exact CorkscrewMillerMainClosures.millerAttach_not_pseudocompactSpace

/-- `MillerDiamondSum` is not metacompact: `SpaceOf D` embeds as a closed subspace, is separable,
and has an open cover with no countable subcover. -/
theorem millerDiamondSum_not_metacompactSpace (hdiam : OrdinalCombinatorics.Diamond) :
    ¬MetacompactSpace (S2MillerRefinements.MillerDiamondSum hdiam) := by
  intro hMC
  let D := Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData hdiam)
  let : TopologicalSpace.SeparableSpace (S2MillerRefinements.DiamondSumRemainder D) := by
    let : TopologicalSpace.SeparableSpace (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceOnePoint D
    let : TopologicalSpace.SeparableSpace (Conj3ScatteredNormalZD.SpaceOf D) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceSpaceOf D
    infer_instance
  let emb : Conj3ScatteredNormalZD.SpaceOf D → S2MillerRefinements.MillerDiamondSum hdiam :=
    S2MillerRefinements.MillerAttach.rem ∘ Sum.inr
  have hemb : IsClosedEmbedding emb :=
    S2MillerRefinements.MillerAttach.isClosedEmbedding_rem.comp IsClosedEmbedding.inr
  have hMC_sub : MetacompactSpace (Conj3ScatteredNormalZD.SpaceOf D) := hemb.metacompactSpace
  let U : Set (Set (Conj3ScatteredNormalZD.SpaceOf D)) :=
    range (Conj3ScatteredNormalZD.belowOf D)
  have hUo : ∀ u ∈ U, IsOpen u := by
    rintro _ ⟨α, rfl⟩; exact Conj3ScatteredNormalZD.isOpen_belowOf D α
  have hUcov : ⋃₀ U = univ := eq_univ_of_forall fun p ↦ by
    let : OrderBot S2MillerRefinements.Ω₁ := WellFoundedLT.toOrderBot _
    let : SuccOrder S2MillerRefinements.Ω₁ := SuccOrder.ofLinearWellFoundedLT _
    exact mem_sUnion.mpr ⟨Conj3ScatteredNormalZD.belowOf D (Order.succ p.level),
      mem_range_self _, Order.lt_succ p.level⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := hMC_sub.pointFinite_refinement U hUo hUcov
  let : TopologicalSpace.SeparableSpace (Conj3ScatteredNormalZD.SpaceOf D) :=
    S2MillerRefinements.DiamondCompact.instSeparableSpaceSpaceOf D
  obtain ⟨E, hEc, hEd⟩ := TopologicalSpace.exists_countable_dense (Conj3ScatteredNormalZD.SpaceOf D)
  let Vne : Set (Set (Conj3ScatteredNormalZD.SpaceOf D)) := {v ∈ V | v.Nonempty}
  have hVne_count : Vne.Countable := by
    have hsub : Vne ⊆ ⋃ e ∈ E, {v ∈ V | e ∈ v} := by
      intro v ⟨hvV, hvne⟩
      obtain ⟨e, hev, heE⟩ := hEd.inter_open_nonempty v (hVo v hvV) hvne
      exact mem_iUnion₂.mpr ⟨e, heE, hvV, hev⟩
    refine (hEc.biUnion fun e _ ↦ ?_).mono hsub
    have hsub2 : {v ∈ V | e ∈ v} ⊆
        (Subtype.val : V → Set (Conj3ScatteredNormalZD.SpaceOf D)) '' {v : V | e ∈ v.val} :=
      fun v hv ↦ ⟨⟨v, hv.1⟩, hv.2, rfl⟩
    exact ((hVpf e).image _).countable.mono hsub2
  have hα (v : Vne) : ∃ α : S2MillerRefinements.Ω₁,
      v.val ⊆ Conj3ScatteredNormalZD.belowOf D α := by
    obtain ⟨u, ⟨α, rfl⟩, hvu⟩ := hVref v.val v.property.1
    exact ⟨α, hvu⟩
  choose αf hαf using hα
  have _ : Countable Vne := hVne_count.to_subtype
  obtain ⟨β, hβ⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range αf)
  let p0 : Conj3ScatteredNormalZD.Point := ⟨β, β, 0, le_rfl⟩
  let p : Conj3ScatteredNormalZD.SpaceOf D := p0
  obtain ⟨v, hvV, hpv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ p)
  let v' : Vne := ⟨v, hvV, p, hpv⟩
  have hlt1 : p.level < αf v' := hαf v' hpv
  have hlt2 : αf v' < β := hβ (mem_range_self v')
  exact lt_irrefl β (hlt1.trans hlt2)

/-- `MillerDiamondSum` has cardinality continuum. -/
theorem millerDiamondSum_cardinal_eq (hdiam : OrdinalCombinatorics.Diamond) :
    #(S2MillerRefinements.MillerDiamondSum hdiam) = 𝔠 := by
  let D := Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData hdiam)
  let : TopologicalSpace.SeparableSpace (S2MillerRefinements.DiamondSumRemainder D) := by
    let : TopologicalSpace.SeparableSpace (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceOnePoint D
    let : TopologicalSpace.SeparableSpace (Conj3ScatteredNormalZD.SpaceOf D) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceSpaceOf D
    infer_instance
  have hPt : #(Conj3ScatteredNormalZD.SpaceOf D) ≤ 𝔠 := by
    let e : Conj3ScatteredNormalZD.Point →
        S2MillerRefinements.Ω₁ × S2MillerRefinements.Ω₁ × ℕ :=
      fun p ↦ (p.level, p.coordIdx, p.copy)
    have hinj : Function.Injective e := fun a b h ↦ by
      cases a; cases b
      simp only [e, Prod.mk.injEq] at h
      rcases h with ⟨rfl, rfl, rfl⟩
      rfl
    have hω₁ : #S2MillerRefinements.Ω₁ ≤ 𝔠 := by
      have h1 : #S2MillerRefinements.Ω₁ = Cardinal.aleph 1 := by
        simp only [RudinDowker.cardinal_index 0, CharP.cast_eq_zero, zero_add]
      rw [h1]
      exact Cardinal.aleph_one_le_continuum
    calc #(Conj3ScatteredNormalZD.SpaceOf D)
        ≤ #(S2MillerRefinements.Ω₁ × S2MillerRefinements.Ω₁ × ℕ) := Cardinal.mk_le_of_injective hinj
      _ = #S2MillerRefinements.Ω₁ * (#S2MillerRefinements.Ω₁ * ℵ₀) := by
          simp only [Cardinal.mk_prod, Cardinal.lift_eq_id, Cardinal.mk_toType, CharP.cast_eq_zero,
              zero_add, Ordinal.card_omega, id_eq, Cardinal.mk_eq_aleph0, Cardinal.aleph0_le_aleph,
              Cardinal.mul_aleph0_eq, Cardinal.aleph_mul_aleph, max_self]
      _ ≤ 𝔠 * (𝔠 * 𝔠) := mul_le_mul' hω₁ (mul_le_mul' hω₁ Cardinal.aleph0_le_continuum)
      _ = 𝔠 := by rw [Cardinal.continuum_mul_self, Cardinal.continuum_mul_self]
  have hDle : #(S2MillerRefinements.DiamondSumRemainder D) ≤ 𝔠 := by
    change #(OnePoint (Conj3ScatteredNormalZD.SpaceOf D) ⊕ Conj3ScatteredNormalZD.SpaceOf D) ≤ 𝔠
    rw [Cardinal.mk_sum]
    simp only [Cardinal.lift_id]
    have h1 : #(OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) ≤ 𝔠 := by
      change #(Option (Conj3ScatteredNormalZD.SpaceOf D)) ≤ 𝔠
      rw [Cardinal.mk_option]
      calc #(Conj3ScatteredNormalZD.SpaceOf D) + 1
          ≤ 𝔠 + 1 := add_le_add hPt le_rfl
        _ = 𝔠 := Cardinal.add_eq_left Cardinal.aleph0_le_continuum
            (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)
    calc #(OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) + #(Conj3ScatteredNormalZD.SpaceOf D)
        ≤ 𝔠 + 𝔠 := add_le_add h1 hPt
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_le_continuum
  exact CorkscrewMillerMainClosures.millerAttach_card_eq_continuum hDle

/-- `MillerDiamondSum` is not first countable, since `∞ ∈ OnePoint (SpaceOf D)` is not `G_δ`. -/
theorem millerDiamondSum_not_firstCountableTopology (hdiam : OrdinalCombinatorics.Diamond) :
    ¬FirstCountableTopology (S2MillerRefinements.MillerDiamondSum hdiam) := by
  intro hFC
  let D := Classical.choice (Conj3ScatteredNormalZD.Diamond.exists_diamondData hdiam)
  let : TopologicalSpace.SeparableSpace (S2MillerRefinements.DiamondSumRemainder D) := by
    let : TopologicalSpace.SeparableSpace (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceOnePoint D
    let : TopologicalSpace.SeparableSpace (Conj3ScatteredNormalZD.SpaceOf D) :=
      S2MillerRefinements.DiamondCompact.instSeparableSpaceSpaceOf D
    infer_instance
  let emb : OnePoint (Conj3ScatteredNormalZD.SpaceOf D) →
      S2MillerRefinements.MillerDiamondSum hdiam :=
    S2MillerRefinements.MillerAttach.rem ∘ Sum.inl
  have hemb : IsClosedEmbedding emb :=
    S2MillerRefinements.MillerAttach.isClosedEmbedding_rem.comp IsClosedEmbedding.inl
  have hFC1 : FirstCountableTopology (OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) :=
    hemb.isInducing.firstCountableTopology
  obtain ⟨U, hU⟩ :=
    exists_antitone_basis (𝓝 (OnePoint.infty : OnePoint (Conj3ScatteredNormalZD.SpaceOf D)))
  have hcomp_bdd : ∀ K : Set (Conj3ScatteredNormalZD.SpaceOf D), IsCompact K →
      ∃ α : S2MillerRefinements.Ω₁, K ⊆ Conj3ScatteredNormalZD.belowOf D α := by
    intro K hK
    let : OrderBot S2MillerRefinements.Ω₁ := WellFoundedLT.toOrderBot _
    let : SuccOrder S2MillerRefinements.Ω₁ := SuccOrder.ofLinearWellFoundedLT _
    have hcov : K ⊆ ⋃ α : S2MillerRefinements.Ω₁, Conj3ScatteredNormalZD.belowOf D α := fun p _ ↦
      mem_iUnion.mpr ⟨Order.succ p.level, Order.lt_succ p.level⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover (Conj3ScatteredNormalZD.belowOf D)
      (Conj3ScatteredNormalZD.isOpen_belowOf D) hcov
    obtain ⟨β, hβ⟩ := OrdinalCombinatorics.exists_bound_of_countable (t.finite_toSet.countable)
    refine ⟨β, fun p hp ↦ ?_⟩
    obtain ⟨α, hαt, hpα⟩ := mem_iUnion₂.mp (ht hp)
    exact lt_trans hpα (mem_Iio.mp (hβ hαt))
  have hpick : ∀ n : ℕ, ∃ α : S2MillerRefinements.Ω₁,
      ((OnePoint.some : Conj3ScatteredNormalZD.SpaceOf D →
          OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) ⁻¹' U n)ᶜ ⊆
        Conj3ScatteredNormalZD.belowOf D α := by
    intro n
    obtain ⟨W, hWU, hWo, hinfW⟩ := mem_nhds_iff.mp (hU.mem n)
    rw [OnePoint.isOpen_iff_of_mem hinfW] at hWo
    obtain ⟨α, hα⟩ := hcomp_bdd _ hWo.2
    exact ⟨α, fun p hp ↦ hα (fun hpW ↦ hp (hWU hpW))⟩
  choose αf hαf using hpick
  obtain ⟨β, hβ⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range αf)
  let p : Conj3ScatteredNormalZD.SpaceOf D := (⟨β, β, 0, le_rfl⟩ : Conj3ScatteredNormalZD.Point)
  have hp_in : ∀ n : ℕ, (p : OnePoint (Conj3ScatteredNormalZD.SpaceOf D)) ∈ U n := by
    intro n
    by_contra hpU
    have hlt1 : p.level < αf n := hαf n hpU
    have hlt2 : αf n < β := hβ (mem_range_self n)
    exact lt_irrefl β (hlt1.trans hlt2)
  have hcomp_p : IsCompact ({p} : Set (Conj3ScatteredNormalZD.SpaceOf D)) := isCompact_singleton
  have hopen_compl : IsOpen ({(p : OnePoint (Conj3ScatteredNormalZD.SpaceOf D))}ᶜ :
      Set (OnePoint (Conj3ScatteredNormalZD.SpaceOf D))) :=
    isClosed_singleton.isOpen_compl
  obtain ⟨n, hn⟩ := hU.mem_iff.mp (hopen_compl.mem_nhds (OnePoint.coe_ne_infty p).symm)
  exact hn (hp_in n) rfl

end HNCPClosures

/-! ### 7. `CHBouquetProfiles` -/

section CHBouquetClosures

variable (hCH : 𝔠 = Cardinal.aleph 1)

/-- Any `CHBouquet.Over hCH B` with uncountable `B` fails CCC (each copy `b` has a nonempty open
bulk disjoint from all other copies). -/
private theorem chBouquet_not_ccc {B : Type} [TopologicalSpace B]
    (hB : ¬(univ : Set B).Countable) :
    ¬(∀ S : Set (Set (CHBouquet.Over hCH B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  have hPcl : IsClosed (Conj5Complete.ports hCH) :=
    Conj5Complete.isClosed_of_subset_ports hCH Subset.rfl
  have hPne : (Conj5Complete.ports hCH)ᶜ.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    have hconn : IsPreconnected (univ : Set (Conj5Complete.Space hCH)) :=
      (Conj5Complete.isConnected_compl_finite hCH ∅ finite_empty).isPreconnected |> fun h ↦ by
        simpa only [compl_empty] using h
    obtain ⟨x, y, hxy⟩ := (inferInstance : Nontrivial (Conj5Complete.Space hCH)).exists_pair_ne
    have hcl : IsClosed ({x} : Set (Conj5Complete.Space hCH)) :=
      Conj5Complete.isClosed_of_subset_ports hCH (hemp.symm ▸ subset_univ _)
    have hop : IsOpen ({x} : Set (Conj5Complete.Space hCH)) := by
      rw [← isClosed_compl_iff]
      exact Conj5Complete.isClosed_of_subset_ports hCH (hemp.symm ▸ subset_univ _)
    obtain ⟨z, _, hzx, hzx'⟩ := hconn {x} {x}ᶜ hop hcl.isOpen_compl
      (fun w _ ↦ em (w ∈ ({x} : Set _))) ⟨x, trivial, rfl⟩ ⟨y, trivial, Ne.symm hxy⟩
    exact hzx' hzx
  obtain ⟨y₀, hy₀⟩ := hPne
  let U (b : B) : Set (CHBouquet.Over hCH B) :=
    range (PortAdjunction.bulk (B := B) (Z := B ⊕ PortBouquet.Other (CHBouquet.port hCH))
      (P := Conj5Complete.ports hCH) (attach := PortBouquet.attach B (CHBouquet.port hCH)) b)
  refine not_ccc_of_uncountable_disjoint U hB
    (fun b ↦ PortAdjunction.isOpen_range_bulk hPcl b)
    (fun b ↦ ⟨PortAdjunction.bulk b ⟨y₀, hy₀⟩, mem_range_self _⟩)
    (fun b₁ b₂ hne ↦ ?_)
  refine Set.disjoint_left.mpr ?_
  rintro _ ⟨z₁, rfl⟩ ⟨z₂, h⟩
  exact hne (by cases h; rfl)

/-- `CHBouquet.BaloghOnly hCH` fails CCC. -/
theorem chBouquetBaloghOnly_not_ccc :
    ¬(∀ S : Set (Set (CHBouquet.BaloghOnly hCH)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  chBouquet_not_ccc hCH (by
    rw [countable_univ_iff]
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, baloghDowker_cardinal_eq]
      exact Cardinal.aleph0_lt_continuum))

/-- `CHBouquet.BaloghCube hCH` fails CCC. -/
theorem chBouquetBaloghCube_not_ccc :
    ¬(∀ S : Set (Set (CHBouquet.BaloghCube hCH)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  chBouquet_not_ccc hCH (fun hc ↦ by
    have h1 : (univ : Set Balogh.Space).Countable :=
      (hc.preimage Sum.inl_injective).mono fun _ _ ↦ trivial
    rw [countable_univ_iff] at h1
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, baloghDowker_cardinal_eq]
      exact Cardinal.aleph0_lt_continuum) h1)

/-- `CHBouquet.Ordinal hCH` fails CCC. -/
theorem chBouquetOrdinal_not_ccc :
    ¬(∀ S : Set (Set (CHBouquet.Ordinal hCH)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :=
  chBouquet_not_ccc hCH (by
    rw [countable_univ_iff]
    exact not_countable_iff.mpr inferInstance)

/-- `CHBouquet.BaloghCube hCH` is not countably tight, since `CantorContinuumCube` embeds as a
closed subspace. -/
theorem chBouquetBaloghCube_not_countablyTightSpace :
    ¬CountablyTightSpace (CHBouquet.BaloghCube hCH) := by
  intro hCT
  have hPcl : ∀ s ⊆ Conj5Complete.ports hCH, IsClosed s :=
    fun _ hs ↦ Conj5Complete.isClosed_of_subset_ports hCH hs
  let emb : CantorContinuumCube → CHBouquet.BaloghCube hCH :=
    PortBouquet.base (Balogh.Space ⊕ CantorContinuumCube) (CHBouquet.port hCH) ∘ Sum.inr
  have hemb : IsClosedEmbedding emb :=
    (PortBouquet.isClosedEmbedding_base _ _ hPcl).comp IsClosedEmbedding.inr
  have hCT_cube : CountablyTightSpace CantorContinuumCube := by
    refine ⟨fun A x hx ↦ ?_⟩
    have hx' : emb x ∈ closure (emb '' A) :=
      image_closure_subset_closure_image hemb.continuous ⟨x, hx, rfl⟩
    obtain ⟨C, hCsub, hCc, hxC⟩ := CountablyTightSpace.out _ _ hx'
    refine ⟨emb ⁻¹' C, fun y hy ↦ ?_, hCc.preimage hemb.injective, ?_⟩
    · obtain ⟨a, haA, haeq⟩ := hCsub hy
      exact (hemb.injective haeq) ▸ haA
    · rw [hemb.isInducing.closure_eq_preimage_closure_image]
      have hCeq : C ⊆ emb '' (emb ⁻¹' C) := by
        intro z hzC; obtain ⟨a, _, rfl⟩ := hCsub hzC; exact ⟨a, hzC, rfl⟩
      exact closure_mono hCeq hxC
  -- `CantorContinuumCube` = `ℝ → Bool` is not countably tight
  let A : Set CantorContinuumCube := {f | {r | f r = true}.Finite}
  let topPt : CantorContinuumCube := fun _ ↦ true
  have htop : topPt ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo htopU
    obtain ⟨I, V, hVo, hsub⟩ := isOpen_pi_iff.mp hUo topPt htopU
    let f : CantorContinuumCube := fun r ↦ decide (r ∈ I)
    refine ⟨f, hsub fun i hi ↦ ?_, ?_⟩
    · have : f i = true := by simp [f, Finset.mem_coe.mp hi]
      rw [this]; exact (hVo i hi).2
    · refine I.finite_toSet.subset fun r hr ↦ ?_
      simpa [f] using hr
  obtain ⟨C, hCsub, hCc, htopC⟩ := CountablyTightSpace.out A topPt htop
  have hsupp_cnt : (⋃ f ∈ C, {r | f r = true}).Countable :=
    hCc.biUnion fun f hf ↦ (hCsub hf).countable
  have hunc : ¬(univ : Set ℝ).Countable := by
    rw [countable_univ_iff]
    exact not_countable_iff.mpr (by
      rw [← Cardinal.aleph0_lt_mk_iff, Cardinal.mk_real]
      exact Cardinal.aleph0_lt_continuum)
  have hex : ∃ r : ℝ, r ∉ ⋃ f ∈ C, {x | f x = true} := by
    by_contra! hall
    exact hunc (hsupp_cnt.mono fun r _ ↦ hall r)
  obtain ⟨r, hr⟩ := hex
  have hUo : IsOpen {f : CantorContinuumCube | f r = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply (A := fun _ : ℝ ↦ Bool) r)
  obtain ⟨f, hfr, hfC⟩ := mem_closure_iff.mp htopC _ hUo rfl
  exact hr (mem_biUnion hfC hfr)

/-- `CHBouquet.Ordinal hCH` is not limit-point compact: the shared ports form an infinite closed
discrete subspace. -/
theorem chBouquetOrdinal_not_limitPointCompact :
    ¬(∀ s : Set (CHBouquet.Ordinal hCH), s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro hLPC
  have hPcl : ∀ s ⊆ Conj5Complete.ports hCH, IsClosed s :=
    fun _ hs ↦ Conj5Complete.isClosed_of_subset_ports hCH hs
  let S : Set (CHBouquet.Ordinal hCH) :=
    range (PortBouquet.shared OmegaOne (CHBouquet.port hCH))
  have hSinf : S.Infinite := by
    have hinj : Function.Injective (PortBouquet.shared OmegaOne (CHBouquet.port hCH)) :=
      fun _ _ h ↦ by cases h; rfl
    have hOinf : Infinite (PortBouquet.Other (CHBouquet.port hCH)) := by
      have h1 : (Conj5Complete.ports hCH \ {(CHBouquet.port hCH).val}).Infinite :=
        (Conj5Complete.infinite_ports hCH).sdiff (finite_singleton _)
      let g : {x : Conj5Complete.Space hCH //
          x ∈ Conj5Complete.ports hCH \ {(CHBouquet.port hCH).val}} →
          PortBouquet.Other (CHBouquet.port hCH) :=
        fun x ↦ ⟨⟨x.val, x.property.1⟩, fun h ↦ x.property.2 (congrArg Subtype.val h)⟩
      have hginj : Function.Injective g :=
        fun a b h ↦ Subtype.ext (congrArg (fun o ↦ o.point.val) h)
      have _ : Infinite {x : Conj5Complete.Space hCH //
          x ∈ Conj5Complete.ports hCH \ {(CHBouquet.port hCH).val}} :=
        h1.to_subtype
      exact Infinite.of_injective g hginj
    exact infinite_range_of_injective hinj
  obtain ⟨x, hx⟩ := hLPC S hSinf
  -- Every subset of `S` is closed in `CHBouquet.Ordinal hCH`!
  have hclosed_sub : ∀ T ⊆ S, IsClosed T := by
    intro T hT
    have hemb : IsClosedEmbedding (PortBouquet.shared OmegaOne (CHBouquet.port hCH)) :=
      (PortAdjunction.isClosedEmbedding_spine hPcl).comp IsClosedEmbedding.inr
    have hpre : IsClosed (PortBouquet.shared OmegaOne (CHBouquet.port hCH) ⁻¹' T) :=
      isClosed_discrete _
    have himg : PortBouquet.shared OmegaOne (CHBouquet.port hCH) ''
        (PortBouquet.shared OmegaOne (CHBouquet.port hCH) ⁻¹' T) = T := by
      ext z; constructor
      · rintro ⟨q, hq, rfl⟩; exact hq
      · intro hz; obtain ⟨q, rfl⟩ := hT hz; exact ⟨q, hz, rfl⟩
    rw [← himg]
    exact hemb.isClosedMap _ hpre
  have hcl_diff : IsClosed (S \ {x}) := hclosed_sub (S \ {x}) sdiff_subset
  rw [accPt_iff_nhds] at hx
  obtain ⟨y, ⟨hy1, hy2⟩, hyne⟩ := hx (S \ {x})ᶜ (hcl_diff.isOpen_compl.mem_nhds (fun h ↦ h.2 rfl))
  exact hy1 ⟨hy2, hyne⟩

/-- `CHBouquet.Ordinal hCH` is not metacompact, since `OmegaOne` embeds as a closed subspace. -/
theorem chBouquetOrdinal_not_metacompactSpace :
    ¬MetacompactSpace (CHBouquet.Ordinal hCH) := by
  intro hMC
  have hPcl : ∀ s ⊆ Conj5Complete.ports hCH, IsClosed s :=
    fun _ hs ↦ Conj5Complete.isClosed_of_subset_ports hCH hs
  have _ : MetacompactSpace OmegaOne :=
    (PortBouquet.isClosedEmbedding_base OmegaOne (CHBouquet.port hCH) hPcl).metacompactSpace
  exact OmegaOne.not_compactSpace compactSpace_of_metacompactSpace_of_countablyCompactSpace

/-- Any `CHBouquet.Over hCH B` with nonempty `B` is of second category, since each open bulk
copy of `(Conj5Complete.ports hCH)ᶜ` is a nonempty open Baire subspace. -/
private theorem chBouquet_not_isMeagre_univ {B : Type} [TopologicalSpace B] [Nonempty B] :
    ¬IsMeagre (univ : Set (CHBouquet.Over hCH B)) := by
  obtain ⟨b₀⟩ := ‹Nonempty B›
  have hPcl : IsClosed (Conj5Complete.ports hCH) :=
    Conj5Complete.isClosed_of_subset_ports hCH Subset.rfl
  have hPne : (Conj5Complete.ports hCH)ᶜ.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    have hconn : IsPreconnected (univ : Set (Conj5Complete.Space hCH)) :=
      (Conj5Complete.isConnected_compl_finite hCH ∅ finite_empty).isPreconnected |> fun h ↦ by
        simpa only [compl_empty] using h
    obtain ⟨x, y, hxy⟩ := (inferInstance : Nontrivial (Conj5Complete.Space hCH)).exists_pair_ne
    have hcl : IsClosed ({x} : Set (Conj5Complete.Space hCH)) :=
      Conj5Complete.isClosed_of_subset_ports hCH (hemp.symm ▸ subset_univ _)
    have hop : IsOpen ({x} : Set (Conj5Complete.Space hCH)) := by
      rw [← isClosed_compl_iff]
      exact Conj5Complete.isClosed_of_subset_ports hCH (hemp.symm ▸ subset_univ _)
    obtain ⟨z, _, hzx, hzx'⟩ := hconn {x} {x}ᶜ hop hcl.isOpen_compl
      (fun w _ ↦ em (w ∈ ({x} : Set _))) ⟨x, trivial, rfl⟩ ⟨y, trivial, Ne.symm hxy⟩
    exact hzx' hzx
  let bulkMap : ↥(Conj5Complete.ports hCH)ᶜ → CHBouquet.Over hCH B :=
    PortAdjunction.bulk (attach := PortBouquet.attach B (CHBouquet.port hCH)) b₀
  have hbulk_open_emb : IsOpenEmbedding bulkMap := by
    have hcont : Continuous bulkMap := by
      have heq : bulkMap =
          PortAdjunction.copy (attach := PortBouquet.attach B (CHBouquet.port hCH)) b₀ ∘
            Subtype.val := by
        funext y; exact (PortAdjunction.copy_nonport b₀ y).symm
      rw [heq]
      exact (PortAdjunction.continuous_copy b₀).comp continuous_subtypeVal
    have hinj : Function.Injective bulkMap := fun _ _ h ↦ by cases h; rfl
    have hopen : IsOpenMap bulkMap := by
      intro U hUo
      obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
      apply PortAdjunction.isOpen_iff.mpr
      constructor
      · convert isOpen_empty (X := B ⊕ PortBouquet.Other (CHBouquet.port hCH)) using 1
        ext z; simp only [mem_preimage, mem_image, reduceCtorEq, and_false, exists_false,
            mem_empty_iff_false, bulkMap]
      · intro d
        by_cases hd : d = b₀
        · subst d
          have hpre : PortAdjunction.copy (attach := PortBouquet.attach B (CHBouquet.port hCH))
              b₀ ⁻¹' (bulkMap '' (Subtype.val ⁻¹' V)) = V ∩ (Conj5Complete.ports hCH)ᶜ := by
            ext y
            by_cases hy : y ∈ Conj5Complete.ports hCH
            · simp only [mem_preimage, mem_image, mem_inter_iff, mem_compl_iff, hy,
                not_true_eq_false,
                and_false, iff_false, not_exists, not_and]
              intro z _ h
              rw [PortAdjunction.copy_port b₀ ⟨y, hy⟩] at h
              cases h
            · simp only [mem_preimage, mem_image, mem_inter_iff, mem_compl_iff, hy,
                not_false_eq_true,
                and_true]
              rw [PortAdjunction.copy_nonport b₀ ⟨y, hy⟩]
              constructor
              · rintro ⟨z, hzV, h⟩; cases h; exact hzV
              · intro hyV; exact ⟨⟨y, hy⟩, hyV, rfl⟩
          rw [hpre]
          exact hVo.inter hPcl.isOpen_compl
        · convert isOpen_empty (X := Conj5Complete.Space hCH) using 1
          ext y
          by_cases hy : y ∈ Conj5Complete.ports hCH
          · simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
            intro z _ h
            rw [PortAdjunction.copy_port d ⟨y, hy⟩] at h
            cases h
          · simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
            intro z _ h
            rw [PortAdjunction.copy_nonport d ⟨y, hy⟩] at h
            exact hd (by cases h; rfl)
    exact IsOpenEmbedding.of_continuous_injective_isOpenMap hcont hinj hopen
  have _ : Nonempty ↥(Conj5Complete.ports hCH)ᶜ := hPne.to_subtype
  have _ : BaireSpace (Conj5Complete.Space hCH) := inferInstance
  have _ : BaireSpace ↥(Conj5Complete.ports hCH)ᶜ := hPcl.isOpen_compl.baireSpace
  exact not_isMeagre_univ_of_open_baire hbulk_open_emb

/-- `CHBouquet.BaloghOnly hCH` is of second category. -/
theorem chBouquetBaloghOnly_not_isMeagre_univ :
    ¬IsMeagre (univ : Set (CHBouquet.BaloghOnly hCH)) :=
  chBouquet_not_isMeagre_univ hCH

/-- `CHBouquet.BaloghCube hCH` is of second category. -/
theorem chBouquetBaloghCube_not_isMeagre_univ :
    ¬IsMeagre (univ : Set (CHBouquet.BaloghCube hCH)) :=
  chBouquet_not_isMeagre_univ hCH

/-- `CHBouquet.Ordinal hCH` is of second category. -/
theorem chBouquetOrdinal_not_isMeagre_univ :
    ¬IsMeagre (univ : Set (CHBouquet.Ordinal hCH)) :=
  chBouquet_not_isMeagre_univ hCH

/-- Any `CHBouquet.Over hCH B` with nonempty `B` is not sequentially discrete. -/
private theorem chBouquet_not_sequentiallyDiscreteSpace {B : Type} [TopologicalSpace B]
    [Nonempty B] : ¬SequentiallyDiscreteSpace (CHBouquet.Over hCH B) := by
  intro hSD
  obtain ⟨b₀⟩ := ‹Nonempty B›
  have hPcl : IsClosed (Conj5Complete.ports hCH) :=
    Conj5Complete.isClosed_of_subset_ports hCH Subset.rfl
  have hconn : IsPreconnected (univ : Set (Conj5Complete.Space hCH)) :=
    (Conj5Complete.isConnected_compl_finite hCH ∅ finite_empty).isPreconnected |> fun h ↦ by
      simpa only [compl_empty] using h
  obtain ⟨y₀, hy₀⟩ : (Conj5Complete.ports hCH)ᶜ.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    obtain ⟨x, y, hxy⟩ := (inferInstance : Nontrivial (Conj5Complete.Space hCH)).exists_pair_ne
    have hcl : IsClosed ({x} : Set (Conj5Complete.Space hCH)) :=
      Conj5Complete.isClosed_of_subset_ports hCH (hemp.symm ▸ subset_univ _)
    have hop : IsOpen ({x} : Set (Conj5Complete.Space hCH)) := by
      rw [← isClosed_compl_iff]
      exact Conj5Complete.isClosed_of_subset_ports hCH (hemp.symm ▸ subset_univ _)
    obtain ⟨z, _, hzx, hzx'⟩ := hconn {x} {x}ᶜ hop hcl.isOpen_compl
      (fun w _ ↦ em (w ∈ ({x} : Set _))) ⟨x, trivial, rfl⟩ ⟨y, trivial, Ne.symm hxy⟩
    exact hzx' hzx
  obtain ⟨r, hr_pos, hr_sub⟩ := Metric.isOpen_iff.mp hPcl.isOpen_compl y₀ hy₀
  have hnot_iso : ¬IsOpen ({y₀} : Set (Conj5Complete.Space hCH)) := fun hop ↦ by
    obtain ⟨y₁, hy₁⟩ := exists_ne y₀
    obtain ⟨z, _, hzx, hzx'⟩ := hconn {y₀} {y₀}ᶜ hop isClosed_singleton.isOpen_compl
      (fun w _ ↦ em (w ∈ ({y₀} : Set _))) ⟨y₀, trivial, rfl⟩ ⟨y₁, trivial, hy₁⟩
    exact hzx' hzx
  have hpick : ∀ n : ℕ, ∃ y : Conj5Complete.Space hCH,
      y ∈ Metric.ball y₀ (r / ((n : ℝ) + 1)) ∧ y ≠ y₀ := by
    intro n
    by_contra! hall
    apply hnot_iso
    have heq : ({y₀} : Set (Conj5Complete.Space hCH)) = Metric.ball y₀ (r / ((n : ℝ) + 1)) := by
      ext y; constructor
      · rintro rfl; exact Metric.mem_ball_self (by positivity)
      · intro hy; exact hall y hy
    rw [heq]; exact Metric.isOpen_ball
  choose seq hseq_ball hseq_ne using hpick
  have hlim_seq : Tendsto seq atTop (𝓝 y₀) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (r / ε)
    refine ⟨N, fun n hn ↦ ?_⟩
    have h1 : r / ((n : ℝ) + 1) < ε := by
      rw [div_lt_iff₀ (by positivity)]
      have h2 : r / ε < (n : ℝ) + 1 := lt_of_lt_of_le hN (by
        have : (N : ℝ) ≤ n := Nat.cast_le.mpr hn; linarith)
      rw [div_lt_iff₀ hε] at h2
      linarith
    exact (Metric.mem_ball.mp (hseq_ball n)).trans h1
  let copy := PortAdjunction.copy (attach := PortBouquet.attach B (CHBouquet.port hCH)) b₀
  have hlim : Tendsto (copy ∘ seq) atTop (𝓝 (copy y₀)) :=
    (PortAdjunction.continuous_copy b₀).continuousAt.tendsto.comp hlim_seq
  obtain ⟨N, hN⟩ :=
    Filter.eventually_atTop.mp (hSD.eventually_eq_of_tendsto (copy ∘ seq) (copy y₀) hlim)
  have hN_nonport : seq N ∈ (Conj5Complete.ports hCH)ᶜ := hr_sub (by
    rw [Metric.mem_ball]
    exact (Metric.mem_ball.mp (hseq_ball N)).trans_le
      (div_le_self hr_pos.le (by linarith [Nat.cast_nonneg (α := ℝ) N])))
  have heq : copy (seq N) = copy y₀ := hN N le_rfl
  dsimp only [copy] at heq
  rw [PortAdjunction.copy_nonport b₀ ⟨seq N, hN_nonport⟩,
    PortAdjunction.copy_nonport b₀ ⟨y₀, hy₀⟩] at heq
  exact hseq_ne N (by cases heq; rfl)

/-- `CHBouquet.BaloghOnly hCH` is not sequentially discrete. -/
theorem chBouquetBaloghOnly_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace (CHBouquet.BaloghOnly hCH) :=
  chBouquet_not_sequentiallyDiscreteSpace hCH

/-- `CHBouquet.BaloghCube hCH` is not sequentially discrete. -/
theorem chBouquetBaloghCube_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace (CHBouquet.BaloghCube hCH) :=
  chBouquet_not_sequentiallyDiscreteSpace hCH

/-- `CHBouquet.Ordinal hCH` is not sequentially discrete. -/
theorem chBouquetOrdinal_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace (CHBouquet.Ordinal hCH) :=
  chBouquet_not_sequentiallyDiscreteSpace hCH

/-- `CHBouquet.BaloghOnly hCH` has cardinality at least continuum. -/
theorem chBouquetBaloghOnly_not_cardinal_lt_continuum :
    ¬(#(CHBouquet.BaloghOnly hCH) < 𝔠) := by
  have hPcl : ∀ s ⊆ Conj5Complete.ports hCH, IsClosed s :=
    fun _ hs ↦ Conj5Complete.isClosed_of_subset_ports hCH hs
  have hle : 𝔠 ≤ #(CHBouquet.BaloghOnly hCH) := by
    rw [← baloghDowker_cardinal_eq]
    exact Cardinal.mk_le_of_injective
      (PortBouquet.isClosedEmbedding_base Balogh.Space (CHBouquet.port hCH) hPcl).injective
  exact not_lt.mpr hle

/-- `CHBouquet.BaloghCube hCH` does not have cardinality continuum, since `2 ^ ℝ` embeds in it. -/
theorem chBouquetBaloghCube_not_cardinal_eq_continuum :
    #(CHBouquet.BaloghCube hCH) ≠ 𝔠 := by
  have hPcl : ∀ s ⊆ Conj5Complete.ports hCH, IsClosed s :=
    fun _ hs ↦ Conj5Complete.isClosed_of_subset_ports hCH hs
  have hinj : Function.Injective
      (PortBouquet.base (Balogh.Space ⊕ CantorContinuumCube) (CHBouquet.port hCH) ∘ Sum.inr) :=
    ((PortBouquet.isClosedEmbedding_base _ _ hPcl).comp IsClosedEmbedding.inr).injective
  have h2c : 2 ^ 𝔠 ≤ #(CHBouquet.BaloghCube hCH) := by
    have hcube : #CantorContinuumCube = 2 ^ 𝔠 := by
      change #(ℝ → Bool) = 2 ^ 𝔠
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_real]
      simp only [Cardinal.lift_eq_id, id_eq]
    rw [← hcube]
    exact Cardinal.mk_le_of_injective hinj
  exact (lt_of_lt_of_le (Cardinal.cantor 𝔠) h2c).ne'

/-- `CHBouquet.BaloghCube hCH` does not have cardinality less than continuum. -/
theorem chBouquetBaloghCube_not_cardinal_lt_continuum :
    ¬(#(CHBouquet.BaloghCube hCH) < 𝔠) := by
  have hPcl : ∀ s ⊆ Conj5Complete.ports hCH, IsClosed s :=
    fun _ hs ↦ Conj5Complete.isClosed_of_subset_ports hCH hs
  have hinj : Function.Injective
      (PortBouquet.base (Balogh.Space ⊕ CantorContinuumCube) (CHBouquet.port hCH) ∘ Sum.inr) :=
    ((PortBouquet.isClosedEmbedding_base _ _ hPcl).comp IsClosedEmbedding.inr).injective
  have h2c : 2 ^ 𝔠 ≤ #(CHBouquet.BaloghCube hCH) := by
    have hcube : #CantorContinuumCube = 2 ^ 𝔠 := by
      change #(ℝ → Bool) = 2 ^ 𝔠
      rw [Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_real]
      simp only [Cardinal.lift_eq_id, id_eq]
    rw [← hcube]
    exact Cardinal.mk_le_of_injective hinj
  exact not_lt.mpr ((Cardinal.cantor 𝔠).le.trans h2c)

end CHBouquetClosures

end TopologyByExample.MainClosures
