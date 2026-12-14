/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
public import TopologyByExample.Theorems.UltrafilterIncidenceActions
public import TopologyByExample.Theorems.UltrafilterIncidenceConvergence
import TopologyByExample.Theorems.CdhOrbits

/-!
# Eleven profiles where the compact-open topology fails the group condition

Use the ultrafilter incidence topology with zero, one or two extra points.
The same translation groups as for the cofinite construction act on the core.
All compact subsets are now finite. The translation subgroup fails Hausdorff
separation, even though the whole space of homeomorphisms is T₁.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles

open Spaces.Incidence HomeomorphismProfiles

private theorem notCdh (M : Model) : ¬ CountableDenseHomogeneousSpace (M.W (Fin 0)) := by
  have h : Function.Surjective (M.coreW (Fin 0)) := by
    intro z
    rcases M.casesW (Fin 0) z with ⟨y, rfl⟩ | ⟨i, _⟩
    · exact ⟨y, rfl⟩
    exact Fin.elim0 i
  have : Countable (M.W (Fin 0)) := h.countable
  intro hc
  have := (M.actionW (Fin 0)).sharp
  have : DiscreteTopology (M.W (Fin 0)) := HomeoGroups.separable_cdh_uniquelyHomogeneous_discrete
  exact M.notT2W (Fin 0) inferInstance

/-- TBE-OP-6249. The periodic model with no extra points. -/
theorem op6249 : HomeomorphismProfile00101010011100001001000 := by
  let A := periodic.actionW (Fin 0)
  exact ⟨periodic.W (Fin 0), inferInstance, A.sharp, periodic.noncompactW _, periodic.notT2W _,
    inferInstance, A.countHomeo, A.noncomm periodic_noncomm,
    A.periodic periodic_order,
    periodic.notCogW _, notCdh _⟩

/-- TBE-OP-6257. The ternary model with no extra points. -/
theorem op6257 : HomeomorphismProfile00111010011100001001000 := by
  let A := ternary.actionW (Fin 0)
  exact ⟨ternary.W (Fin 0), inferInstance, A.sharp, ternary.noncompactW _, ternary.notT2W _,
    inferInstance, A.countHomeo, A.comm01 ternary_comm,
    A.periodic ternary_torsion, A.nonbool ternary_nonbool,
    ternary.notCogW _, notCdh _⟩

/-- TBE-OP-6260. The boolean model with no extra points. -/
theorem op6260 : HomeomorphismProfile00111011011100001001000 := by
  let A := boolean.actionW (Fin 0)
  have hc : AbelianHomeomorphismGroup (boolean.W (Fin 0)) := A.comm01 (mul_comm (G := V 2))
  have hb : BihomogeneousSpace (boolean.W (Fin 0)) := A.bihomogeneous boolean_inv
  exact ⟨boolean.W (Fin 0), inferInstance, A.sharp, boolean.noncompactW _, boolean.notT2W _,
    inferInstance, A.countHomeo, hc,
    HomeoGroups.bihomogeneous_abelian_torsion, hb,
    boolean.notCogW _, notCdh _⟩

/-- TBE-OP-6367. The mixed model with two extra points. -/
theorem op6367 : HomeomorphismProfile00100000001000001001000 := by
  let A := mixed.actionW (Fin 2)
  exact ⟨mixed.W (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm mixed_noncomm, A.aperiodic mixed_order, mixed.notCogW _, A.notHfpp,
    mixed.notT2W _, mixed.preconnectedW _, inferInstance, mixed.noncompactW _,
    A.notOpenOrbits (mixed.not_open_extraW _)⟩

/-- TBE-OP-6370. The mixed model with one extra point. -/
theorem op6370 : HomeomorphismProfile00100000001010001001000 := by
  let A := mixed.actionW (Fin 1)
  exact ⟨mixed.W (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm mixed_noncomm, A.aperiodic mixed_order, mixed.notCogW _, A.hfpp,
    mixed.notT2W _, mixed.preconnectedW _, inferInstance, mixed.noncompactW _,
    A.notOpenOrbits (mixed.not_open_extraW _)⟩

/-- TBE-OP-6403. The periodic model with two extra points. -/
theorem op6403 : HomeomorphismProfile00101000001000001001000 := by
  let A := periodic.actionW (Fin 2)
  exact ⟨periodic.W (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm periodic_noncomm, A.periodic periodic_order, periodic.notCogW _, A.notHfpp,
    periodic.notT2W _, periodic.preconnectedW _, inferInstance, periodic.noncompactW _,
    A.notOpenOrbits (periodic.not_open_extraW _)⟩

/-- TBE-OP-6406. The periodic model with one extra point. -/
theorem op6406 : HomeomorphismProfile00101000001010001001000 := by
  let A := periodic.actionW (Fin 1)
  exact ⟨periodic.W (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.noncomm periodic_noncomm, A.periodic periodic_order, periodic.notCogW _, A.hfpp,
    periodic.notT2W _, periodic.preconnectedW _, inferInstance, periodic.noncompactW _,
    A.notOpenOrbits (periodic.not_open_extraW _)⟩

/-- TBE-OP-6435. The cyclic model with two extra points. -/
theorem op6435 : HomeomorphismProfile00110000001000001001000 := by
  let A := cyclic.actionW (Fin 2)
  exact ⟨cyclic.W (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm2 cyclic_comm, A.aperiodic cyclic_order, cyclic.notCogW _, A.notHfpp,
    cyclic.notT2W _, cyclic.preconnectedW _, inferInstance, cyclic.noncompactW _,
    A.notOpenOrbits (cyclic.not_open_extraW _)⟩

/-- TBE-OP-6438. The cyclic model with one extra point. -/
theorem op6438 : HomeomorphismProfile00110000001010001001000 := by
  let A := cyclic.actionW (Fin 1)
  exact ⟨cyclic.W (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm01 cyclic_comm, A.aperiodic cyclic_order, cyclic.notCogW _, A.hfpp,
    cyclic.notT2W _, cyclic.preconnectedW _, inferInstance, cyclic.noncompactW _,
    A.notOpenOrbits (cyclic.not_open_extraW _)⟩

/-- TBE-OP-6451. The ternary model with two extra points. -/
theorem op6451 : HomeomorphismProfile00111000001000001001000 := by
  let A := ternary.actionW (Fin 2)
  exact ⟨ternary.W (Fin 2), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm2 ternary_comm, A.periodic ternary_torsion, ternary.notCogW _, A.notHfpp,
    ternary.notT2W _, ternary.preconnectedW _, inferInstance, ternary.noncompactW _,
    A.notOpenOrbits (ternary.not_open_extraW _)⟩

/-- TBE-OP-6454. The ternary model with one extra point. -/
theorem op6454 : HomeomorphismProfile00111000001010001001000 := by
  let A := ternary.actionW (Fin 1)
  exact ⟨ternary.W (Fin 1), inferInstance, A.countHomeo, A.finiteOrbits,
    A.comm01 ternary_comm, A.periodic ternary_torsion, ternary.notCogW _, A.hfpp,
    ternary.notT2W _, ternary.preconnectedW _, inferInstance, ternary.noncompactW _,
    A.notOpenOrbits (ternary.not_open_extraW _)⟩

end TopologyByExample.OpenProblems.Solutions.UltrafilterIncidenceProfiles
