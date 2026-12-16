/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne

/-!
# Uniform ultrafilter doubled Cantor space

We combine the countably incomplete uniform ultrafilter `UniformUltrafilterOmegaOne.ultra` on
`ω₁ × ℕ` with two copies `base` and `dup` of the Cantor set `ℕ → Bool`, obtaining
`UniformUltrafilterDoubledCantor = (ω₁ × ℕ) ⊔ (ℕ → Bool) ⊔ (ℕ → Bool)`.

Open sets are those whose `core`-trace lies in `ultra` whenever it is nonempty, whose `base`-trace
is open in the Cantor set, and such that every `dup c ∈ U` has a Cantor open neighbourhood `W` of
`c` with `dup '' W ⊆ U`, `base '' (W \ {c}) ⊆ U`, and `core ⁻¹' U ∈ ultra`.

In ZFC, this space is a nondegenerate, $T_1$, biconnected, dispersion-free (Lipham) space that is
non-Hausdorff, non-separable, non-first-countable, non-Lindelöf, non-paracompact, non-compact,
non-$\sigma$-compact, non-Baire, has **no countable dispersion set**, is **not locally connected**,
is **not homogeneous**, and is vacuously countable dense homogeneous.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- The uniform ultrafilter doubled Cantor space `(ω₁ × ℕ) ⊔ C ⊔ C`. -/
inductive UniformUltrafilterDoubledCantor : Type
  | core (x : UniformUltrafilterOmegaOne)
  | base (c : ℕ → Bool)
  | dup (c : ℕ → Bool)

namespace UniformUltrafilterDoubledCantor

/-- The countably incomplete uniform ultrafilter on `ω₁ × ℕ` used on the core. -/
abbrev F : Ultrafilter UniformUltrafilterOmegaOne := UniformUltrafilterOmegaOne.ultra

theorem core_injective : Function.Injective core := fun _ _ h ↦ by cases h; rfl
theorem base_injective : Function.Injective base := fun _ _ h ↦ by cases h; rfl
theorem dup_injective : Function.Injective dup := fun _ _ h ↦ by cases h; rfl

/-- Topology on `UniformUltrafilterDoubledCantor`. -/
instance instTopologicalSpace : TopologicalSpace UniformUltrafilterDoubledCantor where
  IsOpen U :=
    ((∃ x, core x ∈ U) → core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne)) ∧
    IsOpen (base ⁻¹' U) ∧
    (∀ c : ℕ → Bool, dup c ∈ U →
      ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧
        (∀ c' ∈ W, dup c' ∈ U) ∧
        (∀ c' ∈ W, c' ≠ c → base c' ∈ U) ∧
        core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne))
  isOpen_univ :=
    ⟨fun _ ↦ Filter.univ_mem, isOpen_univ,
     fun _ _ ↦ ⟨Set.univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _,
       fun _ _ _ ↦ mem_univ _, Filter.univ_mem⟩⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun ⟨x, hx⟩ ↦ Filter.inter_mem (h₁.1 ⟨x, hx.1⟩) (h₂.1 ⟨x, hx.2⟩),
      h₁.2.1.inter h₂.2.1, fun c hc ↦ ?_⟩
    obtain ⟨W₁, hW₁o, hcW₁, hd₁, hb₁, hu₁⟩ := h₁.2.2 c hc.1
    obtain ⟨W₂, hW₂o, hcW₂, hd₂, hb₂, hu₂⟩ := h₂.2.2 c hc.2
    exact ⟨W₁ ∩ W₂, hW₁o.inter hW₂o, ⟨hcW₁, hcW₂⟩,
      fun c' hc' ↦ ⟨hd₁ c' hc'.1, hd₂ c' hc'.2⟩,
      fun c' hc' hne ↦ ⟨hb₁ c' hc'.1 hne, hb₂ c' hc'.2 hne⟩,
      Filter.inter_mem hu₁ hu₂⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨x, U, hUS, hxU⟩ ↦
        Filter.mem_of_superset ((hS U hUS).1 ⟨x, hxU⟩) fun y hy ↦ ⟨U, hUS, hy⟩,
      by rw [preimage_sUnion]; exact isOpen_biUnion fun U hUS ↦ (hS U hUS).2.1,
      fun c ⟨U, hUS, hcU⟩ ↦ ?_⟩
    obtain ⟨W, hWo, hcW, hd, hb, hu⟩ := (hS U hUS).2.2 c hcU
    exact ⟨W, hWo, hcW, fun c' hc' ↦ ⟨U, hUS, hd c' hc'⟩,
      fun c' hc' hne ↦ ⟨U, hUS, hb c' hc' hne⟩,
      Filter.mem_of_superset hu fun y hy ↦ ⟨U, hUS, hy⟩⟩

theorem isOpen_iff {U : Set UniformUltrafilterDoubledCantor} :
    IsOpen U ↔
      ((∃ x, core x ∈ U) → core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne)) ∧
      IsOpen (base ⁻¹' U) ∧
      (∀ c : ℕ → Bool, dup c ∈ U →
        ∃ W : Set (ℕ → Bool), IsOpen W ∧ c ∈ W ∧
          (∀ c' ∈ W, dup c' ∈ U) ∧
          (∀ c' ∈ W, c' ≠ c → base c' ∈ U) ∧
          core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne)) :=
  Iff.rfl

instance : Nonempty UniformUltrafilterDoubledCantor := ⟨core (⊥, 0)⟩

instance nontrivial : Nontrivial UniformUltrafilterDoubledCantor :=
  ⟨⟨core (⊥, 0), core (⊥, 1), fun h ↦ by cases h⟩⟩

/-- Every `core '' A` with `A ∈ F` is open. -/
private theorem isOpen_core_image {A : Set UniformUltrafilterOmegaOne}
    (hA : A ∈ (F : Filter UniformUltrafilterOmegaOne)) : IsOpen (core '' A) := by
  refine ⟨fun _ ↦ Filter.mem_of_superset hA fun y hy ↦ ⟨y, hy, rfl⟩,
    by
      have : base ⁻¹' (core '' A) = ∅ := by ext c; simp
      rw [this]; exact isOpen_empty,
    fun c ⟨_, _, h⟩ ↦ by cases h⟩

/-- `range base` is open, and more generally `base '' W` is open whenever `W` is open in Cantor. -/
private theorem isOpen_base_image {W : Set (ℕ → Bool)} (hW : IsOpen W) :
    IsOpen (base '' W) := by
  refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h),
    by
      have : base ⁻¹' (base '' W) = W := preimage_image_eq W base_injective
      rwa [this],
    (fun c ⟨_, _, h⟩ ↦ by cases h)⟩

