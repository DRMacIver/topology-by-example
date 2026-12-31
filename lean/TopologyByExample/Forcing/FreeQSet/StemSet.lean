/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Basic
public import TopologyByExample.Forcing.HechlerSplitting.Transfer
import TopologyByExample.Forcing.FreeQSet.Order
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Stems that occur in a dense set

Starting at a fixed condition, collect the stems of all stronger conditions
in the dense set. The resulting family can accommodate every finite list of
additional promises consistent with the starting stem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R Y e a B C D : ZFSet.{u}}

/-- Combine two lists at the same stem. -/
theorem union_promises (hY : Y ∈ V) (hB : B ∈ sepB V Y) (hC : C ∈ sepB V Y)
    (hb : NoConflict a B) (hc : NoConflict a C) : B ∪ C ∈ sepB V Y ∧ NoConflict a (B ∪ C) :=
  ⟨union_mem_finSubsetsIn (prod_mem omega_mem hY) hB hC, fun n hn s hs hns x hx ↦
    (ZFSet.mem_union.mp hx).elim (hb n hn s hs hns x) (hc n hn s hs hns x)⟩

/-- A family of stems in the model witnessing density below a condition. -/
theorem Copy.dense_stems (h : Copy V Y R e) (he : e ∈ V) (hY : Y ∈ V)
    (pre : Hechler.IsPre (aleph1In V) R)
    (ha : a ∈ sepA V) (hB : B ∈ sepB V Y) (hc : NoConflict a B)
    (hd : D ∈ V) (dense : ∀ p ∈ aleph1In V, ∃ r ∈ D, ZFSet.pair r p ∈ R) :
    ∃ H ∈ V, H ⊆ sepA V ∧
      (∀ F ∈ sepB V Y, NoConflict a F → ∃ d ∈ H, NoConflict d F) ∧
      ∀ d ∈ H, a ⊆ d ∧ ∃ r ∈ D, r ∈ aleph1In V ∧ ∃ C ∈ sepB V Y,
        B ⊆ C ∧ apply e r = ZFSet.pair d C ∧ NoConflict d C := by
  let P (d) := a ⊆ d ∧ ∃ r ∈ D, r ∈ aleph1In V ∧ ∃ C ∈ sepB V Y,
    B ⊆ C ∧ apply e r = ZFSet.pair d C
  have hP : Definable1 V P := by
    have hav := trans sepA_mem ha
    have hbe := sepB_mem hY
    have hbv := trans hbe hB
    have ho := aleph1In_mem (M := V)
    unfold P
    zfdef
  refine ⟨_, sep_mem_of_definable hP sepA_mem, ZFSet.sep_subset, fun F hF hf ↦ ?_,
    fun d hD ↦ ?_⟩
  · obtain ⟨hs, hc'⟩ := union_promises hY hB hF hc hf
    have hBF := mem_sepP.mpr ⟨ha, hs, hc'⟩
    obtain ⟨p, hp, hep⟩ := h.onto _ hBF
    obtain ⟨r, hr, hrp⟩ := dense _ hp
    have hro := pre.left hrp
    obtain ⟨d, hda, C, hC, her, hnc⟩ := exists_of_mem_sepP (h.mem hro)
    have hle := (h.le_iff hY hro hp).mp hrp
    rw [her, hep] at hle
    obtain ⟨-, -, had, hbfc⟩ := sepLe_iff.mp hle
    refine ⟨d, ZFSet.mem_sep.mpr ⟨hda, had, r, hr, hro, C, hC, ?_, her⟩,
      fun n hn s hs hns x hx ↦ hnc n hn s hs hns x (hbfc (ZFSet.mem_union.mpr (.inr hx)))⟩
    exact fun _ hx ↦ hbfc (ZFSet.mem_union.mpr (.inl hx))
  · obtain ⟨-, had, r, hr, hro, C, hC, hbc, her⟩ := ZFSet.mem_sep.mp hD
    have hmem := h.mem hro
    rw [her] at hmem
    exact ⟨had, r, hr, hro, C, hC, hbc, her, (mem_sepP.mp hmem).2.2⟩

end TopologyByExample.Forcing.FreeQSet
