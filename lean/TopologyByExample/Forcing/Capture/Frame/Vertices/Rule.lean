/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.History
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Stage

/-!
# Definability of the recursion rule

The same formula works at successor and limit stages. Each record is tested
against the unions and the set of points supplied by all earlier records.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B α κ A r : ZFSet.{u}}

/-- A stage satisfies the construction rule over the specified history. -/
def Rule (b : Plan V) (B α r y : ZFSet.{u}) : Prop :=
  Progress b α (history B 0 α r) (history ∅ 1 α r) (gather 2 α r)
    (apply y (zfNat 0)) (apply y (zfNat 1)) (apply y (zfNat 2))

/-- The rule is first-order with the plan and initial forest as parameters. -/
theorem definable_rule (b : Plan V) (hb : B ∈ V) : Definable3 V (Rule b B) := by
  have h₀ := trans (omega_mem (M := V)) (zfNat_mem_omega 0)
  have h₁ := trans (omega_mem (M := V)) (zfNat_mem_omega 1)
  have h₂ := trans (omega_mem (M := V)) (zfNat_mem_omega 2)
  have he := empty_mem V
  have hc := cantorRealsIn_mem (M := V)
  have h : Definable3 V fun α r y ↦
      Forest V (apply y (zfNat 0)) ∧ IsCountableIn V (apply y (zfNat 0)) ∧
      history B 0 α r ⊆ apply y (zfNat 0) ∧
      Seals V (apply y (zfNat 0)) (apply y (zfNat 1)) ∧
      IsCountableIn V (apply y (zfNat 1)) ∧ history ∅ 1 α r ⊆ apply y (zfNat 1) ∧
      apply y (zfNat 2) ∈ cantorRealsIn V ∧ apply y (zfNat 2) ∉ gather 2 α r ∧
      (∀ T ∈ history B 0 α r, b.target.At α T → InTreeBody (apply y (zfNat 2)) T) ∧
      (∀ S ∈ history B 0 α r, ∀ T ∈ history B 0 α r, ¬ Common (history B 0 α r) S T →
        ¬ (InTreeBody (apply y (zfNat 2)) S ∧ InTreeBody (apply y (zfNat 2)) T)) ∧
      Sections V (history ∅ 1 α r) (apply y (zfNat 2)) (apply y (zfNat 1)) ∧
      b.Accepts α (history B 0 α r) (apply y (zfNat 1)) ∧
      b.Acted α (history B 0 α r) (apply y (zfNat 0)) := by
    zfdef [def_app, app_mem, def_history 0 hb, history_mem 0 hb, def_history 1 he,
      history_mem 1 he, def_gather 2, gather_mem 2, definable_forest,
      definable1_isCountableIn, definable_seals, b.target.definable_at sacksP_mem,
      definable_common, definable_body, definable_sections, b.definable_accepts, b.definable_acted]
  refine h.of_iff fun _ _ ↦ ⟨?_, fun h ↦ ⟨h.forest, h.count, h.inc, h.sealed, h.countK,
    h.incK, h.vertex, h.fresh, h.hit, h.disjoint, h.sections, h.accepts, h.acted⟩⟩
  rintro ⟨hj, hc, hi, hs, hck, hik, hv, hf, ht, hd, hsec, ha, h⟩
  exact ⟨hj, hc, hi, hs, hck, hik, hv, hf, ht, hd, hsec, ha, h⟩

/-- A history and its restriction to the current stage give identical requirements. -/
theorem rule_restrict (b : Plan V) (hf : ZFSet.IsFunc κ A r) (hα : α ⊆ κ) (y : ZFSet.{u}) :
    Rule b B α (restrict r α) y ↔ Rule b B α r y := by
  unfold Rule history
  rw [gather_restrict 0 hf hα, gather_restrict 1 hf hα, gather_restrict 2 hf hα]

end TopologyByExample.Forcing.CaptureVertices
