/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.Paracompact
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Metacompactness

/-!
# Large uniform ultrafilter doubled Cantor space

Replacing the Cantor set `C = ℕ → Bool` in `UniformUltrafilterDoubledCantor` by `K × C`, where
`K` is a discrete index set of cardinality greater than both `2 ^ 𝔠` and
`#UniformUltrafilterOmegaOne`, yields a biconnected space with no countable dispersion set that
fails to satisfy the countable chain condition, fails to be metacompact, and has cardinality
strictly greater than `2 ^ 𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.UniformUltrafilterDoubledLarge

/-- A discrete index set of cardinality strictly greater than `2 ^ 𝔠` and
`#UniformUltrafilterOmegaOne`. -/
def K : Type :=
  (Order.succ (max ((2 : Cardinal.{0}) ^ 𝔠) #UniformUltrafilterOmegaOne)).ord.ToType

instance instTopologicalSpaceK : TopologicalSpace K := ⊥
instance instDiscreteTopologyK : DiscreteTopology K := ⟨rfl⟩

private theorem two_pow_continuum_lt_mk_K : (2 : Cardinal.{0}) ^ 𝔠 < #K := by
  change (2 : Cardinal.{0}) ^ 𝔠 <
    #(Order.succ (max ((2 : Cardinal.{0}) ^ 𝔠) #UniformUltrafilterOmegaOne)).ord.ToType
  rw [mk_ord_toType]
  exact (le_max_left _ _).trans_lt (Order.lt_succ _)

private theorem core_lt_mk_K : #UniformUltrafilterOmegaOne < #K := by
  change #UniformUltrafilterOmegaOne <
    #(Order.succ (max ((2 : Cardinal.{0}) ^ 𝔠) #UniformUltrafilterOmegaOne)).ord.ToType
  rw [mk_ord_toType]
  exact (le_max_right _ _).trans_lt (Order.lt_succ _)

private instance instNonemptyK : Nonempty K :=
  Cardinal.mk_ne_zero_iff.mp (ne_of_gt
    ((Cardinal.aleph0_pos.trans (aleph0_lt_continuum.trans (cantor 𝔠))).trans
      two_pow_continuum_lt_mk_K))

private instance instInfiniteCore : Infinite UniformUltrafilterOmegaOne :=
  Infinite.of_injective (fun n : ℕ ↦ (⊥, n)) fun _ _ h ↦ (Prod.mk.inj h).2

/-- A point of the product `K × (ℕ → Bool)`, where `K` carries the discrete topology. -/
abbrev Leaf : Type := K × (ℕ → Bool)

/-- The large uniform ultrafilter doubled Cantor space `(ω₁ × ℕ) ⊔ (K × C) ⊔ (K × C)`. -/
inductive Space : Type
  | core (x : UniformUltrafilterOmegaOne)
  | base (p : Leaf)
  | dup (p : Leaf)

/-- The countably incomplete uniform ultrafilter on `ω₁ × ℕ` used on the core. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective Space.core := fun _ _ h ↦ by cases h; rfl
theorem base_injective : Function.Injective Space.base := fun _ _ h ↦ by cases h; rfl
theorem dup_injective : Function.Injective Space.dup := fun _ _ h ↦ by cases h; rfl

/-- Topology on `Space`. -/
instance instTopologicalSpace : TopologicalSpace Space where
  IsOpen U :=
    ((∃ x, Space.core x ∈ U) → Space.core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne)) ∧
    IsOpen (Space.base ⁻¹' U) ∧
    (∀ p : Leaf, Space.dup p ∈ U →
      ∃ W : Set Leaf, IsOpen W ∧ p ∈ W ∧
        (∀ p' ∈ W, Space.dup p' ∈ U) ∧
        (∀ p' ∈ W, p' ≠ p → Space.base p' ∈ U) ∧
        Space.core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne))
  isOpen_univ :=
    ⟨fun _ ↦ Filter.univ_mem, isOpen_univ,
      fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _,
        fun _ _ _ ↦ mem_univ _, Filter.univ_mem⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun ⟨x, hx⟩ ↦ Filter.inter_mem (h₁.1 ⟨x, hx.1⟩) (h₂.1 ⟨x, hx.2⟩),
      h₁.2.1.inter h₂.2.1, fun p hp ↦ ?_⟩
    obtain ⟨W₁, hW₁o, hpW₁, hd₁, hb₁, hu₁⟩ := h₁.2.2 p hp.1
    obtain ⟨W₂, hW₂o, hpW₂, hd₂, hb₂, hu₂⟩ := h₂.2.2 p hp.2
    exact ⟨W₁ ∩ W₂, hW₁o.inter hW₂o, ⟨hpW₁, hpW₂⟩,
      fun p' hp' ↦ ⟨hd₁ p' hp'.1, hd₂ p' hp'.2⟩,
      fun p' hp' hne ↦ ⟨hb₁ p' hp'.1 hne, hb₂ p' hp'.2 hne⟩,
      Filter.inter_mem hu₁ hu₂⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨x, U, hUS, hxU⟩ ↦
        Filter.mem_of_superset ((hS U hUS).1 ⟨x, hxU⟩) fun y hy ↦ ⟨U, hUS, hy⟩,
      by rw [preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).2.1,
      fun p ⟨U, hUS, hpU⟩ ↦ ?_⟩
    obtain ⟨W, hWo, hpW, hd, hb, hu⟩ := (hS U hUS).2.2 p hpU
    exact ⟨W, hWo, hpW, fun p' hp' ↦ ⟨U, hUS, hd p' hp'⟩,
      fun p' hp' hne ↦ ⟨U, hUS, hb p' hp' hne⟩,
      Filter.mem_of_superset hu fun y hy ↦ ⟨U, hUS, hy⟩⟩

/-- `Space` is nonempty. -/
instance instNonempty : Nonempty Space := ⟨Space.core (⊥, 0)⟩

private theorem isOpen_base_image {W : Set Leaf} (hW : IsOpen W) :
    IsOpen (Space.base '' W) := by
  refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h),
    by rw [preimage_image_eq W base_injective]; exact hW,
    (fun _ ⟨_, _, h⟩ ↦ by cases h)⟩

private theorem isOpen_core_base_dup {A : Set UniformUltrafilterOmegaOne}
    (hA : A ∈ (F : Filter UniformUltrafilterOmegaOne)) {W : Set Leaf} (hW : IsOpen W) :
    IsOpen (Space.core '' A ∪ Space.base '' W ∪ Space.dup '' W) := by
  have hcore : Space.core ⁻¹' (Space.core '' A ∪ Space.base '' W ∪ Space.dup '' W) ∈
      (F : Filter UniformUltrafilterOmegaOne) :=
    Filter.mem_of_superset hA fun y hy ↦ Or.inl (Or.inl ⟨y, hy, rfl⟩)
  have hbase : Space.base ⁻¹' (Space.core '' A ∪ Space.base '' W ∪ Space.dup '' W) = W := by
    ext p
    simp only [mem_preimage, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
      Space.base.injEq, exists_eq_right, false_or, or_false]
  refine ⟨fun _ ↦ hcore, by rw [hbase]; exact hW, fun p hp ↦ ?_⟩
  have hpW : p ∈ W := by
    rcases hp with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨p', hp', h⟩
    · cases h
    · cases h
    · exact dup_injective h ▸ hp'
  exact ⟨W, hW, hpW, fun p' hp' ↦ Or.inr ⟨p', hp', rfl⟩,
    fun p' hp' _ ↦ Or.inl (Or.inr ⟨p', hp', rfl⟩), hcore⟩

/-- `Space` is `T₁`. -/
instance instT1Space : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | core p =>
    have hmem : Space.core ⁻¹' ({Space.core p}ᶜ : Set Space) ∈
        (F : Filter UniformUltrafilterOmegaOne) := by
      have heq : Space.core ⁻¹' ({Space.core p}ᶜ : Set Space) = {p}ᶜ := by ext y; simp
      rw [heq]
      exact UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl (by simp)
    have hbase : Space.base ⁻¹' ({Space.core p}ᶜ : Set Space) = univ := by ext c; simp
    refine ⟨fun _ ↦ hmem, hbase ▸ isOpen_univ,
      fun c _ ↦ ⟨univ, isOpen_univ, mem_univ c, (fun _ _ h ↦ by cases h),
        (fun _ _ _ h ↦ by cases h), hmem⟩⟩
  | base p₀ =>
    have hmem : Space.core ⁻¹' ({Space.base p₀}ᶜ : Set Space) ∈
        (F : Filter UniformUltrafilterOmegaOne) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    refine ⟨fun _ ↦ hmem,
      by
        have heq : Space.base ⁻¹' ({Space.base p₀}ᶜ : Set Space) = {p₀}ᶜ := by ext p; simp
        rw [heq]; exact isClosed_singleton.isOpen_compl,
      fun p _ ↦ ?_⟩
    by_cases hpp : p = p₀
    · subst hpp
      exact ⟨univ, isOpen_univ, mem_univ p, (fun _ _ h ↦ by cases h),
        (fun p' _ hne h ↦ hne (base_injective h)), hmem⟩
    · exact ⟨{p₀}ᶜ, isClosed_singleton.isOpen_compl, hpp, (fun _ _ h ↦ by cases h),
        (fun p' hp' _ h ↦ hp' (base_injective h)), hmem⟩
  | dup p₀ =>
    have hmem : Space.core ⁻¹' ({Space.dup p₀}ᶜ : Set Space) ∈
        (F : Filter UniformUltrafilterOmegaOne) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    have hbase : Space.base ⁻¹' ({Space.dup p₀}ᶜ : Set Space) = univ := by ext p; simp
    refine ⟨fun _ ↦ hmem, hbase ▸ isOpen_univ, fun p hp ↦ ?_⟩
    have hpp : p ≠ p₀ := fun h ↦ hp (congrArg Space.dup h)
    exact ⟨{p₀}ᶜ, isClosed_singleton.isOpen_compl, hpp,
      (fun p' hp' h ↦ hp' (dup_injective h)), (fun _ _ _ h ↦ by cases h), hmem⟩

private theorem leaf_exists_clopen_sep {p q : Leaf} (hpq : p ≠ q) :
    ∃ W : Set Leaf, IsClopen W ∧ p ∈ W ∧ q ∉ W := by
  by_cases h1 : p.1 = q.1
  · have h2 : p.2 ≠ q.2 := fun h ↦ hpq (Prod.ext h1 h)
    have hne : ∃ n, p.2 n ≠ q.2 n := by
      by_contra hall; push Not at hall; exact h2 (funext hall)
    obtain ⟨n, hn⟩ := hne
    refine ⟨(fun r : Leaf ↦ r.2 n) ⁻¹' {p.2 n}, ?_, rfl, Ne.symm hn⟩
    exact ⟨(isClosed_discrete {p.2 n}).preimage ((continuous_apply n).comp continuous_snd),
      (isOpen_discrete {p.2 n}).preimage ((continuous_apply n).comp continuous_snd)⟩
  · refine ⟨(fun r : Leaf ↦ r.1) ⁻¹' {p.1}, ?_, rfl, Ne.symm h1⟩
    exact ⟨(isClosed_discrete {p.1}).preimage continuous_fst,
      (isOpen_discrete {p.1}).preimage continuous_fst⟩

private theorem leaf_exists_ne_of_isOpen {W : Set Leaf} (hWo : IsOpen W) {p : Leaf} (hpW : p ∈ W) :
    ∃ p' ∈ W, p' ≠ p := by
  obtain ⟨U₁, U₂, _, hU₂o, hp₁, hp₂, hsub⟩ := isOpen_prod_iff.mp hWo p.1 p.2 hpW
  obtain ⟨I, V, hVo, hVsub⟩ := isOpen_pi_iff.mp hU₂o p.2 hp₂
  let N : ℕ := I.sup id + 1
  have hN : N ∉ I := fun h ↦ by
    have : N ≤ I.sup id := Finset.le_sup (f := id) h
    omega
  let c' : ℕ → Bool := Function.update p.2 N (!p.2 N)
  refine ⟨(p.1, c'), hsub ⟨hp₁, hVsub ?_⟩, fun h ↦ ?_⟩
  · intro i hi
    have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
    simpa [c', hiN] using (hVo i hi).2
  · have := congrFun (Prod.mk.inj h).2 N
    simp [c'] at this

private theorem mem_ultra_of_isPreconnected_nontrivial
    {S : Set Space} (hS : IsPreconnected S) (hSn : S.Nontrivial) :
    Space.core ⁻¹' S ∈ (F : Filter UniformUltrafilterOmegaOne) := by
  by_contra hnot
  have hA : Space.core ⁻¹' Sᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    (Ultrafilter.mem_or_compl_mem F (Space.core ⁻¹' S)).resolve_left hnot
  by_cases hcore : ∃ p, Space.core p ∈ S
  · obtain ⟨p, hpS⟩ := hcore
    obtain ⟨y, hyS, hyp⟩ := hSn.exists_ne (Space.core p)
    let U : Set Space := insert (Space.core p) (Space.core '' (Space.core ⁻¹' Sᶜ))
    let V : Set Space := {Space.core p}ᶜ
    have hUo : IsOpen U := by
      refine ⟨fun _ ↦ Filter.mem_of_superset hA fun q hq ↦ Or.inr ⟨q, hq, rfl⟩,
        by
          have : Space.base ⁻¹' U = ∅ := by ext c; simp [U]
          rw [this]; exact isOpen_empty,
        fun c hc ↦ by rcases hc with h | ⟨_, _, h⟩ <;> cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : S ⊆ U ∪ V := fun z _ ↦ by
      by_cases hzp : z = Space.core p
      · exact Or.inl (hzp ▸ mem_insert _ _)
      · exact Or.inr hzp
    obtain ⟨z, hzS, hzU, hzp⟩ :=
      hS U V hUo hVo hcov ⟨Space.core p, hpS, mem_insert _ _⟩ ⟨y, hyS, hyp⟩
    rcases hzU with rfl | ⟨q, hqSc, rfl⟩
    · exact hzp rfl
    · exact hqSc hzS
  · push Not at hcore
    obtain ⟨x, hxS, y, hyS, hxy⟩ := hSn
    let defaultLeaf : Leaf := (Classical.arbitrary K, fun _ ↦ false)
    let coord : Space → Leaf
      | Space.core _ => defaultLeaf
      | Space.base p => p
      | Space.dup p => p
    by_cases hcoord : ∃ a ∈ S, ∃ b ∈ S, coord a ≠ coord b
    · obtain ⟨a, haS, b, hbS, hab⟩ := hcoord
      obtain ⟨W, hWcl, haW, hbW⟩ := leaf_exists_clopen_sep hab
      let U := Space.core '' (Space.core ⁻¹' Sᶜ) ∪ Space.base '' W ∪ Space.dup '' W
      let V := Space.core '' (Space.core ⁻¹' Sᶜ) ∪ Space.base '' Wᶜ ∪ Space.dup '' Wᶜ
      have hUo : IsOpen U := isOpen_core_base_dup hA hWcl.isOpen
      have hVo : IsOpen V := isOpen_core_base_dup hA hWcl.compl.isOpen
      have hcov : S ⊆ U ∪ V := fun z hzS ↦ by
        cases z with
        | core p => exact (hcore p hzS).elim
        | base p =>
          by_cases hp : p ∈ W
          · exact Or.inl (Or.inl (Or.inr ⟨p, hp, rfl⟩))
          · exact Or.inr (Or.inl (Or.inr ⟨p, hp, rfl⟩))
        | dup p =>
          by_cases hp : p ∈ W
          · exact Or.inl (Or.inr ⟨p, hp, rfl⟩)
          · exact Or.inr (Or.inr ⟨p, hp, rfl⟩)
      have haU : a ∈ U := by
        cases a with
        | core p => exact (hcore p haS).elim
        | base p => exact Or.inl (Or.inr ⟨p, haW, rfl⟩)
        | dup p => exact Or.inr ⟨p, haW, rfl⟩
      have hbV : b ∈ V := by
        cases b with
        | core p => exact (hcore p hbS).elim
        | base p => exact Or.inl (Or.inr ⟨p, hbW, rfl⟩)
        | dup p => exact Or.inr ⟨p, hbW, rfl⟩
      obtain ⟨z, hzS, hzU, hzV⟩ := hS U V hUo hVo hcov ⟨a, haS, haU⟩ ⟨b, hbS, hbV⟩
      cases z with
      | core p => exact hcore p hzS
      | base p =>
        have hpW : p ∈ W := by
          rcases hzU with (⟨_, _, h⟩ | ⟨p', hp', h⟩) | ⟨_, _, h⟩
          · cases h
          · exact base_injective h ▸ hp'
          · cases h
        have hpWc : p ∈ Wᶜ := by
          rcases hzV with (⟨_, _, h⟩ | ⟨p', hp', h⟩) | ⟨_, _, h⟩
          · cases h
          · exact base_injective h ▸ hp'
          · cases h
        exact hpWc hpW
      | dup p =>
        have hpW : p ∈ W := by
          rcases hzU with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨p', hp', h⟩
          · cases h
          · cases h
          · exact dup_injective h ▸ hp'
        have hpWc : p ∈ Wᶜ := by
          rcases hzV with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨p', hp', h⟩
          · cases h
          · cases h
          · exact dup_injective h ▸ hp'
        exact hpWc hpW
    · push Not at hcoord
      let p₀ := coord x
      have hall : ∀ z ∈ S, z = Space.base p₀ ∨ z = Space.dup p₀ := fun z hzS ↦ by
        have heq := hcoord z hzS x hxS
        cases z with
        | core p => exact (hcore p hzS).elim
        | base p => exact Or.inl (congrArg Space.base heq)
        | dup p => exact Or.inr (congrArg Space.dup heq)
      have hbc : Space.base p₀ ∈ S := by
        rcases hall x hxS with hx | hx
        · exact hx ▸ hxS
        · rcases hall y hyS with hy | hy
          · exact hy ▸ hyS
          · exact (hxy (hx.trans hy.symm)).elim
      have hdc : Space.dup p₀ ∈ S := by
        rcases hall x hxS with hx | hx
        · rcases hall y hyS with hy | hy
          · exact (hxy (hx.trans hy.symm)).elim
          · exact hy ▸ hyS
        · exact hx ▸ hxS
      let U : Set Space := range Space.base
      let V : Set Space :=
        Space.core '' (Space.core ⁻¹' Sᶜ) ∪ Space.base '' ({p₀}ᶜ) ∪ range Space.dup
      have hUo : IsOpen U := by
        dsimp [U]; rw [← image_univ]; exact isOpen_base_image isOpen_univ
      have hVo : IsOpen V := by
        have hcoreV : Space.core ⁻¹' V ∈ (F : Filter UniformUltrafilterOmegaOne) :=
          Filter.mem_of_superset hA fun q hq ↦ Or.inl (Or.inl ⟨q, hq, rfl⟩)
        have hbaseV : Space.base ⁻¹' V = {p₀}ᶜ := by ext p; simp [V]
        refine ⟨fun _ ↦ hcoreV, by rw [hbaseV]; exact isClosed_singleton.isOpen_compl, fun p _ ↦ ?_⟩
        by_cases hpp : p = p₀
        · subst hpp
          exact ⟨univ, isOpen_univ, mem_univ p₀, fun p' _ ↦ Or.inr ⟨p', rfl⟩,
            fun p' _ hne ↦ Or.inl (Or.inr ⟨p', hne, rfl⟩), hcoreV⟩
        · exact ⟨{p₀}ᶜ, isClosed_singleton.isOpen_compl, hpp, fun p' _ ↦ Or.inr ⟨p', rfl⟩,
            fun p' hp' _ ↦ Or.inl (Or.inr ⟨p', hp', rfl⟩), hcoreV⟩
      have hcov : S ⊆ U ∪ V := fun z hzS ↦ by
        rcases hall z hzS with rfl | rfl
        · exact Or.inl ⟨p₀, rfl⟩
        · exact Or.inr (Or.inr ⟨p₀, rfl⟩)
      obtain ⟨z, hzS, hzU, hzV⟩ :=
        hS U V hUo hVo hcov ⟨Space.base p₀, hbc, ⟨p₀, rfl⟩⟩ ⟨Space.dup p₀, hdc, Or.inr ⟨p₀, rfl⟩⟩
      rcases hall z hzS with rfl | rfl
      · rcases hzV with (⟨_, _, h⟩ | ⟨p', hp', h⟩) | ⟨_, h⟩
        · cases h
        · exact hp' (base_injective h)
        · cases h
      · obtain ⟨_, h⟩ := hzU; cases h

/-- `Space` is preconnected. -/
instance instPreconnectedSpace : PreconnectedSpace Space := by
  refine ⟨fun U V hUo hVo hcov ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ ?_⟩
  by_contra hemp
  rw [Set.not_nonempty_iff_eq_empty] at hemp
  have hdisj : Disjoint U V := by
    rw [Set.disjoint_iff_inter_eq_empty]
    simpa [univ_inter] using hemp
  have huniv : U ∪ V = univ := eq_univ_of_univ_subset hcov
  have hnot_subset_base : ∀ {A B : Set Space},
      IsOpen A → IsOpen B → A ∪ B = univ → Disjoint A B → A.Nonempty → ¬(A ⊆ range Space.base) := by
    intro A B hAo hBo hAB hdisjAB ⟨a, haA⟩ hAsub
    obtain ⟨p, rfl⟩ := hAsub haA
    have hdupB : Space.dup p ∈ B := by
      have : Space.dup p ∈ A ∪ B := hAB ▸ mem_univ _
      refine this.resolve_left fun h ↦ ?_
      obtain ⟨_, hp⟩ := hAsub h; cases hp
    obtain ⟨W, hWo, hpW, -, hbB, -⟩ := hBo.2.2 p hdupB
    obtain ⟨p', hp'mem, hp'ne⟩ := leaf_exists_ne_of_isOpen (hWo.inter hAo.2.1) ⟨hpW, haA⟩
    exact disjoint_left.mp hdisjAB hp'mem.2 (hbB p' hp'mem.1 hp'ne)
  have hUcore : Space.core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    have hnot : ¬(U ⊆ range Space.base) := hnot_subset_base hUo hVo huniv hdisj ⟨x, hxU⟩
    rw [not_subset] at hnot
    obtain ⟨z, hzU, hznot⟩ := hnot
    cases z with
    | core p => exact hUo.1 ⟨p, hzU⟩
    | base p => exact (hznot ⟨p, rfl⟩).elim
    | dup p => exact (hUo.2.2 p hzU).choose_spec.2.2.2.2
  have hVcore : Space.core ⁻¹' V ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    have hnot : ¬(V ⊆ range Space.base) :=
      hnot_subset_base hVo hUo (union_comm U V ▸ huniv) hdisj.symm ⟨y, hyV⟩
    rw [not_subset] at hnot
    obtain ⟨z, hzV, hznot⟩ := hnot
    cases z with
    | core p => exact hVo.1 ⟨p, hzV⟩
    | base p => exact (hznot ⟨p, rfl⟩).elim
    | dup p => exact (hVo.2.2 p hzV).choose_spec.2.2.2.2
  obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUcore hVcore)
  exact disjoint_left.mp hdisj hpU hpV

/-- `Space` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace Space := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot
  push Not at hnot
  obtain ⟨p, hpS, hpT⟩ := Filter.nonempty_of_mem
    (Filter.inter_mem (mem_ultra_of_isPreconnected_nontrivial hS hnot.1)
      (mem_ultra_of_isPreconnected_nontrivial hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

private theorem isPreconnected_core_of_countable_compl {D : Set Space} (hD : D.Countable) :
    IsPreconnected (range Space.core \ D) := by
  have hDc : Space.core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hD.preimage core_injective)
  intro U V hUo hVo _ ⟨_, ⟨⟨p, rfl⟩, _⟩, hpU⟩ ⟨_, ⟨⟨q, rfl⟩, _⟩, hqV⟩
  have hU : Space.core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := hUo.1 ⟨p, hpU⟩
  have hV : Space.core ⁻¹' V ∈ (F : Filter UniformUltrafilterOmegaOne) := hVo.1 ⟨q, hqV⟩
  obtain ⟨r, ⟨hrU, hrV⟩, hrDc⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
  exact ⟨Space.core r, ⟨⟨r, rfl⟩, hrDc⟩, hrU, hrV⟩

/-- `Space` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hpc : IsPreconnected (range Space.core \ D) := isPreconnected_core_of_countable_compl hDcnt
  have hDc : Space.core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : Space.core ⁻¹' (insert (Space.core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (Space.core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hne : Space.core p ≠ Space.core q := fun h ↦ hq (Or.inl h.symm)
  have hss : (range Space.core \ D).Subsingleton :=
    hDtd (range Space.core \ D) (fun _ hx ↦ hx.2) hpc
  exact hne (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩)

/-- `Space` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem not_cardinalityAtMostTwoToContinuum : ¬ #Space ≤ (2 : Cardinal.{0}) ^ 𝔠 := by
  have hinj : Function.Injective (fun k : K ↦ Space.base (k, fun _ ↦ false)) := fun _ _ h ↦
    (Prod.mk.inj (base_injective h)).1
  exact (two_pow_continuum_lt_mk_K.trans_le (mk_le_of_injective hinj)).not_ge

/-- `Space` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let cell : K → Set Space := fun k ↦
    Space.base '' ({k} ×ˢ (univ : Set (ℕ → Bool)))
  have hcell_open : ∀ k, IsOpen (cell k) := fun k ↦
    isOpen_base_image ((isOpen_discrete _).prod isOpen_univ)
  have hcell_ne : ∀ k, (cell k).Nonempty := fun k ↦
    ⟨Space.base (k, fun _ ↦ false), ⟨(k, fun _ ↦ false), ⟨rfl, trivial⟩, rfl⟩⟩
  have hcell_inj : Function.Injective cell := fun k₁ k₂ h ↦ by
    have hmem : Space.base (k₁, fun _ ↦ false) ∈ cell k₂ :=
      h ▸ ⟨(k₁, fun _ ↦ false), ⟨rfl, trivial⟩, rfl⟩
    obtain ⟨p, ⟨hp1, _⟩, hp2⟩ := hmem
    exact (Prod.mk.inj (base_injective hp2)).1.symm.trans hp1
  have hdisj : (range cell).PairwiseDisjoint id := by
    rintro _ ⟨k₁, rfl⟩ _ ⟨k₂, rfl⟩ hne
    rw [Function.onFun, disjoint_left]
    rintro _ ⟨p₁, ⟨hp₁, _⟩, rfl⟩ ⟨p₂, ⟨hp₂, _⟩, hpeq⟩
    have h1 : p₂.1 = p₁.1 := (Prod.mk.inj (base_injective hpeq)).1
    exact hne (congrArg cell (hp₁.symm.trans (h1.symm.trans hp₂)))
  have hcnt : (range cell).Countable :=
    hccc (range cell) (by rintro _ ⟨k, rfl⟩; exact ⟨hcell_open k, hcell_ne k⟩) hdisj
  have hKcnt : Countable K := by
    have : Countable (range cell) := hcnt.to_subtype
    exact Function.Injective.countable (f := fun k ↦ (⟨cell k, ⟨k, rfl⟩⟩ : range cell))
      fun _ _ h ↦ hcell_inj (congrArg Subtype.val h)
  have hle : #K ≤ ℵ₀ := mk_le_aleph0
  have hlt : ℵ₀ < #K :=
    (aleph0_lt_continuum.trans (cantor 𝔠)).trans two_pow_continuum_lt_mk_K
  exact hlt.not_ge hle

/-- `Space` is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace Space := by
  intro hmc
  let U : K → Set Space := fun k ↦
    Space.core '' univ ∪
      Space.base '' ({k} ×ˢ (univ : Set (ℕ → Bool))) ∪
      Space.dup '' ({k} ×ˢ (univ : Set (ℕ → Bool)))
  have hUo : ∀ k, IsOpen (U k) := fun k ↦
    isOpen_core_base_dup Filter.univ_mem ((isOpen_discrete _).prod isOpen_univ)
  have hUcov : ⋃₀ range U = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    cases z with
    | core x =>
      exact mem_sUnion.mpr ⟨U (Classical.arbitrary K), ⟨_, rfl⟩, Or.inl (Or.inl ⟨x, trivial, rfl⟩)⟩
    | base p =>
      exact mem_sUnion.mpr ⟨U p.1, ⟨_, rfl⟩, Or.inl (Or.inr ⟨p, ⟨rfl, trivial⟩, rfl⟩)⟩
    | dup p =>
      exact mem_sUnion.mpr ⟨U p.1, ⟨_, rfl⟩, Or.inr ⟨p, ⟨rfl, trivial⟩, rfl⟩⟩
  obtain ⟨R, hRo, hRcov, hRpf, hRref⟩ :=
    hmc.pointFinite_refinement (range U) (by rintro _ ⟨k, rfl⟩; exact hUo k) hUcov
  let pt : K → Space := fun k ↦ Space.dup (k, fun _ ↦ false)
  have hex : ∀ k : K, ∃ r ∈ R, pt k ∈ r := fun k ↦
    mem_sUnion.mp (hRcov ▸ mem_univ (pt k))
  choose r hrR hptr using hex
  have hrsub : ∀ k : K, r k ⊆ U k := fun k ↦ by
    obtain ⟨_, ⟨k', rfl⟩, hrk'⟩ := hRref (r k) (hrR k)
    have hmem : pt k ∈ U k' := hrk' (hptr k)
    have hk' : k = k' := by
      rcases hmem with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨p, ⟨hp1, _⟩, hp2⟩
      · cases h
      · cases h
      · exact (Prod.mk.inj (dup_injective hp2)).1.symm.trans hp1
    exact hk' ▸ hrk'
  have hr_inj : Function.Injective r := fun k₁ k₂ h ↦ by
    have hmem : pt k₁ ∈ U k₂ := hrsub k₂ (h ▸ hptr k₁)
    rcases hmem with (⟨_, _, h'⟩ | ⟨_, _, h'⟩) | ⟨p, ⟨hp1, _⟩, hp2⟩
    · cases h'
    · cases h'
    · exact (Prod.mk.inj (dup_injective hp2)).1.symm.trans hp1
  have hcore_ex : ∀ k : K, ∃ x : UniformUltrafilterOmegaOne, Space.core x ∈ r k := fun k ↦ by
    have hF : Space.core ⁻¹' r k ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      ((hRo (r k) (hrR k)).2.2 _ (hptr k)).choose_spec.2.2.2.2
    exact Filter.nonempty_of_mem hF
  choose cx hcx using hcore_ex
  have hex_inf : ∃ x : UniformUltrafilterOmegaOne, {k : K | cx k = x}.Infinite := by
    by_contra hall
    push Not at hall
    have hfib : ∀ x : UniformUltrafilterOmegaOne, #{k : K // cx k = x} ≤ ℵ₀ := fun x ↦ by
      have : Countable {k : K // cx k = x} := (hall x).countable.to_subtype
      exact mk_le_aleph0
    have hle : #K ≤ #UniformUltrafilterOmegaOne * ℵ₀ := by
      have h1 : #K = #(Σ x : UniformUltrafilterOmegaOne, {k : K // cx k = x}) :=
        mk_congr (Equiv.sigmaFiberEquiv cx).symm
      rw [h1, mk_sigma]
      calc Cardinal.sum (fun x : UniformUltrafilterOmegaOne ↦ #{k : K // cx k = x})
          ≤ Cardinal.sum (fun _ : UniformUltrafilterOmegaOne ↦ (ℵ₀ : Cardinal.{0})) :=
            Cardinal.sum_le_sum _ _ hfib
        _ = #UniformUltrafilterOmegaOne * ℵ₀ := by simp [Cardinal.sum_const]
    rw [mul_aleph0_eq (aleph0_le_mk UniformUltrafilterOmegaOne)] at hle
    exact core_lt_mk_K.not_ge hle
  obtain ⟨x, hxinf⟩ := hex_inf
  have hfin : {v : R | Space.core x ∈ v.val}.Finite := hRpf (Space.core x)
  have hinf' : {v : R | Space.core x ∈ v.val}.Infinite := by
    let g : K → R := fun k ↦ ⟨r k, hrR k⟩
    have hginj : Function.Injective g := fun _ _ h ↦ hr_inj (congrArg Subtype.val h)
    refine (hxinf.image hginj.injOn).mono ?_
    rintro _ ⟨k, hkx, rfl⟩
    exact hkx ▸ hcx k
  exact hinf' hfin

end TopologyByExample.UniformUltrafilterDoubledLarge
