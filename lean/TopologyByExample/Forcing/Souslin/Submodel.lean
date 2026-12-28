/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.Souslin.Antichains

/-!
# The level of a Souslin tree at a countable submodel

Let `N` be a countable elementary submodel of some `H(θ)`. Then `δ = N ∩ ω₁` is a countable ordinal,
and the nodes at level `δ` of a Souslin tree can be listed in a sequence of length `ω`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If `x ∈ N` where `N ≺ H(θ)^M` is a countable elementary submodel, then `dom x ∈ N`. -/
theorem elemSubmodel_dom_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N x : ZFSet.{u}} (hm : PPointLimit.Model M θ N) (hxN : x ∈ N) :
    dom x ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hm.mem hm.regular.1
  have hDomH : dom x ∈ heredCardLtIn M θ := by
    have hxH := hm.elem.2.2.1 hxN
    have hDomM := dom_mem (hm.trans hxN)
    have hSub : dom x ⊆ ZFSet.sUnion (ZFSet.sUnion x) := fun a ha => by
      obtain ⟨b, hab⟩ := mem_dom.mp ha
      refine ZFSet.mem_sUnion.mpr ⟨{a}, ?_, ZFSet.mem_singleton.mpr rfl⟩
      exact ZFSet.mem_sUnion.mpr ⟨ZFSet.pair a b, hab, by
        rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inl rfl)⟩
    exact subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hDomM
      (sUnion_mem_heredCardLtIn hm.mem hm.regular hm.omega
        (sUnion_mem_heredCardLtIn hm.mem hm.regular hm.omega hxH)) hSub
  have hDomP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = dom (ρ 1)) :=
    ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
      (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun a => ⟨h1 a, h2 a⟩,
          fun h => ⟨fun a ha => h ▸ ha, fun a ha => h.symm ▸ ha⟩⟩
  obtain ⟨φ, _, hφ⟩ := hDomP
  refine elemSubmodel_mem_of_unique_def hm.elem.2.2 (φ := φ) (ρ := fun _ => x) (fun _ => hxN)
    hDomH fun y hyH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) _ (fun i => by
    cases i with
    | zero => exact hyH
    | succ _ => exact hm.elem.2.2.1 hxN)]
  simp only [envCons_zero, envCons_succ]

