/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers.Roots

/-!
# A feasible family inside the marker neighborhoods

Retain countably many root conditions with dense union at each
level. Choose extensions of all retained roots so that any coordinate
outside the union of the roots occurs at most once. The coordinates
inside that union are controlled by the simultaneous choice lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers

open TopologicalSpace
open Cardinal hiding univ


open BiconnectedGroups

variable {u : I → I → Plane}

private theorem extensions {J : Set I} (hj : J.Countable)
    {V : ℕ → Set (I → Plane)} {r : ℕ → Box} (h : ∀ n, Good u (V n) (r n)) :
    ∃ c : ℕ → Box, (∀ n, cyl Plane (c n) ⊆ V n) ∧
      (∀ n, ∀ i ∈ (c n).1, i ∈ J → Matches u (r n) (c n) i) ∧
      ∀ m n, m < n → ∀ i ∈ (c m).1, i ∈ (c n).1 → i ∈ (r n).1 := by
  let next (n : ℕ) (old : ∀ m, m < n → Box) :=
    h n (J ∪ ⋃ m : Iio n, ((old m m.property).1 : Set I))
      (hj.union (countable_iUnion fun _ ↦ Finset.countable_toSet _))
  let c : ℕ → Box := Nat.lt_wfRel.wf.fix (C := fun _ ↦ Box)
    fun n old ↦ (next n old).choose
  have he (n) : c n = (next n (fun m _ ↦ c m)).choose := by
    unfold c
    rw [WellFounded.fix_eq]
  refine ⟨c,?_,?_,?_⟩
  · intro n
    rw [he n]
    exact (next n (fun m _ ↦ c m)).choose_spec.1
  · intro n
    rw [he n]
    exact fun i hi hJ ↦ (next n (fun m _ ↦ c m)).choose_spec.2 i hi (Or.inl hJ)
  intro m n hmn i hi hi'
  rw [he n] at hi'
  exact ((next n (fun m _ ↦ c m)).choose_spec.2 i hi'
    (Or.inr (mem_iUnion.mpr ⟨⟨m,hmn⟩,hi⟩))).1

private theorem unshared (H : Space Plane) (hh : #H < 𝔠) (i : I) (c : ℕ → Box)
    (hu : ∀ m n, m < n → i ∈ (c m).1 → i ∈ (c n).1 → False) :
    ∃ x, Fresh parabola H i x ∧ ∀ n, i ∈ (c n).1 → x ∈ entry Plane (c n).2 i := by
  by_cases he : ∃ n, i ∈ (c n).1
  · obtain ⟨n,hn⟩ := he
    obtain ⟨x,hx,hf⟩ := parabola_free H hh i _ (entry_open Plane (c n).2 i)
      (entry_ne Plane _ _)
    refine ⟨x,hf,fun m hm ↦ ?_⟩
    rcases lt_trichotomy m n with h | rfl | h
    · exact (hu m n h hm hn).elim
    · exact hx
    exact (hu n m h hn hm).elim
  obtain ⟨x,-,hf⟩ := parabola_free H hh i _ isOpen_univ univ_nonempty
  exact ⟨x,hf,fun n hn ↦ (he ⟨n,hn⟩).elim⟩

theorem feasible_inside {U : ℕ → Set (I → Plane)} (ho : ∀ n, IsOpen (U n))
    (hp : ∀ n, Plenty u (U n)) :
    ∃ b : Task, Feasible b ∧ ∀ n m, cyl Plane (b n m) ⊆ U n := by
  choose r hr hd using fun n ↦ dense_roots (ho n) (hp n)
  let R (k : ℕ) := r k.unpair.1 k.unpair.2
  let J : Set I := ⋃ k, ((R k).1 : Set I)
  have hj : J.Countable := countable_iUnion fun _ ↦ Finset.countable_toSet _
  obtain ⟨c,hc,hmatch,hu⟩ := extensions hj
    (V := fun k ↦ U k.unpair.1) (r := R) (fun k ↦ hr k.unpair.1 k.unpair.2)
  refine ⟨fun n m ↦ c (Nat.pair n m),?_,fun n m ↦ ?_⟩
  · intro H hh
    obtain ⟨z,hz,hf⟩ := simultaneous u hj H hh
      (fun n ↦ isOpen_iUnion fun m ↦ cyl_open ℝ (r n m)) hd
    have h (i : I) : ∃ x, Fresh parabola H i x ∧
        ∀ k, z ∈ cyl ℝ (R k) → i ∈ (c k).1 → x ∈ entry Plane (c k).2 i := by
      by_cases hi : i ∈ J
      · refine ⟨_,hf i hi,fun k hk hik ↦ ?_⟩
        have ha := hmatch k i hik hi
        exact ha.2 _ (hk i ha.1)
      obtain ⟨x,hx,hx'⟩ := unshared H hh i c fun m n hmn hm hn ↦
        hi (mem_iUnion.mpr ⟨n,hu m n hmn i hm hn⟩)
      exact ⟨x,hx,fun k _ ↦ hx' k⟩
    choose x hx hx' using h
    refine ⟨x,hx,fun n ↦ ?_⟩
    obtain ⟨m,hm⟩ := mem_iUnion.mp (hz n)
    exact ⟨m,fun i hi ↦ hx' i (Nat.pair n m) (by simpa only [R,Nat.unpair_pair]) hi⟩
  simpa only [Nat.unpair_pair] using hc (Nat.pair n m)

end TopologyByExample.OpenProblems.Resolved.BiconnectedMarkers
