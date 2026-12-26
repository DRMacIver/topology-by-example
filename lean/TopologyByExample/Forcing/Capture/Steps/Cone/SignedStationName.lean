/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Cone.SignedPanelName
public import TopologyByExample.Forcing.Boolean.IndexedEval

/-!
# Names for all the comparison tables of a signed panel

On any ground set of guide indices the simultaneous maximum principle
gives an internal table of names for certificates. Each certificate
then recovers the station on the corresponding guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Program
open CaptureSmall.JointCheck

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {X S Ω : ZFSet.{u}}
  {U : Set ZFSet.{u}} [TransitiveModel U] {N : Device.{u}}

/-- The certificate formula at an index of a named panel. -/
@[zf_formula]
theorem CaptureSmall.JointCheck.stamp_witness (N : Device.{u}) :
    TreePoset.Uniform.{u} fun V _ ρ ↦ Stamped V N (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6)
      (apply (ρ 7) (ρ 9)) (apply (ρ 8) (ρ 9)) (ρ 0) := by
  have h : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∃ j ∈ V, j = apply (ρ 7) (ρ 9) ∧ ∃ u ∈ V, u = apply (ρ 8) (ρ 9) ∧
        Stamped V N (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) j u (ρ 0) := by
    uform [CaptureFormula.Term.value, stamped_formula N]
  refine h.of_iff fun _ _ _ hρ ↦ ⟨?_, fun h ↦ ⟨_, apply_mem (hρ 7) (hρ 9), rfl,
    _, apply_mem (hρ 8) (hρ 9), rfl, h⟩⟩
  rintro ⟨_, _, rfl, _, _, rfl, h⟩
  exact h

/-- Simultaneously choose names for certificates at every index in the given set. -/
theorem PositiveCone.SignedFamily.station_names (h : Base M.carrier X S)
    (hs₀ : Sections M.carrier X) (ho : Ω ∈ M.carrier)
    (hΩ : ∀ G, ∀ hg : IsGeneric P G, Ω ⊆ aleph1In (M.extend P hg).carrier)
    {n : ∀ G, IsGeneric P G → ZFSet.{u}}
    (C : ∀ G, ∀ hg : IsGeneric P G, PositiveCone (M.extend P hg).carrier X (n G hg))
    (D : P.Name) (hd : ∀ G, ∀ hg : IsGeneric P G, D.eval hg = (C G hg).base)
    (w q J W : P.Name)
    (hw : ∀ G, ∀ hg : IsGeneric P G,
      (C G hg).SignedFamily U N S (w.eval hg) (q.eval hg) (J.eval hg) (W.eval hg)) :
    ∃ T ∈ M.carrier, (∀ η ∈ Ω, IsName P.P (apply T η)) ∧ ∀ η ∈ Ω, ∀ G, ∀ hg : IsGeneric P G,
      Stamped (M.extend P hg).carrier N S (tests (M.extend P hg).carrier X S) (C G hg).base
        (aleph1In (M.extend P hg).carrier) (w.eval hg) (q.eval hg) (apply (J.eval hg) η)
          (apply (W.eval hg) η) (val G (apply T η)) := by
  let ω₁ := name% P [] in V => aleph1In V
  have choose := witnesses% P ho [s := .const (P.checkName h.mem_S), b := .const (h.testsName P),
    d := .const D, o := .const ω₁, v := .const w, t := .const q, j := .const J,
    u := .const W, i := .index P ho] in V for x =>
      Stamped V N s b d o v t (apply j i) (apply u i) x
  simp only [ω₁, forcing_simps, h.eval_testsName hs₀, hd] at choose
  exact choose fun η hη G hg ↦ (hw G hg).signed η (hΩ G hg hη)

end TopologyByExample.Forcing
