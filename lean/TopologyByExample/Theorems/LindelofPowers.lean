/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProductivelyLindelof
public import TopologyByExample.Theorems.OmegaLindelofPowers
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Lindelöfness of powers

Both productive Lindelöfness and Lindelöfness of the countable
power imply Lindelöfness of every finite power. The latter condition
is exactly the ω-Lindelöf property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

/-- The countable power of the space is Lindelöf. -/
abbrev PowerfullyLindelof (X : Type*) [TopologicalSpace X] : Prop :=
  LindelofSpace (ℕ → X)

/-- The square of the space is Lindelöf. -/
abbrev LindelofSquare (X : Type*) [TopologicalSpace X] : Prop :=
  LindelofSpace (X × X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A productively Lindelöf space has Lindelöf finite powers. -/
theorem ProductivelyLindelof.omega (h : ProductivelyLindelof X) :
    CountableSubcover .omega X := by
  apply countableSubcover_omega_iff_lindelof_fin.mpr
  intro n
  induction n with
  | zero => infer_instance
  | succ n ih =>
    have : LindelofSpace (X × (Fin n → X)) := h.prod_lindelof
    refine .of_continuous_surjective (f := fun z : X × (Fin n → X) ↦ Fin.cons z.1 z.2)
      (Continuous.finCons (A := fun _ : Fin (n + 1) ↦ X) continuous_fst continuous_snd) ?_
    exact fun x ↦ ⟨(x 0, Fin.tail x), Fin.cons_self_tail x⟩

namespace PowerfullyLindelof

/-- The continuous image of a powerfully Lindelöf space is powerfully Lindelöf. -/
theorem image (h : PowerfullyLindelof X) {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    PowerfullyLindelof Y := by
  refine LindelofSpace.of_continuous_surjective (f := fun z : ℕ → X ↦ f ∘ z)
    (continuous_pi fun n ↦ hf.comp (continuous_apply n)) ?_
  intro y
  choose x hx using fun n ↦ hs (y n)
  exact ⟨x, funext hx⟩

/-- Lindelöfness of the countable power is homeomorphism invariant. -/
theorem invariant (e : X ≃ₜ Y) : PowerfullyLindelof X ↔ PowerfullyLindelof Y :=
  ⟨fun h ↦ image h e.continuous e.surjective,
    fun h ↦ image h e.symm.continuous e.symm.surjective⟩

/-- Project onto the first finitely many coordinates. -/
theorem omega (h : PowerfullyLindelof X) : CountableSubcover .omega X := by
  apply countableSubcover_omega_iff_lindelof_fin.mpr
  intro n
  rcases isEmpty_or_nonempty X with he | hn
  · infer_instance
  exact .of_continuous_surjective (f := fun z : ℕ → X ↦ z ∘ (Fin.val : Fin n → ℕ))
    (continuous_pi fun _ ↦ continuous_apply _) Fin.val_injective.surjective_comp_right

end PowerfullyLindelof

namespace LindelofSquare

/-- The square of a continuous image is a continuous image of the square. -/
theorem image (h : LindelofSquare X) {f : X → Y} (hf : Continuous f) (hs : Surjective f) :
    LindelofSquare Y :=
  LindelofSpace.of_continuous_surjective (hf.prodMap hf) (hs.prodMap hs)

/-- Lindelöfness of the square is homeomorphism invariant. -/
theorem invariant (e : X ≃ₜ Y) : LindelofSquare X ↔ LindelofSquare Y :=
  ⟨fun h ↦ image h e.continuous e.surjective,
    fun h ↦ image h e.symm.continuous e.symm.surjective⟩

/-- Two coordinates suffice to test the square. -/
theorem of_omega (h : CountableSubcover .omega X) : LindelofSquare X := by
  have := h.lindelof_pi (Fin 2)
  let e := Homeomorph.finTwoArrow (X := X)
  exact LindelofSpace.of_continuous_surjective e.continuous e.surjective

/-- The square projects onto the original space. -/
theorem lindelof (h : LindelofSquare X) : LindelofSpace X :=
  LindelofSpace.of_continuous_surjective (f := (Prod.fst : X × X → X))
    continuous_fst (fun x ↦ ⟨(x, x), rfl⟩)

end LindelofSquare

end TopologyByExample