/-- `UniformUltrafilterDoubledCantor` is $T_1$. -/
instance t1Space : T1Space UniformUltrafilterDoubledCantor := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | core p =>
    have hmem : core ⁻¹' ({core p}ᶜ : Set UniformUltrafilterDoubledCantor) ∈
        (F : Filter UniformUltrafilterOmegaOne) := by
      have heq : core ⁻¹' ({core p}ᶜ : Set UniformUltrafilterDoubledCantor) = {p}ᶜ := by
        ext y; simp
      rw [heq]
      exact UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl (by simp)
    have hbase : base ⁻¹' ({core p}ᶜ : Set UniformUltrafilterDoubledCantor) = Set.univ := by
      ext c; simp
    refine ⟨fun _ ↦ hmem, hbase ▸ isOpen_univ,
      fun c _ ↦ ⟨Set.univ, isOpen_univ, mem_univ c, (fun _ _ h ↦ by cases h),
        (fun _ _ _ h ↦ by cases h), hmem⟩⟩
  | base c₀ =>
    have hmem : core ⁻¹' ({base c₀}ᶜ : Set UniformUltrafilterDoubledCantor) ∈
        (F : Filter UniformUltrafilterOmegaOne) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    refine ⟨fun _ ↦ hmem,
      by
        have heq : base ⁻¹' ({base c₀}ᶜ : Set UniformUltrafilterDoubledCantor) = {c₀}ᶜ := by
          ext c; simp
        rw [heq]; exact isClosed_singleton.isOpen_compl,
      fun c _ ↦ ?_⟩
    by_cases hcc : c = c₀
    · subst hcc
      exact ⟨Set.univ, isOpen_univ, mem_univ c, (fun _ _ h ↦ by cases h),
        (fun c' _ hne h ↦ hne (base_injective h)), hmem⟩
    · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, (fun _ _ h ↦ by cases h),
        (fun c' hc' _ h ↦ hc' (base_injective h)), hmem⟩
  | dup c₀ =>
    have hmem : core ⁻¹' ({dup c₀}ᶜ : Set UniformUltrafilterDoubledCantor) ∈
        (F : Filter UniformUltrafilterOmegaOne) :=
      Filter.mem_of_superset Filter.univ_mem fun _ _ h ↦ by cases h
    have hbase : base ⁻¹' ({dup c₀}ᶜ : Set UniformUltrafilterDoubledCantor) = Set.univ := by
      ext c; simp
    refine ⟨fun _ ↦ hmem, hbase ▸ isOpen_univ, fun c hc ↦ ?_⟩
    have hcc : c ≠ c₀ := fun h ↦ hc (congrArg dup h)
    exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc,
      (fun c' hc' h ↦ hc' (dup_injective h)), (fun _ _ _ h ↦ by cases h), hmem⟩

/-- Every open set of the form `core '' A ∪ base '' W ∪ dup '' W` with `A ∈ F` and `W` open is
open. -/
private theorem isOpen_core_base_dup {A : Set UniformUltrafilterOmegaOne}
    (hA : A ∈ (F : Filter UniformUltrafilterOmegaOne)) {W : Set (ℕ → Bool)} (hW : IsOpen W) :
    IsOpen (core '' A ∪ base '' W ∪ dup '' W) := by
  have hcore : core ⁻¹' (core '' A ∪ base '' W ∪ dup '' W) ∈
      (F : Filter UniformUltrafilterOmegaOne) :=
    Filter.mem_of_superset hA fun y hy ↦ Or.inl (Or.inl ⟨y, hy, rfl⟩)
  have hbase : base ⁻¹' (core '' A ∪ base '' W ∪ dup '' W) = W := by
    ext c
    simp only [mem_preimage, mem_union, mem_image, reduceCtorEq, and_false, exists_false,
      base.injEq, exists_eq_right, false_or, or_false]
  refine ⟨fun _ ↦ hcore, by rw [hbase]; exact hW, fun c hc ↦ ?_⟩
  have hcW : c ∈ W := by
    rcases hc with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨c', hc', h⟩
    · cases h
    · cases h
    · exact dup_injective h ▸ hc'
  exact ⟨W, hW, hcW, fun c' hc' ↦ Or.inr ⟨c', hc', rfl⟩,
    fun c' hc' _ ↦ Or.inl (Or.inr ⟨c', hc', rfl⟩), hcore⟩

/-- Key connectedness lemma: every nontrivial preconnected subset meets `core` in a set in `F`. -/
private theorem mem_ultra_of_isPreconnected_nontrivial
    {S : Set UniformUltrafilterDoubledCantor} (hS : IsPreconnected S) (hSn : S.Nontrivial) :
    core ⁻¹' S ∈ (F : Filter UniformUltrafilterOmegaOne) := by
  by_contra hnot
  have hA : core ⁻¹' Sᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    (Ultrafilter.mem_or_compl_mem F (core ⁻¹' S)).resolve_left hnot
  -- Case 1: `S` contains some `core p`.
  by_cases hcore : ∃ p, core p ∈ S
  · obtain ⟨p, hpS⟩ := hcore
    obtain ⟨y, hyS, hyp⟩ := hSn.exists_ne (core p)
    let U : Set UniformUltrafilterDoubledCantor := insert (core p) (core '' (core ⁻¹' Sᶜ))
    let V : Set UniformUltrafilterDoubledCantor := {core p}ᶜ
    have hUo : IsOpen U := by
      refine ⟨fun _ ↦ Filter.mem_of_superset hA fun q hq ↦ Or.inr ⟨q, hq, rfl⟩,
        by
          have : base ⁻¹' U = ∅ := by ext c; simp [U]
          rw [this]; exact isOpen_empty,
        fun c hc ↦ by
          rcases hc with h | ⟨_, _, h⟩ <;> cases h⟩
    have hVo : IsOpen V := isClosed_singleton.isOpen_compl
    have hcov : S ⊆ U ∪ V := fun z _ ↦ by
      by_cases hzp : z = core p
      · exact Or.inl (hzp ▸ mem_insert _ _)
      · exact Or.inr hzp
    obtain ⟨z, hzS, hzU, hzp⟩ :=
      hS U V hUo hVo hcov ⟨core p, hpS, mem_insert _ _⟩ ⟨y, hyS, hyp⟩
    rcases hzU with rfl | ⟨q, hqSc, rfl⟩
    · exact hzp rfl
    · exact hqSc hzS
  -- Case 2: `S ⊆ range base ∪ range dup`.
  · push Not at hcore
    obtain ⟨x, hxS, y, hyS, hxy⟩ := hSn
    let coord : UniformUltrafilterDoubledCantor → (ℕ → Bool)
      | core _ => fun _ ↦ false
      | base c => c
      | dup c => c
    by_cases hcoord : ∃ a ∈ S, ∃ b ∈ S, coord a ≠ coord b
    · obtain ⟨a, haS, b, hbS, hab⟩ := hcoord
      have hne : ∃ n, coord a n ≠ coord b n := by
        by_contra hall; push Not at hall; exact hab (funext hall)
      obtain ⟨n, hn⟩ := hne
      let W : Set (ℕ → Bool) := (fun c : ℕ → Bool ↦ c n) ⁻¹' {coord a n}
      have hWo : IsOpen W := (isOpen_discrete {coord a n}).preimage (continuous_apply n)
      have hWco : IsOpen Wᶜ :=
        isOpen_compl_iff.mpr ((isClosed_discrete {coord a n}).preimage (continuous_apply n))
      let U := core '' (core ⁻¹' Sᶜ) ∪ base '' W ∪ dup '' W
      let V := core '' (core ⁻¹' Sᶜ) ∪ base '' Wᶜ ∪ dup '' Wᶜ
      have hUo : IsOpen U := isOpen_core_base_dup hA hWo
      have hVo : IsOpen V := isOpen_core_base_dup hA hWco
      have hcov : S ⊆ U ∪ V := fun z hzS ↦ by
        cases z with
        | core p => exact (hcore p hzS).elim
        | base c =>
          by_cases hc : c ∈ W
          · exact Or.inl (Or.inl (Or.inr ⟨c, hc, rfl⟩))
          · exact Or.inr (Or.inl (Or.inr ⟨c, hc, rfl⟩))
        | dup c =>
          by_cases hc : c ∈ W
          · exact Or.inl (Or.inr ⟨c, hc, rfl⟩)
          · exact Or.inr (Or.inr ⟨c, hc, rfl⟩)
      have haU : a ∈ U := by
        cases a with
        | core p => exact (hcore p haS).elim
        | base c => exact Or.inl (Or.inr ⟨c, rfl, rfl⟩)
        | dup c => exact Or.inr ⟨c, rfl, rfl⟩
      have hbV : b ∈ V := by
        cases b with
        | core p => exact (hcore p hbS).elim
        | base c => exact Or.inl (Or.inr ⟨c, Ne.symm hn, rfl⟩)
        | dup c => exact Or.inr ⟨c, Ne.symm hn, rfl⟩
      obtain ⟨z, hzS, hzU, hzV⟩ := hS U V hUo hVo hcov ⟨a, haS, haU⟩ ⟨b, hbS, hbV⟩
      cases z with
      | core p => exact hcore p hzS
      | base c =>
        have hcW : c ∈ W := by
          rcases hzU with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, _, h⟩
          · cases h
          · exact base_injective h ▸ hc'
          · cases h
        have hcWc : c ∈ Wᶜ := by
          rcases hzV with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, _, h⟩
          · cases h
          · exact base_injective h ▸ hc'
          · cases h
        exact hcWc hcW
      | dup c =>
        have hcW : c ∈ W := by
          rcases hzU with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨c', hc', h⟩
          · cases h
          · cases h
          · exact dup_injective h ▸ hc'
        have hcWc : c ∈ Wᶜ := by
          rcases hzV with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨c', hc', h⟩
          · cases h
          · cases h
          · exact dup_injective h ▸ hc'
        exact hcWc hcW
    · -- All points of `S` share the same Cantor coordinate `c₀`, so `S = {base c₀, dup c₀}`.
      push Not at hcoord
      let c₀ := coord x
      have hall : ∀ z ∈ S, z = base c₀ ∨ z = dup c₀ := fun z hzS ↦ by
        have heq := hcoord z hzS x hxS
        cases z with
        | core p => exact (hcore p hzS).elim
        | base c => exact Or.inl (congrArg base heq)
        | dup c => exact Or.inr (congrArg dup heq)
      have hbc : base c₀ ∈ S := by
        rcases hall x hxS with hx | hx
        · exact hx ▸ hxS
        · rcases hall y hyS with hy | hy
          · exact hy ▸ hyS
          · exact (hxy (hx.trans hy.symm)).elim
      have hdc : dup c₀ ∈ S := by
        rcases hall x hxS with hx | hx
        · rcases hall y hyS with hy | hy
          · exact (hxy (hx.trans hy.symm)).elim
          · exact hy ▸ hyS
        · exact hx ▸ hxS
      let U : Set UniformUltrafilterDoubledCantor := range base
      let V : Set UniformUltrafilterDoubledCantor :=
        core '' (core ⁻¹' Sᶜ) ∪ base '' ({c₀}ᶜ) ∪ range dup
      have hUo : IsOpen U := by
        dsimp [U]; rw [← image_univ]; exact isOpen_base_image isOpen_univ
      have hVo : IsOpen V := by
        have hcoreV : core ⁻¹' V ∈ (F : Filter UniformUltrafilterOmegaOne) :=
          Filter.mem_of_superset hA fun q hq ↦ Or.inl (Or.inl ⟨q, hq, rfl⟩)
        have hbaseV : base ⁻¹' V = {c₀}ᶜ := by
          ext c; simp [V]
        refine ⟨fun _ ↦ hcoreV, by rw [hbaseV]; exact isClosed_singleton.isOpen_compl, fun c _ ↦ ?_⟩
        by_cases hcc : c = c₀
        · subst hcc
          exact ⟨Set.univ, isOpen_univ, mem_univ c₀, fun c' _ ↦ Or.inr ⟨c', rfl⟩,
            fun c' _ hne ↦ Or.inl (Or.inr ⟨c', hne, rfl⟩), hcoreV⟩
        · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, fun c' _ ↦ Or.inr ⟨c', rfl⟩,
            fun c' hc' _ ↦ Or.inl (Or.inr ⟨c', hc', rfl⟩), hcoreV⟩
      have hcov : S ⊆ U ∪ V := fun z hzS ↦ by
        rcases hall z hzS with rfl | rfl
        · exact Or.inl ⟨c₀, rfl⟩
        · exact Or.inr (Or.inr ⟨c₀, rfl⟩)
      obtain ⟨z, hzS, hzU, hzV⟩ :=
        hS U V hUo hVo hcov ⟨base c₀, hbc, ⟨c₀, rfl⟩⟩ ⟨dup c₀, hdc, Or.inr ⟨c₀, rfl⟩⟩
      rcases hall z hzS with rfl | rfl
      · rcases hzV with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩
        · cases h
        · exact hc' (base_injective h)
        · cases h
      · obtain ⟨_, h⟩ := hzU; cases h

/-- `UniformUltrafilterDoubledCantor` is preconnected. -/
instance preconnectedSpace : PreconnectedSpace UniformUltrafilterDoubledCantor := by
  refine ⟨fun U V hUo hVo hcov ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ ?_⟩
  by_contra hemp
  rw [Set.not_nonempty_iff_eq_empty] at hemp
  have hdisj : Disjoint U V := by
    rw [Set.disjoint_iff_inter_eq_empty]
    simpa [univ_inter] using hemp
  have huniv : U ∪ V = Set.univ := eq_univ_of_univ_subset hcov
  -- Both `U` and `V` are clopen, so `base ⁻¹' U` and `base ⁻¹' V` partition `ℕ → Bool`.
  -- If `U` meets `core`, then `core ⁻¹' U ∈ F`, so `V` cannot meet `core` or `dup`.
  -- Wait: then `V ⊆ range base`, so `V` is nonempty open in `range base`, hence `base c ∈ V`
  -- for some `c`. Then `dup c` must be in `U` (since `U ∪ V = univ` and `V ⊆ range base`),
  -- so `U` contains `base '' (W \ {c})` for an open `W ∋ c`, which meets `base ⁻¹' V` (Cantor
  -- set has no isolated points!), contradicting `Disjoint U V`!
  have hnot_subset_base : ∀ {A B : Set UniformUltrafilterDoubledCantor},
      IsOpen A → IsOpen B → A ∪ B = Set.univ → Disjoint A B → A.Nonempty →
      ¬(A ⊆ range base) := by
    intro A B hAo hBo hAB hdisjAB ⟨a, haA⟩ hAsub
    obtain ⟨c, rfl⟩ := hAsub haA
    have hdupB : dup c ∈ B := by
      have : dup c ∈ A ∪ B := hAB ▸ mem_univ _
      refine this.resolve_left fun h ↦ ?_
      obtain ⟨_, hc⟩ := hAsub h; cases hc
    obtain ⟨W, hWo, hcW, -, hbB, -⟩ := hBo.2.2 c hdupB
    have hU₀o : IsOpen (W ∩ base ⁻¹' A) := hWo.inter hAo.2.1
    have hcU₀ : c ∈ W ∩ base ⁻¹' A := ⟨hcW, haA⟩
    -- Cantor set `ℕ → Bool` has no isolated points, so `W ∩ base ⁻¹' A` contains `c' ≠ c`.
    obtain ⟨c', ⟨hc'W, hc'A⟩, hne⟩ : ∃ c' ∈ W ∩ base ⁻¹' A, c' ≠ c := by
      rw [isOpen_pi_iff] at hU₀o
      obtain ⟨I, u, hu, hsub⟩ := hU₀o c hcU₀
      let N : ℕ := I.sup id + 1
      have hN : N ∉ I := fun h ↦ by
        have := Finset.le_sup (f := id) h
        dsimp [id] at this; omega
      let c' : ℕ → Bool := Function.update c N (!c N)
      have hc'mem : c' ∈ W ∩ base ⁻¹' A := by
        apply hsub
        intro i hi
        have hin : i ≠ N := fun h ↦ hN (h ▸ hi)
        simpa [c', Function.update_of_ne hin] using (hu i hi).2
      have hne : c' ≠ c := fun h ↦ by
        have := congrFun h N
        simp [c'] at this
      exact ⟨c', hc'mem, hne⟩
    exact disjoint_left.mp hdisjAB hc'A (hbB c' hc'W hne)
  have hUnot : ¬(U ⊆ range base) := hnot_subset_base hUo hVo huniv hdisj ⟨x, hxU⟩
  have hVnot : ¬(V ⊆ range base) :=
    hnot_subset_base hVo hUo (union_comm U V ▸ huniv) hdisj.symm ⟨y, hyV⟩
  have hUcore : core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    obtain ⟨u, huU, hunot⟩ := Set.not_subset.mp hUnot
    cases u with
    | core p => exact hUo.1 ⟨p, huU⟩
    | base c => exact (hunot ⟨c, rfl⟩).elim
    | dup c => exact (hUo.2.2 c huU).choose_spec.2.2.2.2
  have hVcore : core ⁻¹' V ∈ (F : Filter UniformUltrafilterOmegaOne) := by
    obtain ⟨v, hvV, hvnot⟩ := Set.not_subset.mp hVnot
    cases v with
    | core p => exact hVo.1 ⟨p, hvV⟩
    | base c => exact (hvnot ⟨c, rfl⟩).elim
    | dup c => exact (hVo.2.2 c hvV).choose_spec.2.2.2.2
  obtain ⟨p, hpU, hpV⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUcore hVcore)
  exact disjoint_left.mp hdisj hpU hpV

/-- `UniformUltrafilterDoubledCantor` is connected. -/
instance connectedSpace : ConnectedSpace UniformUltrafilterDoubledCantor := ⟨inferInstance⟩

/-- `UniformUltrafilterDoubledCantor` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace UniformUltrafilterDoubledCantor := by
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot
  push Not at hnot
  obtain ⟨p, hpS, hpT⟩ := Filter.nonempty_of_mem
    (Filter.inter_mem (mem_ultra_of_isPreconnected_nontrivial hS hnot.1)
      (mem_ultra_of_isPreconnected_nontrivial hT hnot.2))
  exact disjoint_left.mp hdisj hpS hpT

/-- Any cocountable subset of `range core` is preconnected. -/
private theorem isPreconnected_core_of_countable_compl {D : Set UniformUltrafilterDoubledCantor}
    (hD : D.Countable) : IsPreconnected (range core \ D) := by
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hD.preimage core_injective)
  intro U V hUo hVo _ ⟨_, ⟨⟨p, rfl⟩, _⟩, hpU⟩ ⟨_, ⟨⟨q, rfl⟩, _⟩, hqV⟩
  have hU : core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := hUo.1 ⟨p, hpU⟩
  have hV : core ⁻¹' V ∈ (F : Filter UniformUltrafilterOmegaOne) := hVo.1 ⟨q, hqV⟩
  obtain ⟨r, ⟨hrU, hrV⟩, hrDc⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (Filter.inter_mem hU hV) hDc)
  exact ⟨core r, ⟨⟨r, rfl⟩, hrDc⟩, hrU, hrV⟩

/-- `UniformUltrafilterDoubledCantor` has no countable dispersion set (hence also no dispersion
point). -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet UniformUltrafilterDoubledCantor := by
  rintro ⟨D, hDcnt, hDtd⟩
  have hpc : IsPreconnected (range core \ D) := isPreconnected_core_of_countable_compl hDcnt
  have hsub : range core \ D ⊆ Dᶜ := fun _ hx ↦ hx.2
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  have hDc' : core ⁻¹' (insert (core p) D)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using (hDcnt.insert (core p)).preimage core_injective)
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem hDc'
  have hne : core p ≠ core q := fun h ↦ hq (Or.inl h.symm)
  have hss : (range core \ D).Subsingleton := hDtd (range core \ D) hsub hpc
  exact hne (hss ⟨⟨p, rfl⟩, hp⟩ ⟨⟨q, rfl⟩, fun h ↦ hq (Or.inr h)⟩)

/-- `UniformUltrafilterDoubledCantor` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformUltrafilterDoubledCantor := by
  intro ⟨p, hp⟩
  exact not_hasCountableDispersionSet ⟨{p}, countable_singleton p, hp⟩

/-- `UniformUltrafilterDoubledCantor` is not Hausdorff. -/
theorem not_t2Space : ¬T2Space UniformUltrafilterDoubledCantor := by
  intro _
  obtain ⟨U, V, hUo, hVo, h0, h1, hdisj⟩ :=
    t2_separation (show (core (⊥, 0) : UniformUltrafilterDoubledCantor) ≠ core (⊥, 1) from
      fun h ↦ by cases h)
  obtain ⟨p, hpU, hpV⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hUo.1 ⟨(⊥, 0), h0⟩) (hVo.1 ⟨(⊥, 1), h1⟩))
  exact disjoint_left.mp hdisj hpU hpV

/-- `UniformUltrafilterDoubledCantor` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace UniformUltrafilterDoubledCantor := by
  intro ⟨D, hDcnt, hDdense⟩
  have hDc : core ⁻¹' Dᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by simpa [preimage_compl] using hDcnt.preimage core_injective)
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hDc
  obtain ⟨_, hxD, ⟨q, hqDc, rfl⟩⟩ :=
    hDdense.exists_mem_open (isOpen_core_image hDc) ⟨core p, p, hp, rfl⟩
  exact hqDc hxD

/-- `UniformUltrafilterDoubledCantor` is not first-countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology UniformUltrafilterDoubledCantor := by
  intro hfc
  obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 (core (⊥, 0)))
  have hne : ∀ n : ℕ, ∃ p : UniformUltrafilterOmegaOne, p ≠ (⊥, 0) ∧ core p ∈ B n := by
    intro n
    have hbmem : B n ∈ 𝓝 (core (⊥, 0)) := hB.mem n
    obtain ⟨W, hWb, hWo, h0W⟩ := mem_nhds_iff.mp hbmem
    have hW : core ⁻¹' W ∈ (F : Filter UniformUltrafilterOmegaOne) := hWo.1 ⟨(⊥, 0), h0W⟩
    have hne0 : ({(⊥, 0)}ᶜ : Set UniformUltrafilterOmegaOne) ∈
        (F : Filter UniformUltrafilterOmegaOne) :=
      UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
        (by rw [compl_compl]; exact countable_singleton _)
    obtain ⟨p, hpW, hp0⟩ := Filter.nonempty_of_mem (Filter.inter_mem hW hne0)
    exact ⟨p, hp0, hWb hpW⟩
  choose f hfne hfmem using hne
  have hfcnt : (range f).Countable := countable_range f
  have hVmem : (range f)ᶜ ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl (by simpa using hfcnt)
  have h0V : (⊥, 0) ∈ (range f)ᶜ := fun ⟨n, hn⟩ ↦ hfne n hn
  have hVnhds : core '' (range f)ᶜ ∈ 𝓝 (core (⊥, 0)) :=
    (isOpen_core_image hVmem).mem_nhds ⟨(⊥, 0), h0V, rfl⟩
  obtain ⟨n, hnsub⟩ := hB.mem_iff.mp hVnhds
  obtain ⟨q, hq, hqf⟩ := hnsub (hfmem n)
  exact hq ⟨n, core_injective hqf.symm⟩

/-- For each `α : OmegaOne`, the open set containing `core (α, 0)` and all of
`core '' {x | 1 ≤ x.2} ∪ range base ∪ range dup`. -/
private def coverSet (α : OmegaOne) : Set UniformUltrafilterDoubledCantor :=
  insert (core (α, 0)) (core '' {x : UniformUltrafilterOmegaOne | 1 ≤ x.2} ∪ range base ∪ range dup)

private theorem isOpen_coverSet (α : OmegaOne) : IsOpen (coverSet α) := by
  have hcore : core ⁻¹' coverSet α ∈ (F : Filter UniformUltrafilterOmegaOne) :=
    Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra 1) fun y hy ↦
      Or.inr (Or.inl (Or.inl ⟨y, hy, rfl⟩))
  have hbase : base ⁻¹' coverSet α = Set.univ := by
    ext c; simp [coverSet]
  refine ⟨fun _ ↦ hcore, hbase ▸ isOpen_univ, fun c _ ↦
    ⟨Set.univ, isOpen_univ, mem_univ c, fun c' _ ↦ Or.inr (Or.inr ⟨c', rfl⟩),
      fun c' _ _ ↦ Or.inr (Or.inl (Or.inr ⟨c', rfl⟩)), hcore⟩⟩

