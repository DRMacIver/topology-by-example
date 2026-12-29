/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Zero
public import TopologyByExample.Forcing.FreeQSet.Basic
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Cohen.CCC
import TopologyByExample.Forcing.Cohen.Inclusion
import TopologyByExample.Forcing.Cohen.Size
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer

/-!
# The presentation of the first forcing

Use a surjection from the first uncountable ordinal onto the finite Cohen conditions.
It restricts to an injection on each antichain of the induced preorder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

private theorem size_zero (M : CTM.{u}) :
    HasInjectionIn M.carrier (zeroPoset M).P (aleph1In M.carrier) := by
  have hw := aleph1In_mem (M := M.carrier)
  have hi : HasInjectionIn M.carrier (zeroRows M) (aleph1In M.carrier) :=
    hasInjectionIn_prod_of_bounds hw isCardinalIn_aleph1In omega_subset_aleph1In zfNat_two_mem hw
      (hasInjectionIn_of_subset zfNat_two_mem (fun _ h ↦
        omega_subset_aleph1In (mem_omega_of_mem_zfNat h)))
      (hasInjectionIn_of_subset hw (fun _ h ↦ h))
  exact hasInjectionIn_trans (zeroPoset M).P_mem (cohenPoset M.carrier _ hw).P_mem hw
    (hasInjectionIn_cohenPoset_of_hasInjectionIn (prod_mem zfNat_two_mem hw) hw hi)
    (hasInjectionIn_cohenPoset_card hw isCardinalIn_aleph1In omega_subset_aleph1In)

/-- A presentation of the two families of Cohen reals, with zero as top condition. -/
theorem exists_cohenCopy (M : CTM.{u}) :
    ∃ R ∈ M.carrier, R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
      ∃ e, CohenCopy M R e := by
  have hw := aleph1In_mem (M := M.carrier)
  obtain ⟨e, he, hf, ht, h⟩ := exists_surjection_map_empty (zeroPoset M) hw
    (omega_subset_aleph1In ZFSet.omega_zero) (size_zero M)
  refine ⟨_, pullback_le_mem (zeroPoset M) hw he, ?_, e, he, hf, ht, h, fun i hi j hj ↦ ?_⟩
  · intro z hz
    obtain ⟨i, hi, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
  rw [pair_mem_pairSep, and_iff_right hi, and_iff_right hj]
  exact ⟨fun h ↦ ((cohenPoset_le_iff _).mp h).2.2,
    fun h ↦ (cohenPoset_le_iff _).mpr ⟨apply_mem_codomain hf hi, apply_mem_codomain hf hj, h⟩⟩

variable {M : CTM.{u}} {R e i j : ZFSet.{u}} (h : CohenCopy M R e)

include h

theorem CohenCopy.le_iff (hi : i ∈ aleph1In M.carrier) (hj : j ∈ aleph1In M.carrier) :
    ZFSet.pair i j ∈ R ↔ (zeroPoset M).Le (apply e i) (apply e j) := by
  rw [h.le i hi j hj, zeroPoset, cohenPoset_le_iff, and_iff_right (apply_mem_codomain h.func hi),
    and_iff_right (apply_mem_codomain h.func hj)]

/-- The induced order is a preorder with countable antichains. -/
theorem CohenCopy.isCountablePreorder : StageRule.IsCountablePreorder M.carrier R := by
  have h0 : ∅ ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨fun i hi ↦ (h.le i hi i hi).mpr (fun _ h ↦ h),
    fun i hi ↦ (h.le i hi _ h0).mpr ?_,
    fun i hi j hj k hk h₁ h₂ ↦ (h.le_iff hi hk).mpr
      (((h.le_iff hi hj).mp h₁).trans ((h.le_iff hj hk).mp h₂)),
    fun A hA hs ha ↦ ?_⟩
  · rw [h.top]
    exact ZFSet.empty_subset _
  have he := h.mem
  let C := ZFSet.sep (fun p ↦ ∃ i ∈ A, apply e i = p) (zeroPoset M).P
  have hC : C ∈ M.carrier := sep_mem_of_definable (by zfdef) (zeroPoset M).P_mem
  have hinj {i j} (hi : i ∈ A) (hj : j ∈ A)
      (hc : (zeroPoset M).Compat (apply e i) (apply e j)) : i = j := by
    obtain ⟨p, hp, hp₁, hp₂⟩ := hc
    obtain ⟨k, hk, rfl⟩ := h.onto p hp
    exact Classical.byContradiction fun hn ↦ ha i hi j hj hn
      ⟨k, hk, (h.le_iff hk (hs hi)).mpr hp₁, (h.le_iff hk (hs hj)).mpr hp₂⟩
  have hc : (zeroPoset M).IsAntichain C := by
    refine ⟨fun _ hp ↦ (ZFSet.mem_sep.mp hp).1, fun p hp q hq hn h₁ ↦ ?_⟩
    obtain ⟨i, hi, rfl⟩ := (ZFSet.mem_sep.mp hp).2
    obtain ⟨j, hj, rfl⟩ := (ZFSet.mem_sep.mp hq).2
    exact hn (congrArg _ (hinj hi hj h₁))
  refine isCountableIn_of_injective hA hC (cohenPoset_hasCCC _ C hC hc)
    (R := fun p i ↦ apply e i = p) (by zfdef) (fun i hi ↦ ?_) ?_
  · exact ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain h.func (hs hi), i, hi, rfl⟩, rfl⟩
  intro p hp i hi j hj he₁ he₂
  apply hinj hi hj
  rw [he₁, he₂]
  exact .refl (ZFSet.mem_sep.mp hp).1

end TopologyByExample.Forcing.FreeQSet
