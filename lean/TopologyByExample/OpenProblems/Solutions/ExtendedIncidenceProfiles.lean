/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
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
theorem op6385 : HomeomorphismProfile00100100001000001001000 := by
  let A := mixed.actionZ (Fin 2)
  exact ⟨mixed.Z (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm mixed_noncomm, A.aperiodic mixed_order, mixed.cogZ _, A.notHfpp,
    mixed.notT2Z _, mixed.preconnectedZ _, inferInstance, mixed.noncompactZ _,
    A.notOpenOrbits (mixed.not_open_extra _)⟩

/-- TBE-OP-6388. The mixed model with one extra point. -/
theorem op6388 : HomeomorphismProfile00100100001010001001000 := by
  let A := mixed.actionZ (Fin 1)
  exact ⟨mixed.Z (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm mixed_noncomm, A.aperiodic mixed_order, mixed.cogZ _, A.hfpp,
    mixed.notT2Z _, mixed.preconnectedZ _, inferInstance, mixed.noncompactZ _,
    A.notOpenOrbits (mixed.not_open_extra _)⟩

/-- TBE-OP-6419. The periodic model with two extra points. -/
theorem op6419 : HomeomorphismProfile00101100001000001001000 := by
  let A := periodic.actionZ (Fin 2)
  exact ⟨periodic.Z (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm periodic_noncomm, A.periodic periodic_order, periodic.cogZ _, A.notHfpp,
    periodic.notT2Z _, periodic.preconnectedZ _, inferInstance, periodic.noncompactZ _,
    A.notOpenOrbits (periodic.not_open_extra _)⟩

/-- TBE-OP-6422. The periodic model with one extra point. -/
theorem op6422 : HomeomorphismProfile00101100001010001001000 := by
  let A := periodic.actionZ (Fin 1)
  exact ⟨periodic.Z (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm periodic_noncomm, A.periodic periodic_order, periodic.cogZ _, A.hfpp,
    periodic.notT2Z _, periodic.preconnectedZ _, inferInstance, periodic.noncompactZ _,
    A.notOpenOrbits (periodic.not_open_extra _)⟩

/-- TBE-OP-6443. The cyclic model with two extra points. -/
theorem op6443 : HomeomorphismProfile00110100001000001001000 := by
  let A := cyclic.actionZ (Fin 2)
  exact ⟨cyclic.Z (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm2 cyclic_comm, A.aperiodic cyclic_order, cyclic.cogZ _, A.notHfpp,
    cyclic.notT2Z _, cyclic.preconnectedZ _, inferInstance, cyclic.noncompactZ _,
    A.notOpenOrbits (cyclic.not_open_extra _)⟩

/-- TBE-OP-6446. The cyclic model with one extra point. -/
theorem op6446 : HomeomorphismProfile00110100001010001001000 := by
  let A := cyclic.actionZ (Fin 1)
  exact ⟨cyclic.Z (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm01 cyclic_comm, A.aperiodic cyclic_order, cyclic.cogZ _, A.hfpp,
    cyclic.notT2Z _, cyclic.preconnectedZ _, inferInstance, cyclic.noncompactZ _,
    A.notOpenOrbits (cyclic.not_open_extra _)⟩

/-- TBE-OP-6459. The ternary model with two extra points. -/
theorem op6459 : HomeomorphismProfile00111100001000001001000 := by
  let A := ternary.actionZ (Fin 2)
  exact ⟨ternary.Z (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm2 ternary_comm, A.periodic ternary_torsion, ternary.cogZ _, A.notHfpp,
    ternary.notT2Z _, ternary.preconnectedZ _, inferInstance, ternary.noncompactZ _,
    A.notOpenOrbits (ternary.not_open_extra _)⟩

/-- TBE-OP-6462. The ternary model with one extra point. -/
theorem op6462 : HomeomorphismProfile00111100001010001001000 := by
  let A := ternary.actionZ (Fin 1)
  exact ⟨ternary.Z (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm01 ternary_comm, A.periodic ternary_torsion, ternary.cogZ _, A.hfpp,
    ternary.notT2Z _, ternary.preconnectedZ _, inferInstance, ternary.noncompactZ _,
    A.notOpenOrbits (ternary.not_open_extra _)⟩

end TopologyByExample.OpenProblems.Solutions.ExtendedIncidenceProfiles
