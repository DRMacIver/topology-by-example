/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Cells.Basic

/-!
# Meeting a task with a cell

Increase the rank by one and insert a specified task. Coherence
then gives a pair of ordinals from that task and a neighbourhood
such that all sufficiently late points in that neighbourhood belong
to the original cell.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open PartitionTight hiding reals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I θ K A t d W y : ZFSet.{u}}

private theorem exists_between (S : PointSetting V R k I) (h : Params V θ K R k I)
    (hW : W ∈ realsIn V) (hWK : W ∈ K) (hy : y ∈ K) (hi : Inside V R k y W) :
    ∃ O ∈ realsIn V, O ∈ K ∧ Far R (co W) O ∧ Inside V R k y O := by
  have hR := h.rel
  have hk := h.list
  have hP := h.real
  have hω := h.omega_mem h.rel
  have hn : ∃ x, x ∈ K := ⟨y, hy⟩
  obtain ⟨F, hF, hyF, hWF⟩ := hi
  obtain ⟨O, hO, h1, h2⟩ := S.between (co_mem hW) hF hWF
  obtain ⟨O, ho, hO⟩ := h.pick (sep_mem_model h.toModel hP (R := fun O ↦
    (∃ C ∈ realsIn V, (∀ n ∈ ZFSet.omega.{u}, (n ∈ C → n ∉ W) ∧ (n ∉ W → n ∈ C)) ∧
      ZFSet.pair C O ∈ R) ∧ InsideB (realsIn V) ZFSet.omega R k y O)
      (by unfold InsideB; bdef hn))
    ⟨O, ZFSet.mem_sep.mpr ⟨hO, ⟨_, co_mem hW, fun n hn ↦ ⟨fun h ↦ (mem_co.mp h).2,
      fun h ↦ mem_co.mpr ⟨hn, h⟩⟩, h1⟩, (Setting.inside_iff hO).mp ⟨F, hF, hyF, h2⟩⟩⟩
  obtain ⟨hO, ⟨C, hC, hc, h1⟩, h2⟩ := ZFSet.mem_sep.mp hO
  obtain rfl : C = co W := ZFSet.ext fun n ↦ ⟨fun hn ↦ mem_co.mpr ⟨sub_omega hC hn,
    (hc n (sub_omega hC hn)).1 hn⟩, fun hn ↦ (hc n (mem_co.mp hn).1).2 (mem_co.mp hn).2⟩
  exact ⟨O, hO, ho, h1, (Setting.inside_iff hO).mpr h2⟩

theorem Params.exists_task (S : PointSetting V R k I) (h : Params V θ K R k I)
    (hA : Usable V R k I K A) (ht : t ∈ labels V K) (hdK : d ∈ K) (hd : IsTask V {∅} d) :
    ∃ γ ∈ Model.height V K, ∃ β ∈ Model.height V K, ZFSet.pair ∅ (ZFSet.pair γ β) ∈ d ∧
      ∃ O ∈ realsIn V, O ∈ K ∧ ∃ y ∈ Model.height V K, At I y β ∧ Inside V R k y O ∧
        ∀ η ∈ Model.height V K, At I η γ → In k η O → Cell V R k I K A t η := by
  obtain ⟨r₀, e₀, a, rfl, hr₀, heK, haK, hec, he₀, ha⟩ := exists_of_mem_indices ht
  obtain rfl := ZFSet.mem_singleton.mp ha
  have hins : insert d e₀ ∈ K := elemSubmodel_insert_mem h.mem h.regular h.omega h.elem.2.2
    hdK heK
  obtain ⟨y, _, hy, e, he, X, hX, r, hr, γ, hγ, α, hα, W, hW, hc, hd', hco, hr', he',
    hx, hWK, hat, hi, hs⟩ := hA _ (mem_indices.mpr
    ⟨isLimitOrdinal_omega.2.2 r₀ hr₀, hins, haK,
      isCountableIn_insert (h.trans hdK) (h.trans heK) hec,
      fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hd) (he₀ x), ha⟩)
  simp only [fst_pair, snd_pair] at hr' he'
  have hγ1 := (ZFSet.mem_inter.mp hγ).2
  have hδ {ζ} (hz : ζ ∈ γ) := (isOrdinal_aleph1In.mem h.height_mem).isTransitive _ hγ hz
  obtain ⟨γ', hγ', hαγ, hγX, hcat⟩ := hco r hr γ hγ1 hx r₀ (hr' (ZFSet.mem_insert _ _)) α hα
  obtain ⟨β, hβ, hβd⟩ := hcat d (he' (ZFSet.mem_insert _ _))
  obtain ⟨O, hO, hOK, hfar, hi'⟩ := exists_between S h hW hWK (ZFSet.mem_inter.mp hy).1 hi
  refine ⟨γ', hδ hγ', β, hδ hβ, hβd, O, hO, hOK, y, hy, hat β hβ, hi',
    fun η hη ha hin ↦ ⟨hη, e, he, X, hX, r₀, hr₀, γ', hδ hγ', α, hαγ, W, hW,
      hc, hd', hco, ?_, ?_, hγX, hWK, fun ζ hζ ↦ S.at_anti hζ ha, ⟨O, hO, hin, hfar⟩, hs⟩⟩
  · rw [fst_pair]
  · rw [snd_pair, fst_pair]
    exact fun _ h ↦ he' (ZFSet.mem_insert_of_mem _ h)

end TopologyByExample.Forcing.CompactPoints.Cells
