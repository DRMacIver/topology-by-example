/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Localize.Words.Segments
public import TopologyByExample.Forcing.Capture.Iteration.Global.Global
public import TopologyByExample.Forcing.Capture.Iteration.Step.Successor

/-!
# Localization throughout the iteration

At a successor use the global statement at the preceding cut to
lift the one-step bound, then compose. At a limit only the exact
statements on earlier segments are needed. This proves the two
statements together by induction without a cofinality restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWords

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureStart
open CaptureLists (Names)
open Capture.Trace (Alphabet Budget)
open CaptureVertices (def_app app_mem graph countable_range)
open PartitionForcing

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L H z v x U S : ZFSet.{u}}
  {G K : Set ZFSet.{u}} {J : C.Iter f j} {I : C.Iter f i}
  {N : Set ZFSet.{u}} [TransitiveModel N] {c h : ℕ → ℕ}

/-- Scheduled fan iterations meet the interval hypotheses starting at zero. -/
theorem LocalizationHypotheses.of_built (a : CaptureBorel.Criterion M X S R Z)
    (o : CaptureBorel.Origin C X) (B : C.Built R Z d f j) :
    LocalizationHypotheses B.iter ∅ X := by
  refine ⟨B.mixing, o.ccc, fun _ K _ hk ↦ (B.initial K.mem K.ord hk).one_answers o.ccc, ?_⟩
  intro k K hk i I _ hi
  exact projectsBorel_of_augmented o.setup.mem (a.below o (B.initial K.mem K.ord hk) _ I hi)

/-- Global localization follows by applying the exact result at
the empty cut and varying the pattern. -/
theorem Segments.global (B : C.Built R Z d f j)
    (a : CaptureBorel.Criterion M X S R Z) (o : CaptureBorel.Origin C X)
    (h : Segments B.iter X) : Global B.iter X := by
  have I := B.iter.initial (empty_mem _) ZFSet.isOrdinal_empty (ZFSet.empty_subset _)
  exact global_of_strong o I
    (projection (.of_built a o B) I (ZFSet.empty_subset _) (ZFSet.empty_subset _) o.setup.mem)
    (h _ I (ZFSet.empty_subset _))

/-- Exact simultaneous localization on every interval. -/
theorem segments (a : CaptureBorel.Criterion M X S R Z) (o : CaptureBorel.Origin C X)
    (B : C.Built R Z d f j) : Segments B.iter X := by
  refine SegmentsFrom.zero (segments_of_local (.of_built a o B) o.setup.mem ?_ ?_)
  · exact fun _ K _ hk ↦ CaptureStep.successor a o (B.initial K.mem K.ord hk)
  intro k K _ hk ih
  exact (ih.zero.global (B.stage _ hk) a o).prefixLocalizes (K.ccc o.ccc) o.setup.mem

/-- One list for each Borel family of names at every cut. -/
theorem global (a : CaptureBorel.Criterion M X S R Z) (o : CaptureBorel.Origin C X)
    (B : C.Built R Z d f j) : Global B.iter X :=
  (segments a o B).global B a o

/-- All bounded functions in a prefix extension are localized with
the original width and bound classes. -/
theorem localizesIn (a : CaptureBorel.Criterion M X S R Z) (o : CaptureBorel.Origin C X)
    (B : C.Built R Z d f j) (hg : IsGeneric B.iter.poset G) :
    CreatureQSet.LocalizesIn (CreatureQSet.widths M.carrier) (CreatureQSet.Bound M.carrier)
      M.carrier (M.extend _ hg).carrier :=
  (global a o B).localizesIn (B.iter.ccc o.ccc) o.setup.mem hg

/-- The same localization holds simultaneously on all finite powers. -/
theorem localizes (a : CaptureBorel.Criterion M X S R Z) (o : CaptureBorel.Origin C X)
    (B : C.Built R Z d f j) (hg : IsGeneric B.iter.poset G) :
    Localizes M.carrier (M.extend _ hg).carrier X :=
  (global a o B).localizes (B.iter.ccc o.ccc) o.setup.mem hg

end TopologyByExample.Forcing.CaptureWords
