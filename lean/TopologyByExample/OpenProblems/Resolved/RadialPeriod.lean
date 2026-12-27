/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialRigidity
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.RingTheory.Finiteness.Cardinality
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Dynamics.PeriodicPts.Defs

/-!
# Periods and fixed points

All orbits of a permutation with finite displacement have uniformly
bounded size. On the punctured direct sum every homeomorphism has a
fixed point, by testing the inverse on a family converging to a
putative nonzero displacement of infinitely many unit vectors.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.Radial

variable {I : Type} {X : Set (V I)}

public theorem axis_ne (i : I) : axis i ≠ 0 := by
  intro he
  have e := DFunLike.congr_fun he i
  rw [axis_apply, Finsupp.zero_apply] at e
  exact one_ne_zero e

private theorem periodic (f : X → X) (hi : Injective f)
    (hd : (range fun x ↦ (f x).val + x.val).Finite) :
    ∃ n : ℕ, 0 < n ∧ f^[n] = id := by
  classical
  let W := Submodule.span (ZMod 2) (range fun x ↦ (f x).val + x.val)
  have : Module.Finite (ZMod 2) W := Module.Finite.span_of_finite _ hd
  have : Finite W := Module.finite_of_finite (ZMod 2)
  let _ := Fintype.ofFinite W
  let N := Fintype.card W
  refine ⟨N.factorial, Nat.factorial_pos _, ?_⟩
  funext x
  have hf (n : ℕ) : (f^[n] x).val + x.val ∈ W := by
    induction n with
    | zero =>
      rw [iterate_zero_apply, ZModModule.add_self]
      exact W.zero_mem
    | succ n ih =>
      have h : (f (f^[n] x)).val + (f^[n] x).val ∈ W :=
        Submodule.subset_span (mem_range_self _)
      rw [iterate_succ_apply']
      have e := W.add_mem h ih
      rw [add_assoc, ← add_assoc (f^[n] x).val, ZModModule.add_self, zero_add] at e
      exact e
  let u (i : Fin (N + 1)) : W := ⟨_, hf i.val⟩
  have hp (i j : Fin (N + 1)) (hij : i < j) (e : u i = u j) : IsPeriodicPt f N.factorial x := by
    have h : IsPeriodicPt f (j.val - i.val) x := by
      have he : f^[i.val] x = f^[j.val] x := Subtype.ext
        (add_right_cancel (congrArg Subtype.val e))
      apply hi.iterate i.val
      rw [← iterate_add_apply, Nat.add_sub_of_le hij.le, ← he]
    exact h.trans_dvd (Nat.dvd_factorial (Nat.sub_pos_of_lt hij)
      ((Nat.sub_le _ _).trans (Nat.le_of_lt_succ j.isLt)))
  obtain ⟨i, j, ne, e⟩ := Fintype.exists_ne_map_eq_of_card_lt u (by simp [N])
  rcases lt_or_gt_of_ne ne with h | h
  · exact hp i j h e
  exact hp j i h e.symm

namespace Layout

variable (L : Layout I)

public theorem torsion (full : ∀ x : V I, x ≠ 0 → x ∈ X) :
    @TorsionHomeomorphismGroup X (L.topology X) := by
  let _ := L.topology X
  exact ⟨fun e ↦ periodic e e.injective (L.finite_displacements full e)⟩

public theorem fixed [Infinite I] (full : ∀ x : V I, x ≠ 0 → x ∈ X) (punctured : 0 ∉ X) :
    @HomeomorphismFixedPointProperty X (L.topology X) := by
  classical
  let _ := L.topology X
  refine ⟨fun e ↦ ?_⟩
  let d (x : X) := (e x).val + x.val
  have : Finite (range d) := (L.finite_displacements full e).to_subtype
  let a (i : I) : X := ⟨axis i, full _ (axis_ne i)⟩
  let f (i : I) : range d := ⟨_, mem_range_self (a i)⟩
  obtain ⟨v, hv⟩ := Finite.exists_infinite_fiber f
  have hA := infinite_coe_iff.mp hv
  have him (i : I) (hi : i ∈ f ⁻¹' {v}) : (e (a i)).val = v.val + axis i := by
    have he : (e (a i)).val + axis i = v.val := congrArg Subtype.val (show f i = v from hi)
    rw [← he, add_assoc, ZModModule.add_self, add_zero]
  by_cases hz : v.val = 0
  · obtain ⟨i, hi⟩ := hA.nonempty
    exact ⟨a i, Subtype.ext (by rw [him i hi, hz, zero_add])⟩
  let y : X := ⟨v.val, full v.val hz⟩
  obtain ⟨w, hw⟩ := change_exists full y
  have hy : (e.symm y).val ≠ 0 := fun h ↦ punctured (h ▸ (e.symm y).property)
  obtain ⟨j, hj⟩ := not_forall.mp (show ¬ ∀ j, (e.symm y).val j = 0 from
    fun h ↦ hy (Finsupp.ext h))
  have H := (L.finite_changes e.symm y w hw j).union (y.val.support.finite_toSet.insert j)
  obtain ⟨i, hi, hn⟩ := hA.exists_notMem_finite H
  have he : w i = e (a i) :=
    Subtype.ext ((hw i fun h ↦ hn (.inr (.inr h))).trans (him i hi).symm)
  have hji : j ≠ i := fun h ↦ hn (.inr (.inl h.symm))
  exfalso
  apply hn
  left
  change (e.symm (w i)).val j ≠ (e.symm y).val j
  rw [he, Homeomorph.symm_apply_apply]
  exact fun h ↦ hj (h.symm.trans (axis_away hji))

end Layout

end TopologyByExample.OpenProblems.Resolved.Radial
