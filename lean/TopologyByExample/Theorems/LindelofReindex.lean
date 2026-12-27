/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofProper
public import TopologyByExample.Theorems.AlsterConsequences

/-!
# Reindexing powers and mixed products

Countable pairing gives the idempotence of countable powers.
Powers of products and products of powers give the mixed product
theorems for finite powers and for squares.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace PowerfullyLindelof

/-- Taking the countable power preserves and reflects powerful Lindelöfness. -/
theorem power_iff : PowerfullyLindelof (ℕ → X) ↔ PowerfullyLindelof X := by
  refine ⟨fun h ↦ image h (continuous_apply 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩), fun h ↦ ?_⟩
  refine LindelofSpace.of_continuous_surjective
    (f := fun z : ℕ → X ↦ fun i j ↦ z (Nat.pairEquiv (i, j)))
    (continuous_pi fun _ ↦ continuous_pi fun _ ↦ continuous_apply _) ?_
  intro g
  refine ⟨fun n ↦ g (Nat.pairEquiv.symm n).1 (Nat.pairEquiv.symm n).2, ?_⟩
  funext i j
  simp

/-- The square of the countable power is Lindelöf exactly when that power is. -/
theorem power_square_iff : LindelofSquare (ℕ → X) ↔ PowerfullyLindelof X :=
  ⟨LindelofSquare.lindelof, fun h ↦ LindelofSquare.of_omega (omega (power_iff.mpr h))⟩

/-- A compact factor preserves powerful Lindelöfness. -/
theorem prod_compact (h : PowerfullyLindelof X) [CompactSpace Y] :
    PowerfullyLindelof (X × Y) :=
  preimage h isProperMap_fst_of_compactSpace

/-- With nonempty factors, the product and the sum agree on powerful Lindelöfness. -/
theorem prod_iff_sum [Nonempty X] [Nonempty Y] :
    PowerfullyLindelof (X × Y) ↔ PowerfullyLindelof (X ⊕ Y) := by
  let x₀ := Classical.arbitrary X
  let y₀ := Classical.arbitrary Y
  constructor
  · intro h
    let f : (X × Y) × Bool → X ⊕ Y :=
      fun z ↦ if z.2 then .inr z.1.2 else .inl z.1.1
    refine image (prod_compact (Y := Bool) h) (f := f) ?_ ?_
    · refine continuous_if (fun _ h ↦ ?_)
        (continuous_inr.comp (continuous_snd.comp continuous_fst)).continuousOn
        (continuous_inl.comp (continuous_fst.comp continuous_fst)).continuousOn
      have hc : IsClopen {z : (X × Y) × Bool | z.2 = true} :=
        (isClopen_discrete {true}).preimage continuous_snd
      rw [hc.frontier_eq] at h
      exact False.elim h
    rintro (x | y)
    · exact ⟨((x, y₀), false), rfl⟩
    exact ⟨((x₀, y), true), rfl⟩
  intro h
  let l : X ⊕ Y → X := Sum.elim id (fun _ ↦ x₀)
  let r : X ⊕ Y → Y := Sum.elim (fun _ ↦ y₀) id
  refine image (power_iff.mpr h) (f := fun z ↦ (l (z 0), r (z 1))) ?_ ?_
  · exact ((continuous_id.sumElim continuous_const).comp (continuous_apply 0)).prodMk
      ((continuous_const.sumElim continuous_id).comp (continuous_apply 1))
  exact fun z ↦ ⟨fun n ↦ if n = 0 then .inl z.1 else .inr z.2, rfl⟩

end PowerfullyLindelof

namespace ProductivelyLindelof

/-- All finite powers are productively Lindelöf. -/
theorem fin (h : ProductivelyLindelof X) (n : ℕ) : ProductivelyLindelof (Fin n → X) := by
  induction n with
  | zero => exact Alster.of_compact.productive
  | succ n ih =>
    refine (h.prod ih).image (f := fun z : X × (Fin n → X) ↦ Fin.cons z.1 z.2)
      (Continuous.finCons (A := fun _ : Fin (n + 1) ↦ X) continuous_fst continuous_snd) ?_
    exact fun x ↦ ⟨(x 0, Fin.tail x), Fin.cons_self_tail x⟩

/-- Multiplication by a productively Lindelöf factor preserves ω-Lindelöfness. -/
theorem prod_omega (h : ProductivelyLindelof X) (k : CountableSubcover .omega Y) :
    CountableSubcover .omega (X × Y) := by
  apply countableSubcover_omega_iff_lindelof_fin.mpr
  intro n
  have := k.lindelof_pi (Fin n)
  have : LindelofSpace ((Fin n → X) × (Fin n → Y)) := (h.fin n).prod_lindelof
  exact LindelofSpace.of_continuous_surjective
    (f := fun p : (Fin n → X) × (Fin n → Y) ↦ fun i ↦ (p.1 i, p.2 i))
    (continuous_pi fun i ↦ ((continuous_apply i).comp continuous_fst).prodMk
      ((continuous_apply i).comp continuous_snd))
    fun g ↦ ⟨(fun i ↦ (g i).1, fun i ↦ (g i).2), rfl⟩

/-- A productively Lindelöf factor preserves the Lindelöf square property. -/
theorem prod_square (h : ProductivelyLindelof X) (k : LindelofSquare Y) :
    LindelofSquare (X × Y) := by
  have : LindelofSpace ((X × X) × (Y × Y)) := (h.prod h).prod_lindelof
  refine LindelofSpace.of_continuous_surjective
    (f := fun z : (X × X) × (Y × Y) ↦ ((z.1.1, z.2.1), (z.1.2, z.2.2))) ?_ ?_
  · exact ((continuous_fst.comp continuous_fst).prodMk
      (continuous_fst.comp continuous_snd)).prodMk
      ((continuous_snd.comp continuous_fst).prodMk (continuous_snd.comp continuous_snd))
  exact fun z ↦ ⟨((z.1.1, z.2.1), (z.1.2, z.2.2)), rfl⟩

end ProductivelyLindelof

end TopologyByExample
