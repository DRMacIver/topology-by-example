/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.ForcingModel

/-!
# Comparing two generic extensions on an elementary submodel

If two generic filters of a ccc order agree on an elementary submodel, a lifted
elementary map carries each name's first value to its second. The map fixes countable
sets of fixed objects, in particular all reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {θ K A : ZFSet.{u}}

/-- An elementary bridge fixes every countable set of fixed objects in its domain. -/
theorem ElemBridge.fixed_countable (b : ElemBridge V W θ K) (ha : A ∈ K)
    (hc : IsCountableIn V A) (h : ∀ x ∈ A, b.map x = x) : b.map A = A := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha'⟩
  · exact b.empty
  have e := b.source
  obtain ⟨f, hf, he⟩ := hasSurjectionIn_of_hasInjectionIn (e.inside ha) omega_mem ha' hc
  have hf' := e.subset hf (e.prod (e.member e.omega_in) (e.member ha)) he.1.1
  obtain ⟨g, hg, hen⟩ := e.find (pure_surj 1 2 0) [ZFSet.omega, A] (by simp [e.omega_in, ha])
    (fun _ _ ↦ Iff.rfl) ⟨f, hf', he⟩
  change IsSurjection ZFSet.omega A g at hen
  have he' : IsSurjection (b.map ZFSet.omega) (b.map A) (b.map g) :=
    (b.test (pure_surj 0 1 2) [ZFSet.omega, A, g] (by simp [e.omega_in, ha, hg])).mp hen
  have hw : b.map ZFSet.omega = ZFSet.omega :=
    (b.test (PureDelta0.isOmega 0) [ZFSet.omega] (by simp [e.omega_in])).mp rfl
  rw [hw] at he'
  refine ZFSet.ext fun y ↦ ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
  · obtain ⟨n, hn, hp⟩ := he'.2 y hy
    have hy' := apply_mem_codomain hen.1 hn
    rw [← apply_eq_of_mem (isFunction_of_isFunc he'.1) hp, ← b.fixed_omega hn,
      ← b.lookup hg (e.omega_sub hn), h _ hy']
    exact hy'
  · exact h y hy ▸ (b.mem (e.countable_sub ha hc hy) ha).mp hy

/-- Two generic filters agreeing on the submodel yield an elementary bridge that respects
name evaluation and fixes the ground parameters. -/
theorem ForcingModel.exists_bridge {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (h : ForcingModel P θ K) (hc : HasCCC M.carrier P) {G H : Set ZFSet.{u}}
    (hg : IsGeneric P G) (hh : IsGeneric P H) (hm : ∀ p ∈ K, p ∈ G → p ∈ H) :
    ∃ b : ElemBridge (M.extend P hg).carrier (M.extend P hh).carrier θ (genericSubmodel P K G),
      (∀ τ ∈ K, IsName P.P τ → b.map (val G τ) = val H τ) ∧ ∀ x ∈ K, b.map x = x := by
  let b := (ElemBridge.refl h.toElemModel).lift (Q := P) h.points h.order rfl rfl
    h.power h.power hg hh (h.generic hc hg) (fun p _ ↦ hm p)
    (h.lift hc hg) (h.lift hc hh).toHThetaSize
  have he (τ) (ht : τ ∈ K) (hn : IsName P.P τ) : b.map (val G τ) = val H τ := by
    classical
    have hex : ∃ σ ∈ K, IsName P.P σ ∧ val G σ = val G τ := ⟨τ, ht, hn, rfl⟩
    change liftMap (ElemBridge.refl h.toElemModel) P G H (val G τ) = _
    simp only [liftMap, hex, ↓reduceDIte]
    let ρ := envCons hex.choose fun _ ↦ τ
    have hk : ∀ i, ρ i ∈ K := by
      rintro (_ | i)
      exacts [hex.choose_spec.1, ht]
    have hρ : ∀ i, IsName P.P (ρ i) := by
      rintro (_ | i)
      exacts [hex.choose_spec.2.1, hn]
    have eq (F) (hf : IsGeneric P F) := truth_elemGeneric_iff M P h.toElemModel h.power
      h.points h.order hf (h.generic hc hf) (.eq 0 1) (τs := ρ) hk hρ
    obtain ⟨p, hp, hpK, hpF⟩ := (eq G hg).mp hex.choose_spec.2.2
    exact (eq H hh).mpr ⟨p, hm p hpK hp, hpK, hpF⟩
  refine ⟨b, he, fun x hx ↦ ?_⟩
  have := he _ (check_mem_model h.toElemModel h.one hx) (isName_check P.one_mem_P x)
  rwa [val_check hg.one_mem, val_check hh.one_mem] at this

end TopologyByExample.Forcing.Elementary
