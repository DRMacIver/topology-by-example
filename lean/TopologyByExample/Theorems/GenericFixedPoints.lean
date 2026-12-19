/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.OrbitHeight
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Fixed points below a generic point

A continuous self-map preserves the set of points above their images in the specialisation
order. This set contains every generic point, and its minimal elements are fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A proper specialisation survives at least one more derivative than the original point. -/
theorem SpecLE.mem_cbDerivedSetIter_succ {x y : X} (h : SpecLE y x) (hne : y ≠ x)
    {n : ℕ} (hx : x ∈ cbDerivedSetIter n univ) : y ∈ cbDerivedSetIter (n + 1) univ := by
  have hcl (k : ℕ) (hk : x ∈ cbDerivedSetIter k univ) :
      y ∈ closure (cbDerivedSetIter k univ \ {y}) := by
    have hsub : ({x} : Set X) ⊆ cbDerivedSetIter k univ \ {y} :=
      singleton_subset_iff.mpr ⟨hk, hne.symm⟩
    exact closure_mono hsub h
  induction n with
  | zero => exact ⟨mem_univ _, hcl 0 hx⟩
  | succ n ih => exact ⟨ih hx.1, hcl (n + 1) hx⟩

/-- In finite Cantor–Bendixson rank every nonempty set has a specialisation-minimal point. -/
theorem exists_specMinimal_of_finiteCantorBendixsonRank [FiniteCantorBendixsonRankSpace X]
    {s : Set X} (hs : s.Nonempty) : ∃ x ∈ s, ∀ y ∈ s, SpecLE y x → y = x := by
  by_contra h
  push Not at h
  have meets (n : ℕ) : ∃ x ∈ s, x ∈ cbDerivedSetIter n univ := by
    induction n with
    | zero => exact ⟨hs.choose, hs.choose_spec, mem_univ _⟩
    | succ n ih =>
      obtain ⟨x, hx, hxn⟩ := ih
      obtain ⟨y, hy, hyx, hne⟩ := h x hx
      exact ⟨y, hy, hyx.mem_cbDerivedSetIter_succ hne hxn⟩
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  obtain ⟨x, _, hx⟩ := meets n
  exact (show x ∈ (∅ : Set X) from hn ▸ hx).elim

variable [HasGenericPoint X]

/-- A generic point and the descending chain condition for specialisation give fixed points. -/
theorem fixedPointProperty_of_generic_exists_specMinimal
    (hmin : ∀ s : Set X, s.Nonempty → ∃ x ∈ s, ∀ y ∈ s, SpecLE y x → y = x) :
    FixedPointProperty X where
  out f hf := by
    obtain ⟨p, hp⟩ := HasGenericPoint.out (X := X)
    obtain ⟨x, hx, hm⟩ := hmin {x | SpecLE (f x) x}
      ⟨p, specLE_iff_specializes.mpr (hp (f p))⟩
    exact ⟨x, hm (f x) (SpecLE.map hf hx) hx⟩

/-- A space of finite Cantor–Bendixson rank with a generic point has the fixed point property. -/
theorem fixedPointProperty_of_generic_finiteCantorBendixsonRank
    [FiniteCantorBendixsonRankSpace X] : FixedPointProperty X :=
  fixedPointProperty_of_generic_exists_specMinimal fun _ hs ↦
    exists_specMinimal_of_finiteCantorBendixsonRank hs

/-- Finitely many orbits of a torsion homeomorphism group give the descending chain
condition in a T₀ space, hence the fixed point property in the presence of a generic point. -/
theorem fixedPointProperty_of_generic_t0_torsion_finitelyManyOrbits [T0Space X]
    [TorsionHomeomorphismGroup X] [FinitelyManyOrbitsSpace X] : FixedPointProperty X :=
  fixedPointProperty_of_generic_exists_specMinimal fun _ hs ↦
    exists_specMinimal_of_torsion_finitelyManyOrbits hs

end TopologyByExample
