/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder

/-!
# Gaps in clopen subsets of the Stone–Čech remainder

Inside each nonempty clopen set of free ultrafilters, disjoint infinite
rows give one open set and the sets meeting each row finitely give another.
Every clopen set containing the first contains the star of some infinite
transversal, so it meets the second.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.StoneCechRemainder

/-- Every nonempty clopen subset of the remainder contains two disjoint
open sets that cannot be separated by a clopen set. -/
theorem exists_clopen_gap (A : Set StoneCechRemainder) (ha : IsClopen A) (hne : A.Nonempty) :
    ∃ U V : Set StoneCechRemainder, IsOpen U ∧ IsOpen V ∧ U ⊆ A ∧ V ⊆ A ∧
      Disjoint U V ∧ ∀ C : Set StoneCechRemainder, IsClopen C → U ⊆ C → ¬ Disjoint C V := by
  obtain ⟨B, rfl⟩ := exists_basic_eq_of_isClopen ha
  let e := ((basicSet_nonempty_iff B).mp hne).natEmbedding B
  let f (n : ℕ) := (e n).val
  have hf : Function.Injective f := fun _ _ h ↦ e.injective (Subtype.ext h)
  let R (n : ℕ) := f '' natPairColumn n
  have hr (n : ℕ) : (R n).Infinite :=
    (infinite_image_iff hf.injOn).mpr (infinite_natPairColumn n)
  have hs (n : ℕ) : R n ⊆ B := by
    rintro _ ⟨i, _, rfl⟩
    exact (e i).property
  have hd : Pairwise (fun m n ↦ Disjoint (R m) (R n)) :=
    fun _ _ h ↦ disjoint_image_of_injective hf (disjoint_natPairColumn h)
  let T := {t : Set ℕ // t ⊆ B ∧ ∀ n, (R n ∩ t).Finite}
  refine ⟨⋃ n, basicSet (R n), ⋃ t : T, basicSet t.val,
    isOpen_iUnion fun _ ↦ (isClopen_basicSet _).isOpen,
    isOpen_iUnion fun _ ↦ (isClopen_basicSet _).isOpen,
    iUnion_subset fun n _ h ↦ mem_of_superset h (hs n),
    iUnion_subset fun t _ h ↦ mem_of_superset h t.property.1, ?_, ?_⟩
  · exact disjoint_iUnion_left.mpr fun n ↦ disjoint_iUnion_right.mpr fun t ↦
      disjoint_basic_of_finite_inter (t.property.2 n)
  intro C hc hu hcv
  obtain ⟨D, rfl⟩ := exists_basic_eq_of_isClopen hc
  have pick (n : ℕ) : (R n ∩ D).Nonempty := by
    have hfin := (basic_subset_iff (R n) D).mp
      ((subset_iUnion (fun i ↦ basicSet (R i)) n).trans hu)
    exact ((hr n).inter_of_finite_sdiff hfin).nonempty
  choose x hx using pick
  have row (m n : ℕ) (h : x m ∈ R n) : m = n := by
    by_contra hne
    exact disjoint_left.mp (hd hne) (hx m).1 h
  have hinj : Function.Injective x := fun m n h ↦ row m n (h.symm ▸ (hx n).1)
  have hsub : range x ⊆ B := range_subset_iff.mpr fun n ↦ hs n (hx n).1
  have hfin (n : ℕ) : (R n ∩ range x).Finite := by
    refine (finite_singleton (x n)).subset ?_
    rintro _ ⟨h, m, rfl⟩
    exact congrArg x (row m n h)
  obtain ⟨u, hu⟩ := basic_nonempty_of_infinite (infinite_range_of_injective hinj)
  have hD : range x ⊆ D := range_subset_iff.mpr fun n ↦ (hx n).2
  exact disjoint_left.mp hcv (mem_of_superset hu hD)
    (mem_iUnion.mpr ⟨⟨range x, hsub, hfin⟩, hu⟩)

end TopologyByExample.StoneCechRemainder
