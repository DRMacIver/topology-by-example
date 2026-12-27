/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.RestrictedNorm
public import TopologyByExample.Theorems.ConnectedCuts.Unions
public import Mathlib.Topology.Clopen

/-!
# Isolating one port of a finite coset

If clopen sets distinguish the labelled points, then a clopen neighborhood
of any one of them can be shrunk to exclude every other labelled point
in a prescribed finite coset. Its trace fails the corresponding norm test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

variable {X : Type*} [TopologicalSpace X] {p : Coordinate → X}

/-- Clopens distinguish each pair of distinct labels. -/
def Separates (p : Coordinate → X) : Prop :=
  ∀ ⦃a b⦄, a ≠ b → ∃ U : Set X, IsClopen U ∧ p a ∈ U ∧ p b ∉ U

theorem Separates.isolate (hp : Separates p) {a : Coordinate} {s : Set Coordinate}
    (hs : s.Finite) (ha : a ∉ s) :
    ∃ U : Set X, IsClopen U ∧ p a ∈ U ∧ ∀ b ∈ s, p b ∉ U := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨univ, isClopen_univ, mem_univ _, fun _ h ↦ False.elim h⟩
  | @insert b s _ _ ih =>
    obtain ⟨U, hu, hua, hub⟩ := hp (show a ≠ b from fun h ↦ ha (.inl h))
    obtain ⟨T, ht, hta, hts⟩ := ih (fun h ↦ ha (.inr h))
    refine ⟨U ∩ T, hu.inter ht, ⟨hua, hta⟩, ?_⟩
    rintro x (rfl | hx) h
    · exact hub h.1
    · exact hts x hx h.2

theorem Separates.exists_piece (hp : Separates p) (a : Coordinate)
    {C : Set X} (hc : IsClopen C) (hx : p a ∈ C) (W : Window) :
    ∃ U : Set X, IsClopen U ∧ U ⊆ C ∧
      (a.val ∉ W.val → W.record (mark (p ⁻¹' U)) a.val = 1) := by
  let r : Coordinate → V := fun b ↦ b.val + a.val
  have hi : Injective r := fun _ _ h ↦ Subtype.ext (add_right_cancel h)
  let D := (r ⁻¹' (W.val : Set V)) \ {a}
  have hd : D.Finite := (W.property.preimage hi.injOn).sdiff
  obtain ⟨U, hu, ha, he⟩ := hp.isolate hd (fun h ↦ h.2 rfl : a ∉ D)
  refine ⟨U ∩ C, hu.inter hc, inter_subset_right, fun hn ↦ ?_⟩
  rw [Window.record_apply, ite_eq_right hn, Window.norm_apply,
    Finset.sum_eq_single_of_mem 0 (W.property.mem_toFinset.mpr W.val.zero_mem)]
  · rw [add_zero, fill_of_ne _ _ a.property, mark_apply]
    exact ite_eq_left (show p a ∈ U ∩ C from ⟨ha, hx⟩)
  · intro w hw hz
    have hw' := W.property.mem_toFinset.mp hw
    have hne := Window.add_ne_zero hn hw'
    rw [fill_of_ne _ _ hne, mark_apply]
    apply ite_eq_right
    intro h
    refine he ⟨a.val + w, hne⟩ ⟨?_, ?_⟩ h.1
    · change a.val + w + a.val ∈ W.val
      rw [add_right_comm, ZModModule.add_self, zero_add]
      exact hw'
    · intro he'
      exact hz (add_eq_left.mp (congrArg Subtype.val (show _ = a from he')))

end TopologyByExample.ConnectedCuts.Boolean
