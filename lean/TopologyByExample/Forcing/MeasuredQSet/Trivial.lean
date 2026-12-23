/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Rates
import TopologyByExample.Forcing.MeasuredModel.Largest
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.RandomGuess.Merge
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Trivial posets have the one-step property

A poset with a single condition has the one-step property for each system of tests without sequences
which have to be caught, and for all rates.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionTight RandomGuess ProperIteration

variable {V : CTM.{u}} {T : TestSystem.{u}} {R : ZFSet.{u}}

/-- **The one-step property for trivial posets.** -/
theorem oneStepR_of_trivial {Q : ForcingPoset V.carrier} (hQ : ∀ p ∈ Q.P, p = Q.one)
    (hT : T.IsIn V.carrier) (hU : T.U = ∅) (z : ZFSet.{u}) :
    OneStepR V T R Q z := by
  intro θ N 𝒲 𝒟 r g c n hθ hreg h1 hpow hN hPc hPo _ hTN hRN hg hDN _ hD _ _ _ hi hf
  have hm : PPointLimit.Model V.carrier θ N := ⟨hθ, hreg, h1, hN⟩
  have hPN : Has N Q := ⟨hPc, hPo⟩
  have hne : ∃ a, a ∈ N := ⟨_, hPc⟩
  have h1P := Q.one_mem_P
  have hall {p q : ZFSet.{u}} (hp : p ∈ Q.P) (hq : q ∈ Q.P) : Q.Le p q := by
    rw [hQ p hp, hQ q hq]
    exact .refl h1P
  have h1N : Q.one ∈ N := by
    obtain ⟨o, hoN, ho⟩ := hm.pick hPc ⟨_, h1P⟩
    exact hQ o ho ▸ hoN
  have hgen : IsNGenericIn V.carrier Q N Q.one := by
    refine ⟨h1P, fun d _ hds hdd p hp ↦ ?_⟩
    obtain ⟨a, ha, -⟩ := hdd _ h1P
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, hQ a (hds ha) ▸ h1N⟩, p, hp.mem_left, .refl hp.mem_left,
      hall hp.mem_left (hds ha)⟩
  have hr0 (i : ℕ) : apply r (zfNat i) ∈ Q.P := apply_mem_codomain hi.func (zfNat_mem_omega i)
  refine ⟨Q.one, hall h1P (hr0 0), hgen, fun G hG hqG ↦
    ⟨MeasuredModel.goodR_of_goodAt' hm hpow hPN hTN hT hRN hg.trace hgen
      ⟨fun ρ hρ G' hG' hGt u hu ↦ ?_, fun t _ ht u hu j ↦ ?_⟩ hG hqG,
      fun e he m hmn p hp a ha ↦ ?_⟩⟩
  · -- The values of the table form a double sequence in the submodel.
    have hA := hTN.A
    have hω := omega_in hm hPN
    have hgr := grid_in hm hPN
    have hfN := sep_mem_model hm (prod_mem_submodel hm hgr hA) (R := fun y ↦
      ZFSet.pair Q.one y ∈ G') (by bdef hne)
    have hmem {y a : ZFSet.{u}} : ZFSet.pair y a ∈ ZFSet.sep (fun y ↦ ZFSet.pair Q.one y ∈ G')
        (ZFSet.prod grid T.A) ↔ ZFSet.pair Q.one (ZFSet.pair y a) ∈ G' := by
      rw [ZFSet.mem_sep, and_iff_right_of_imp]
      exact fun h ↦ (ZFSet.pair_mem_prod.mp (hGt.sub h)).2
    have hfun : ZFSet.IsFunc grid T.A (ZFSet.sep (fun y ↦
        ZFSet.pair Q.one y ∈ G') (ZFSet.prod grid T.A)) := by
      refine ⟨ZFSet.sep_subset, fun y hy ↦ ?_⟩
      obtain ⟨p, a, hp, h2⟩ := hGt.dense _ h1P y hy
      rw [hQ p hp.mem_left] at h2
      exact ⟨a, hmem.mpr h2, fun b hb ↦ hGt.unique (hmem.mp hb) h2⟩
    have hval {y : ZFSet.{u}} (hy : y ∈ grid.{u}) := hmem.mp (pair_apply_mem
      (isFunction_of_isFunc hfun) ((dom_eq_of_isFunc hfun).symm ▸ hy))
    have hgi (i m : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ grid :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩
    obtain ⟨k, hk⟩ := hg.avoid ρ hρ _ hfN hfun fun i m ↦
      (mem_wide.mp (hGt.small (hval (hgi i m)))).2.2.2
    refine ⟨u, .refl hu.mem_left, k, fun i hi m hm w hw a ha ↦ ?_⟩
    rw [hQ w hw.mem_left] at ha
    rw [hGt.unique ha (hval (hgi i m))]
    exact hk i hi m hm
  · obtain ⟨_, _, -, h2⟩ := ht.dense u hu.mem_left _ (zfNat_mem_omega j)
    exact (ZFSet.notMem_empty _ (hU ▸ ht.small h2)).elim
  · have h2 := hi.decides (m + 1) e he m (Nat.lt_succ_self m)
    rw [hQ _ (hr0 _)] at h2
    rw [hQ p (hG.subset hp)] at ha
    rw [hD.unique ha h2]
    exact hf e he m hmn

end TopologyByExample.Forcing.MeasuredQSet
