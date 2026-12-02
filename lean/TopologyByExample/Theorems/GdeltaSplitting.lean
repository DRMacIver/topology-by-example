/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactCharacter
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Closed G-delta splitting under a lower character bound

An intersection of fewer than kappa closed G-delta sets cannot be a singleton
when kappa is uncountable and every local character is at least kappa. Two
points in such an intersection can be separated by disjoint closed G-delta
sets, using a continuous real-valued separator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.CardinalFunctions

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A singleton intersection of G-delta sets has a character bound from the indexing cardinal. -/
theorem localCharacter_le_of_iInter_gdelta_eq_singleton {ι : Type u} {x : X}
    (F : ι → Set X) (hF : ∀ i, IsGδ (F i)) (heq : ⋂ i, F i = {x}) :
    localCharacter x ≤ max ℵ₀ #ι := by
  classical
  choose U hU hFU using fun i => isGδ_iff_eq_iInter_nat.mp (hF i)
  have hcard : #(ι × ℕ) ≤ max ℵ₀ #ι := by
    calc
      #(ι × ℕ) = #ι * ℵ₀ := by simp
      _ ≤ max ℵ₀ #ι * max ℵ₀ #ι := mul_le_mul' (le_max_right _ _) (le_max_left _ _)
      _ = max ℵ₀ #ι := mul_eq_self (le_max_left _ _)
  apply localCharacter_le_of_iInter_eq_singleton (le_max_left _ _) hcard
    (fun p : ι × ℕ => U p.1 p.2) (fun p => hU p.1 p.2)
  ext y
  rw [← heq]
  simp only [mem_iInter, hFU, Prod.forall]

/-- Fewer than kappa G-delta conditions cannot isolate a point of character at least kappa. -/
theorem nontrivial_iInter_gdelta {κ : Cardinal.{u}} (hκ : ℵ₀ < κ)
    (hχ : ∀ x : X, κ ≤ localCharacter x) {ι : Type u} (hι : #ι < κ)
    (F : ι → Set X) (hF : ∀ i, IsGδ (F i)) (hne : (⋂ i, F i).Nonempty) :
    (⋂ i, F i).Nontrivial := by
  classical
  by_contra hn
  have hs : (⋂ i, F i).Subsingleton := not_nontrivial_iff.mp hn
  obtain ⟨x, hx⟩ := hne
  have heq : ⋂ i, F i = {x} := hs.eq_singleton_of_mem hx
  have hsmall := (localCharacter_le_of_iInter_gdelta_eq_singleton F hF heq).trans_lt
    (max_lt hκ hι)
  exact hsmall.not_ge (hχ x)

namespace GdeltaSplitting

/-- A pair of disjoint closed G-delta sets. -/
structure Cuts (X : Type u) [TopologicalSpace X] where
  /-- The set on each of the two sides. -/
  carrier : Bool → Set X
  /-- Both sets are closed. -/
  isClosed : ∀ b, IsClosed (carrier b)
  /-- Both sets are countable intersections of opens. -/
  isGdelta : ∀ b, IsGδ (carrier b)
  /-- The two sides are disjoint. -/
  disjoint : Disjoint (carrier false) (carrier true)

/-- A harmless pair of empty sets, used only off the valid recursive histories. -/
def Cuts.empty : Cuts X :=
  ⟨fun _ => ∅, fun _ => isClosed_empty, fun _ => isOpen_empty.isGδ, disjoint_self.mpr rfl⟩

/-- Any two distinct points lie on opposite sides of a closed G-delta pair. -/
theorem exists_cuts {x y : X} (hxy : x ≠ y) :
    ∃ C : Cuts X, x ∈ C.carrier false ∧ y ∈ C.carrier true := by
  obtain ⟨f, hfx, hfy, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := x)) (isClosed_singleton (x := y))
    (disjoint_singleton.mpr hxy)
  have hzero : f x = 0 := hfx (mem_singleton x)
  have hone : f y = 1 := hfy (mem_singleton y)
  let C : Cuts X :=
    { carrier := fun b => f ⁻¹' {if b then (1 : ℝ) else 0}
      isClosed := fun _ => isClosed_singleton.preimage f.continuous
      isGdelta := fun _ => isClosed_singleton.isGδ.preimage f.continuous
      disjoint := by
        apply Set.disjoint_left.mpr
        intro z hz0 hz1
        have h0 : f z = 0 := hz0
        have h1 : f z = 1 := hz1
        exact zero_ne_one (h0.symm.trans h1) }
  exact ⟨C, hzero, hone⟩

/-- A nontrivial set meets both members of a suitable closed G-delta pair. -/
theorem exists_cuts_meeting {S : Set X} (hS : S.Nontrivial) :
    ∃ C : Cuts X, ∀ b, (S ∩ C.carrier b).Nonempty := by
  obtain ⟨x, hx, y, hy, hxy⟩ := hS
  obtain ⟨C, hxC, hyC⟩ := exists_cuts hxy
  refine ⟨C, fun b => ?_⟩
  cases b
  · exact ⟨x, hx, hxC⟩
  · exact ⟨y, hy, hyC⟩

end GdeltaSplitting

end TopologyByExample.CardinalFunctions
