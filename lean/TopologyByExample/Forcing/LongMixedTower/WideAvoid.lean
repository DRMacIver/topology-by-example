/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Poset
import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Copies of the avoiding posets on large sets

The poset which adds a function whose values avoid a given ideal has a copy on every set of
sufficiently large size.

The proof is adapted from `TopologyByExample.Forcing.HechlerQSet.Poset`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Avoid

open TransitiveModel Hechler

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B S : ZFSet.{u}}

/-- The forcing has a copy on every infinite set `O` of size at least the continuum with `O × O` of
the size of `O`. -/
theorem exists_isCopy_of_power {O : ZFSet.{u}} (h1 : O ∈ N) (hωO : ZFSet.omega ⊆ O)
    (hOO : HasInjectionIn N (ZFSet.prod O O) O)
    (hCH : HasInjectionIn N (powersetIn N ZFSet.omega) O) (hB : B ∈ N) (hS : S ∈ N) :
    ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧
    ∃ e ∈ N, IsCopy (small N B S) R O e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  let F := small N B S
  have hFM : F ∈ N := small_mem hB hS
  have hFi : HasInjectionIn N F O := by
    have hp := prod_mem hFS hW
    refine hasInjectionIn_trans hFM (powersetIn_mem hp) h1 (hasInjectionIn_of_subset hFM
      fun f hf ↦ (ZFSet.mem_sep.mp hf).1)
      (hasInjectionIn_trans (powersetIn_mem hp) (powersetIn_mem hW) h1
        (hasInjectionIn_powersetIn_of_hasInjectionIn hp hW ?_) hCH)
    exact hasInjectionIn_trans hp (prod_mem hW hW) hW
      (hasInjectionIn_prod_map hFS hW hW hW isCountableIn_finSeqs_omega (hasInjectionIn_refl hW))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  have hz : ∅ ∈ F := empty_small
  let C := ZFSet.prod FS.{u} F
  have hC : C ∈ N := prod_mem hFS hFM
  have hz0 : ZFSet.pair ∅ ∅ ∈ C := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hz⟩
  have hCi : HasInjectionIn N C O :=
    hasInjectionIn_trans hC (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hFS hFM h1 h1
      (hasInjectionIn_trans hFS hW h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset hW hωO)) hFi)
      hOO
  obtain ⟨e, he, hef, hes, he0⟩ := exists_pointed h1 hC (hωO ZFSet.omega_zero)
    hz0 (hasSurjectionIn_of_hasInjectionIn hC h1 hz0 hCi)
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ O, ∃ η ∈ O, p = ZFSet.pair ξ η ∧
    ∃ s ∈ FS.{u}, ∃ t ∈ FS.{u}, ∃ φ ∈ F, ∃ ψ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
      ZFSet.pair η (ZFSet.pair t ψ) ∈ e ∧ ALe s φ t ψ) (ZFSet.prod O O)
  have hR : R ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 8
        ((pair_pair_mem 5 3 1 10).and ((pair_pair_mem 4 2 0 10).and (delta0_ale 11 8 2 3 1
          0)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [O, FS, F, e, ZFSet.omega]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem h1 h1)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ ↦ and_congr_right fun _ ↦ exists_congr fun η ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun s ↦
        and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
        exists_congr fun φ ↦ and_congr_right fun _ ↦ exists_congr fun ψ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ale_iff
  refine ⟨R, hR, ZFSet.sep_subset, e, he, ⟨fun ξ hξ ↦ ?_, fun s hs φ hφ ↦ ?_, ⟨∅,
    hωO ZFSet.omega_zero, rfl, he0⟩, ⟨∅, hz, rfl⟩, ?_⟩⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    exact ⟨s, hs, φ, hφ, hc⟩
  · obtain ⟨ξ, hξ, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩)
    exact ⟨ξ, hξ, h⟩
  · intro ξ hξ η hη s hs t ht φ hφ ψ hψ h h'
    constructor
    · intro hp
      obtain ⟨-, ξ', -, η', -, hp, s', -, t', -, φ', -, ψ', -, h1, h2, hle⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h' h2)
      exact hle
    · exact fun hle ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl,
        s, hs, t, ht, φ, hφ, ψ, hψ, h, h', hle⟩

end TopologyByExample.Forcing.Avoid
