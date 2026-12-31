/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Bounded
public import TopologyByExample.Forcing.LabelCovers.Choice
public import TopologyByExample.Forcing.LabelCovers.Poset

/-!
# Conditions extending a prescribed root

Fix the part of a condition below a countable ordinal. The petals attached to this root
are the finite sets which, together with the root, extend a term of the list of conditions.
A simultaneous bound for the projection test can be found for all roots below the ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {R B H n f J p r α δ b : ZFSet.{u}}

/-- A petal which together with `r` extends the condition with index `j`. -/
def Attached (V : Set ZFSet.{u}) [TransitiveModel V] (R p r j s : ZFSet.{u}) : Prop :=
  r ∪ s ∈ FreePoset.freeParts V R ∧ apply p j ⊆ r ∪ s

theorem def_attached (hR : R ∈ V) (hp : p ∈ V) : Definable3 V (Attached V R p) := by
  have hx := FreePoset.freeParts_mem hR
  unfold Attached
  zfdef

private theorem def_bound (hR : R ∈ V) (hB : B ∈ V) (hH : H ∈ V)
    (hn : n ∈ V) (hJ : J ∈ V) (hf : f ∈ V) (hp : p ∈ V) :
    Definable3 V fun r k β ↦ Bound V R B H n J f k (Attached V R p r) β := by
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  have hX := funsIn_mem hn hB
  have hpr := def_approx hH hn
  have ha := def_attached hR hp
  have hd := def_agree hH hn
  have hm := def_misses hR
  have hb := definable_hasBijectionIn (V := V)
  unfold Bound high Projects ProjectsAt
  zfdef [hpr, ha, hd, hm, hb]

/-- A countable ordinal which bounds the choices for every root it contains. -/
theorem Dense.attachment_bound (h : Dense V B H n) (hR : R ∈ V) (ht : Blocks V R)
    (hB : B ∈ V) (hH : H ∈ V) (hn : n ∈ V) (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    (hf : f ∈ V) (hp : p ∈ V) (hα : α ∈ aleph1In V) :
    ∃ δ ∈ aleph1In V, α ∈ δ ∧ ∀ r ∈ finSubsetsIn V (aleph1In V), r ⊆ δ →
      ∀ k ∈ ZFSet.omega, ∃ η ∈ δ, Bound V R B H n J f k (Attached V R p r) η := by
  have ha := def_attached hR hp
  refine closed_over_fin hα (def_bound hR hB hH hn hJ hf hp) fun r hr k hk ↦ ?_
  have hrV := mem_of_mem_finSubsetsIn aleph1In_mem hr
  exact h.bound hR ht hB hH hn hJ hs hf hk (by zfdef [ha])

/-- For a fixed tuple, a common cutoff for the agreement tests at all the roots. -/
theorem attachment_cutoff (hR : R ∈ V) (hH : H ∈ V) (hn : n ∈ V) (hJ : J ∈ V)
    (hf : f ∈ V) (hp : p ∈ V) (hδ : δ ∈ aleph1In V) (hb : b ∈ V) :
    ∃ ξ ∈ aleph1In V, δ ∈ ξ ∧ ∀ r ∈ finSubsetsIn V (aleph1In V), r ⊆ δ →
      Projects V R H n J f (Attached V R p r) δ b →
      ProjectsAt V R H n J f (Attached V R p r) δ b ξ := by
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  have hδV := trans aleph1In_mem hδ
  have ha := def_attached hR hp
  have hd := def_agree hH hn
  have hm := def_misses hR
  let Q (r θ : ZFSet.{u}) := ProjectsAt V R H n J f (Attached V R p r) δ b θ
  have hQ : Definable2 V Q := by unfold Q ProjectsAt; zfdef [ha, hd, hm]
  obtain ⟨β, hβ, hw⟩ := bound_over_fin hδ
    (Q := fun r _ θ ↦ (∃ η ∈ aleph1In V, Q r η) → Q r θ)
    (by zfdef [hQ]) fun r _ _ _ _ ↦ by
      by_cases he : ∃ η ∈ aleph1In V, Q r η
      · obtain ⟨η, hη, hq⟩ := he
        exact ⟨η, hη, fun _ ↦ hq⟩
      exact ⟨_, zero_mem_aleph1, fun h ↦ (he h).elim⟩
  obtain ⟨ξ, hξ, hδξ, hβξ⟩ := bound_pair hδ hβ
  refine ⟨ξ, hξ, hδξ, fun r hr hrs hproj F hF D hD he ↦ ?_⟩
  obtain ⟨θ, hθ, hh⟩ := hw r hr hrs ∅ ZFSet.omega_zero
  exact hh hproj F hF D hD fun d hd hx ↦
    he d hd (mem_aleph1In_trans hξ hx (mem_aleph1In_trans hξ hθ hβξ))

end TopologyByExample.Forcing.LabelCovers
