/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsSize
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Failure of weak Lindelöfness when supports are nonempty

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} [Uncountable D] {k n : ℕ}

theorem not_weak (hp : 0 < k) (h : k ≤ n) :
    ¬WeaklyLindelofSpace (Point D k n) := by
  classical
  intro hw
  let U (i : D) := (star {i} : Set (Point D k n))
  have hc : ⋃₀ range U = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨i, hi⟩ := Finset.card_pos.mp (hp.trans_le x.lower)
    exact mem_sUnion.mpr ⟨_, mem_range_self i, Finset.singleton_subset_iff.mpr hi⟩
  obtain ⟨V, hv, ht, hd⟩ := hw.out _ (by
    rintro _ ⟨i, rfl⟩
    exact (clopen _).isOpen) hc
  choose i hi using fun v : V ↦ hv v.property
  have := ht.to_subtype
  have he : (range i)ᶜ.Infinite := fun hf ↦ not_countable_univ
    (((countable_range i).union hf.countable).mono (by simp))
  obtain ⟨s, hs, hcard⟩ := he.exists_subset_card_eq n
  let x : Point D k n := ⟨s, h.trans_eq hcard.symm, hcard.le⟩
  obtain ⟨_, rfl, hm⟩ := hd.inter_open_nonempty _ (top_open x hcard) (singleton_nonempty _)
  obtain ⟨v, hv', hx⟩ := mem_sUnion.mp hm
  let w : V := ⟨v, hv'⟩
  have hiw : x ∈ U (i w) := by rw [hi]; exact hx
  exact hs (Finset.singleton_subset_iff.mp hiw) (mem_range_self w)

end Point

end TopologyByExample.FiniteLevels
