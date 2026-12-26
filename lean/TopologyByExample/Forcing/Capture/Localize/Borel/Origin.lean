/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Borel.Limit
public import TopologyByExample.Forcing.Capture.Localize.Transport.Prepared
public import TopologyByExample.Forcing.Capture.Iteration.Succ.Successor

/-!
# Transferring trace properties from the initial cut

The hypotheses at the empty cut are independent of the names placed
in the iteration. Once all projections back to this cut are Borel,
the trace chain condition and the section property hold at the upper
cut, with or without its suffix pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

open CaptureStart

/-- Trace properties in the extension of the iteration alone. -/
structure Traces (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) : Prop where
  /-- No uncountable disjoint family of positive Borel tests. -/
  ccc : TraceCCC V X
  /-- Countable witnesses for projections. -/
  sections : CaptureTraces.Sections V X

/-- Initial data for running the recursion. -/
structure Origin (C : Plan M.carrier) (X : ZFSet.{u}) : Prop where
  /-- Initial set of vertices. -/
  setup : Setup M.carrier X
  /-- Patterns have the countable chain condition. -/
  ccc : HasCCC M.carrier (C.sys.poset C.sys.coords)
  /-- Initial patterns add no countable subsets. -/
  fixed : ∀ f, ∀ I : C.Iter f ∅, ∀ G, ∀ hg : IsGeneric I.augmented G,
    FixedCounts M.carrier (M.extend _ hg).carrier
  /-- Initial patterns preserve the trace properties. -/
  initial : ∀ f, ∀ I : C.Iter f ∅, ∀ G, ∀ hg : IsGeneric I.augmented G,
    Traces (M.extend _ hg).carrier X
  /-- Slaloms for all initial parameters. -/
  localizes : ∀ f, ∀ I : C.Iter f ∅, ∀ G, ∀ hg : IsGeneric I.augmented G,
    Localizes M.carrier (M.extend _ hg).carrier X

/-- The generic preparation supplies the initial data. -/
theorem origin {hD : D ∈ M.carrier} (hg : IsGeneric (prep hD) G) (ho : D.IsOrdinal)
    (s : Setup M.carrier X) : Origin (plan hg ho) X where
  setup := s.prepared hg
  ccc := poset_ccc hg (generic_system hg).coords
  fixed := fun _ I _ h ↦ zero_fixed hg ho I h
  initial := fun _ I _ h ↦ ⟨(s.zero hg ho I h).ccc, (s.zero hg ho I h).sections⟩
  localizes := fun _ I _ h ↦ s.zero_localizes hg ho I h

/-- Projection to every smaller cut and on every finite power. -/
def Below (K : C.Iter f δ) (X : ZFSet.{u}) : Prop :=
  ∀ i, ∀ I : C.Iter f i, i ⊆ δ → ∀ m ∈ ZFSet.omega.{u}, Projects I K X m

/-- All trace properties at the augmented order. -/
theorem Origin.augmented (o : Origin C X) (b : Below K X) (hg : IsGeneric K.augmented G) :
    Traces (M.extend _ hg).carrier X := by
  have I := K.initial (empty_mem _) ZFSet.isOrdinal_empty (ZFSet.empty_subset _)
  have hp := CaptureTransport.projection I K o.setup.mem o.ccc (o.fixed f I)
    (b _ I (ZFSet.empty_subset _))
  exact ⟨hp.traceCCC (fun _ h ↦ (o.initial _ I _ h).ccc) hg,
    hp.sections (fun _ h ↦ (o.initial _ I _ h).sections) hg⟩

/-- All trace properties after removing the unused patterns. -/
theorem Origin.prefix (o : Origin C X) (b : Below K X) (hg : IsGeneric K.poset G) :
    Traces (M.extend _ hg).carrier X :=
  ⟨CaptureTransport.prefix_ccc K o.setup.mem o.ccc (fun _ h ↦ (o.augmented b h).ccc) hg,
    CaptureTransport.prefix_sections K o.setup.mem o.ccc
      (fun _ h ↦ (o.augmented b h).sections) hg⟩

end TopologyByExample.Forcing.CaptureBorel
