/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinApproximation

/-!
# Building a perfect set through prescribed open neighborhoods

Across an increasing sequence of closed sets, require each point
to be an accumulation point at the next stage. Intersecting each
level with finitely many previous neighborhoods keeps this property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CDHBernstein

variable {V : Type} [TopologicalSpace V]

/-- A sequence of nonempty closed sets with accumulation at the next level. -/
theorem series [T3Space V] [SecondCountableTopology V] {Y : Set V}
    (hy : Dense Y) (hx : Dense Yᶜ) (hn : Y.Nonempty) :
    ∃ F : ℕ → Set V, Monotone F ∧ (∀ n, IsClosed (F n)) ∧ (∀ n, F n ⊆ Y) ∧
      (F 0).Nonempty ∧ ∀ n x, x ∈ F n → AccPt x (𝓟 (F (n + 1))) := by
  let A := {s : Set V // IsClosed s ∧ s ⊆ Y ∧ s.Nonempty}
  have step (s : A) : ∃ t : A, s.val ⊆ t.val ∧ ∀ x ∈ s.val, AccPt x (𝓟 t.val) := by
    obtain ⟨q, hq, ha⟩ := approximate hy hx s.property.1 s.property.2.1 s.property.2.2
    refine ⟨⟨s.val ∪ closure (range q), s.property.1.union isClosed_closure,
      union_subset s.property.2.1 hq, s.property.2.2.mono subset_union_left⟩,
      subset_union_left, fun x hx ↦ ?_⟩
    exact (ha x hx).mono (principal_mono.mpr (subset_closure.trans subset_union_right))
  choose nextSet he using step
  obtain ⟨x, hx⟩ := hn
  let a : A := ⟨{x}, isClosed_singleton, singleton_subset_iff.mpr hx, singleton_nonempty _⟩
  let s (n : ℕ) := nextSet^[n] a
  have hs (n : ℕ) : s (n + 1) = nextSet (s n) := iterate_succ_apply' _ _ _
  refine ⟨fun n ↦ (s n).val, monotone_nat_of_le_succ ?_, fun n ↦ (s n).property.1,
    fun n ↦ (s n).property.2.1, (s 0).property.2.2, ?_⟩
  · intro n
    rw [hs]
    exact (he _).1
  intro n
  change ∀ y ∈ (s n).val, AccPt y (𝓟 (s (n + 1)).val)
  rw [hs]
  exact (he _).2

/-- Given any open neighborhood of each level, there is a nonempty
perfect set contained in all their closures. -/
theorem through {F W : ℕ → Set V} (hf : Monotone F) (hn : (F 0).Nonempty)
    (ha : ∀ n x, x ∈ F n → AccPt x (𝓟 (F (n + 1))))
    (ho : ∀ n, IsOpen (W n)) (hs : ∀ n, F n ⊆ W n) :
    ∃ K : Set V, Perfect K ∧ K.Nonempty ∧ ∀ n, K ⊆ closure (W n) := by
  let A := ⋃ n, (⋂ i ∈ Iio n, W i) ∩ F n
  have hA (i : ℕ) : A ⊆ W i := by
    intro x hx
    obtain ⟨n, he, hf'⟩ := mem_iUnion.mp hx
    rcases lt_or_ge i n with h | h
    · exact mem_iInter₂.mp he i h
    exact hs i (hf h hf')
  have hp : Preperfect A := by
    intro x hx
    obtain ⟨n, _, h⟩ := mem_iUnion.mp hx
    have hw : (⋂ i ∈ Iio (n + 1), W i) ∈ 𝓝 x :=
      ((finite_Iio _).isOpen_biInter fun i _ ↦ ho i).mem_nhds
        (mem_iInter₂.mpr fun i _ ↦ hA i hx)
    exact ((ha n x h).nhds_inter hw).mono
      (principal_mono.mpr (subset_iUnion (fun m ↦ (⋂ i ∈ Iio m, W i) ∩ F m) (n + 1)))
  obtain ⟨x, hx⟩ := hn
  have hm : x ∈ A := mem_iUnion.mpr ⟨0, by simp, hx⟩
  exact ⟨closure A, hp.perfect_closure, ⟨x, subset_closure hm⟩, fun i ↦ closure_mono (hA i)⟩

end TopologyByExample.CDHBernstein
