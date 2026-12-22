/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianHSpace
public import TopologyByExample.Theorems.ArtinianStabilizers
import TopologyByExample.Theorems.StabilizerEvaluation

/-!
# Homotopy units away from one exceptional point

In the presence of a trivial point stabilizer, a clopen set missing
the chosen point has a closed specialization for every point. Under
collectionwise Hausdorffness this specialization is unique. Its least
open neighbourhood is clopen and supports a homotopy unit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PointStabilizers

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [AlexandrovDiscrete X]
  [CollectionwiseHausdorffSpace X]

/-- A clopen set avoiding the point with trivial stabilizer contains a
clopen principal open set. -/
theorem clopen_away {p : X} (hp : Function.Injective (fun e : X ≃ₜ X ↦ e p))
    {U : Set X} (hu : IsClopen U) (hn : p ∉ U) (hne : U.Nonempty) :
    ∃ y ∈ U, IsClopen (nhdsKer ({y} : Set X)) := by
  have closed (x : X) (hx : x ∈ U) : ∃ y ∈ closedPoints X, x ⤳ y :=
    (alternatives hp x).resolve_left (fun h ↦ hn (h.mem_closed hu.1 hx))
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy, hxy⟩ := closed x hx
  have hU := hxy.mem_closed hu.1 hx
  refine ⟨y, hU, ?_, isOpen_nhdsKer⟩
  rw [← isOpen_compl_iff]
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  apply Filter.mem_of_superset ((isOpen_nhdsKer (s := {z})).mem_nhds
    (subset_nhdsKer (mem_singleton z)))
  intro w hw k
  have hwz := mem_nhdsKer_singleton.mp hw
  have hwy := mem_nhdsKer_singleton.mp k
  obtain ⟨a, ha, hza⟩ := closed z (hwz.mem_closed hu.1 (hwy.mem_open hu.2 hU))
  exact hz (mem_nhdsKer_singleton.mpr ((unique_closed ha hy (hwz.trans hza) hwy) ▸ hza))

/-- A disconnected compact collectionwise Hausdorff Alexandrov space
with a trivial point stabilizer admits a homotopy unit. -/
theorem unit_of_disconnected (hd : ¬ PreconnectedSpace X)
    (h : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    AdmitsHSpaceStructure X := by
  obtain ⟨p, hp⟩ := exists_injective_eval h
  rw [preconnectedSpace_iff_clopen] at hd
  push Not at hd
  obtain ⟨S, hs, hne, hnu⟩ := hd
  obtain ⟨U, hu, hn, hx⟩ : ∃ U : Set X, IsClopen U ∧ p ∉ U ∧ U.Nonempty := by
    by_cases k : p ∈ S
    · exact ⟨Sᶜ, hs.compl, fun h ↦ h k, (ne_univ_iff_exists_notMem S).mp hnu⟩
    exact ⟨S, hs, k, hne⟩
  obtain ⟨y, _, hy⟩ := clopen_away hp hu hn hx
  exact IsolatedUnit.of_clopen hy (subset_nhdsKer (mem_singleton y))
    fun _ k ↦ mem_nhdsKer_singleton.mp k

end TopologyByExample.PointStabilizers
