/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# Ultrafilter topology on an infinite set

Given a non-principal (free) ultrafilter `𝒰` on a type `α`, the *ultrafilter topology*
`UltrafilterSpace α 𝒰` has underlying set `α` and declares a set `U ⊆ α` to be open iff
`U = ∅` or `U ∈ 𝒰`.

## Main statements

* `TopologyByExample.UltrafilterSpace.t1Space`: `UltrafilterSpace α 𝒰` is `T₁` whenever `𝒰` is
  non-principal.
* `TopologyByExample.UltrafilterSpace.biconnectedSpace`: `UltrafilterSpace α 𝒰` is biconnected.
* `TopologyByExample.UltrafilterSpace.not_soberSpace`: if `α` is infinite and `𝒰` is non-principal,
  `UltrafilterSpace α 𝒰` is not sober (`Set.univ` is irreducible and closed, yet has no generic
  point).
* `TopologyByExample.UltrafilterSpace.not_weightAtMostContinuum`: if `¬(#α ≤ 2 ^ 𝔠)` and `𝒰` is
  non-principal, `UltrafilterSpace α 𝒰` does not have weight at most `𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

/-- The type wrapper for `α` equipped with the ultrafilter topology determined by `𝒰`. -/
structure UltrafilterSpace (α : Type*) (𝒰 : Ultrafilter α) : Type _ where
  /-- The underlying point of `α`. -/
  val : α

namespace UltrafilterSpace

variable {α : Type*} {𝒰 : Ultrafilter α}

/-- The bijection between `UltrafilterSpace α 𝒰` and `α`. -/
def equiv : UltrafilterSpace α 𝒰 ≃ α where
  toFun := val
  invFun := mk
  left_inv _ := rfl
  right_inv _ := rfl

instance instTopologicalSpace : TopologicalSpace (UltrafilterSpace α 𝒰) where
  IsOpen U := U = ∅ ∨ val '' U ∈ 𝒰
  isOpen_univ := Or.inr (by
    have : val '' (Set.univ : Set (UltrafilterSpace α 𝒰)) = Set.univ := by
      ext x; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨⟨x⟩, trivial, rfl⟩⟩
    rw [this]
    exact Filter.univ_mem)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | hV
      · exact Or.inl (inter_empty U)
      · right
        have heq : val '' (U ∩ V) = (val '' U) ∩ (val '' V) :=
          Set.image_inter equiv.injective
        rw [heq]
        exact Filter.inter_mem hU hV
  isOpen_sUnion S hS := by
    by_cases hempty : ⋃₀ S = ∅
    · exact Or.inl hempty
    · right
      obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hempty
      obtain ⟨U, hUS, hxU⟩ := mem_sUnion.mp hx
      have hUmem : val '' U ∈ 𝒰 := (hS U hUS).resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x, hxU⟩)
      exact Filter.mem_of_superset hUmem (Set.image_mono (subset_sUnion_of_mem hUS))

theorem isOpen_iff {U : Set (UltrafilterSpace α 𝒰)} :
    IsOpen U ↔ U = ∅ ∨ val '' U ∈ 𝒰 := Iff.rfl

/-- If `𝒰` is non-principal (contains the cofinite filter), then `UltrafilterSpace α 𝒰` is `T₁`. -/
theorem t1Space (hfree : (𝒰 : Filter α) ≤ Filter.cofinite) :
    T1Space (UltrafilterSpace α 𝒰) := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  refine ⟨{y}ᶜ, ?_, hxy, fun h ↦ h rfl⟩
  rw [isOpen_iff]
  right
  have heq : val '' ({y}ᶜ : Set (UltrafilterSpace α 𝒰)) = {y.val}ᶜ := by
    ext a
    constructor
    · rintro ⟨⟨b⟩, hne, rfl⟩ heq
      apply hne
      cases y; cases heq; rfl
    · intro hne
      exact ⟨⟨a⟩, fun h ↦ hne (congrArg val h), rfl⟩
  rw [heq]
  exact hfree (Filter.mem_cofinite.mpr (by simp))

/-- `UltrafilterSpace α 𝒰` is hyperconnected, hence preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (UltrafilterSpace α 𝒰) := by
  refine ⟨fun U V hUo hVo hcov ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ ?_⟩
  have hUmem : val '' U ∈ 𝒰 := hUo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x, hxU⟩)
  have hVmem : val '' V ∈ 𝒰 := hVo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨y, hyV⟩)
  obtain ⟨a, haU, haV⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hUmem hVmem)
  obtain ⟨u, huU, rfl⟩ := haU
  obtain ⟨v, hvV, huv⟩ := haV
  have hEq : u = v := by cases u; cases v; cases huv; rfl
  exact ⟨u, trivial, huU, hEq ▸ hvV⟩

/-- `UltrafilterSpace α 𝒰` is biconnected: in any partition `s ∪ t = univ`, one part lies in `𝒰`,
making the complementary part discrete. -/
theorem biconnectedSpace : BiconnectedSpace (UltrafilterSpace α 𝒰) := by
  have := preconnectedSpace (α := α) (𝒰 := 𝒰)
  refine ⟨fun s t hs ht hdisj hunion ↦ ?_⟩
  have hpart : val '' s ∪ val '' t = Set.univ := by
    rw [← Set.image_union, hunion]
    ext a; exact ⟨fun _ ↦ trivial, fun _ ↦ ⟨⟨a⟩, trivial, rfl⟩⟩
  have hmem_or : val '' s ∈ 𝒰 ∨ val '' t ∈ 𝒰 :=
    (Ultrafilter.union_mem_iff.mp (hpart ▸ Filter.univ_mem))
  have discrete_of_compl : ∀ (A B : Set (UltrafilterSpace α 𝒰)),
      IsPreconnected B → Disjoint A B → val '' A ∈ 𝒰 → B.Subsingleton := by
    intro A B hB hAB hA b₁ hb₁ b₂ hb₂
    by_contra hne
    let U : Set (UltrafilterSpace α 𝒰) := A ∪ {b₁}
    let V : Set (UltrafilterSpace α 𝒰) := A ∪ (B \ {b₁})
    have hUo : IsOpen U := Or.inr (Filter.mem_of_superset hA (Set.image_mono subset_union_left))
    have hVo : IsOpen V := Or.inr (Filter.mem_of_superset hA (Set.image_mono subset_union_left))
    have hcov : B ⊆ U ∪ V := fun b hb ↦ by
      by_cases h : b = b₁
      · exact Or.inl (Or.inr h)
      · exact Or.inr (Or.inr ⟨hb, h⟩)
    obtain ⟨z, hzB, hzU, hzV⟩ :=
      hB U V hUo hVo hcov ⟨b₁, hb₁, Or.inr rfl⟩ ⟨b₂, hb₂, Or.inr ⟨hb₂, fun h ↦ hne h.symm⟩⟩
    rcases hzU with hzA | rfl
    · exact Set.disjoint_left.mp hAB hzA hzB
    · rcases hzV with hzA | ⟨_, hne'⟩
      · exact Set.disjoint_left.mp hAB hzA hzB
      · exact hne' rfl
  rcases hmem_or with hsU | htU
  · exact Or.inr (discrete_of_compl s t ht hdisj hsU)
  · exact Or.inl (discrete_of_compl t s hs hdisj.symm htU)

/-- If `α` is infinite and `𝒰` is non-principal, then `UltrafilterSpace α 𝒰` is not sober:
`Set.univ` is irreducible and closed, yet every singleton is closed and proper. -/
theorem not_soberSpace [Infinite α] (hfree : (𝒰 : Filter α) ≤ Filter.cofinite) :
    ¬SoberSpace (UltrafilterSpace α 𝒰) := by
  intro hsob
  have : T1Space (UltrafilterSpace α 𝒰) := t1Space hfree
  have hirr : IsIrreducible (Set.univ : Set (UltrafilterSpace α 𝒰)) := by
    refine ⟨⟨⟨Classical.arbitrary α⟩, trivial⟩, fun U V hUo hVo ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ ?_⟩
    have hUmem : val '' U ∈ 𝒰 := hUo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x, hxU⟩)
    have hVmem : val '' V ∈ 𝒰 := hVo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨y, hyV⟩)
    obtain ⟨a, haU, haV⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hUmem hVmem)
    obtain ⟨u, huU, rfl⟩ := haU
    obtain ⟨v, hvV, huv⟩ := haV
    have hEq : u = v := by cases u; cases v; cases huv; rfl
    exact ⟨u, trivial, huU, hEq ▸ hvV⟩
  have hgen := hsob.toQuasiSober.sober hirr isClosed_univ
  obtain ⟨x, hx⟩ := hgen
  have hcl : closure ({x} : Set (UltrafilterSpace α 𝒰)) = Set.univ := by
    simpa [IsGenericPoint] using hx
  rw [isClosed_singleton.closure_eq] at hcl
  obtain ⟨a, ha⟩ := exists_ne x.val
  have hmem : (⟨a⟩ : UltrafilterSpace α 𝒰) ∈ ({x} : Set (UltrafilterSpace α 𝒰)) := by
    rw [hcl]; trivial
  exact ha (congrArg val hmem)

/-- Any `T₀` space of weight at most `𝔠` has cardinality at most `2 ^ 𝔠`. -/
theorem not_weightAtMostContinuum (hfree : (𝒰 : Filter α) ≤ Filter.cofinite)
    (hcard : ¬(#α ≤ 2 ^ Cardinal.continuum)) :
    ¬WeightAtMostContinuum (UltrafilterSpace α 𝒰) := by
  intro hw
  have : T1Space (UltrafilterSpace α 𝒰) := t1Space hfree
  obtain ⟨B, hBbas, hBcard⟩ := hw.out
  let f : UltrafilterSpace α 𝒰 → Set B := fun x ↦ {b : B | x ∈ (b : Set (UltrafilterSpace α 𝒰))}
  have hf_inj : Function.Injective f := by
    intro x y hxy
    by_contra hne
    have hopen : IsOpen ({y}ᶜ : Set (UltrafilterSpace α 𝒰)) := isClosed_singleton.isOpen_compl
    obtain ⟨U, hUB, hxU, hUsub⟩ :=
      hBbas.exists_subset_of_mem_open (show x ∈ ({y}ᶜ : Set (UltrafilterSpace α 𝒰)) from hne) hopen
    have hmem : (⟨U, hUB⟩ : B) ∈ f x := hxU
    rw [hxy] at hmem
    exact hUsub hmem rfl
  have h1 : #(UltrafilterSpace α 𝒰) ≤ #(Set B) := Cardinal.mk_le_of_injective hf_inj
  rw [Cardinal.mk_set] at h1
  have h2 : (2 : Cardinal) ^ #B ≤ 2 ^ Cardinal.continuum :=
    Cardinal.power_le_power_left (by norm_num) hBcard
  have h3 : #α = #(UltrafilterSpace α 𝒰) := (Cardinal.mk_congr equiv).symm
  exact hcard (h3 ▸ h1.trans h2)

/-- Existence of a non-principal ultrafilter on any infinite type. -/
theorem exists_free_ultrafilter (α : Type*) [Infinite α] :
    ∃ 𝒰 : Ultrafilter α, (𝒰 : Filter α) ≤ Filter.cofinite :=
  ⟨Ultrafilter.of Filter.cofinite, Ultrafilter.of_le Filter.cofinite⟩

end UltrafilterSpace

end TopologyByExample
