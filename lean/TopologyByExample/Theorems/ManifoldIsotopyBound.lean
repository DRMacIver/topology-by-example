/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ManifoldHighIsotopy
public import TopologyByExample.Theorems.SurfaceIsotopy
public import TopologyByExample.Theorems.CwManifold
import TopologyByExample.Theorems.OneManifoldClassification
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.LeafBundle024
import all TopologyByExample.Theorems.EuclideanCharts
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Reduction of the homeomorphism question to dimension three

Combine the circle classification, the real surface atlas and the
high-dimensional cancellation theorem. Among compact connected
CW complexes of Euler characteristic zero with the homeomorphism
fixed-point property, homogeneity is equivalent to having a fixed
three-dimensional Euclidean model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.FixedPointIndex

open LocalModels CWComplexes

private theorem rotate : ∃ H : Isotopy Circle, ∀ x, H.map 1 x ≠ x := by
  let a := (-1 : Circle)
  have ha : a ≠ 1 := by
    intro h
    have hh := congrArg (fun z : Circle ↦ (z : ℂ)) h
    norm_num [a] at hh
  let p := PathConnectedSpace.somePath (1 : Circle) a
  let H : Isotopy Circle :=
    { map := fun t ↦ Homeomorph.mulLeft (p t)
      start := fun x ↦ by
        change p 0 * x = x
        rw [p.source, one_mul]
      continuous := (p.continuous.comp continuous_fst).mul continuous_snd
      continuous_symm := by
        simp_rw [Homeomorph.mulLeft_symm]
        exact (p.continuous.comp continuous_fst).inv.mul continuous_snd }
  refine ⟨H, fun x hx ↦ ha ?_⟩
  change p 1 * x = x at hx
  rw [p.target] at hx
  exact mul_right_cancel (hx.trans (one_mul x).symm)

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X]

private theorem curve [ConnectedSpace X] (h : ∀ x : X, At x (Fin 1 → ℝ)) :
    ∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x := by
  have : MetrizableSpace X := cw_compact_metrizable
  let := metrizableSpaceMetric X
  have hch : Charts X ℝ :=
    ⟨fun x ↦ (h x).change (_root_.Homeomorph.funUnique (Fin 1) ℝ)⟩
  obtain ⟨e⟩ := Characterisations.compact_connected_oneManifold hch (not_isEmpty_of_nonempty X)
  obtain ⟨H, hH⟩ := rotate
  refine ⟨H.conjugate e.symm, fun x hx ↦ hH (e x) ?_⟩
  exact e.symm.injective (hx.trans (e.symm_apply_apply x).symm)

/-- The Euler obstruction to a fixed-point-free homeomorphism isotopic
to the identity is complete for a closed connected CW manifold of
any dimension other than three. -/
theorem isotopy_iff_eulerCharacteristicZero_of_ne_three [ConnectedSpace X]
    {d : ℕ} (hd : d ≠ 3) (h : ∀ x : X, At x (Fin d → ℝ)) :
    (∃ F : Isotopy X, ∀ x, F.map 1 x ≠ x) ↔ EulerCharacteristicZeroSpace X := by
  constructor
  · rintro ⟨H, hH⟩
    exact eulerCharacteristicZero_of_motion _ H.homotopic hH
  intro hχ
  match d with
  | 0 =>
    have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun y ↦ by
      obtain ⟨e, he⟩ := (show At y (Fin 0 → ℝ) from h y)
      have heq : e.source = {y} := Subset.antisymm
        (fun _ hy ↦ e.injOn hy he (Subsingleton.elim _ _)) (singleton_subset_iff.mpr he)
      exact heq ▸ e.open_source
    have : Subsingleton X := subsingleton_of_preconnected_totallyDisconnected
    have : ContractibleSpace X := nonempty_subsingleton_contractible
    have : RationallyAcyclicSpace X := contractible_rationallyAcyclic
    exact (rationallyAcyclic_not_eulerCharacteristicZero hχ).elim
  | 1 => exact curve h
  | 2 => exact (isotopy_iff_eulerCharacteristicZero_of_two h).mpr hχ
  | 3 => exact (hd rfl).elim
  | n+4 => exact (isotopy_iff_eulerCharacteristicZero_of_four (by omega) h).mpr hχ

/-- For a compact connected CW complex with Euler characteristic zero
on which every homeomorphism has a fixed point, homogeneity is equivalent
to the existence of Euclidean three-space charts at all points. -/
theorem homogeneous_iff_three [PreconnectedSpace X] [hχ : EulerCharacteristicZeroSpace X]
    [hf : HomeomorphismFixedPointProperty X] :
    HomogeneousSpace X ↔ ∀ x : X, At x (Fin 3 → ℝ) := by
  have : T2Space X := CWComplexSpace.t2
  constructor
  · intro h
    obtain ⟨x, -⟩ := hf.out (.refl X)
    have : ConnectedSpace X := ⟨⟨x⟩⟩
    obtain ⟨d, hd⟩ := (cw_compact_homogeneous_manifold (X := X)).1.out
    by_cases he : d = 3
    · subst d
      exact hd
    obtain ⟨H, hH⟩ := (isotopy_iff_eulerCharacteristicZero_of_ne_three he hd).mpr hχ
    obtain ⟨y, hy⟩ := hf.out (H.map 1)
    exact (hH y hy).elim
  intro h
  exact LocalModels.homogeneous ⟨3, h⟩

assert_standard_axioms isotopy_iff_eulerCharacteristicZero_of_ne_three
assert_standard_axioms homogeneous_iff_three

end TopologyByExample.FixedPointIndex
