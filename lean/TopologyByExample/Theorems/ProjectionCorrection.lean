/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionPolyhedra
public import TopologyByExample.Theorems.ProjectionMarkerFamily
public import TopologyByExample.Theorems.ProjectionAttach
import TopologyByExample.Theorems.CWHopf
public import TopologyByExample.Theorems.ProjectionNegative

/-!
# Correcting the Euler characteristic with two components

One connected component has arbitrarily negative Euler characteristic and
infinitely many orbits. Choose it to avoid all the clopen subspaces of the
input. A second connected component with positive Euler characteristic makes
up the difference. The sign ensures it cannot be mistaken for the first.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Filter

namespace TopologyByExample.IndependentProjection

open CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {a b : ℤ}

private theorem no_h_structure [CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X]
    (h : HasEuler X a) (h₀ : a ≠ 0) (h₁ : a ≠ 1) : ¬ AdmitsHSpaceStructure X := by
  intro _
  apply h₀
  apply h.unique
  apply hasEuler_zero_iff.mpr
  apply cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero
  intro _
  exact h₁ (h.unique (hasEuler_iff_over_rat.mpr HasEulerOver.of_acyclic))

private theorem unchanged [CWComplexSpace X] [CompactSpace X] [SimplyConnectedSpace X]
    [TorsionFreeHomologySpace X] (h : HasEuler X a) (h₀ : a ≠ 0) (h₁ : a ≠ 1) :
    InputValues (fun _ ↦ False) X := by
  have ht : TorsionFreeHomologySpace X := inferInstance
  have he : cwChanges X = fun _ ↦ False := by
    funext i
    simp [cwChanges, simplyConnected_abelianFundamentalGroup, no_h_structure h h₀ h₁,
      simplyConnected_trivialFirstHomology, ht]
  exact he ▸ inputValues_compact_cw X

private theorem same_euler (hx : HasEuler X a) (hy : HasEuler Y b) (e : X ≃ₜ Y) : a = b :=
  (hasEuler_iff_over_rat.mp hx).unique ((hasEuler_iff_over_rat.mp hy).of_homeomorph e)

/-- It suffices to supply one candidate for each strictly negative Euler characteristic. -/
@[expose] def NegativeMarkers : Prop :=
  ∀ n : ℕ, ∃ (M : Type) (_ : TopologicalSpace M), MarkerCandidate M (-(n : ℤ) - 1)

/-- The positive correction must make no further changes to the initial coordinates. -/
@[expose] def PositiveCorrections : Prop :=
  ∀ n : ℕ, ∃ (Y : Type) (_ : TopologicalSpace Y), ConnectedSpace Y ∧
    InputValues (fun _ ↦ False) Y ∧ HasEuler Y ((n : ℤ) + 2)

private theorem adjust (hn : NegativeMarkers) (hp : PositiveCorrections)
    (X : Type) [TopologicalSpace X] [Finite (Clopens X)] (z : ℤ) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (M : Type) (_ : TopologicalSpace M),
      Finite (Clopens Y) ∧ InputValues (fun _ ↦ False) Y ∧ IsMarker M (Y ⊕ X) ∧
      HasEuler (M ⊕ Y) z := by
  let r (i : ℕ) := i + z.natAbs + 1
  choose M tM hm using fun i ↦ hn (r i)
  have diff : Pairwise fun i j ↦ ¬ Nonempty (M i ≃ₜ M j) := by
    rintro i j h ⟨e⟩
    have := same_euler (hm i).2.2.2.2.2 (hm j).2.2.2.2.2 e
    unfold r at this
    omega
  obtain ⟨i, hi⟩ := exists_markerAvoids M diff X
  obtain ⟨hconn, ho, hf, hl, hv, he⟩ := hm i
  let j := (z + r i - 1).toNat
  obtain ⟨Y, ty, hy, uy, ey⟩ := hp j
  have hd : MarkerAvoids (M i) Y := by
    apply MarkerAvoids.of_connected
    rintro ⟨e⟩
    have := same_euler he ey e
    omega
  refine ⟨Y, ty, M i, tM i, finiteClopens_of_preconnected Y, uy,
    ⟨hconn, hd.sum hi, ho, hf, hl, hv⟩, ?_⟩
  have val : -(r i : ℤ) - 1 + (j + 2 : ℤ) = z := by
    unfold j r
    omega
  exact val ▸ he.sum ey

