/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.MADRows
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Maximality on the union of countably many new traces

An exact combinatorial criterion for the fourth α-property on a
compactified Ψ-space. Failure has a witness extending the given
almost disjoint family by countably infinitely many disjoint sets.
The extension is maximal on the union of those sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

namespace Orthogonal

variable {A B : Set (Set ℕ)} {T : Set ℕ}

private theorem extend_rows (ha : IsAlmostDisjointFamily A) {s : ℕ → Set ℕ}
    (hi : ∀ i, (s i).Infinite) (hs : ∀ i, Avoids A (s i)) (hd : Pairwise (Disjoint on s)) :
    IsAlmostDisjointFamily (A ∪ range s) := by
  constructor
  · rintro a (h | ⟨i, rfl⟩)
    · exact ha.infinite_members a h
    exact hi i
  rintro a (h | ⟨i, rfl⟩) b (h' | ⟨j, rfl⟩) hn
  · exact ha.finite_inter h h' hn
  · rw [inter_comm]
    exact hs j _ h
  · exact hs i _ h'
  exact finite_empty.subset fun z hz ↦ (disjoint_left.mp
    (hd (fun he ↦ hn (congrArg _ he))) hz.1 hz.2).elim

/-- α₄ holds exactly when every countably infinite almost disjoint
extension has an infinite orthogonal subset on the union of the
new members. -/
theorem four_iff_extension (ha : IsAlmostDisjointFamily A) :
    @Space .four ℕ (topology A) ↔
      ∀ d : ℕ → Set ℕ, Injective d → (∀ n, d n ∉ A) →
        IsAlmostDisjointFamily (A ∪ range d) →
        ∃ Y ⊆ ⋃ n, d n, Y.Infinite ∧ Avoids (A ∪ range d) Y := by
  let := topology A
  constructor
  · intro h d hi hn hb
    exact transversal_of_four hb h subset_union_left hi
      (fun n ↦ ⟨.inr (mem_range_self n), hn n⟩) Subset.rfl fun n ↦
        (hb.infinite_members _ (.inr (mem_range_self n))).mono
          fun _ hz ↦ ⟨hz, mem_iUnion.mpr ⟨n, hz⟩⟩
  intro h
  apply space_iff_zero.mpr
  apply selects_iff_disjoint.mpr
  intro s hs hd
  have hi (i) := (hs i).2.1
  have he : Injective s := by
    intro i j hij
    obtain ⟨z, hz⟩ := (hi i).nonempty
    exact by_contra fun hn ↦ disjoint_left.mp (hd hn) hz (hij ▸ hz)
  have hm (i) := (converges_iff _ _).mp (hs i).2.2
  have hn (i) : s i ∉ A := fun hh ↦ hi i (by simpa using hm i _ hh)
  obtain ⟨Y, hy, hinf, hh⟩ := h s he hn (extend_rows ha hi hm hd)
  refine ⟨Y, (converges_iff _ _).mpr fun a h' ↦ hh _ (.inl h'), ?_⟩
  intro hf
  apply hinf
  refine (hf.biUnion (t := fun i ↦ Y ∩ s i) fun i _ ↦ hh _ (.inr (mem_range_self i))).subset ?_
  intro z hz
  obtain ⟨i, hi'⟩ := mem_iUnion.mp (hy hz)
  exact mem_iUnion₂.mpr ⟨i, ⟨z, hi', hz⟩, hz, hi'⟩

end Orthogonal

end TopologyByExample.Alpha
