/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Poset
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# The poset of trees guided by an ultrafilter is σ-centred

Conditions with the same stem form a centred set, and there are countably many stems. In
particular the poset satisfies the countable chain condition.

The poset is taken from notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Hechler Avoid Tower IndependentSplitting

variable {N : Set ZFSet.{u}} [TransitiveModel N] {U s : ZFSet.{u}}

/-- The conditions with stem `s`. -/
private noncomputable def fibre (N : Set ZFSet.{u}) [TransitiveModel N] (U s : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ φ ∈ dual N U, p = ZFSet.pair s φ) (ZFSet.prod FS (dual N U))

/-- The poset is σ-centred. -/
theorem isSigmaCentredIn_treePoset (hU : IsUltrafilterIn N U) :
    IsSigmaCentredIn N (treePoset N hU) := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hF : FS.{u} ∈ N := FS_mem
  have hd := dual_mem (N := N) hU.mem
  have hP := (treePoset N hU).P_mem
  have hQ := powersetIn_mem hP
  have hC {s : ZFSet.{u}} (hs : s ∈ FS.{u}) : fibre N U s ∈ powersetIn N (treePoset N hU).P := by
    have hsN := trans hF hs
    exact (mem_powersetIn hP).mpr ⟨sep_mem_of_definable (by zfdef) hP, ZFSet.sep_subset⟩
  let 𝒞 := ZFSet.sep (fun X ↦ ∃ s ∈ FS.{u}, ∀ p ∈ (treePoset N hU).P, p ∈ X ↔
    ∃ φ ∈ dual N U, p = ZFSet.pair s φ) (powersetIn N (treePoset N hU).P)
  have h𝒞 : 𝒞 ∈ N := sep_mem_of_definable (by zfdef) hQ
  have hm {X : ZFSet.{u}} : X ∈ 𝒞 ↔ ∃ s ∈ FS.{u}, X = fibre N U s := by
    constructor
    · intro hX
      obtain ⟨hX, s, hs, h⟩ := ZFSet.mem_sep.mp hX
      refine ⟨s, hs, ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩⟩
      · have := ((mem_powersetIn hP).mp hX).2 hp
        exact ZFSet.mem_sep.mpr ⟨this, (h p this).mp hp⟩
      · exact (h p (ZFSet.mem_sep.mp hp).1).mpr (ZFSet.mem_sep.mp hp).2
    · rintro ⟨s, hs, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨hC hs, s, hs, fun p hp ↦ ZFSet.mem_sep.trans (and_iff_right hp)⟩
  refine ⟨𝒞, h𝒞, ?_, fun X hX ↦ ?_, fun p hp ↦ ?_⟩
  · -- a set of the family is determined by the stem of its members
    obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable h𝒞 hF (P := fun X s ↦
      ∃ φ ∈ dual N U, ZFSet.pair s φ ∈ X) (by zfdef) fun X hX ↦ by
        obtain ⟨s, hs, rfl⟩ := hm.mp hX
        have h0 := empty_dual (N := N) (exists_mem_ultrafilter hU)
        exact ⟨s, hs, ∅, h0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0⟩, ∅, h0, rfl⟩⟩
    have key {X : ZFSet.{u}} (hX : X ∈ 𝒞) : X = fibre N U (apply g X) := by
      obtain ⟨φ, -, hφ⟩ := hgs X hX
      obtain ⟨s, hs, rfl⟩ := hm.mp hX
      obtain ⟨-, ψ, -, he⟩ := ZFSet.mem_sep.mp hφ
      exact congrArg _ (ZFSet.pair_inj.mp he).1.symm
    refine hasInjectionIn_trans h𝒞 hF hW ⟨g, hg, hgf, fun X hX Y hY z _ h1 h2 ↦ ?_⟩
      isCountableIn_finSeqs_omega
    have hfn := isFunction_of_isFunc hgf
    rw [key hX, key hY, apply_eq_of_mem hfn h1, apply_eq_of_mem hfn h2]
  · obtain ⟨s, hs, rfl⟩ := hm.mp hX
    refine ⟨ZFSet.sep_subset, fun A hA hAC ⟨n, f, hf, hfb⟩ ↦ ?_⟩
    have aux (k : ℕ) : ∀ B ∈ N, B ⊆ fibre N U s → ∀ g ∈ N, IsBijection (zfNat k) B g →
        ∃ φ ∈ dual N U, ∀ q ∈ B, (treePoset N hU).Le (ZFSet.pair s φ) q := by
      induction k with
      | zero =>
        intro B _ _ g _ hgB
        refine ⟨∅, empty_dual (exists_mem_ultrafilter hU), fun q hq ↦ ?_⟩
        obtain ⟨i, hi, _⟩ := hgB.2.2 q hq
        exact (ZFSet.notMem_empty _ hi).elim
      | succ k ih =>
        intro B hB hBC g hg hgB
        obtain ⟨q, hq, h1, h2, h3⟩ := b3_isBijection_sdiff_singleton hB hg hgB
        obtain ⟨φ, hφ, hle⟩ := ih _ h1 (fun x hx ↦ hBC (ZFSet.mem_sdiff.mp hx).1) _ h2 h3
        obtain ⟨-, ψ, hψ, rfl⟩ := ZFSet.mem_sep.mp (hBC hq)
        refine ⟨_, union_mem_dual hU hφ hψ, fun x hx ↦ ?_⟩
        by_cases hxq : x = ZFSet.pair s ψ
        · exact hxq ▸ union_le_right hs hφ hψ
        · exact (union_le_left hs hφ hψ).trans (hle x (ZFSet.mem_sdiff.mpr
            ⟨hx, fun h ↦ hxq (ZFSet.mem_singleton.mp h)⟩))
    obtain ⟨φ, hφ, hle⟩ := aux n A hA hAC f hf hfb
    exact ⟨_, pair_mem_treePoset.mpr ⟨hs, hφ⟩, hle⟩
  · obtain ⟨s, hs, φ, hφ, rfl⟩ := exists_of_mem_treePoset hp
    exact ⟨_, hm.mpr ⟨s, hs, rfl⟩, ZFSet.mem_sep.mpr ⟨hp, φ, hφ, rfl⟩⟩

/-- The poset satisfies the countable chain condition. -/
theorem hasCCC_treePoset (hU : IsUltrafilterIn N U) : HasCCC N (treePoset N hU) :=
  isSigmaCentredIn_implies_hasCCC _ (isSigmaCentredIn_treePoset hU)

end TopologyByExample.EightModels.Trees
