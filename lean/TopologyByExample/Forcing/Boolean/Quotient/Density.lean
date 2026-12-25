/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Quotient.Poset

/-!
# Ground dense sets remain dense in the quotient

A definable family having a member below every image from the generic
has a surviving member. Apply this to a dense set below a surviving
condition. It follows that any quotient generic is already generic
for the full forcing, and its pullback is the given first generic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
  {G H : Set ZFSet.{u}} (hG : IsGeneric P G) {q D : ZFSet.{u}}

theorem exists_quotient_of_refinements {F : ZFSet.{u} → Prop} (hF : Definable1 M.carrier F)
    (h : ∀ p ∈ G, ∃ q ∈ Q.P, Q.Le q (apply i.fn p) ∧ F q) :
    ∃ q ∈ (i.quotient hG).P, F q := by
  have hd : Definable1 M.carrier (fun p ↦ ∃ q ∈ Q.P, i.Reduces p q ∧ F q) :=
    DefinablePred.bex_const trans Q.P_mem ((i.delta0_reduces 1 0).toDefinable.and hF)
  obtain ⟨p, hp, q, -, hr, hq⟩ := hG.meets_of_refinements hd fun p hp ↦ by
    obtain ⟨q, hq, hqp, hFq⟩ := h p hp
    obtain ⟨s, hs, hsp, hred⟩ := i.exists_reduction_of_le (hG.subset hp) hqp
    exact ⟨s, hs, hsp, q, hq, hred, hFq⟩
  exact ⟨q, (i.mem_quotientSet_iff_reduces hG).mpr ⟨p, hp, hr⟩, hq⟩

/-- A single member of the first generic excludes a definable family
missing the quotient. -/
theorem quotient_exclude {F : ZFSet.{u} → Prop} (hF : Definable1 M.carrier F)
    (h : ∀ q ∈ (i.quotient hG).P, ¬ F q) :
    ∃ p ∈ G, ∀ q, Q.Le q (apply i.fn p) → ¬ F q := by
  by_contra! hn
  obtain ⟨q, hq, hf⟩ := i.exists_quotient_of_refinements hG hF fun p hp ↦ by
    obtain ⟨q, hle, hf⟩ := hn p hp
    exact ⟨q, hle.mem_left, hle, hf⟩
  exact h q hq hf

theorem quotient_meets_ground (hq : q ∈ (i.quotient hG).P) (hD : D ∈ M.carrier)
    (hd : Q.IsDenseBelow q D) : ∃ d ∈ D, (i.quotient hG).Le d q := by
  obtain ⟨hqQ, hc⟩ := (i.mem_quotient hG).mp hq
  have hF : Definable1 M.carrier (fun d ↦ Q.Le d q ∧ d ∈ D) :=
    (((Q.delta0_le 1 0).spec (trans Q.P_mem hqQ)).and (Delta0Pred.mem_const hD 0)).toDefinable
  obtain ⟨d, hqD, hdq, hdD⟩ := i.exists_quotient_of_refinements hG hF fun p hp ↦ by
    obtain ⟨r, hr, hrp, hrq⟩ := hc p hp
    obtain ⟨d, hdD, hdr⟩ := hd r hr hrq
    exact ⟨d, hdr.mem_left, hdr.trans hrp, hdr.trans hrq, hdD⟩
  exact ⟨d, hdD, (i.quotient_le_iff hG).mpr ⟨hqD, hdq⟩⟩

theorem quotient_dense (hD : D ∈ M.carrier) (hd : Q.IsDense D) :
    (i.quotient hG).IsDense D :=
  fun _ hq ↦ i.quotient_meets_ground hG hq hD (hd.denseBelow _)

theorem generic_of_quotient (hH : IsGeneric (i.quotient hG) H) : IsGeneric Q H where
  subset := fun _ h ↦ ((i.mem_quotient hG).mp (hH.subset h)).1
  one_mem := hH.one_mem
  upward := fun _ _ h _ hle ↦ hH.upward h (i.quotientSet_upward hG (hH.subset h) hle)
    ((i.quotient_le_iff hG).mpr ⟨hH.subset h, hle⟩)
  directed := by
    intro p q hp hq
    obtain ⟨r, hr, hrp, hrq⟩ := hH.directed hp hq
    exact ⟨r, hr, ((i.quotient_le_iff hG).mp hrp).2, ((i.quotient_le_iff hG).mp hrq).2⟩
  meets_dense := fun D hD hd ↦ hH.meets_dense D (subset_genericExtension P hG.one_mem hD)
    (i.quotient_dense hG hD hd)

theorem preimage_of_quotient (hH : IsGeneric (i.quotient hG) H) : i.preimage H = G := by
  apply (i.preimage_isGeneric (i.generic_of_quotient hG hH)).eq_of_subset_filter hG.toIsFilter
  exact fun _ h ↦ (i.mem_quotientSet_apply_iff hG h.1).mp (hH.subset h.2)

end TopologyByExample.Forcing.CompleteEmbedding
