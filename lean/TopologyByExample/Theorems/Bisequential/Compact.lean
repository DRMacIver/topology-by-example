/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGameBounds
public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CompactGameBounds
import Mathlib.Tactic.TypeStar

/-!
# From compact bounds on countable samples to compact neighbourhoods

At a point without a compact neighbourhood there is a convergent
ultrafilter avoiding all compact sets. Each of its members has a countable
subset still accumulating at the point and avoiding every compact bound.
Any countable family of such samples is met by a single compact set if the
countable domain version of the local compactness theorem holds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Bisequential

open CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem sample_set [CountablyTightSpace X] (h : CountableSubcover .compact X)
    {p : X} {q : Ultrafilter X} (hp : (q : Filter X) ≤ 𝓝 p)
    (hc : (q : Filter X) ≤ cocompact X) (A : Set X) :
    ∃ B : Set X, B.Countable ∧ (A ∈ q → p ∈ closure (A ∩ B) ∧
      ¬ ∃ K : Set X, IsCompact K ∧ A ∩ B ⊆ K) := by
  by_cases ha : A ∈ q
  · have hl : p ∈ closure A := mem_closure_iff_nhds.mpr fun U hu ↦
      Filter.nonempty_of_mem (inter_mem (hp hu) ha : U ∩ A ∈ (q : Filter X))
    obtain ⟨S, hs, hs', hps⟩ := CountablyTightSpace.out _ _ hl
    have hn : ¬∃ K : Set X, IsCompact K ∧ A ⊆ K := by
      rintro ⟨K, hk, hK⟩
      obtain ⟨x, hx, hm⟩ := Filter.nonempty_of_mem
        (inter_mem ha (hc hk.compl_mem_cocompact) : A ∩ Kᶜ ∈ (q : Filter X))
      exact hm (hK hx)
    have hseq : ∃ f : ℕ → X, (∀ n, f n ∈ A) ∧
        ¬∃ K : Set X, IsCompact K ∧ range f ⊆ K := by
      by_contra! ht
      exact hn (compact_of_sequence_bounds h fun f hf ↦ by simpa using ht f hf)
    obtain ⟨f, hf, hm⟩ := hseq
    refine ⟨S ∪ range f, hs'.union (countable_range _), fun _ ↦
      ⟨closure_mono (subset_inter hs subset_union_left) hps, ?_⟩⟩
    rintro ⟨K, hk, hK⟩
    exact hm ⟨_, hk, (subset_inter (range_subset_iff.mpr hf) subset_union_right).trans hK⟩
  exact ⟨∅, countable_empty, fun h ↦ (ha h).elim⟩

/-- A point without a compact neighbourhood yields simultaneous tests
on countable families of sets, provided countable samples near this
point are always compactly bounded. -/
theorem samples [CountablyTightSpace X] (h : CountableSubcover .compact X)
    (p : X) (hn : ¬∃ K : Set X, IsCompact K ∧ K ∈ 𝓝 p)
    (hl : ∀ M : Set X, M.Countable → ∃ K : Set X, IsCompact K ∧
      ∃ U ∈ 𝓝 p, M ∩ U ⊆ K) :
    ∃ (q : Ultrafilter X) (pick : Set X → Set X), (∀ A, (pick A).Countable) ∧
      (∀ A ∈ q, ¬∃ K : Set X, IsCompact K ∧ A ∩ pick A ⊆ K) ∧
      ∀ F : Set (Set X), F.Countable → F ⊆ {A | A ∈ q} →
        ∃ K : Set X, IsCompact K ∧ ∀ A ∈ F, (K ∩ (A ∩ pick A)).Nonempty := by
  have hne : NeBot (𝓝 p ⊓ cocompact X) := by
    refine ⟨fun he ↦ ?_⟩
    obtain ⟨K, hk, hK⟩ := (disjoint_cocompact_right (𝓝 p)).mp (_root_.disjoint_iff.mpr he)
    exact hn ⟨K, hK, hk⟩
  let q := Ultrafilter.of (𝓝 p ⊓ cocompact X)
  have hq : (q : Filter X) ≤ 𝓝 p ⊓ cocompact X := Ultrafilter.of_le _
  choose pick hc hm using sample_set h (hq.trans inf_le_left) (hq.trans inf_le_right)
  refine ⟨q, pick, hc, fun A ha ↦ (hm A ha).2, fun F hf hs ↦ ?_⟩
  obtain ⟨K, hk, U, hu, hK⟩ := hl _ (hf.biUnion fun A _ ↦ hc A)
  refine ⟨K, hk, fun A ha ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := mem_closure_iff_nhds.mp (hm A (hs ha)).1 U hu
  exact ⟨x, hK ⟨mem_iUnion₂.mpr ⟨A, ha, hx'.2⟩, hx⟩, hx'⟩

/-- If compactly unbounded countable sets contain infinite sets meeting
every compact set finitely, relative compactness gives a compact bound
in both compactly coherent spaces and pseudoradial spaces. -/
theorem compactBounds_of_escape (h : CountableSubcover .compact X)
    (hx : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (he : ∀ A : Set X, A.Countable → (¬∃ K : Set X, IsCompact K ∧ A ⊆ K) →
      ∃ D ⊆ A, D.Infinite ∧ ∀ K : Set X, IsCompact K → (D ∩ K).Finite) :
    CompactBounds X := by
  intro B hb
  refine compact_of_sequence_bounds h fun f hf ↦ ?_
  by_contra hn
  obtain ⟨D, hd, hi, hm⟩ := he _ (countable_range f) hn
  let g (n) := (hi.natEmbedding D n).val
  have hg (n) : g n ∈ D := (hi.natEmbedding D n).property
  have hs (n) : g n ∈ B := range_subset_iff.mpr hf (hd (hg n))
  have hgi : Function.Injective g :=
    Subtype.val_injective.comp (hi.natEmbedding D).injective
  have hsel : ∃ t : Set ℕ, t.Infinite ∧ t ∈ compactTraces g := by
    suffices ht : ∃ t ⊆ univ, t.Infinite ∧ t ∈ compactTraces g by simpa using ht
    rcases hx with hc | hp
    · exact compactTraces.tall_kOne hs hb univ infinite_univ
    refine compactTraces.tall hs ?_ univ infinite_univ
    intro u hu
    obtain ⟨x, -, ht⟩ := RadialMore.Pseudo.subsequence_of_wayBelow hb isOpen_univ
      (Eventually.of_forall hu)
    exact ⟨x, ht⟩
  obtain ⟨t, ht, K, hk, hK⟩ := hsel
  exact (ht.image hgi.injOn) ((hm K hk).subset
    (subset_inter (image_subset_iff.mpr fun n _ ↦ hg n) hK))

end TopologyByExample.Bisequential
