/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Countable unions of supports in a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace CSIter

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem countable_range {A f : ZFSet.{u}} (hf : f ∈ M) (hfun : IsFunction f)
    (hdom : dom f = A) (hc : IsCountableIn M A) : IsCountableIn M (ran f) := by
  subst A
  refine isCountableIn_of_hasSurjectionIn (ran_mem hf) (dom_mem hf)
    ⟨f, hf, hfun.isFunc_dom_ran, fun y hy => ?_⟩ hc
  obtain ⟨x, hx⟩ := mem_ran.mp hy
  exact ⟨x, mem_dom.mpr ⟨y, hx⟩, hx⟩

/-- The union of the supports is countable *inside* the model. -/
theorem support_countable {seq C : ZFSet.{u}} (hM : seq ∈ M)
    (hF : ZFSet.IsFunc ZFSet.omega C seq) (hc : ∀ p ∈ ran seq, IsCountableIn M (dom p)) :
    IsCountableIn M (dom (ZFSet.sUnion (ran seq))) := by
  have hr := ran_mem hM
  have hrc := countable_range hM (isFunction_of_isFunc hF) (dom_eq_of_isFunc hF)
    isCountableIn_omega
  have ht := TransitiveModel.trans (M := M)
  obtain ⟨f, hf, hfun, hdom, heq⟩ := mkFuncIn_mem hr (F := dom)
    (fun _ hp => dom_mem (ht hr hp))
    (Delta0Pred.isDom ht TransitiveModel.nonempty 0 1).toDefinable
  have hra (d) : d ∈ ran f ↔ ∃ p ∈ ran seq, d = dom p := by
    constructor
    · intro hd
      obtain ⟨p, hp⟩ := mem_ran.mp hd
      have hpr : p ∈ ran seq := hdom ▸ mem_dom.mpr ⟨_, hp⟩
      exact ⟨p, hpr, (apply_eq_of_mem hfun hp).symm.trans (heq p hpr)⟩
    · rintro ⟨p, hp, rfl⟩
      rw [← heq p hp]
      exact mem_ran.mpr ⟨_, pair_apply_mem hfun (hdom.symm ▸ hp)⟩
  have hdeq : dom (ZFSet.sUnion (ran seq)) = ZFSet.sUnion (ran f) := by
    ext ξ
    rw [mem_dom, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨τ, hτ⟩
      obtain ⟨p, hp, hpr⟩ := ZFSet.mem_sUnion.mp hτ
      exact ⟨_, (hra _).mpr ⟨p, hp, rfl⟩, mem_dom.mpr ⟨τ, hpr⟩⟩
    · rintro ⟨d, hd, hξ⟩
      obtain ⟨p, hp, rfl⟩ := (hra d).mp hd
      obtain ⟨τ, hτ⟩ := mem_dom.mp hξ
      exact ⟨τ, ZFSet.mem_sUnion.mpr ⟨p, hp, hτ⟩⟩
  rw [hdeq]
  refine isCountableIn_sUnion_of_isCountableIn (ran_mem hf) (countable_range hf hfun hdom hrc)
    (fun d hd => ?_)
  obtain ⟨p, hp, rfl⟩ := (hra d).mp hd
  exact hc p hp

end CSIter

end TopologyByExample.Forcing