/-- Two components with opposite Euler characteristics in sign suffice to
realise every requested profile from its initial requirements. -/
theorem Inputs.correct {p : Pattern} (hi : Inputs p)
    (hn : NegativeMarkers) (hp : PositiveCorrections) (h11 : ¬ p 10)
    (h18 : ¬ p 17) (h24 : ¬ p 23) :
    ∃ (X : Type) (_ : TopologicalSpace X), ∀ i,
      property X i ↔ if i ∈ ({10, 13, 15, 17, 23} : Finset (Fin 32)) then p i else ¬ p i := by
  obtain ⟨X, tx, fx, ex, hx⟩ := hi
  have target : ∃ z : ℤ, ∀ (M : Type) (_ : TopologicalSpace M) (Y : Type)
      (_ : TopologicalSpace Y), HasEuler (M ⊕ Y) z →
        (EulerCharacteristicZeroSpace (M ⊕ (Y ⊕ X)) ↔ ¬ p 12) := by
    by_cases h : FiniteRationalHomology X
    · obtain ⟨a, ha⟩ := exists_hasEuler_iff.mpr h
      classical
      refine ⟨(if p 12 then 1 else 0) - a, fun M tm Y ty hm ↦ ?_⟩
      obtain ⟨u, v, hu, hv, he⟩ := sum_hasEuler_iff.mp hm
      have he' := hu.sum (hv.sum ha)
      constructor
      · intro euler h12
        have := he'.unique (hasEuler_zero_iff.mpr euler)
        rw [ite_eq_left h12] at he
        omega
      · intro h12
        rw [ite_eq_right h12] at he
        rw [show u + (v + a) = 0 by omega] at he'
        exact hasEuler_zero_iff.mp he'
    · exact ⟨0, fun _ _ _ _ _ ↦ iff_of_false
        (not_euler_sum (fun he ↦ h (sum_finiteRationalHomology_iff.mp he).2)) (mt ex h)⟩
  obtain ⟨z, hz⟩ := target
  obtain ⟨Y, ty, M, tm, fy, hy, hm, he⟩ := adjust hn hp X z
  have := finiteClopens_sum Y X
  have hv : InputValues p (Y ⊕ X) := by simpa only [false_or] using hy.union hx
  exact hv.finish hm (hz M tm Y ty he) h11 h18 h24

/-- The negative component is obtained by a homotopy-preserving attachment
to a thickening of a triple suspension of a finite set. -/
theorem negativeMarkers : NegativeMarkers := by
  intro n
  obtain ⟨X, tx, cx, kx, sx, hx, ex⟩ := negative_cw n
  obtain ⟨M, tm, cm, km, sm, hm, em, ho, hf⟩ := attached ex
  refine ⟨M, tm, inferInstance, ho, hf, ?_, unchanged em (by omega) (by omega), em⟩
  intro hl
  simpa using hl.out Set.univ isCompact_univ

/-- A double suspension of a finite set gives each positive correction. -/
theorem positiveCorrections : PositiveCorrections := by
  intro n
  obtain ⟨Y, ty, cy, ky, sy, hy, ey⟩ := positive_cw n
  exact ⟨Y, ty, inferInstance, unchanged ey (by omega) (by omega), ey⟩

/-- Every input realises the requested answers after two connected summands
and, if necessary, doubling. There are no remaining marker hypotheses. -/
theorem Inputs.realise {p : Pattern} (hi : Inputs p)
    (h11 : ¬ p 10) (h18 : ¬ p 17) (h24 : ¬ p 23) :
    ∃ (X : Type) (_ : TopologicalSpace X), ∀ i,
      property X i ↔ if i ∈ ({10, 13, 15, 17, 23} : Finset (Fin 32)) then p i else ¬ p i :=
  hi.correct negativeMarkers positiveCorrections h11 h18 h24

end TopologyByExample.IndependentProjection