private theorem iUnion_coverSet : ⋃ α : OmegaOne, coverSet α = Set.univ := by
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  cases x with
  | core p =>
    rcases p with ⟨α, n⟩
    rcases n with _ | n
    · exact ⟨α, Or.inl rfl⟩
    · exact ⟨⊥, Or.inr (Or.inl (Or.inl ⟨(α, n + 1), Nat.succ_le_succ (Nat.zero_le n), rfl⟩))⟩
  | base c => exact ⟨⊥, Or.inr (Or.inl (Or.inr ⟨c, rfl⟩))⟩
  | dup c => exact ⟨⊥, Or.inr (Or.inr ⟨c, rfl⟩)⟩

private theorem mem_coverSet_iff_zero {α β : OmegaOne} :
    core (β, 0) ∈ coverSet α ↔ β = α := by
  constructor
  · rintro (h | ((⟨y, hy, h⟩ | ⟨_, h⟩) | ⟨_, h⟩))
    · exact congrArg Prod.fst (core_injective h)
    · have hy0 := congrArg Prod.snd (core_injective h)
      dsimp at hy hy0; omega
    · cases h
    · cases h
  · rintro rfl; exact Or.inl rfl

/-- `UniformUltrafilterDoubledCantor` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace UniformUltrafilterDoubledCantor := by
  intro hl
  obtain ⟨t, htcnt, htcov⟩ :=
    hl.isLindelof_univ.elim_countable_subcover coverSet isOpen_coverSet (by rw [iUnion_coverSet])
  have huniv : t = Set.univ := by
    ext α
    simp only [mem_univ, iff_true]
    have hmem : core (α, 0) ∈ ⋃ β ∈ t, coverSet β := htcov (mem_univ _)
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨β, hβt, hαβ⟩ := hmem
    exact (mem_coverSet_iff_zero.mp hαβ) ▸ hβt
  have hcnt : Countable OmegaOne := Set.countable_univ_iff.mp (huniv ▸ htcnt)
  have hlt : ℵ₀ < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

