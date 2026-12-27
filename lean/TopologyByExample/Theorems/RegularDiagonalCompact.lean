/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularDiagonalSections
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.TinyBundle056

/-!
# Compactness with a regular Gδ diagonal

Under feeble compactness a sequence of small boxes has a cluster point.
The shrinking sections then force that point to accumulate their centres.
Chaber's compactness criterion finishes the proof.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.RegularDiagonals

open Set Topology Filter

variable {X : Type*} [TopologicalSpace X]

namespace Tests

variable (D : Tests X)

include D

theorem gdelta : IsGδ (diagonal X) := by
  have he : diagonal X = ⋂ n, D.test n := by
    apply Subset.antisymm (subset_iInter D.contains)
    intro p hp
    rw [← D.exact, mem_iInter]
    exact fun n ↦ subset_closure (mem_iInter.mp hp n)
  exact he.symm ▸ IsGδ.iInter_of_isOpen D.isOpen

theorem accumulation [RegularSpace X] (hf : Feeble X) (S : Set X) (hs : S.Infinite) :
    ∃ x, AccPt x (𝓟 S) := by
  let e := Set.Infinite.natEmbedding S hs
  choose U ho he hb using fun n ↦ SatG.exists_box (D.open_initial n)
    (D.contains_initial n) (e n).val
  obtain ⟨x, hx⟩ := hf U ho (fun n ↦ ⟨_, he n⟩)
  have hk : ∃ k, ∀ n ≥ k, (e n).val ≠ x := by
    by_cases h : ∃ n, (e n).val = x
    · obtain ⟨n, rfl⟩ := h
      refine ⟨n + 1, fun m hm h ↦ ?_⟩
      exact (Nat.ne_of_lt hm) (e.injective (Subtype.ext h.symm))
    exact ⟨0, fun n _ ↦ not_exists.mp h n⟩
  obtain ⟨k, hk⟩ := hk
  refine ⟨x, accPt_iff_nhds.mpr fun W hw ↦ ?_⟩
  obtain ⟨K, hxk, hc, hs⟩ := exists_mem_nhds_isClosed_subset hw
  by_contra hn
  have he' (m : ℕ) (hm : k ≤ m) : (e m).val ∉ K :=
    fun h ↦ hn ⟨_, ⟨hs h, (e m).property⟩, hk m hm⟩
  choose m hm y hy hu using fun n ↦
    frequently_atTop.mp (hx _ (D.mem_vertical n x)) (max n k)
  let V (n : ℕ) := D.vertical n (y n) \ K
  have hne (n : ℕ) : (V n).Nonempty :=
    ⟨(e (m n)).val, D.initial_anti (le_trans (le_max_left _ _) (hm n))
      (hb (m n) ⟨hu n, he _⟩), he' _ (le_trans (le_max_right _ _) (hm n))⟩
  obtain ⟨_, _, hp, -, hnp⟩ := (D.cluster hf (D.tendsto_of_vertical hf hy) V
    (fun n ↦ (D.open_vertical n _).sdiff hc) hne (fun _ _ h ↦ h.1) K hxk).exists
  exact hnp hp

/-- McArthur's compactness theorem for a regular feebly compact space. -/
theorem compact [RegularSpace X] [T1Space X] (hf : Feeble X) : CompactSpace X := by
  let := countablyCompactSpace_of_limitPointCompact (D.accumulation hf)
  exact SatG.compact_of_countablyCompact_gdelta_diagonal D.gdelta

end Tests

theorem compact_of_pseudocompact [CompletelyRegularSpace X] [T1Space X]
    [PseudocompactSpace X] (h : ∃ U : ℕ → Set (X × X),
      (∀ n, IsOpen (U n) ∧ diagonal X ⊆ U n) ∧ (⋂ n, closure (U n)) = diagonal X) :
    CompactSpace X := by
  obtain ⟨U, hu, he⟩ := h
  let D : Tests X := ⟨U, fun n ↦ (hu n).1, fun n ↦ (hu n).2, he⟩
  exact D.compact feeble_of_pseudocompact

end TopologyByExample.RegularDiagonals
