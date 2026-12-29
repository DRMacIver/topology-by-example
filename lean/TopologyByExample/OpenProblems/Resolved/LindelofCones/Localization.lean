/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Null
public import TopologyByExample.Theorems.BoundedLocalization.RemainderSlaloms
import Mathlib.Data.List.GetD
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Slaloms and bounded localisation

To pass from eventual to everywhere capture, add one entry to each section of a slalom
to handle any prescribed finite initial segment. Conversely a dominating family lets us
apply bounded localisation to the minimum of a function and its eventual bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.ConeSpaces

open Cardinal CardinalCharacteristics Filter

/-- The slalom property implies bounded localisation. -/
theorem SlalomProperty.boundedLocalization (h : SlalomProperty) :
    SetTheory.BoundedLocalization := by
  obtain ⟨S, hs, hf⟩ := h
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ OmegaOne × ℕ) := by
    refine Cardinal.eq.mp ?_
    rw [mk_prod, lift_id, lift_id, mk_omegaOne, mk_nat, mul_aleph0_eq (aleph0_le_aleph 1)]
  let val (c n : ℕ) := ((Encodable.decode (α := List ℕ) c).getD []).getD n 0
  refine ⟨fun n ↦ n + 2, fun _ ↦ ⟨fun ξ n ↦ insert (val (e ξ).2 n) (S (e ξ).1 n),
    fun ξ n ↦ Finset.card_insert_le _ _ |>.trans (Nat.succ_le_succ (hs _ n)), fun f _ ↦ ?_⟩⟩
  obtain ⟨ξ, hξ⟩ := hf f
  obtain ⟨k, hk⟩ := eventually_atTop.mp hξ
  refine ⟨e.symm (ξ, Encodable.encode ((List.range k).map f)), fun n ↦ ?_⟩
  simp only [e.apply_symm_apply, Finset.mem_insert]
  rcases lt_or_ge n k with hn | hn
  · left
    simp only [val, Encodable.encodek, Option.getD_some]
    rw [List.getD_eq_getElem _ _ (by simpa using hn), List.getElem_map, List.getElem_range]
  · exact .inr (hk n hn)

/-- With a dominating family of size `ℵ₁`, bounded localisation implies the slalom property. -/
theorem slalomProperty_of_boundedLocalization (h : SetTheory.BoundedLocalization)
    (hd : dominatingNumber = ℵ₁) : SlalomProperty := by
  obtain ⟨D, hD, hc⟩ := exists_dominating_cardinal_eq
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ D × OmegaOne) := by
    refine Cardinal.eq.mp ?_
    rw [mk_prod, lift_id, lift_id, mk_omegaOne, hc, hd, mul_eq_self (aleph0_le_aleph 1)]
  obtain ⟨w, hw⟩ := h
  choose S hs hf using hw
  refine slalomProperty_of_width w (fun a ↦ S (e a.1).1.val (e a.1).2)
    (fun a n ↦ hs _ _ n) fun f ↦ ?_
  obtain ⟨g, hg, hfg⟩ := hD f
  obtain ⟨ξ, hξ⟩ := hf g (fun n ↦ min (f n) (g n)) fun n ↦ min_le_right _ _
  refine ⟨(e.symm (⟨g, hg⟩, ξ), 0), hfg.mono fun n hn ↦ ?_⟩
  simpa only [e.apply_symm_apply, min_eq_left hn] using hξ n

end TopologyByExample.ConeSpaces

assert_standard_axioms TopologyByExample.ConeSpaces.SlalomProperty.boundedLocalization
assert_standard_axioms TopologyByExample.ConeSpaces.slalomProperty_of_boundedLocalization
