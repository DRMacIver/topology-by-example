/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds
public import TopologyByExample.Spaces.WideDiscreteBounds
import all TopologyByExample.Theorems.UniverseProperties.TowerlessCompactum

/-!
# Amalgamation of cofinite row selections below the distributivity number

A tall ideal of successful row sets gives a dense open family in
the almost inclusion order. Use fewer than 𝔥 such ideals at once,
then trim all their common rows simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics

namespace Fusion

variable {X : Type*} {I : Type} {s : ℕ → Set X}

/-- Suppose each system of tests admits simultaneous cofinite
capture on some infinite subset of every infinite list of rows.
Then fewer than 𝔥 systems admit such a capture simultaneously. -/
theorem cofinite (hi : #I < distributivityNumber) (hs : ∀ n, (s n).Countable)
    (F : I → Set (Set X)) (hf : ∀ i, ∀ U ∈ F i, ∀ n, (s n \ U).Finite)
    (hh : ∀ i (J : Set ℕ), J.Infinite → ∃ K ⊆ J, K.Infinite ∧
      ∃ B : Set X, (∀ U ∈ F i, (B \ U).Finite) ∧ ∀ n ∈ K, (s n \ B).Finite)
    {J : Set ℕ} (hj : J.Infinite) :
    ∃ K ⊆ J, K.Infinite ∧ ∃ A ⊆ ⋃ n, s n,
      (∀ i, ∀ U ∈ F i, (A \ U).Finite) ∧ ∀ n ∈ K, (s n \ A).Finite := by
  classical
  let G (i : I) := {K : Set ℕ | K.Infinite ∧
    ∃ B : Set X, (∀ U ∈ F i, (B \ U).Finite) ∧ ∀ n ∈ K, (s n \ B).Finite}
  have hg (i) : DenseOpenFamily (G i) := by
    refine ⟨fun _ h ↦ h.1, ?_, ?_⟩
    · rintro K ⟨-, B, hb, hx⟩ L hl h
      refine ⟨hl, B ∪ ⋃ n ∈ L \ K, s n, fun U hu ↦ ?_, fun n hn ↦ ?_⟩
      · refine ((hb U hu).union ((almostSubset_iff.mp h).biUnion
          (fun n _ ↦ hf i U hu n))).subset ?_
        rintro x ⟨hx | hx, hn⟩
        · exact .inl ⟨hx, hn⟩
        obtain ⟨j, hj, ha⟩ := mem_iUnion₂.mp hx
        exact .inr (mem_iUnion₂.mpr ⟨j, hj, ha, hn⟩)
      by_cases hk : n ∈ K
      · exact (hx n hk).subset (sdiff_subset_sdiff Subset.rfl subset_union_left)
      exact finite_empty.subset fun _ ha ↦
        (ha.2 (.inr (mem_iUnion₂.mpr ⟨n, ⟨hn, hk⟩, ha.1⟩))).elim
    intro Y hy
    obtain ⟨K, hk, hK, hb⟩ := hh i Y hy
    exact ⟨K, ⟨hK, hb⟩, hk⟩
  obtain ⟨K, ⟨hin, hK⟩, hks⟩ := (denseOpenFamily_iInter hi hg).2.2 J hj
  choose B hb hx using fun i ↦ (hK i).2
  let r (n) := if n ∈ K then s n else ∅
  have hr (n) : r n ⊆ s n := by
    unfold r
    split
    · exact Subset.rfl
    exact empty_subset _
  have hf' (i n) : (r n \ B i).Finite := by
    unfold r
    split
    · exact hx i n (by assumption)
    exact finite_empty.subset sdiff_subset
  obtain ⟨A, ha, hA, hB⟩ := WideDiscrete.thin (fun n ↦ (hs n).mono (hr n))
    B hf' (hi.trans_le distributivityNumber_le_boundingNumber)
  refine ⟨K, hks, hin, A, ha.trans (iUnion_mono hr), fun i U hu ↦ ?_, fun n hn ↦ ?_⟩
  · refine ((hB i).union (hb i U hu)).subset fun x hx ↦ ?_
    exact (em (x ∈ B i)).elim (fun h ↦ .inr ⟨h, hx.2⟩) (fun h ↦ .inl ⟨hx.1, h⟩)
  exact (show r n = s n from ite_eq_left hn) ▸ hA n

end Fusion

end TopologyByExample.Alpha
