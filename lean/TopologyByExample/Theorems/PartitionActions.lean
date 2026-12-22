/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationActions
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
import TopologyByExample.Theorems.ArtinianFiniteUnitFibreTorsion
import all TopologyByExample.Theorems.ArtinianFiniteUnitPartition
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.RigidT0

/-!
# Symmetries of a partition topology

The orbits correspond to the different block sizes. The homeomorphism fixed-point
property singles out precisely the partitions with a unique singleton block.
For an infinite set of blocks the group is neither periodic nor commutative.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [DiscreteTopology X]
  {m : X → Cardinal.{u}} {p : Y → X}

private theorem extend_level {κ : Cardinal.{u}} (e : Equiv.Perm {x // m x = κ}) :
    ∃ d : X ≃ₜ X, (∀ x, m x = m (d x)) ∧ ∀ a, d a.val = (e a).val := by
  classical
  let f := e.subtypeCongr (Equiv.refl _)
  refine ⟨HomeoGroups.discreteHomeomorph f, ?_, ?_⟩
  · intro x
    change m x = m (f x)
    dsimp only [f]
    by_cases hx : m x = κ
    · rw [Equiv.Perm.subtypeCongr.left_apply e _ hx, hx, (e ⟨x, hx⟩).property]
    rw [Equiv.Perm.subtypeCongr.right_apply e _ hx]
    rfl
  intro a
  exact Equiv.Perm.subtypeCongr.left_apply e _ a.property

omit [TopologicalSpace X] [DiscreteTopology X] in
private theorem finite_of_finite_levels (hr : (range m).Finite)
    (hf : ∀ κ, Finite {x // m x = κ}) : Finite X := by
  refine finite_univ_iff.mp ((hr.biUnion fun κ _ ↦
    (finite_coe_iff.mp (hf κ) : {x | m x = κ}.Finite)).subset ?_)
  exact fun x _ ↦ mem_iUnion₂.mpr ⟨m x, mem_range_self x, rfl⟩

variable (h : IndiscreteFibres m p)

include h

/-- Every homeomorphism has a fixed point iff exactly one block is a singleton. -/
theorem partition_hfpp :
    HomeomorphismFixedPointProperty Y ↔ #{x // m x = 1} = 1 := by
  constructor
  · intro hf
    obtain ⟨x, -, hx⟩ := h.hfpp_iff.mp hf (Homeomorph.refl X) (fun _ ↦ rfl)
    exact le_antisymm (le_one_iff_subsingleton.mpr h.unique_singleton)
      (Cardinal.one_le_iff_ne_zero.mpr (mk_ne_zero_iff.mpr ⟨⟨x, hx⟩⟩))
  intro he
  have : Subsingleton {x // m x = 1} := le_one_iff_subsingleton.mp he.le
  obtain ⟨x⟩ := mk_ne_zero_iff.mp (he.trans_ne one_ne_zero)
  refine h.hfpp_iff.mpr fun d hd ↦ ⟨x, ?_, x.property⟩
  exact congrArg Subtype.val (Subsingleton.elim
    (⟨d x, (hd x).symm.trans x.property⟩ : {z // m z = 1}) x)

/-- Two points lie in the same orbit exactly when their blocks are equipotent. -/
theorem partition_orbit_iff (y z : Y) :
    (∃ e : Y ≃ₜ Y, e y = z) ↔ m (p y) = m (p z) := by
  classical
  constructor
  · rintro ⟨e, rfl⟩
    obtain ⟨d, he, hd⟩ := h.descend e
    rw [he, ← hd]
  intro he
  let a : {x // m x = m (p z)} := ⟨p y, he⟩
  let b : {x // m x = m (p z)} := ⟨p z, rfl⟩
  obtain ⟨d, hd, ha⟩ := extend_level (Equiv.swap a b)
  have hdy : d (p y) = p z := by
    simpa only [Equiv.swap_apply_left] using ha a
  obtain ⟨f, hf, -⟩ := h.lift d hd
  let g := RigidT0.swapHomeomorph (h.inseparable_iff.mpr ((hf y).trans hdy))
  exact ⟨f.trans g, Equiv.swap_apply_left _ _⟩

/-- There are finitely many homeomorphism orbits iff there are finitely many block sizes. -/
theorem partition_orbits : FinitelyManyOrbitsSpace Y ↔ (range m).Finite := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  constructor
  · rintro ⟨s, hs, ho⟩
    refine (hs.image (m ∘ p)).subset ?_
    rintro _ ⟨x, rfl⟩
    obtain ⟨y, rfl⟩ := h.surjective x
    obtain ⟨z, hz, he⟩ := ho y
    exact ⟨z, hz, (h.partition_orbit_iff z y).mp he⟩
  intro hm
  have : Finite (range m) := hm.to_subtype
  have rep (c : range m) : ∃ y, m (p y) = c.val := by
    obtain ⟨x, hx⟩ := c.property
    obtain ⟨y, rfl⟩ := h.surjective x
    exact ⟨y, hx⟩
  choose r hr using rep
  refine ⟨range r, finite_range _, fun y ↦ ?_⟩
  let c : range m := ⟨m (p y), mem_range_self _⟩
  exact ⟨r c, mem_range_self c, (h.partition_orbit_iff _ _).mpr (hr c)⟩

variable [Infinite X]

/-- Infinitely many blocks imply that some homeomorphism has infinite order. -/
theorem partition_not_torsion : ¬TorsionHomeomorphismGroup Y := by
  intro ht
  obtain ⟨⟨n, hn⟩, hper⟩ := h.torsion_iff.mp ht
  refine (not_finite_iff_infinite.mpr ‹Infinite X›) (finite_of_finite_levels (m := m) ?_ ?_)
  · refine (finite_range (fun i : Fin (n + 1) ↦ (i.val : Cardinal.{u}))).subset ?_
    rintro _ ⟨x, rfl⟩
    obtain ⟨j, hj⟩ := lt_aleph0.mp ((hn x).trans_lt natCast_lt_aleph0)
    have hjn : j ≤ n := Nat.cast_le (α := Cardinal.{u}) |>.mp (hj.ge.trans (hn x))
    exact ⟨⟨j, Nat.lt_succ_of_le hjn⟩, hj.symm⟩
  intro κ
  have : TorsionHomeomorphismGroup {x // m x = κ} := by
    constructor
    intro e
    obtain ⟨d, hd, he⟩ := extend_level e.toEquiv
    obtain ⟨k, hk, hpow⟩ := hper d hd
    have hs : Semiconj Subtype.val e d := fun a ↦ (he a).symm
    refine ⟨k, hk, funext fun a ↦ Subtype.ext ?_⟩
    rw [hs.iterate_right k a, hpow]
    rfl
  exact HomeoGroups.discrete_torsionHomeo_finite

/-- Infinitely many blocks imply that two homeomorphisms fail to commute. -/
theorem partition_not_abelian : ¬AbelianHomeomorphismGroup Y := by
  intro ha
  obtain ⟨hcomm, hpair⟩ := h.abelian_iff.mp ha
  refine (not_finite_iff_infinite.mpr ‹Infinite X›) (finite_of_finite_levels (m := m) ?_ ?_)
  · refine (finite_singleton (2 : Cardinal.{u})).insert 1 |>.subset ?_
    rintro _ ⟨x, rfl⟩
    exact (eq_or_ne (m x) 1).imp_right fun hn ↦ (hpair x hn).1
  intro κ
  have : AbelianHomeomorphismGroup {x // m x = κ} := by
    constructor
    intro e f
    obtain ⟨a, ha, he⟩ := extend_level e.toEquiv
    obtain ⟨b, hb, hf⟩ := extend_level f.toEquiv
    refine Homeomorph.ext fun x ↦ Subtype.ext ?_
    have eq : b (a x.val) = a (b x.val) := DFunLike.congr_fun (hcomm a b ha hb) x.val
    rw [he, hf, hf, he] at eq
    exact eq
  exact HomeoGroups.discrete_abelianHomeo_finite

end TopologyByExample.IndiscreteFibres
