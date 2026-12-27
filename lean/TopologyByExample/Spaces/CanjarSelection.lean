/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarScreens

/-!
# Selecting from open covers of the ultrafilter

Apply the resolution of an array of decreasing closed sets to complements
of the initial finite unions of each countable cover, reversing the bits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

/-- Finite initial segments of the covers suffice, when every screen is resolved. -/
theorem select_open {p : Ultrafilter ℕ} (h : ∀ V : Screens, Resolves V (members p))
    (U : ℕ → ℕ → Set Bits) (ho : ∀ i j, IsOpen (U i j))
    (hu : ∀ i, ∀ x ∈ members p, ∃ j, x ∈ U i j) :
    ∃ g : ℕ → ℕ, ∀ x ∈ members p, ∃ i, ∃ j ≤ g i, x ∈ U i j := by
  let V : Screens := ⟨fun i n ↦ ⋂ j ≤ n, opposite ⁻¹' (U i j)ᶜ, fun i ↦
    ⟨fun _ ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      (ho i j).isClosed_compl.preimage continuous_opposite, fun _ _ hab _ hx ↦
        mem_iInter₂.mpr fun j hj ↦ mem_iInter₂.mp hx j (hj.trans hab)⟩⟩
  have he (x : Bits) : opposite (opposite x) = x := by ext; simp [opposite]
  rcases h V with ⟨x, hx, i, hi⟩ | ⟨g, hg⟩
  · obtain ⟨j, hj⟩ := hu i x hx
    have hh : opposite (opposite x) ∉ U i j := mem_iInter₂.mp (hi j) j le_rfl
    exact (hh ((he x).symm ▸ hj)).elim
  refine ⟨g, fun x hx ↦ ?_⟩
  by_contra! hh
  have hm : opposite x ∈ members p := by
    refine hg (mem_iInter.mpr fun i ↦ mem_iInter₂.mpr fun j hj ↦ ?_)
    change opposite (opposite x) ∉ U i j
    rw [he]
    exact hh i j hj
  have h₁ : ones x ∈ p.toFilter := hx
  have h₂ : ones (opposite x) ∈ p.toFilter := hm
  obtain ⟨k, hk, hk'⟩ := Filter.nonempty_of_mem (inter_mem h₁ h₂)
  change x k = true at hk
  simp [ones, opposite, hk] at hk'

end TopologyByExample.Canjar
