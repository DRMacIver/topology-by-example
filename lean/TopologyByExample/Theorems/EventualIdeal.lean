/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualCovers
public import TopologyByExample.Theorems.CompactFiniteDichotomy
import TopologyByExample.Theorems.CoverPairs
import Mathlib.Tactic.TypeStar

/-!
# Eventual selections give a P-ideal of compact-finite sets

Choose from the open sets meeting the current set in finitely many points.
The chosen sets remove only finitely many points from each term. Each
compact set meets only finitely many remainders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem finite_near_compact (hl : compactFinite.LocalFiniteness X)
    {D : Set X} (hd : D ∈ compactFinite X)
    {K : Set X} (hk : IsCompact K) : ∃ U : Set X, IsOpen U ∧ (D ∩ U).Finite ∧ K ⊆ U := by
  choose V ho hx hf using hl _ hd
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover V ho fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩
  refine ⟨_, isOpen_biUnion fun i _ ↦ ho i, ?_, hs⟩
  refine (s.finite_toSet.biUnion (fun i _ ↦ hf i)).subset ?_
  rintro x ⟨hdx, hv⟩
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp hv
  exact mem_iUnion₂.mpr ⟨i, hi, hdx, hx⟩

/-- If compact-finite sets are locally finite then eventual finite selections for
compact covers give directedness modulo finite. -/
theorem EventualCompactSelection.directed_of_localFiniteness (h : EventualCompactSelection X)
    (hl : compactFinite.LocalFiniteness X) : DirectedModFinite (compactFinite X) := by
  intro D hd
  let U (n : ℕ) := {V : Set X | IsOpen V ∧ (D n ∩ V).Finite}
  have hc (n) (K : Set X) (hk : IsCompact K) : ∃ V ∈ U n, K ⊆ V := by
    obtain ⟨V, ho, hf, hs⟩ := finite_near_compact hl (hd n) hk
    exact ⟨V, ⟨ho, hf⟩, hs⟩
  obtain ⟨W, hw, he⟩ := h.select U (fun _ _ hv ↦ hv.1) hc
  let R (n : ℕ) := D n \ ⋃₀ W n
  refine ⟨⋃ n, R n, fun K hk ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨k, hb⟩ := eventually_atTop.mp (he K hk)
    refine ((finite_Iio k).biUnion (fun n _ ↦ hd n K hk)).subset ?_
    rintro x ⟨hx, hxK⟩
    obtain ⟨n, hn, hm⟩ := mem_iUnion.mp hx
    refine mem_iUnion₂.mpr ⟨n, mem_Iio.mpr (lt_of_not_ge fun hkn ↦ hm ?_), hn, hxK⟩
    obtain ⟨V, hv, hs⟩ := hb _ hkn
    exact mem_sUnion.mpr ⟨V, hv, hs hxK⟩
  refine ((hw n).2.biUnion (fun V hv ↦ ((hw n).1 hv).2)).subset ?_
  rintro x ⟨hx, hn⟩
  have hW : x ∈ ⋃₀ W n := by_contra fun hm ↦ hn (mem_iUnion.mpr ⟨n, hx, hm⟩)
  obtain ⟨V, hv, hxV⟩ := mem_sUnion.mp hW
  exact mem_iUnion₂.mpr ⟨V, hv, hx, hxV⟩

/-- Eventual selections and the P-ideal dichotomy give a relatively compact
exhaustion when compact-finite sets are locally finite. -/
theorem EventualCompactSelection.sigmaRelative_of_localFiniteness
    (h : EventualCompactSelection X) (hl : compactFinite.LocalFiniteness X)
    (pid : PIdealDichotomy X) : SigmaRelative X := by
  have : LindelofSpace X := menger_lindelof h.kMenger.point_finite
  exact hl.sigmaRelative pid (h.directed_of_localFiniteness hl)

variable [CompactlyCoherentSpace X]

/-- Eventual finite selections for compact covers suffice for directedness
modulo finite of the compact-finite subsets. -/
theorem EventualCompactSelection.directed (h : EventualCompactSelection X) :
    DirectedModFinite (compactFinite X) :=
  h.directed_of_localFiniteness compactFinite.of_compactlyCoherent

/-- The P-ideal dichotomy gives a relatively compact exhaustion from eventual
selections without any regularity hypothesis on the traces. -/
theorem EventualCompactSelection.sigmaRelative (h : EventualCompactSelection X)
    (pid : PIdealDichotomy X) : SigmaRelative X :=
  h.sigmaRelative_of_localFiniteness compactFinite.of_compactlyCoherent pid

end TopologyByExample.CoverGames
