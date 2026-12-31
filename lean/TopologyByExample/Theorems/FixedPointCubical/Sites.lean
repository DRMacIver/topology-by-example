/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Differences
public import Mathlib.Logic.Equiv.Fintype

/-!
# Local sheets of a cubical lattice

Coordinates need only be one-to-one on the neighbours of a site.
If two such neighbours have touching coordinate cubes, they are
themselves neighbours in that sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

/-- A lattice sheet with the adjacency of its closed unit cubes. -/
structure Mesh (α : Type*) extends Nerve α where
  /-- Integer location of a site. -/
  pos : α → Site
  close {x y} : edge x y → Near (pos x) (pos y)
  local_edge {x y z} : edge x y → edge x z → Near (pos y) (pos z) → edge y z
  local_inj {x y z} : edge x y → edge x z → pos y = pos z → y = z

/-- The positive coordinate step. -/
def basis (i : Axis) : Site := fun j ↦ if j = i then 1 else 0

@[simp] theorem basis_self (i : Axis) : basis i i = 1 := by simp [basis]

theorem basis_other {i j : Axis} (h : j ≠ i) : basis i j = 0 := by simp [basis, h]

theorem step_near (p : Site) (i : Axis) : Near p (p + basis i) := by
  intro j
  simp only [Pi.add_apply, basis]
  split <;> omega

namespace Mesh

variable {α : Type*} (m : Mesh α)

/-- The same local sheets read with all axes reversed. -/
def rev : Mesh α where
  toNerve := m.toNerve
  pos := fun x ↦ -m.pos x
  close h i := by
    have := m.close h i
    simp only [Pi.neg_apply]
    omega
  local_edge h k e := m.local_edge h k (by
    intro i
    specialize e i
    simp only [Pi.neg_apply] at e
    omega)
  local_inj h k e := m.local_inj h k (neg_injective e)

@[simp] theorem rev_rev : m.rev.rev = m := by
  cases m
  simp only [rev, neg_neg]

@[simp] theorem rev_pos (x : α) : m.rev.pos x = -m.pos x := rfl

@[simp] theorem rev_edge (x y : α) : m.rev.edge x y ↔ m.edge x y := Iff.rfl

/-- The site y is a corner of the unit cube based at x. -/
def corner (x y : α) : Prop := m.edge x y ∧ m.pos x ≤ m.pos y

theorem corner_self (x : α) : m.corner x x := ⟨m.refl _, le_rfl⟩

@[simp] theorem rev_corner (x y : α) : m.rev.corner x y ↔ m.corner y x := by
  constructor
  · rintro ⟨h, he⟩
    exact ⟨m.symm h, fun i ↦ neg_le_neg_iff.mp (show -m.pos x i ≤ -m.pos y i from he i)⟩
  · rintro ⟨h, he⟩
    exact ⟨m.symm h, fun i ↦ neg_le_neg (he i)⟩

/-- There is a full layer of cubes around x. -/
def Room (x : α) : Prop :=
  ∀ p, Near (m.pos x) p → ∃ y, m.edge x y ∧ m.pos y = p

theorem Room.rev {m : Mesh α} {x : α} (h : m.Room x) : m.rev.Room x := by
  intro p hp
  obtain ⟨y, hy, he⟩ := h (-p) (by
    intro i
    specialize hp i
    simp only [rev_pos, Pi.neg_apply] at hp ⊢
    omega)
  exact ⟨y, hy, by simp only [rev_pos, he, neg_neg]⟩

/-- A marked cardinal step in the sheet. -/
def link (i : Axis) (x y : α) : Prop :=
  m.edge x y ∧ m.pos y = m.pos x + basis i

/-- Permutations extending the positive steps of the mesh. -/
def Fits (s : Steps α) : Prop := ∀ ⦃i x y⦄, m.link i x y → s i x = y

@[simp] theorem rev_link (i : Axis) (x y : α) :
    m.rev.link i x y ↔ m.link i y x := by
  simp only [link, rev_edge, rev_pos]
  constructor <;> rintro ⟨h, he⟩ <;> refine ⟨m.symm h, ?_⟩ <;>
    ext j <;> have h' := congrFun he j <;>
    simp only [Pi.neg_apply, Pi.add_apply] at h' ⊢ <;> omega

end Mesh

end TopologyByExample.FixedPointIndex.Cubical