/-- `UniformUltrafilterDoubledCantor` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace UniformUltrafilterDoubledCantor := by
  intro hp
  obtain ⟨ι, v, hvo, hvcov, hvlf, hvref⟩ :=
    hp.locallyFinite_refinement OmegaOne coverSet isOpen_coverSet iUnion_coverSet
  -- Every `core (α, 0)` belongs to some `v (g α)` which must refine `coverSet α`.
  have hchoose : ∀ α : OmegaOne, ∃ i : ι, core (α, 0) ∈ v i ∧ v i ⊆ coverSet α := by
    intro α
    have hmem : core (α, 0) ∈ ⋃ i, v i := hvcov ▸ mem_univ _
    obtain ⟨i, hi⟩ := mem_iUnion.mp hmem
    obtain ⟨β, hβ⟩ := hvref i
    have hαβ : α = β := mem_coverSet_iff_zero.mp (hβ hi)
    exact ⟨i, hi, hαβ ▸ hβ⟩
  choose g hgmem hgsub using hchoose
  have hginj : Function.Injective g := by
    intro α β h
    have h1 : core (α, 0) ∈ coverSet β := hgsub β (h ▸ hgmem α)
    exact mem_coverSet_iff_zero.mp h1
  -- Local finiteness at `core (⊥, 1)` fails because every `v (g α)` meets every neighborhood of
  -- `core (⊥, 1)` (both have `core`-trace in `F`).
  obtain ⟨W, hWnhds, hWfin⟩ := hvlf (core (⊥, 1))
  obtain ⟨U, hUW, hUo, h1U⟩ := mem_nhds_iff.mp hWnhds
  have hUcore : core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := hUo.1 ⟨(⊥, 1), h1U⟩
  have hmeet : ∀ α : OmegaOne, (v (g α) ∩ W).Nonempty := fun α ↦ by
    have hvcore : core ⁻¹' (v (g α)) ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      (hvo (g α)).1 ⟨(α, 0), hgmem α⟩
    obtain ⟨p, hpv, hpU⟩ := Filter.nonempty_of_mem (Filter.inter_mem hvcore hUcore)
    exact ⟨core p, hpv, hUW hpU⟩
  have hfin : (Set.univ : Set OmegaOne).Finite := by
    have hsub : range g ⊆ {i : ι | (v i ∩ W).Nonempty} := by
      rintro _ ⟨α, rfl⟩; exact hmeet α
    have hpre : g ⁻¹' range g = Set.univ := preimage_range g
    rw [← hpre]
    exact (hWfin.subset hsub).preimage hginj.injOn
  have hcnt : Countable OmegaOne := Set.countable_univ_iff.mp hfin.countable
  have hlt : ℵ₀ < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

