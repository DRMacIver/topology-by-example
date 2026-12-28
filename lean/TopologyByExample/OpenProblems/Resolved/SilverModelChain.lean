/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelProduct
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector

/-!
# The ℵ₂ chain condition for the Silver product under CH

Encode each active row by its full characteristic function, including the
negative bits. The resulting countable assignments are conditions in Add(ω₁, λ).
Compatibility of codes gives equality on common rows. This proves the chain
condition used by Chodounský and Guzmán in *There are no P-points in Silver
extensions*, Theorem 7.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair prod)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q s t : ZFSet.{u}}

private abbrev binary (hk : κ ∈ M) :=
  addOmega1Poset M (prod κ entries) (prod_mem hk entries_mem)

private def Codes (p s : ZFSet.{u}) : Prop :=
  ∀ i ∈ dom p, ∀ d ∈ entries, ∃ b ∈ zfNat 2,
    pair (pair (pair i d) ∅) b ∈ s ∧ (pair i d ∈ p ↔ b = zfNat 1)

private theorem codes_def : Definable2 M Codes := by
  have := entries_mem (M := M)
  have htwo := trans (omega_mem (M := M)) (zfNat_mem_omega 2)
  have hone := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  unfold Codes
  zfdef

private theorem code_exists (hk : κ ∈ M) (hp : Cond M κ p) :
    ∃ s ∈ (binary hk).P, Codes p s := by
  let D := prod (dom p) entries
  let J := prod D {∅}
  have hd : D ∈ M := prod_mem (dom_mem hp.mem) entries_mem
  have hj : J ∈ M := prod_mem hd (singleton_mem (empty_mem M))
  have h₂ := trans (omega_mem (M := M)) (zfNat_mem_omega 2)
  have h₁ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  have hc : IsCountableIn M entries := isCountableIn_prod omega_mem h₂ isCountableIn_omega
    (isCountableIn_of_subset h₂ omega_mem
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)) isCountableIn_omega)
  have hcj : IsCountableIn M J := isCountableIn_prod hd (singleton_mem (empty_mem M))
    (isCountableIn_prod (dom_mem hp.mem) entries_mem hp.count hc)
    (isCountableIn_singleton (empty_mem M))
  let R (x b : ZFSet.{u}) := ∀ y ∈ D, x = pair y ∅ → (y ∈ p ↔ b = zfNat 1)
  have hr : Definable2 M R := by
    have := hp.mem
    unfold R
    zfdef
  obtain ⟨s, hs, hf, hR⟩ := exists_selector_of_definable hj h₂ hr (by
    intro x hx
    obtain ⟨y, _, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain rfl := ZFSet.mem_singleton.mp hz
    by_cases hy : y ∈ p
    · refine ⟨_, zfNat_mem_iff.mpr (show 1 < 2 by decide), fun w _ e ↦ ?_⟩
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp e
      exact iff_of_true hy rfl
    · refine ⟨_, zfNat_mem_iff.mpr (show 0 < 2 by decide), fun w _ e ↦ ?_⟩
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp e
      exact iff_of_false hy (fun e ↦ Nat.zero_ne_one (zfNat_injective e)))
  refine ⟨s, (mem_addOmega1Poset_P (prod_mem hk entries_mem)).mpr
    ⟨hs, ?_, isFunction_of_isFunc hf, (dom_eq_of_isFunc hf).symm ▸ hcj⟩, ?_⟩
  · intro z hz
    obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨y, hy, a, ha, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨i, hi, d, hd, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain rfl := ZFSet.mem_singleton.mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hp.support hi, hd⟩, omega_subset_aleph1In ZFSet.omega_zero⟩, hb⟩
  · intro i hi d hd
    have hy : pair i d ∈ D := ZFSet.pair_mem_prod.mpr ⟨hi, hd⟩
    have hx : pair (pair i d) ∅ ∈ J :=
      ZFSet.pair_mem_prod.mpr ⟨hy, ZFSet.mem_singleton.mpr rfl⟩
    exact ⟨_, apply_mem_codomain hf hx, pair_apply_mem (isFunction_of_isFunc hf)
      ((dom_eq_of_isFunc hf).symm ▸ hx), hR _ hx _ hy rfl⟩

