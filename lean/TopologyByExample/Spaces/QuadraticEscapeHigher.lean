/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.QuadraticEscapeGroups
public import TopologyByExample.Theorems.PlaneTopology.ConfigurationTorus
import TopologyByExample.Theorems.EuclideanIntegral
import TopologyByExample.Theorems.ComplexDynamics.QuadraticGraph
import TopologyByExample.Spaces.TwicePuncturedPlane
import TopologyByExample.Spaces.RigidBouquetPlane
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Homology above degree two of the escaping pairs

The filled Julia graph is connected and projects onto the entire
parameter plane. Its unboundedness rules out third homology of its
complement. Together with prime-field detection this also excludes
torsion in the second integral homology group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- The graph of the filled Julia sets is unbounded. -/
theorem unbounded_quadraticFilledJuliaGraph :
    ¬ Bornology.IsBounded quadraticFilledJuliaGraph := by
  intro h
  apply NormedSpace.unbounded_univ ℝ ℂ
  refine h.image_fst.subset fun c _ ↦ ?_
  obtain ⟨p, hp⟩ := surjective_fst_quadraticFilledJuliaGraph c
  exact ⟨p.val, p.property, hp⟩

namespace QuadraticEscapePairs

private theorem unbounded_components (p : ℂ × ℂ)
    (hp : p ∉ quadraticFilledJuliaGraphᶜ) :
    ¬ Bornology.IsBounded (connectedComponentIn (quadraticFilledJuliaGraphᶜ)ᶜ p) := by
  rw [compl_compl, isConnected_quadraticFilledJuliaGraph.isPreconnected.connectedComponentIn
    (not_not.mp hp)]
  exact unbounded_quadraticFilledJuliaGraph

private theorem dim : Module.finrank ℝ (ℂ × ℂ) = 4 := by
  simp [Module.finrank_prod, Complex.finrank_real_complex]

/-- The fundamental group is nonabelian. -/
theorem not_abelianFundamentalGroupSpace : ¬ AbelianFundamentalGroupSpace QuadraticEscapePairs :=
  fun _ ↦ TwicePuncturedPlane.not_abelianFundamentalGroupSpace
    (abelianFundamentalGroupSpace_of_retract (escapeSumSection 0) (escapeSum 0)
      (leftInverse_escapeSum 0))

/-- No homology above degree two with field coefficients. -/
theorem higher_homology (F : Type) [Field F] {n : ℕ} (hn : 3 ≤ n) :
    Subsingleton (SingularHomology F QuadraticEscapePairs n) :=
  singularHomology_open_of_unbounded_components F (by rw [dim]; decide)
    isClosed_graph_filledJuliaSet.isOpen_compl unbounded_components (by rw [dim]; omega)

/-- No integral homology above degree two. -/
theorem higher_homology_int {n : ℕ} (hn : 3 ≤ n) :
    Subsingleton (SingularHomology ℤ QuadraticEscapePairs n) :=
  integralHomology_open_of_unbounded_components (by rw [dim]; decide)
    isClosed_graph_filledJuliaSet.isOpen_compl unbounded_components (by rw [dim]; omega)

/-- Integral second homology is torsion-free. -/
theorem torsionFree_second_homology (x : SingularHomology ℤ QuadraticEscapePairs 2)
    (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 :=
  integralHomology_open_torsionFree_of_unbounded_components (by rw [dim]; decide)
    isClosed_graph_filledJuliaSet.isOpen_compl unbounded_components (by rw [dim])
      x k hk hx

end QuadraticEscapePairs

/-- The homotopy section for three consecutive terms is sharp. No map to
a configuration space of four or more points has a section up to homotopy. -/
theorem QuadraticEscapePairs.no_long_configuration_section {k : ℕ} (hk : 4 ≤ k)
    (p : C(QuadraticEscapePairs, PlaneConfigurations k))
    (s : C(PlaneConfigurations k, QuadraticEscapePairs)) :
    ¬ (p.comp s).Homotopic (ContinuousMap.id _) :=
  PlaneConfigurations.no_homotopy_section hk
    (QuadraticEscapePairs.higher_homology ℚ le_rfl) p s

end TopologyByExample
