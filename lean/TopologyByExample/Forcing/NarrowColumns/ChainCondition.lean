/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.Quotient
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The countable chain condition for a quotient

Given an antichain in the intermediate model, mark a condition of the
original order with a member of the antichain it extends, provided its
projection decides that membership. Below a fixed condition in the
generic, compatible conditions must have the same mark. A countable
maximal antichain among the marked conditions therefore suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns.Restriction

open TransitiveModel

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {e : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- A quotient by restriction of a ccc order is ccc in the intermediate model. -/
theorem hasCCC_quotient (h : Restriction P Q e) (hK : IsGeneric Q K)
    (hcc : HasCCC M.carrier P) : HasCCC (M.extend Q hK).carrier (h.quotient hK) := by
  intro A hA ha
  have hP := P.P_mem
  have hPl := P.le_mem
  have hQ := Q.P_mem
  have hQl := Q.le_mem
  have he := h.mem
  obtain ⟨E, hE, hm, hE'⟩ := exists_decisions M Q hK hA hP
  let Bad (s : ZFSet.{u}) := ∃ r ∈ P.P, restrict r e = s ∧
    ∃ x ∈ P.P, ∃ y ∈ P.P, x ≠ y ∧ P.Le r x ∧ P.Le r y ∧
      ZFSet.pair s x ∈ E ∧ ZFSet.pair s y ∈ E
  have hB : Definable1 M.carrier Bad := by unfold Bad ForcingPoset.Le; zfdef
  obtain ⟨s, hs, hgood⟩ : ∃ s ∈ K, ∀ t ∈ Q.P, Q.Le t s → ¬ Bad t := by
    obtain ⟨s, hs, hb | hg, -⟩ := hK.meets_definable_denseBelow hK.one_mem
      (Q := fun s ↦ Bad s ∨ ∀ t ∈ Q.P, ZFSet.pair t s ∈ Q.le → ¬ Bad t)
      (by zfdef [hB]) fun p hp _ ↦ by
        by_cases h : ∃ t ∈ Q.P, Q.Le t p ∧ Bad t
        · obtain ⟨t, ht, htp, hb⟩ := h
          exact ⟨t, ht, htp, .inl hb⟩
        · exact ⟨p, hp, Q.le_refl _ hp, .inr fun t ht htp hb ↦ h ⟨t, ht, htp, hb⟩⟩
    · obtain ⟨r, hr, rfl, x, hx, y, hy, hne, hrx, hry, hEx, hEy⟩ := hb
      have hr' : r ∈ (h.quotient hK).P := (h.mem_quotient hK).mpr ⟨hr, hs⟩
      have hx' := (hE' _ hx).mpr ⟨_, hs, hEx⟩
      have hy' := (hE' _ hy).mpr ⟨_, hs, hEy⟩
      exact (ha.2 x hx' y hy' hne ⟨r, hr', (h.quotient_le hK).mpr ⟨hr', ha.1 hx', hrx⟩,
        (h.quotient_le hK).mpr ⟨hr', ha.1 hy', hry⟩⟩).elim
    · exact ⟨s, hs, hg⟩
  let Mark (r x : ZFSet.{u}) := Q.Le (restrict r e) s ∧ P.Le r x ∧
    ZFSet.pair (restrict r e) x ∈ E
  have hsM := trans hQ (hK.subset hs)
  have hd : Definable2 M.carrier Mark := by unfold Mark ForcingPoset.Le; zfdef
  have unique {r t x y} (hr : Mark r x) (ht : Mark t y) (hc : P.Compat r t) : x = y := by
    obtain ⟨u, hu, hur, hut⟩ := hc
    by_contra hne
    exact hgood _ (h.res hu) ((h.mono hur).trans hr.1) ⟨u, hu, rfl, x, hr.2.1.mem_right,
      y, ht.2.1.mem_right, hne, hur.trans hr.2.1, hut.trans ht.2.1,
      hm _ _ _ (h.mono hur) hr.2.2, hm _ _ _ (h.mono hut) ht.2.2⟩
  let D := ZFSet.sep (fun r ↦ ∃ x ∈ P.P, Mark r x) P.P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef [hd]) hP
  obtain ⟨B, hb, hBD, hmax⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
  obtain ⟨hBM, hBa⟩ := (mem_antichainsIn P).mp hb
  let C := ZFSet.sep (fun x ↦ ∃ b ∈ B, Mark b x) P.P
  have hC : C ∈ M.carrier := sep_mem_of_definable (by zfdef [hd]) hP
  have hc : IsCountableIn M.carrier C := SouslinPair.countable_of_relation hC hBM (hcc _ hBM hBa)
    (R := fun x b ↦ Mark b x) (by zfdef [hd]) (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2)
    fun _ _ _ _ b hb h₁ h₂ ↦ unique h₁ h₂ (.refl (hBa.1 hb))
  have hsub : M.carrier ⊆ (M.extend Q hK).carrier := subset_genericExtension Q hK.one_mem
  refine isCountableIn_of_subset hA (hsub hC) (fun x hx ↦ ?_) ?_
  · obtain ⟨hxP, hxK⟩ := (h.mem_quotient hK).mp (ha.1 hx)
    obtain ⟨p, hp, hpE⟩ := (hE' _ hxP).mp hx
    obtain ⟨q, hq, hqp, hqs⟩ := hK.directed hp hs
    obtain ⟨t, -, htq, htx⟩ := hK.directed hq hxK
    obtain ⟨r, hr, hrx, hre⟩ := h.lift hxP htx
    have hr' : Mark r x := by
      unfold Mark
      rw [hre]
      exact ⟨htq.trans hqs, hrx, hm _ _ _ (htq.trans hqp) hpE⟩
    obtain ⟨b, hb, hrb⟩ := hmax r (ZFSet.mem_sep.mpr ⟨hr, x, hxP, hr'⟩)
    obtain ⟨-, y, -, hby⟩ := ZFSet.mem_sep.mp (hBD hb)
    exact ZFSet.mem_sep.mpr ⟨hxP, b, hb, (unique hr' hby hrb).symm ▸ hby⟩
  · obtain ⟨f, hf, hi⟩ := hc
    exact ⟨f, hsub hf, hi⟩

end TopologyByExample.Forcing.SplittingColumns.Restriction
