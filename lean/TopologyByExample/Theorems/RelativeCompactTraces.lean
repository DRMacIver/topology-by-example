/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StrategicCompactBounds
import all TopologyByExample.Theorems.AlephOneSequences
import all TopologyByExample.Theorems.LeafBundle027
import Mathlib.Tactic.TypeStar

/-!
# Compact traces in σ-compact and hereditarily Lindelöf spaces

For a sequence in a relatively compact set, every subsequence has infinitely
many terms in some compact subset under either covering hypothesis. In the
hereditarily Lindelöf case a further subsequence even converges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {B : Set X} {f : ℕ → X}

namespace SequenceLimits

open CardinalCharacteristics

/-- A sequence in a relatively compact subset of a hereditarily Lindelöf
space has a subsequence converging somewhere in the ambient space. -/
theorem subsequence_of_hereditarilyLindelof [HereditarilyLindelofSpace X]
    (hb : WayBelowOpen B univ) (hf : ∀ n, f n ∈ B) :
    ∃ x : X, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (f ∘ φ) atTop (𝓝 x) := by
  obtain ⟨s, hs⟩ := minimal f
  obtain ⟨φ, hφ, hφs⟩ :=
    extraction_of_frequently_atTop (Nat.frequently_atTop_iff_infinite.2 s.property)
  obtain ⟨x, -, hx⟩ :=
    hb.exists_mapClusterPt (s := f ∘ φ) (Eventually.of_forall fun _ ↦ hf _)
  refine ⟨x, exists_strictMono_tendsto_of_finite s.property ?_⟩
  intro W hw hxw
  by_contra hn
  let t : Indices := ⟨{n | n ∈ s.val ∧ f n ∉ W}, hn⟩
  exact not_omitted hφ hφs hx (hs t (almostSubset_of_subset (fun _ h ↦ h.1))
    ⟨W, hw, hxw, almostSubset_of_subset (fun _ h ↦ h.2)⟩)

end SequenceLimits

namespace CoverGames

