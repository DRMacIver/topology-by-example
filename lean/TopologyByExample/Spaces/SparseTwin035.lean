/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# `TopologyByExample.Spaces.SparseTwin035`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.HyperfilterSpace
section _Consolidated_001

/-!
# A biconnected space that is not sober, of weight greater than `𝔠`

On a set `X` of cardinality `2 ^ 2 ^ 𝔠` take a free ultrafilter `F` and declare the open sets to
be the members of `F` and the empty set. The space is T₁ (cofinite sets lie in `F`) and any two
nonempty open sets meet, so the whole space is irreducible with no generic point: it is not
sober. It is connected. If it is split into two disjoint parts, one of them, say `s`, is not in
`F`; then each point `x` of `s` is isolated in `s`, since the open set `sᶜ ∪ {x}` meets `s` in
`{x}`, so a connected `s` has at most one point. A T₀ space with a base `B` has at most `2 ^ #B`
points, so every base has more than `𝔠` members.

The space is `TopologyByExample.HyperfilterSpace.Space`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.HyperfilterSpace

/-- The set of families of sets of reals, to carry the ultrafilter topology of its
hyperfilter. -/
def Space : Type := Set (Set ℝ)

/-- The space is infinite. -/
instance : Infinite Space := by
  change Infinite (Set (Set ℝ))
  infer_instance

/-- The ultrafilter topology of the hyperfilter: the open sets are the members of the hyperfilter
and the empty set. -/
noncomputable instance : TopologicalSpace Space where
  IsOpen s := s ∈ hyperfilter Space ∨ s = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter s t hs ht := by
    rcases hs with hs | rfl
    · rcases ht with ht | rfl
      · exact Or.inl (inter_mem hs ht)
      · exact Or.inr (inter_empty s)
    · exact Or.inr (empty_inter t)
  isOpen_sUnion S hS := by
    by_cases h : ∃ s ∈ S, s ∈ hyperfilter Space
    · obtain ⟨s, hsS, hsF⟩ := h
      exact Or.inl (mem_of_superset hsF (subset_sUnion_of_mem hsS))
    · push Not at h
      refine Or.inr (sUnion_eq_empty.2 fun s hs ↦ ?_)
      exact (hS s hs).resolve_left (h s hs)

/-- The open sets are the members of the hyperfilter and the empty set. -/
theorem isOpen_iff {s : Set Space} : IsOpen s ↔ s ∈ hyperfilter Space ∨ s = ∅ := Iff.rfl

/-- The space has cardinality `2 ^ 2 ^ 𝔠`. -/
theorem mk_space : #Space = (2 : Cardinal) ^ (2 : Cardinal) ^ 𝔠 := by
  change #(Set (Set ℝ)) = _
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]

/-- The hyperfilter topology is T₁. -/
instance : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  exact Or.inl (compl_mem_hyperfilter_of_finite (finite_singleton x))

/-- Any two nonempty open sets meet. -/
theorem nonempty_inter {s t : Set Space} (hs : IsOpen s) (ht : IsOpen t)
    (hsn : s.Nonempty) (htn : t.Nonempty) : (s ∩ t).Nonempty := by
  rcases hs with hs | rfl
  · rcases ht with ht | rfl
    · exact Ultrafilter.nonempty_of_mem (inter_mem hs ht)
    · exact absurd htn not_nonempty_empty
  · exact absurd hsn not_nonempty_empty

/-- The whole space is irreducible. -/
theorem isIrreducible_univ : IsIrreducible (univ : Set Space) :=
  ⟨univ_nonempty, fun u v hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ by
    simpa using nonempty_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩⟩

/-- The hyperfilter topology is not sober: the whole space has no generic point. -/
theorem not_soberSpace : ¬SoberSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := QuasiSober.sober isIrreducible_univ isClosed_univ
  have hcl : closure {x} = (univ : Set Space) := hx
  rw [closure_singleton] at hcl
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy ((hcl ▸ mem_univ y : y ∈ ({x} : Set Space)))

/-- A preconnected set outside the ultrafilter has at most one point. -/
theorem subsingleton_of_notMem {s : Set Space} (hs : s ∉ hyperfilter Space)
    (hpc : IsPreconnected s) : s.Subsingleton := by
  intro x hx y hy
  by_contra hxy
  have hc : sᶜ ∈ hyperfilter Space := (Ultrafilter.mem_or_compl_mem _ s).resolve_left hs
  have hU : IsOpen (sᶜ ∪ {x}) := Or.inl (mem_of_superset hc subset_union_left)
  have hV : IsOpen ({x}ᶜ) := Or.inl (compl_mem_hyperfilter_of_finite (finite_singleton x))
  obtain ⟨z, hzs, hzU, hzV⟩ := hpc _ _ hU hV (fun w _ ↦ by
      by_cases hw : w = x
      · exact Or.inl (Or.inr hw)
      · exact Or.inr hw) ⟨x, hx, Or.inr rfl⟩ ⟨y, hy, fun h ↦ hxy h.symm⟩
  rcases hzU with hz | hz
  · exact hz hzs
  · exact hzV hz

/-- The hyperfilter topology is connected. -/
instance : PreconnectedSpace Space := ⟨isIrreducible_univ.isPreirreducible.isPreconnected⟩

/-- The hyperfilter topology is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace Space := by
  refine ⟨fun s t hs ht hst hu ↦ ?_⟩
  · have hts : t = sᶜ := by
      ext z
      constructor
      · exact fun hz hzs ↦ hst.ne_of_mem hzs hz rfl
      · intro hz
        rcases (hu ▸ mem_univ z : z ∈ s ∪ t) with h | h
        · exact absurd h hz
        · exact h
    rcases Ultrafilter.mem_or_compl_mem (hyperfilter Space) s with h | h
    · right
      refine subsingleton_of_notMem ?_ ht
      rw [hts]
      exact fun h' ↦ Ultrafilter.compl_notMem_iff.2 h h'
    · left
      exact subsingleton_of_notMem (fun h' ↦ Ultrafilter.compl_notMem_iff.2 h' h) hs

/-- The hyperfilter topology on `Set (Set ℝ)` has no base of cardinality at most `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  rintro ⟨B, hB, hcard⟩
  let e : Space → Set B := fun x ↦ {b | x ∈ (b : Set Space)}
  have key : ∀ x y : Space, e x = e y → ∀ s, IsOpen s → x ∈ s → y ∈ s := by
    intro x y hxy s hs hxs
    obtain ⟨b, hbB, hxb, hbs⟩ := hB.exists_subset_of_mem_open hxs hs
    have : (⟨b, hbB⟩ : B) ∈ e x := hxb
    rw [hxy] at this
    exact hbs this
  have he : Function.Injective e := fun x y hxy ↦ Inseparable.eq
    (inseparable_iff_forall_isOpen.2 fun s hs ↦ ⟨key x y hxy s hs, key y x hxy.symm s hs⟩)
  have h2 : #Space ≤ 2 ^ #B := (Cardinal.mk_le_of_injective he).trans_eq Cardinal.mk_set
  have h4 : (2 : Cardinal) ^ #B ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left two_ne_zero hcard
  rw [mk_space] at h2
  exact absurd (h2.trans h4) (not_le.2 (Cardinal.cantor _))

end HyperfilterSpace

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.UltrafilterSpace
section _Consolidated_002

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

end
end _Consolidated_002
