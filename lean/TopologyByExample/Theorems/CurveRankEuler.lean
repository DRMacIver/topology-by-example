/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveRankTest
public import TopologyByExample.Theorems.DispersionHomologyTests
import all TopologyByExample.Theorems.DispersionHomologyTests
import all TopologyByExample.Theorems.CompactCircleLocal
import all TopologyByExample.Theorems.DendriteDetection
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# The first Betti number bounds families of circles

A finite sequence of injective circle images, each having a point on none
of its successors, gives independent classes in first homology. In particular
Euler characteristic zero, in a path connected space satisfying the compact
tests, allows at most one circle image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CurveRank

universe u

variable {X : Type u} [TopologicalSpace X]

open PolishSpaces CWComplexes

private theorem independent (ht : Test X) {ι : Type} [Finite ι] [LinearOrder ι]
    (R : Type) [CommRing R] (e : ι → C(Circle, X)) (z : ι → Circle)
    (he : ∀ i, Injective (e i)) (hd : ∀ i j, i < j → e i (z i) ∉ range (e j)) :
    LinearIndependent R (fun i ↦ cycleClass R (e i)) := by
  let := Fintype.ofFinite ι
  rcases ht with ⟨hw, hdim⟩ | ⟨hu, hc⟩
  · rw [Fintype.linearIndependent_iff]
    intro a ha
    obtain ⟨K, hk, hc, ht, g, hg, hzero⟩ := compact_relation e a ha
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have : DimAtMostOneSpace K :=
      ⟨coveringDimLe_of_isClosedEmbedding hc.isClosedEmbedding_subtypeVal hdim.out⟩
    have hi (i : ι) : Injective (g i) := fun x y h ↦
      he i ((hg i x).symm.trans ((congrArg Subtype.val h).trans (hg i y)))
    have hd' (i j : ι) (h : i < j) : g i (z i) ∉ range (g j) := by
      rintro ⟨y, hy⟩
      exact hd i j h ⟨y, (hg j y).symm.trans ((congrArg Subtype.val hy).trans (hg i (z i)))⟩
    exact Fintype.linearIndependent_iff.mp (independent_marked R g z hi hd') a hzero
  exact DispersionCompact.independent R e z he hd

/-- The size of a finite family of circle images, each with a point missed by
all later images, is bounded by the rank of first homology. -/
theorem marked_bound (ht : Test X) {ι : Type} [Fintype ι] [LinearOrder ι]
    (R : Type) [CommRing R] [Nontrivial R] [Module.Finite R (SingularHomology R X 1)]
    (e : ι → C(Circle, X)) (z : ι → Circle)
    (he : ∀ i, Injective (e i)) (hd : ∀ i j, i < j → e i (z i) ∉ range (e j)) :
    Fintype.card ι ≤ Module.finrank R (SingularHomology R X 1) :=
  (independent ht R e z he hd).fintype_card_le_finrank

/-- Rational homology vanishes in all degrees above one. -/
theorem higher (ht : Test X) (n : ℕ) (hn : 2 ≤ n) :
    Subsingleton (SingularHomology ℚ X n) := by
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hn
  rw [add_comm]
  apply singularHomology_rat_subsingleton_of_int
  rcases ht with ⟨hw, hd⟩ | ⟨hu, hc⟩
  · exact CurveHomology.higher i
  · exact CurveHomology.dispersion_higher i

/-- The Euler characteristic vanishes precisely when the first Betti number is one. -/
theorem euler_iff_rank (ht : Test X) [PathConnectedSpace X] :
    EulerCharacteristicZeroSpace X ↔ Module.finrank ℚ (SingularHomology ℚ X 1) = 1 := by
  let b (n : ℕ) := Module.finrank ℚ (SingularHomology ℚ X n)
  have hb : b 0 = 1 := by
    unfold b
    rw [(pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).finrank_eq]
    exact Module.finrank_self ℚ
  let c (n : ℕ) := (-1 : ℤ) ^ n * (b n : ℤ)
  have hsum : ∑ i ∈ Finset.range 2, c i = 1 - (b 1 : ℤ) := by
    rw [Finset.sum_range_succ, Finset.sum_range_one]
    simp [c, hb, sub_eq_add_neg]
  have hc (i) (hi : Subsingleton (SingularHomology ℚ X i)) : c i = 0 := by
    simp [c, b, Module.finrank_zero_of_subsingleton]
  constructor
  · rintro ⟨N, hN, _, hz⟩
    have he : ∑ i ∈ Finset.range 2, c i = ∑ i ∈ Finset.range N, c i := by
      rcases le_total 2 N with h | h
      · exact Finset.sum_subset (Finset.range_mono h) fun i _ hi ↦
          hc i (higher ht i (le_of_not_gt (mt Finset.mem_range.mpr hi)))
      exact (Finset.sum_subset (Finset.range_mono h) fun i _ hi ↦
        hc i (hN i (le_of_not_gt (mt Finset.mem_range.mpr hi)))).symm
    have h : 1 - (b 1 : ℤ) = 0 := hsum.symm.trans (he.trans hz)
    change b 1 = 1
    omega
  · intro h
    refine ⟨2, higher ht, ?_, ?_⟩
    · rintro (_ | _ | n)
      · exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv (X := X) ℚ).symm
      · exact Module.finite_of_finrank_pos (by rw [h]; exact one_pos)
      · have := higher ht (n + 2) (by omega)
        exact module_finite_of_subsingleton
    exact hsum.trans (by rw [show b 1 = 1 from h]; simp)

private theorem subset_of_euler (ht : Test X) [PathConnectedSpace X]
    [h : EulerCharacteristicZeroSpace X] (e f : C(Circle, X))
    (he : Injective e) (hf : Injective f) : range e ⊆ range f := by
  obtain ⟨_, _, hfin, _⟩ := h.out
  have := hfin 1
  rintro _ ⟨z, rfl⟩
  by_contra hn
  let c : Bool → C(Circle, X) := fun i ↦ if i then f else e
  have hi (i : Bool) : Injective (c i) := by cases i <;> assumption
  have hs (i j : Bool) (hij : i < j) : c i z ∉ range (c j) := by
    cases i <;> cases j <;> first | exact hn | contradiction
  have hl := marked_bound ht ℚ c (fun _ ↦ z) hi hs
  rw [(euler_iff_rank ht).mp h] at hl
  exact (by decide : ¬ Fintype.card Bool ≤ 1) hl

/-- In a path connected space of Euler characteristic zero all injective
circle maps have the same image. -/
theorem equal_of_euler (ht : Test X) [PathPreconnectedSpace X]
    [EulerCharacteristicZeroSpace X] (e f : C(Circle, X)) (he : Injective e)
    (hf : Injective f) : range e = range f := by
  have : Nonempty X := ⟨e 1⟩
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  exact Subset.antisymm (subset_of_euler ht e f he hf) (subset_of_euler ht f e hf he)

end TopologyByExample.CurveRank
