/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialBase
import Mathlib.Data.Set.Finite.Lattice

/-!
# Displacements and mixed sums

A permutation with infinitely many displacements admits an injective sequence
whose image meets each translate of the sequence only finitely often. At
step n we avoid the old mixed sums for every new pair of indices of maximum n.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Radial

variable {I : Type} {X : Set (V I)}

public theorem cancel (u v : V I) : u + (u + v) = v := by
  rw [← add_assoc, ZModModule.add_self, zero_add]

public theorem mixed (f : X → X) (hf : Function.Injective f)
    (hd : (range (fun x ↦ (f x).val + x.val)).Infinite) :
    ∃ (z : ℕ → X) (s : ℕ ↪ V I), (∀ n, s n = (f (z n)).val) ∧
      ∀ v : V I, ∀ᶠ n in atTop, ∀ m, s n + v ≠ (z m).val := by
  classical
  let d (x : X) := (f x).val + x.val
  let R (n : ℕ) (u : ∀ j, j < n → X) :=
    range fun ij : Fin n × Fin n ↦
      (f (u ij.1.val ij.1.isLt)).val + (u ij.2.val ij.2.isLt).val
  have step (n : ℕ) (u : ∀ j, j < n → X) :
      ∃ x : X, d x ∉ R n u ∧ ∀ j (hj : j < n),
        (f x).val + (u j hj).val ∉ R n u ∧
        (f (u j hj)).val + x.val ∉ R n u := by
    have hr : (R n u).Finite := finite_range _
    let P (i : Fin n) := {x : X | (f x).val + (u i.val i.isLt).val ∈ R n u}
    let Q (i : Fin n) := {x : X | (f (u i.val i.isLt)).val + x.val ∈ R n u}
    have hp (i : Fin n) : (P i).Finite :=
      hr.preimage (f := fun x ↦ (f x).val + (u i.val i.isLt).val)
        (fun _ _ _ _ e ↦ hf (Subtype.ext (add_right_cancel e)))
    have hq (i : Fin n) : (Q i).Finite :=
      hr.preimage (f := fun x : X ↦ (f (u i.val i.isLt)).val + x.val)
        (fun _ _ _ _ e ↦ Subtype.ext (add_left_cancel e))
    have h := hr.union (((finite_iUnion hp).union (finite_iUnion hq)).image d)
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hd.exists_notMem_finite h
    refine ⟨x, fun e ↦ hx (.inl e), fun j hj ↦ ⟨?_, ?_⟩⟩
    · exact fun e ↦ hx (.inr ⟨x, .inl (mem_iUnion.mpr ⟨⟨j, hj⟩, e⟩), rfl⟩)
    exact fun e ↦ hx (.inr ⟨x, .inr (mem_iUnion.mpr ⟨⟨j, hj⟩, e⟩), rfl⟩)
  choose next hs using step
  let z := wellFounded_lt.fix (C := fun _ : ℕ ↦ X) next
  have hz (n : ℕ) : z n = next n (fun j _ ↦ z j) :=
    wellFounded_lt.fix_eq (C := fun _ : ℕ ↦ X) next n
  let A (n : ℕ) := R n (fun j _ ↦ z j)
  have good (n : ℕ) : d (z n) ∉ A n ∧ ∀ j, j < n →
      (f (z n)).val + (z j).val ∉ A n ∧ (f (z j)).val + (z n).val ∉ A n := by
    rw [hz n]
    exact hs n (fun j _ ↦ z j)
  have earlier {m n : ℕ} (h : m < n) : z n ≠ z m := by
    intro he
    apply (good n).1
    exact ⟨(⟨m, h⟩, ⟨m, h⟩), congrArg d he.symm⟩
  have inj : Function.Injective z := by
    intro n m e
    exact le_antisymm (le_of_not_gt fun h ↦ earlier h e)
      (le_of_not_gt fun h ↦ earlier h e.symm)
  refine ⟨z, ⟨fun n ↦ (f (z n)).val, Subtype.val_injective.comp (hf.comp inj)⟩,
    fun _ ↦ rfl, fun v ↦ ?_⟩
  change ∀ᶠ n in atTop, ∀ m, (f (z n)).val + v ≠ (z m).val
  by_cases hv : ∃ i j, (f (z i)).val + (z j).val = v
  · obtain ⟨i, j, hv⟩ := hv
    filter_upwards [eventually_gt_atTop (max i j)] with n hn
    intro m he
    have mem (k : ℕ) (hk : max i j < k) : (f (z n)).val + (z m).val ∈ A k := by
      refine ⟨(⟨i, (le_max_left _ _).trans_lt hk⟩, ⟨j, (le_max_right _ _).trans_lt hk⟩), ?_⟩
      exact hv.trans (by rw [← he, cancel])
    rcases lt_trichotomy n m with h | rfl | h
    · exact ((good m).2 n h).2 (mem m (hn.trans h))
    · exact (good n).1 (mem n hn)
    exact ((good n).2 m h).1 (mem n hn)
  exact Eventually.of_forall fun n m he ↦ hv ⟨n, m, by rw [← he, cancel]⟩

end TopologyByExample.OpenProblems.Resolved.Radial