/-- For a sequence in a relatively compact subset of a σ-compact space,
any infinite collection of terms has infinitely many in a compact set. -/
theorem compactTraces.tall_sigmaCompact [SigmaCompactSpace X] (hf : ∀ n, f n ∈ B)
    (hb : WayBelowOpen B univ) (s : Set ℕ) (hs : s.Infinite) :
    ∃ t ⊆ s, t.Infinite ∧ t ∈ compactTraces f := by
  classical
  by_contra hn
  let I := {t : Set ℕ // t ⊆ s ∧ t.Infinite}
  have step (n : ℕ) (t : I) :
      ∃ U : Set X, IsOpen U ∧ compactCovering X n ⊆ U ∧
        {i ∈ t.val | f i ∉ U}.Infinite := by
    by_contra! h
    refine hn ⟨_, t.property.1, t.property.2, compactCovering X n ∪ f '' t.val,
      isCompact_of_finite_subcover ?_, subset_union_right⟩
    intro _ W hw hc
    obtain ⟨a, ha⟩ := (isCompact_compactCovering X n).elim_finite_subcover W hw
      (subset_union_left.trans hc)
    have hfin := (h _ (isOpen_biUnion fun i _ ↦ hw i) ha).image f
    obtain ⟨b, hb'⟩ := hfin.isCompact.elim_finite_subcover W hw
      (fun _ ⟨i, hi, he⟩ ↦ hc (.inr ⟨i, hi.1, he⟩))
    refine ⟨a ∪ b, ?_⟩
    rw [Finset.set_biUnion_union]
    refine union_subset (ha.trans subset_union_left) ?_
    rintro _ ⟨i, hi, rfl⟩
    exact or_iff_not_imp_left.mpr fun hm ↦ hb' (mem_image_of_mem _ ⟨hi, hm⟩)
  choose V ho hk hi using step
  let S : ℕ → I := Nat.rec ⟨s, subset_rfl, hs⟩ fun n t ↦
    ⟨{i ∈ t.val | f i ∉ V n t}, fun _ h ↦ t.property.1 h.1, hi n t⟩
  have hanti : Antitone (fun n ↦ (S n).val) :=
    antitone_nat_of_succ_le fun _ _ h ↦ h.1
  let U (n : ℕ) := V n (S n)
  have hcov : univ ⊆ ⋃₀ range U := by
    intro x _
    obtain ⟨n, hx⟩ := exists_mem_compactCovering x
    exact mem_sUnion.mpr ⟨_, mem_range_self n, hk n (S n) hx⟩
  obtain ⟨F, hsub, hfin, hc⟩ := hb.2 (range U)
    (forall_mem_range.mpr fun n ↦ ho n (S n)) hcov
  have : Finite F := hfin
  choose g hg using fun W : F ↦ hsub W.property
  obtain ⟨m, hm⟩ := (finite_range g).bddAbove
  obtain ⟨i, his⟩ := (S (m + 1)).property.2.nonempty
  obtain ⟨W, hw, hiw⟩ := mem_sUnion.mp (hc (hf i))
  let w : F := ⟨W, hw⟩
  have hmem : f i ∈ U (g w) := (hg w).symm ▸ (show f i ∈ w.val from hiw)
  have hmiss : i ∈ (S (g w + 1)).val := hanti (Nat.succ_le_succ (hm (mem_range_self w))) his
  exact hmiss.2 hmem

namespace StrategicBounds

/-- In a σ-compact space the strategy gives compact bounds for relatively compact sets. -/
theorem of_sigmaCompact [SigmaCompactSpace X] (h : Wins .compact .fin .history X) :
    CompactBounds X := by
  intro B hb
  exact compact_of_sequence_bounds h.selection.countable fun f hf ↦
    compact_of_tall_traces_menger h f (compactTraces.tall_sigmaCompact hf hb)

/-- In a hereditarily Lindelöf space use subsequences converging in the ambient space. -/
theorem of_hereditarilyLindelof [HereditarilyLindelofSpace X]
    (h : Wins .compact .fin .history X) : CompactBounds X :=
  of_subsequences h fun _ hb _ ↦ SequenceLimits.subsequence_of_hereditarilyLindelof hb

/-- Enlarge each member of a countable relatively compact cover to a compact set. -/
theorem sigma_of_hereditarilyLindelof [HereditarilyLindelofSpace X] [SigmaRelative X]
    (h : Wins .compact .fin .history X) : SigmaCompactSpace X :=
  (of_hereditarilyLindelof h).sigma

/-- A σ-compact Markov k-Menger space is hemicompact. -/
theorem hemi_of_sigmaCompact [SigmaCompactSpace X] (h : Wins .compact .fin .current X) :
    CompactTests.Hemicompact X :=
  (of_sigmaCompact h.strategic).hemi h

/-- A hereditarily Lindelöf Markov k-Menger space is hemicompact. -/
theorem hemi_of_hereditarilyLindelof [HereditarilyLindelofSpace X]
    (h : Wins .compact .fin .current X) : CompactTests.Hemicompact X :=
  (of_hereditarilyLindelof h.strategic).hemi h

/-- Compact neighbourhoods in the σ-compact core-compact case. -/
theorem core_of_sigmaCompact [SigmaCompactSpace X] [CoreCompactSpace X]
    (h : Wins .compact .fin .history X) : WeaklyLocallyCompactSpace X :=
  (of_sigmaCompact h).localCompact

/-- Compact neighbourhoods in the hereditarily Lindelöf core-compact case. -/
theorem core_of_hereditarilyLindelof [HereditarilyLindelofSpace X] [CoreCompactSpace X]
    (h : Wins .compact .fin .history X) : WeaklyLocallyCompactSpace X :=
  (of_hereditarilyLindelof h).localCompact

end StrategicBounds

end CoverGames

end TopologyByExample
