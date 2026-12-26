/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.PanelName
public import TopologyByExample.Forcing.Capture.Steps.Cone.SignedPanel

/-!
# A name for signed guides in every prefix extension

Apply the maximum principle to the signed panel formula with names
for the labelling of vertices, the numerical token and the family
of schedules. The prefix may choose different schedules at different
guide indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Program
open CaptureSmall.JointCheck

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X S : ZFSet.{u}}
  {U : Set ZFSet.{u}} [TransitiveModel U] {N : Device.{u}}

attribute [zf_formula] CaptureSmall.JointCheck.signed_panel

/-- A single name supplies signed guides throughout the forcing extension. -/
theorem signed_panel_name (hu : U ⊆ M.carrier)
    (h : Base M.carrier X S) (hs₀ : Sections M.carrier X)
    {n : ∀ G, IsGeneric P G → ZFSet.{u}}
    (C : ∀ G, ∀ hg : IsGeneric P G, PositiveCone (M.extend P hg).carrier X (n G hg))
    (D I : P.Name) (hd : ∀ G, ∀ hg : IsGeneric P G, D.eval hg = (C G hg).base)
    (hi : ∀ G, ∀ hg : IsGeneric P G, I.eval hg = (C G hg).poset.P)
    (hs : ∀ G, ∀ hg : IsGeneric P G, Sections (M.extend P hg).carrier X)
    (hf : ∀ G, ∀ hg : IsGeneric P G, FreshSections (M.extend P hg).carrier X)
    (hcc : ∀ G, ∀ hg : IsGeneric P G, TraceCCC (M.extend P hg).carrier X)
    (hc : ∀ G, ∀ hg : IsGeneric P G, CHIn (M.extend P hg).carrier)
    (hl : ∀ G, ∀ hg : IsGeneric P G, Localizes U (M.extend P hg).carrier X)
    (w q J : P.Name)
    (hw : ∀ G, ∀ hg : IsGeneric P G, IsInjection (aleph1In (M.extend P hg).carrier) X (w.eval hg))
    (hn : ∀ G, ∀ hg : IsGeneric P G, N.Correct (q.eval hg)) :
    ∃ W : P.Name, ∀ G, ∀ hg : IsGeneric P G,
      (C G hg).SignedFamily U N S (w.eval hg) (q.eval hg) (J.eval hg) (W.eval hg) := by
  obtain ⟨A, K, hk⟩ := CaptureFormula.scales U
  let Ω := name% P [] in V => aleph1In V
  have choose := witness% P [s := P.checkName h.mem_S, b := h.testsName P, d := D, i := I,
    a := P.checkName (hu hk.widths.mem), k := P.checkName (hu hk.sizes.mem), o := Ω,
    v := w, t := q, j := J] in V for W => SignedPanel V N s b d i a k o v t j W
  simp only [Ω, forcing_simps, h.eval_testsName hs₀, hd, hi] at choose
  have ext G (hg : IsGeneric P G) : M.carrier ⊆ (M.extend P hg).carrier :=
    subset_genericExtension _ hg.one_mem
  obtain ⟨W, hW⟩ := choose fun G hg ↦ (C G hg).signed_panel_formula (hu.trans (ext G hg))
    (h.lift (ext G hg)) (hs G hg) (hf G hg) (hcc G hg) (hc G hg) (hl G hg) hk
    (w.mem_extend hg) (hw G hg) (hn G hg) (q.mem_extend hg) (J.mem_extend hg)
  exact ⟨W, fun G hg ↦ (C G hg).signed_panel_of (hu.trans (ext G hg)) (h.lift (ext G hg))
    (hs G hg) (hf G hg) (hc G hg) (hl G hg) hk (W.mem_extend hg) (hW G hg)⟩

end TopologyByExample.Forcing.PositiveCone