/-- `UniformUltrafilterDoubledCantor` is not $\sigma$-compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformUltrafilterDoubledCantor := by
  intro hsc
  -- The closed discrete subset `D = {core (α, 0) | α : OmegaOne}` meets each compact set in a
  -- finite set.
  let D : Set UniformUltrafilterDoubledCantor := range fun α : OmegaOne ↦ core (α, 0)
  have hfin_inter : ∀ K : Set UniformUltrafilterDoubledCantor, IsCompact K → (K ∩ D).Finite := by
    intro K hK
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover coverSet isOpen_coverSet
      (by rw [iUnion_coverSet]; exact subset_univ _)
    have hsub : K ∩ D ⊆ (fun α : OmegaOne ↦ core (α, 0)) '' (t : Set OmegaOne) := by
      rintro _ ⟨hxK, ⟨α, rfl⟩⟩
      have hmem := ht hxK
      simp only [mem_iUnion, exists_prop] at hmem
      obtain ⟨β, hβt, hαβ⟩ := hmem
      exact ⟨α, (mem_coverSet_iff_zero.mp hαβ) ▸ hβt, rfl⟩
    exact (t.finite_toSet.image _).subset hsub
  have hDcnt : D.Countable := by
    have hD_eq : D = ⋃ n : ℕ, compactCovering UniformUltrafilterDoubledCantor n ∩ D := by
      rw [← iUnion_inter, iUnion_compactCovering, univ_inter]
    rw [hD_eq]
    exact countable_iUnion fun n ↦
      (hfin_inter _ (isCompact_compactCovering UniformUltrafilterDoubledCantor n)).countable
  have hcnt : Countable OmegaOne := by
    have hinj : Function.Injective (fun α : OmegaOne ↦ core (α, 0)) :=
      fun _ _ h ↦ congrArg Prod.fst (core_injective h)
    exact Set.countable_univ_iff.mp (by
      have hpre : (fun α : OmegaOne ↦ core (α, 0)) ⁻¹' D = Set.univ := preimage_range _
      rw [← hpre]; exact hDcnt.preimage hinj)
  have hlt : ℵ₀ < #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne]; exact aleph0_lt_aleph_one
  exact hlt.not_ge (Cardinal.mk_le_aleph0_iff.mpr hcnt)

