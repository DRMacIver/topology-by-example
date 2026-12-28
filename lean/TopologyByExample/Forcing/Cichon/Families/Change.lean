/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Covers

/-!
# Changing witnesses for uncountable minima

Equivalence of upper bounds at infinite ordinals suffices. Any smaller
finite witness would give a countable witness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K : ZFSet.{u}}
variable {P Q : ZFSet.{u} → Prop}

theorem LeastSizeIn.change (h : LeastSizeIn N P K) (hw : omega ∈ K)
    (he : ∀ a ∈ N, IsOrdinal a → omega ⊆ a →
      ((∃ d ∈ N, HasInjectionIn N d a ∧ P d) ↔ ∃ d ∈ N, HasInjectionIn N d a ∧ Q d)) :
    LeastSizeIn N Q K := by
  refine ⟨h.1, h.2.1, (he _ h.1 h.2.1.1 (h.2.1.1.isTransitive _ hw)).mp h.2.2.1, ?_⟩
  intro a ha hq
  have hm := TransitiveModel.trans h.1 ha
  have ho := h.2.1.1.mem ha
  by_cases hi : omega ⊆ a
  · exact h.2.2.2 _ ha ((he _ hm ho hi).mpr hq)
  have hs : a ⊆ omega := by
    rcases IsOrdinal.mem_trichotomous ho isOrdinal_omega with hl | rfl | hg
    · exact isOrdinal_omega.isTransitive _ hl
    · exact fun _ h => h
    · exact (hi (ho.isTransitive _ hg)).elim
  obtain ⟨d, hd, hj, hv⟩ := hq
  have hwN : omega ∈ N := TransitiveModel.omega_mem
  have hi' := hasInjectionIn_trans hd hm hwN hj (hasInjectionIn_of_subset hm hs)
  exact h.2.2.2 _ hw ((he _ hwN isOrdinal_omega fun _ h => h).mpr ⟨d, hd, hi', hv⟩)

end TopologyByExample.Forcing.Reflection
