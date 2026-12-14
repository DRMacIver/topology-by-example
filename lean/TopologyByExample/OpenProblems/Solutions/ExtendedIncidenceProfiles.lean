/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Theorems.IncidenceExtensionActions
public import TopologyByExample.Theorems.IncidenceExtensionOrbits

/-!
# Eight connected incidence spaces with two orbits

The group acting on the original points determines commutativity and torsion.
Adding one point gives a global fixed point. Adding two makes a fixed-point-free
homeomorphism possible by combining a nontrivial translation with a swap.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles

open Spaces.Incidence HomeomorphismProfiles

/-- TBE-OP-6385. The mixed model with two extra points. -/
theorem op6385 : HomeomorphismProfile00100100001000001001000 :=
  ⟨mixed.Z (Fin 2), inferInstance, mixed.countHomeoZ _, mixed.finitelyManyOrbitsZ _,
    mixed.noncommZ (Fin 2) mixed_noncomm, mixed.aperiodicZ (Fin 2) mixed_order,
    mixed.cogZ _, mixed.notHfppZ, mixed.notT2Z _, mixed.preconnectedZ _,
    inferInstance, mixed.noncompactZ _, mixed.notOpenOrbitsZ _⟩

/-- TBE-OP-6388. The mixed model with one extra point. -/
theorem op6388 : HomeomorphismProfile00100100001010001001000 :=
  ⟨mixed.Z (Fin 1), inferInstance, mixed.countHomeoZ _, mixed.finitelyManyOrbitsZ _,
    mixed.noncommZ (Fin 1) mixed_noncomm, mixed.aperiodicZ (Fin 1) mixed_order,
    mixed.cogZ _, mixed.hfppZ, mixed.notT2Z _, mixed.preconnectedZ _,
    inferInstance, mixed.noncompactZ _, mixed.notOpenOrbitsZ _⟩

/-- TBE-OP-6419. The periodic model with two extra points. -/
theorem op6419 : HomeomorphismProfile00101100001000001001000 :=
  ⟨periodic.Z (Fin 2), inferInstance, periodic.countHomeoZ _, periodic.finitelyManyOrbitsZ _,
    periodic.noncommZ (Fin 2) periodic_noncomm, periodic.periodicZ (Fin 2) periodic_order,
    periodic.cogZ _, periodic.notHfppZ, periodic.notT2Z _, periodic.preconnectedZ _,
    inferInstance, periodic.noncompactZ _, periodic.notOpenOrbitsZ _⟩

/-- TBE-OP-6422. The periodic model with one extra point. -/
theorem op6422 : HomeomorphismProfile00101100001010001001000 :=
  ⟨periodic.Z (Fin 1), inferInstance, periodic.countHomeoZ _, periodic.finitelyManyOrbitsZ _,
    periodic.noncommZ (Fin 1) periodic_noncomm, periodic.periodicZ (Fin 1) periodic_order,
    periodic.cogZ _, periodic.hfppZ, periodic.notT2Z _, periodic.preconnectedZ _,
    inferInstance, periodic.noncompactZ _, periodic.notOpenOrbitsZ _⟩

/-- TBE-OP-6443. The cyclic model with two extra points. -/
theorem op6443 : HomeomorphismProfile00110100001000001001000 :=
  ⟨cyclic.Z (Fin 2), inferInstance, cyclic.countHomeoZ _, cyclic.finitelyManyOrbitsZ _,
    cyclic.commZ2 cyclic_comm, cyclic.aperiodicZ (Fin 2) cyclic_order,
    cyclic.cogZ _, cyclic.notHfppZ, cyclic.notT2Z _, cyclic.preconnectedZ _,
    inferInstance, cyclic.noncompactZ _, cyclic.notOpenOrbitsZ _⟩

/-- TBE-OP-6446. The cyclic model with one extra point. -/
theorem op6446 : HomeomorphismProfile00110100001010001001000 :=
  ⟨cyclic.Z (Fin 1), inferInstance, cyclic.countHomeoZ _, cyclic.finitelyManyOrbitsZ _,
    cyclic.commZ1 cyclic_comm, cyclic.aperiodicZ (Fin 1) cyclic_order,
    cyclic.cogZ _, cyclic.hfppZ, cyclic.notT2Z _, cyclic.preconnectedZ _,
    inferInstance, cyclic.noncompactZ _, cyclic.notOpenOrbitsZ _⟩

/-- TBE-OP-6459. The ternary model with two extra points. -/
theorem op6459 : HomeomorphismProfile00111100001000001001000 :=
  ⟨ternary.Z (Fin 2), inferInstance, ternary.countHomeoZ _, ternary.finitelyManyOrbitsZ _,
    ternary.commZ2 ternary_comm, ternary.periodicZ (Fin 2) ternary_torsion,
    ternary.cogZ _, ternary.notHfppZ, ternary.notT2Z _, ternary.preconnectedZ _,
    inferInstance, ternary.noncompactZ _, ternary.notOpenOrbitsZ _⟩

/-- TBE-OP-6462. The ternary model with one extra point. -/
theorem op6462 : HomeomorphismProfile00111100001010001001000 :=
  ⟨ternary.Z (Fin 1), inferInstance, ternary.countHomeoZ _, ternary.finitelyManyOrbitsZ _,
    ternary.commZ1 ternary_comm, ternary.periodicZ (Fin 1) ternary_torsion,
    ternary.cogZ _, ternary.hfppZ, ternary.notT2Z _, ternary.preconnectedZ _,
    inferInstance, ternary.noncompactZ _, ternary.notOpenOrbitsZ _⟩

end TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles
