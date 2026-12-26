/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.SectionTransfer

/-!
# Uncountability of ideal covering and cofinality

A countable internal family has a union still in the ideal. It cannot
cover the space, hence cannot be cofinal either. These are the remaining
two characteristics after additivity and uniformity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K X : ZFSet.{u}} {J P : ZFSet.{u} → Prop}

theorem LeastSizeIn.uncountable (h : LeastSizeIn N P K)
    (hp : ∀ D ∈ N, IsCountableIn N D → ¬ P D) : omega ∈ K := by
  rcases isOrdinal_omega.mem_or_subset h.2.1.1 with hlt | hs
  · exact hlt
  obtain ⟨D, hd, hi, hD⟩ := h.2.2.1
  have hc := isCountableIn_of_subset h.1 TransitiveModel.omega_mem hs isCountableIn_omega
  exact (hp D hd (isCountableIn_of_hasInjectionIn hd h.1 hi hc) hD).elim

namespace SigmaIdealIn

variable (h : SigmaIdealIn N X J)

include h

omit [TransitiveModel N] in
private theorem no_cover (D : ZFSet.{u}) (hd : D ∈ N) (hc : IsCountableIn N D)
    (hv : CoveringIn X J D) : False := by
  refine h.proper (h.mono ?_ (h.union hd hc hv.1))
  intro x hx
  obtain ⟨S, hs, hx⟩ := hv.2 x hx
  exact mem_sUnion.mpr ⟨S, hs, hx⟩

theorem cov_uncountable (ha : LeastSizeIn N (CoveringIn X J) K) : omega ∈ K :=
  ha.uncountable h.no_cover

theorem cof_uncountable (ha : LeastSizeIn N (CofinalIn N J) K) : omega ∈ K := by
  refine ha.uncountable fun D hd hc hv => h.no_cover D hd hc ⟨hv.1, fun x hx => ?_⟩
  have hm := TransitiveModel.singleton_mem (TransitiveModel.trans h.space hx)
  obtain ⟨S, hs, he⟩ := hv.2 _ hm (h.singleton hx)
  exact ⟨S, hs, he (mem_singleton.mpr rfl)⟩

end SigmaIdealIn

end TopologyByExample.Forcing.Reflection
