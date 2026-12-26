/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LevelRefinementRemainder
public import TopologyByExample.Theorems.PiBases
import TopologyByExample.Operators.PairSelection

/-!
# Local π-bases on the refined remainder

A countable family of infinite subsets of the natural numbers can be
split by one set. The resulting two clopens of the remainder prevent a
countable local π-base there whenever the remainder is open.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LevelRefinement.Beta

open NovakAccumulation StoneCechRemainder

variable {h : Ultrafilter ℕ → ℕ}

/-- A single partition splits each member of a countable family of infinite sets. -/
theorem split_countable {I : Type} [Countable I] (A : I → Set ℕ) (ha : ∀ i, (A i).Infinite) :
    ∃ H : Set ℕ, ∀ i, (A i \ H).Infinite ∧ (A i \ Hᶜ).Infinite := by
  obtain ⟨f, hi, hm⟩ := exists_injective_mem_of_infinite
    (A := fun i : I × ℕ × Bool ↦ A i.1) fun i ↦ ha i.1
  let H := range fun i : I × ℕ ↦ f (i.1, i.2, true)
  have hin (i : I) (b : Bool) : (range fun n : ℕ ↦ f (i, n, b)).Infinite :=
    infinite_range_of_injective fun _ _ e ↦ (Prod.mk.inj (Prod.mk.inj (hi e)).2).1
  refine ⟨H, fun i ↦ ⟨(hin i false).mono ?_, (hin i true).mono ?_⟩⟩
  · rintro _ ⟨n, rfl⟩
    refine ⟨hm (i, n, false), ?_⟩
    rintro ⟨j, he⟩
    have : true = false := (Prod.mk.inj (Prod.mk.inj (hi he)).2).2
    contradiction
  rintro _ ⟨n, rfl⟩
  exact ⟨hm (i, n, true), fun h ↦ h ⟨(i, n), rfl⟩⟩

/-- Each nonempty refined open set in the free part contains an ordinary basic clopen. -/
theorem basic_inside {U : Set (Space h)} (ho : IsOpen U) (hn : U.Nonempty)
    (hs : U ⊆ free h) : ∃ A : Set ℕ, A.Infinite ∧
      ∀ p : free h, forget p ∈ basicSet A → p.val ∈ U := by
  obtain ⟨p, hp⟩ := hn
  obtain ⟨V, hv, hi, ht⟩ := ordinary_interior
    (h := h) (ho.preimage continuous_subtypeVal).isGδ ⟨⟨p, hs hp⟩, hp⟩
  obtain ⟨q, hq⟩ := hi.nonempty
  obtain ⟨_, ⟨A, rfl⟩, hx, ha⟩ := isTopologicalBasis_basic.mem_nhds_iff.mp (hv.mem_nhds hq)
  exact ⟨A, (basicSet_nonempty_iff _).mp ⟨q, hx⟩, fun _ h ↦ ht (ha h)⟩

/-- Distinct principal levels preclude countable π-character. -/
theorem not_countablePiCharacter (hp : InjOn h principals) :
    ¬CountablePiCharacter (Space h) := by
  intro hc
  obtain ⟨u⟩ : Nonempty StoneCechRemainder := inferInstance
  let p : free h := ⟨⟨u.val⟩, u.property⟩
  obtain ⟨B, ⟨hb, hlocal⟩, hc⟩ := hc.out p.val
  let I := {U ∈ B | U ⊆ free h}
  have : Countable I := (hc.mono (show I ⊆ B from fun _ h ↦ h.1)).to_subtype
  choose A ha hA using fun i : I ↦
    basic_inside (hb _ i.property.1).1 (hb _ i.property.1).2 i.property.2
  have hk (T : Set ℕ) (ht : T ∈ u.val) : ∃ i, (A i \ T).Finite := by
    let V := (Space.val : Space h → _) ⁻¹' {v : Ultrafilter ℕ | T ∈ v}
    have hv : IsOpen V := (ultrafilter_isOpen_basic T).preimage continuous_val
    obtain ⟨U, hu, hs⟩ := hlocal _ ((open_free hp).inter hv) ⟨p.property, ht⟩
    let i : I := ⟨U, hu, hs.trans inter_subset_left⟩
    refine ⟨i, (basic_subset_iff _ _).mp ?_⟩
    intro q hq
    obtain ⟨x, rfl⟩ := forget_surjective (h := h) q
    exact (hs (hA i x hq)).2
  obtain ⟨H, hH⟩ := split_countable A ha
  by_cases hh : H ∈ u.val
  · obtain ⟨i, hi⟩ := hk H hh
    exact (hH i).1 hi
  obtain ⟨i, hi⟩ := hk Hᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hh)
  exact (hH i).2 hi

end TopologyByExample.LevelRefinement.Beta
