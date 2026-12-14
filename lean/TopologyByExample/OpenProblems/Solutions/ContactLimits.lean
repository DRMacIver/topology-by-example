/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import TopologyByExample.Spaces.ContactExtras
import TopologyByExample.Spaces.ContactLimits
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import Mathlib.GroupTheory.Subgroup.Center

/-!
# Translation actions with discontinuous compact-open composition

The four incidence models have infinite centres, so we can arrange pairs of
translations tending to the identity whose products fail one open-set test.
The connected examples have a global fixed point exactly when the apex is
present. In the disconnected examples the isolated points decide the
homeomorphism fixed-point property.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ContactLimits

open Spaces.ContactGraph HomeoGroups HomeomorphismProfiles
open Spaces.Incidence (Model cyclic cyclic_comm cyclic_order ternary ternary_comm ternary_torsion
  mixed mixed_noncomm mixed_order periodic periodic_noncomm periodic_order)

private theorem abelian_center (M : Model) (comm : ∀ x y : M.G, x * y = y * x) :
    Infinite (Subgroup.center M.G) :=
  Infinite.of_injective
    (fun y : M.G ↦ (⟨y, Subgroup.mem_center_iff.mpr fun x ↦ comm x y⟩ : Subgroup.center M.G))
    (fun _ _ h ↦ congrArg Subtype.val h)

private theorem product_center (H K : Type) [Group H] [CommGroup K] [Infinite K] :
    Infinite (Subgroup.center (H × K)) := by
  have central (x : K) : ((1 : H), x) ∈ Subgroup.center (H × K) := by
    apply Subgroup.mem_center_iff.mpr
    rintro ⟨a, b⟩
    exact Prod.ext ((mul_one a).trans (one_mul a).symm) (mul_comm b x)
  exact Infinite.of_injective
    (fun x : K ↦ (⟨(1, x), central x⟩ : Subgroup.center (H × K)))
    (fun _ _ h ↦ congrArg Prod.snd (congrArg Subtype.val h))

local instance : Infinite (Subgroup.center cyclic.G) :=
  abelian_center cyclic cyclic_comm

local instance : Infinite (Subgroup.center ternary.G) :=
  abelian_center ternary ternary_comm

local instance : Infinite (Subgroup.center mixed.G) := by
  have : Infinite (Multiplicative ℤ) := cyclic.infinite
  exact product_center Spaces.Incidence.D (Multiplicative ℤ)

local instance : Infinite (Subgroup.center periodic.G) := by
  have : Infinite (Spaces.Incidence.V 2) := Spaces.Incidence.boolean.infinite
  exact product_center Spaces.Incidence.D (Spaces.Incidence.V 2)

/-- TBE-OP-6369. Use the product of S₃ with ℤ without an apex. -/
public theorem op6369 : HomeomorphismProfile00100000001000001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits mixed Empty
  exact ⟨V mixed Empty, t, r.countable, r.orbits, r.nonabelian mixed_noncomm,
    r.nontorsion mixed_order, bad, r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6372. Use the product of S₃ with ℤ with an apex. -/
public theorem op6372 : HomeomorphismProfile00100000001010001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits mixed Unit
  exact ⟨V mixed Unit, t, r.countable, r.orbits, r.nonabelian mixed_noncomm,
    r.nontorsion mixed_order, bad, r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6368. Use the product of S₃ with ℤ with two isolated points. -/
public theorem op6368 : HomeomorphismProfile00100000001000001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits mixed Empty
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V mixed Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian mixed_noncomm), h.torsion.not.mp (r.nontorsion mixed_order),
    h.cog.not.mp bad, h.fixed.not.mp boolFree, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6371. Use the product of S₃ with ℤ with one isolated point. -/
public theorem op6371 : HomeomorphismProfile00100000001010001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits mixed Empty
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V mixed Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian mixed_noncomm), h.torsion.not.mp (r.nontorsion mixed_order),
    h.cog.not.mp bad, h.fixed.mp unitFixed, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6405. Use a periodic nonabelian group without an apex. -/
public theorem op6405 : HomeomorphismProfile00101000001000001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits periodic Empty
  exact ⟨V periodic Empty, t, r.countable, r.orbits, r.nonabelian periodic_noncomm,
    r.torsion periodic_order, bad, r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6408. Use a periodic nonabelian group with an apex. -/
