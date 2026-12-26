/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.FamilyRelations
public import TopologyByExample.Forcing.Capture.Signs.Models.ExamRewrite
public import TopologyByExample.Forcing.Capture.Signs.Models.NumericExtension

/-!
# A change of basis over a family of forcing orders

Given two arrays of open codes, obtain the two output arrays in the
ground model. In each extension the change of basis can be interpreted
over any larger algebra of tests on the same space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language CaptureEvents CaptureVertices

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {D S B A F A' F' k : ZFSet.{u}}
  {w : Reindex.{u}} {r : ℕ} {m : Language.{u}} [Numerical m] {a : Selection.{u}}

/-- Open codes implementing a change of basis in all generic extensions. -/
structure Changed (P : ForcingPoset M.carrier) (S B : ZFSet.{u}) (w : Reindex.{u}) (r : ℕ)
    (A F A' F' : ZFSet.{u}) : Prop where
  /-- The variable graph has an open name. -/
  labels : CaptureEvents.Code P S A'
  /-- The table of comparisons has an open name. -/
  coefficients : CaptureEvents.Code P S F'
  /-- Interpretation on a larger algebra. -/
  eval : ∀ G, IsGeneric P G → ∀ L, Algebra S L → B ⊆ L →
    Germ.Array S L (CaptureEvents.eval S A G) → CaptureEvents.eval S F G ∈ L →
    Rewritten S L w r (CaptureEvents.eval S A G) (CaptureEvents.eval S F G)
      (CaptureEvents.eval S A' G) (CaptureEvents.eval S F' G)

/-- Implement the change of basis simultaneously at all indices. -/
theorem Selection.Computes.family (h : a.Computes k w) (hw : Known w)
    (hs : Stored M.carrier m.space m.tests) (hk : k ∈ M.carrier)
    (Q : ForcingFamily M.carrier D) (hd : D ∈ M.carrier)
    (ha : A ∈ M.carrier) (hf : F ∈ M.carrier) (r : ℕ) :
    ∃ U ∈ M.carrier, ∃ V ∈ M.carrier, ∀ i, ∀ hi : i ∈ D,
      Changed (Q.poset i hi) m.space m.tests w r
        (apply A i) (apply F i) (apply U i) (apply V i) := by
  have hx := changeToken_mem hs hk r
  obtain ⟨U, hu, hU⟩ := Q.relations a.labels hd hs.domain ha hf hx
  obtain ⟨V, hv, hV⟩ := Q.relations a.coefficients hd hs.domain ha hf hx
  refine ⟨U, hu, V, hv, fun i hi ↦ ⟨(hU i hi).1, (hV i hi).1, ?_⟩⟩
  intro G hg L hL hsub hu hv
  let := numerical_enlarge hL hsub
  exact h.rewritten (m := m.enlarge hL hsub) hw hu hv
    ((hU i hi).2 _ hg) ((hV i hi).2 _ hg)

private theorem array_at {V : Set ZFSet.{u}} [TransitiveModel V] {j : ZFSet.{u}}
    (hj : j ∈ V) (ha : A ∈ V) : ∃ U ∈ V, apply U j = A := by
  have hd : Definable2 V fun _ z ↦ z ∈ A := by zfdef
  obtain ⟨U, hu, -, hU⟩ := collect_sets (singleton_mem hj) ha hd
  exact ⟨U, hu, ZFSet.ext fun z ↦ (hU _ (ZFSet.mem_singleton.mpr rfl) z).trans
    ⟨And.left, fun h ↦ ⟨h, h⟩⟩⟩

/-- Only one index is needed for the initial expansion of the list. -/
theorem Selection.Computes.at_index (h : a.Computes k w) (hw : Known w)
    (hs : Stored M.carrier m.space m.tests) (hk : k ∈ M.carrier)
    (Q : ForcingFamily M.carrier D) (hd : D ∈ M.carrier) {j : ZFSet.{u}} (hj : j ∈ D)
    (ha : A ∈ M.carrier) (hf : F ∈ M.carrier) (r : ℕ) :
    ∃ U V, Changed (Q.poset j hj) m.space m.tests w r A F U V := by
  obtain ⟨R, hr, he⟩ := array_at (trans hd hj) ha
  obtain ⟨T, ht, he'⟩ := array_at (trans hd hj) hf
  obtain ⟨U, -, V, -, h'⟩ := h.family hw hs hk Q hd hr ht r
  rw [← he, ← he']
  exact ⟨_, _, h' _ hj⟩

end TopologyByExample.Forcing.CaptureSmall.Program
