/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ThinSupports
public import TopologyByExample.Theorems.ConnectedCuts.SelectedComponents

/-!
# Correcting root values by limits of finite evaluations

Two points are related if the difference of their test values has a
representation with a thin coefficient limit. This equivalence contains
all the original edges, including edges in components outside the finite
selection, as well as every prescribed identification.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {X I : Type*}

namespace Network

variable {d : Network X I}
variable [TopologicalSpace X]

namespace Potentials

variable (p : d.Potentials)
variable (R : Set X)

/-- A representation of the difference between two points with a coefficient
limit controlled by the selected root paths. -/
def Model (x y : X) (A : Full) : Prop :=
  Thin (p.traces R) A ∧ Represents A (p.v x + p.v y)

/-- Existence of a controlled representation. -/
def Joins (x y : X) : Prop := ∃ A, p.Model R x y A

variable {p R} {x y z : X} {A B : Full}

theorem Model.symm (h : p.Model R x y A) : p.Model R y x A :=
  ⟨h.1, by rw [add_comm]; exact h.2⟩

theorem Model.trans (h : p.Model R x y A) (k : p.Model R y z B) : p.Model R x z (A + B) := by
  refine ⟨h.1.add k.1, ?_⟩
  have he := h.2.add k.2
  rw [← add_assoc, add_assoc (p.v x), ZModModule.add_self, add_zero] at he
  exact he

theorem Model.equal (h : p.v x = p.v y) : p.Model R x y 0 := by
  refine ⟨Thin.zero _, ?_⟩
  rw [h, ZModModule.add_self]
  exact Represents.zero

theorem Model.packet {u : Packet} (h : p.v x + p.v y = reply u) : p.Model R x y u := by
  refine ⟨Thin.packet _ _, ?_⟩
  rw [h]
  exact Represents.packet _

theorem model_edge (p : d.Potentials) (R : Set X) (i : I) :
    p.Model R (d.p i) (d.q i) (Finsupp.single (d.tag i) (1 : Scalar) : Packet) :=
  Model.packet (p.edge i)

theorem model_root (p : d.Potentials) (R : Set X) (x : X) :
    p.Model R (d.root x) x (p.path x) := Model.packet (p.reply_path x).symm

theorem Joins.refl (p : d.Potentials) (R : Set X) (x : X) : p.Joins R x x :=
  ⟨0, Model.equal rfl⟩

theorem Joins.symm (h : p.Joins R x y) : p.Joins R y x := by
  obtain ⟨_, h⟩ := h
  exact ⟨_, h.symm⟩

theorem Joins.trans (h : p.Joins R x y) (k : p.Joins R y z) : p.Joins R x z := by
  obtain ⟨_, h⟩ := h
  obtain ⟨_, k⟩ := k
  exact ⟨_, h.trans k⟩

theorem Joins.right_iff (h : p.Joins R x y) : p.Joins R z x ↔ p.Joins R z y :=
  ⟨fun k ↦ k.trans h, fun k ↦ k.trans h.symm⟩

theorem joins_linked (p : d.Potentials) (R : Set X) (h : d.Linked x y) : p.Joins R x y := by
  obtain ⟨_, he, _⟩ := p.difference h
  exact ⟨_, Model.packet he.symm⟩

end Potentials

end Network

end TopologyByExample.ConnectedCuts.Boolean
