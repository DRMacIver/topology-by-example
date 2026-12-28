/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.JointDemand
public import TopologyByExample.Forcing.Capture.Frame.Formula.Panel
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.RuleReplies
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.RuleTerms

/-!
# The additional task for a stage of a signed guide

Ask for a single scheme enforcing the earlier sign and evaluation
requirements for some trial filter. Once the earlier test decisions
are settled, changing to the actual guide leaves the requirements
unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open TransitiveModel Capture.Trace Germ Program TreePoset
open Levels (Valid Numeric Moving Wanted Standard Agreement)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S B D A U E Q c v f t J C U' E' Q' c' b Y Z δ r s w k q : ZFSet.{u}}
  {N : Device.{u}}

/-- A trial filter and tables with a scheme meeting all the associated requirements. -/
def Action (V : Set ZFSet.{u}) (N : Device.{u}) (S B D A r s w q J δ C b : ZFSet.{u}) :=
  ∃ k ∈ V, ∃ Y ∈ V, ∃ Z ∈ V, apply J δ = Levels.mark k Y Z ∧
    ∃ U ∈ V, ∃ E ∈ V, ∃ Q ∈ V, ∃ c ∈ V, Trial S B D r A C U E Q c ∧
      Requests N S B D (early B r δ) A s w q k Y Z U E Q c b

theorem trial_formula (S B D r A C U E Q c : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Trial (ρ S) (ρ B) (ρ D) (ρ r) (ρ A) (ρ C) (ρ U) (ρ E) (ρ Q) (ρ c) := by
  refine Uniform.and (CaptureFormula.app₃ (R := fun _ _ ↦ TestFilter) CaptureFormula.testFilter
    (.var B) (.var D) (.var U)) ?_
  unfold Equal Principal same fixed Large row atLetter
  uform [CaptureFormula.Term.value, Rule.standard]

theorem requests_formula (N : Device.{u}) (S B D r δ A s w q k Y Z U E Q c b : ℕ) :
    Uniform.{u} fun _ _ ρ ↦ Requests N (ρ S) (ρ B) (ρ D) (early (ρ B) (ρ r) (ρ δ)) (ρ A)
      (ρ s) (ρ w) (ρ q) (ρ k) (ρ Y) (ρ Z) (ρ U) (ρ E) (ρ Q) (ρ c) (ρ b) := by
  simp only [Requests, mem_early, and_imp]
  unfold Check.BasisAt Literal Supported Moving Wanted Tagged Fresh Represents Earlier variableAt
    same fixed Numeric Valid Device.bounded Device.faint Device.pass input Refines Large row
    atLetter
  uform [Rule.arrays, Program.left, Program.right, CaptureFormula.Term.value, N.first.use,
    N.second.use, N.third.use]

theorem action_formula (N : Device.{u}) :
    Uniform.{u} fun V _ ρ ↦ Action V N (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)
      (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) := by
  unfold Action Levels.mark
  uform [CaptureFormula.Term.value, trial_formula, requests_formula N]

theorem action_def (N : Device.{u}) (hs : Stored V S B) (hD : D ∈ V) (hA : A ∈ V)
    (hr : Ranked V B r) (hs' : s ∈ V) (hw : w ∈ V) (hq : q ∈ V) (hJ : J ∈ V) :
    Definable3 V (Action V N S B D A r s w q J) := by
  have h := Program.internal (V := V) (action_formula N)
  have h' := Rule.fill (Rule.fill (Rule.fill h hs.domain) hs.tests) hD
  have h'' := Rule.fill (Rule.fill (Rule.fill h' hA) hr.graph) hs'
  exact Rule.fill (Rule.fill (Rule.fill h'' hw) hq) hJ

omit [TransitiveModel V] in
/-- Recognition of genuine comparison tables as trial data. -/
theorem trial (hu : TestFilter B D U) (hc : C ⊆ realized S B U)
    (ht : TablesOn V S B S U E Q) (hs : Standard S B r (arraysOn S B S) E c) :
    Trial S B D r (arraysOn S B S) C U E Q c :=
  ⟨hu, fun _ hg ↦ (ZFSet.mem_sep.mp (hc hg)).2,
    fun _ hf _ hg _ hx _ hy ↦ ht.eq hf hg hx hy,
    fun _ hf _ hx _ hy ↦ ht.fix hf hx hy, hs⟩

theorem literal_iff (h : Agreement S A s δ E Q c E' Q' c') (hs : Ranked V A s)
    (hδ : δ ∈ aleph1In V) (hf : f ∈ early A s δ) (hz : Z ⊆ S) (ht : (unpack t).2 ∈ S)
    (he : same E f f (unpack t).2 (unpack t).2) (z : ZFSet.{u}) :
    Literal S A E Q s w c k Z v f t z ↔ Literal S A E' Q' s w c' k Z v f t z := by
  have hm : Moving S Q f (unpack t).2 ↔ Moving S Q' f (unpack t).2 := by
    unfold Moving
    exact not_congr (exists_congr fun _ ↦ and_congr_right fun hy ↦ h.fix _ hf _ ht _ hy)
  have hw : Wanted S A E Q s w c k Z f (unpack t).2 ↔
      Wanted S A E' Q' s w c' k Z f (unpack t).2 := by
    refine exists_congr fun _ ↦ and_congr_right fun hy ↦ ?_
    exact ⟨h.transfer hs hδ hf ht (hz hy) he,
      h.symm.transfer hs hδ hf ht (hz hy) ((h.eq _ hf _ hf _ ht _ ht).mp he)⟩
  rw [Literal, Literal, hm, hw]

/-- Transfer the requests from provisional tables to the given tables. -/
theorem Requests.transfer (a : Algebra S B) (hr : Ranked V B r)
    (hs : Ranked V (arraysOn S B S) s) (hs' : s = restrict r (arraysOn S B S))
    (hδ : δ ∈ aleph1In V) (hz : Z ∈ B)
    (hm : JointMonitor S B (early B r δ) N q) (ha : Agrees S (early B r δ) U U')
    (ht : Agreement S (arraysOn S B S) s δ E Q c E' Q' c')
    (he : ∀ f ∈ arraysOn S B S, ∀ x ∈ S, same E f f x x)
    (h : Requests N S B D (early B r δ) (arraysOn S B S) s w q k Y Z U' E' Q' c' b) :
    Requests N S B D (early B r δ) (arraysOn S B S) s w q k Y Z U E Q c b := by
  intro W hW hn hy v hv hb
  obtain ⟨h₁, h₂⟩ := h W hW hn hy v hv hb
  constructor
  · intro f hf hf' t ht'
    obtain ⟨x, hx, hh⟩ := h₁ f hf hf' t ht'
    have hfa : f ∈ early (arraysOn S B S) s δ := hs'.symm ▸ (array_early hr hf').mpr hf
    have hp := (a.projections ht').2
    exact ⟨x, hx, fun z hZ h ↦
      (literal_iff ht hs hδ hfa (a.sub hz) hp (he _ hf' _ hp) z).mpr (hh _ hZ h)⟩
  intro e he d hd n hn t ht
  obtain ⟨x, hx, hh⟩ := h₂ e he d hd n hn t ht
  exact ⟨x, hx, fun z hz h hv ↦ hh z hz h ((ha.valid a.toDomain hm he ht hd).mp hv)⟩

end TopologyByExample.Forcing.CaptureSmall.JointCheck
