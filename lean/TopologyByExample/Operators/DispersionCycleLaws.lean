/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DispersionCycle

/-!
# Transfer laws for dispersion cycles

The two-copy cycle is a retract, and the third copy supplies the cut point.
The three closed copies give the dimension equivalences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open TopologicalSpace

namespace TopologyByExample.DispersionCycle

variable {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X] [HasDispersionPoint X]

/-- The two sites give a closed metric gluing, followed by a wedge at closed points. -/
theorem completelyMetrizable (hn : ¬Subsingleton X) :
    IsCompletelyMetrizableSpace (DispersionCycle X) :=
  transfer IsCompletelyMetrizableSpace hn fun _ ↦
    (WedgeAt.isCompletelyMetrizableSpace_iff isClosed_singleton isClosed_singleton).mpr
      ⟨inferInstance, inferInstance⟩

/-- The images of dense sequences in the three pieces have dense union. -/
theorem separable [SeparableSpace X] (hn : ¬Subsingleton X) :
    SeparableSpace (DispersionCycle X) :=
  transfer SeparableSpace hn fun s ↦ s.pair.wedge_separable s.c

/-- A compact neighbourhood restricts to one in a closed copy. -/
theorem nowhereLocallyCompact [NowhereLocallyCompactSpace X] (hn : ¬Subsingleton X) :
    NowhereLocallyCompactSpace (DispersionCycle X) :=
  transfer NowhereLocallyCompactSpace hn fun s ↦ s.pair.wedge_nowhere s.c

/-- The triple junction is a cut point. -/
theorem cut (hn : ¬Subsingleton X) : HasCutPoint (DispersionCycle X) := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  exact transfer HasCutPoint hn fun s ↦ s.pair.wedge_cut s.c

/-- The third copy and the rest with the triple point removed witness this failure. -/
theorem not_biconnected (hn : ¬Subsingleton X) :
    ¬BiconnectedSpace (DispersionCycle X) := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  exact transfer (fun Y ↦ ¬BiconnectedSpace Y) hn fun s ↦
    s.pair.wedge_not_biconnected s.puncture s.neA s.neB s.ne s.c

/-- The three apexes and both junctions suffice as a dispersion set. -/
theorem countableDispersion (hn : ¬Subsingleton X) :
    HasCountableDispersionSet (DispersionCycle X) :=
  transfer HasCountableDispersionSet hn fun s ↦
    s.pair.wedge_dispersion s.puncture s.c

/-- The cycle and the third copy are punctiform. -/
theorem punctiform (hn : ¬Subsingleton X) : PunctiformSpace (DispersionCycle X) :=
  transfer PunctiformSpace hn fun s ↦
    s.pair.wedge_punctiform s.puncture s.c

/-- Swapping the two copies on the cycle gives a fixed-point-free map of the retract. -/
theorem not_fixed (hn : ¬Subsingleton X) : ¬FixedPointProperty (DispersionCycle X) :=
  transfer (fun Y ↦ ¬FixedPointProperty Y) hn fun s ↦ s.pair.wedge_not_fixed s.ne s.c

/-- The site on the third copy is chosen to preserve and reflect rigidity. -/
theorem rigid_iff (hn : ¬Subsingleton X) : RigidSpace (DispersionCycle X) ↔ RigidSpace X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  exact transfer (fun Y ↦ RigidSpace Y ↔ RigidSpace X) hn fun s ↦ s.rigid_iff

/-- The bound one on covering dimension is unchanged. -/
theorem dimAtMostOne_iff (hn : ¬Subsingleton X) :
    DimAtMostOneSpace (DispersionCycle X) ↔ DimAtMostOneSpace X :=
  transfer (fun Y ↦ DimAtMostOneSpace Y ↔ DimAtMostOneSpace X) hn fun s ↦
    s.pair.wedge_dimAtMostOne s.c

/-- Finite dimensionality is unchanged. -/
theorem finiteDimensional_iff (hn : ¬Subsingleton X) :
    FiniteDimensionalSpace (DispersionCycle X) ↔ FiniteDimensionalSpace X :=
  transfer (fun Y ↦ FiniteDimensionalSpace Y ↔ FiniteDimensionalSpace X) hn fun s ↦
    s.pair.wedge_finiteDimensional s.c

/-- Countable dimensionality is unchanged. -/
theorem countableDimensional_iff (hn : ¬Subsingleton X) :
    CountableDimensionalSpace (DispersionCycle X) ↔ CountableDimensionalSpace X :=
  transfer (fun Y ↦ CountableDimensionalSpace Y ↔ CountableDimensionalSpace X) hn fun s ↦
    s.pair.wedge_countableDimensional s.c

/-- Weak infinite dimensionality is unchanged. -/
theorem weaklyInfiniteDimensional_iff (hn : ¬Subsingleton X) :
    WeaklyInfiniteDimensionalSpace (DispersionCycle X) ↔ WeaklyInfiniteDimensionalSpace X :=
  transfer (fun Y ↦ WeaklyInfiniteDimensionalSpace Y ↔ WeaklyInfiniteDimensionalSpace X) hn
    fun s ↦ s.pair.wedge_weaklyInfiniteDimensional s.c

end TopologyByExample.DispersionCycle
