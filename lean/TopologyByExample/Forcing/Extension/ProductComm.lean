/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Axioms.HechlerBounding
public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.Preservation.CCCClubs

/-!
# Exchanging the factors of a product

Let `P` and `Q` be posets of a countable transitive model `M`, let `G` be generic for `P` over `M`,
and let `H` be generic for `Q` over `M[G]`. Then `H` is generic for `Q` over `M`, `G` is generic for
`P` over `M[H]`, and `M[G][H] = M[H][G]`.

This file was written by Gemini (Google's AI model) and revised by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- `Add(ω, 1)` is absolute between transitive models `M₀ ⊆ M₀'`. -/
theorem cohenPoset_one_eq_of_subset {M₀ M₀' : Set ZFSet.{u}}
    [TransitiveModel M₀] [TransitiveModel M₀'] (hSub : M₀ ⊆ M₀') :
    let h1₀ : zfNat.{u} 1 ∈ M₀ :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
    let h1' : zfNat.{u} 1 ∈ M₀' :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
    (cohenPoset M₀ (zfNat 1) h1₀).P = (cohenPoset M₀' (zfNat 1) h1').P ∧
    (cohenPoset M₀ (zfNat 1) h1₀).le = (cohenPoset M₀' (zfNat 1) h1').le ∧
    (cohenPoset M₀ (zfNat 1) h1₀).one = (cohenPoset M₀' (zfNat 1) h1').one := by
  intro h1₀ h1'
  have h2₀ : zfNat.{u} 2 ∈ M₀ := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have h1W₀ : ZFSet.prod (zfNat.{u} 1) ZFSet.omega ∈ M₀ :=
    TransitiveModel.prod_mem h1₀ TransitiveModel.omega_mem
  have hDomM₀ : ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) ∈ M₀ :=
    TransitiveModel.prod_mem h1W₀ h2₀
  have hPEq : (cohenPoset M₀ (zfNat 1) h1₀).P = (cohenPoset M₀' (zfNat 1) h1').P := by
    ext p
    rw [mem_cohenPoset_P h1₀, mem_cohenPoset_P h1']
    constructor
    · rintro ⟨hpM₀, hpSub, hpFn, hpFin⟩
      refine ⟨hSub hpM₀, hpSub, hpFn, ?_⟩
      have hFinMem : dom p ∈ finSubsetsIn M₀ (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) :=
        (mem_finSubsetsIn h1W₀).mpr
          ⟨dom_mem hpM₀, fun x hx =>
            let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hpSub hy)).1, hpFin⟩
      rw [← finSubsetsIn_eq_of_subset hSub h1W₀] at hFinMem
      exact ((mem_finSubsetsIn (hSub h1W₀)).mp hFinMem).2.2
    · rintro ⟨hpM', hpSub, hpFn, hpFin⟩
      have hpFin' : IsFiniteIn M₀' p := isFiniteIn_of_isFunction_dom_finite hpM' hpFn hpFin
      have hpMem : p ∈ finSubsetsIn M₀'
          (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
        (mem_finSubsetsIn (hSub hDomM₀)).mpr ⟨hpM', hpSub, hpFin'⟩
      rw [finSubsetsIn_eq_of_subset hSub hDomM₀] at hpMem
      have hpM₀ : p ∈ M₀ := ((mem_finSubsetsIn hDomM₀).mp hpMem).1
      have hDomMem : dom p ∈ finSubsetsIn M₀' (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) :=
        (mem_finSubsetsIn (hSub h1W₀)).mpr
          ⟨dom_mem hpM', fun x hx =>
            let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hpSub hy)).1, hpFin⟩
      rw [finSubsetsIn_eq_of_subset hSub h1W₀] at hDomMem
      exact ⟨hpM₀, hpSub, hpFn, ((mem_finSubsetsIn h1W₀).mp hDomMem).2.2⟩
  refine ⟨hPEq, ?_, rfl⟩
  have hPEq' : finPartialFunsIn M₀ (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) =
      finPartialFunsIn M₀' (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) := hPEq
  exact congrArg (fun A ↦ ZFSet.pairSep (fun p q ↦ q ⊆ p) A A) hPEq'

/-- Let `P` and `Q` be posets of `M₀`, let `G₁` be generic for `P` over `M₀`, and let `G₂` be
generic over `M₀[G₁]` for a poset `Q₁` of `M₀[G₁]` with the same `P`, `le` and `one` as `Q`. Then
`G₂` is generic for `Q` over `M₀`. If `P'` is a poset of `M₀[G₂]` with the same `P`, `le` and `one`
as `P`, then `G₁` is generic for `P'` over `M₀[G₂]`, and `M₀[G₁][G₂] = M₀[G₂][G₁]`. -/
theorem prod_generic_comm (M₀ : CTM.{u})
    (P Q : ForcingPoset M₀.carrier)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric P G₁)
    (Q₁ : ForcingPoset (M₀.extend P hG₁).carrier)
    (hQ₁P : Q₁.P = Q.P) (hQ₁le : Q₁.le = Q.le) (hQ₁one : Q₁.one = Q.one)
    {G₂ : Set ZFSet.{u}} (hG₂ : IsGeneric Q₁ G₂) :
    ∃ (hG₂₀ : IsGeneric Q G₂),
      ∀ (P' : ForcingPoset (M₀.extend Q hG₂₀).carrier),
        P'.P = P.P → P'.le = P.le → P'.one = P.one →
        ∃ (hG₁' : IsGeneric P' G₁),
          ((M₀.extend P hG₁).extend Q₁ hG₂).carrier =
            ((M₀.extend Q hG₂₀).extend P' hG₁').carrier := by
  have he : Q₁ = Q.after hG₁ := ForcingPoset.ext hQ₁P hQ₁le hQ₁one
  subst Q₁
  obtain ⟨hG₂₀, hG₁', he⟩ := Product.commute hG₁ hG₂
  refine ⟨hG₂₀, fun P' hp hl ho ↦ ?_⟩
  have he' : P' = P.after hG₂₀ := ForcingPoset.ext hp hl ho
  subst P'
  exact ⟨hG₁', he⟩

end

end TopologyByExample.Forcing
