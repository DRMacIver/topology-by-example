/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompactTestsReal
public import TopologyByExample.Theorems.AlphaGame
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import TopologyByExample.Theorems.DomainTheoryCore
import all TopologyByExample.Theorems.AlphaThreeSelection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Selections from realcompact punctured spaces

Relative compactness turns a continuous coordinate escaping at a missing
point into a decreasing sequence of sets converging to that point. For
the third α-property the sets meet arbitrarily late rows infinitely.
For Fréchet selection they meet the given set of which the point is
in the closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

variable [HereditarilyRealcompactSpace X]

/-- Realcompact punctures and relative absorption yield the third α-property. -/
theorem three_of_hereditary_realcompact_absorption (h : ∀ x : X,
    ∃ V : Set X, WayBelowOpen V univ ∧ ∀ S : Set X, Converges x S → (S \ V).Finite) :
    Space .three X := by
  have : RealcompactSpace X := realcompact_of_hereditary
  apply three_of_row_filters
  intro x s hs
  obtain ⟨V, hv, ha⟩ := h x
  obtain ⟨p, hp, -, hpv, hit⟩ := row_ultrafilter hs fun n ↦ ha _ (hs n).2.2
  obtain ⟨B, -, hb, href⟩ := base_of_realcompact_puncture
    (HereditarilyRealcompactSpace.out _) hp hv hpv
  have hpf : (p : Filter X) ≤ ⨅ n, principal (B n) :=
    le_iInf fun n ↦ le_principal_iff.mpr (hb n)
  refine ⟨⨅ n, principal (B n), isCountablyGenerated_of_seq ⟨B, rfl⟩, ?_,
    fun P hP ↦ hit P (hpf hP)⟩
  intro W hw
  obtain ⟨n, hn⟩ := href W hw
  exact mem_iInf_of_mem n (mem_principal.mpr hn)

/-- Compact neighbourhoods give the third α-property under hereditary realcompactness. -/
theorem three_of_hereditary_realcompact_local [WeaklyLocallyCompactSpace X] : Space .three X := by
  have : RealcompactSpace X := realcompact_of_hereditary
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  apply three_of_hereditary_realcompact_absorption
  intro x
  obtain ⟨V, ho, hx, hv⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  exact ⟨V, hv, fun _ h ↦ h _ (ho.mem_nhds hx)⟩

/-- On hereditarily realcompact spaces the k-Menger game upgrades α₄ to α₃. -/
theorem three_of_hereditary_realcompact_game [Space .four X]
    (h : CoverGames.Wins .compact .fin .history X) : Space .three X := by
  apply three_of_hereditary_realcompact_absorption
  intro x
  obtain ⟨V, hv, -, ha⟩ := CoverGames.relative_absorption h x
  exact ⟨V, hv, ha⟩

/-- Compact neighbourhoods give Fréchet selection under hereditary realcompactness. -/
theorem frechet_of_hereditary_realcompact_local [WeaklyLocallyCompactSpace X] :
    FrechetUrysohnSpace X := by
  have : RealcompactSpace X := realcompact_of_hereditary
  have : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace
  constructor
  intro A x hx
  obtain ⟨V, ho, hxv, hv⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
  obtain ⟨p, hpa, hp⟩ := mem_closure_iff_ultrafilter.mp hx
  obtain ⟨B, hm, hb, href⟩ := base_of_realcompact_puncture
    (HereditarilyRealcompactSpace.out _) hp hv (hp (ho.mem_nhds hxv))
  choose u hu using fun n ↦ Filter.nonempty_of_mem
    (inter_mem (hb n) (show A ∈ (p : Filter X) from hpa))
  refine ⟨u, fun n ↦ (hu n).2, ?_⟩
  intro W hw
  obtain ⟨m, hmw⟩ := href W hw
  exact (eventually_ge_atTop m).mono fun j hj ↦ hmw (hm hj (hu j).1)

/-- Compact tests for sequentiality in a hereditarily realcompact space. -/
theorem sequential_of_hereditary_realcompact [CompactlyCoherentSpace X] :
    SequentialSpace X := by
  constructor
  intro A ha
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : HereditarilyRealcompactSpace K := hereditaryRealcompact_of_embedding IsEmbedding.subtypeVal
  have : FrechetUrysohnSpace K := frechet_of_hereditary_realcompact_local
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

end TopologyByExample.Alpha
