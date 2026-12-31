/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsFeatherTorsion
public import TopologyByExample.Theorems.AlphaProductsSelectionFirst
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.TinyBundle030
import TopologyByExample.Theorems.AbelianExceptionalPoints

/-!
# Local finiteness on weakly locally compact R₁ spaces with open orbits

A homogeneous space with abelian homeomorphism group which fails T₀ is
a pair. In the Hausdorff case the disconnected spaces are discrete, and
the connected ones admit a locally compact Boolean group structure, so
are compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha.Feathered

open CdhLocallyCompact HomeoGroups SemitopologicalGroups

variable {X : Type*} [TopologicalSpace X] [R1Space X] [WeaklyLocallyCompactSpace X]
  [AbelianHomeomorphismGroup X]

/-- A weakly locally compact homogeneous R₁ space with abelian homeomorphism
group is finite. -/
theorem finite_of_homogeneous [HomogeneousSpace X] : Finite X := by
  by_cases h₀ : T0Space X
  · have : UniquelyHomogeneousSpace X := homogeneous_abelian_uniquelyHomogeneous
    by_cases hp : PreconnectedSpace X
    · rcases isEmpty_or_nonempty X with he | he
      · infer_instance
      have : CechCompleteSpace X := CechCompleteSpace.of_weaklyLocallyCompact
      have : AdmitsTopologicalGroupStructure X := admits_of_cech
      obtain ⟨g, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
      have hi : Homeomorph.inv X = Homeomorph.refl X :=
        (UniquelyHomogeneousSpace.out 1 1).unique inv_one rfl
      have h (x : X) : x⁻¹ = x := DFunLike.congr_fun hi x
      have hcomm (x y : X) : x * y = y * x := by rw [← h (x * y), mul_inv_rev, h, h]
      let : CommGroup X := { g with mul_comm := hcomm }
      have : CompactSpace X := compact_of_preconnected_torsion fun x ↦
        isOfFinOrder_iff_pow_eq_one.mpr ⟨2, by decide,
          by simpa only [sq, h] using inv_mul_cancel x⟩
      exact compact_t2_homogeneous_abelian_finite
    have : DiscreteTopology X := uniquelyHomogeneous_disconnected_discrete hp
    exact discrete_uniquelyHomogeneous_finite
  rw [t0Space_iff_inseparable] at h₀
  push Not at h₀
  obtain ⟨x, y, hxy, hne⟩ := h₀
  have hf : (orbit x).Finite := by
    rw [orbit, AbelianExceptionalPoints.orbit_eq_pair hne.symm hxy]
    exact (finite_singleton y).insert x
  exact finite_univ_iff.mp (hf.subset (fun z _ ↦ HomogeneousSpace.out x z))

/-- The open orbits form a partition into finite neighbourhoods. -/
theorem locally_finite [OpenOrbitsSpace X] : LocallyFiniteSpace X := by
  constructor
  intro x
  have := (clopen_orbit x).isClosed.weaklyLocallyCompactSpace
  have := CdhOrbits.homogeneous_orbit x
  have := abelianHomeomorphismGroup_of_isClopen (clopen_orbit x)
  have : Finite (orbit x) := finite_of_homogeneous
  exact ⟨orbit x, (clopen_orbit x).isOpen.mem_nhds (mem_orbit_self x), Set.toFinite _⟩

end TopologyByExample.Alpha.Feathered
