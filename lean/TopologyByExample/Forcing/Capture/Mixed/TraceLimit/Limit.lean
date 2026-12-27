/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Duties
public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Play

/-!
# The limit step for uniform trace extension

The supremum of the cuts of the elementary model is a short limit.
The fusion there suffices regardless of the cofinality of the final
endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

/-- Limit step of the uniform extension induction. -/
theorem law_limit {hi : i ∈ Λ.δ} (hl : Limit i) (ht : Λ.Transfer X hi)
    (hb : Λ.Bounded X hi) (ih : ∀ a ∈ i, ∀ ha : a ∈ Λ.δ,
      Λ.Transfer X ha ∧ Law Λ X ha ∧ Λ.TowerLaw X ha) :
    Law Λ X hi := by
  apply law_of_lt
  intro G hg θ θ' K n h hik a hai' ha hai hak g hs p hp hk hr
  let σ := ZFSet.sUnion (K ∩ i)
  have ho := Λ.ord.mem hi
  have hσo : σ.IsOrdinal := isOrdinal_sUnion fun _ hj ↦ ho.mem (ZFSet.mem_inter.mp hj).2
  have hsi : σ ⊆ i := by
    intro j hj
    obtain ⟨k, hk, he⟩ := ZFSet.mem_sUnion.mp hj
    exact ho.mem_trans he (ZFSet.mem_inter.mp hk).2
  have hσ := hσo.mem_of_subset_of_mem Λ.ord hsi hi
  have hc : K ∩ i ⊆ σ := by
    intro j hj
    obtain ⟨hj, hji⟩ := ZFSet.mem_inter.mp hj
    have h' := elemSubmodel_insert_mem h.model.mem h.model.regular h.model.omega
      h.model.elem.2.2 hj hj
    exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_inter.mpr ⟨h', hl.succ ho hji⟩, ZFSet.mem_insert j j⟩
  obtain ⟨η, hη, -⟩ := model_ladder h.model hik ho hl hak hai'
  obtain ⟨hu, hu', Z, hz, hz', he⟩ := duties hg hl h hik hb hσ hsi hc rfl
  let s : Site Λ X := ⟨i, hi, G, hg, θ, θ', K, n, h, hik, σ, hσ, hsi, hc, rfl,
    hη.short hσo, hη.limit hσo, hu, hu', Z, hz, hz', he, ht, ih⟩
  exact s.extend (a := a) (ZFSet.mem_inter.mpr ⟨hak, hai'⟩) hs hp hk hr

end TopologyByExample.Forcing.CaptureNoNew
