/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.RandomGuess.Coordinate

/-!
# Largest conditions in a submodel

An elementary submodel which contains the set of conditions and the order of a poset contains some
largest condition. So results about generic extensions of the submodel do not need the hypothesis
that the distinguished largest condition belongs to the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PPointLimit PartitionTight RandomGuess

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {T : TestSystem.{u}} {G : Set ZFSet.{u}}
  {θ N R q x : ZFSet.{u}}

/-- The submodel contains a largest condition. -/
private theorem exists_largest (hm : Model M.carrier θ N) (hQ : Has N Q) :
    ∃ o ∈ N, o ∈ Q.P ∧ ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le := by
  have hne : ∃ a, a ∈ N := ⟨_, hQ.carrier⟩
  have hP := hQ.carrier
  have hl := hQ.order
  have h : ZFSet.sep (fun o ↦ ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le) Q.P ∈ N :=
    sep_mem_model hm hP (by bdef hne)
  obtain ⟨o, h1, h2⟩ := hm.pick h ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, fun p ↦ Q.le_one p⟩⟩
  exact ⟨o, h1, ZFSet.mem_sep.mp h2⟩

/-- The submodel is contained in its generic extension. -/
theorem sub_extend' (hm : Model M.carrier θ N) (hQ : Has N Q) (hG : IsGeneric Q G) (hx : x ∈ N) :
    x ∈ genericSubmodel Q N G := by
  obtain ⟨o, h1, h2, h3⟩ := exists_largest hm hQ
  exact sub_extend hm h1 (hG.upward hG.one_mem h2 (h3 _ Q.one_mem_P)) hG hx

/-- The generic set belongs to the generic extension of the submodel. -/
theorem exists_genericSet (hm : Model M.carrier θ N) (hQ : Has N Q) (hG : IsGeneric Q G) :
    ∃ Γ ∈ genericSubmodel Q N G, ∀ {x}, x ∈ Γ ↔ x ∈ G := by
  obtain ⟨o, h1, h2, h3⟩ := exists_largest hm hQ
  exact ⟨_, genericSet_extend hm h1 (hG.upward hG.one_mem h2 (h3 _ Q.one_mem_P)) hQ.carrier hG,
    mem_genericSet hG.subset⟩

/-- The poset with another largest condition. -/
private def withOne (Q : ForcingPoset M.carrier) (o : ZFSet.{u}) (ho : o ∈ Q.P)
    (h : ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le) : ForcingPoset M.carrier :=
  { Q with one := o, one_mem := trans Q.P_mem ho, one_mem_P := ho, le_one := h }

/-- **Good conditions make the extension of the submodel good.** -/
theorem goodR_of_goodAt' (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ) (hQ : Has N Q)
    (hT : T.Mem N) (hTI : T.IsIn M.carrier) (hR : R ∈ N) (htr : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K)
    (hq : IsNGenericIn M.carrier Q N q) (hgood : GoodAt T R Q N q) (hG : IsGeneric Q G)
    (hqG : q ∈ G) : GoodR T R (genericSubmodel Q N G) := by
  obtain ⟨o, h1, h2, h3⟩ := exists_largest hm hQ
  let Q' := withOne Q o h2 h3
  have hG' : IsGeneric Q' G := ⟨⟨hG.subset, hG.upward hG.one_mem h2 (h3 _ Q.one_mem_P), hG.upward,
    hG.directed⟩, hG.meets_dense⟩
  have he : genericSubmodel Q' N G = genericSubmodel Q N G := ZFSet.ext fun x ↦
    (mem_genericSubmodel_iff Q' hG'.one_mem).trans (mem_genericSubmodel_iff Q hG.one_mem).symm
  rw [← he]
  exact goodR_of_goodAt (P := Q') hm hpow ⟨hQ.carrier, hQ.order⟩ h1 hT hTI hR htr hq
    ⟨fun ρ hρ H hH h ↦ hgood.avoid ρ hρ H hH ⟨h.sub, h.down, h.unique, h.small, h.dense⟩,
      fun t ht h ↦ hgood.catch_ t ht ⟨h.sub, h.down, h.unique, h.small, h.dense⟩⟩ hG' hqG

end TopologyByExample.Forcing.MeasuredModel
