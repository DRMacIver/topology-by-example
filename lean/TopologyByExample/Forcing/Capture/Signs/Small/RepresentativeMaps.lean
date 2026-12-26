/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.TransportList

/-!
# The representative substitution

Different labels force representatives to be distinct. Conversely,
when the new tag is absent from all input variables, every selected
position agrees with its representative on a filter set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Germ Program CaptureGuides Levels Filter Walsh

namespace Station

variable {α β U W f g x y z t a b u v j i l δ Z Y e : ZFSet.{u}}
  {F : ZFSet.{u} → ℕ → ℕ → Series ℕ} {d : ℕ} {C : ℝ}
  (p : Station V S X B)


namespace Chart

open Language

variable {p} (h : p.Chart v f b u F)
include h


theorem separated (ht : t ∈ S) : Distinct p.filter (replace F b u t) := by
  intro i j hne
  have hh := p.distinct h.array h.array (arg_mem p.frame.alg ht _) (arg_mem p.frame.alg ht _)
    (h.output.seq_mem ht _) (h.output.seq_mem ht _) (h.at_output ht i) (h.at_output ht j)
    (h.output.inj ht |>.ne hne)
  filter_upwards [hh] with a ha
  rw [h.at_replace ht, h.at_replace ht] at ha
  exact fun he ↦ ha (congrArg _ he)

theorem covers (ht : t ∈ S) (hc : p.Clear W) (hv : ∀ i, seq v t i ∈ W) :
    Covers p.filter (replace F b u t) (Germ.select F t) := by
  intro i
  have he : seq b t i ∈ Set.range (seq u t) := by rw [h.output.eq ht]; exact ⟨_, rfl⟩
  obtain ⟨j, hj⟩ := he
  have hh := h.at_output ht j
  rw [hj] at hh
  have hp (j i : ℕ) : seq f (joinArg t j) i ∈ W := by rw [h.selected _ ht]; exact hv _
  have he := p.identify h.array h.array (arg_mem p.frame.alg ht _) (arg_mem p.frame.alg ht _)
    (h.output.original.seq_mem ht i) hh (h.labels t ht i) hc (hp _) (hp _)
  refine ⟨j, ?_⟩
  filter_upwards [he] with a ha
  rw [h.at_replace ht, h.selected _ ht] at ha
  exact h.input.inj ht ha

theorem signs_agree (ht : t ∈ S) (hg : p.Good δ W Z) (hv : ∀ i, seq v t i ∈ W)
    (ha : p.Available δ f) (j : ℕ) :
    ∀ᶠ i in p.filter, signs Z v t (replace F b u t i j) = signs Z u t j := by
  have hh := p.holds hg h.array (arg_mem p.frame.alg ht _) (h.output.seq_mem ht _)
    (h.at_output ht j) (fun i ↦ by rw [h.at_replace ht]; exact hv _) ha
  filter_upwards [hh] with i hi
  exact Bool.eq_iff_iff.mpr (by rw [signs_true, signs_true, ← h.at_replace ht]; exact hi)

theorem projects (ht : t ∈ S) {n : ℕ} (hw : ∀ᶠ i in p.filter, Weight (F t i n) d C) :
    Projects p.filter (imageVar (replace F b u t)) (fun i ↦ F t i n)
      (projected p.ultra F (replace F b u) t n) :=
  projection (F := F) (v := replace F b u) h.field h.replace_code p.ultra p.stored ht n hw

theorem tight (ht : t ∈ S) (hc : p.Clear W) (hv : ∀ i, seq v t i ∈ W)
    {n : ℕ} (hw : ∀ᶠ i in p.filter, Weight (F t i n) d C) :
    Tight p.filter (imageVar (replace F b u t)) fun i ↦ F t i n :=
  Covers.tight (u := fun _ ↦ id) (F := F t) (h.covers ht hc hv) hw

theorem projected_table :
    ∃ g ∈ B, ∀ t ∈ S, ∀ n, series g (joinArg t n) = projected p.ultra F (replace F b u) t n := by
  let := Language.numerical p.frame p.stored
  exact store_series (projected_code (F := F) (v := replace F b u) h.field h.replace_code
    p.ultra p.measurable)

theorem residual_table (n : ℕ) :
    ∃ e ∈ B, ∀ t ∈ S, ∀ i, series e (joinArg t i) = residual p.ultra F (replace F b u) t i n := by
  let := Language.numerical p.frame p.stored
  exact residual_code (F := F) (v := replace F b u) h.field h.replace_code p.ultra
    p.measurable n

end Chart

end Station

end TopologyByExample.Forcing.CaptureSmall
