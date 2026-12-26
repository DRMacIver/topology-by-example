/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteCrossDensity
public import TopologyByExample.Spaces.CrossWeakBase

/-!
# Convergence in the cross topology of cofinite spaces

Separate weak bases give a weak base for the cross topology. A dense set
meeting each column at most once can nevertheless miss a whole row even
after adjoining the limits of all its convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.CofiniteCross

open CrossTopology

variable {A B : Type} [Infinite A] [Infinite B]

/-- Testing both coordinate directions together gives a weak base. -/
theorem weaklyFirstCountable : RadialMore.Weak (Grid A B) := by
  have := weak_cofinite A
  have := weak_cofinite B
  exact weak

/-- The cross topology of two cofinite spaces is sequential. -/
theorem sequential : SequentialSpace (Grid A B) := by
  have := weaklyFirstCountable (A := A) (B := B)
  exact RadialMore.sequential

omit [Infinite A] [Infinite B] in
/-- A convergent sequence meeting each column in at most one point uses only
finitely many rows, including the row of its limit. -/
theorem row_of_limit {S : Set (Grid A B)} (hi : InjOn Space.fst S) {p : Grid A B}
    {u : ℕ → Grid A B} (hu : ∀ n, u n ∈ S) (hp : Tendsto u atTop (𝓝 p)) :
    (Space.snd '' range u).Finite ∧ p.snd ∈ Space.snd '' range u := by
  obtain ⟨a, b, ha, hb, hs⟩ := compact_iff.mp hp.isCompact_insert_range
  have ht : (S ∩ Space.fst ⁻¹' a).Finite :=
    Finite.of_finite_image (ha.subset (image_subset_iff.mpr inter_subset_right))
      (hi.mono inter_subset_left)
  have hf : (Space.snd '' range u).Finite := by
    apply ((ht.image Space.snd).union hb).subset
    rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
    rcases hs (mem_insert_of_mem _ (mem_range_self n)) with h | h
    · exact .inl ⟨_, ⟨hu n, h⟩, rfl⟩
    exact .inr h
  exact ⟨hf, hf.isClosed.mem_of_tendsto (continuous_snd.continuousAt.tendsto.comp hp)
    (Eventually.of_forall fun n ↦ ⟨_, mem_range_self n, rfl⟩)⟩

/-- The graph of a partially defined function can be dense while missing a row. -/
theorem dense_graph :
    ∃ S : Set (Grid A B), Dense S ∧ InjOn Space.fst S ∧ ∃ y, y ∉ Space.snd '' S := by
  let e := Infinite.natEmbedding (Label A)
  let f := Infinite.natEmbedding (Label B)
  let g (i j : ℕ) : Grid A B := ⟨e (Nat.pair i j), f (i + 1)⟩
  let S := ⋃ i, range (g i)
  refine ⟨S, dense_iff_inter_open.mpr ?_, ?_, f 0, ?_⟩
  · intro U ho hu
    have hi : Injective (fun i ↦ f (i + 1)) := f.injective.comp Nat.succ_injective
    obtain ⟨_, ⟨i, rfl⟩, h⟩ := ((infinite_range_of_injective hi).sdiff (empty_rows ho hu)).nonempty
    have hf := _root_.CofiniteTopology.isOpen_iff.mp ((isOpen_iff.mp ho).2 (f (i + 1)))
      (not_not.mp h)
    have hj : Injective (fun j ↦ e (Nat.pair i j)) := by
      intro j k h
      exact (Nat.pair_eq_pair.mp (e.injective h)).2
    obtain ⟨_, ⟨j, rfl⟩, h⟩ := ((infinite_range_of_injective hj).sdiff hf).nonempty
    exact ⟨g i j, not_not.mp h, mem_iUnion.mpr ⟨i, mem_range_self j⟩⟩
  · intro p hp q hq he
    obtain ⟨i, j, rfl⟩ := mem_iUnion.mp hp
    obtain ⟨k, l, rfl⟩ := mem_iUnion.mp hq
    have h : Nat.pair i j = Nat.pair k l := e.injective he
    obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp h
    rfl
  rintro ⟨p, hp, he⟩
  obtain ⟨i, _, rfl⟩ := mem_iUnion.mp hp
  exact Nat.succ_ne_zero i (f.injective he)

/-- No sequence in the dense graph can converge to a point on the missing row. -/
theorem not_frechet : ¬FrechetUrysohnSpace (Grid A B) := by
  intro h
  obtain ⟨S, hd, hi, y, hy⟩ := dense_graph (A := A) (B := B)
  obtain ⟨x⟩ : Nonempty (Label A) := inferInstance
  obtain ⟨u, hu, hp⟩ := mem_closure_iff_seq_limit.mp (hd (row y x))
  exact hy (image_mono (range_subset_iff.mpr hu) (row_of_limit hi hu hp).2)

end TopologyByExample.CofiniteCross
