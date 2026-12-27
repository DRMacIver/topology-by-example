/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Interface.Task
public import TopologyByExample.Forcing.Capture.Steps.Transfer.GuideRealization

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
  {i y r X : ZFSet.{u}} {R : Task.{u}}

/-- The row serves every ordinary request carried by the slot when
used at the corresponding coordinate over a larger preparation. -/
def TaskStage (P : ForcingPoset M.carrier) (i y r : ZFSet.{u}) (R : Task.{u}) : Prop :=
  ∀ {N : CTM.{u}} {B : Plan N.carrier true} {g}, ∀ J : B.Iter g (insert i i),
    Comparison P J.prev.poset → apply g i = y → ∀ H, ∀ hh : IsGeneric J.poset H,
    ∀ Y, Y ⊆ requests M.carrier → val (B.project i H) r = Y →
      Visit M.carrier (N.extend _ hh).carrier i Y R

/-- An order realizing the named guide cover and solving the task in
each relevant prefix extension suffices. -/
theorem TaskStage.of_guides (hn : Name P r)
    (h : GuideTable P W X true) (hs : W.SmallRows (letters M.carrier true))
    (he : y = row M.carrier P.P P.le X true)
    (hr : ∀ G, ∀ hg : IsGeneric P G, ∀ Y ∈ (M.extend _ hg).carrier,
      Y ⊆ requests M.carrier → val G r = Y →
      ∃ Q : ForcingPoset (M.extend _ hg).carrier,
        GuideCover Q (letters M.carrier true) (W.eval hg) ∧ HasCCC (M.extend _ hg).carrier Q ∧
          R i Y (M.extend _ hg) Q) :
    TaskStage P i y r R := by
  intro N B g J c eq H hh Y hY ha
  have hv := c.ground (J.prev_generic hh)
  have hm := hn.value hv
  rw [ha] at hm
  obtain ⟨Q, hQ, hc, ht⟩ := hr _ hv Y hm hY ha
  obtain ⟨K, hk, hf⟩ := h.realizes hs he J c eq hh hQ hc
  exact ⟨_, subset_genericExtension _ hv.one_mem, hm, Q, ht, K, hk, hf.sub⟩

end TopologyByExample.Forcing.CaptureWide
