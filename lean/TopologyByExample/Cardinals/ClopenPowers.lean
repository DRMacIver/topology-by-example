/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CompactOpenCylinders
public import TopologyByExample.Cardinals.ClopenRectangles
import Mathlib.Tactic.TypeStar

/-!
# Clopen counts in compact powers

A compact power has clopen count at most the maximum of the number
of coordinates and the clopen count of the factor. This is sharp for
disconnected factors and nonempty index sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set TopologicalSpace Function

namespace TopologyByExample.Cardinals

universe u

variable (X : Type u) [TopologicalSpace X]

private theorem clopenCount_fin_le [CompactSpace X] (n : ℕ) :
    clopenCount (Fin n → X) ≤ clopenCount X := by
  induction n with
  | zero =>
    have h : CountablyManyClopenSets (Fin 0 → X) := by
      unfold CountablyManyClopenSets
      infer_instance
    exact (clopenCount_eq_aleph0_iff.mpr h).trans_le (aleph0_le_clopenCount X)
  | succ n ih =>
    refine le_trans (b := clopenCount (X × (Fin n → X))) ?_
      ((clopenCount_prod_le_of_sections fun _ hf ↦ hf.range_finite).trans (max_le le_rfl ih))
    exact clopenCount_le_of_surjective (f := fun z : X × (Fin n → X) ↦ Fin.cons z.1 z.2)
      (Continuous.finCons (A := fun _ : Fin (n + 1) ↦ X) continuous_fst continuous_snd)
      fun x ↦ ⟨(x 0, Fin.tail x), Fin.cons_self_tail x⟩

/-- Finite powers of compact spaces do not increase clopen count. -/
theorem clopenCount_finite_power_le [CompactSpace X] (I : Type) [Finite I] :
    clopenCount (I → X) ≤ clopenCount X := by
  let := Fintype.ofFinite I
  let e := Homeomorph.piCongrLeft (Y := fun _ ↦ X) (Fintype.equivFin I)
  exact (clopenCount_homeomorph e).trans_le (clopenCount_fin_le X _)

/-- Count the finite supports and the clopen sets on each support. -/
theorem clopenCount_power_le [CompactSpace X] (I : Type) :
    clopenCount (I → X) ≤ max (lift.{u} #I) (clopenCount X) := by
  let C (s : Finset I) := preimage (fun x : I → X ↦ fun i : s ↦ x i.val) ''
    {V : Set (s → X) | IsClopen V}
  have hs : {W : Set (I → X) | IsClopen W} ⊆ ⋃ s, C s := by
    intro W hw
    change IsClopen W at hw
    obtain ⟨s, V, hv, he⟩ := clopen_of_finite_support hw.isClosed.isCompact hw
    exact mem_iUnion.mpr ⟨s, V, hv, he⟩
  have hk := (aleph0_le_clopenCount X).trans (le_max_right (lift.{u} #I) _)
  refine max_le hk ((mk_le_mk_of_subset hs).trans ?_)
  have h := mk_iUnion_le_lift C
  simp only [lift_id'] at h
  refine h.trans ((mul_le_mul' ?_ (ciSup_le' fun s ↦ ?_)).trans_eq (mul_eq_self hk))
  · rcases finite_or_infinite I with hf | hi
    · exact (lift_le.mpr mk_le_aleph0).trans (by rw [lift_aleph0]; exact hk)
    · rw [mk_finset_of_infinite]
      exact le_max_left _ _
  exact mk_image_le.trans (((le_max_right _ _).trans
    (clopenCount_finite_power_le X s)).trans (le_max_right _ _))

/-- Evaluation preserves every clopen subset of the factor. -/
theorem clopenCount_le_power (I : Type) [Nonempty I] :
    clopenCount X ≤ clopenCount (I → X) :=
  clopenCount_le_of_surjective (continuous_apply (A := fun _ : I ↦ X) (Classical.arbitrary I))
    fun x ↦ ⟨fun _ ↦ x, rfl⟩

/-- A nontrivial clopen set gives distinct cylinders on distinct coordinates. -/
theorem lift_mk_le_clopenCount_power (I : Type) (h : ¬ PreconnectedSpace X) :
    lift.{u} #I ≤ clopenCount (I → X) := by
  classical
  rw [preconnectedSpace_iff_clopen] at h
  push Not at h
  obtain ⟨U, hu, hn, ht⟩ := h
  obtain ⟨a, ha⟩ := hn
  obtain ⟨b, hb⟩ := not_forall.mp (mt eq_univ_of_forall ht)
  let f (i : ULift.{u} I) : {W : Set (I → X) | IsClopen W} :=
    ⟨_, hu.preimage (continuous_apply i.down)⟩
  rw [← mk_uLift]
  refine (mk_le_of_injective (f := f) ?_).trans (le_max_right _ _)
  rintro ⟨i⟩ ⟨j⟩ e
  by_contra! hij
  have hji : j ≠ i := fun h ↦ hij (by rw [h])
  let x (k : I) := if k = i then a else b
  have hm : x i ∈ U ↔ x j ∈ U := Set.ext_iff.mp (congrArg Subtype.val e) x
  simp [x, ha, hb, hji] at hm

/-- Exact clopen count of a nontrivial power of a compact disconnected space. -/
theorem clopenCount_power [CompactSpace X] (I : Type) [Nonempty I]
    (h : ¬ PreconnectedSpace X) :
    clopenCount (I → X) = max (lift.{u} #I) (clopenCount X) :=
  le_antisymm (clopenCount_power_le X I)
    (max_le (lift_mk_le_clopenCount_power X I h) (clopenCount_le_power X I))

/-- The countable power of a compact space has the same clopen count. -/
theorem clopenCount_countablePower [CompactSpace X] : clopenCount (ℕ → X) = clopenCount X := by
  apply le_antisymm _ (clopenCount_le_power X ℕ)
  simpa only [mk_nat, lift_aleph0, max_eq_right (aleph0_le_clopenCount X)]
    using clopenCount_power_le X ℕ

/-- Countable clopen algebras are preserved by countable powers of compact spaces. -/
theorem countable_clopens_power [CompactSpace X] [h : CountablyManyClopenSets X] :
    CountablyManyClopenSets (ℕ → X) :=
  clopenCount_eq_aleph0_iff.mp
    ((clopenCount_countablePower X).trans (clopenCount_eq_aleph0_iff.mpr h))

end TopologyByExample.Cardinals


namespace TopologyByExample

/-- A nonempty coordinate set suffices to transfer countability of clopens
from a power to the factor. -/
theorem CountablyManyClopenSets.of_power {X I : Type*} [TopologicalSpace X]
    [Nonempty I] [CountablyManyClopenSets (I → X)] : CountablyManyClopenSets X :=
  image (continuous_apply (A := fun _ : I ↦ X) (Classical.arbitrary I)) fun x ↦ ⟨fun _ ↦ x, rfl⟩

end TopologyByExample
