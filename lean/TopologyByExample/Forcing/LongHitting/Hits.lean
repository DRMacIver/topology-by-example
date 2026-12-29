/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongHitting.Possible
import TopologyByExample.Forcing.Cardinals.Finite

/-!
# From the approximations to a hit at a limit

Suppose an old set misses a set named at the limit. A condition in the generic filter
then rules out all common members of their two tables. Bound its finite support by an
intermediate stage. A hit on that approximation would allow us to amalgamate the
witnesses with the condition, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

open IndependentSplitting

namespace Schedule

variable {M : CTM.{u}} {B α β δ p q r D A X : ZFSet.{u}} (s : Schedule M B)
  {G : Set ZFSet.{u}} (hG : IsGeneric s.poset G)

include hG in
/-- Amalgamate the witnesses from the earlier filter with a condition above it. -/
private theorem amalgamate (hβ : β ∈ (frame M).L) (hd : δ ∈ β)
    (hp : p ∈ (frame M).res G δ) (hr : r ∈ (frame M).res G δ)
    (hq : q ∈ (frame M).conds β) (hg : restrict q δ ∈ (frame M).res G δ) :
    ∃ v ∈ (s.part hβ).P, (s.part hβ).Le v p ∧ (s.part hβ).Le v r ∧ (s.part hβ).Le v q := by
  let I := frame M
  have hδ := I.L_ord.isTransitive.mem_trans hd hβ
  have hs := (I.L_ord.mem hβ).isTransitive _ hd
  have hd' := ZFSet.mem_insert_of_mem I.L hδ
  have hb' := ZFSet.mem_insert_of_mem I.L hβ
  have hK := s.generic hG hδ
  obtain ⟨t, ht, htp, htr⟩ := hK.directed hp hr
  obtain ⟨u, hu, hut, huq⟩ := hK.directed ht hg
  have hu' := hK.subset hu
  obtain ⟨hv, _, hvu, hvq⟩ := I.iter_compat_of_le_restrict hb' hd' hs hq hu' huq
  refine ⟨_, hv, (s.part hβ).le_trans hvu ?_, (s.part hβ).le_trans hvu ?_, hvq⟩
  · exact (I.iter_le_iff_of_mem hb' hd' hs hu' hp.2).mpr ((s.part hδ).le_trans hut htp)
  · exact (I.iter_le_iff_of_mem hb' hd' hs hu' hr.2).mpr ((s.part hδ).le_trans hut htr)

/-- Bound the support of a condition together with the stage of the old set. -/
private theorem bound {M : CTM.{u}} (hβ : β ∈ (frame M).L) (hl : IsLim β) (ha : α ∈ β)
    (hp : p ∈ (frame M).conds β) : ∃ δ ∈ β, α ∈ δ ∧ p ∈ (frame M).conds δ := by
  let I := frame M
  have hβM := trans I.L_mem hβ
  obtain ⟨hpM, _, _, hf⟩ := (I.mem_conds hβM).mp hp
  have hs : insert α (dom p) ⊆ β := by
    intro i hi
    rcases ZFSet.mem_insert_iff.mp hi with rfl | h
    · exact ha
    · exact I.mem_dom_or_lt (ZFSet.mem_insert_of_mem _ hβ) hp h
  obtain ⟨δ, hd, hs⟩ := exists_bound_finite_subset_limit (I.L_ord.mem hβ)
    (fun h ↦ ZFSet.notMem_empty _ (h ▸ ha)) hl hs
    (isFiniteIn_insert (trans hβM ha) (dom_mem hpM) hf)
  exact ⟨δ, hd, hs (ZFSet.mem_insert _ _), (I.mem_conds_iff (trans hβM hd) hβM
    ((I.L_ord.mem hβ).isTransitive _ hd)).mpr ⟨hp, fun _ h ↦ hs (ZFSet.mem_insert_of_mem _ h)⟩⟩

/-- Meeting all the intermediate approximations guarantees a hit on the set itself. -/
theorem hits_limit (hα : α ∈ (frame M).L) (hβ : β ∈ (frame M).L) (ha : α ∈ β) (hl : IsLim β)
    (hD : D ∈ M.carrier) (ht : s.Table G hβ A D) (hX : X ∈ (s.model hG hα).carrier)
    (h : ∀ δ ∈ β, α ∈ δ → ∃ i ∈ s.possibleAt G hβ D δ, i ∈ X) :
    ∃ i ∈ A, i ∈ X := by
  let I := frame M
  obtain ⟨E, hE, he⟩ := (s.extension hG hα).exists_table hX
  have hP := (s.part hα).P_mem
  have hle := (s.part hβ).le_mem
  by_contra hn
  obtain ⟨p, hp, hav⟩ := (s.extension hG hβ).exists_avoiding
    (Φ := fun q ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair q i ∈ D ∧ ∃ r ∈ (s.part hα).P,
      ZFSet.pair r i ∈ E ∧ ZFSet.pair q r ∈ (s.part hβ).le) (by zfdef) fun q hq h' ↦ by
      obtain ⟨i, hi, hqi, r, hr, hri, hqr⟩ := h'
      have hrG := (s.generic hG hβ).upward hq (ForcingPoset.Le.mem_right
        (show (s.part hβ).Le q r from hqr)) hqr
      exact hn ⟨i, (ht.mem_iff _ (omega_subset_aleph1In hi)).mpr ⟨q, hq, hqi⟩,
        (he.mem_iff _ (omega_subset_aleph1In hi)).mpr ⟨r, ⟨hrG.1, hr⟩, hri⟩⟩
  obtain ⟨δ, hd, had, hpd⟩ := bound hβ hl ha hp.2
  obtain ⟨i, hi, hiX⟩ := h δ hd had
  obtain ⟨hiω, q, hq, hg, hqi⟩ := (s.mem_possibleAt hG hd).mp hi
  obtain ⟨r, hr, hri⟩ := (he.mem_iff _ (omega_subset_aleph1In hiω)).mp hiX
  have hrd := I.conds_mono (trans I.L_mem hα) (trans (trans I.L_mem hβ) hd)
    (((I.L_ord.mem hβ).mem hd).isTransitive _ had) hr.2
  obtain ⟨v, hv, hvp, hvr, hvq⟩ := s.amalgamate hG hβ hd ⟨hp.1, hpd⟩ ⟨hr.1, hrd⟩ hq hg
  exact hav v hv hvp ⟨i, hiω, ht.mono q hq v hv i hvq hqi, r, hr.2, hri, hvr⟩

end Schedule

end TopologyByExample.LongHitting
