/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.ChartDomain
public import TopologyByExample.Forcing.Capture.Frame.Events.VariableEvents

/-!
# Countable unions of domains along a chart

The restricted graphs need not be chosen uniformly. Instead the
actual graph of the family is internal, and the countably many
domains are given by a ground family of event codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel ForcingPoset CaptureVertices CaptureFrame

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X S T E I U b : ZFSet.{u}} {v : ZFSet.{u} → P.ElementName T}

/-- Join any internal countable family of domains along the same chart. -/
theorem AlongChart.indexed {F : ZFSet.{u} → ZFSet.{u}}
    (h : Base M.carrier X S) (hv : VariableFamily S v) (hu : U ∈ M.carrier)
    (hb : b ∈ M.carrier) (hi : I ∈ M.carrier) (hc : IsCountableIn M.carrier I)
    (hd : Definable2 M.carrier fun i A ↦ A = F i)
    (hf : ∀ i ∈ I, Code P U (F i))
    (ha : ∀ i ∈ I, AlongChart X S U b (F i) v)
    (he : ∀ x : P.Generics, ∀ u ∈ U, Happens E x.val u ↔ ∃ i ∈ I, Happens (F i) x.val u) :
    AlongChart X S U b E v := by
  have hp := prod_mem P.P_mem hu
  obtain ⟨A, ha', -, hA⟩ := exists_selector_of_definable hi (powersetIn_mem hp) hd
    fun i h ↦ ⟨_, (mem_powersetIn hp).mpr ⟨(hf i h).mem, (hf i h).sub⟩, rfl⟩
  intro x
  let W := (M.extend _ x.property).carrier
  have hiw : M.carrier ⊆ W := subset_genericExtension _ x.property.one_mem
  have hw := h.lift hiw
  have hcw : IsCountableIn W I := by
    obtain ⟨f, hf, hh⟩ := hc
    exact ⟨f, hiw hf, hh⟩
  let R i := through U b (Happens (apply A i) x.val)
  have hr : Definable2 W R := by
    have hgw : genericSet P x.val ∈ W := genericSet_mem_genericExtension _ x.property.toIsFilter
    have huw := hiw hu
    have hbw := hiw hb
    have haw := hiw ha'
    have hd' : Definable2 W fun i t ↦ ∃ u ∈ U,
        (∃ p ∈ genericSet P x.val, At (apply A i) p u) ∧ apply b u = t := by
      zfdef [def_at, def_app, app_mem]
    exact hd'.of_iff fun _ _ ↦ by simp only [R, through, Happens, mem_genericSet x.property.subset]
  have hh i (h : i ∈ I) : PartialGraph W X S (fun t ↦ (v t).eval x) (R i) := by
    unfold R
    rw [hA _ h]
    exact ha i h x
  obtain ⟨g, hg, heq⟩ := PartialGraph.indexed hw (hv.graph h.mem_S h.domain x) (hiw hi) hcw hr hh
  refine ⟨g, hg, fun t ht z hz ↦ (heq t ht z hz).trans (and_congr_left fun _ ↦ ?_)⟩
  constructor
  · rintro ⟨i, hi, u, hu, h, e⟩
    exact ⟨u, hu, (he x u hu).mpr ⟨i, hi, hA i hi ▸ h⟩, e⟩
  rintro ⟨u, hu, h, e⟩
  obtain ⟨i, hi, hh⟩ := (he x u hu).mp h
  exact ⟨i, hi, u, hu, (hA i hi).symm ▸ hh, e⟩

end TopologyByExample.Forcing.CaptureEvents
