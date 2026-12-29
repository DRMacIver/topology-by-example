/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Algebra
import TopologyByExample.Forcing.LabelCovers.Build.Both
import TopologyByExample.Forcing.LabelCovers.Build.FiniteCover

/-!
# A ground algebra of labels under CH

Use the densities on levels of the binary tree to measure errors, with the
countable algebra of stable sets giving the approximations. List rapidly small
sequences under CH and make each late distinguished set miss the tail of each
earlier sequence modulo density zero. Represent the resulting algebra on
ultrafilters avoiding the null ideal.

The same avoidance property gives both kinds of agreement for finite tuples
and the finite coverage property for lists subordinate to the distinguished
sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

open Build

/-- Under CH there is an algebra with all the required agreement, coverage and
finite exclusion properties at once. -/
theorem exists_good_algebra {V : Set ZFSet.{u}} [TransitiveModel V] (hCH : CHIn V) :
    ∃ X B H, Good V B H ∧ Algebra V X B H := by
  obtain ⟨H, h, ha⟩ := exists_marks hCH
  exact ⟨_, _, H, ⟨labels_mem, h.mem, fun _ hn ↦ h.dense hn,
    fun _ hJ hs hu _ hm hf ↦ h.cover hJ hs hu hm hf⟩, ha⟩

end TopologyByExample.Forcing.LabelCovers
