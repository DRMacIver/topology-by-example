/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Compact
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A common point for fibres avoiding one closed set

Consider a family of closed sets meeting a compact subset of the remainder.
Take a minimal closed subset meeting each member and remove one isolated point.
At least one member now misses the remaining closed set. Every member missing
it has to contain the removed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

namespace Space

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {H F : ZFSet.{u}}

/-- A nonempty family of closed sets meeting a compactum in the remainder admits
a nonvacuous restriction by avoidance on which the intersection is nonempty. -/
theorem isolated_hit (h : T.Good V) (hH : H ∈ V) (hh : T.Closed H) (hr : H ⊆ T.R)
    (hF : F ∈ V) (hf : ∀ D ∈ F, T.Closed D ∧ ∃ x ∈ D, x ∈ H) (hn : ∃ D, D ∈ F) :
    ∃ C ∈ V, T.Closed C ∧ ∃ t ∈ T.R, (∃ D ∈ F, ∀ x ∈ D, x ∉ C) ∧
      ∀ D ∈ F, (∀ x ∈ D, x ∉ C) → t ∈ D := by
  let S := ZFSet.sep (fun E ↦ T.Closed E ∧ ∀ D ∈ F, ∃ x ∈ D, x ∈ E) (powersetIn V H)
  have hK := h.k_mem
  have hB := h.b_mem
  have hS : S ∈ V := sep_mem_of_definable (by unfold Closed Adh; zfdef) (powersetIn_mem hH)
  have hHS : H ∈ S := ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn hH).mpr ⟨hH, subset_rfl⟩, hh, fun D hd ↦ (hf D hd).2⟩
  obtain ⟨A, hA, hHA, hAS, hchain, hmax⟩ := exists_maximal_pairwise hS (singleton_mem hH)
    (R := fun E E' ↦ E ⊆ E' ∨ E' ⊆ E) (by zfdef) (fun _ _ h ↦ h.symm)
    (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hHS)
    (fun _ h _ h' hn ↦ (hn ((ZFSet.mem_singleton.mp h).trans
      (ZFSet.mem_singleton.mp h').symm)).elim)
  have hha := hHA (ZFSet.mem_singleton.mpr rfl)
  have hall E (hE : E ∈ A) := (ZFSet.mem_sep.mp (hAS hE)).2
  let J := ZFSet.sep (fun x ↦ ∀ E ∈ A, x ∈ E) H
  have hJ : J ∈ V := sep_mem_of_definable (by zfdef) hH
  have hJE E (hE : E ∈ A) : J ⊆ E := fun _ hx ↦ (ZFSet.mem_sep.mp hx).2 E hE
  have hj : T.Closed J := by
    refine ⟨fun _ hx ↦ hh.1 (hJE _ hha hx), fun x hx had ↦ ZFSet.mem_sep.mpr
      ⟨hh.2 x hx (had.mono (hJE _ hha)), fun E hE ↦ ?_⟩⟩
    exact (hall E hE).1.2 x hx (had.mono (hJE E hE))
  have hmeet D (hD : D ∈ F) : ∃ x ∈ D, x ∈ J := by
    obtain ⟨x, hx, hxA⟩ := directed_compact h (trans hF hD) (hf D hD).1 hA
      (fun E hE ↦ (hall E hE).1) ⟨H, hha⟩ (fun E hE E' hE' ↦ by
        by_cases he : E = E'
        · exact ⟨E, hE, subset_rfl, he ▸ subset_rfl⟩
        rcases hchain E hE E' hE' he with hs | hs
        exacts [⟨E, hE, subset_rfl, hs⟩, ⟨E', hE', hs, subset_rfl⟩])
      fun E hE ↦ (hall E hE).2 D hD
    exact ⟨x, hx, ZFSet.mem_sep.mpr ⟨hxA _ hha, hxA⟩⟩
  obtain ⟨D, hD⟩ := hn
  obtain ⟨x, -, hx⟩ := hmeet D hD
  have hJR : J ⊆ T.R := fun _ hx ↦ hr (hJE _ hha hx)
  obtain ⟨t, ht, b, hb, htb, huniq⟩ := h.scattered J hJ hj hJR ⟨x, hx⟩
  let C := J ∩ (T.K \ b)
  have hC : C ∈ V := inter_mem hJ (sdiff_mem hK (trans hB hb))
  have hc : T.Closed C := hj.inter (h.clopen b hb).2
  have hCE E (hE : E ∈ A) : C ⊆ E := fun _ hx ↦ hJE E hE (ZFSet.mem_inter.mp hx).1
  refine ⟨C, hC, hc, t, hJR ht, ?_, fun D hD hd ↦ ?_⟩
  · by_contra! hn
    have hCS : C ∈ S := ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hH).mpr ⟨hC, hCE _ hha⟩, hc, hn⟩
    have hCA := (hmax C hCS).resolve_right fun ⟨E, hE, h⟩ ↦ h (.inl (hCE E hE))
    exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (hJE C hCA ht)).2).2 htb
  · obtain ⟨y, hy, hyJ⟩ := hmeet D hD
    by_cases hyb : y ∈ b
    · exact huniq y hyJ hyb ▸ hy
    exact (hd y hy (ZFSet.mem_inter.mpr ⟨hyJ,
      ZFSet.mem_sdiff.mpr ⟨hj.1 hyJ, hyb⟩⟩)).elim

end Space

end TopologyByExample.Forcing.Tracked