/-- `UniformUltrafilterDoubledCantor` is not Baire. -/
theorem not_baireSpace : ¬BaireSpace UniformUltrafilterDoubledCantor := by
  intro hb
  let D : ℕ → Set UniformUltrafilterDoubledCantor := fun n ↦
    core '' {x : UniformUltrafilterOmegaOne | n ≤ x.2} ∪ range base ∪ range dup
  have hDo : ∀ n, IsOpen (D n) := fun n ↦ by
    have hcore : core ⁻¹' D n ∈ (F : Filter UniformUltrafilterOmegaOne) :=
      Filter.mem_of_superset (UniformUltrafilterOmegaOne.tail_mem_ultra n) fun y hy ↦
        Or.inl (Or.inl ⟨y, hy, rfl⟩)
    have hbase : base ⁻¹' D n = Set.univ := by ext c; simp [D]
    refine ⟨fun _ ↦ hcore, hbase ▸ isOpen_univ, fun c _ ↦
      ⟨Set.univ, isOpen_univ, mem_univ c, fun c' _ ↦ Or.inr ⟨c', rfl⟩,
        fun c' _ _ ↦ Or.inl (Or.inr ⟨c', rfl⟩), hcore⟩⟩
  have hDdense : ∀ n, Dense (D n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro U hUo ⟨x, hxU⟩
    cases x with
    | core p =>
      have hU : core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := hUo.1 ⟨p, hxU⟩
      obtain ⟨q, hqU, hqn⟩ :=
        Filter.nonempty_of_mem (Filter.inter_mem hU (UniformUltrafilterOmegaOne.tail_mem_ultra n))
      exact ⟨core q, hqU, Or.inl (Or.inl ⟨q, hqn, rfl⟩)⟩
    | base c => exact ⟨base c, hxU, Or.inl (Or.inr ⟨c, rfl⟩)⟩
    | dup c => exact ⟨dup c, hxU, Or.inr ⟨c, rfl⟩⟩
  have hdense : Dense (⋂ n : ℕ, D n) := hb.baire_property D hDo hDdense
  obtain ⟨z, hzI, hzU⟩ := hdense.exists_mem_open (isOpen_core_image Filter.univ_mem)
    ⟨core (⊥, 0), (⊥, 0), trivial, rfl⟩
  obtain ⟨p, -, rfl⟩ := hzU
  have hp := mem_iInter.mp hzI (p.2 + 1)
  rcases hp with (⟨q, hq, hqp⟩ | ⟨_, h⟩) | ⟨_, h⟩
  · have hqeq := congrArg Prod.snd (core_injective hqp)
    dsimp at hq hqeq; omega
  · cases h
  · cases h

/-- `UniformUltrafilterDoubledCantor` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformUltrafilterDoubledCantor := by
  intro hlc
  let c₀ : ℕ → Bool := fun _ ↦ false
  have hnhds : range base ∈ 𝓝 (base c₀) :=
    (by rw [← image_univ]; exact isOpen_base_image isOpen_univ : IsOpen (range base)).mem_nhds
      ⟨c₀, rfl⟩
  obtain ⟨V, hVnhds, hVpc, hVsub⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp hlc (base c₀) (range base) hnhds
  obtain ⟨U, hUV, hUo, hc₀U⟩ := mem_nhds_iff.mp hVnhds
  have hUbase : IsOpen (base ⁻¹' U) := hUo.2.1
  rw [isOpen_pi_iff] at hUbase
  obtain ⟨I, u, hu, hsub⟩ := hUbase c₀ hc₀U
  let N : ℕ := I.sup id + 1
  have hN : N ∉ I := fun h ↦ by
    have := Finset.le_sup (f := id) h
    dsimp [id] at this; omega
  let c₁ : ℕ → Bool := Function.update c₀ N true
  have hc₁U : base c₁ ∈ U := by
    apply hsub
    intro i hi
    have hin : i ≠ N := fun h ↦ hN (h ▸ hi)
    simpa [c₁, Function.update_of_ne hin] using (hu i hi).2
  let W₀ : Set (ℕ → Bool) := (fun c : ℕ → Bool ↦ c N) ⁻¹' {false}
  let W₁ : Set (ℕ → Bool) := (fun c : ℕ → Bool ↦ c N) ⁻¹' {true}
  have hW₀o : IsOpen (base '' W₀) :=
    isOpen_base_image ((isOpen_discrete {false}).preimage (continuous_apply N))
  have hW₁o : IsOpen (base '' W₁) :=
    isOpen_base_image ((isOpen_discrete {true}).preimage (continuous_apply N))
  have hcov : V ⊆ base '' W₀ ∪ base '' W₁ := fun z hzV ↦ by
    obtain ⟨c, rfl⟩ := hVsub hzV
    cases hc : c N
    · exact Or.inl ⟨c, hc, rfl⟩
    · exact Or.inr ⟨c, hc, rfl⟩
  obtain ⟨_, _, ⟨c, hc0, rfl⟩, ⟨c', hc1, hcc'⟩⟩ :=
    hVpc (base '' W₀) (base '' W₁) hW₀o hW₁o hcov
      ⟨base c₀, hUV hc₀U, ⟨c₀, rfl, rfl⟩⟩
      ⟨base c₁, hUV hc₁U, ⟨c₁, by simp [W₁, c₁], rfl⟩⟩
  have heq : c' = c := base_injective hcc'
  rw [heq] at hc1
  exact Bool.false_ne_true (hc0.symm.trans hc1)

/-- `UniformUltrafilterDoubledCantor` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UniformUltrafilterDoubledCantor := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out (base fun _ ↦ false) (core (⊥, 0))
  let U : Set UniformUltrafilterDoubledCantor := h '' range base
  have hUo : IsOpen U :=
    h.isOpenMap _ (by rw [← image_univ]; exact isOpen_base_image isOpen_univ)
  have h0U : core (⊥, 0) ∈ U := ⟨base fun _ ↦ false, ⟨_, rfl⟩, hh⟩
  have hUcore : core ⁻¹' U ∈ (F : Filter UniformUltrafilterOmegaOne) := hUo.1 ⟨(⊥, 0), h0U⟩
  have hne0 : ({(⊥, 0)}ᶜ : Set UniformUltrafilterOmegaOne) ∈
      (F : Filter UniformUltrafilterOmegaOne) :=
    UniformUltrafilterOmegaOne.mem_ultra_of_countable_compl
      (by rw [compl_compl]; exact countable_singleton _)
  obtain ⟨p, hpU, hp0⟩ := Filter.nonempty_of_mem (Filter.inter_mem hUcore hne0)
  have h0b : h.symm (core (⊥, 0)) ∈ range base := by
    obtain ⟨b, hb, hbe⟩ := h0U; rwa [← hbe, h.symm_apply_apply]
  have hpb : h.symm (core p) ∈ range base := by
    obtain ⟨b, hb, hbe⟩ := hpU; rwa [← hbe, h.symm_apply_apply]
  obtain ⟨c₀, hc₀⟩ := h0b
  obtain ⟨c₁, hc₁⟩ := hpb
  have hcne : c₀ ≠ c₁ := fun hceq ↦ by
    have : h.symm (core (⊥, 0)) = h.symm (core p) := hc₀.symm.trans (hceq ▸ hc₁)
    exact hp0 (core_injective (h.symm.injective this)).symm
  obtain ⟨A, B, hAo, hBo, hc₀A, hc₁B, hABdisj⟩ := t2_separation hcne
  let UA := h '' (base '' A)
  let UB := h '' (base '' B)
  have hUAo : IsOpen UA := h.isOpenMap _ (isOpen_base_image hAo)
  have hUBo : IsOpen UB := h.isOpenMap _ (isOpen_base_image hBo)
  have h0UA : core (⊥, 0) ∈ UA :=
    ⟨base c₀, ⟨c₀, hc₀A, rfl⟩, by rw [hc₀, h.apply_symm_apply]⟩
  have hpUB : core p ∈ UB :=
    ⟨base c₁, ⟨c₁, hc₁B, rfl⟩, by rw [hc₁, h.apply_symm_apply]⟩
  obtain ⟨q, hqA, hqB⟩ :=
    Filter.nonempty_of_mem (Filter.inter_mem (hUAo.1 ⟨(⊥, 0), h0UA⟩) (hUBo.1 ⟨p, hpUB⟩))
  obtain ⟨_, ⟨a, haA, rfl⟩, hqa⟩ := hqA
  obtain ⟨_, ⟨b, hbB, rfl⟩, hqb⟩ := hqB
  have hab : a = b := base_injective (h.injective (hqa.trans hqb.symm))
  exact disjoint_left.mp hABdisj haA (hab ▸ hbB)

end UniformUltrafilterDoubledCantor

end TopologyByExample
