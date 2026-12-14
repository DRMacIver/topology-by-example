/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactExtras
import TopologyByExample.Theorems.HomeomorphismGroupExamples

/-!
# Countable translation groups on connected Hausdorff spaces

Use the contact graph construction for four groups, varying commutativity and
torsion independently. The extra apex is fixed by every homeomorphism. Omitting
it gives a free action. For disconnected examples add one isolated point or a
pair that can be swapped. Neither choice changes commutativity or torsion.

This file was written by Codex (OpenAI GPT-6.3 Astra) and adapted to the shared
construction by Codex (OpenAI GPT-6), both under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ContactProfiles

open Spaces.ContactGraph HomeoGroups HomeomorphismProfiles
open Spaces.Incidence (cyclic cyclic_comm cyclic_order ternary ternary_comm ternary_torsion
  mixed mixed_noncomm mixed_order periodic periodic_noncomm periodic_order)

/-- TBE-OP-6387. Use the product of S₃ with ℤ without an apex. -/
public theorem op6387 : HomeomorphismProfile00100100001000001101000 := by
  obtain ⟨P, hP⟩ := paint_exists mixed Empty
  let := P.topology
  have r := realize P
  exact ⟨V mixed Empty, P.topology, r.countable, r.orbits, r.nonabelian mixed_noncomm,
    r.nontorsion mixed_order, Realized.cog (P.discrete hP), r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6390. Use the product of S₃ with ℤ with an apex. -/
public theorem op6390 : HomeomorphismProfile00100100001010001101000 := by
  obtain ⟨P, hP⟩ := paint_exists mixed Unit
  let := P.topology
  have r := realize P
  exact ⟨V mixed Unit, P.topology, r.countable, r.orbits, r.nonabelian mixed_noncomm,
    r.nontorsion mixed_order, Realized.cog (P.discrete hP), r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6386. Use the product of S₃ with ℤ with two isolated points. -/
public theorem op6386 : HomeomorphismProfile00100100001000001100000 := by
  obtain ⟨P, hP⟩ := paint_exists mixed Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V mixed Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian mixed_noncomm), h.torsion.not.mp (r.nontorsion mixed_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.not.mp boolFree, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6389. Use the product of S₃ with ℤ with one isolated point. -/
public theorem op6389 : HomeomorphismProfile00100100001010001100000 := by
  obtain ⟨P, hP⟩ := paint_exists mixed Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V mixed Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian mixed_noncomm), h.torsion.not.mp (r.nontorsion mixed_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.mp unitFixed, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6421. Use a periodic nonabelian group without an apex. -/
public theorem op6421 : HomeomorphismProfile00101100001000001101000 := by
  obtain ⟨P, hP⟩ := paint_exists periodic Empty
  let := P.topology
  have r := realize P
  exact ⟨V periodic Empty, P.topology, r.countable, r.orbits, r.nonabelian periodic_noncomm,
    r.torsion periodic_order, Realized.cog (P.discrete hP), r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6424. Use a periodic nonabelian group with an apex. -/
public theorem op6424 : HomeomorphismProfile00101100001010001101000 := by
  obtain ⟨P, hP⟩ := paint_exists periodic Unit
  let := P.topology
  have r := realize P
  exact ⟨V periodic Unit, P.topology, r.countable, r.orbits, r.nonabelian periodic_noncomm,
    r.torsion periodic_order, Realized.cog (P.discrete hP), r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6420. Use a periodic nonabelian group with two isolated points. -/
public theorem op6420 : HomeomorphismProfile00101100001000001100000 := by
  obtain ⟨P, hP⟩ := paint_exists periodic Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V periodic Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian periodic_noncomm), h.torsion.mp (r.torsion periodic_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.not.mp boolFree, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6423. Use a periodic nonabelian group with one isolated point. -/
public theorem op6423 : HomeomorphismProfile00101100001010001100000 := by
  obtain ⟨P, hP⟩ := paint_exists periodic Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V periodic Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian periodic_noncomm), h.torsion.mp (r.torsion periodic_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.mp unitFixed, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6445. Use the infinite cyclic group without an apex. -/
public theorem op6445 : HomeomorphismProfile00110100001000001101000 := by
  obtain ⟨P, hP⟩ := paint_exists cyclic Empty
  let := P.topology
  have r := realize P
  exact ⟨V cyclic Empty, P.topology, r.countable, r.orbits, r.abelian cyclic_comm,
    r.nontorsion cyclic_order, Realized.cog (P.discrete hP), r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6448. Use the infinite cyclic group with an apex. -/
public theorem op6448 : HomeomorphismProfile00110100001010001101000 := by
  obtain ⟨P, hP⟩ := paint_exists cyclic Unit
  let := P.topology
  have r := realize P
  exact ⟨V cyclic Unit, P.topology, r.countable, r.orbits, r.abelian cyclic_comm,
    r.nontorsion cyclic_order, Realized.cog (P.discrete hP), r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6444. Use the infinite cyclic group with two isolated points. -/
public theorem op6444 : HomeomorphismProfile00110100001000001100000 := by
  obtain ⟨P, hP⟩ := paint_exists cyclic Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V cyclic Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian cyclic_comm), h.torsion.not.mp (r.nontorsion cyclic_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.not.mp boolFree, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6447. Use the infinite cyclic group with one isolated point. -/
public theorem op6447 : HomeomorphismProfile00110100001010001100000 := by
  obtain ⟨P, hP⟩ := paint_exists cyclic Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V cyclic Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian cyclic_comm), h.torsion.not.mp (r.nontorsion cyclic_order),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.mp unitFixed, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6461. Use an elementary abelian 3-group without an apex. -/
public theorem op6461 : HomeomorphismProfile00111100001000001101000 := by
  obtain ⟨P, hP⟩ := paint_exists ternary Empty
  let := P.topology
  have r := realize P
  exact ⟨V ternary Empty, P.topology, r.countable, r.orbits, r.abelian ternary_comm,
    r.torsion ternary_torsion, Realized.cog (P.discrete hP), r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6464. Use an elementary abelian 3-group with an apex. -/
public theorem op6464 : HomeomorphismProfile00111100001010001101000 := by
  obtain ⟨P, hP⟩ := paint_exists ternary Unit
  let := P.topology
  have r := realize P
  exact ⟨V ternary Unit, P.topology, r.countable, r.orbits, r.abelian ternary_comm,
    r.torsion ternary_torsion, Realized.cog (P.discrete hP), r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6460. Use an elementary abelian 3-group with two isolated points. -/
public theorem op6460 : HomeomorphismProfile00111100001000001100000 := by
  obtain ⟨P, hP⟩ := paint_exists ternary Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V ternary Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian ternary_comm), h.torsion.mp (r.torsion ternary_torsion),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.not.mp boolFree, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6463. Use an elementary abelian 3-group with one isolated point. -/
public theorem op6463 : HomeomorphismProfile00111100001010001100000 := by
  obtain ⟨P, hP⟩ := paint_exists ternary Empty
  let := P.topology
  have r := realize P
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V ternary Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian ternary_comm), h.torsion.mp (r.torsion ternary_torsion),
    h.cog.mp (Realized.cog (P.discrete hP)), h.fixed.mp unitFixed, h.haus,
    h.disconnected, h.nonmetric, h.not_open⟩

end TopologyByExample.OpenProblems.Solutions.ContactProfiles
