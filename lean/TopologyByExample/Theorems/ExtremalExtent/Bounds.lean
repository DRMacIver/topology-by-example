/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ExtremalExtent.Cover
public import Mathlib.Tactic.TFAE
import TopologyByExample.Theorems.SparseTwin013

/-!
# Cardinal equivalences for extremally disconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ExtremalExtent

open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X] [T1Space X] [ExtremallyDisconnected X]

/-- For extremally disconnected T₁ spaces with para-Lindelöf open
subspaces, extent, cellularity, hereditary Lindelöf degree and spread
have exactly the same infinite cardinal bounds. -/
theorem bounds (hp : ∀ O : Set X, IsOpen O → ParaLindelofSpace O)
    {κ : Cardinal.{u}} (hk : ℵ₀ ≤ κ) :
    List.TFAE [∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ,
      ∀ A : Set (Set X), (∀ W ∈ A, IsOpen W ∧ W.Nonempty) → A.PairwiseDisjoint id → #A ≤ κ,
      ∀ {I : Type u} (U : I → Set X), (∀ i, IsOpen (U i)) →
        ∃ S : Set I, #S ≤ κ ∧ ⋃ i ∈ S, U i = ⋃ i, U i,
      ∀ D : Set X, IsDiscrete D → #D ≤ κ] := by
  tfae_have 1 → 2 := by
    intro h A ho hd
    by_cases hc : A.Countable
    · exact (mk_le_aleph0_iff.mpr hc).trans hk
    have hml (O) (hO : IsOpen (O : Set X)) : MetaLindelofSpace O := by
      have := hp O hO
      exact meta_of_para
    obtain ⟨D, _, hD, hE, he, _⟩ := cellular hml A ho hd hc
    exact he.symm.trans_le (h D hD hE)
  tfae_have 2 → 3 := by
    intro h I U ho
    obtain ⟨A, ha, hd, S, hs, he⟩ := cellular_cover hp U ho
    exact ⟨S, hs.trans (mul_le_of_le hk (h _ ha hd) hk), he⟩
  tfae_have 3 → 4 := fun h _ hd ↦ discrete_bound h hd
  tfae_have 4 → 1 := fun h _ _ hd ↦ h _ hd
  tfae_finish

/-- The countable case only needs para-Lindelöfness of open subspaces. -/
theorem hereditarilyLindelof_of_para (hp : ∀ O : Set X, IsOpen O → ParaLindelofSpace O)
    (he : ∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) :
    HereditarilyLindelofSpace X := by
  refine ⟨fun T _ ↦ isLindelof_of_countable_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨S, hs, hS⟩ := extent_cover hp U ho
  refine ⟨S, ?_, hc.trans hs.ge⟩
  rcases hS with h | ⟨D, hd, hi, hm⟩
  · exact h
  exact mk_le_aleph0_iff.mp (hm.trans (mk_le_aleph0_iff.mpr (countableExtent_iff.mp he D hd hi)))

end TopologyByExample.ExtremalExtent
