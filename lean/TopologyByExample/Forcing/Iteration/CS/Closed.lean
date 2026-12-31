/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Extension
public import TopologyByExample.Forcing.Iteration.CS.ClosedBounds
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closed iterations and their quotients

A countable support iteration of countably closed forcings is countably closed.
Over each intermediate model its quotient is countably closed as well.
A sequence of quotient conditions already belongs to the ground model,
and the generic filter on the initial segment contains a common lower
bound of its projections. We extend this lower bound while preserving
the projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel NoNewReals

variable {M : CTM.{u}} {κ β : ZFSet.{u}} {S : CSIterSpec M κ} {G K : Set ZFSet.{u}}

/-- Every stage of a countable support iteration of countably closed orders is
countably closed, including the final stage. -/
theorem Supplies.countablyClosed (h : Supplies S fun N Q ↦ IsCountablyClosedIn N.carrier Q)
    (hβ : β ∈ insert κ κ) : IsCountablyClosedIn M.carrier (csIterPoset M S hβ) := by
  let P := csIterPoset M S hβ
  rw [isCountablyClosedIn_iff_funsIn]
  intro f hf hd
  obtain ⟨hf, hu⟩ := (mem_funsIn omega_mem P.P_mem).mp hf
  have hsub : P.P ⊆ (full S).P := fun _ hp ↦ ((mem_stage hβ).mp hp).1
  have he {n} (hn : n ∈ ZFSet.omega) := ((mem_stage hβ).mp (apply_mem_codomain hu hn)).2
  have hd' (n) (hn : n ∈ ZFSet.omega) : (full S).Le (apply f (insert n n)) (apply f n) :=
    (le_stage hβ ((mem_stage hβ).mp (hd n hn).mem_left).2 (he hn)).mp (hd n hn)
  have h0 : ∅ ∈ insert κ κ := ZFSet.mem_insert_iff.mpr
    ((ZFSet.isOrdinal_empty.subset_iff_eq_or_mem S.κ_ord).mp (ZFSet.empty_subset κ))
  let R := csIterPoset M S h0
  have hb (n) (_ : n ∈ ZFSet.omega) : R.Le R.one (restrict (apply f n) ∅) := by
    rw [restrict_empty_right]
    exact .refl R.one_mem_P
  obtain ⟨q, hq, -, hl⟩ := Closed.lower_projecting h hf (isFunc_mono_right hu hsub)
    hd' h0 R.one_mem_P hb
  refine ⟨restrict q β, (mem_stage hβ).mpr ⟨restrict_mem_P hβ hq, dom_restrict_subset⟩,
    fun n hn ↦ ?_⟩
  exact (le_stage hβ dom_restrict_subset (he hn)).mpr (restrict_le_of_dom hβ (hl n hn) (he hn))

/-- In the quotient over a generic initial segment, a condition survives exactly when
its projection is in the generic filter. -/
theorem mem_csIter_quotient (hβ : β ∈ insert κ κ) (hk : IsGeneric (csIterPoset M S hβ) K)
    {q : ZFSet.{u}} :
    let i := csIterInclEmbedding M S hβ (ZFSet.mem_insert κ κ) (csIter_subset_kappa S hβ)
    q ∈ (i.quotient hk).P ↔ q ∈ (full S).P ∧ restrict q β ∈ K := by
  let P := csIterPoset M S hβ
  let i := csIterInclEmbedding M S hβ (ZFSet.mem_insert κ κ) (csIter_subset_kappa S hβ)
  have ha {p} (hp : p ∈ P.P) : apply i.fn p = p := by
    have hmem : ZFSet.pair p p ∈ csIterInclFn M S β κ :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ((mem_stage hβ).mp hp).1⟩, p, hp, rfl⟩
    exact apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hmem
  constructor
  · intro hq
    have hp := ((i.mem_quotient hk).mp hq).1
    have hr : restrict q β ∈ P.P :=
      (mem_stage hβ).mpr ⟨restrict_mem_P hβ hp, dom_restrict_subset⟩
    refine ⟨hp, (i.mem_quotientSet_apply_iff hk hr).mp ?_⟩
    rw [ha hr]
    exact i.quotientSet_upward hk hq (le_restrict hβ hp)
  · rintro ⟨hq, hr⟩
    refine (i.mem_quotientSet_iff_reduces hk).mpr ⟨_, hr, hk.subset hr, fun r hR hle ↦ ?_⟩
    rw [ha hR]
    have hd := ((mem_stage hβ).mp hR).2
    obtain ⟨hm, -, hq', hr'⟩ := splice_spec hβ hq hd (S := S)
      ((le_stage hβ hd dom_restrict_subset).mp hle)
    exact ⟨_, hm, hr', hq'⟩

