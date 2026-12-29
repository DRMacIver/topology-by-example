/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CS.ClosedChoice
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Iteration.Support
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Lower bounds with a prescribed initial segment

A common lower bound of the projections of a descending sequence extends
to a common lower bound of the sequence with exactly that projection.
This strengthening of countable closure will give closure of quotients.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProperIteration.Closed

open TransitiveModel NoNewReals

variable {M : CTM.{u}} {κ β C r f : ZFSet.{u}} {S : CSIterSpec M κ}

private theorem lower (h : Supplies S fun N Q ↦ IsCountablyClosedIn N.carrier Q)
    (hC : C ∈ M.carrier) (hc : IsCountableIn M.carrier C) (hs : C ⊆ (full S).P)
    (hl : ∀ p ∈ C, ∀ q ∈ C, (full S).Le p q ∨ (full S).Le q p)
    (hd : IsCountableIn M.carrier (dom (ZFSet.sUnion C))) (hβ : β ∈ insert κ κ)
    (hr : r ∈ (csIterPoset M S hβ).P)
    (hb : ∀ p ∈ C, (full S).Le r (restrict p β)) :
    ∃ q ∈ (full S).P, restrict q β = r ∧ ∀ p ∈ C, (full S).Le q p := by
  obtain ⟨hrP, hrβ⟩ := (mem_stage hβ).mp hr
  obtain ⟨hrM, hrf, hrd, hrc⟩ := spec_of hrP
  let D := dom r ∪ dom (ZFSet.sUnion C)
  have hD : D ∈ M.carrier := union_mem (dom_mem hrM) (dom_mem (sUnion_mem hC))
  have hDc := isCountableIn_union (dom_mem hrM) (dom_mem (sUnion_mem hC)) hrc hd
  have hdD {p} (hp : p ∈ C) : dom p ⊆ D := fun _ hx ↦ ZFSet.mem_union.mpr
    (.inr (finSeqs_subset_dom_of_subset (fun _ hz ↦ ZFSet.mem_sUnion.mpr ⟨p, hp, hz⟩) hx))
  have hrest {p ξ} (hp : p ∈ C) (hd : ξ ∈ dom p) (hx : ξ ∈ β) : ξ ∈ dom (restrict p β) :=
    by rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hd, hx⟩
  have hpiece {ξ} (hd : ξ ∈ D) : ξ ∈ κ ∧ (ξ ∈ β → ξ ∈ dom r) := by
    rcases ZFSet.mem_union.mp hd with hr | hu
    · exact ⟨hrd hr, fun _ ↦ hr⟩
    obtain ⟨τ, ht⟩ := mem_dom.mp hu
    obtain ⟨p, hp, hv⟩ := ZFSet.mem_sUnion.mp ht
    have hx := mem_dom.mpr ⟨τ, hv⟩
    exact ⟨(spec_of (hs hp)).2.2.1 hx, fun he ↦
      dom_subset_of_le (hb p hp) (hrest hp hx he)⟩
  let R (ξ τ) := ZFSet.pair ξ τ ∈ r ∨ (ξ ∉ β ∧ Low S C ξ τ)
  have hβM := csIter_mem_M S hβ
  have hlow := definable_low S hC
  have hR : Definable2 M.carrier R := by unfold R; zfdef [hlow]
  have hex (ξ) (hd : ξ ∈ D) : ∃ τ ∈ M.carrier, R ξ τ := by
    obtain ⟨hξ, hpre⟩ := hpiece hd
    by_cases hx : ξ ∈ β
    · exact ⟨_, apply_mem hrM (trans hβM hx), .inl (pair_apply_mem hrf (hpre hx))⟩
    obtain ⟨τ, ht, ht'⟩ := exists_entry h hC hc hs hl hξ
    exact ⟨τ, trans (csIterStageQ M S hξ).B_mem ht, .inr ⟨hx, (low_iff S hC hξ).mpr ⟨ht, ht'⟩⟩⟩
  obtain ⟨Y, hY, hy⟩ := collection_of_definable hR hD hex
  obtain ⟨q, hq, hqf, hpick⟩ := Singular.select_rel hD hY hR hy
  have hf := isFunction_of_isFunc hqf
  have he := dom_eq_of_isFunc hqf
  have hres : restrict q β = r := by
    ext z
    rw [mem_restrict]
    constructor
    · rintro ⟨hz, ξ, hx, τ, rfl⟩
      exact (hpick ξ τ hz).resolve_right (fun hh ↦ hh.1 hx)
    · intro hz
      obtain ⟨ξ, τ, rfl⟩ := hrf.1 z hz
      have hd := mem_dom.mpr ⟨τ, hz⟩
      have hξ := hrβ hd
      have hp := pair_apply_mem_of_isFunc hqf (ZFSet.mem_union.mpr (.inl hd))
      have hp' := (hpick ξ _ hp).resolve_right (fun hh ↦ hh.1 hξ)
      exact ⟨hrf.2 _ _ _ hp' hz ▸ hp, ξ, hξ, τ, rfl⟩
  have hpref {ξ} (hd : ξ ∈ dom q) (hx : ξ ∈ β) : apply q ξ = apply r ξ ∧
      restrict q ξ = restrict r ξ := by
    rw [← hres, apply_restrict hf hd hx, restrict_restrict_of_subset
      ((csIter_isOrdinal S hβ).isTransitive _ hx)]
    exact ⟨rfl, rfl⟩
  have ht {ξ} (hd : ξ ∈ dom q) (hx : ξ ∉ β) : Low S C ξ (apply q ξ) :=
    ((hpick ξ _ (pair_apply_mem hf hd)).resolve_left fun hh ↦
      hx (hrβ (mem_dom.mpr ⟨_, hh⟩))).2
  have hm : q ∈ (full S).P := by
    refine mem_of_entries hq hf (fun _ hx ↦ (hpiece (he ▸ hx)).1)
      (he.symm ▸ hDc) fun ξ hξ hd hq' ↦ ?_
    by_cases hx : ξ ∈ β
    · rw [(hpref hd hx).1, (hpref hd hx).2]
      exact entry hrP hξ ((hpiece (he ▸ hd)).2 hx)
    obtain ⟨ht', hmem, -⟩ := (low_iff S hC hξ).mp (ht hd hx)
    exact ⟨ht', hmem.mono ((before S hξ).le_one _ hq')⟩
  refine ⟨q, hm, hres, fun p hp ↦ ?_⟩
  have hsub : dom p ⊆ dom q := he.symm ▸ hdD hp
  refine le_of_entries hm (hs hp) hsub fun ξ hξ hd hle ↦ ?_
  by_cases hx : ξ ∈ β
  · have hl' := entry_le (hb p hp) hξ (hrest hp hd hx)
    rw [apply_restrict (spec_of (hs hp)).2.1 hd hx] at hl'
    rw [(hpref (hsub hd) hx).1, (hpref (hsub hd) hx).2]
    exact hl'
  exact (((low_iff S hC hξ).mp (ht (hsub hd) hx)).2.2 p hp hd).mono hle

