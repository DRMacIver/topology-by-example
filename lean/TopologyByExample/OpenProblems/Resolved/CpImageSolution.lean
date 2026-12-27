/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.OpenProblems.Resolved.CpImageCover
import TopologyByExample.OpenProblems.Resolved.CpImageGeometry

/-!
# Detecting Lindelöfness by realcompact images of Cₚ(X)

For infinite X the hyperplane of functions vanishing at a chosen point
detects failure of Lindelöfness. Encode a bad cover of this hyperplane
in a dense image missing zero but matching zero on every countable
projection. The countable interpolation lemma then excludes realcompactness.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CpImage

/-- Tkachuk, volume 1, Problem 4.4.5. An affirmative answer in ZFC. -/
public theorem op3200 :
    TkachukCpOpenProblems.CpEveryContinuousImageRealcompactImpliesLindelof := by
  intro X _ hX hall
  cases finite_or_infinite X with
  | inl h =>
    have : Countable X := inferInstance
    have : SecondCountableTopology (CpSpace X) :=
      IsInducing.secondCountableTopology (f := fun f : CpSpace X ↦ f.val) ⟨rfl⟩
    infer_instance
  | inr h =>
    by_contra hn
    obtain ⟨e⟩ := coordinates X
    obtain ⟨w, hw, miss⟩ := cover (e none) hn
    exact obstruction e w hw miss hall

end TopologyByExample.OpenProblems.Resolved.CpImage
