/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.CPFixed
public import TopologyByExample.Theorems.RankOneHomology
public import TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Theorems.CWHopf
import all TopologyByExample.Theorems.EuclideanCharts

/-!
# Spaces with the homology of complex projective space

The positive homology groups are lines in the even degrees through 2n,
so the Euler characteristic is n + 1. A map surjecting onto the
projective generators in these degrees then supplies the Lefschetz
numbers of all self-maps. Apply this first to projective space itself.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BlowUp

open CWComplexes

/-- Positive even degrees through twice the complex dimension. -/
def degrees (n : ℕ) : Finset ℕ := (Finset.range n).image (fun i ↦ 2 * (i + 1))

/-- The homology of complex projective n-space, abstractly. -/
abbrev ProjectiveHomology (R : Type) [CommRing R] (X : Type*) [TopologicalSpace X] (n : ℕ) :=
  RankOneHomology R X (degrees n)

namespace ProjectiveHomology

variable {R : Type} [CommRing R] {K : Type} [Field K] {n : ℕ}
  {X : Type*} [TopologicalSpace X]

/-- A degree lies on the list exactly if it is twice a positive integer at most n. -/
theorem mem {j : ℕ} : j ∈ degrees n ↔ ∃ i, 1 ≤ i ∧ i ≤ n ∧ 2 * i = j := by
  simp only [degrees, Finset.mem_image, Finset.mem_range]
  constructor
  · rintro ⟨i, hi, rfl⟩
    exact ⟨i + 1, by omega, by omega, rfl⟩
  · rintro ⟨i, hi, he, rfl⟩
    exact ⟨i - 1, by omega, by omega⟩

/-- It suffices to have the indicated vanishing and generator statements. -/
theorem of_groups
    (hv : ∀ j, 1 ≤ j → (Odd j ∨ 2 * n < j) → Subsingleton (SingularHomology R X j))
    (hg : ∀ i, 1 ≤ i → i ≤ n → Nonempty (SingularHomology R X (2 * i) ≃ₗ[R] R)) :
    ProjectiveHomology R X n := by
  refine ⟨fun h ↦ ?_, fun j hj ↦ ?_, fun j hj ha ↦ hv _ hj ?_⟩
  · obtain ⟨i, hi, _, he⟩ := mem.mp h
    omega
  · obtain ⟨i, hi, he, rfl⟩ := mem.mp hj
    exact hg i hi he
  · rcases Nat.even_or_odd j with ⟨i, hi⟩ | h
    · right
      by_contra! he
      exact ha (mem.mpr ⟨i, by omega, by omega, by omega⟩)
    · exact Or.inl h

/-- Positive odd homology and the groups above the given bound vanish. -/
theorem zero (h : ProjectiveHomology R X n) (j : ℕ) (hj : 1 ≤ j) (he : Odd j ∨ 2 * n < j) :
    Subsingleton (SingularHomology R X j) := by
  apply h.vanish _ hj
  intro hm
  obtain ⟨i, hi, he', rfl⟩ := mem.mp hm
  rcases he with ⟨k, hk⟩ | he <;> omega

/-- Each nonzero positive Betti number is one. -/
theorem one (h : ProjectiveHomology K X n) (i : ℕ) (hi : 1 ≤ i) (he : i ≤ n) :
    Module.finrank K (SingularHomology K X (2 * i)) = 1 :=
  (h.generator _ (mem.mpr ⟨i, hi, he, rfl⟩)).some.finrank_eq.trans (Module.finrank_self K)

/-- Nonzero second homology in positive dimension. -/
theorem not_rationallyAcyclic (h : ProjectiveHomology ℚ X n) (hn : 1 ≤ n) :
    ¬RationallyAcyclicSpace X := by
  intro ha
  have := ha.vanish (2 * 1) (by decide)
  have e := one h 1 le_rfl hn
  rw [Module.finrank_zero_of_subsingleton] at e
  contradiction

variable [PathConnectedSpace X]

/-- All n + 1 generators contribute with positive sign. -/
theorem characteristic (h : ProjectiveHomology K X n) :
    HasEulerOver K X ((n : ℤ) + 1) := by
  have e := h.euler
  have hi : Function.Injective (fun i : ℕ ↦ 2 * (i + 1)) := by
    intro i j he
    dsimp at he
    omega
  rw [Finset.sum_insert h.positive, degrees, Finset.sum_image hi.injOn] at e
  simpa [pow_mul, add_comm] using e

