/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Comparison
public import TopologyByExample.Spaces.Zigzag.Lift
public import TopologyByExample.Spaces.Zigzag.Suspension
public import TopologyByExample.Spaces.Zigzag.Spine
import all TopologyByExample.Spaces.CircleTowerEuler

/-!
# Homology of the chain of doubly suspended circles

The comparison with the circle tower induces isomorphisms in homology.
Two suspensions shift the positive homology up by two degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.Zigzag

open CWComplexes

/-- Collapsing the open edges to the lower levels induces a homology isomorphism. -/
theorem comparison (R : Type) [CommRing R] (d : ℕ) :
    Nonempty (SingularHomology R (Zigzag sq) d ≃ₗ[R] SingularHomology R CircleTower.Space d) := by
  refine ⟨LinearEquiv.ofBijective (singularHomologyMap R collapse d).hom
    ⟨?_, collapse_surjective R d⟩⟩
  apply (injective_iff_map_eq_zero _).mpr
  intro x hx
  obtain ⟨n, hn⟩ := lift R d x
  obtain ⟨y, rfl⟩ := hn n le_rfl
  apply collapse_zero
  change singularHomologyMap R collapse d (singularHomologyMap R (level sq n) d y) = 0 at hx
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp] at hx
  exact hx

private theorem once : SimplyConnectedSpace (Zigzag (susp sq)) := by
  have := pathConnected
  exact simply_susp sq contractible_spine

/-- Suspending twice retains simple connectedness. -/
theorem simply : SimplyConnectedSpace Space := by
  have := once
  exact simply_susp (susp sq) contractible_spine

variable (R : Type) [CommRing R]

private theorem shifted (n : ℕ) (hn : 1 ≤ n) :
    Nonempty (SingularHomology R Space (n + 2) ≃ₗ[R] SingularHomology R CircleTower.Space n) :=
  ⟨((shift (susp sq) contractible_spine R (n + 1) (by omega)).some.trans
    (shift sq contractible_spine R n hn).some).trans (comparison R n).some⟩

private theorem vanish (n : ℕ) (hn : 1 ≤ n) (h : n ≠ 3) :
    Subsingleton (SingularHomology R Space n) := by
  have := once
  have := pathConnected
  match n with
  | 0 => omega
  | 1 => exact first (susp sq) contractible_spine R
  | 2 =>
    have := first sq contractible_spine R
    exact (shift (susp sq) contractible_spine R 1 le_rfl).some.toEquiv.subsingleton
  | k + 3 =>
    have := CircleTower.vanish R (k + 1) (by omega)
    exact (shifted R (k + 1) (by omega)).some.toEquiv.subsingleton

/-- The only positive integral homology group that can be nonzero is torsion-free. -/
theorem torsionFree : TorsionFreeHomologySpace Space := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  by_cases h : n = 0
  · subst n
    exact singularHomology_zero_torsionFree x k hk hx
  by_cases h3 : n = 3
  · subst n
    let e := (shifted ℤ 1 le_rfl).some
    apply e.map_eq_zero_iff.mp
    exact CircleTower.torsionFree.out 1 (e x) k hk (by rw [← map_nsmul, hx, map_zero])
  exact (vanish ℤ n (by omega) h3).elim _ _

/-- The third integral homology group cannot be finitely generated. -/
theorem infinite : ¬FinitelyGeneratedHomologySpace Space := by
  intro h
  apply CircleTower.infinite
  refine ⟨⟨2, CircleTower.vanish ℤ⟩, fun n ↦ ?_⟩
  by_cases h0 : n = 0
  · subst n
    have := CircleTower.pathConnected
    exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ
      (X := CircleTower.Space)).symm
  have := h.fg (n + 2)
  exact Module.Finite.equiv (shifted ℤ n (by omega)).some

/-- The rational Betti numbers in degrees zero and three are both one. -/
theorem euler : EulerCharacteristicZeroSpace Space := by
  have := simply
  let e := pathConnectedSingularHomologyZeroEquiv ℚ (X := Space)
  let f := (shifted ℚ 1 le_rfl).some.trans CircleTower.rank_one.some
  refine ⟨4, fun n hn ↦ vanish ℚ n (by omega) (by omega), fun n ↦ ?_, ?_⟩
  · by_cases h : n = 0
    · subst n
      exact Module.Finite.equiv e.symm
    by_cases h3 : n = 3
    · subst n
      exact Module.Finite.equiv f.symm
    have := vanish ℚ n (by omega) h3
    infer_instance
  · have := vanish ℚ 1 le_rfl (by decide)
    have := vanish ℚ 2 (by decide) (by decide)
    have hf : Module.finrank ℚ (SingularHomology ℚ Space 3) = 1 :=
      f.finrank_eq.trans (Module.finrank_self ℚ)
    rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_one,
      hf, e.finrank_eq, Module.finrank_self]
    norm_num [Module.finrank_zero_of_subsingleton]

end TopologyByExample.Zigzag
