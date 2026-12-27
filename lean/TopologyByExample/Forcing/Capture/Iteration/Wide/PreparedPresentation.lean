/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Wide.PreparedCuts
public import TopologyByExample.Forcing.Capture.Iteration.Wide.EarlierRows

/-!
# Preservation from locally chosen comparison rows

The ground recursion supplies the earlier presentations. To establish
the inductive properties along the constructed iteration it remains
only to check the successor steps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns.PreparedSequence

open TransitiveModel CaptureTraces CaptureIteration CaptureWide

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {D T Z f X : ZFSet.{u}}
  {α : Requirement.{u}} {hd : D ∈ M.carrier} {ho : D.IsOrdinal}
  {hg : IsGeneric (prep hd true) G}

/-- Every cut has all of its comparison rows in its own preparation. -/
theorem earlierRows (h : PreparedSequence hg ho α T Z f) : EarlierRows hg f D := by
  intro i hi hs hi' _
  rcases hi'.eq_or_mem_of_subset ho hs with rfl | hj
  · change restrict f i ∈ genericExtension M.carrier (prep hi true).P (prep_project hi G true)
    rw [prep_project_self hg]
    have hin : i ∈ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem hi
    change restrict f i ∈ (M.extend _ hg).carrier
    exact restrict_mem h.mem hin
  exact (h.earlier i hj).1

end TopologyByExample.Forcing.CapturePatterns.PreparedSequence
