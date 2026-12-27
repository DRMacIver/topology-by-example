/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Network

/-!
# Root-path packets in endpoint networks

Along a walk the potential difference is evaluation of a finite packet
using edges of the same component. Since the tests separate packets, this
packet depends only on the endpoints. The packet of a rooted walk thus
changes by toggling just the current edge, even if its vertices have many
representatives in the endpoint space.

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

theorem difference {x y : X} (h : d.Linked x y) :
    ∃ f : Packet, reply f = p.v x + p.v y ∧
      ∀ a, f a ≠ 0 → ∃ i, d.Linked x (d.p i) ∧ d.tag i = a := by
  classical
  induction h with
  | refl x =>
    exact ⟨0, by rw [ZModModule.add_self]; exact funext fun _ ↦ map_zero _,
      fun _ h ↦ (h rfl).elim⟩
  | rel x y h =>
    rcases h with h | ⟨i, rfl, rfl⟩
    · exact ⟨0, by rw [p.agree x y h, ZModModule.add_self]; exact funext fun _ ↦ map_zero _,
        fun _ h ↦ (h rfl).elim⟩
    refine ⟨_, (p.edge i).symm, fun a ha ↦ ⟨i, .refl _, ?_⟩⟩
    by_contra hn
    exact ha (Finsupp.single_eq_of_ne (Ne.symm hn))
  | symm x y h ih =>
    obtain ⟨f, hf, hs⟩ := ih
    refine ⟨f, hf.trans (add_comm _ _), fun a ha ↦ ?_⟩
    obtain ⟨i, hi, he⟩ := hs a ha
    exact ⟨i, .trans _ _ _ (.symm _ _ h) hi, he⟩
  | trans x y z h _ ih ik =>
    obtain ⟨f, hf, hs⟩ := ih
    obtain ⟨g, hg, ht⟩ := ik
    refine ⟨f + g, ?_, fun a ha ↦ ?_⟩
    · rw [reply_add, hf, hg, ← add_assoc, add_assoc (p.v x), ZModModule.add_self, add_zero]
    by_cases hm : f a ≠ 0
    · exact hs a hm
    obtain ⟨i, hi, he⟩ := ht a (by simpa [not_not.mp hm] using ha)
    exact ⟨i, .trans _ _ _ h hi, he⟩

/-- The packet of a path from the component root to the given point. -/
def path (x : X) : Packet := (p.difference (d.root_linked x)).choose

theorem reply_path (x : X) : reply (p.path x) = p.v (d.root x) + p.v x :=
  (p.difference (d.root_linked x)).choose_spec.1

theorem path_selected {R : Set X} {x : X} (hx : x ∈ d.selected R) :
    support (p.path x) ⊆ d.labels R := by
  obtain ⟨r, hr, h⟩ := mem_iUnion₂.mp hx
  intro a ha
  obtain ⟨i, hi, he⟩ := (p.difference (d.root_linked x)).choose_spec.2 a ha
  exact ⟨i, mem_iUnion₂.mpr ⟨r, hr,
    show d.Linked r (d.p i) from
      .trans _ _ _ h (.trans _ _ _ (.symm _ _ (d.root_linked x)) hi)⟩, he⟩

theorem path_root (x : X) : p.path (d.root x) = 0 := by
  apply reply_injective
  rw [reply_path, d.root_eq (d.root_linked x), ZModModule.add_self]
  exact funext fun g ↦ (map_zero (pairing g.val)).symm

theorem path_agree {x y : X} (h : d.tie x y) : p.path x = p.path y := by
  apply reply_injective
  rw [reply_path, reply_path, d.root_eq (.rel _ _ (.inl h)), p.agree x y h]

theorem path_edge (i : I) :
    p.path (d.p i) + p.path (d.q i) = Finsupp.single (d.tag i) 1 := by
  apply reply_injective
  rw [reply_add, reply_path, reply_path, d.root_eq (d.linked_edge i), add_add_add_comm,
    ZModModule.add_self, zero_add, p.edge]

end Potentials

end Network

end TopologyByExample.ConnectedCuts.Boolean
