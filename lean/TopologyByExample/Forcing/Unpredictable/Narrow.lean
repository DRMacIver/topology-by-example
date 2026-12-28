/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.Sequence.Nodes
public import TopologyByExample.Forcing.Unpredictable.Bounded
public import TopologyByExample.Forcing.Unpredictable.FirstValue

/-!
# The unpredictability principle in the models with narrow sets

A condition of the forcing which makes the old reals meagre is a finite sequence with a narrow set
of forbidden values. If the sequence is not empty, then its first value does not matter for the
order, and the values `0` and `1` can be exchanged. So the unpredictability principle holds in the
models of Souslin's hypothesis obtained from this forcing, together with their profiles.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel ProperIteration CoherentNormality UniverseProfile DiamondModels TreePoset
  CanjarIteration Narrow

variable (M : CTM.{u})

private theorem exists_first {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V)
    {x : ZFSet.{u}} (hxV : x ∈ V) (hx : (narrowBounded M (levels_binCode_mem M)).Cond x) :
    ∃ y ∈ V, (narrowBounded M (levels_binCode_mem M)).Order y x ∧ ∃ z ∈ y, z ∈ firsts := by
  have hL := levels_binCode_mem M
  have hxP := (BoundedPoset.mem_poset hV).mpr ⟨hxV, hx⟩
  obtain ⟨s, hs, Y, hY, hY', rfl⟩ := exists_narrow hL hV hxP
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  rcases m with _ | m
  · obtain rfl : s = ∅ := (ZFSet.eq_empty _).mpr fun z hz ↦ by
      obtain ⟨i, hi, -⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.notMem_empty _ hi
    obtain ⟨hYω, l, hl⟩ := isNarrow_iff.mp hY'
    obtain ⟨-, -, -, k, hk, -, hkY⟩ :=
      exists_notMem (isInjection_binCode M) empty_mem_rndBinSeqs hYω hl
    have h1 : ({ZFSet.pair ∅ k} : ZFSet.{u}) ∈ finSeqs ZFSet.omega := singleton_mem_finSeqs hk
    have h2 := (BoundedPoset.poset_le hV).mp ((narrow_le hL hV h1 hs hY hY hY' hY').mpr
      ⟨ZFSet.empty_subset _, fun _ h ↦ h, fun j hj i _ hij ↦ ?_⟩)
    · exact ⟨_, h2.1, h2.2.2, _, ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl)),
        mem_firsts.mpr ⟨k, hk, rfl⟩⟩
    · exact absurd ((ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hij)).2 ▸ hj) hkY
  · obtain ⟨k, hk, -⟩ := hf.2 ∅ (zfNat_mem_iff.mpr (Nat.succ_pos m))
    exact ⟨_, hxV, ⟨hx, hx, (narrowBounded M hL).refl _ hx.1 hx.2⟩, _,
      ZFSet.mem_union.mpr (.inl hk), mem_firsts.mpr ⟨k, (ZFSet.pair_mem_prod.mp (hf.1 hk)).2, rfl⟩⟩

private theorem isLocalSwap_narrow : IsLocalSwap (narrowBounded M (levels_binCode_mem M))
    (onBase idω) firsts zeroPair where
  invol := onBase_isInvolution idω_isInvolution
  mem := have := M.model; onBase_mem idω_mem
  set_mem := have := M.model; firsts_mem
  cond_mem := have := M.model; singleton_mem (pair_mem (empty_mem _) (empty_mem _))
  cond := by
    have := M.model
    have h := narrow_mem (levels_binCode_mem M) (fun _ h ↦ h) zeroPair_mem_finSeqs
      (empty_mem M.carrier) isNarrow_empty
    rw [show zeroPair.{u} ∪ ∅ = zeroPair from ZFSet.ext fun _ ↦ by simp] at h
    exact ((BoundedPoset.mem_poset _).mp h).2
  sub _ _ h := h.2.2.1
  closed _ _ := firsts_closed idω_isInvolution
  dense _ _ hV _ := exists_first M hV
  img_cond V _ hV x _ hx _ := by
    obtain ⟨hb, s, hs, hst, k, hk, hg⟩ := hx
    refine ⟨ZFSet.sep_subset, _, turn_mem exchange_isLevelwise hs,
      hasStem_img idω_isInvolution hs hst, k, hk, fun n hn ↦ ?_⟩
    obtain ⟨g, hg, h⟩ := hg n hn
    exact ⟨g, hg, fun i hi hix ↦
      h i hi ((number_mem_img idω_isInvolution (mem_idω.mpr ⟨hi, rfl⟩)).mp hix)⟩
  img_order x y h hy := by
    obtain ⟨⟨hb, s, hs, hst, -⟩, -, hyx, h⟩ := h
    refine ⟨(onBase_isInvolution idω_isInvolution).img_mono hyx, fun j hj hjy n hn hnj ↦ ?_⟩
    have hjy := (number_mem_img idω_isInvolution (mem_idω.mpr ⟨hj, rfl⟩)).mp hjy
    obtain ⟨i, hi, hij⟩ := (pair_mem_img idω_isInvolution).mp hnj
    refine (pair_mem_img idω_isInvolution).mpr ⟨i, ?_, hij⟩
    by_cases h0 : n = ∅
    · subst h0
      exact firsts_mem_iff hs hst hyx hy hi
        (mem_firsts.mpr ⟨i, (exchange_isLevelwise.sub hij).2.1, rfl⟩)
    · obtain rfl := tr_exchange_of_ne h0 hij
      exact h i hj hjy n hn hi
  incompat V _ hV x _ hx := by
    obtain ⟨-, s, hs, hst, -⟩ := hx
    exact not_img_zeroPair_subset idω_isInvolution hs hst

/-- **The unpredictability principle in the models with narrow sets and without Souslin trees**,
with `𝔰 = 𝔟 = ℵ₁ < cov(ℳ), non(ℳ)`, and with either value of `2^ℵ₁ > 𝔠`. -/
theorem realised_noSouslin_narrow_unpredictable (power : Bool) : ∃ N : CTM.{u},
    (withoutTree power true false true true true false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ UnpredictabilityPrincipleIn N.carrier := by
  refine exists_unpredictable_of_hasSwap (exists_narrow_noTree power)
    (fun M ↦ supplies_narrow_isPicIn M _ _) (fun M ↦ supplies_narrow_addsReal M _ _)
    (fun M ↦ (isDetermined_spec _ _ _).invariant_souslinFree) fun M ↦ ?_
  obtain ⟨T, c, hT, hc, hi⟩ := (isLocalSwap_narrow M).exists_hasSwap 2 fun i hi ↦ by
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' hi
    rfl
  exact ⟨T, c, _, hT, hc, (isLocalSwap_narrow M).cond_mem,
    Supplies.atLimits_alternate (BoundedPoset.supplies _ _ _ hi)⟩

end TopologyByExample.Forcing.Unpredictable
