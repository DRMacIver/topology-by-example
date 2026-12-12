/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCoherentDirected

/-!
# Compact open sets in countable coherent core-compact d-spaces

Interpolate pairs of open sets, deciding membership of one point at each step.
The union of the inner sets equals the intersection of the outer sets. The former
description yields openness, the latter compactness by the directed cluster argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CountableCoherentCore

variable {X : Type*} [TopologicalSpace X] [Countable X] [CoreCompactSpace X]

/-- In a countable core-compact space, an open neighbourhood can be refined to an
open intersection of a sequence of open sets, each way below its predecessor. -/
theorem exists_open_intersection {x : X} {U : Set X} (hx : x ∈ U) (ho : IsOpen U) :
    ∃ A : ℕ → Set X, A 0 = U ∧ (∀ n, IsOpen (A n)) ∧ (∀ n, WayBelowOpen (A (n + 1)) (A n)) ∧
      x ∈ ⋂ n, A n ∧ IsOpen (⋂ n, A n) := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ ho x hx
  let P := {p : Set X × Set X // IsOpen p.1 ∧ IsOpen p.2 ∧ WayBelowOpen p.1 p.2}
  let L (p : P) := p.val.1
  let R (p : P) := p.val.2
  have step (n : ℕ) (p : P) :
      ∃ q : P, L p ⊆ L q ∧ WayBelowOpen (R q) (R p) ∧ (e n ∈ R q → e n ∈ L q) := by
    obtain ⟨B, hb, h₁, h₂⟩ := CoreCompactSpace.interpolate p.property.2.1 p.property.2.2
    by_cases h : e n ∈ B
    · obtain ⟨C, hc, h₃, h₄⟩ := CoreCompactSpace.interpolate p.property.2.1 h₂
      exact ⟨⟨(B, C), hb, hc, h₃⟩, h₁.1, h₄, fun _ ↦ h⟩
    exact ⟨⟨(L p, B), p.property.1, hb, h₁⟩, subset_rfl, h₂, fun he ↦ (h he).elim⟩
  choose nextPair hL hR hdec using step
  let s : ℕ → P := Nat.rec ⟨(V, U), hv, ho, hw⟩ nextPair
  have hm : Monotone (fun i ↦ L (s i)) := monotone_nat_of_le_succ fun i ↦ hL i (s i)
  have ha : Antitone (fun i ↦ R (s i)) := antitone_nat_of_succ_le fun i ↦ (hR i (s i)).1
  have eq : (⋂ n, R (s n)) = ⋃ n, L (s n) := by
    ext y
    constructor
    · intro hy
      obtain ⟨i, rfl⟩ := he y
      exact mem_iUnion.mpr ⟨i + 1, hdec i (s i) (mem_iInter.mp hy (i + 1))⟩
    · intro hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      exact mem_iInter.mpr fun j ↦ ha (le_max_right i j)
        ((s (max i j)).property.2.2.1 (hm (le_max_left i j) hi))
  refine ⟨fun n ↦ R (s n), rfl, fun n ↦ (s n).property.2.1, fun n ↦ hR n (s n), ?_, ?_⟩
  · rw [eq]
    exact mem_iUnion.mpr ⟨0, hxv⟩
  · rw [eq]
    exact isOpen_iUnion fun n ↦ (s n).property.1

/-- Countable coherent core-compact d-spaces have a basis of compact open sets. -/
theorem prespectralSpace_of_dSpace [CoherentSpace X] [DSpace X] : PrespectralSpace X where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx ho ↦ ?_
    obtain ⟨A, h0, ha, hw, hmem, hopen⟩ := exists_open_intersection hx ho
    refine ⟨⋂ n, A n, ⟨hopen, ?_⟩, hmem, (iInter_subset A 0).trans_eq h0⟩
    rw [← sInter_range]
    apply isCompact_sInter_of_wayBelow (range_nonempty A)
    · rintro _ ⟨n, rfl⟩
      exact ha n
    · rintro _ ⟨n, rfl⟩
      exact WayBelowOpen.mono (sInter_subset_of_mem (mem_range_self (n + 1))) (hw n) subset_rfl

end TopologyByExample.CountableCoherentCore
