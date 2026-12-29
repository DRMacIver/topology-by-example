/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Homology
public import TopologyByExample.Spaces.Octagon.Hub
public import TopologyByExample.Theorems.MayerVietorisSplitting
import Mathlib.Tactic.FinCases

/-!
# Integral homology of short disjoint unions

We keep the comparison maps explicit. Thus a map from a disjoint union
acts on homology by adding the maps of its components.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped ContinuousMap

namespace TopologyByExample.CWOctagon

attribute [local instance high] Prod.instModule

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Continuous inclusion of the left summand. -/
def inl : C(X, X ⊕ Y) := ⟨Sum.inl, continuous_inl⟩

/-- Continuous inclusion of the right summand. -/
def inr : C(Y, X ⊕ Y) := ⟨Sum.inr, continuous_inr⟩

/-- Splitting over a disjoint pair. -/
def pairH (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ) :
    (H X n × H Y n) ≃ₗ[ℤ] H (X ⊕ Y) n := by
  let U := range (Sum.inl : X → X ⊕ Y)
  let V := range (Sum.inr : Y → X ⊕ Y)
  have hU : IsOpen U := isOpen_range_inl
  have hV : IsOpen V := isOpen_range_inr
  have hc : U ∪ V = univ := by
    refine eq_univ_of_forall ?_
    rintro (x | y)
    · exact Or.inl ⟨x, rfl⟩
    exact Or.inr ⟨y, rfl⟩
  have : IsEmpty ↥(U ∩ V) := by
    constructor
    rintro ⟨_, ⟨x, rfl⟩, ⟨_, h⟩⟩
    cases h
  have h0 (m : ℕ) : Subsingleton (H ↥(U ∩ V) m) := isEmpty_singularHomology_subsingleton ℤ m
  have hb : Bijective (mayerVietorisOut ℤ U V n) := by
    refine ⟨mayerVietorisOut_injective_of_subsingleton_inter ℤ hU hV hc _, ?_⟩
    cases n with
    | zero => exact mayerVietoris_surjective_zero ℤ hU hV hc
    | succ n => exact mayerVietorisOut_surjective_of_subsingleton_inter ℤ hU hV hc _
  let e : X ≃ₜ U := IsClosedEmbedding.inl.isEmbedding.toHomeomorph
  let d : Y ≃ₜ V := IsClosedEmbedding.inr.isEmbedding.toHomeomorph
  exact LinearEquiv.ofBijective ((hmap inl n).coprod (hmap inr n))
    (bijective_coprod_homology_of_mayerVietorisOut ℤ hb e.toHomotopyEquiv d.toHomotopyEquiv
      (i := inl) (j := inr) rfl rfl)

theorem pairH_apply (n : ℕ) (x : H X n) (y : H Y n) :
    pairH X Y n (x, y) = hmap inl n x + hmap inr n y := rfl

/-- The homology equivalence of a homeomorphism. -/
def via (e : X ≃ₜ Y) (n : ℕ) : H X n ≃ₗ[ℤ] H Y n :=
  homotopyEquivSingularHomologyEquiv ℤ e.toHomotopyEquiv n

theorem via_apply (e : X ≃ₜ Y) (n : ℕ) (x : H X n) :
    via e n x = hmap e.toContinuousMap n x := rfl

/-- An explicit disjoint union of two spaces. -/
def splitH (e : X ⊕ Y ≃ₜ Z) (n : ℕ) : (H X n × H Y n) ≃ₗ[ℤ] H Z n :=
  (pairH X Y n).trans (via e n)

theorem splitH_apply (e : X ⊕ Y ≃ₜ Z) (n : ℕ) (x : H X n) (y : H Y n) :
    splitH e n (x, y) = hmap (e.toContinuousMap.comp inl) n x +
      hmap (e.toContinuousMap.comp inr) n y := by
  rw [splitH, LinearEquiv.trans_apply, via_apply, pairH_apply, map_add, hmap_comp, hmap_comp]


/-- Two summands indexed by booleans. -/
def two (A : Bool → Type) [∀ i, TopologicalSpace (A i)] :
    A false ⊕ A true ≃ₜ Σ i, A i := by
  let u := Sum.elim (@Sigma.mk _ A false) (Sigma.mk true)
  have h : Bijective u := by
    constructor
    · rintro (x | x) (y | y) he <;> simp_all [u]
    rintro ⟨(_ | _), x⟩
    · exact ⟨.inl x, rfl⟩
    exact ⟨.inr x, rfl⟩
  exact (Equiv.ofBijective u h).toHomeomorphOfContinuousOpen
    (continuous_sigmaMk.sumElim continuous_sigmaMk)
    (isOpenMap_sigmaMk.sumElim isOpenMap_sigmaMk)

/-- Integral homology of a pair of summands. -/
def twoH (A : Bool → Type) [∀ i, TopologicalSpace (A i)] (n : ℕ) :
    (H (A false) n × H (A true) n) ≃ₗ[ℤ] H (Σ i, A i) n := splitH (two A) n

