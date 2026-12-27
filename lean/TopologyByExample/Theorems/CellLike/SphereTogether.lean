/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SphereLabels

/-!
# Comparing two vertex labellings

Two labellings can be compared on each flag when together
they omit some vertex on that flag. Pointwise maxima then
provide a common upper labelling without introducing any
additional labels.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Sphere

variable {P Q : Type} [PartialOrder P] [PartialOrder Q] {m : ℕ}

variable {a b : P →o Fin (m + 2)}

/-- Read a simplex missing a label as a simplex of the boundary. -/
def missing {k : SimplexCategoryᵒᵖ} (x : Vtx k →o Fin (m + 2)) (h : ∃ j, ∀ i, x i ≠ j) :
    (Sphere m).obj k := by
  refine ⟨SSet.stdSimplex.objMk x,
    (SSet.mem_boundary_iff_notMem_range (n := m + 1) (d := k.unop.len) _).mpr ?_⟩
  obtain ⟨j, hj⟩ := h
  exact ⟨j, fun ⟨i, hi⟩ ↦ hj i hi⟩

/-- The simplicial map determined by a valid labelling. -/
def Valid.build (h : Valid a) : Flags P ⟶ Sphere m where
  app k := ↾fun x ↦ missing (k := k) (a.comp x) (h k x)
  naturality _ _ _ := rfl

theorem label_build (h : Valid a) : label h.build = a :=
  OrderHom.ext _ _ (funext fun _ ↦ rfl)

theorem build_label (f : Flags P ⟶ Sphere m) : (valid_label f).build = f :=
  ext (label_build (valid_label f))

/-- On every flag there is one ordinal missing from both lists. -/
def Together (a b : P →o Fin (m + 2)) : Prop :=
  ∀ (k : SimplexCategoryᵒᵖ) (x : Vtx k →o P), ∃ j, ∀ i, a (x i) ≠ j ∧ b (x i) ≠ j

namespace Together

theorem swap (h : Together a b) : Together b a := by
  intro k x
  obtain ⟨j, hj⟩ := h k x
  exact ⟨j, fun i ↦ (hj i).symm⟩

theorem left (h : Together a b) : Valid a := by
  intro k x
  obtain ⟨j, hj⟩ := h k x
  exact ⟨j, fun i ↦ (hj i).1⟩

theorem right (h : Together a b) : Valid b := h.swap.left

theorem sup_left (h : Together a b) : Together a (a ⊔ b) := by
  intro k x
  obtain ⟨j, hj⟩ := h k x
  refine ⟨j, fun i ↦ ⟨(hj i).1, ?_⟩⟩
  change max (a (x i)) (b (x i)) ≠ j
  rcases max_choice (a (x i)) (b (x i)) with e | e
  · rw [e]
    exact (hj i).1
  · rw [e]
    exact (hj i).2

theorem sup_right (h : Together a b) : Together b (a ⊔ b) := by
  rw [sup_comm]
  exact h.swap.sup_left

end Together

end Sphere

end TopologyByExample.CellLike
