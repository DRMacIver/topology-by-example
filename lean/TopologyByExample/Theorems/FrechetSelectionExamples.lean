/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAlphaTree

/-!
# Fréchet–Urysohn selection on the tree of increasing words

The neighbourhoods at the root are defined by almost covering a family of
sets. If the complement of a set of non-root nodes is not a neighbourhood,
the set contains an infinite part of one of those convergent sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Tree

/-- The tree of increasing words is Fréchet–Urysohn. -/
theorem frechet : FrechetUrysohnSpace Point := by
  let := tree
  change @FrechetUrysohnSpace (Finset ℕ) tree
  constructor
  intro S x hx
  by_cases hs : x ∈ S
  · exact ⟨fun _ ↦ x, fun _ ↦ hs, tendsto_const_nhds⟩
  have ho : ¬IsOpen Sᶜ := by
    intro h
    obtain ⟨y, hy, hym⟩ := mem_closure_iff.mp hx _ h hs
    exact hy hym
  have hroot : x = ∅ := by
    by_contra he
    have h : IsOpen {x} := fun hm ↦ False.elim (he (mem_singleton_iff.mp hm).symm)
    obtain ⟨y, hy, hym⟩ := mem_closure_iff.mp hx {x} h rfl
    exact hs ((mem_singleton_iff.mp hy) ▸ hym)
  subst x
  have he : ∃ A, Admissible A ∧ (A ∩ S).Infinite := by
    by_contra! hn
    exact ho fun _ A ha ↦ by simpa only [Set.sdiff_eq, compl_compl] using hn A ha
  obtain ⟨A, ha, hi⟩ := he
  let e := hi.natEmbedding (A ∩ S)
  let f (n : ℕ) : Finset ℕ := e n
  have hf : Function.Injective f := fun _ _ h ↦ e.injective (Subtype.ext h)
  refine ⟨f, fun n ↦ (e n).property.2, tendsto_nhds.mpr fun U hu hx ↦ ?_⟩
  rw [← Nat.cofinite_eq_atTop]
  refine (hf.tendsto_cofinite.eventually (show ∀ᶠ d in cofinite, d ∉ A \ U from
    (hu hx A ha).compl_mem_cofinite)).mono ?_
  exact fun n hn ↦ by_contra fun h ↦ hn ⟨(e n).property.1, h⟩

end TopologyByExample.Alpha.Tree
