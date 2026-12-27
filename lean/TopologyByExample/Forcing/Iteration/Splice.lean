/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Antichains and replacement of prefixes in countable support iterations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CSIter

/-- Restricting to a set containing the whole domain leaves a function unchanged. -/
theorem restrict_self {p α : ZFSet.{u}} (hp : IsFunction p) (hs : dom p ⊆ α) :
    restrict p α = p := by
  ext z
  rw [mem_restrict]
  refine ⟨fun h => h.1, fun h => ⟨h, ?_⟩⟩
  obtain ⟨x, y, rfl⟩ := hp.1 z h
  exact ⟨x, hs (mem_dom.mpr ⟨y, h⟩), y, rfl⟩

variable {M : CTM.{u}} {κ δ β : ZFSet.{u}} (S : CSIterSpec M κ)

include S in
/-- A stage outside a given initial segment is at least as long as that segment. -/
theorem ordinal_subset {ξ : ZFSet.{u}} (hδ : δ ∈ insert κ κ) (hξ : ξ ∈ κ)
    (hne : ξ ∉ δ) : δ ⊆ ξ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (csIter_isOrdinal S hδ)
    (S.κ_ord.mem hξ) with h | h | h
  · exact (S.κ_ord.mem hξ).isTransitive _ h
  · exact h ▸ fun _ hx => hx
  exact (hne h).elim

/-- An antichain in an initial segment stays an antichain at later stages. -/
theorem antichain_mono (hδ : δ ∈ insert κ κ) (hβ : β ∈ insert κ κ) (hsub : δ ⊆ β)
    {A : ZFSet.{u}} (ha : (csIterPoset M S hδ).IsAntichain A) :
    (csIterPoset M S hβ).IsAntichain A := by
  refine ⟨fun _ h => csIterP_mono S (csIter_mem_M S hδ) (csIter_mem_M S hβ) hsub (ha.1 h),
    fun a haA b hbA hne hc => ?_⟩
  obtain ⟨w, _, hwa, hwb⟩ := hc
  have hres (c) (hc : c ∈ A) : restrict c δ = c := by
    have hs := (mem_csIterP S hδ).mp (ha.1 hc)
    exact restrict_self hs.2.1 hs.2.2.1
  have h₁ := csIter_le_restrict S hδ hβ hwa
  have h₂ := csIter_le_restrict S hδ hβ hwb
  rw [hres a haA] at h₁
  rw [hres b hbA] at h₂
  exact ha.2 a haA b hbA hne ⟨_, h₁.mem_left, h₁, h₂⟩

section

variable {p r ξ : ZFSet.{u}}

/-- Replacing a prefix preserves the remaining active entries. -/
theorem concat_apply {δ : ZFSet.{u}} (hp : IsFunction p)
    (hf : IsFunction (csIterConcat r δ p)) (hd : ξ ∈ dom p) (hx : ξ ∉ δ) :
    apply (csIterConcat r δ p) ξ = apply p ξ :=
  apply_eq_of_mem hf (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
    ⟨pair_apply_mem hp hd, ξ, _, rfl, hx⟩)))

end

/-- A condition extends a splice as soon as it extends the original condition
and its prefix extends the replacement prefix. -/
theorem le_concat {M : CTM.{u}} {κ δ β p r v : ZFSet.{u}} (S : CSIterSpec M κ)
    (hδ : δ ∈ insert κ κ) (hβ : β ∈ insert κ κ) (hsub : δ ⊆ β)
    (hr : (csIterPoset M S hδ).Le r (restrict p δ))
    (hv : (csIterPoset M S hβ).Le v p) (hvr : (csIterPoset M S hδ).Le (restrict v δ) r) :
    (csIterPoset M S hβ).Le v (csIterConcat r δ p) := by
  obtain ⟨hu, hres, _, _⟩ := csIterConcat_props S hδ hβ hsub hr.mem_left hv.mem_right hr
  have hvS := (mem_csIterP S hβ).mp hv.mem_left
  have hpS := (mem_csIterP S hβ).mp hv.mem_right
  have huS := (mem_csIterP S hβ).mp hu
  have hinit := (csIterPoset_le_iff S hδ).mp hvr
  have htail := (csIterPoset_le_iff S hβ).mp hv
  have hdr (ξ) (hx : ξ ∈ dom (csIterConcat r δ p)) (hd : ξ ∈ δ) : ξ ∈ dom r := by
    rw [← hres, dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hx, hd⟩
  have hdp (ξ) (hx : ξ ∈ dom (csIterConcat r δ p)) (hd : ξ ∉ δ) : ξ ∈ dom p := by
    obtain ⟨σ, hσ⟩ := mem_dom.mp hx
    rcases ZFSet.mem_union.mp hσ with h | h
    · exact (hd (((mem_csIterP S hδ).mp hr.mem_left).2.2.1 (mem_dom.mpr ⟨_, h⟩))).elim
    exact mem_dom.mpr ⟨_, (ZFSet.mem_sep.mp h).1⟩
  have hdom : dom (csIterConcat r δ p) ⊆ dom v := by
    intro ξ hx
    by_cases hd : ξ ∈ δ
    · have hvd := hinit.2.2.1 (hdr ξ hx hd)
      rw [dom_restrict] at hvd
      exact (ZFSet.mem_inter.mp hvd).1
    exact htail.2.2.1 (hdp ξ hx hd)
  refine (csIterPoset_le_iff S hβ).mpr ⟨hv.mem_left, hu, hdom, fun ξ hξβ hx => ?_⟩
  by_cases hd : ξ ∈ δ
  · have h := hinit.2.2.2 ξ hd (hdr ξ hx hd)
    rw [← hres, apply_restrict hvS.2.1 (hdom hx) hd, apply_restrict huS.2.1 hx hd,
      restrict_restrict_of_subset ((csIter_isOrdinal S hδ).isTransitive _ hd)] at h
    exact h
  · rw [concat_apply hpS.2.1 huS.2.1 (hdp ξ hx hd) hd]
    exact htail.2.2.2 ξ hξβ (hdp ξ hx hd)

end CSIter

end TopologyByExample.Forcing
