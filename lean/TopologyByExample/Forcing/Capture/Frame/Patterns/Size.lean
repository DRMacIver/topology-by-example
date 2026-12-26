/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Patterns
public import TopologyByExample.Forcing.Layer023
import all TopologyByExample.Forcing.Layer023

/-!
# Sizes of the preparation and the pattern orders

Under CH the sets of countable subsets of a set of size at most `ℵ₁`
or at most `ℵ₂` satisfy the same bound. Apply this once for assignments
and once more for families of assignments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {D E X Y B : ZFSet.{u}}

/-- Product of two sets bounded by the same infinite cardinal. -/
theorem size_product (n : ℕ) (hX : X ∈ V) (hY : Y ∈ V)
    (hx : HasInjectionIn V X (alephNatIn V n)) (hy : HasInjectionIn V Y (alephNatIn V n)) :
    HasInjectionIn V (ZFSet.prod X Y) (alephNatIn V n) := by
  have hκ := alephNatIn_mem (M := V) n
  exact hasInjectionIn_trans (prod_mem hX hY) (prod_mem hκ hκ) hκ
    (hasInjectionIn_prod_map hX hY hκ hκ hx hy)
    (hasInjectionIn_card_prod_self hκ (isCardinalIn_alephNatIn n) (omega_subset_alephNatIn n))

/-- The same cardinal bound holds for countable subsets under CH. -/
theorem size_countable_subsets (n : ℕ) (hCH : CHIn V) (hX : X ∈ V)
    (hx : HasInjectionIn V X (alephNatIn V (n + 1))) :
    HasInjectionIn V (ctbl V X) (alephNatIn V (n + 1)) := by
  have hκ := alephNatIn_mem (M := V) (n + 1)
  have hw := omega_subset_alephNatIn (M := V) (n + 1)
  have hF := funsIn_mem omega_mem hX
  have hFκ := hasInjectionIn_trans hF (funsIn_mem omega_mem hκ) hκ
    (hasInjectionIn_funsIn_of_codomain omega_mem hX hκ hx)
    (hasInjectionIn_funsIn_omega_alephNat_of_ch hCH n)
  obtain ⟨R, hm, hf, hd, he⟩ := mkFuncIn_mem hF
    (fun _ h ↦ ran_mem (trans hF h)) definable2_rangeMap
  have hr := ran_mem hm
  have hR := hasInjectionIn_trans hr hF hκ
    (hd ▸ hasInjectionIn_ran_of_func (dom_mem hm) hm hf.isFunc_dom_ran) hFκ
  have h0 := singleton_mem (empty_mem V)
  have h0' : HasInjectionIn V ({∅} : ZFSet.{u}) (alephNatIn V (n + 1)) :=
    hasInjectionIn_of_subset h0 fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hw ZFSet.omega_zero
  refine hasInjectionIn_trans (ctbl_mem hX) (union_mem h0 hr) hκ
    (hasInjectionIn_of_subset (ctbl_mem hX) ?_)
    (hasInjectionIn_union_of_card hκ (isCardinalIn_alephNatIn (n + 1)) hw h0 hr h0' hR)
  intro A ha
  obtain ⟨ham, hs, hc⟩ := (mem_ctbl hX).mp ha
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨f, hf', hr⟩ := exists_funsIn_ran_eq_of_isCountableIn ham hX hs hc ha
  refine ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨f, ?_⟩))
  rw [← hr, ← he f hf']
  exact pair_apply_mem hf (by rw [hd]; exact hf')

/-- The cardinal bound for assignments. -/
theorem size_assignments (n : ℕ) (hCH : CHIn V) (hD : D ∈ V)
    (hd : HasInjectionIn V D (alephNatIn V (n + 1))) (wide : Bool := false) :
    HasInjectionIn V (assignments V D wide) (alephNatIn V (n + 1)) := by
  have hv := letters_mem (V := V) (wide := wide)
  have h := prod_mem hD hv
  have h₁ : aleph1In V ⊆ alephNatIn V (n + 1) := by
    cases n with
    | zero => exact fun _ h ↦ h
    | succ n =>
      exact (isOrdinal_alephNatIn (M := V) (n + 1 + 1)).isTransitive _
        (alephNatIn_mem_of_lt (by omega : 1 < n + 1 + 1))
  have hs := size_product (n + 1) hD hv hd
    (hasInjectionIn_of_subset hv fun _ h ↦ h₁ (letters_subset h))
  refine hasInjectionIn_trans (assignments_mem hD) (ctbl_mem h) (alephNatIn_mem _)
    (hasInjectionIn_of_subset (assignments_mem hD) ?_) (size_countable_subsets n hCH h hs)
  intro s hs
  obtain ⟨hm, hp, -, -⟩ := (mem_assignments hD).mp hs
  exact (mem_ctbl h).mpr ⟨hm, hp, assignment_countable hD hs⟩

/-- The cardinal bound for the preparation. In particular it has size
at most `ℵ₂` on `ω₂` coordinates and at most `ℵ₁` on any proper initial segment. -/
theorem size_prep (n : ℕ) (hCH : CHIn V) (hD : D ∈ V)
    (hd : HasInjectionIn V D (alephNatIn V (n + 1))) (wide : Bool := false) :
    HasInjectionIn V (prep hD wide).P (alephNatIn V (n + 1)) :=
  hasInjectionIn_trans (prep hD wide).P_mem (ctbl_mem (assignments_mem hD)) (alephNatIn_mem _)
    (hasInjectionIn_of_subset (prep hD wide).P_mem (fun _ h ↦ by
      obtain ⟨hm, hs, hc, -⟩ := mem_prep.mp h
      exact (mem_ctbl (assignments_mem hD)).mpr ⟨hm, hs, hc⟩))
    (size_countable_subsets n hCH (assignments_mem hD) (size_assignments n hCH hD hd wide))

/-- The size of a pattern order is bounded by the size of the countable
assignments on just the indicated coordinates. -/
theorem System.size {wide : Bool} (H : System V D B wide) (n : ℕ) (hCH : CHIn V) (hE : E ∈ V)
    (he : HasInjectionIn V E (alephNatIn V (n + 1))) :
    HasInjectionIn V (H.poset hE).P (alephNatIn V (n + 1)) := by
  refine hasInjectionIn_trans (H.poset hE).P_mem (assignments_mem hE) (alephNatIn_mem _)
    (hasInjectionIn_of_subset (H.poset hE).P_mem ?_) (size_assignments n hCH hE he wide)
  intro s hs
  obtain ⟨hs, hd⟩ := mem_poset.mp hs
  refine (mem_assignments hE).mpr ⟨H.internal hs, fun z hz ↦ ?_, H.function hs, H.countable hs⟩
  obtain ⟨i, j, rfl⟩ := (H.function hs).1 _ hz
  exact ZFSet.pair_mem_prod.mpr ⟨hd (mem_dom.mpr ⟨j, hz⟩), H.value hs hz⟩

end TopologyByExample.Forcing.CapturePatterns
