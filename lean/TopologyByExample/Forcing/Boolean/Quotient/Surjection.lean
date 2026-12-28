/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Boolean
public import TopologyByExample.Forcing.Boolean.Quotient.Image
public import TopologyByExample.Forcing.Boolean.Quotient.Projection

/-!
# Every new quotient value is represented by an old value

Read a regular open of the quotient using a ground relation. Generate
a regular open of the large forcing from all simultaneous witnesses
for its labels. A generic for the quotient meets these witnesses exactly
when it meets the prescribed regular open. Thus the latter is the
image of the ground value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- Surjectivity onto the actual completion inside the intermediate model. -/
theorem quotientHom_surjective : Function.Surjective (i.quotientHom hG) := by
  intro b
  have hb : (i.quotient hG).openCode b.val ∈ (M.extend P hG).carrier := b.property
  obtain ⟨R, hR, he⟩ := exists_readRelation hG Q.P_mem hb
  let T := ZFSet.sep (fun r ↦ ∃ x ∈ Q.P, i.Witnesses R x r) Q.P
  have ht : T ∈ M.carrier :=
    sep_mem_of_definable (P := fun r ↦ ∃ x ∈ Q.P, i.Witnesses R x r)
      (Delta0Pred.bex_const trans Q.P_mem (i.delta0_witnesses hR 0 1)).toDefinable Q.P_mem
  let a : Q.completion := ⟨_, Q.generatedValue_mem ht⟩
  refine ⟨a, eq_of_point fun H hH ↦ ?_⟩
  have hk := i.generic_of_quotient hG hH
  rw [i.point_quotientHom hG hH, hH.point_apply]
  refine (hk.hits_generated ht).trans ?_
  constructor
  · rintro ⟨r, hr, hrT⟩
    obtain ⟨-, x, hx, hw⟩ := ZFSet.mem_sep.mp hrT
    have h := hw.read hG (hH.subset hr)
    rw [he] at h
    exact ⟨x, hk.upward hr hx hw.1, (ZFSet.mem_inter.mp h).2⟩
  · rintro ⟨x, hx, hxb⟩
    have h : x ∈ P.readRelation G Q.P R := he.symm ▸ ZFSet.mem_inter.mpr ⟨hk.subset hx, hxb⟩
    obtain ⟨-, p, hp, hpx⟩ := (mem_readRelation hG.subset).mp h
    have hpH : p ∈ i.preimage H := (i.preimage_of_quotient hG hH).symm ▸ hp
    obtain ⟨r, hr, hrx, hrp⟩ := hk.directed hx hpH.2
    exact ⟨r, hr, ZFSet.mem_sep.mpr ⟨hk.subset hr, x, hk.subset hx,
      hrx, p, hG.subset hp, hpx, hrp⟩⟩

theorem quotientHom_ne_bot_iff_exists (a : Q.completion) :
    i.quotientHom hG a ≠ ⊥ ↔ ∃ q ∈ (i.quotient hG).P, q ∈ Q.openCode a.val := by
  constructor
  · intro h
    by_contra hn
    apply h
    apply eq_of_point
    intro H hH
    rw [i.point_quotientHom hG hH, map_bot]
    exact iff_false_intro fun ⟨q, hq, hqa⟩ ↦ hn ⟨q, hH.subset hq, hqa⟩
  · rintro ⟨q, hq, hqa⟩ he
    obtain ⟨H, hH, hqH⟩ := exists_generic (M.extend P hG) (i.quotient hG) hq
    have hh := (i.point_quotientHom hG hH a).mpr ⟨q, hqH, hqa⟩
    rw [he, map_bot] at hh
    exact hh

theorem mem_booleanQuotient_iff (a : Q.completion) :
    Q.openCode a.val ∈ (i.booleanQuotient hG).P ↔ hG.point (i.internalRetract a) := by
  change Q.openCode a.val ∈ (Q.booleanEmbedding.comp i).quotientSet G ↔ _
  rw [(Q.booleanEmbedding.comp i).mem_quotientSet_iff_reduces hG]
  simp only [i.reduces_boolean_iff_mem_retract a.property]
  rfl

theorem quotientHom_ne_bot_iff (a : Q.completion) :
    i.quotientHom hG a ≠ ⊥ ↔ hG.point (i.internalRetract a) := by
  rw [← i.mem_booleanQuotient_iff hG, i.quotientHom_ne_bot_iff_exists hG]
  let j := Q.booleanEmbedding.comp i
  constructor
  · rintro ⟨q, hq, hqa⟩
    have hne : a.val ≠ ⊥ := by
      intro h
      rw [h, openCode_bot] at hqa
      exact ZFSet.notMem_empty _ hqa
    have hs := Q.mem_positive.mpr ⟨_, a.property, hne, rfl⟩
    refine j.quotientSet_upward hG ((i.toBooleanQuotient hG).apply_mem_P hq) ?_
    rw [i.toBooleanQuotient_apply hG hq]
    exact (basicOpen_le_iff ((i.mem_quotient hG).mp hq).1 hs).mpr hqa
  · intro ha
    obtain ⟨q, hq, hle⟩ := i.toBooleanQuotient_dense hG _ ha
    have h := ((j.quotient_le_iff hG).mp hle).2
    rw [i.toBooleanQuotient_apply hG hq] at h
    exact ⟨q, hq, (basicOpen_le_iff ((i.mem_quotient hG).mp hq).1 h.mem_right).mp h⟩

end TopologyByExample.Forcing.CompleteEmbedding