/-- These spaces cannot have Euler characteristic zero. -/
theorem nonzero (h : ProjectiveHomology ℚ X n) : ¬EulerCharacteristicZeroSpace X := by
  intro he
  have := (HasEulerOver.zero_iff (characteristic h)).mp he
  omega

/-- The Euler obstruction excludes H-spaces in positive dimension. -/
theorem not_hSpace [CWComplexSpace X] [CompactSpace X]
    (h : ProjectiveHomology ℚ X n) (hn : 1 ≤ n) : ¬AdmitsHSpaceStructure X :=
  fun _ ↦ nonzero h
    (cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero (not_rationallyAcyclic h hn))

/-- Projective homology plus a surjection onto the even generators
forces the fixed-point property in even complex dimension. -/
theorem fixed {Y : Type} [TopologicalSpace Y] [PathConnectedSpace Y]
    [CWComplexSpace Y] [CompactSpace Y] (h : ProjectiveHomology ℚ Y n)
    (p : C(Y, CP n)) (hp : ∀ k, 1 ≤ k → k ≤ n →
      Function.Surjective (singularHomologyMap ℚ p (2 * k))) (hn : Even n) :
    FixedPointProperty Y := by
  refine ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ ?_⟩
  rw [CP.number_of_map p hp (one h) (zero h)]
  exact (hn.add_odd odd_one).geom_sum_pos.ne'

end ProjectiveHomology

namespace CP

/-- The first coordinate axis supplies a point. -/
theorem nonempty (n : ℕ) : Nonempty (CP n) := ⟨origin n⟩

/-- Projective space is compact as the image of a unit sphere. -/
theorem compact (n : ℕ) : CompactSpace (CP n) := inferInstance

/-- Path connectedness gives connectedness. -/
theorem connected (n : ℕ) : PreconnectedSpace (CP n) := by
  have := path_projective n
  infer_instance

/-- Homology with coefficients in any commutative ring. -/
theorem homology (R : Type) [CommRing R] (n : ℕ) : ProjectiveHomology R (CP n) n :=
  ProjectiveHomology.of_groups (homology_projective R n).1 (homology_projective R n).2

/-- The integral homology of complex projective space has no torsion. -/
theorem torsionFree (n : ℕ) : TorsionFreeHomologySpace (CP n) := by
  have := path_projective n
  exact (homology ℤ n).torsionFree

/-- The Euler characteristic over every field. -/
theorem euler (K : Type) [Field K] (n : ℕ) :
    HasEulerOver K (CP n) ((n : ℤ) + 1) := by
  have := path_projective n
  exact ProjectiveHomology.characteristic (homology K n)

/-- In particular, the Euler characteristic does not vanish. -/
theorem nonzero (n : ℕ) : ¬EulerCharacteristicZeroSpace (CP n) := by
  have := path_projective n
  exact ProjectiveHomology.nonzero (homology ℚ n)

/-- Complex projective space is a compact topological manifold. -/
theorem manifold (n : ℕ) : LocalModels.Manifold false (CP n) := by
  have := cw n
  have := cw_compact_metrizable (X := CP n)
  exact LocalModels.manifold ⟨2 * n, fun x ↦ show LocalModels.At x (Fin (2 * n) → ℝ) from
    (chart_projective x).change (realCoordinates n).toHomeomorph⟩

/-- Projective space of positive dimension has nonzero second rational homology. -/
theorem not_rationallyAcyclic {n : ℕ} (hn : 1 ≤ n) : ¬RationallyAcyclicSpace (CP n) :=
  ProjectiveHomology.not_rationallyAcyclic (homology ℚ n) hn

/-- Projective space of positive dimension admits no H-space structure. -/
theorem not_hSpace {n : ℕ} (hn : 1 ≤ n) : ¬AdmitsHSpaceStructure (CP n) := by
  have := cw n
  have := path_projective n
  exact ProjectiveHomology.not_hSpace (homology ℚ n) hn

/-- A simply connected aspherical CW complex would be contractible. -/
theorem not_aspherical {n : ℕ} (hn : 1 ≤ n) : ¬AsphericalSpace (CP n) := by
  have := cw n
  have := simplyConnected n
  intro h
  have := AsphericalCW.contractible (X := CP n)
  exact not_rationallyAcyclic hn contractible_rationallyAcyclic

/-- Positive-dimensional complex projective space has real covering
dimension greater than one. -/
theorem not_dimAtMostOne {n : ℕ} (hn : 1 ≤ n) : ¬DimAtMostOneSpace (CP n) := by
  have := cw n
  have := path_projective n
  exact fun _ ↦ not_aspherical hn cw_compact_connected_dimAtMostOne_aspherical

end CP
end TopologyByExample.BlowUp
