/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Scattered spaces with finitely many orbits

Each nonempty derivative of a scattered space loses at least one orbit at the
next step. The successive differences are discrete in their subspace topologies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem map_derivative (f : X ≃ₜ X) (n : ℕ) :
    MapsTo f (cbDerivedSetIter n univ) (cbDerivedSetIter n univ) := by
  induction n with
  | zero => exact fun _ _ ↦ trivial
  | succ n ih =>
    intro x hx
    rw [cbDerivedSetIter] at hx ⊢
    refine ⟨ih hx.1,?_⟩
    have hh : MapsTo f (cbDerivedSetIter n univ \ {x}) (cbDerivedSetIter n univ \ {f x}) :=
      fun y hy ↦ ⟨ih hy.1,fun he ↦ hy.2 (f.injective he)⟩
    exact hh.closure f.continuous hx.2

/-- The number of orbits bounds the first empty derivative. -/
theorem cbDerivedSetIter_card_orbits_eq_empty [ScatteredSpace X] [FinitelyManyOrbitsSpace X] :
    cbDerivedSetIter (Nat.card (Quotient (homeoOrbitSetoid X))) (univ : Set X) = ∅ := by
  have := FinitelyManyOrbitsSpace.out (X := X)
  let q := Quotient.mk (homeoOrbitSetoid X)
  let D := fun n ↦ cbDerivedSetIter n (univ : Set X)
  have hl (n : ℕ) (hn : (D n).Nonempty) : q '' D (n + 1) ⊂ q '' D n := by
    have he : D (n + 1) = cbDerivedSet (D n) := by simp [D,cbDerivedSetIter]
    have hs : D (n + 1) ⊆ D n := by rw [he]; exact fun _ hx ↦ hx.1
    obtain ⟨x,hx,U,hu,hsub⟩ := ScatteredSpace.exists_isolated hn
    refine ⟨image_mono hs,fun h ↦ ?_⟩
    obtain ⟨y,hy,hq⟩ := h (mem_image_of_mem q hx)
    obtain ⟨f,hf⟩ := Quotient.exact hq
    have hm : x ∈ D (n + 1) := hf ▸ map_derivative f (n + 1) hy
    rw [he] at hm
    obtain ⟨z,hz,hz',hne⟩ := mem_closure_iff_nhds.mp hm.2 U hu
    exact hne (hsub ⟨hz,hz'⟩)
  have hb (n : ℕ) (hn : (D n).Nonempty) :
      n + (q '' D n).ncard ≤ Nat.card (Quotient (homeoOrbitSetoid X)) := by
    induction n with
    | zero =>
      rw [zero_add,← ncard_univ]
      exact ncard_le_ncard (subset_univ _)
    | succ n ih =>
      have hn' : (D n).Nonempty := by
        obtain ⟨x,hx⟩ := hn
        simp only [D,cbDerivedSetIter] at hx
        exact ⟨x,hx.1⟩
      have := ncard_lt_ncard (hl n hn') (toFinite _)
      have := ih hn'
      omega
  by_contra h
  have hn := ne_empty_iff_nonempty.mp h
  have hle := hb _ hn
  have hp := (ncard_pos (toFinite _)).mpr (hn.image q)
  unfold D at hle
  omega

/-- Scattered spaces with finitely many homeomorphism orbits have finite rank. -/
theorem finiteCantorBendixsonRankSpace_of_scattered_finitelyManyOrbits
    [ScatteredSpace X] [FinitelyManyOrbitsSpace X] : FiniteCantorBendixsonRankSpace X :=
  ⟨_,cbDerivedSetIter_card_orbits_eq_empty⟩

/-- The points removed by a single derivative form a discrete subspace. -/
theorem isDiscrete_sdiff_cbDerivedSet (S : Set X) : IsDiscrete (S \ cbDerivedSet S) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
  let U := (closure (S \ {x}))ᶜ
  have hU : IsOpen U := isClosed_closure.isOpen_compl
  have hxu : x ∈ U := fun h ↦ hx.2 ⟨hx.1,h⟩
  refine ⟨U,hU,Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr ⟨hxu,hx⟩)⟩
  exact by_contra fun h ↦ hy.1 (subset_closure ⟨hy.2.1,h⟩)

/-- Finite Cantor–Bendixson rank implies countable dimension without separation axioms. -/
theorem countableDimensionalSpace_of_finiteCantorBendixsonRank
    [FiniteCantorBendixsonRankSpace X] : CountableDimensionalSpace X := by
  let D := fun n ↦ cbDerivedSetIter n (univ : Set X)
  refine ⟨fun n ↦ D n \ cbDerivedSet (D n),eq_univ_of_forall fun x ↦ ?_,fun n ↦ ?_⟩
  · obtain ⟨n,hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
    by_contra hx
    have hm (k : ℕ) : x ∈ D k := by
      induction k with
      | zero => exact mem_univ x
      | succ k ih =>
        change x ∈ cbDerivedSet (D k)
        exact by_contra fun h ↦ hx (mem_iUnion.mpr ⟨k,ih,h⟩)
    exact (show x ∈ (∅ : Set X) from hn ▸ hm n).elim
  · have := isDiscrete_iff_discreteTopology.mp (isDiscrete_sdiff_cbDerivedSet (D n))
    infer_instance

end TopologyByExample