public theorem op6408 : HomeomorphismProfile00101000001010001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits periodic Unit
  exact ⟨V periodic Unit, t, r.countable, r.orbits, r.nonabelian periodic_noncomm,
    r.torsion periodic_order, bad, r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6404. Use a periodic nonabelian group with two isolated points. -/
public theorem op6404 : HomeomorphismProfile00101000001000001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits periodic Empty
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V periodic Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian periodic_noncomm), h.torsion.mp (r.torsion periodic_order),
    h.cog.not.mp bad, h.fixed.not.mp boolFree, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6407. Use a periodic nonabelian group with one isolated point. -/
public theorem op6407 : HomeomorphismProfile00101000001010001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits periodic Empty
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V periodic Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.not.mp (r.nonabelian periodic_noncomm), h.torsion.mp (r.torsion periodic_order),
    h.cog.not.mp bad, h.fixed.mp unitFixed, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6437. Use the infinite cyclic group without an apex. -/
public theorem op6437 : HomeomorphismProfile00110000001000001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits cyclic Empty
  exact ⟨V cyclic Empty, t, r.countable, r.orbits, r.abelian cyclic_comm,
    r.nontorsion cyclic_order, bad, r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6440. Use the infinite cyclic group with an apex. -/
public theorem op6440 : HomeomorphismProfile00110000001010001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits cyclic Unit
  exact ⟨V cyclic Unit, t, r.countable, r.orbits, r.abelian cyclic_comm,
    r.nontorsion cyclic_order, bad, r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6436. Use the infinite cyclic group with two isolated points. -/
public theorem op6436 : HomeomorphismProfile00110000001000001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits cyclic Empty
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V cyclic Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian cyclic_comm), h.torsion.not.mp (r.nontorsion cyclic_order),
    h.cog.not.mp bad, h.fixed.not.mp boolFree, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6439. Use the infinite cyclic group with one isolated point. -/
public theorem op6439 : HomeomorphismProfile00110000001010001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits cyclic Empty
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V cyclic Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian cyclic_comm), h.torsion.not.mp (r.nontorsion cyclic_order),
    h.cog.not.mp bad, h.fixed.mp unitFixed, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6453. Use an elementary abelian 3-group without an apex. -/
public theorem op6453 : HomeomorphismProfile00111000001000001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits ternary Empty
  exact ⟨V ternary Empty, t, r.countable, r.orbits, r.abelian ternary_comm,
    r.torsion ternary_torsion, bad, r.free, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6456. Use an elementary abelian 3-group with an apex. -/
public theorem op6456 : HomeomorphismProfile00111000001010001101000 := by
  obtain ⟨t, r, bad⟩ := realize_limits ternary Unit
  exact ⟨V ternary Unit, t, r.countable, r.orbits, r.abelian ternary_comm,
    r.torsion ternary_torsion, bad, r.fixed, r.haus, r.conn, r.not_open⟩

/-- TBE-OP-6452. Use an elementary abelian 3-group with two isolated points. -/
public theorem op6452 : HomeomorphismProfile00111000001000001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits ternary Empty
  have h := extra r (B := Bool) bool_abelian
  exact ⟨V ternary Empty ⊕ Bool, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian ternary_comm), h.torsion.mp (r.torsion ternary_torsion),
    h.cog.not.mp bad, h.fixed.not.mp boolFree, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

/-- TBE-OP-6455. Use an elementary abelian 3-group with one isolated point. -/
public theorem op6455 : HomeomorphismProfile00111000001010001100000 := by
  obtain ⟨_t, r, bad⟩ := realize_limits ternary Empty
  have h := extra r (B := Unit) subsingleton_abelianHomeomorphismGroup
  exact ⟨V ternary Empty ⊕ Unit, inferInstance, h.countable, h.orbits,
    h.comm.mp (r.abelian ternary_comm), h.torsion.mp (r.torsion ternary_torsion),
    h.cog.not.mp bad, h.fixed.mp unitFixed, h.haus, h.disconnected, h.nonmetric, h.not_open⟩

end TopologyByExample.OpenProblems.Solutions.ContactLimits
