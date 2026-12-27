/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Surjection

/-!
# The quotient map inside the intermediate model

The entire graph of the Boolean quotient map is a set in the intermediate
model. It acts on codes by taking the regular open hull in the quotient
forcing. It is a surjection onto the codes in that model and preserves
joins of families coded already in the original ground.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

/-- The quotient map on actual codes in the intermediate extension. -/
def quotientGraph : ZFSet.{u} :=
  ZFSet.pairSep (fun s t ↦ t = (i.quotient hG).hull s) Q.regularCodes
    (i.quotient hG).regularCodes

theorem quotientGraph_mem : i.quotientGraph hG ∈ (M.extend P hG).carrier :=
  pairSep_mem (M := (M.extend P hG).carrier) (P := fun s t ↦ t = (i.quotient hG).hull s)
    ((i.quotient hG).delta0_eq_hull 1 0).toDefinable
    (subset_genericExtension P hG.one_mem Q.regularCodes_mem) (i.quotient hG).regularCodes_mem

theorem quotientGraph_pair (a : Q.completion) :
    ZFSet.pair (Q.openCode a.val) ((i.quotient hG).openCode (i.quotientHom hG a).val) ∈
      i.quotientGraph hG :=
  ZFSet.mem_pairSep.mpr ⟨_, Q.mem_regularCodes.mpr ⟨_, a.property, rfl⟩,
    _, (i.quotient hG).mem_regularCodes.mpr ⟨_, (i.quotientHom hG a).property, rfl⟩,
    rfl, (i.quotient hG).openCode_generatedValue _⟩

theorem quotientGraph_surjection :
    IsSurjection Q.regularCodes (i.quotient hG).regularCodes (i.quotientGraph hG) := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro z hz
    obtain ⟨s, hs, t, ht, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩
  · intro s hs
    obtain ⟨a, ha, rfl⟩ := Q.mem_regularCodes.mp hs
    refine ⟨_, i.quotientGraph_pair hG ⟨a, ha⟩, fun t ht ↦ ?_⟩
    obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp ht
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h.trans ((i.quotient hG).openCode_generatedValue _).symm
  · intro t ht
    obtain ⟨b, hb, rfl⟩ := (i.quotient hG).mem_regularCodes.mp ht
    obtain ⟨a, ha⟩ := i.quotientHom_surjective hG ⟨b, hb⟩
    have h := i.quotientGraph_pair hG a
    rw [ha] at h
    exact ⟨_, Q.mem_regularCodes.mpr ⟨_, a.property, rfl⟩, h⟩

theorem quotientGraph_apply (a : Q.completion) :
    apply (i.quotientGraph hG) (Q.openCode a.val) =
      (i.quotient hG).openCode (i.quotientHom hG a).val :=
  apply_eq_of_mem (isFunction_of_isFunc (i.quotientGraph_surjection hG).1)
    (i.quotientGraph_pair hG a)

/-- Joins coded before forcing are preserved by the quotient map. -/
theorem quotientHom_join {S : Set Q.completion} {F : ZFSet.{u}} (hFM : F ∈ M.carrier)
    (hF : ∀ s, s ∈ F ↔ ∃ a ∈ S, Q.openCode a.val = s) :
    ∃ a : Q.completion, IsLUB S a ∧ IsLUB (i.quotientHom hG '' S) (i.quotientHom hG a) := by
  let U : Set Q.Values := Subtype.val '' S
  have hu (s) : s ∈ F ↔ ∃ a ∈ U, Q.openCode a = s := by rw [hF, Set.exists_mem_image]
  let a : Q.completion := ⟨_, sSup_mem_completion hFM hu⟩
  have ha : IsLUB S a := by
    constructor
    · intro b hb
      exact le_sSup (s := U) (Set.mem_image_of_mem _ hb)
    · intro b hb
      change sSup U ≤ b.val
      apply sSup_le
      rintro _ ⟨c, hc, rfl⟩
      exact hb hc
  refine ⟨a, ha, ?_, ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    exact OrderHomClass.mono _ (ha.1 hb)
  intro c hc
  refine le_iff_point.mpr fun H hH hx ↦ ?_
  have hh := (i.point_quotientHom hG hH a).mp hx
  change Q.hits H (sSup U) at hh
  rw [sSup_eq_generatedValue hu,
    (i.generic_of_quotient hG hH).hits_generated (sUnion_mem hFM)] at hh
  obtain ⟨p, hp, h⟩ := hh
  obtain ⟨s, hs, hps⟩ := ZFSet.mem_sUnion.mp h
  obtain ⟨b, hb, rfl⟩ := (hF s).mp hs
  exact OrderHomClass.mono hH.point (hc (Set.mem_image_of_mem _ hb))
    ((i.point_quotientHom hG hH b).mpr ⟨p, hp, hps⟩)

end TopologyByExample.Forcing.CompleteEmbedding
