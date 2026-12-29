/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boxes
import TopologyByExample.Forcing.SouslinFree.Catch
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Refining an unbounded family of boxes

At a pair covered unboundedly often choose a countable local base in
the first coordinate and a countable family of good sets in the second.
Unboundedly many boxes contain the same refinement after imposing a single
level restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel FarRelationRows CompactPoints CompactPoints.Cells

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {R k I δ ξ η α β U W x : ZFSet.{u}}
  {L : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- One simultaneous refinement contained in unboundedly many boxes. -/
theorem Frequent.refine (h : Frequent V T R k F x ξ) (hT : T.Good V)
    (S : Prepared V R k I) (hd : Definable3 V F) (hx : x ∈ T.X)
    (hξ : ξ ∈ aleph1In V) (hδ : δ ∈ aleph1In V) (h0 : ∅ ∈ δ) (he : Early I δ ξ) :
    ∃ b ∈ T.B, x ∈ b ∧ ∃ O ∈ realsIn V, CompactPoints.Good V R k I δ O ∧
      ∃ a ∈ δ, ∀ γ ∈ aleph1In V, ∃ α ∈ aleph1In V, γ ∈ α ∧ ∃ U ∈ T.B, ∃ W ∈ realsIn V,
        F α U W ∧ b ⊆ U ∧ Below V k I O a W := by
  obtain ⟨C, hc, hs, hcc, hbase⟩ := hT.first x hx
  obtain ⟨A, hA, hAs, hAc, hAg, hcov⟩ :=
    S.setting.exists_family S.noFree hδ h0 hξ he omega_reals (inside_omega S.setting hξ)
  have hw := aleph1In_mem (M := V)
  have hδV := trans hw hδ
  have hB := hT.b_mem
  have hr := realsIn_mem (V := V)
  have hxV := trans hT.x_mem hx
  have hξV := trans hw hξ
  have hI := S.setting.seq_mem
  have hk := S.setting.filt_mem
  let Y := ZFSet.sep (fun α ↦ ∃ U ∈ T.B, ∃ W ∈ realsIn V,
    F α U W ∧ x ∈ U ∧ Inside V R k ξ W) (aleph1In V)
  have hY : Y ∈ V := sep_mem_of_definable
    (by zfdef [hd, S.setting.definable_inside]) hw
  have hu γ (hγ : γ ∈ aleph1In V) : ∃ α ∈ Y, γ ∈ α := by
    obtain ⟨α, hα, hγα, ha⟩ := h γ hγ
    exact ⟨α, ZFSet.mem_sep.mpr ⟨hα, ha⟩, hγα⟩
  obtain ⟨z, hz, hh⟩ := exists_unbounded_piece (prod_mem hc (prod_mem hA hδV))
    (isCountableIn_prod hc (prod_mem hA hδV) hcc
      (isCountableIn_prod hA hδV hAc (isCountableIn_of_mem_aleph1In hδ))) hY
    (R := fun z α ↦ ∃ b ∈ C, ∃ O ∈ A, ∃ a ∈ δ, z = ZFSet.pair b (ZFSet.pair O a) ∧ x ∈ b ∧
      ∃ U ∈ T.B, ∃ W ∈ realsIn V, F α U W ∧ b ⊆ U ∧ Below V k I O a W)
    (by unfold Below At In; zfdef [hd]) hu ZFSet.sep_subset fun α hα ↦ by
      obtain ⟨-, U, hU, W, hW, hF, hxU, hi⟩ := ZFSet.mem_sep.mp hα
      obtain ⟨b, hb, hxb, hbu⟩ := hbase U hU hxU
      obtain ⟨O, hO, a, ha, hb'⟩ := hcov W hW hi
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hb, ZFSet.pair_mem_prod.mpr ⟨hO, ha⟩⟩,
        b, hb, O, hO, a, ha, rfl, hxb, U, hU, W, hW, hF, hbu, hb'⟩
  obtain ⟨b, hb, z', hz', rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨O, hO, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz'
  have hxb : x ∈ b := by
    obtain ⟨α, _, ⟨b', _, O', _, a', _, eq, hxb, _⟩, _⟩ :=
      hh _ (omega_subset_aleph1In ZFSet.omega_zero)
    exact (ZFSet.pair_inj.mp eq).1.symm ▸ hxb
  refine ⟨b, hs hb, hxb, O, hAs hO, (hAg O hO).1, a, ha, fun γ hγ ↦ ?_⟩
  obtain ⟨α, hα, ⟨b', -, O', -, a', -, he, -, hs⟩, hγα⟩ := hh γ hγ
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨α, ZFSet.sep_subset hα, hγα, hs⟩

end TopologyByExample.Forcing.Tracked
