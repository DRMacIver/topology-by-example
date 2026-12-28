/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Successor
public import TopologyByExample.Forcing.Capture.Signs.Germs.Limit

/-!
# Projection of variable names through a mixed iteration

Given internal one-step tables, the simultaneous relation realizes
coherent maps of germs on all intervals. Induct on the upper cut,
using the given last map at successors and the comparison of generated
charts at limits. The same result applies for any initial cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j k f δ Y E : ZFSet.{u}} {K : C.Iter f δ} (L : LabelPlan K o Y E)

/-- Every interval admits a realization of the same ground relation. -/
theorem exists_projection (I : C.Iter f i) (J : C.Iter f j) (ho : o ⊆ i)
    (h : i ⊆ j) (hj : j ⊆ δ) : Nonempty (L.Projection I J ho h hj) := by
  induction j using ZFSet.inductionOn generalizing i with
  | h j ih =>
    rcases I.ord.eq_or_mem_of_subset J.ord h with rfl | hi
    · exact ⟨L.refl I ho hj⟩
    have D : L.Below J hj := fun {_ k} I N ho h hk ↦
      Classical.choice (ih k hk I N ho h (fun _ e ↦ hj (J.ord.isTransitive _ hk e)))
    by_cases hs : ∃ m, j = insert m m
    · obtain ⟨m, rfl⟩ := hs
      exact ⟨L.successor J hj D (fun _ e ↦ below_last J hi (ho e)) I ho hi⟩
    have hl : ∀ k ∈ j, insert k k ∈ j := by
      intro k hk
      have hsub : insert k k ⊆ j := fun _ e ↦ (ZFSet.mem_insert_iff.mp e).elim
        (fun e ↦ e ▸ hk) (fun e ↦ J.ord.isTransitive _ hk e)
      exact ((ZFSet.isOrdinal_succ (J.ord.mem hk)).eq_or_mem_of_subset J.ord hsub).resolve_left
        fun e ↦ hs ⟨k, e.symm⟩
    exact ⟨L.limit J hj D hl I ho hi⟩

/-- The projection on an arbitrary interval. -/
def projection (I : C.Iter f i) (J : C.Iter f j) (ho : o ⊆ i)
    (h : i ⊆ j) (hj : j ⊆ δ) : L.Projection I J ho h hj :=
  Classical.choice (L.exists_projection I J ho h hj)

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
