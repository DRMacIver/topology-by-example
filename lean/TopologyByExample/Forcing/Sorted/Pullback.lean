/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.ChainCondition
public import TopologyByExample.Forcing.Sorted.Orders

/-!
# Pulling back a sorting along a surjection

Any ccc presentation of an order by a surjective map inherits a sorting of
the original order. The same club works, with unchanged link bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {P R C π X L : ZFSet.{u}}
  {Cl : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {Bd : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The link property is invariant under changes of presentation. -/
theorem IsSorted.pullback (h : IsSorted N P R C Cl Bd) (hπ : π ∈ N)
    (hf : ZFSet.IsFunc X P π) (hs : ∀ p ∈ P, ∃ x ∈ X, apply π x = p)
    (hl : ∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∈ L ↔ ZFSet.pair (apply π x) (apply π y) ∈ R)
    (hcc : FSFrame.RelCCC N X L) :
    IsSorted N X L C (fun u x ↦ Cl u (apply π x)) (fun x ↦ Bd (apply π x)) := by
  have hCl := h.definable_sort
  have hBd := h.definable_bound
  have hm {x y : ZFSet.{u}} (hx : x ∈ X) (hy : y ∈ X) :
      Meet X L x y ↔ Meet P R (apply π x) (apply π y) := by
    constructor
    · rintro ⟨z, hz, hzx, hzy⟩
      exact ⟨_, apply_mem_codomain hf hz, (hl _ hz _ hx).mp hzx, (hl _ hz _ hy).mp hzy⟩
    · rintro ⟨p, hp, hpx, hpy⟩
      obtain ⟨z, hz, rfl⟩ := hs p hp
      exact ⟨_, hz, (hl _ hz _ hx).mpr hpx, (hl _ hz _ hy).mpr hpy⟩
  refine ⟨h.club_mem, h.club, by tvdef [hCl, DefTerm.apply], by tvdef [hBd, DefTerm.apply],
    fun u hu x hx ↦ h.exists_sort u hu _ (apply_mem_codomain hf hx),
    fun x hx ↦ h.exists_bound _ (apply_mem_codomain hf hx), hcc, fun ξ hξ ↦ ?_⟩
  obtain ⟨m, hm'⟩ := h.link ξ hξ
  refine ⟨m, fun v p u q hc hb hu hq hs ↦ ?_⟩
  obtain ⟨i, hi, hmeet⟩ := hm' v (fun i ↦ apply π (p i)) u (apply π q)
    ⟨fun i hi ↦ apply_mem_codomain hf (hc.mem i hi), hc.lt, hc.bound,
      fun i j hij hj ↦ (hm (hc.mem i (hij.trans hj)) (hc.mem j hj)).mp (hc.meet i j hij hj)⟩
    hb hu (apply_mem_codomain hf hq) hs
  exact ⟨i, hi, (hm (hc.mem i hi) hq).mpr hmeet⟩

end TopologyByExample.Forcing.Sorted
