/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Built
public import TopologyByExample.Forcing.Capture.Frame.Traces.Compression

/-!
# Testing a new comparison table over a completed prefix

Appending the comparison row leaves the prefix forcing unchanged. Thus
one may check the local law using names over the original prefix, before
adding the row to the book.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.Iter

open TransitiveModel CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {wide : Bool}
  {C : Plan V wide} {f i T y X : ZFSet.{u}}

/-- Put the next row into the book without yet adding a coordinate to the iteration. -/
theorem appended (I : C.Iter f i) (hf : ZFSet.IsFunc i T f) (hy : y ∈ V) (hyt : y ∈ T) :
    C.Iter (CaptureTraces.append i f y) i := by
  have ha := append_func hf hyt
  refine ⟨I.mem, I.ord, I.sub, insert_mem (pair_mem I.mem hy) I.book, isFunction_of_isFunc ha,
    ?_, fun j hj ↦ ?_⟩
  · rw [dom_eq_of_isFunc ha]
    exact old_index i
  exact (I.laws _ hj).congr (old_append hf hyt hj).symm fun _ hk ↦
    (old_append hf hyt (I.ord.isTransitive _ hj hk)).symm

/-- Appending a row does not change the earlier poset. -/
theorem poset_appended (I : C.Iter f i) (hf : ZFSet.IsFunc i T f) (hy : y ∈ V) (hyt : y ∈ T) :
    (I.appended hf hy hyt).poset = I.poset := by
  have h := C.rel_congr fun _ hj ↦ old_append hf hyt hj
  unfold poset
  congr 1

/-- Test the new row on the prefix order, without any assumptions on later rows. -/
theorem law_appended_of_table {C : Plan M.carrier wide} (I : C.Iter f i)
    (hf : ZFSet.IsFunc i T f) (hy : y ∈ M.carrier) (hyt : y ∈ T)
    (he : y = row M.carrier I.poset.P I.poset.le X wide)
    (hnames : ∀ ⦃e⦄, e ∈ entries M.carrier wide → Name I.poset (apply X e))
    (hmeet : ∀ ⦃n ξ η⦄, n ∈ C.indices → ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      ∃ ζ ∈ aleph1In M.carrier, ∀ G, IsGeneric I.poset G →
        val G (apply X (ZFSet.pair n ζ)) =
          val G (apply X (ZFSet.pair n ξ)) ∩ val G (apply X (ZFSet.pair n η))) :
    C.Law (CaptureTraces.append i f y) i := by
  refine (I.appended hf hy hyt).law_of_table (X := X) ?_ ?_ ?_ <;>
    rw [I.poset_appended hf hy hyt]
  · exact (last_append hf hyt).trans he
  · exact hnames
  exact hmeet

end TopologyByExample.Forcing.CaptureIteration.Plan.Iter
