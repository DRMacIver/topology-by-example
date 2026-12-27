/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofRemainders
public import TopologyByExample.Spaces.LeafBundle008
import Mathlib.Tactic.TypeStar

/-!
# No Lindelöf neighbourhoods in the singular Toronto space

Every neighbourhood contains a closed discrete set of size ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.SingularToronto


/-- Every neighbourhood contains an uncountable closed discrete set. -/
theorem large_discrete {x : Space} {S : Set Space} (hs : S ∈ 𝓝 x) :
    ∃ D ⊆ S, #D = aleph 1 ∧ IsClosed D ∧ IsDiscrete D := by
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
  have h₀ : #(Uᶜ : Set Space) < #Space := (ho ⟨_, hx⟩).trans_eq size.symm
  have h₁ : aleph 1 < κ := aleph_lt_aleph.mpr Ordinal.one_lt_omega0
  have h₂ : aleph 1 ≤ #U := by
    have hm := mk_compl_of_infinite Uᶜ h₀
    rw [compl_compl, size] at hm
    exact h₁.le.trans_eq hm.symm
  obtain ⟨D, hd, hc⟩ := le_mk_iff_exists_subset.mp h₂
  have hclosed : ∀ T ⊆ D, IsClosed T := by
    intro T ht
    apply isOpen_compl_iff.mp
    intro _
    rw [compl_compl]
    exact (mk_le_mk_of_subset ht).trans_lt (hc.trans_lt h₁)
  exact ⟨D, hd.trans hu, hc, hclosed D subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun T ht ↦ ⟨T, hclosed T ht, inter_eq_self_of_subset_left ht⟩⟩

/-- The singular Toronto space is not locally Lindelöf. -/
theorem not_locallyLindelof : ¬ LocallyLindelofSpace Space := by
  intro h
  obtain ⟨S, hs, hl⟩ := h.out (Classical.arbitrary Space)
  obtain ⟨D, hd, hc, hclosed, hi⟩ := large_discrete hs
  have hm := le_aleph0_iff_set_countable.mpr (countable_of_discrete_lindelof
    (hl.of_isClosed_subset hclosed hd) hi)
  rw [hc] at hm
  exact (by simp : ℵ₀ < aleph.{0} 1).not_ge hm

end TopologyByExample.SingularToronto
