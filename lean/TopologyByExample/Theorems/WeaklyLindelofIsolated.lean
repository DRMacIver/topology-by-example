/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyLindelof
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Cardinals.Basic
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Isolated points in weakly Lindelöf spaces with a Gδ diagonal

A family of open sets with dense union covers every isolated point.
Countably many such families give codes distinguishing those points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.WeaklyLindelofSpace

variable {X : Type*} [TopologicalSpace X] [WeaklyLindelofSpace X]

/-- A Gδ diagonal bounds the number of isolated points by the continuum. -/
theorem isolated_le_continuum (h : IsGδ (diagonal X)) :
    #{x : X | IsOpen ({x} : Set X)} ≤ 𝔠 := by
  obtain ⟨W, ho, he⟩ := h.eq_iInter_nat
  have step (n : ℕ) (x : X) : ∃ U, IsOpen U ∧ x ∈ U ∧ U ×ˢ U ⊆ W n := by
    obtain ⟨U, V, hu, hv, ha, hb, hs⟩ := isOpen_prod_iff.mp (ho n) x x
      (mem_iInter.mp (he.subset (show (x, x) ∈ diagonal X from rfl)) n)
    exact ⟨_, hu.inter hv, ⟨ha, hb⟩, (prod_mono inter_subset_left inter_subset_right).trans hs⟩
  choose U hU hx hw using step
  choose S hc hd using fun n ↦ elim (U n) (hU n) (fun x ↦ ⟨x, hx n x⟩)
  let I := {x : X | IsOpen ({x} : Set X)}
  have hit (n : ℕ) (x : I) : ∃ i : S n, x.val ∈ U n i.val := by
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp ((hd n).mem_of_isOpen_singleton x.property)
    exact ⟨⟨i, hi⟩, hxi⟩
  choose m hm using hit
  have code (n : ℕ) : ∃ f : S n → ℕ, Injective f := by
    have := (hc n).to_subtype
    exact Countable.exists_injective_nat _
  choose f hf using code
  let g (x : I) (n : ℕ) := f n (m n x)
  have hi : Injective g := by
    intro x y hh
    apply Subtype.ext
    change (x.val, y.val) ∈ diagonal X
    rw [he]
    refine mem_iInter.mpr fun n ↦ hw n (m n x).val ⟨hm n x, ?_⟩
    rw [hf n (congrFun hh n)]
    exact hm n y
  simpa using lift_mk_le_lift_mk_of_injective hi

/-- Density is bounded by the continuum when the isolated points are dense. -/
theorem density_of_isolated (h : IsGδ (diagonal X)) (hd : DenseIsolatedPoints X) :
    Cardinals.density X ≤ 𝔠 :=
  (Cardinals.density_le_iff aleph0_le_continuum).mpr ⟨_, hd, isolated_le_continuum h⟩

end TopologyByExample.WeaklyLindelofSpace