/-- A descending sequence can be lowered with any prescribed common lower bound of its
projections as the projection of the result. -/
theorem lower_projecting (h : Supplies S fun N Q ↦ IsCountablyClosedIn N.carrier Q)
    (hf : f ∈ M.carrier) (hu : ZFSet.IsFunc ZFSet.omega (full S).P f)
    (hd : ∀ n ∈ ZFSet.omega, (full S).Le (apply f (insert n n)) (apply f n))
    (hβ : β ∈ insert κ κ) (hr : r ∈ (csIterPoset M S hβ).P)
    (hb : ∀ n ∈ ZFSet.omega, (csIterPoset M S hβ).Le r (restrict (apply f n) β)) :
    ∃ q ∈ (full S).P, restrict q β = r ∧
      ∀ n ∈ ZFSet.omega, (full S).Le q (apply f n) := by
  have hle (i j : ℕ) (hle : j ≤ i) : (full S).Le (apply f (zfNat i)) (apply f (zfNat j)) := by
    induction hle with
    | refl => exact .refl (apply_mem_codomain hu (zfNat_mem_omega _))
    | step _ ih => exact (hd _ (zfNat_mem_omega _)).trans ih
  have he {p} (hp : p ∈ ran f) : ∃ i : ℕ, apply f (zfNat i) = p := by
    obtain ⟨x, hx⟩ := mem_ran.mp hp
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hu.1 hx)).1
    exact ⟨i, apply_eq_of_mem (isFunction_of_isFunc hu) hx⟩
  have hs := ran_subset_of_isFunc hu
  have hl (p) (hp : p ∈ ran f) (q) (hq : q ∈ ran f) : (full S).Le p q ∨ (full S).Le q p := by
    obtain ⟨i, rfl⟩ := he hp
    obtain ⟨j, rfl⟩ := he hq
    exact (Nat.le_total j i).imp (hle i j) (hle j i)
  have hc := CSIter.support_countable hf hu fun _ hp ↦ (spec_of (hs hp)).2.2.2
  have hb' (p) (hp : p ∈ ran f) : (full S).Le r (restrict p β) := by
    obtain ⟨i, rfl⟩ := he hp
    exact (le_stage hβ ((mem_stage hβ).mp hr).2 dom_restrict_subset).mp (hb _ (zfNat_mem_omega i))
  obtain ⟨q, hq, hq', hl'⟩ := lower h (ran_mem hf) (isCountableIn_ran_of_isFunc_omega hf hu)
    hs hl hc hβ hr hb'
  exact ⟨q, hq, hq', fun _ hn ↦ hl' _ (apply_mem_ran_of_isFunc hu hn)⟩

end TopologyByExample.Forcing.ProperIteration.Closed
