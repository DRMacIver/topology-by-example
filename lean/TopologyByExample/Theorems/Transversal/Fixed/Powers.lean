/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Fixed.Product
public import TopologyByExample.Theorems.Transversal.Groupwise.Powers

/-!
# Disjoint rows suffice on powers

In at least two copies, the ordinary full dichotomy on the power
implies the unrestricted full dichotomy on the same power. This also
holds at constant points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Alpha

variable {I : Type} [Nontrivial I] {X : Type*} [TopologicalSpace X]

/-- At a constant tuple in a power of at least two copies, disjoint
and unrestricted rows give equivalent tests. -/
theorem fullAt_power_iff_unrestricted (x : X) :
    FullAt (fun _ : I ↦ x) ↔ UnrestrictedFullAt (fun _ : I ↦ x) :=
  ⟨fun h ↦ (fullAt_pi_iff_unrestricted_of_factors (fun _ : I ↦ x)
    (fun _ ↦ h.unrestricted_of_power)).mp h, fun h ↦ h.fullAt⟩

/-- In every power of at least two copies, the ordinary full dichotomy
is equivalent to the unrestricted full dichotomy on the same power. -/
theorem full_power_iff_unrestricted :
    FullTransversalDichotomy (I → X) ↔ UnrestrictedFullTransversalDichotomy (I → X) :=
  ⟨fun h ↦ (full_pi_iff_unrestricted_of_factors (Y := fun _ : I ↦ X)
    (fun _ ↦ h.unrestricted_of_power)).mp h, fun h ↦ h.full⟩

end TopologyByExample.Alpha
