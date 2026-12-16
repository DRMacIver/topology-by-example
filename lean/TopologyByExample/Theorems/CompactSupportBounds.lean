/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPrefixes
public import TopologyByExample.Theorems.ScaleCodes

/-!
# `TopologyByExample.Theorems.CompactSupportBounds`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ScaleCardinality
section _Consolidated_001

/-!
# Cardinality of the bounding-scale space

Strict eventual increase makes the scale injective. Its increasing-function
range codes remain injective, and adjoining the countable finite-support
set preserves the exact cardinality b.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A strictly eventually increasing family on a linear order is injective. -/
theorem injective_of_strict_eventual_increase {J : Type*} [LinearOrder J]
    (f : J → ℕ → ℕ) (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    Function.Injective f := by
  intro a b he
  rcases lt_trichotomy a b with hab | hab | hba
  · obtain ⟨n, hn⟩ := (hi a b hab).exists
    exact False.elim ((ne_of_lt hn) (congrFun he n))
  · exact hab
  · obtain ⟨n, hn⟩ := (hi b a hba).exists
    exact False.elim ((ne_of_lt hn) (congrFun he.symm n))

/-- Range coding preserves injectivity of a family of increasing functions. -/
theorem injective_scale_codes {J : Type*} (f : J → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a)) (hi : Function.Injective f) :
    Function.Injective (fun a ↦ rangeCode (f a)) := by
  intro a b h
  exact hi (rangeCode_injective_on_strictMono (hf a) (hf b) h)

/-- The scale plus every finite-support point has cardinality exactly b. -/
theorem cardinal_withFiniteSupport (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    #(withFiniteSupport f) = boundingNumber := by
  have hc : #(range (fun a ↦ rangeCode (f a))) = boundingNumber :=
    (mk_range_eq _ (injective_scale_codes f hf
      (injective_of_strict_eventual_increase f hi))).trans cardinal_boundingIndex
  apply le_antisymm
  · calc
      #(withFiniteSupport f) ≤ #finiteSupport + #(range (fun a ↦ rangeCode (f a))) :=
        mk_union_le _ _
      _ ≤ ℵ₀ + boundingNumber := add_le_add
        (le_aleph0_iff_set_countable.mpr countable_finiteSupport) hc.le
      _ = boundingNumber := Cardinal.add_eq_right aleph0_lt_boundingNumber.le
        aleph0_lt_boundingNumber.le
  · rw [← hc]
    exact mk_le_mk_of_subset subset_union_right

end TopologyByExample.ScaleSets

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactSupportBounds
section _Consolidated_002

/-!
# Compact support bounds and concentration of bounding scales

A compact set of infinite-support binary sequences gives a pointwise bound
on their increasing enumerations. Compactness of the finite-support cores
proves this directly from finite prefixes. It follows that the scale space
is b-concentrated on its countable finite-support subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Every compact set in an open Cantor set admits a common prefix depth. -/
theorem exists_uniform_cylinder {K U : Set (ℕ → Bool)} (hK : IsCompact K)
    (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ n, ∀ x ∈ K, PiNat.cylinder x n ⊆ U := by
  let e := Homeomorph.piUnique (fun _ : Fin 1 ↦ ℕ → Bool)
  obtain ⟨n, hn⟩ := IsCompact.exists_uniform_prefix
    (e.isClosedEmbedding.isCompact_preimage hK) (hU.preimage e.continuous)
    (fun _ hx ↦ hKU hx)
  refine ⟨n, ?_⟩
  intro x hx y hy
  exact hn (e.symm x) hx (show e.symm y ∈ prefixBox (e.symm x) n from fun _ ↦ hy)

/-- Compactness away from finite supports bounds all increasing enumerations pointwise. -/
theorem exists_bound_of_compact_disjoint_finiteSupport {K : Set (ℕ → Bool)}
    (hK : IsCompact K) (hdisj : Disjoint K finiteSupport) :
    ∃ g : ℕ → ℕ, ∀ f : ℕ → ℕ, StrictMono f → rangeCode f ∈ K → ∀ n, f n ≤ g n := by
  have hcore (n : ℕ) : supportBound n ⊆ Kᶜ := by
    intro x hx hxK
    exact Set.disjoint_left.mp hdisj hxK (supportBound_subset_finiteSupport n hx)
  choose g hg using fun n ↦ exists_uniform_cylinder (isCompact_supportBound n)
    hK.isClosed.isOpen_compl (hcore n)
  refine ⟨g, ?_⟩
  intro f hf hfk n
  by_contra! hfn
  have ht : truncate (rangeCode f) (g n) ∈ supportBound n :=
    truncate_mem_supportBound (rangeCode_sparse_prefix hf hfn)
  exact hg n _ ht (fun k hk ↦ (truncate_apply_of_lt _ hk).symm) hfk

/-- Concentration means every open superset of the specified core leaves fewer than κ points. -/
def ConcentratedOn (A Q : Set (ℕ → Bool)) (κ : Cardinal) : Prop :=
  ∀ U : Set (ℕ → Bool), IsOpen U → Q ⊆ U → #(A \ U : Set (ℕ → Bool)) < κ

/-- A bounding scale with finite supports is b-concentrated on those finite-support points. -/
theorem concentrated_withFiniteSupport (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) :
    ConcentratedOn (withFiniteSupport f) finiteSupport boundingNumber := by
  intro U hU hQU
  have hd : Disjoint Uᶜ finiteSupport := Set.disjoint_left.mpr fun _ hx hq ↦ hx (hQU hq)
  obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport hU.isClosed_compl.isCompact hd
  obtain ⟨a, ha⟩ : ∃ a, ¬f a ≤ᶠ[atTop] g := by
    by_contra! h
    exact hu ⟨g, by rintro _ ⟨a, rfl⟩; exact h a⟩
  have hs : withFiniteSupport f \ U ⊆ range (fun b : Iio a ↦ rangeCode (f b.val)) := by
    rintro x ⟨hxf, hxU⟩
    rcases hxf with hfin | ⟨b, rfl⟩
    · exact False.elim (hxU (hQU hfin))
    · have hbg : f b ≤ᶠ[atTop] g := Eventually.of_forall (hg _ (hf b) hxU)
      have hba : b < a := by
        by_contra! hab
        apply ha
        rcases hab.eq_or_lt with he | hlt
        · exact he ▸ hbg
        · have hab : f a ≤ᶠ[atTop] f b := (hi a b hlt).mono fun _ hn ↦ hn.le
          exact hab.trans hbg
      exact ⟨⟨b, hba⟩, rfl⟩
  exact (mk_le_mk_of_subset hs).trans_lt (mk_range_le.trans_lt (cardinal_initial_boundingIndex a))

end TopologyByExample.ScaleSets

end
end _Consolidated_002