private theorem reflect_compat (hk : κ ∈ M) (hp : p ∈ (product hk).P)
    (hq : q ∈ (product hk).P) (hps : Codes p s) (hqt : Codes q t)
    (h : (binary hk).Compat s t) : (product hk).Compat p q := by
  obtain ⟨r, hr, hs, ht⟩ := h
  have hf := ((mem_addOmega1Poset_P (prod_mem hk entries_mem)).mp hr).2.2.1
  have hs' := ((addOmega1Poset_le_iff (prod_mem hk entries_mem)).mp hs).2.2
  have ht' := ((addOmega1Poset_le_iff (prod_mem hk entries_mem)).mp ht).2.2
  have h₁ := (mem_conditions hk).mp hp
  have h₂ := (mem_conditions hk).mp hq
  have hu : Cond M κ (p ∪ q) := by
    refine h₁.union h₂ fun i ↦ ?_
    by_cases hi : i ∈ dom q
    · left
      intro d hd
      have hd' := (ZFSet.pair_mem_prod.mp (h₁.sub hd)).2
      obtain ⟨a, _, ha, hea⟩ := hps i (mem_dom.mpr ⟨d, hd⟩) d hd'
      obtain ⟨b, _, hb, heb⟩ := hqt i hi d hd'
      exact heb.mpr ((hf.2 _ _ _ (ht' hb) (hs' ha)).trans (hea.mp hd))
    exact Or.inr fun d hd ↦ (hi (mem_dom.mpr ⟨d, hd⟩)).elim
  exact ⟨_, (mem_conditions hk).mpr hu, (product_le hk).mpr
    ⟨hu, h₁, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩, (product_le hk).mpr
    ⟨hu, h₂, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- Over CH every internal antichain in the Silver product has size at most ℵ₁. -/
public theorem product_cc (hk : κ ∈ M) (hc : CHIn M) : HasAleph2CC M (product hk) := by
  intro A ha hant
  obtain ⟨f, hm, hf, he⟩ := exists_selector_of_definable ha (binary hk).P_mem codes_def
    (fun _ h ↦ code_exists hk ((mem_conditions hk).mp (hant.1 h)))
  have inj (x) (hx : x ∈ A) (y) (hy : y ∈ A) (h : (binary hk).Compat (apply f x) (apply f y)) :
      x = y :=
    by_contra fun hn ↦ hant.2 x hx y hy hn
      (reflect_compat hk (hant.1 hx) (hant.1 hy) (he x hx) (he y hy) h)
  have hfn := isFunction_of_isFunc hf
  have hanti : (binary hk).IsAntichain (ran f) := by
    constructor
    · intro z hz
      obtain ⟨_, hx⟩ := mem_ran.mp hz
      exact (ZFSet.pair_mem_prod.mp (hf.1 hx)).2
    · intro s hs t ht hne h
      obtain ⟨x, hx⟩ := mem_ran.mp hs
      obtain ⟨y, hy⟩ := mem_ran.mp ht
      have ex := apply_eq_of_mem hfn hx
      have ey := apply_eq_of_mem hfn hy
      rw [← ex, ← ey] at h
      have e := inj x (ZFSet.pair_mem_prod.mp (hf.1 hx)).1 y
        (ZFSet.pair_mem_prod.mp (hf.1 hy)).1 h
      exact hne (ex.symm.trans ((congrArg (apply f) e).trans ey))
  refine hasInjectionIn_trans ha (ran_mem hm) aleph1In_mem ⟨f, hm, ?_⟩
    (addOmega1Poset_aleph2_cc_of_ch hc (prod_mem hk entries_mem) _ (ran_mem hm) hanti)
  refine isInjection_of_apply_inj ?_ (fun x hx y hy e ↦ inj x hx y hy ?_)
  · have h := hfn.isFunc_dom_ran
    rwa [dom_eq_of_isFunc hf] at h
  · rw [e]
    exact .refl (apply_mem_codomain hf hy)

end TopologyByExample.OpenProblems.Resolved.Silver
