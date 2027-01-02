/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaIncidence
public import TopologyByExample.Theorems.AlphaDisjoint
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import Mathlib.Data.Finset.Powerset

/-!
# Erasing finite intersections of rows

At stage n there are only finitely many finite index sets with greatest
member n. Delete from row n all finite intersections having one of those
index sets. After these deletions the pattern of nonempty intersections
is exactly the old pattern of infinite intersections. Cofinite capture
is unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha

variable {X : Type*} {s : ℕ → Set X}

/-- The points common to all rows indexed by J. -/
def commonRows (s : ℕ → Set X) (J : Finset ℕ) : Set X :=
  {z | ∀ n ∈ J, z ∈ s n}

variable [TopologicalSpace X] {x : X}

/-- A single trimming works for every finite intersection at once. -/
theorem Rows.trim_intersections (hs : Rows x s) :
    ∃ t : ℕ → Set X, Rows x t ∧ (∀ i, t i ⊆ s i) ∧ (∀ i, (s i \ t i).Finite) ∧
      ∀ J, (commonRows t J).Nonempty ↔ (commonRows s J).Infinite := by
  let bad (n : ℕ) := {J : Finset ℕ | J ⊆ Finset.range (n + 1) ∧ (commonRows s J).Finite}
  let F (n) := ⋃ J ∈ bad n, commonRows s J
  have hf (n) : (F n).Finite := by
    have h : (bad n).Finite :=
      ((Finset.range (n + 1)).powerset.finite_toSet).subset
        fun J hJ ↦ Finset.mem_powerset.mpr hJ.1
    exact h.biUnion fun _ hJ ↦ hJ.2
  let t (n) := s n \ F n
  refine ⟨t, fun i ↦ ⟨(hs i).1.mono sdiff_subset, (hs i).2.1.sdiff (hf i),
    (hs i).2.2.subset sdiff_subset⟩, fun _ ↦ sdiff_subset, fun i ↦ (hf i).subset
      (fun _ h ↦ by_contra fun hn ↦ h.2 ⟨h.1, hn⟩), fun J ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨z, hz⟩ hj
    rcases J.eq_empty_or_nonempty with rfl | h
    · exact (hs 0).2.1 (hj.subset fun _ _ i hi ↦ (Finset.notMem_empty i hi).elim)
    obtain ⟨n, hn, hm⟩ := J.exists_max_image id h
    have hb : J ∈ bad n := ⟨fun i hi ↦ Finset.mem_range.mpr (Nat.lt_succ_of_le
      (hm i hi)), hj⟩
    exact (hz n hn).2 (mem_iUnion₂.mpr ⟨J, hb, fun i hi ↦ (hz i hi).1⟩)
  intro hi
  obtain ⟨z, hz, hn⟩ := hi.exists_notMem_finite (J.finite_toSet.biUnion fun i _ ↦ hf i)
  exact ⟨z, fun i h ↦ ⟨hz i h, fun he ↦ hn (mem_iUnion₂.mpr ⟨i, h, he⟩)⟩⟩

/-- Any family of allowed intersection patterns can be tested using
infinite intersections in place of nonempty ones. -/
theorem HalfFor.infinite_intersections {P : (Finset ℕ → Prop) → Prop}
    (h : HalfFor x (fun s ↦ P fun J ↦ (commonRows s J).Nonempty)) :
    HalfFor x (fun s ↦ P fun J ↦ (commonRows s J).Infinite) := by
  intro s hs hp
  obtain ⟨t, ht, -, hf, he⟩ := hs.trim_intersections
  have he' : (fun J ↦ (commonRows t J).Nonempty) =
      (fun J ↦ (commonRows s J).Infinite) := funext fun J ↦ propext (he J)
  obtain ⟨A, ha, hi⟩ := h t ht (Eq.mpr (congr_arg P he') hp)
  refine ⟨A, ha, hi.mono fun n hn ↦ ((hf n).union hn).subset ?_⟩
  intro z hz
  exact or_iff_not_imp_left.mpr fun h ↦ ⟨by_contra fun h' ↦ h ⟨hz.1, h'⟩, hz.2⟩

/-- α₁.₅ is unchanged if distinct rows may meet in a finite set. -/
theorem half_iff_pairwise_finite :
    Selects .half x ↔ HalfFor x (fun s ↦ Pairwise fun i j ↦ (s i ∩ s j).Finite) := by
  let P (R : Finset ℕ → Prop) := Pairwise fun i j : ℕ ↦ ¬ R {i, j}
  have he (s : ℕ → Set X) (i j : ℕ) : commonRows s {i, j} = s i ∩ s j := by
    ext z
    simp only [commonRows, mem_ofPred_eq, Finset.forall_mem_insert,
      Finset.mem_singleton, forall_eq, mem_inter_iff]
  rw [selects_iff_disjoint]
  constructor
  · intro h
    have hp : HalfFor x (fun s ↦ P fun J ↦ (commonRows s J).Nonempty) := by
      intro s hs ht
      exact h s hs fun i j hne ↦ disjoint_left.mpr fun z hi hj ↦
        ht hne ⟨z, (he s i j).symm.subset ⟨hi, hj⟩⟩
    intro s hs ht
    apply hp.infinite_intersections s hs
    intro i j hne
    exact not_infinite.mpr ((ht hne).subset (he s i j).subset)
  intro h s hs hd
  exact h _ hs fun _ _ hn ↦ finite_empty.subset (disjoint_iff_inter_eq_empty.mp (hd hn)).subset

end TopologyByExample.Alpha
