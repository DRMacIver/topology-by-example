/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.Topology.Instances.AddCircle.Real
public import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.RingTheory.Coprime.Lemmas
import Mathlib.Data.Fintype.BigOperators

/-!
# Products with one exceptional axis

The hypotheses for the finite product construction in Section 3 of
*A Bohr recurrent set of integers with a finitely colorable distance graph*,
Hexagon 2612.01885v1 (Ryan Alweiss, submitting contributor).

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

/-- A product of finite cyclic groups with pairwise coprime orders is cyclic. -/
public theorem cyclic_pi {I : Type} [Finite I] (V : I → Type)
    [∀ i, AddCommGroup (V i)] [∀ i, Fintype (V i)] [∀ i, IsAddCyclic (V i)]
    (hp : Pairwise fun i j ↦ Nat.Coprime (Fintype.card (V i)) (Fintype.card (V j))) :
    IsAddCyclic ((i : I) → V i) := by
  classical
  let _ := Fintype.ofFinite I
  choose g hg using fun i ↦ IsAddCyclic.exists_generator (α := V i)
  apply isAddCyclic_of_addOrderOf_eq_card g
  refine Nat.dvd_antisymm (addOrderOf_dvd_natCard g) ?_
  rw [Nat.card_eq_fintype_card, Fintype.card_pi]
  apply Fintype.prod_dvd_of_isRelPrime (fun _ _ hij ↦ Nat.coprime_iff_isRelPrime.mp (hp hij))
  intro i
  rw [← Nat.card_eq_fintype_card, ← addOrderOf_eq_card_of_forall_mem_zmultiples (hg i)]
  exact addOrderOf_dvd_iff_nsmul_eq_zero.mpr (congrFun (addOrderOf_nsmul_eq_zero g) i)

/-- Each axis has recurrent steps. The auxiliary colour need only separate
edges whose common level is different from the axis of the step. -/
@[expose] public def AxisTests (n d : ℕ) (δ : ℝ) : Prop :=
  ∃ (V : Fin n → Type) (_ : ∀ i, AddCommGroup (V i)) (_ : ∀ i, Fintype (V i))
    (_ : ∀ i, IsAddCyclic (V i)) (B : ∀ i, Set (V i))
    (t : ((i : Fin n) → V i) → Fin n) (h : ((i : Fin n) → V i) → Fin 32),
    (∀ i, Odd (Fintype.card (V i))) ∧
    (Pairwise fun i j ↦ Nat.Coprime (Fintype.card (V i)) (Fintype.card (V j))) ∧
    (∀ i, ∀ χ : Fin d → V i →+ UnitAddCircle, ∃ s ∈ B i, ∀ l, ‖χ l s‖ < δ) ∧
    ∀ i, ∀ s ∈ B i, ∀ v : (j : Fin n) → V j,
      let w := v + Pi.single i s
      (t v).val ≤ (t w).val + 1 ∧ (t w).val ≤ (t v).val + 1 ∧
      (t v = t w → t v ≠ i → h v ≠ h w)

end TopologyByExample.OpenProblems.Solutions.Bohr
