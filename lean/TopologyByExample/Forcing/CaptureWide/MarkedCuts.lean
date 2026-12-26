/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmall.MarkerSchedule
public import TopologyByExample.Forcing.CaptureWide.SignedCuts

/-!
# Splitting from transfer on the model pools

Choose a numbering for the target cut. The stationary condition for
this numbering is imposed on the height of the good model. The
correct tag and pool are then available at every stage of its trace.
The terminal pool contains all the base variables.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureFrame CaptureSmall
open CaptureSmall.Check Capture.Trace Elementary GuidedIter

variable {M : CTM.{u}} {j B Z X S U r f A T w H : ZFSet.{u}} {α : Requirement.{u}}
  {G L : Set ZFSet.{u}}

/-- For each nonempty prefix transfer the grade inequality with a
single numbering in the original model. The markers use that numbering
on the entire model trace. -/
theorem LocalizedSequence.splitsAt_markers (hj : j ∈ aleph2In M.carrier)
    {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) α B Z X f)
    (hl : IsGeneric s.iter.poset L) (hCH : CHIn M.carrier)
    (b : Base M.carrier X S) (rows : Origin.Rows M.carrier S (tests M.carrier X S) r U)
    (hH : MarkerSchedule M.carrier S w U H)
    (ha : A ∈ (M.extend _ hg).carrier) (ht : T ∈ ((M.extend _ hg).extend _ hl).carrier)
    (transfer : ∀ e ∈ M.carrier, IsInjection j (aleph1In M.carrier) e →
      ∀ θ, ∀ a : GoodModel M (trans aleph2In_mem hj) hg θ,
      e ∈ a.K₀ → ForcingModel s.iter.poset θ a.K → A ∈ a.K → r ∈ a.K →
      T ∈ genericSubmodel s.iter.poset a.K L →
      Markers S w U H e (a.K₀ ∩ j) a.height →
      Graded S (tests M.carrier X S) (a.K ∩ tests M.carrier X S) S (apply U a.height) →
      let C := tests ((M.extend _ hg).extend _ hl).carrier X S
      Graded S C (genericSubmodel s.iter.poset a.K L ∩ C)
        (stagePool S w e j) (apply U a.height)) :
    SplitsAt ((M.extend _ hg).extend _ hl).carrier U := by
  obtain ⟨e, he, hi⟩ := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hj
  obtain ⟨x, hx, σ, hσ, hst, hc⟩ := hH.targets _ hj _ he hi
  have hxe := subset_genericExtension _ hg.one_mem (pair_mem hx he)
  refine s.splitsAt hj hl hCH b rows hσ hst (pair_mem hxe ha) ht ?_
  intro θ a hδ hm hpack hr ht' hg'
  obtain ⟨hxe, ha'⟩ := a.hK.unpair hpack
  obtain ⟨hx', he'⟩ := a.hK₀.unpair ((a.inter_ground _).mp ⟨hxe, pair_mem hx he⟩)
  have hm' := hc θ _ a.hK₀.toElemModel hx' he' hδ
  exact ⟨_, FreshPool.naturals (fun _ h ↦ b.domain.nat h),
    transfer _ he hi θ a he' hm ha' hr ht' hm' hg'⟩

end TopologyByExample.Forcing.CaptureWide
