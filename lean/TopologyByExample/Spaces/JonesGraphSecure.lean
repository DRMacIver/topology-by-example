/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphRelocate
public import TopologyByExample.Spaces.JonesGraphRegular

/-!
# Securing all the windows in a finite list

A cycle whose inputs are marked already witnesses a root in its
window. Otherwise relocate it while preserving all remaining inputs
and introducing no marks on any of them.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Room

variable {a : Frame} {n : ℕ} {p : Pattern a.maps n} {I : Type}

theorem secure {u : I → Coords n} {O : I → Set ℝ} (hi : ∀ i, Injective (u i))
    (hd : ∀ i j x y, u i x = u j y → i = j) (ho : ∀ i, O i ∈ 𝓝 (u i 0))
    {A : Set I} (ha : A.Finite) (r : Room a)
    (hs : ∀ i ∈ A, p.Solves r.d (u i))
    (hm : ∀ i ∈ A, (∀ x, u i x ∈ r.marks) ∨ ∀ x, u i x ∉ r.marks)
    {U : Set Draft} (hU : IsOpen U) (hr : r.d ∈ U) :
    ∃ s, r ≤ s ∧ s.d ∈ U ∧ ∀ i ∈ A, Settled p (O i) s := by
  induction A, ha using Set.Finite.induction_on generalizing r with
  | empty => exact ⟨r, le_rfl, hr, by simp⟩
  | @insert i A hiA ha ih =>
    let P := r.marks ∪ ⋃ j ∈ A, range (u j)
    have hp : P.Finite := r.finite.union (ha.biUnion fun _ _ ↦ finite_range _)
    have he : ∃ s, r ≤ s ∧ s.d ∈ U ∧ Draft.Frozen P r.d s.d ∧
        (∀ t ∈ P, t ∈ s.marks → t ∈ r.marks) ∧ Settled p (O i) s := by
      rcases hm i (mem_insert _ _) with h | h
      · exact ⟨r, le_rfl, hr, .refl _ _, fun _ _ ht ↦ ht, u i,
          hs i (mem_insert _ _), mem_of_mem_nhds (ho _), h⟩
      have hn (x) : u i x ∉ P := by
        rintro (hx | hx)
        · exact h _ hx
        obtain ⟨j, hj, y, hy⟩ := mem_iUnion₂.mp hx
        exact hiA (hd j i y x hy ▸ hj)
      exact relocate (hs i (mem_insert _ _)) (hi i) hp subset_union_left hn
        (ho i) (hU.mem_nhds hr)
    obtain ⟨s, hrs, hsU, hf, hk, hi'⟩ := he
    have hx (j) (hj : j ∈ A) (x) : u j x ∈ P :=
      Or.inr (mem_iUnion₂.mpr ⟨j, hj, mem_range_self _⟩)
    have hm' (j) (hj : j ∈ A) :
        (∀ x, u j x ∈ s.marks) ∨ ∀ x, u j x ∉ s.marks :=
      (hm j (Or.inr hj)).imp (fun h x ↦ hrs.2.1 (h x))
        (fun h x ht ↦ h x (hk _ (hx j hj x) ht))
    obtain ⟨t, hst, htU, ht⟩ :=
      ih s (fun j hj ↦ (hs j (Or.inr hj)).freeze hf (hx j hj)) hm' hsU
    refine ⟨t, hrs.trans hst, htU, fun j hj ↦ ?_⟩
    rcases hj with rfl | hj
    · exact hi'.mono hst
    exact ht j hj

end Room

end TopologyByExample.JonesGraph
