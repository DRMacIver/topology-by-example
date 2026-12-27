/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Algebra.Group.Basic

/-!
# Orbit closures of free ultrafilters

We let a group act on its remainder by right translations. A free
ultrafilter lies in the closure of an orbit if and only if each member
belongs to some translate of the generator. This criterion gives both
invariance and transfer of eventual bounds.

The group operation is written additively. We do not assume commutativity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ShiftIdeals

/-- The free ultrafilters on a discrete space. -/
abbrev Free (G : Type*) := {p : Ultrafilter G // ∀ x : G, p ≠ pure x}

variable {G : Type*} [AddGroup G] {p q : Free G}

/-- Translation of a free ultrafilter by a group element. -/
def shift (p : Free G) (z : G) : Free G :=
  ⟨p.val.map (· + z), fun x h ↦ by
    apply p.property (x + -z)
    simpa [Ultrafilter.map_map, Function.comp_def] using
      congrArg (Ultrafilter.map (· + -z)) h⟩

/-- The orbit closure in the remainder, with the relative topology. -/
def orbit (p : Free G) : Set (Free G) :=
  closure {w : Free G | ∃ z : G, w.val = p.val.map (· + z)}

theorem shift_mem (p : Free G) (z : G) : shift p z ∈ orbit p :=
  subset_closure ⟨z, rfl⟩

theorem self_mem (p : Free G) : p ∈ orbit p :=
  subset_closure ⟨0, by simp⟩

theorem mem_iff : p ∈ orbit q ↔ ∀ A ∈ p.val, ∃ z : G, A ∈ (shift q z).val := by
  constructor
  · intro hp A ha
    obtain ⟨w, hw, z, hz⟩ := mem_closure_iff.mp hp _
      ((ultrafilter_isOpen_basic A).preimage continuous_subtypeVal) ha
    exact ⟨z, show A ∈ q.val.map (· + z) from hz ▸ (show A ∈ w.val from hw)⟩
  · intro h
    apply mem_closure_iff.mpr
    intro V hv hp
    obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp hv
    obtain ⟨_, ⟨A, rfl⟩, ha, hs⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp
      (hu.mem_nhds (show p.val ∈ U from hp))
    obtain ⟨z, hz⟩ := h A ha
    exact ⟨shift q z, hs hz, z, rfl⟩

theorem orbit_subset (hp : p ∈ orbit q) : orbit p ⊆ orbit q := by
  apply closure_minimal _ isClosed_closure
  rintro w ⟨z, hz⟩
  apply mem_iff.mpr
  intro A ha
  rw [hz, Ultrafilter.mem_map] at ha
  obtain ⟨y, hy⟩ := mem_iff.mp hp _ ha
  exact ⟨y + z, by simpa [shift, preimage_preimage, Function.comp_def, add_assoc] using hy⟩

/-- A test holding along every translate passes to the orbit closure. -/
theorem transfer (hp : p ∈ orbit q) {P : G → Prop}
    (h : ∀ z, ∀ᶠ t in q.val, P (t + z)) : ∀ᶠ t in p.val, P t := by
  by_contra hn
  obtain ⟨z, hz⟩ := mem_iff.mp hp {t | ¬P t} (Ultrafilter.eventually_not.mpr hn)
  exact Ultrafilter.eventually_not.mp (show ∀ᶠ t in q.val, ¬P (t + z) from hz) (h z)

/-- Strict containment has a clopen witness missing every shift of the smaller orbit. -/
theorem separator (hp : orbit p ⊂ orbit q) :
    ∃ A ∈ q.val, ∀ z, A ∉ (shift p z).val := by
  have hn : q ∉ orbit p := fun h ↦ hp.2 (orbit_subset h)
  rw [mem_iff] at hn
  push Not at hn
  exact hn

omit [AddGroup G] in
theorem free_cofinite (p : Free G) : p.val.toFilter ≤ cofinite :=
  (p.val.le_cofinite_or_eq_pure).resolve_right (fun ⟨x, h⟩ ↦ p.property x h)

end TopologyByExample.ShiftIdeals