/-- For a countable elementary submodel `N ≺ H(θ)^M`, `δ = N ∩ ω₁^M` is a countable
ordinal in `ω₁^M` and level `T_δ` admits a surjection `enumT : ω ↠ T_δ` in `M`. -/
theorem exists_enumeration_souslin_level (M : CTM.{u}) {T θ N : ZFSet.{u}}
    (hTM : T ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier T)
    (hm : PPointLimit.Model M.carrier θ N) :
    let δ := ZFSet.sep (fun α => α ∈ N) (aleph1In M.carrier)
    let Tδ := ZFSet.sep (fun t => dom t = δ) T
    δ ∈ M.carrier ∧ ZFSet.IsOrdinal δ ∧ δ ∈ aleph1In M.carrier ∧ Tδ ∈ M.carrier ∧
      ∃ enumT ∈ M.carrier, IsSurjection ZFSet.omega.{u} Tδ enumT := by
  have hNM : N ∈ M.carrier := hm.elem.1
  let δ := ZFSet.sep (fun α => α ∈ N) (aleph1In M.carrier)
  have hδM : δ ∈ M.carrier :=
    sep_mem_of_definable (Delta0Pred.mem_const hNM 0).toDefinable aleph1In_mem
  have hδOrd : ZFSet.IsOrdinal δ := by
    refine ⟨?_, ?_⟩
    · intro x hx y hy
      obtain ⟨hx1, hxN⟩ := ZFSet.mem_sep.mp hx
      exact ZFSet.mem_sep.mpr ⟨isOrdinal_aleph1In.isTransitive _ hx1 hy,
        elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hxN
          (isCountableIn_of_mem_aleph1In hx1) hy⟩
    · intro x y z hxy hyz hz
      exact isOrdinal_aleph1In.mem_trans' hxy hyz (ZFSet.mem_sep.mp hz).1
  have hδ1 : δ ∈ aleph1In M.carrier := by
    have hδCtbl : IsCountableIn M.carrier δ :=
      isCountableIn_of_subset hδM hNM (fun _ h => (ZFSet.mem_sep.mp h).2) hm.elem.2.1
    rcases hδOrd.mem_trichotomous (isOrdinal_aleph1In (M := M.carrier)) with h | h | h
    · exact h
    · exact (not_isCountableIn_aleph1In (M := M.carrier) (h ▸ hδCtbl)).elim
    · exact (ZFSet.mem_irrefl (aleph1In M.carrier) (ZFSet.mem_sep.mp h).1).elim
  let Tδ := ZFSet.sep (fun t => dom t = δ) T
  have hTδM : Tδ ∈ M.carrier := sep_mem_of_definable
    ((pureDelta0_dom_eq 0 1).toDefinablePred.reindex (fun | 0 => 1 | _ => 0) |>.spec hδM
      |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) hTM
  have hTδNe : ∃ t₀, t₀ ∈ Tδ := by
    obtain ⟨r₀, hr₀⟩ : ∃ r₀, r₀ ∈ T := by
      by_contra hNo; push Not at hNo
      exact hT.2.1 (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim,
        fun hx => (ZFSet.notMem_empty x hx).elim⟩)
    obtain ⟨α, hα, hrF⟩ := hT.1 r₀ hr₀
    have h0T : (∅ : ZFSet.{u}) ∈ T := by
      rcases ZFSet.eq_empty_or_nonempty α with rfl | ⟨γ, hγ⟩
      · have : r₀ = ∅ := ZFSet.ext fun z =>
          ⟨fun hz => by
            obtain ⟨a, b, rfl⟩ := (isFunction_of_isFunc hrF).1 z hz
            exact (ZFSet.notMem_empty a (ZFSet.pair_mem_prod.mp (hrF.1 hz)).1).elim,
           fun hz => (ZFSet.notMem_empty _ hz).elim⟩
        exact this ▸ hr₀
      · have h0α : (∅ : ZFSet.{u}) ∈ dom r₀ := by
          rw [dom_eq_of_isFunc hrF]
          rcases ZFSet.isOrdinal_empty.mem_trichotomous (isOrdinal_aleph1In.mem hα) with h | h | h
          · exact h
          · exact (ZFSet.notMem_empty γ (h ▸ hγ)).elim
          · exact (ZFSet.notMem_empty α h).elim
        have hEq : ZFSet.sep (fun p => ∃ γ ∈ (∅ : ZFSet.{u}), ∃ b ∈ zfNat.{u} 2,
            p = ZFSet.pair γ b) r₀ = ∅ := ZFSet.ext fun p =>
          ⟨fun hp => let ⟨_, γ, hγ, _⟩ := ZFSet.mem_sep.mp hp; (ZFSet.notMem_empty γ hγ).elim,
           fun hp => (ZFSet.notMem_empty p hp).elim⟩
        exact hEq ▸ hT.2.2.1 r₀ hr₀ ∅ h0α
    have hDom0 : dom (∅ : ZFSet.{u}) = ∅ := ZFSet.ext fun a =>
      ⟨fun ha => let ⟨_, hy⟩ := mem_dom.mp ha; (ZFSet.notMem_empty _ hy).elim,
       fun ha => (ZFSet.notMem_empty _ ha).elim⟩
    obtain ⟨s, hsT, hds, _⟩ := hT.2.2.2.2.1 ∅ h0T δ hδ1 (by rw [hDom0]; exact ZFSet.empty_subset δ)
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hsT, hds⟩⟩
  obtain ⟨t₀, ht₀⟩ := hTδNe
  obtain ⟨enumT, henumM, henumSurj⟩ := hasSurjectionIn_of_hasInjectionIn hTδM omega_mem ht₀
    (isCountableIn_treeLevel hTM hT hδ1)
  exact ⟨hδM, hδOrd, hδ1, hTδM, enumT, henumM, henumSurj⟩

end TopologyByExample.Forcing
