/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov

This file was written by Antigravity (Google's Gemini 4 Neon) working under
the direction of Evgenii Pavlov.
-/
import TopologyByExample.OpenProblems.CompactProfiles

/-!
# Cone equivalences between disconnected and connected sequentially compact compacta
(`TBE-OP-5827` ↔ `TBE-OP-5826`, `TBE-OP-5845` ↔ `TBE-OP-5844`, `TBE-OP-5848` ↔ `TBE-OP-5847`)

This module proves in ZFC three connected-vs-disconnected equivalences among compact Hausdorff
profiles of cardinality `> 𝔠` that are sequentially compact and not completely normal:

1. `op5827_iff_op5826` (`TBE-OP-5827` ↔ `TBE-OP-5826`): non-separable, ccc, countably tight.
2. `op5845_iff_op5844` (`TBE-OP-5845` ↔ `TBE-OP-5844`): separable, countably tight,
   not hereditarily separable.
3. `op5848_iff_op5847` (`TBE-OP-5848` ↔ `TBE-OP-5847`): hereditarily separable.

In every case:
- **Connected → disconnected (`X ↦ X ⊕ Unit`)**: adjoining an isolated point preserves compactness,
  Hausdorffness, cardinality `> 𝔠`, separability and non-separability, ccc, countable tightness,
  sequential compactness, failure of complete normality, and hereditary separability (and its
  negation). Because `X` is connected and nontrivial (`#X > 𝔠`), `X ⊕ Unit` is neither connected
  nor zero-dimensional.
- **Disconnected → connected (`X ↦ Cone X := (X × I) / (X × {0})`)**: collapsing `X × {0}` to a
  single apex produces a compact Hausdorff path-connected space containing a closed copy
  `X × {1}` of `X` (preserving `# > 𝔠`, `¬SeparableSpace`, `¬CompletelyNormalSpace`, and
  `¬HereditarilySeparableSpace`), while preserving ccc (via a countable basis of `I`),
  separability, countable tightness (using the product theorem away from the apex and the
  countable collar basis at the apex), sequential compactness, and hereditary separability
  (via the product theorem for hereditarily separable × second-countable spaces and continuous
  quotient surjections).
-/

open Filter Set Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesConeEquiv2

open TopologyByExample
open TopologyByExample.OpenProblems.CompactProfiles

/-! ## General helper lemmas -/

section Helpers

/-- Product of a countably tight space and a first-countable space has countable tightness. -/
private theorem countablyTightSpace_prod_of_firstCountable {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyTightSpace X] [FirstCountableTopology Y] :
    CountablyTightSpace (X × Y) := by
  refine ⟨fun A ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨V, hV⟩ := exists_antitone_basis (𝓝 y)
  have hxcl : ∀ n : ℕ, x ∈ closure {x' : X | ∃ y' ∈ V n, (x', y') ∈ A} := by
    intro n
    rw [mem_closure_iff]
    intro U hUo hxU
    have hnhds : U ×ˢ V n ∈ 𝓝 (x, y) :=
      prod_mem_nhds (hUo.mem_nhds hxU) (hV.mem n)
    obtain ⟨⟨x', y'⟩, ⟨hx'U, hy'V⟩, hmemA⟩ := mem_closure_iff_nhds.mp hxy _ hnhds
    exact ⟨x', hx'U, y', hy'V, hmemA⟩
  choose C hCsub hCcnt hxC using fun n : ℕ ↦
    CountablyTightSpace.out {x' : X | ∃ y' ∈ V n, (x', y') ∈ A} x (hxcl n)
  let pick : ∀ (n : ℕ) (x' : C n), Y := fun n x' ↦ (hCsub n x'.prop).choose
  have hpick_mem : ∀ (n : ℕ) (x' : C n), pick n x' ∈ V n ∧ (x'.val, pick n x') ∈ A :=
    fun n x' ↦ (hCsub n x'.prop).choose_spec
  let D : Set (X × Y) := ⋃ n : ℕ, (fun x' : C n ↦ (x'.val, pick n x')) '' univ
  refine ⟨D, ?_, ?_, ?_⟩
  · rintro _ ⟨_, ⟨n, rfl⟩, x', -, rfl⟩
    exact (hpick_mem n x').2
  · refine countable_iUnion fun n ↦ ?_
    have : Countable (C n) := (hCcnt n).to_subtype
    exact countable_univ.image _
  · rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, G, hG, hUG⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hVnG⟩ := hV.mem_iff.mp hG
    obtain ⟨x', hx'U₀, hx'C⟩ := mem_closure_iff.mp (hxC n) U₀ hU₀o hxU₀
    refine ⟨(x', pick n ⟨x', hx'C⟩), ?_, ?_⟩
    · exact hUG ⟨hU₀U hx'U₀, hVnG (hpick_mem n ⟨x', hx'C⟩).1⟩
    · exact mem_iUnion.mpr ⟨n, ⟨x', hx'C⟩, trivial, rfl⟩

/-- Product of two sequentially compact spaces is sequentially compact. -/
private theorem seqCompactSpace_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] [SeqCompactSpace Y] : SeqCompactSpace (X × Y) := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨a, -, φ, hφ, hlim₁⟩ := isSeqCompact_univ (x := fun n ↦ (u n).1)
    (fun _ ↦ trivial)
  obtain ⟨b, -, ψ, hψ, hlim₂⟩ := isSeqCompact_univ (x := fun n ↦ (u (φ n)).2)
    (fun _ ↦ trivial)
  refine ⟨(a, b), trivial, φ ∘ ψ, hφ.comp hψ, ?_⟩
  rw [nhds_prod_eq, tendsto_prod_iff']
  exact ⟨hlim₁.comp hψ.tendsto_atTop, hlim₂⟩

/-- Every continuous surjective image of a sequentially compact space is sequentially compact. -/
private theorem seqCompactSpace_of_surjective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] {f : X → Y} (hf : Continuous f) (hsurj : Function.Surjective f) :
    SeqCompactSpace Y := by
  refine ⟨fun u _ ↦ ?_⟩
  choose g hg using fun n ↦ hsurj (u n)
  obtain ⟨a, -, φ, hφ, hlim⟩ := isSeqCompact_univ (x := g) (fun _ ↦ trivial)
  refine ⟨f a, trivial, φ, hφ, ?_⟩
  have hcomp : (u ∘ φ) = f ∘ (g ∘ φ) := by
    funext n
    exact (hg (φ n)).symm
  rw [hcomp]
  exact (hf.tendsto a).comp hlim

/-- Complete normality passes backwards along topological embeddings. -/
private theorem completelyNormalSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompletelyNormalSpace Y] {f : X → Y} (hf : IsEmbedding f) :
    CompletelyNormalSpace X := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  have h1 : Disjoint (closure (f '' A)) (f '' B) := by
    rw [Set.disjoint_left]
    rintro _ hyA ⟨b, hbB, rfl⟩
    have hbcl : b ∈ closure A := by
      rw [hf.isInducing.closure_eq_preimage_closure_image]
      exact hyA
    exact Set.disjoint_left.mp hAB hbcl hbB
  have h2 : Disjoint (f '' A) (closure (f '' B)) := by
    rw [Set.disjoint_left]
    rintro _ ⟨a, haA, rfl⟩ hyB
    have hacl : a ∈ closure B := by
      rw [hf.isInducing.closure_eq_preimage_closure_image]
      exact hyB
    exact Set.disjoint_left.mp hBA haA hacl
  have hdisj := CompletelyNormalSpace.completely_normal h1 h2
  rw [Filter.disjoint_iff] at hdisj ⊢
  rcases hdisj with ⟨U, hU, V, hV, hUV⟩
  obtain ⟨U₀, hU₀o, hAU₀, hU₀U⟩ := mem_nhdsSet_iff_exists.mp hU
  obtain ⟨V₀, hV₀o, hBV₀, hV₀V⟩ := mem_nhdsSet_iff_exists.mp hV
  refine ⟨f ⁻¹' U₀, (hU₀o.preimage hf.continuous).mem_nhdsSet.mpr (image_subset_iff.mp hAU₀),
    f ⁻¹' V₀, (hV₀o.preimage hf.continuous).mem_nhdsSet.mpr (image_subset_iff.mp hBV₀), ?_⟩
  rw [Set.disjoint_left]
  intro x hxU hxV
  exact Set.disjoint_left.mp hUV (hU₀U hxU) (hV₀V hxV)

/-- Hereditary separability passes backwards along topological embeddings. -/
private theorem hereditarilySeparableSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [HereditarilySeparableSpace Y] {f : X → Y} (hf : IsEmbedding f) :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  have hsep : SeparableSpace (f '' S) := HereditarilySeparableSpace.out (f '' S)
  obtain ⟨D, hDcnt, hDdense⟩ := @exists_countable_dense (f '' S) _ hsep
  let g : (f '' S) → S := fun p ↦ ⟨p.prop.choose, p.prop.choose_spec.1⟩
  have hfg : ∀ p : (f '' S), f (g p).val = p.val := fun p ↦ p.prop.choose_spec.2
  refine ⟨⟨g '' D, hDcnt.image g, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro W hWo ⟨⟨x, hxS⟩, hxW⟩
  obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.mp hWo
  obtain ⟨V, hVo, hVeq⟩ := hf.isInducing.isOpen_iff.mp hW₀o
  have hV'o : IsOpen ((Subtype.val : (f '' S) → Y) ⁻¹' V) := hVo.preimage continuous_subtypeVal
  have hxV : f x ∈ V := by rwa [← mem_preimage, hVeq]
  obtain ⟨d, hdV, hdD⟩ := dense_iff_inter_open.mp hDdense _ hV'o ⟨⟨f x, x, hxS, rfl⟩, hxV⟩
  refine ⟨g d, ?_, d, hdD, rfl⟩
  change (g d).val ∈ W₀
  rw [← hVeq, mem_preimage, hfg d]
  exact hdV

/-- Hereditary separability passes forward along continuous surjections. -/
private theorem hereditarilySeparableSpace_of_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [HereditarilySeparableSpace X] {f : X → Y}
    (hf : Continuous f) (hsurj : Function.Surjective f) :
    HereditarilySeparableSpace Y := by
  refine ⟨fun T ↦ ?_⟩
  have : SeparableSpace (f ⁻¹' T) := HereditarilySeparableSpace.out (f ⁻¹' T)
  let g : (f ⁻¹' T) → T := fun a ↦ ⟨f a.val, a.prop⟩
  have hg_cont : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hg_surj : Function.Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hsurj y
    exact ⟨⟨x, hy⟩, rfl⟩
  exact hg_surj.denseRange.separableSpace hg_cont

/-- Product of a hereditarily separable space and a second-countable space is hereditarily
separable. -/
private theorem hereditarilySeparableSpace_prod_of_secondCountable {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [HereditarilySeparableSpace X] [SecondCountableTopology Y] :
    HereditarilySeparableSpace (X × Y) := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨ℬ, hℬcnt, -, hℬ⟩ := exists_countable_basis Y
  have : Countable ℬ := hℬcnt.to_subtype
  let proj : ℬ → Set X := fun B ↦ {x : X | ∃ y ∈ B.val, (x, y) ∈ S}
  have hsep : ∀ B : ℬ, SeparableSpace (proj B) :=
    fun B ↦ HereditarilySeparableSpace.out (proj B)
  have hexD : ∀ B : ℬ, ∃ D : Set (proj B), D.Countable ∧ Dense D :=
    fun B ↦ @exists_countable_dense (proj B) _ (hsep B)
  choose D hDcnt hDdense using hexD
  let pick : ∀ (B : ℬ) (d : D B), Y := fun B d ↦ d.val.prop.choose
  have hpick : ∀ (B : ℬ) (d : D B), pick B d ∈ B.val ∧ (d.val.val, pick B d) ∈ S :=
    fun B d ↦ d.val.prop.choose_spec
  let E : Set S :=
    ⋃ B : ℬ, (fun d : D B ↦ (⟨(d.val.val, pick B d), (hpick B d).2⟩ : S)) '' univ
  refine ⟨⟨E, ?_, ?_⟩⟩
  · refine countable_iUnion fun B ↦ ?_
    have : Countable (D B) := (hDcnt B).to_subtype
    exact countable_univ.image _
  · rw [dense_iff_inter_open]
    intro W hWo ⟨⟨⟨x, y⟩, hxyS⟩, hxyW⟩
    obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.mp hWo
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := isOpen_prod_iff.mp hW₀o x y hxyW
    obtain ⟨B₀, hB₀ℬ, hyB₀, hB₀V⟩ := hℬ.exists_subset_of_mem_open hyV hVo
    let B : ℬ := ⟨B₀, hB₀ℬ⟩
    have hxB : x ∈ proj B := ⟨y, hyB₀, hxyS⟩
    have hUo' : IsOpen ((Subtype.val : proj B → X) ⁻¹' U) := hUo.preimage continuous_subtypeVal
    obtain ⟨d, hdU, hdD⟩ := dense_iff_inter_open.mp (hDdense B) _ hUo' ⟨⟨x, hxB⟩, hxU⟩
    let p : S := ⟨(d.val, pick B ⟨d, hdD⟩), (hpick B ⟨d, hdD⟩).2⟩
    refine ⟨p, ?_, ?_⟩
    · exact hUV ⟨hdU, hB₀V (hpick B ⟨d, hdD⟩).1⟩
    · exact mem_iUnion.mpr ⟨B, ⟨d, hdD⟩, trivial, rfl⟩

/-- `X ⊕ Unit` inherits countable tightness from `X`. -/
private theorem countablyTightSpace_sum_unit {X : Type*} [TopologicalSpace X]
    [CountablyTightSpace X] : CountablyTightSpace (X ⊕ Unit) := by
  have hisOpen_inr : IsOpen ({Sum.inr ()} : Set (X ⊕ Unit)) := by
    have heq : ({Sum.inr ()} : Set (X ⊕ Unit)) = Sum.inr '' univ := by
      ext z; rcases z with x | ⟨⟩ <;> simp
    rw [heq]; exact isOpenMap_inr univ isOpen_univ
  refine ⟨fun A z hz ↦ ?_⟩
  cases z with
  | inr u =>
    cases u
    have hmem : Sum.inr () ∈ A := by
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hz {Sum.inr ()} hisOpen_inr rfl
      exact mem_singleton_iff.mp hw1 ▸ hw2
    exact ⟨{Sum.inr ()}, singleton_subset_iff.mpr hmem,
      countable_singleton _, subset_closure rfl⟩
  | inl x =>
    have hxcl : x ∈ closure (Sum.inl ⁻¹' A) := by
      rw [mem_closure_iff]
      intro U hUo hxU
      obtain ⟨w, ⟨y, hyU, rfl⟩, hwA⟩ := mem_closure_iff.mp hz (Sum.inl '' U)
        (isOpenMap_inl U hUo) ⟨x, hxU, rfl⟩
      exact ⟨y, hyU, hwA⟩
    obtain ⟨C, hCA, hCcnt, hxC⟩ := CountablyTightSpace.out (Sum.inl ⁻¹' A) x hxcl
    exact ⟨Sum.inl '' C, image_subset_iff.mpr hCA, hCcnt.image Sum.inl,
      image_closure_subset_closure_image continuous_inl ⟨x, hxC, rfl⟩⟩

/-- `X ⊕ Unit` inherits sequential compactness from `X`. -/
private theorem seqCompactSpace_sum_unit {X : Type*} [TopologicalSpace X]
    [SeqCompactSpace X] : SeqCompactSpace (X ⊕ Unit) := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hinf : (u ⁻¹' range Sum.inl).Infinite
  · have hne_n : ∀ k : ℕ, ∃ n ≥ k, ∃ x : X, u n = Sum.inl x := fun k ↦ by
      obtain ⟨n, hn, hge⟩ := hinf.exists_gt k
      rcases hn with ⟨x, hx⟩
      exact ⟨n, le_of_lt hge, x, hx.symm⟩
    let idx : ℕ → ℕ := Nat.rec (hne_n 0).choose fun _ prev ↦ (hne_n (prev + 1)).choose
    have hidx_strict : StrictMono idx := strictMono_nat_of_lt_succ fun n ↦
      Nat.lt_of_succ_le (hne_n (idx n + 1)).choose_spec.1
    have hidx_mem : ∀ n, ∃ x : X, u (idx n) = Sum.inl x := fun n ↦ by
      cases n with
      | zero => exact (hne_n 0).choose_spec.2
      | succ m => exact (hne_n (idx m + 1)).choose_spec.2
    choose v hv using hidx_mem
    obtain ⟨a, -, ψ, hψ, hlim⟩ := isSeqCompact_univ (x := v) (fun _ ↦ trivial)
    refine ⟨Sum.inl a, trivial, idx ∘ ψ, hidx_strict.comp hψ, ?_⟩
    have hcomp : u ∘ (idx ∘ ψ) = Sum.inl ∘ (v ∘ ψ) := by
      funext n; exact hv (ψ n)
    rw [hcomp]
    exact (continuous_inl.tendsto a).comp hlim
  · rw [Set.not_infinite] at hinf
    obtain ⟨N, hN⟩ := hinf.bddAbove
    refine ⟨Sum.inr (), trivial, fun k ↦ N + 1 + k,
      strictMono_nat_of_lt_succ (fun _ ↦ by omega),
      tendsto_const_nhds.congr fun k ↦ ?_⟩
    cases hu : u (N + 1 + k) with
    | inl x =>
      have hle : N + 1 + k ≤ N := hN ⟨x, hu.symm⟩
      omega
    | inr u₀ => cases u₀; exact hu.symm

/-- `X ⊕ Unit` inherits ccc from `X`. -/
private theorem ccc_sum_unit {X : Type*} [TopologicalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (X ⊕ Unit)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hSo hSdisj
  let S₁ : Set (Set (X ⊕ Unit)) := {U ∈ S | (Sum.inl ⁻¹' U).Nonempty}
  let S₂ : Set (Set (X ⊕ Unit)) := {U ∈ S | Sum.inl ⁻¹' U = ∅}
  have hSsub : S ⊆ S₁ ∪ S₂ := fun U hUS ↦ by
    by_cases h : (Sum.inl ⁻¹' U).Nonempty
    · exact Or.inl ⟨hUS, h⟩
    · exact Or.inr ⟨hUS, Set.not_nonempty_iff_eq_empty.mp h⟩
  have hS₂cnt : S₂.Countable := by
    refine Set.Subsingleton.countable fun U hU V hV ↦ ?_
    by_contra hne
    obtain ⟨z, hzU⟩ := (hSo U hU.1).2
    obtain ⟨w, hwV⟩ := (hSo V hV.1).2
    cases z with
    | inl x =>
      have : x ∈ (∅ : Set X) := hU.2 ▸ hzU
      exact this
    | inr u =>
      cases u
      cases w with
      | inl y =>
        have : y ∈ (∅ : Set X) := hV.2 ▸ hwV
        exact this
      | inr v =>
        cases v
        exact Set.disjoint_left.mp (hSdisj hU.1 hV.1 hne) hzU hwV
  have hS₁cnt : S₁.Countable := by
    let f : Set (X ⊕ Unit) → Set X := fun U ↦ Sum.inl ⁻¹' U
    have hTcnt : (f '' S₁).Countable := hccc (f '' S₁)
      (by
        rintro _ ⟨U, hU, rfl⟩
        exact ⟨(hSo U hU.1).1.preimage continuous_inl, hU.2⟩)
      (by
        rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg f h)
        change Disjoint (Sum.inl ⁻¹' U) (Sum.inl ⁻¹' V)
        exact (hSdisj hU.1 hV.1 hUV).preimage Sum.inl)
    have hinj : InjOn f S₁ := by
      intro U hU V hV hEq
      change Sum.inl ⁻¹' U = Sum.inl ⁻¹' V at hEq
      by_contra hne
      obtain ⟨x, hxU⟩ := hU.2
      have hxV : x ∈ Sum.inl ⁻¹' V := hEq ▸ hxU
      exact Set.disjoint_left.mp (hSdisj hU.1 hV.1 hne) hxU hxV
    have : Countable (f '' S₁) := hTcnt.to_subtype
    have : Countable S₁ := Function.Injective.countable
      (f := fun U : S₁ ↦ (⟨f U.val, ⟨U.val, U.prop, rfl⟩⟩ : f '' S₁))
      (fun U V h ↦ Subtype.ext (hinj U.prop V.prop (congrArg Subtype.val h)))
    exact Set.to_countable S₁
  exact (hS₁cnt.union hS₂cnt).mono hSsub

/-- `X ⊕ Unit` inherits hereditary separability from `X`. -/
private theorem hereditarilySeparableSpace_sum_unit {X : Type*} [TopologicalSpace X]
    [HereditarilySeparableSpace X] : HereditarilySeparableSpace (X ⊕ Unit) := by
  refine ⟨fun S ↦ ?_⟩
  have hsepX : SeparableSpace (Sum.inl ⁻¹' S : Set X) :=
    HereditarilySeparableSpace.out (Sum.inl ⁻¹' S)
  obtain ⟨D₁, hD₁cnt, hD₁dense⟩ := @exists_countable_dense (Sum.inl ⁻¹' S) _ hsepX
  let E₁ : Set S := (fun a : (Sum.inl ⁻¹' S : Set X) ↦ (⟨Sum.inl a.val, a.prop⟩ : S)) '' D₁
  by_cases hpt : Sum.inr () ∈ S
  · let E : Set S := insert ⟨Sum.inr (), hpt⟩ E₁
    refine ⟨⟨E, (hD₁cnt.image _).insert _, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro W hWo ⟨⟨z, hzS⟩, hzW⟩
    obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.mp hWo
    cases z with
    | inr u =>
      cases u
      exact ⟨⟨Sum.inr (), hpt⟩, hzW, Or.inl rfl⟩
    | inl x =>
      have hUo : IsOpen ((Subtype.val : (Sum.inl ⁻¹' S : Set X) → X) ⁻¹' (Sum.inl ⁻¹' W₀)) :=
        (hW₀o.preimage continuous_inl).preimage continuous_subtypeVal
      obtain ⟨a, haW, haD⟩ := dense_iff_inter_open.mp hD₁dense _ hUo ⟨⟨x, hzS⟩, hzW⟩
      exact ⟨⟨Sum.inl a.val, a.prop⟩, haW, Or.inr ⟨a, haD, rfl⟩⟩
  · refine ⟨⟨E₁, hD₁cnt.image _, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro W hWo ⟨⟨z, hzS⟩, hzW⟩
    obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.mp hWo
    cases z with
    | inr u =>
      cases u
      exact (hpt hzS).elim
    | inl x =>
      have hUo : IsOpen ((Subtype.val : (Sum.inl ⁻¹' S : Set X) → X) ⁻¹' (Sum.inl ⁻¹' W₀)) :=
        (hW₀o.preimage continuous_inl).preimage continuous_subtypeVal
      obtain ⟨a, haW, haD⟩ := dense_iff_inter_open.mp hD₁dense _ hUo ⟨⟨x, hzS⟩, hzW⟩
      exact ⟨⟨Sum.inl a.val, a.prop⟩, haW, ⟨a, haD, rfl⟩⟩

/-- If `X` is `T2`, connected, and nontrivial, then `X ⊕ Unit` is neither zero-dimensional nor
preconnected. -/
private theorem not_zeroDim_and_not_preconnected_sum_unit {X : Type*} [TopologicalSpace X]
    [T2Space X] [Nontrivial X] (hconn : PreconnectedSpace X) :
    ¬ZeroDimensionalSpace (X ⊕ Unit) ∧ ¬PreconnectedSpace (X ⊕ Unit) := by
  constructor
  · intro hZD
    obtain ⟨x₁, x₂, hne⟩ := exists_pair_ne X
    obtain ⟨U, ⟨hUcl, hx₁U⟩, hUsub⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp hZD (Sum.inl x₁)).mem_iff.mp
      ((isClosed_singleton (x := Sum.inl x₂)).isOpen_compl.mem_nhds
        (by simpa using hne))
    let V : Set X := Sum.inl ⁻¹' U
    have hVcl : IsClopen V := hUcl.preimage continuous_inl
    rcases (preconnectedSpace_iff_clopen.mp hconn) V hVcl with hV0 | hV1
    · have : x₁ ∈ (∅ : Set X) := hV0 ▸ hx₁U
      exact this
    · have hx₂V : x₂ ∈ V := hV1 ▸ mem_univ x₂
      exact hUsub hx₂V rfl
  · intro hpc
    have hcl : IsClopen (range (Sum.inl : X → X ⊕ Unit)) :=
      ⟨isClosed_range_inl, isOpen_range_inl⟩
    rcases (preconnectedSpace_iff_clopen.mp hpc) _ hcl with h0 | h1
    · have : Sum.inl (Classical.arbitrary X) ∈ (∅ : Set (X ⊕ Unit)) := h0 ▸ ⟨_, rfl⟩
      exact this
    · have : Sum.inr () ∈ range (Sum.inl : X → X ⊕ Unit) := h1 ▸ mem_univ _
      rcases this with ⟨_, h⟩
      exact absurd h (by simp)

/-- Any type with cardinality `> 𝔠` is nontrivial. -/
private theorem nontrivial_of_not_card_le_continuum {X : Type} (hcard : ¬(#X ≤ 𝔠)) :
    Nontrivial X := by
  by_contra h
  rw [not_nontrivial_iff_subsingleton] at h
  have h1 : #X ≤ 1 := Cardinal.le_one_iff_subsingleton.mpr h
  exact hcard (le_trans h1 (le_trans (le_of_lt Cardinal.one_lt_aleph0)
    Cardinal.aleph0_le_continuum))

/-- `SeparableSpace (X ⊕ Unit)` implies `SeparableSpace X`. -/
private theorem separableSpace_of_sum_unit {X : Type*} [TopologicalSpace X]
    (hsep : SeparableSpace (X ⊕ Unit)) : SeparableSpace X := by
  obtain ⟨D, hDcnt, hDdense⟩ := @exists_countable_dense (X ⊕ Unit) _ hsep
  refine ⟨⟨Sum.inl ⁻¹' D, hDcnt.preimage Sum.inl_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨z, ⟨y, hyU, rfl⟩, hzD⟩ :=
    dense_iff_inter_open.mp hDdense (Sum.inl '' U) (isOpenMap_inl U hUo) ⟨Sum.inl x, x, hxU, rfl⟩
  exact ⟨y, hyU, hzD⟩

end Helpers

/-! ## The topological cone `Cone X := (X × I) / (X × {0})` -/

section Cone

/-- Equivalence relation on `X × I` collapsing `X × {0}` to a single apex. -/
private def coneSetoid (X : Type*) : Setoid (X × I) where
  r p q := p = q ∨ (p.2 = 0 ∧ q.2 = 0)
  iseqv := ⟨fun _ ↦ Or.inl rfl,
    fun {p q} h ↦ h.elim (fun he ↦ Or.inl he.symm) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h2, h1⟩),
    fun {p q r} h1 h2 ↦ by
      rcases h1 with rfl | ⟨hp, hq⟩
      · exact h2
      · rcases h2 with rfl | ⟨_, hr⟩
        · exact Or.inr ⟨hp, hq⟩
        · exact Or.inr ⟨hp, hr⟩⟩

/-- The topological cone over `X`, collapsing `X × {0}` to a single point. -/
private def Cone (X : Type*) : Type _ := Quotient (coneSetoid X)

private instance instTopCone (X : Type*) [TopologicalSpace X] : TopologicalSpace (Cone X) :=
  inferInstanceAs (TopologicalSpace (Quotient (coneSetoid X)))

/-- The quotient projection `X × I → Cone X`. -/
private def coneMk {X : Type*} (p : X × I) : Cone X := Quotient.mk (coneSetoid X) p

/-- The apex of `Cone X`, defined whenever `X` is nonempty. -/
private noncomputable def coneApex {X : Type*} [Nonempty X] : Cone X :=
  coneMk (Classical.arbitrary X, 0)

variable {X : Type*}

private lemma surjective_coneMk : Function.Surjective (coneMk (X := X)) := Quotient.mk_surjective

private lemma coneMk_zero_eq [Nonempty X] (x : X) : coneMk (x, 0) = coneApex :=
  Quotient.sound (Or.inr ⟨rfl, rfl⟩)

private lemma coneMk_eq_iff {p q : X × I} :
    coneMk p = coneMk q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0) :=
  Quotient.eq (r := coneSetoid X)

/-- For `ε > 0`, the open collar `{t : I | (t : ℝ) < ε}` gives an open neighbourhood of the apex. -/
private def coneCollar (ε : ℝ) : Set (Cone X) :=
  coneMk '' (univ ×ˢ {t : I | (t : ℝ) < ε})

private lemma preimage_coneCollar {ε : ℝ} (hε : 0 < ε) :
    coneMk ⁻¹' (coneCollar (X := X) ε) = univ ×ˢ {t : I | (t : ℝ) < ε} := by
  ext ⟨x, t⟩
  constructor
  · rintro ⟨⟨x', t'⟩, ⟨-, ht'⟩, hEq⟩
    rcases coneMk_eq_iff.mp hEq with h | ⟨_, ht0⟩
    · cases h
      exact ⟨trivial, ht'⟩
    · refine ⟨trivial, ?_⟩
      change (t : ℝ) < ε
      have htv : (t : ℝ) = 0 := congrArg Subtype.val ht0
      rw [htv]
      exact hε
  · intro h
    exact ⟨(x, t), h, rfl⟩

private lemma apex_mem_coneCollar [Nonempty X] {ε : ℝ} (hε : 0 < ε) :
    coneApex ∈ coneCollar (X := X) ε :=
  ⟨(Classical.arbitrary X, 0), ⟨trivial, hε⟩, rfl⟩

variable [TopologicalSpace X]

private lemma continuous_coneMk : Continuous (coneMk (X := X)) := continuous_quot_mk

/-- Any open subset of `X × I` disjoint from `X × {0}` is saturated and descends to an open
subset of `Cone X`. -/
private lemma isOpen_image_coneMk_of_disjoint_base {S : Set (X × I)} (hSo : IsOpen S)
    (hdisj : ∀ p ∈ S, p.2 ≠ 0) : IsOpen (coneMk '' S) := by
  have hpre : coneMk ⁻¹' (coneMk '' S) = S := by
    ext p
    constructor
    · rintro ⟨q, hqS, hqp⟩
      rcases coneMk_eq_iff.mp hqp with rfl | ⟨hq0, _⟩
      · exact hqS
      · exact absurd hq0 (hdisj q hqS)
    · intro hpS
      exact ⟨p, hpS, rfl⟩
  change IsOpen (coneMk ⁻¹' (coneMk '' S))
  rw [hpre]
  exact hSo

private lemma isOpen_coneCollar {ε : ℝ} (hε : 0 < ε) : IsOpen (coneCollar (X := X) ε) := by
  change IsOpen (coneMk (X := X) ⁻¹' coneCollar (X := X) ε)
  rw [preimage_coneCollar hε]
  exact (isOpen_univ (X := X)).prod ((isOpen_Iio (a := ε)).preimage continuous_subtypeVal)

/-- Tube lemma at the apex: when `X` is compact, every open neighbourhood of `coneApex` contains
`coneCollar (1 / (n + 1))` for some `n : ℕ`. -/
private lemma exists_coneCollar_subset [CompactSpace X] [Nonempty X] {U : Set (Cone X)}
    (hUo : IsOpen U) (hap : coneApex ∈ U) :
    ∃ n : ℕ, coneCollar (X := X) (1 / ((n : ℝ) + 1)) ⊆ U := by
  have hWo : IsOpen (coneMk ⁻¹' U) := hUo.preimage continuous_coneMk
  have hpoint : ∀ x : X, ∃ (G : Set X) (ε : ℝ), IsOpen G ∧ x ∈ G ∧ 0 < ε ∧
      G ×ˢ {t : I | (t : ℝ) < ε} ⊆ coneMk ⁻¹' U := by
    intro x
    have hx0 : (x, (0 : I)) ∈ coneMk ⁻¹' U := by
      change coneMk (x, 0) ∈ U
      rw [coneMk_zero_eq]
      exact hap
    obtain ⟨G, H, hGo, hHo, hxG, h0H, hGH⟩ := isOpen_prod_iff.mp hWo x 0 hx0
    have hHnhds : H ∈ 𝓝 (0 : I) := hHo.mem_nhds h0H
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hHnhds
    refine ⟨G, ε, hGo, hxG, hε, ?_⟩
    rintro ⟨x', t⟩ ⟨hx'G, htε⟩
    refine hGH ⟨hx'G, hball ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, show ((0 : I) : ℝ) = 0 from rfl,
      sub_zero, abs_of_nonneg t.prop.1]
    exact htε
  choose G ε hGo hxG hε hsub using hpoint
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover G hGo
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxG x⟩)
  let δ : ℝ := F.inf' (by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    have hx := hFcov (mem_univ (Classical.arbitrary X))
    simp [h] at hx) ε
  have hδ : 0 < δ := (Finset.lt_inf'_iff _).mpr fun x _ ↦ hε x
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n, ?_⟩
  rintro _ ⟨⟨x, t⟩, ⟨-, ht⟩, rfl⟩
  obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.mp (hFcov (mem_univ x))
  have hδy : δ ≤ ε y := Finset.inf'_le ε hyF
  have ht' : (t : ℝ) < 1 / ((n : ℝ) + 1) := ht
  exact hsub y ⟨hxy, lt_of_lt_of_le (lt_trans ht' hn) hδy⟩

private lemma compactSpace_cone [CompactSpace X] : CompactSpace (Cone X) := by
  constructor
  rw [← surjective_coneMk.range_eq]
  exact isCompact_range continuous_coneMk

private lemma t2Space_cone [T2Space X] : T2Space (Cone X) := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨⟨x₁, t₁⟩, rfl⟩ := surjective_coneMk a
  obtain ⟨⟨x₂, t₂⟩, rfl⟩ := surjective_coneMk b
  by_cases ht₁ : t₁ = 0
  · subst ht₁
    have ht₂ : t₂ ≠ 0 := fun h ↦ hab (coneMk_eq_iff.mpr (Or.inr ⟨rfl, h⟩))
    have ht₂pos : (0 : ℝ) < (t₂ : ℝ) := lt_of_le_of_ne t₂.prop.1 (Ne.symm (by
      intro h; exact ht₂ (Subtype.ext h)))
    let ε : ℝ := (t₂ : ℝ) / 2
    have hε : 0 < ε := half_pos ht₂pos
    refine ⟨coneCollar ε, coneMk '' (univ ×ˢ {t : I | ε < (t : ℝ)}),
      isOpen_coneCollar hε, isOpen_image_coneMk_of_disjoint_base
        (isOpen_univ.prod ((isOpen_Ioi (a := ε)).preimage continuous_subtypeVal))
        (fun p hp h0 ↦ by
          have hpv : (p.2 : ℝ) = 0 := congrArg Subtype.val h0
          have : ε < (p.2 : ℝ) := hp.2
          linarith),
      ⟨(x₁, 0), ⟨trivial, hε⟩, rfl⟩, ⟨(x₂, t₂), ⟨trivial, by dsimp [ε]; linarith⟩, rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro z ⟨⟨a₁, s₁⟩, ⟨-, hs₁⟩, rfl⟩ ⟨⟨a₂, s₂⟩, ⟨-, hs₂⟩, hEq⟩
    rcases coneMk_eq_iff.mp hEq with h | ⟨hs₂0, _⟩
    · cases h
      have h1 : (s₁ : ℝ) < ε := hs₁
      have h2 : ε < (s₁ : ℝ) := hs₂
      linarith
    · have hs₂v : (s₂ : ℝ) = 0 := congrArg Subtype.val hs₂0
      have h2 : ε < (s₂ : ℝ) := hs₂
      linarith
  · by_cases ht₂ : t₂ = 0
    · subst ht₂
      have ht₁pos : (0 : ℝ) < (t₁ : ℝ) := lt_of_le_of_ne t₁.prop.1 (Ne.symm (by
        intro h; exact ht₁ (Subtype.ext h)))
      let ε : ℝ := (t₁ : ℝ) / 2
      have hε : 0 < ε := half_pos ht₁pos
      refine ⟨coneMk '' (univ ×ˢ {t : I | ε < (t : ℝ)}), coneCollar ε,
        isOpen_image_coneMk_of_disjoint_base
          (isOpen_univ.prod ((isOpen_Ioi (a := ε)).preimage continuous_subtypeVal))
          (fun p hp h0 ↦ by
            have hpv : (p.2 : ℝ) = 0 := congrArg Subtype.val h0
            have : ε < (p.2 : ℝ) := hp.2
            linarith),
        isOpen_coneCollar hε,
        ⟨(x₁, t₁), ⟨trivial, by dsimp [ε]; linarith⟩, rfl⟩, ⟨(x₂, 0), ⟨trivial, hε⟩, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro z ⟨⟨a₁, s₁⟩, ⟨-, hs₁⟩, rfl⟩ ⟨⟨a₂, s₂⟩, ⟨-, hs₂⟩, hEq⟩
      rcases coneMk_eq_iff.mp hEq with h | ⟨_, hs₁0⟩
      · cases h
        have h1 : ε < (s₁ : ℝ) := hs₁
        have h2 : (s₁ : ℝ) < ε := hs₂
        linarith
      · have hs₁v : (s₁ : ℝ) = 0 := congrArg Subtype.val hs₁0
        have h1 : ε < (s₁ : ℝ) := hs₁
        linarith
    · have hne : (x₁, t₁) ≠ (x₂, t₂) := fun h ↦ hab (congrArg coneMk h)
      obtain ⟨U, V, hUo, hVo, h1U, h2V, hUV⟩ := t2_separation hne
      let U' := U ∩ (univ ×ˢ ({(0 : I)}ᶜ : Set I))
      let V' := V ∩ (univ ×ˢ ({(0 : I)}ᶜ : Set I))
      have hU'o : IsOpen U' := hUo.inter (isOpen_univ.prod isClosed_singleton.isOpen_compl)
      have hV'o : IsOpen V' := hVo.inter (isOpen_univ.prod isClosed_singleton.isOpen_compl)
      refine ⟨coneMk '' U', coneMk '' V',
        isOpen_image_coneMk_of_disjoint_base hU'o (fun _ hp ↦ hp.2.2),
        isOpen_image_coneMk_of_disjoint_base hV'o (fun _ hp ↦ hp.2.2),
        ⟨(x₁, t₁), ⟨h1U, trivial, ht₁⟩, rfl⟩, ⟨(x₂, t₂), ⟨h2V, trivial, ht₂⟩, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro z ⟨p, hpU', rfl⟩ ⟨q, hqV', hEq⟩
      rcases coneMk_eq_iff.mp hEq with rfl | ⟨hq0, _⟩
      · exact Set.disjoint_left.mp hUV hpU'.1 hqV'.1
      · exact hqV'.2.2 hq0

private lemma preconnectedSpace_cone [Nonempty X] : PreconnectedSpace (Cone X) := by
  have hjoin : ∀ z : Cone X, Joined coneApex z := fun z ↦ by
    obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
    let mulI : I → I := fun s ↦ ⟨(s : ℝ) * (t : ℝ), ⟨mul_nonneg s.prop.1 t.prop.1,
      (mul_le_of_le_one_left t.prop.1 s.prop.2).trans t.prop.2⟩⟩
    refine ⟨{
      toFun := fun s ↦ coneMk (x, mulI s)
      continuous_toFun := continuous_coneMk.comp
        (continuous_const.prodMk ((continuous_subtypeVal.mul continuous_const).subtype_mk _))
      source' := by
        have h0 : mulI 0 = 0 := Subtype.ext (by simp [mulI])
        simpa [h0] using coneMk_zero_eq x
      target' := by
        have h1 : mulI 1 = t := Subtype.ext (by simp [mulI])
        simp [h1] }⟩
  have hpc : PathConnectedSpace (Cone X) :=
    { nonempty := ⟨coneApex⟩
      joined := fun x y ↦ (hjoin x).symm.trans (hjoin y) }
  exact hpc.connectedSpace.toPreconnectedSpace

/-- The top slice `x ↦ coneMk (x, 1)` is an embedding of `X` into `Cone X`. -/
private lemma isEmbedding_coneTop [CompactSpace X] [T2Space X] :
    IsEmbedding (fun x : X ↦ coneMk (x, 1)) := by
  have : T2Space (Cone X) := t2Space_cone
  have hcont : Continuous (fun x : X ↦ coneMk (x, 1)) :=
    continuous_coneMk.comp (continuous_id.prodMk continuous_const)
  have hinj : Function.Injective (fun x : X ↦ coneMk (x, 1)) := fun x₁ x₂ h ↦ by
    rcases coneMk_eq_iff.mp h with heq | ⟨h10, _⟩
    · exact congrArg Prod.fst heq
    · exact absurd h10 one_ne_zero
  exact hcont.isClosedEmbedding hinj |>.isEmbedding

private lemma countablyTightSpace_cone [CompactSpace X] [Nonempty X] [CountablyTightSpace X] :
    CountablyTightSpace (Cone X) := by
  refine ⟨fun A z hz ↦ ?_⟩
  obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
  by_cases ht : t = 0
  · subst ht
    rw [coneMk_zero_eq] at hz ⊢
    have hne : ∀ n : ℕ, (A ∩ coneCollar (1 / ((n : ℝ) + 1))).Nonempty := fun n ↦ by
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hz (coneCollar (1 / ((n : ℝ) + 1)))
        (isOpen_coneCollar (by positivity)) (apex_mem_coneCollar (by positivity))
      exact ⟨w, hw2, hw1⟩
    choose a haA haC using hne
    refine ⟨range a, ?_, countable_range a, ?_⟩
    · rintro _ ⟨n, rfl⟩; exact haA n
    · rw [mem_closure_iff]
      intro U hUo hapU
      obtain ⟨n, hn⟩ := exists_coneCollar_subset hUo hapU
      exact ⟨a n, hn (haC n), n, rfl⟩
  · have : CountablyTightSpace (X × I) := countablyTightSpace_prod_of_firstCountable
    let P : Set (X × I) := univ ×ˢ ({(0 : I)}ᶜ : Set I)
    have hPo : IsOpen P := isOpen_univ.prod isClosed_singleton.isOpen_compl
    have hpP : (x, t) ∈ P := ⟨trivial, ht⟩
    let B : Set (X × I) := coneMk ⁻¹' A ∩ P
    have hclB : (x, t) ∈ closure B := by
      rw [mem_closure_iff]
      intro W hWo hpW
      let W' := W ∩ P
      have hW'o : IsOpen W' := hWo.inter hPo
      have hUo : IsOpen (coneMk '' W') :=
        isOpen_image_coneMk_of_disjoint_base hW'o (fun _ hp ↦ hp.2.2)
      obtain ⟨w, ⟨q, hqW', rfl⟩, hwA⟩ := mem_closure_iff.mp hz (coneMk '' W') hUo
        ⟨(x, t), ⟨hpW, hpP⟩, rfl⟩
      exact ⟨q, hqW'.1, hwA, hqW'.2⟩
    obtain ⟨C, hCB, hCcnt, hclC⟩ := CountablyTightSpace.out B (x, t) hclB
    refine ⟨coneMk '' C, ?_, hCcnt.image coneMk, ?_⟩
    · rintro _ ⟨q, hqC, rfl⟩; exact (hCB hqC).1
    · exact image_closure_subset_closure_image continuous_coneMk ⟨(x, t), hclC, rfl⟩

/-- `Cone X` inherits ccc from `X` via a countable basis of `I`. -/
private lemma ccc_cone
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (Cone X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hSo hSdisj
  obtain ⟨ℬI, hℬIcnt, -, hℬI⟩ := exists_countable_basis I
  have : Countable ℬI := hℬIcnt.to_subtype
  have hrect : ∀ U : S, ∃ (G : Set X) (B : ℬI),
      IsOpen G ∧ G.Nonempty ∧ B.val.Nonempty ∧ G ×ˢ B.val ⊆ coneMk ⁻¹' U.val := fun U ↦ by
    obtain ⟨z, hzU⟩ := (hSo U.val U.prop).2
    obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
    have hpreo : IsOpen (coneMk ⁻¹' U.val) := (hSo U.val U.prop).1.preimage continuous_coneMk
    obtain ⟨G, H, hGo, hHo, hxG, htH, hGH⟩ := isOpen_prod_iff.mp hpreo x t hzU
    obtain ⟨B₀, hB₀ℬI, htB₀, hB₀H⟩ := hℬI.exists_subset_of_mem_open htH hHo
    exact ⟨G, ⟨B₀, hB₀ℬI⟩, hGo, ⟨x, hxG⟩, ⟨t, htB₀⟩,
      fun p hp ↦ hGH ⟨hp.1, hB₀H hp.2⟩⟩
  choose G B hGo hGne hBne hGBsub using hrect
  have hScnt_B : ∀ B₀ : ℬI, ({U : S | B U = B₀}).Countable := fun B₀ ↦ by
    let T : Set (Set X) := G '' {U : S | B U = B₀}
    have hTcnt : T.Countable := hccc T
      (by
        rintro _ ⟨U, -, rfl⟩
        exact ⟨hGo U, hGne U⟩)
      (by
        rintro _ ⟨U, hUB, rfl⟩ _ ⟨V, hVB, rfl⟩ hne
        have hUV : U.val ≠ V.val := fun h ↦ hne (congrArg G (Subtype.ext h))
        change Disjoint (G U) (G V)
        rw [Set.disjoint_left]
        intro x hxU hxV
        obtain ⟨t, htB⟩ := hBne U
        have htBV : t ∈ (B V).val := by rw [hVB, ← hUB]; exact htB
        have h1 : coneMk (x, t) ∈ U.val := hGBsub U ⟨hxU, htB⟩
        have h2 : coneMk (x, t) ∈ V.val := hGBsub V ⟨hxV, htBV⟩
        exact Set.disjoint_left.mp (hSdisj U.prop V.prop hUV) h1 h2)
    have hinj : InjOn G {U : S | B U = B₀} := by
      intro U hUB V hVB hEq
      by_contra hne
      obtain ⟨x, hxU⟩ := hGne U
      have hxV : x ∈ G V := hEq ▸ hxU
      obtain ⟨t, htB⟩ := hBne U
      have htBV : t ∈ (B V).val := by rw [hVB, ← hUB]; exact htB
      have h1 : coneMk (x, t) ∈ U.val := hGBsub U ⟨hxU, htB⟩
      have h2 : coneMk (x, t) ∈ V.val := hGBsub V ⟨hxV, htBV⟩
      exact Set.disjoint_left.mp (hSdisj U.prop V.prop (fun h ↦ hne (Subtype.ext h))) h1 h2
    have : Countable T := hTcnt.to_subtype
    have : Countable ({U : S | B U = B₀}) := Function.Injective.countable
      (f := fun U : {U : S | B U = B₀} ↦ (⟨G U.val, ⟨U.val, U.prop, rfl⟩⟩ : T))
      (fun U V h ↦ Subtype.ext (hinj U.prop V.prop (congrArg Subtype.val h)))
    exact Set.to_countable _
  have huniv : (univ : Set S) = ⋃ B₀ : ℬI, {U : S | B U = B₀} := by
    ext U; simp
  have hSsub_cnt : (univ : Set S).Countable := by
    rw [huniv]; exact countable_iUnion hScnt_B
  have hrange : S = range (Subtype.val : S → Set (Cone X)) := by ext U; simp
  rw [hrange]
  have : Countable S := countable_univ_iff.mp hSsub_cnt
  exact countable_range _

/-- `SeparableSpace (Cone X)` implies `SeparableSpace X`. -/
private lemma separableSpace_of_cone (hsep : SeparableSpace (Cone X)) : SeparableSpace X := by
  obtain ⟨D, hDcnt, hDdense⟩ := @exists_countable_dense (Cone X) _ hsep
  choose p hp using fun z : Cone X ↦ surjective_coneMk (X := X) z
  refine ⟨⟨(fun z ↦ (p z).1) '' D, hDcnt.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  let W : Set (Cone X) := coneMk '' (U ×ˢ {t : I | (1 / 2 : ℝ) < (t : ℝ)})
  have hWo : IsOpen W :=
    isOpen_image_coneMk_of_disjoint_base
      (hUo.prod ((isOpen_Ioi (a := (1 / 2 : ℝ))).preimage continuous_subtypeVal))
      (fun q hq h0 ↦ by
        have hqv : (q.2 : ℝ) = 0 := congrArg Subtype.val h0
        have : (1 / 2 : ℝ) < (q.2 : ℝ) := hq.2
        linarith)
  have hWne : W.Nonempty := ⟨coneMk (x, 1), (x, 1), ⟨hxU, by norm_num⟩, rfl⟩
  obtain ⟨z, ⟨⟨y, t⟩, ⟨hyU, ht⟩, hzyt⟩, hzD⟩ := dense_iff_inter_open.mp hDdense W hWo hWne
  have hEq : coneMk (p z) = coneMk (y, t) := (hp z).trans hzyt.symm
  rcases coneMk_eq_iff.mp hEq with hpEq | ⟨_, ht0⟩
  · exact ⟨(p z).1, hpEq ▸ hyU, z, hzD, rfl⟩
  · have htv : (t : ℝ) = 0 := congrArg Subtype.val ht0
    have : (1 / 2 : ℝ) < (t : ℝ) := ht
    linarith

/-- `SeparableSpace X` implies `SeparableSpace (Cone X)`. -/
private lemma separableSpace_cone [SeparableSpace X] : SeparableSpace (Cone X) :=
  surjective_coneMk.denseRange.separableSpace continuous_coneMk

/-- `HereditarilySeparableSpace X` implies `HereditarilySeparableSpace (Cone X)`. -/
private lemma hereditarilySeparableSpace_cone [HereditarilySeparableSpace X] :
    HereditarilySeparableSpace (Cone X) := by
  have : HereditarilySeparableSpace (X × I) :=
    hereditarilySeparableSpace_prod_of_secondCountable
  exact hereditarilySeparableSpace_of_surjective continuous_coneMk surjective_coneMk

end Cone

/-! ## Equivalence 1: `TBE-OP-5827` ↔ `TBE-OP-5826` -/

/-- `TBE-OP-5827 ↔ TBE-OP-5826`: connected vs. disconnected non-separable ccc countably tight
sequentially compact non-completely-normal compacta of cardinality `> 𝔠`. -/
theorem op5827_iff_op5826 :
    CompactProfile0001001000101100000000000001 ↔
      CompactProfile0001001000101100000000000000 := by
  constructor
  · rintro ⟨X, tX, hK, hT2, hcard, hnsep, hccc, hct, hsc, hncn, hconn⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : CountablyTightSpace X := hct
    have : SeqCompactSpace X := hsc
    have : Nontrivial X := nontrivial_of_not_card_le_continuum hcard
    have ⟨hnzd, hnpc⟩ := not_zeroDim_and_not_preconnected_sum_unit hconn
    refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance, ?_, ?_, ccc_sum_unit hccc,
      countablyTightSpace_sum_unit, seqCompactSpace_sum_unit, ?_, hnzd, hnpc⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective Sum.inl_injective) hle)
    · exact fun h ↦ hnsep (separableSpace_of_sum_unit h)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding (Y := X ⊕ Unit) IsEmbedding.inl)
  · rintro ⟨X, tX, hK, hT2, hcard, hnsep, hccc, hct, hsc, hncn, -, -⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : CountablyTightSpace X := hct
    have : SeqCompactSpace X := hsc
    have : Nonempty X := (nontrivial_of_not_card_le_continuum hcard).to_nonempty
    have : SeqCompactSpace (X × I) := seqCompactSpace_prod
    refine ⟨Cone X, inferInstance, compactSpace_cone, t2Space_cone, ?_, ?_, ccc_cone hccc,
      countablyTightSpace_cone,
      seqCompactSpace_of_surjective continuous_coneMk surjective_coneMk, ?_,
      preconnectedSpace_cone⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective isEmbedding_coneTop.injective) hle)
    · exact fun h ↦ hnsep (separableSpace_of_cone h)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding isEmbedding_coneTop)

/-! ## Equivalence 2: `TBE-OP-5845` ↔ `TBE-OP-5844` -/

/-- `TBE-OP-5845 ↔ TBE-OP-5844`: connected vs. disconnected separable countably tight sequentially
compact non-completely-normal non-hereditarily-separable compacta of cardinality `> 𝔠`. -/
theorem op5845_iff_op5844 :
    CompactProfile0001011000101100000000000001 ↔
      CompactProfile0001011000101100000000000000 := by
  constructor
  · rintro ⟨X, tX, hK, hT2, hcard, hsep, hct, hsc, hncn, hnhs, hconn⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : SeparableSpace X := hsep
    have : CountablyTightSpace X := hct
    have : SeqCompactSpace X := hsc
    have : Nontrivial X := nontrivial_of_not_card_le_continuum hcard
    have ⟨hnzd, hnpc⟩ := not_zeroDim_and_not_preconnected_sum_unit hconn
    refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance, ?_, inferInstance,
      countablyTightSpace_sum_unit, seqCompactSpace_sum_unit, ?_, ?_, hnzd, hnpc⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective Sum.inl_injective) hle)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding (Y := X ⊕ Unit) IsEmbedding.inl)
    · exact fun h ↦ hnhs (hereditarilySeparableSpace_of_isEmbedding (Y := X ⊕ Unit) IsEmbedding.inl)
  · rintro ⟨X, tX, hK, hT2, hcard, hsep, hct, hsc, hncn, hnhs, -, -⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : SeparableSpace X := hsep
    have : CountablyTightSpace X := hct
    have : SeqCompactSpace X := hsc
    have : Nonempty X := (nontrivial_of_not_card_le_continuum hcard).to_nonempty
    have : SeqCompactSpace (X × I) := seqCompactSpace_prod
    refine ⟨Cone X, inferInstance, compactSpace_cone, t2Space_cone, ?_, separableSpace_cone,
      countablyTightSpace_cone,
      seqCompactSpace_of_surjective continuous_coneMk surjective_coneMk, ?_, ?_,
      preconnectedSpace_cone⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective isEmbedding_coneTop.injective) hle)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding isEmbedding_coneTop)
    · exact fun h ↦ hnhs (hereditarilySeparableSpace_of_isEmbedding isEmbedding_coneTop)

/-! ## Equivalence 3: `TBE-OP-5848` ↔ `TBE-OP-5847` -/

/-- `TBE-OP-5848 ↔ TBE-OP-5847`: connected vs. disconnected hereditarily separable sequentially
compact non-completely-normal compacta of cardinality `> 𝔠`. -/
theorem op5848_iff_op5847 :
    CompactProfile0001011000101100001000000001 ↔
      CompactProfile0001011000101100001000000000 := by
  constructor
  · rintro ⟨X, tX, hK, hT2, hcard, hsc, hncn, hhs, hconn⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : SeqCompactSpace X := hsc
    have : HereditarilySeparableSpace X := hhs
    have : Nontrivial X := nontrivial_of_not_card_le_continuum hcard
    have ⟨hnzd, hnpc⟩ := not_zeroDim_and_not_preconnected_sum_unit hconn
    refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance, ?_,
      seqCompactSpace_sum_unit, ?_, hereditarilySeparableSpace_sum_unit, hnzd, hnpc⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective Sum.inl_injective) hle)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding (Y := X ⊕ Unit) IsEmbedding.inl)
  · rintro ⟨X, tX, hK, hT2, hcard, hsc, hncn, hhs, -, -⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : SeqCompactSpace X := hsc
    have : HereditarilySeparableSpace X := hhs
    have : Nonempty X := (nontrivial_of_not_card_le_continuum hcard).to_nonempty
    have : SeqCompactSpace (X × I) := seqCompactSpace_prod
    refine ⟨Cone X, inferInstance, compactSpace_cone, t2Space_cone, ?_,
      seqCompactSpace_of_surjective continuous_coneMk surjective_coneMk, ?_,
      hereditarilySeparableSpace_cone, preconnectedSpace_cone⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective isEmbedding_coneTop.injective) hle)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding isEmbedding_coneTop)

end TopologyByExample.OpenProblems.Solutions.AgyProfilesConeEquiv2
