/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Cone.Feasible

/-!
# A feasible scheme for the current row of a signed guide

Pack the sign requests and the field estimates together with the
earlier schemes. Each finite subfamily is feasible, so the
reflected positivity property applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointStation

open TransitiveModel Capture.Trace CaptureTraces CaptureFrame Germ Program JointCheck

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S X B m U Y Z k l r δ q A : ZFSet.{u}} {C : PositiveCone V X m} {N : Device.{u}}

/-- The tag changes the labels but leaves all the recorded comparisons unchanged. -/
def retag (p : JointStation V S X B U k) (hl : l ∈ S) : JointStation V S X B U l :=
  ⟨p.frame, p.stored, p.letters, p.decisions, hl, p.E, p.Q, p.s, p.w, p.c, p.tables, p.book⟩

/-- Combine all the earlier row requests in a single scheme. -/
theorem scheme (p : JointStation V S X (tests V X S) U k)
    (h : Base V X S) (hs : Sections V X) (hf : FreshSections V X)
    (hr : Ranked V (tests V X S) r) (hδ : δ ∈ aleph1In V)
    (ho : JointOps S (tests V X S) (early (tests V X S) r δ))
    (hc : Closed C S (tests V X S) r δ N q) (hn : N.Correct q) (hq : q ∈ V) (g : C.Guide U)
    (hz : Z ∈ tests V X S) (hY : Y ∈ V) (hy : ZFSet.omega ⊆ Y)
    (ha : Diagram.Approved S (tests V X S) (early (tests V X S) r δ) Y Z)
    (hA : A ∈ V) (ht : IsCountableIn V A)
    (he : A ⊆ early (tests V X S) r δ) (hu : A ⊆ realized S (tests V X S) U) :
    ∃ b ∈ tests V X S, Scheme S (tests V X S) C.accepts (row b) ∧
      (∀ f ∈ A, Stronger S b f C.base) ∧
      Requests N S (tests V X S) C.base (early (tests V X S) r δ)
        (arraysOn S (tests V X S) S) p.s p.w q k Y Z U p.E p.Q p.c b := by
  have hd : C.base ⊆ S := fun _ hz ↦ h.tuples_sub C.arity (C.base_subset hz)
  obtain ⟨a, ha', hp⟩ := pack_names p.frame p.stored p.book hr hδ hY p.tag hz
  obtain ⟨b, hb, hp'⟩ := pack_fields p.frame p.stored hr hδ hY hn hq hz hd g.mem
    (g.testFilter h hs) (g.measurable h hs)
  obtain ⟨e, he', hv, hs', hr'⟩ := (rows p ho hn hz he hu).assemble p.frame.alg p.stored hd
    hA ht (fun _ hf ↦ early_sub (he hf)) ha' hp hb hp'
  refine ⟨_, he', ⟨binary_row p.frame.alg he', ?_⟩, hs', hr'⟩
  intro t ht
  exact Feasible.positive h hs hf hc hn g hz ha (p.compatible Z)
    (Adds.finite p.frame.alg.toDomain ho p.letters hy hv ht.1 (fun _ hu ↦ ht.2 hu))

end TopologyByExample.Forcing.CaptureSmall.JointStation
