/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.GoodOrder
public import TopologyByExample.Forcing.Capture.Steps.Wide.GuideLink
public import TopologyByExample.Forcing.Capture.Steps.Wide.Localizing
public import TopologyByExample.Forcing.Capture.Steps.Wide.PreserveSuccessor
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideChain
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideAnswers

/-!
# Preservation through a mixed row of guides

Each prefix generic can use a different order realizing the given
cover. The link presents its quotient densely in that order. Thus
the intrinsic estimates and preservation properties at the chosen
order imply the full successor step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureIteration CaptureIteration.Plan CaptureTraces

variable {M : CTM.{u}} {C : Plan M.carrier true} {j f X A : ZFSet.{u}}
  {I : C.Iter f (insert j j)} {W : I.prev.poset.Name}

/-- One comparison table suffices even if distinct prefix generics
realize its cover by different kinds of forcing. -/
theorem Preserved.guides (h : Preserved I.prev X) (p : Presentation I X)
    (B : GuideLink I W A) (ho : ∀ G, ∀ hg : IsGeneric I.prev.poset G,
      ∃ Q : ForcingPoset (M.extend _ hg).carrier, GoodOrder M.carrier Q X C.indices (W.eval hg)) :
    Preserved I X ∧ CaptureStep.LocalEstimate I X := by
  have H (G) (hg) := Classical.choose_spec (ho G hg)
  have hc := B.ccc h.ccc fun G hg ↦ ⟨_, (H G hg).cover, (H G hg).ccc⟩
  have hx := p.vertices
  refine ⟨h.successor p hc B.mixes
    (B.answers fun G hg ↦ ⟨_, (H G hg).cover, (H G hg).decisions⟩)
    (fun hs m hm ↦ B.projects hs hx hm fun G hg ↦
      ⟨_, (H G hg).cover, (H G hg).projects m hm⟩)
    (B.detects hc hx fun G hg ↦ ⟨_, (H G hg).cover, (H G hg).detection⟩) ?_,
    B.localEstimate hx fun G hg ↦ ⟨_, (H G hg).cover, (H G hg).estimates⟩⟩
  intro G hg
  have hq := H _ (I.prev_generic hg)
  exact Full.of_eq (B.extension hg hq.cover) (hq.full _ (B.generic hg hq.cover))

/-- The successor case of the localization induction for a mixed row. -/
theorem Localizing.guides (h : Localizing I.prev X) (p : Presentation I X)
    (B : GuideLink I W A) (ho : ∀ G, ∀ hg : IsGeneric I.prev.poset G,
      ∃ Q : ForcingPoset (M.extend _ hg).carrier, GoodOrder M.carrier Q X C.indices (W.eval hg)) :
    Preserved I X ∧ CaptureStep.LocalEstimate I X :=
  h.here.guides p B ho

end TopologyByExample.Forcing.CaptureWide
