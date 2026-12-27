/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Frame
public import TopologyByExample.Forcing.Capture.Frame.Configurations.TupleTests
public import TopologyByExample.Forcing.Capture.Signs.Projections.Basis
public import TopologyByExample.Forcing.Capture.Signs.Names.JointTables
public import TopologyByExample.Forcing.Capture.Signs.Projections.VariableList
public import TopologyByExample.Forcing.Capture.Steps.Cone.Sections

/-!
# Old supports for generic arrays

A functional test can use only the vertices of its arguments and a
countable set of constants. Its value at a generic tuple has no vertices
from the tuple, since any one old vertex can be avoided on a condition.
This supplies a common basis of possible values for all generics.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Germ Filter
open Capture.Trace (Constants Stored binary_row)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X n S f t y W : ZFSet.{u}}
  {G : Set ZFSet.{u}} (C : PositiveCone V X n)

/-- Any fixed vertex is eventually absent from the support of a generic tuple. -/
theorem eventually_fresh (h : Base V X S) (hg : IsGeneric C.poset G) (hy : y ∈ X) :
    ∀ᶠ z in C.filter hg, y ∉ supp X z := by
  have hy' := trans h.mem_X hy
  have hd : ({y} : ZFSet.{u}) ∈ cntSubsetsIn V X := (mem_cntSubsetsIn h.mem_X).mpr
    ⟨singleton_mem hy', fun _ hh ↦ (ZFSet.mem_singleton.mp hh).symm ▸ hy,
      isCountableIn_singleton hy'⟩
  obtain ⟨a, ha, he⟩ := h.identity_chart C.arity
  filter_upwards [C.eventually_tuple hg, C.eventually_avoids h.reals hg hd] with z hz hv
  intro hu
  obtain ⟨i, hi, hi'⟩ := h.chart_support C.arity ha hz
    (show y ∈ supp X (apply a z) from (he z hz).symm ▸ hu)
  exact hv _ hi (ZFSet.mem_singleton.mpr hi')

/-- The parameters and a countable ground set support every possible reading. -/
theorem array_constants (h : Base V X S) (hs : Sections V X)
    (hf : f ∈ arraysOn S (tests V X S) S) :
    ∃ D, Constants V X (tests V X S) D ∧ ∀ t ∈ S, ∀ i, ∀ y ∈ S,
      ∀ G, ∀ hg : IsGeneric C.poset G, (∀ᶠ z in C.filter hg, atLetter f (joinArg t i) z = y) →
        Supported (h.frame hs) D t y := by
  let F := h.frame hs
  obtain ⟨D, hd, -, ha⟩ := supported F F.no_constants (binary_row F.alg (ZFSet.mem_sep.mp hf).1)
    (fun _ _ _ _ _ _ p q ↦ (isFunction_of_isFunc (ZFSet.mem_sep.mp hf).2).2 _ _ _ p q)
  refine ⟨D, hd, fun t ht i y hy G hg hr a hu ↦ ?_⟩
  obtain ⟨z, ⟨hz, hz'⟩, he⟩ := (((C.eventually_tuple hg).and
    (C.eventually_fresh h hg (h.atom hy hu))).and hr).exists
  have hzS := h.tuples_sub C.arity hz
  have hi := arg_mem F.alg ht i
  have hh := ha _ (F.alg.pair hi hzS) _ hy ((row_atLetter hf hi hzS).mpr he) a hu
  rw [F.pair hi hzS, joinArg, F.pair ht (F.alg.nat (zfNat_mem_omega i)),
    F.supp_nat, Set.union_empty] at hh
  exact hh.imp_right fun ha ↦ ha.resolve_right hz'

/-- The basis can be chosen in the ground, simultaneously for all generic points. -/
theorem generic_basis (h : Base V X S) (hs : Sections V X)
    (ha : Stored V S (tests V X S)) (hw : W ∈ tests V X S) (hω : ZFSet.omega ⊆ W)
    (hf : f ∈ arraysOn S (tests V X S) S) :
    ∃ v, Full S (tests V X S) v ∧ Basis S (tests V X S) W v ∧ ∀ t ∈ S,
      ∀ i, ∀ y ∈ W, ∀ G, ∀ hg : IsGeneric C.poset G,
        (∀ᶠ z in C.filter hg, atLetter f (joinArg t i) z = y) →
          y ∈ Set.range (seq v t) := by
  obtain ⟨D, hd, hu⟩ := C.array_constants h hs hf
  obtain ⟨v, hv, he⟩ := basis (h.frame hs) ha hw hω hd
  refine ⟨v, ⟨⟨hv.toArray, hv.inj, fun _ ht ↦ hv.seq_mem ht⟩, ?_⟩, hv,
    fun t ht i y hy G hg hr ↦ he t ht y hy (hu _ ht i _ (h.test_sub hw hy) G hg hr)⟩
  intro t ht i
  exact he _ ht _ (hω (zfNat_mem_omega i)) (by
    simp [Supported, (h.frame hs).supp_nat])

end TopologyByExample.Forcing.PositiveCone
