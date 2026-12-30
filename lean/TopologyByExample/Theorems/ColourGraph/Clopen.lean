/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Reflect

/-!
# Clopen neighbourhoods for nowhere dense sets

Each eligible pair in the final topology is eligible at all
sufficiently late stages and will therefore receive its own cut.
In a Hausdorff space this makes all nowhere dense sets closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

/-- Each nowhere dense set has a clopen neighbourhood inside
any prescribed open neighbourhood. -/
def ClopenOnNowhereDense (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ E U : Set X, IsNowhereDense E → IsOpen U → E ⊆ U →
    ∃ C, IsClopen C ∧ E ⊆ C ∧ C ⊆ U

/-- A cofinally repeated schedule on a sufficiently long order handles
every pair eligible in the final topology. -/
theorem clopen_schedule [LinearOrder J] [WellFoundedLT J] [Nonempty J] [Infinite X]
    (a : I → X → Bool) (r : J → X → Bool) {s : J → Set X × Set X}
    (hb : ClopenRefinement.BoundedStages X J) (hr : ClopenRefinement.Repeats s) :
    @ClopenOnNowhereDense X ((build a r s).topology univ) := by
  intro E U he hu hs
  obtain ⟨l,hl⟩ := thin_earlier hb he
  obtain ⟨k,hk⟩ := open_earlier hb hu
  obtain ⟨j,hj,hq⟩ := hr E U (max l k)
  have h : Eligible ((build a r s).topology (Iio j)) (s j) := by
    rw [hq]
    exact ⟨hl j (le_trans (le_max_left _ _) hj),hk j (le_trans (le_max_right _ _) hj),hs⟩
  simpa only [hq] using serve a r s h

variable {Z : Type*} [TopologicalSpace Z]

/-- Every nowhere dense set is closed if points are closed and the
clopen neighbourhood condition holds. -/
theorem ClopenOnNowhereDense.closed [T1Space Z] (h : ClopenOnNowhereDense Z)
    {E : Set Z} (he : IsNowhereDense E) : IsClosed E := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hn
  obtain ⟨_,hc,hs,ht⟩ := h E {x}ᶜ he isClosed_singleton.isOpen_compl
    (fun y hy he ↦ hn ((show y = x from he) ▸ hy))
  exact ht (closure_minimal hs hc.isClosed hx) rfl

/-- Every countable union of clopen sets in a P-space is clopen. -/
theorem clopen_union [PSpace Z] {ι : Type*} [Countable ι] {C : ι → Set Z}
    (hc : ∀ i, IsClopen (C i)) : IsClopen (⋃ i, C i) := by
  refine ⟨isOpen_compl_iff.mp ?_,isOpen_iUnion fun i ↦ (hc i).isOpen⟩
  rw [compl_iUnion]
  exact PSpace.isOpen_iInter _ fun i ↦ (hc i).isClosed.isOpen_compl

end TopologyByExample.ColourGraph
