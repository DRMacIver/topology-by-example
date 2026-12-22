/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.LaverSlalomFinite

/-!
# Definability of a uniform finite bound on rows of reals

Pad an external list with empty sets where its entries lie outside the model.
The resulting finite function is internal. This lets internal selectors use
an external finite bound on the number of possible prefixes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace MillerApprox

variable {N : Set ZFSet.{u}} [TransitiveModel N]

variable {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {W : ℕ}

/-- Turn an external finite list of internal objects into an internal function. -/
theorem list_function {X : ZFSet.{u}} (hX : X ∈ N)
    (f : Fin W → ZFSet.{u}) (hf : ∀ i, f i ∈ X) :
    ∃ g ∈ funsIn N (zfNat W) X, ∀ i : Fin W, ZFSet.pair (zfNat i.val) (f i) ∈ g := by
  let G (i : Fin W) := ZFSet.pair (zfNat i.val) (f i)
  have hw : ZFSet.omega ∈ N := omega_mem
  have hg : ZFSet.range G ∈ N := finite_range_mem fun i ↦
    pair_mem (trans hw (zfNat_mem_omega _)) (trans hX (hf i))
  refine ⟨_, (mem_funsIn (trans hw (zfNat_mem_omega _)) hX).mpr ⟨hg, ?_, ?_⟩,
    fun i ↦ ZFSet.mem_range_self (f := G) i⟩
  · intro p hp
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, hf i⟩
  intro j hj
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj)
  let i : Fin W := ⟨a, zfNat_mem_iff.mp hj⟩
  refine ⟨f i, ZFSet.mem_range_self (f := G) i, fun y hy ↦ ?_⟩
  obtain ⟨l, he⟩ := ZFSet.mem_range.mp hy
  obtain ⟨hl, rfl⟩ := ZFSet.pair_inj.mp he
  exact congrArg f (Fin.ext (zfNat_injective hl))

/-- The existence of a finite covering list of fixed length is a
definable condition even when the list is quantified externally. -/
theorem definable_width (W : ℕ) (hp : Definable3 N P) :
    Definable2 N (fun i c ↦ ∃ f : Fin W → ZFSet.{u}, ∀ y ∈ powersetIn N ZFSet.omega,
      y ⊆ i → P i y c → ∃ j, f j = y) := by
  classical
  let X := powersetIn N ZFSet.omega
  have hX : X ∈ N := powersetIn_mem omega_mem
  have hw : zfNat W ∈ N := trans omega_mem (zfNat_mem_omega W)
  let Q (i c) := ∃ g ∈ funsIn N (zfNat W) X, ∀ y ∈ X,
    y ⊆ i → P i y c → ∃ j ∈ zfNat W, ZFSet.pair j y ∈ g
  have hq : Definable2 N Q := DefinablePred.bex_const trans (funsIn_mem hw hX)
    (DefinablePred.ball_const trans hX ((PureDelta0.subset 0 2).toDefinablePred.imp
      ((hp.reindex (fun | 0 => 2 | 1 => 0 | _ => 3)).imp
        (DefinablePred.bex_const trans hw
          (Delta0Pred.pair_mem trans nonempty 0 1 2).toDefinable))))
  refine hq.of_iff fun ρ _ ↦ ⟨?_, ?_⟩
  · rintro ⟨g, hg, hh⟩
    have hG := (mem_funsIn hw hX).mp hg
    refine ⟨fun j ↦ apply g (zfNat j.val), fun y hy hsub h ↦ ?_⟩
    obtain ⟨j, hj, hp'⟩ := hh y hy hsub h
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hj)
    exact ⟨⟨a, zfNat_mem_iff.mp hj⟩, apply_eq_of_mem (isFunction_of_isFunc hG.2) hp'⟩
  rintro ⟨f, hf⟩
  let g (i : Fin W) := if f i ∈ X then f i else ∅
  have hg (i) : g i ∈ X := by
    unfold g
    split
    · assumption
    exact (mem_powersetIn omega_mem).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩
  obtain ⟨G, hG, hpair⟩ := list_function hX g hg
  refine ⟨G, hG, fun y hy hsub h ↦ ?_⟩
  obtain ⟨j, rfl⟩ := hf y hy hsub h
  have he : g j = f j := ite_eq_left hy
  exact ⟨_, zfNat_mem_iff.mpr j.isLt, he ▸ hpair j⟩

end MillerApprox

end TopologyByExample.Forcing
