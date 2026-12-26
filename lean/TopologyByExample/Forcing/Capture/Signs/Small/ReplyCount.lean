/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.RuleVariables

/-!
# Choosing countably many replies to the requests

At each stage both types of requests have countably many inputs.
Take one answer per input and collect only those answers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g h x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

open Diagram

variable {C D' E' Q' c' q e d n m : ZFSet.{u}} {N : Device.{u}}

variable {W Y Z U A v l : ZFSet.{u}}

variable {p b J H : ZFSet.{u}}

/-- Only steps answering requests are included. -/
def Replies (N : Device.{u}) (S B A r s w q δ k Y Z D E Q c H : ZFSet.{u}) :=
  ∀ p ∈ H, (∃ z, NameTask S B A r s w δ k Y Z E Q c z p) ∨
    ∃ z, FieldTask N S B A r s q δ Y Z D z p

theorem name_range (h : NameTask S B (indices S B Ω) r s w δ k Y Z E Q c z p) :
    z ∈ ZFSet.prod (early (indices S B Ω) s δ) (early B r δ) ∧ p ∈ ZFSet.prod Ω B := by
  obtain ⟨i, hi, hi', W, hw, hp, rfl, g, hg, rfl, -⟩ := h
  exact ⟨ZFSet.pair_mem_prod.mpr
      ⟨mem_early.mpr ⟨hi, hi'⟩, mem_early.mpr ⟨hw, hp.1⟩⟩,
    ZFSet.pair_mem_prod.mpr ⟨(components hi).1, hg⟩⟩

theorem field_range (h : FieldTask N S B (indices S B Ω) r s q δ Y Z D z p) :
    z ∈ ZFSet.prod (ZFSet.prod (early (indices S B Ω) s δ) (early B r δ))
      (ZFSet.prod (early B r δ) (ZFSet.prod ZFSet.omega ZFSet.omega)) ∧
    p ∈ ZFSet.prod Ω B := by
  obtain ⟨i, hi, hi', W, hw, hp, _, e, he, he', d, hd, n, hn, rfl, g, hg, rfl, -⟩ := h
  exact ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_early.mpr ⟨hi, hi'⟩, mem_early.mpr ⟨hw, hp.1⟩⟩,
        ZFSet.pair_mem_prod.mpr
          ⟨mem_early.mpr ⟨he, he'⟩, ZFSet.pair_mem_prod.mpr ⟨hd, hn⟩⟩⟩,
    ZFSet.pair_mem_prod.mpr ⟨(components hi).1, hg⟩⟩

theorem replies (K : Context V S X B Ω π P I)
    (hr : Ranked V B r) (hs : Ranked V (indices S B Ω) s) (N : Device.{u})
    (hw : w ∈ V) (hq : q ∈ V) (hδ : δ ∈ aleph1In V) (hk : k ∈ V) (hY : Y ∈ V) (hZ : Z ∈ V)
    (hD : D ∈ V) (hE : E ∈ V) (hQ : Q ∈ V) (hc : c ∈ V) :
    ∃ H ∈ V, IsCountableIn V H ∧
      Responses V N S B (indices S B Ω) r s w q δ k Y Z D E Q c H ∧
      Replies N S B (indices S B Ω) r s w q δ k Y Z D E Q c H := by
  have hm := trans aleph1In_mem hδ
  have H := hs.growth.product hr.growth
  have G := H.product (hr.growth.product ((Growth.nat V).product (Growth.nat V)))
  have he := prod_mem K.levels.indices hr.mem
  have ha := Rule.name_def K.stored.domain hr.mem hs.mem hr.graph hs.graph hw hm hk hY hZ
    hE hQ hc
  have hb := Rule.field_def N K.stored.domain hr.mem hs.mem hr.graph hs.graph hq hm hY hZ hD
  obtain ⟨a, ha, ht, hn, h₁⟩ := submit ha (H.mem hδ) (H.count hδ) he fun _ _ ↦ name_range
  obtain ⟨b, hb, hu, hf, h₂⟩ := submit hb (G.mem hδ) (G.count hδ) he fun _ _ ↦ field_range
  exact ⟨_, union_mem ha hb, isCountableIn_union ha hb ht hu,
    ⟨hn.mono (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
      hf.mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩,
    fun p hp ↦ (ZFSet.mem_union.mp hp).imp (h₁ p) (h₂ p)⟩

end Levels

end TopologyByExample.Forcing.CaptureSmall
