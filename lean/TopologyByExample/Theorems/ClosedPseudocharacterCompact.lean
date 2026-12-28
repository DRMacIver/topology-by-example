/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactBounded
public import TopologyByExample.Theorems.RegularGDeltaSequences
import Mathlib.Tactic.TypeStar

/-!
# Countable closed pseudocharacter and compactness

A decreasing sequence of open neighbourhoods whose closures isolate a point
eventually misses every countably compact set not containing the point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CountableClosedPseudocharacter

variable {X : Type*} [TopologicalSpace X]

/-- Each countably compact set missing the point misses one of the neighbourhoods. -/
theorem misses {x : X} {U : ℕ → Set X} (hd : Antitone U)
    (he : (⋂ n, closure (U n)) = {x}) {K : Set X} (hk : IsCountablyCompact K) (hx : x ∉ K) :
    ∃ n, U n ⊆ Kᶜ := by
  have hcov : K ⊆ ⋃ n, (closure (U n))ᶜ := by
    rw [← compl_iInter, he]
    exact subset_compl_comm.mp (singleton_subset_iff.mpr hx)
  have hm : Monotone (fun n ↦ (closure (U n))ᶜ) :=
    fun _ _ hij ↦ compl_subset_compl.mpr (closure_mono (hd hij))
  obtain ⟨n, hn⟩ := hk.elim_directed_cover _ (fun _ ↦ isClosed_closure.isOpen_compl)
    hcov hm.directed_le
  exact ⟨n, subset_closure.trans (subset_compl_comm.mp hn)⟩

/-- Countably compact subsets are closed. -/
theorem stronglyKC (h : CountableClosedPseudocharacter X) : StronglyKCSpace X := by
  refine ⟨fun K hk ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)⟩
  obtain ⟨U, hd, ho, he⟩ := h.exists_antitone x
  obtain ⟨n, hn⟩ := misses hd he hk hx
  exact mem_of_superset ((ho n).1.mem_nhds (ho n).2) hn

/-- In a countably compact space, these neighbourhoods form a countable local base. -/
theorem firstCountable_of_countablyCompact [CountablyCompactSpace X]
    (h : CountableClosedPseudocharacter X) : FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨U, hd, ho, he⟩ := h.exists_antitone x
  have hb : (𝓝 x).HasBasis (fun _ ↦ True) U := by
    refine ⟨fun V ↦ ⟨fun hv ↦ ?_, ?_⟩⟩
    · obtain ⟨W, hw, hw', hx⟩ := mem_nhds_iff.mp hv
      obtain ⟨n, hn⟩ := misses hd he hw'.isClosed_compl.isCountablyCompact
        (notMem_compl_iff.mpr hx)
      exact ⟨n, trivial, hn.trans ((compl_compl W).subset.trans hw)⟩
    rintro ⟨n, -, hn⟩
    exact mem_of_superset ((ho n).1.mem_nhds (ho n).2) hn
  exact hb.isCountablyGenerated

/-- A compact set meeting all the isolating neighbourhoods must contain their centre. -/
theorem omegaBounded (h : CountableClosedPseudocharacter X) (hb : CompactBoundedSpace X) :
    ∀ s : Set X, s.Countable → IsCompact (closure s) := by
  intro s hs
  have := h.t2
  rcases s.eq_empty_or_nonempty with rfl | hn
  · simp
  have := hs.to_subtype
  have := hn.to_subtype
  choose U hd ho he using h.exists_antitone
  obtain ⟨f, hf⟩ := exists_surjective_nat (s × ℕ)
  obtain ⟨K, hk, hm⟩ := hb (fun n ↦ U (f n).1 (f n).2) (fun n ↦ (ho _ _).1)
    (fun n ↦ ⟨_, (ho _ _).2⟩)
  apply hk.of_isClosed_subset isClosed_closure
  apply closure_minimal _ hk.isClosed
  intro x hx
  by_contra hx'
  obtain ⟨n, hn⟩ := misses (hd x) (he x) hk.isCountablyCompact hx'
  obtain ⟨m, hm'⟩ := hf (⟨x, hx⟩, n)
  have hhit := hm m
  rw [hm'] at hhit
  obtain ⟨y, hy, hy'⟩ := hhit
  exact hn hy hy'

end TopologyByExample.CountableClosedPseudocharacter
