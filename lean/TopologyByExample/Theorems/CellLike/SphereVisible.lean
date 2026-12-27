/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SphereLabels
public import TopologyByExample.Theorems.CellLike.EnumerateFace
public import TopologyByExample.Theorems.CellLike.PolyVertex

/-!
# A geometric companion to the sphere labelling

A continuous map into the geometric boundary can carry
additional positive coordinates beyond the required labels.
This permits simultaneous use of genuine barycentric maps
and their last-vertex approximations.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Sphere

variable {P Q : Type} [PartialOrder P] [PartialOrder Q] {m : ℕ}

open McCord (Realization)

theorem missing_face (f : Flags P ⟶ Sphere m) {s : Finset P}
    (hs : Flags.Face s) (he : s.Nonempty) : ∃ j, ∀ i ∈ s, label f i ≠ j := by
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Finset.card_pos.mpr he).ne'
  obtain ⟨a, _, ha⟩ := hs.enumerate hn
  obtain ⟨j, hj⟩ := valid_label f (Opposite.op ⦋n⦌) a
  refine ⟨j, ?_⟩
  intro i hi
  rw [← ha] at hi
  obtain ⟨k, rfl⟩ := Flags.mem_vertices.mp hi
  exact hj k

variable [Fintype P] [Fintype Q]

/-- The required labels are visible as positive coordinates
of a geometric boundary map. -/
structure Visible (f : Flags P ⟶ Sphere m) (A : Poly P → Geo (m + 2)) : Prop where
  cont : Continuous A
  boundary : ∀ x, Geo.Boundary (A x)
  pos : ∀ x i, 0 < x.weight i → 0 < (A x).weight (label f i)

namespace Visible

theorem canonical (f : Flags P ⟶ Sphere m) : Visible f (Realization.map (label f)) := by
  refine ⟨(Realization.map _).continuous, ?_, ?_⟩
  · intro x
    obtain ⟨j, hj⟩ := missing_face f (Poly.support_face x) (Poly.support_nonempty x)
    refine ⟨j, (Poly.on_support _).zero ?_⟩
    intro h
    obtain ⟨i, hi, he⟩ := Poly.mem_order.mp h
    exact hj i hi he
  · intro x i hi
    exact (Realization.map_weight_pos _ _ _).mpr ⟨i, hi, rfl⟩

theorem pre {f : Flags P ⟶ Sphere m} {A : Poly P → Geo (m + 2)} (h : Visible f A)
    (e : Q →o P) {a : Poly Q → Poly P} (ha : Continuous a)
    (hs : ∀ x, Poly.support (Realization.map e x) ⊆ Poly.support (a x)) :
    Visible (Flags.map e ≫ f) (A ∘ a) := by
  refine ⟨h.cont.comp ha, fun _ ↦ h.boundary _, ?_⟩
  intro x i hi
  rw [label_pre]
  exact h.pos _ _ (Poly.mem_support.mp
    (hs x (Poly.mem_order.mpr ⟨i, Poly.mem_support.mpr hi, rfl⟩)))

end Visible

end Sphere

end TopologyByExample.CellLike
