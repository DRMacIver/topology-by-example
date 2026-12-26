/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.FanVisit
public import TopologyByExample.Forcing.Capture.Steps.Wide.GuideRealization

/-!
# Ordinary requests realized by a table of guides

A task is solved in an earlier prefix extension. To ensure that it
has a witness in each successor extension, it suffices to exhibit
a suitable fan presenting the named guide cover there in the earlier
prefix. No choice of fan uniform in the prefix generic is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan CaptureFormula

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {W : P.Name}
  {i y r X Z : ZFSet.{u}} {R : FanTask.{u}} {L : Auxiliary.{u}}

/-- The row serves every ordinary request carried by the slot when
used at the corresponding coordinate over a larger preparation. -/
def FanStage (P : ForcingPoset M.carrier) (i y r : ZFSet.{u}) (R : FanTask.{u}) : Prop :=
  ∀ {N : CTM.{u}} {B : Plan N.carrier true} {g}, ∀ J : B.Iter g (insert i i),
    Comparison P J.prev.poset → apply g i = y → ∀ H, ∀ hh : IsGeneric J.poset H,
    ∀ Y, Y ⊆ requests M.carrier → val (B.project i H) r = Y →
      FanVisit M.carrier (N.extend _ hh).carrier i Y R

/-- A fan realizing the named guide cover and solving the task in
each relevant prefix extension suffices. -/
theorem FanStage.of_guides (hn : Name P r)
    (h : GuideTable P W X true) (hs : W.SmallRows (letters M.carrier true))
    (he : y = row M.carrier P.P P.le X true)
    (hr : ∀ G, ∀ hg : IsGeneric P G, ∀ Y ∈ (M.extend _ hg).carrier,
      Y ⊆ requests M.carrier → val G r = Y →
      ∃ F : CaptureFan.System (M.extend _ hg).carrier,
        GuideCover F.poset (letters M.carrier true) (W.eval hg) ∧ R i Y (M.extend _ hg) F) :
    FanStage P i y r R := by
  intro N B g J c eq H hh Y hY ha
  have hv := c.ground (J.prev_generic hh)
  have hm := hn.value hv
  rw [ha] at hm
  obtain ⟨F, hF, ht⟩ := hr _ hv Y hm hY ha
  have hc := isSigmaCentredIn_implies_hasCCC _ F.isSigmaCentred
  obtain ⟨K, hk, hf⟩ := h.realizes hs he J c eq hh hF hc
  exact ⟨_, subset_genericExtension _ hv.one_mem, hm, F, ht, K, hk, hf.sub⟩

/-- The specialization to one ultrafilter solving the joint stage formula. -/
theorem FanStage.constant_of_guides (hn : Name P r)
    (h : GuideTable P W X true) (hs : W.SmallRows (letters M.carrier true))
    (he : y = row M.carrier P.P P.le X true)
    (hr : ∀ G, ∀ hg : IsGeneric P G, ∀ Y ∈ (M.extend _ hg).carrier,
      Y ⊆ requests M.carrier → val G r = Y →
      ∃ U, ∃ hu : U ∈ (M.extend _ hg).carrier, ∃ hh : Narrow.IsUltra (M.extend _ hg).carrier U,
        GuideCover (CaptureFan.poset hu hh) (letters M.carrier true) (W.eval hg) ∧
        Stage L (M.extend _ hg).carrier U Z i Y) :
    FanStage P i y r (ConstantStage L Z) := by
  refine of_guides hn h hs he fun G hg Y hy hY ha ↦ ?_
  obtain ⟨U, hu, hh, hF, ht⟩ := hr G hg Y hy hY ha
  exact ⟨CaptureFan.const hu hh, hF, U, hu, hh, rfl, ht⟩

end TopologyByExample.Forcing.CaptureWide