/-- The canonical quotient after any stage is countably closed in the intermediate model. -/
theorem Supplies.closed_quotient (h : Supplies S fun N Q ↦ IsCountablyClosedIn N.carrier Q)
    (hβ : β ∈ insert κ κ) (hk : IsGeneric (csIterPoset M S hβ) K) :
    let i := csIterInclEmbedding M S hβ (ZFSet.mem_insert κ κ) (csIter_subset_kappa S hβ)
    IsCountablyClosedIn (M.extend _ hk).carrier (i.quotient hk) := by
  let P := csIterPoset M S hβ
  intro i
  have hc := h.countablyClosed hβ
  have hdist := hc.closedBelow.distributive aleph1In_mem isOrdinal_aleph1In omega_mem_aleph1In
  rw [isCountablyClosedIn_iff_funsIn]
  intro f hf hd
  obtain ⟨hf, hu⟩ := (mem_funsIn omega_mem (i.quotient hk).P_mem).mp hf
  have hs : (i.quotient hk).P ⊆ (full S).P := fun _ hp ↦ ((i.mem_quotient hk).mp hp).1
  have hfu := isFunc_mono_right hu hs
  have hfm := hdist.mem omega_mem hk (full S).P_mem hf hfu
  have he (n) (hn : n ∈ ZFSet.omega) : restrict (apply f n) β ∈ K :=
    ((mem_csIter_quotient hβ hk).mp (apply_mem_codomain hu hn)).2
  have hβM := csIter_mem_M S hβ
  have hL := P.le_mem
  obtain ⟨r, hr, hl⟩ := hdist.settled_in_generic omega_mem hk
    (R := fun n p ↦ P.Le p (restrict (apply f n) β)) (by unfold ForcingPoset.Le; zfdef)
    (fun _ _ _ _ _ _ hle h' ↦ hle.trans h')
    (fun n hn ↦ ⟨_, he n hn, .refl (hk.subset (he n hn))⟩)
  obtain ⟨q, hq, hres, hb⟩ := Closed.lower_projecting h hfm hfu
    (fun n hn ↦ ((i.quotient_le_iff hk).mp (hd n hn)).2) hβ (hk.subset hr) hl
  have hq' := (mem_csIter_quotient hβ hk).mpr ⟨hq, hres.symm ▸ hr⟩
  exact ⟨q, hq', fun n hn ↦ (i.quotient_le_iff hk).mpr ⟨hq', hb n hn⟩⟩

/-- The final generic extension is a countably closed extension of each stage. -/
theorem Supplies.closed_tail (h : Supplies S fun N Q ↦ IsCountablyClosedIn N.carrier Q)
    (hβ : β ∈ insert κ κ) (hg : IsGeneric (full S) G) :
    let N := M.extend _ (csIter_generic_restrict S hβ (ZFSet.mem_insert κ κ)
      (csIter_subset_kappa S hβ) hg)
    ∃ Q : ForcingPoset N.carrier, IsCountablyClosedIn N.carrier Q ∧
      ∃ K, ∃ hk : IsGeneric Q K, (N.extend Q hk).carrier = (M.extend _ hg).carrier := by
  let i := csIterInclEmbedding M S hβ (ZFSet.mem_insert κ κ) (csIter_subset_kappa S hβ)
  have hk := csIter_generic_restrict S hβ (ZFSet.mem_insert κ κ) (csIter_subset_kappa S hβ) hg
  let t := i.quotientStepOfEq hk hg (csIterInclEmbedding_preimage S hβ
    (ZFSet.mem_insert κ κ) (csIter_subset_kappa S hβ))
  exact ⟨t.poset, h.closed_quotient hβ hk, t.filter, t.generic, congrArg CTM.carrier t.endpoint⟩

end TopologyByExample.Forcing.ProperIteration
