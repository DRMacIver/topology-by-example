/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Set.Card
import Mathlib.Tactic.Choose
import Mathlib.Tactic.TypeStar

/-!
# Discrete layers and dimension in Alexandrov spaces

Along a specialisation, point closures and least neighbourhoods are nested in
opposite directions. When either family consists of finite sets, their sizes
and an enumeration of each set give a countable cover by discrete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.SigmaDiscreteSpace

variable {X : Type*} [TopologicalSpace X]

/-- Countably many discrete subspaces give a cover by zero-dimensional subspaces. -/
theorem countableDimensional [SigmaDiscreteSpace X] : CountableDimensionalSpace X := by
  obtain ⟨A, hc, hd⟩ := out (X := X)
  refine ⟨A, hc, fun n ↦ ?_⟩
  have := (hd n).to_subtype
  infer_instance

variable [AlexandrovDiscrete X]

/-- Colour each point by the size of its set and its number in that set.
Comparable finite sets of the same size coincide, so two points of one colour
cannot specialise to one another unless they are equal. -/
theorem of_nested_finite_sets (S : X → Set X) (hm : ∀ x, x ∈ S x)
    (hf : ∀ x, (S x).Finite) (hn : ∀ ⦃x y⦄, x ⤳ y → S x ⊆ S y ∨ S y ⊆ S x) :
    SigmaDiscreteSpace X := by
  classical
  choose! f hi using fun (s : Set X) (hs : s.Finite) ↦ countable_iff_exists_injOn.mp hs.countable
  let c (x : X) := Nat.pair (S x).ncard (f (S x) x)
  refine ⟨fun n ↦ {x | c x = n}, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨c x, rfl⟩,
    fun n ↦ isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨nhdsKer {x}, isOpen_nhdsKer, Subset.antisymm ?_
        (singleton_subset_iff.mpr ⟨subset_nhdsKer rfl, hx⟩)⟩⟩
  rintro y ⟨hy, hy'⟩
  obtain ⟨hsize, hnum⟩ := Nat.pair_eq_pair.mp (show c y = c x from Eq.trans hy' (Eq.symm hx))
  have he : S y = S x := by
    rcases hn (mem_nhdsKer_singleton.mp hy) with h | h
    · exact eq_of_subset_of_ncard_le h hsize.ge (hf x)
    · exact (eq_of_subset_of_ncard_le h hsize.le (hf y)).symm
  rw [he] at hnum
  exact hi (S x) (hf x) (he ▸ hm y) (hm x) hnum

/-- Finite point closures suffice for σ-discreteness in an Alexandrov space. -/
theorem of_finite_closures (h : ∀ x : X, (closure {x}).Finite) : SigmaDiscreteSpace X :=
  of_nested_finite_sets (fun x ↦ closure {x}) (fun _ ↦ subset_closure rfl) h
    fun _ _ hxy ↦ Or.inr (specializes_iff_closure_subset.mp hxy)

/-- Finite least neighbourhoods suffice for σ-discreteness in an Alexandrov space. -/
theorem of_finite_nhdsKer (h : ∀ x : X, (nhdsKer {x}).Finite) : SigmaDiscreteSpace X :=
  of_nested_finite_sets (fun x ↦ nhdsKer {x}) (fun _ ↦ subset_nhdsKer rfl) h
    fun _ _ hxy ↦ Or.inl (specializes_iff_nhdsKer_subset.mp hxy)

end TopologyByExample.SigmaDiscreteSpace