theorem twoH_apply (A : Bool → Type) [∀ i, TopologicalSpace (A i)] (n : ℕ)
    (x : H (A false) n) (y : H (A true) n) :
    twoH A n (x, y) = hmap (summand A false) n x + hmap (summand A true) n y :=
  splitH_apply _ _ _ _

/-- Three summands indexed by the omitted edge of a theta graph. -/
def three (A : Fin 3 → Type) [∀ i, TopologicalSpace (A i)] :
    A 0 ⊕ A 1 ⊕ A 2 ≃ₜ Σ i, A i := by
  let u := Sum.elim (@Sigma.mk _ A 0) (Sum.elim (Sigma.mk 1) (Sigma.mk 2))
  have h : Bijective u := by
    constructor
    · rintro (x | (x | x)) (y | (y | y)) he <;>
        simp_all [u, show (1 : Fin 3) ≠ 2 by decide, show (2 : Fin 3) ≠ 1 by decide]
    rintro ⟨i, x⟩
    fin_cases i
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr (.inl x), rfl⟩
    exact ⟨.inr (.inr x), rfl⟩
  exact (Equiv.ofBijective u h).toHomeomorphOfContinuousOpen
    (continuous_sigmaMk.sumElim (continuous_sigmaMk.sumElim continuous_sigmaMk))
    (isOpenMap_sigmaMk.sumElim (isOpenMap_sigmaMk.sumElim isOpenMap_sigmaMk))

/-- Integral homology of three summands. -/
def threeH (A : Fin 3 → Type) [∀ i, TopologicalSpace (A i)] (n : ℕ) :
    (H (A 0) n × H (A 1) n × H (A 2) n) ≃ₗ[ℤ] H (Σ i, A i) n :=
  ((LinearEquiv.refl ℤ _).prodCongr (pairH (A 1) (A 2) n)).trans (splitH (three A) n)

theorem threeH_apply (A : Fin 3 → Type) [∀ i, TopologicalSpace (A i)] (n : ℕ)
    (x : H (A 0) n) (y : H (A 1) n) (z : H (A 2) n) :
    threeH A n (x, y, z) = hmap (summand A 0) n x +
      (hmap (summand A 1) n y + hmap (summand A 2) n z) := by
  change splitH (three A) n (x, pairH (A 1) (A 2) n (y, z)) = _
  rw [splitH_apply, pairH_apply, map_add, ← hmap_comp, ← hmap_comp]
  rfl


/-- Four summands indexed by a type and a copy number. -/
def four (A : Bool × Bool → Type) [∀ i, TopologicalSpace (A i)] :
    (A (false, false) ⊕ A (false, true)) ⊕ A (true, false) ⊕ A (true, true) ≃ₜ Σ i, A i := by
  let u := Sum.elim (Sum.elim (@Sigma.mk _ A (false, false)) (Sigma.mk (false, true)))
    (Sum.elim (Sigma.mk (true, false)) (Sigma.mk (true, true)))
  have h : Bijective u := by
    constructor
    · rintro ((a | a) | (a | a)) ((b | b) | (b | b)) he <;> simp_all [u]
    rintro ⟨⟨(_ | _), (_ | _)⟩, x⟩
    · exact ⟨.inl (.inl x), rfl⟩
    · exact ⟨.inl (.inr x), rfl⟩
    · exact ⟨.inr (.inl x), rfl⟩
    exact ⟨.inr (.inr x), rfl⟩
  exact (Equiv.ofBijective u h).toHomeomorphOfContinuousOpen
    ((continuous_sigmaMk.sumElim continuous_sigmaMk).sumElim
      (continuous_sigmaMk.sumElim continuous_sigmaMk))
    ((isOpenMap_sigmaMk.sumElim isOpenMap_sigmaMk).sumElim
      (isOpenMap_sigmaMk.sumElim isOpenMap_sigmaMk))

/-- Integral homology of four summands. -/
def fourH (A : Bool × Bool → Type) [∀ i, TopologicalSpace (A i)] (n : ℕ) :
    ((H (A (false, false)) n × H (A (false, true)) n) ×
      H (A (true, false)) n × H (A (true, true)) n) ≃ₗ[ℤ] H (Σ i, A i) n :=
  ((pairH _ _ n).prodCongr (pairH _ _ n)).trans (splitH (four A) n)

theorem fourH_apply (A : Bool × Bool → Type) [∀ i, TopologicalSpace (A i)] (n : ℕ)
    (x : H (A (false, false)) n) (y : H (A (false, true)) n)
    (z : H (A (true, false)) n) (w : H (A (true, true)) n) :
    fourH A n ((x, y), z, w) = (hmap (summand A (false, false)) n x +
      hmap (summand A (false, true)) n y) + (hmap (summand A (true, false)) n z +
      hmap (summand A (true, true)) n w) := by
  change splitH (four A) n (pairH _ _ n (x, y), pairH _ _ n (z, w)) = _
  rw [splitH_apply, pairH_apply, pairH_apply, map_add, map_add,
    ← hmap_comp, ← hmap_comp, ← hmap_comp, ← hmap_comp]
  rfl

end TopologyByExample.CWOctagon
