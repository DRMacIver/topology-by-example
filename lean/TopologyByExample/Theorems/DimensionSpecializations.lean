/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Countable dimension and closed specialisations

In a T₀ space, a zero-dimensional subspace contains at most one point of
each specialisation chain. Countable dimension thus makes every such chain
countable. Countable compactness then suffices to find a common specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T0Space X] [CountableDimensionalSpace X]

/-- Labelling the members of a specialisation chain by the zero-dimensional
pieces containing them gives an injection into the natural numbers. -/
theorem CountableDimensionalSpace.countable_of_comparable {I : Type*} (f : I → X)
    (hf : Function.Injective f) (hc : ∀ i j, f i ⤳ f j ∨ f j ⤳ f i) : Countable I := by
  obtain ⟨Z, hz, hd⟩ := CountableDimensionalSpace.out (X := X)
  choose n hn using fun i ↦ iUnion_eq_univ_iff.mp hz (f i)
  have eq (i j : I) (h : f i ⤳ f j) (he : n i = n j) : i = j := by
    have := hd (n j)
    let x : Z (n j) := ⟨f i, he ▸ hn i⟩
    let y : Z (n j) := ⟨f j, hn j⟩
    have hs : x ⤳ y := IsInducing.subtypeVal.specializes_iff.mp h
    exact hf (congrArg Subtype.val hs.eq)
  have hi : Function.Injective n := by
    intro i j he
    exact (hc i j).elim (fun h ↦ eq i j h he) (fun h ↦ (eq j i h he.symm).symm)
  exact hi.countable

/-- Every nonempty closed countably compact subset contains a closed point. -/
theorem closedPoint_of_countablyCompact_countableDimensional {K : Set X}
    (hc : IsClosed K) (hk : IsCountablyCompact K) (hne : K.Nonempty) :
    ∃ p, IsClosed ({p} : Set X) ∧ p ∈ K := by
  have : Nonempty K := hne.to_subtype
  let R (x y : K) := x.val ⤳ y.val
  have bound (c : Set K) (hchain : IsChain R c) (hn : c.Nonempty) :
      ∃ b, ∀ a ∈ c, R a b := by
    let f (i : c) := i.val.val
    have hi : Function.Injective f := Subtype.val_injective.comp Subtype.val_injective
    have comp (i j : c) : f i ⤳ f j ∨ f j ⤳ f i := by
      rcases eq_or_ne i j with rfl | h
      · exact Or.inl specializes_rfl
      exact hchain i.property j.property (fun e ↦ h (Subtype.ext e))
    have := CountableDimensionalSpace.countable_of_comparable f hi comp
    have : Nonempty c := hn.to_subtype
    let U (i : c) := (closure ({f i} : Set X))ᶜ
    have hd : Directed (· ⊆ ·) U := by
      intro i j
      rcases comp i j with h | h
      · exact ⟨j, compl_subset_compl.mpr h.closure_subset, subset_rfl⟩
      exact ⟨i, subset_rfl, compl_subset_compl.mpr h.closure_subset⟩
    by_contra h
    have cover : K ⊆ ⋃ i, U i := by
      intro x hx
      by_contra hmiss
      refine h ⟨⟨x, hx⟩, fun a ha ↦ specializes_iff_mem_closure.mpr ?_⟩
      exact by_contra fun hno ↦ hmiss (mem_iUnion.mpr ⟨⟨a, ha⟩, hno⟩)
    obtain ⟨i, hi⟩ := hk.elim_directed_cover U (fun _ ↦ isClosed_closure.isOpen_compl) cover hd
    exact hi i.val.property (subset_closure (mem_singleton (f i)))
  obtain ⟨p, hp⟩ := exists_maximal_of_nonempty_chains_bounded bound
    (fun h₁ h₂ ↦ Specializes.trans h₁ h₂)
  refine ⟨p.val, isClosed_of_closure_subset fun q hq ↦ ?_, p.property⟩
  have hpq := specializes_iff_mem_closure.mpr hq
  have hqp : q ⤳ p.val := hp ⟨q, hpq.mem_closed hc p.property⟩ hpq
  exact (hqp.antisymm hpq).eq

variable [CountablyMetacompactSpace X]

/-- Each singleton closure is countably compact and hence contains a closed point. -/
theorem closedPoint_of_countablyMetacompact_countableDimensional (x : X) :
    ∃ p, IsClosed ({p} : Set X) ∧ p ∈ closure ({x} : Set X) :=
  closedPoint_of_countablyCompact_countableDimensional isClosed_closure
    (isCountablyCompact_closure_singleton_of_countablyMetacompact x)
    ⟨x, subset_closure (mem_singleton x)⟩

/-- Nonempty countably metacompact countable-dimensional T₀ spaces have a closed point. -/
theorem hasClosedPoint_of_countablyMetacompact_countableDimensional (hne : ¬ IsEmpty X) :
    HasClosedPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨p, hp, _⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨p, hp⟩

/-- Closed specialisations upgrade limit point compactness to countable compactness. -/
theorem countablyCompact_of_limitPointCompact_countablyMetacompact_countableDimensional
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X := by
  refine countablyCompact_of_limitPointCompact_closedPoints finite_empty (fun x ↦ ?_) hl
  obtain ⟨p, hp, hxp⟩ := closedPoint_of_countablyMetacompact_countableDimensional x
  exact ⟨p, hxp, Or.inl hp⟩

end TopologyByExample
