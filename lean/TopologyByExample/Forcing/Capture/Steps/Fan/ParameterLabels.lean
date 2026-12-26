/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.TotalLabels
public import TopologyByExample.Forcing.Capture.Frame.Configurations.PartialGraph
public import TopologyByExample.Forcing.Capture.Frame.Events.ConfigurationEvents
public import TopologyByExample.Forcing.Capture.Frame.Rank.Frame

/-!
# Labels depending on a configuration

A family of names is described by a single table of open graphs. Each
column of the label calculation is internal. Measurability is initially
known only on the part where the stem decides a value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel


open CaptureIteration CaptureEvents Capture.Trace CaptureSmall CaptureSmall.Germ Filter

open CaptureRank CaptureFrame CaptureTraces CaptureVertices

variable {M : CTM.{u}} {F : System M.carrier} {S X T : ZFSet.{u}}
  {A C E H s t y z f x α m b : ZFSet.{u}}
  {p : Labelling F S X (tests M.carrier X S) T}
  {v : ZFSet.{u} → F.poset.ElementName T} {l : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

/-- A simultaneous labelling at every stem and every parameter. -/
structure Parameters (p : Labelling F S X (tests M.carrier X S) T)
    (A : ZFSet.{u}) (v : ZFSet.{u} → F.poset.ElementName T)
    (l : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) : Prop where
  /-- The space on which the names are indexed. -/
  base : Base M.carrier X S
  /-- Sections are available for the parameter space. -/
  sections : Sections M.carrier X
  /-- The chain condition for traces. -/
  ccc : TraceCCC M.carrier X
  /-- The graph of each parameter is recorded in one table. -/
  mem : A ∈ M.carrier
  graphs : ∀ t ∈ S, (v t).Realizes (apply A t)
  /-- Each generic interpretation is Borel. -/
  borel : BorelGraph X S v
  /-- The labels are computed from those graphs. -/
  labels : ∀ s ∈ finSeqs ZFSet.omega, ∀ t ∈ S, p.Computes (apply A t) s (l s t)

theorem Labelling.parameters (p : Labelling F S X (tests M.carrier X S) T)
    (h : Base M.carrier X S) (hs : Sections M.carrier X) (hc : TraceCCC M.carrier X)
    (ha : A ∈ M.carrier) (hg : ∀ t ∈ S, (v t).Realizes (apply A t)) (hb : BorelGraph X S v) :
    ∃ l, Parameters p A v l := by
  have ht s t : ∃ y, s ∈ finSeqs ZFSet.omega → t ∈ S → p.Computes (apply A t) s y := by
    by_cases e : s ∈ finSeqs ZFSet.omega ∧ t ∈ S
    · obtain ⟨y, -, hh⟩ := p.total (hg _ e.2) e.1
      exact ⟨y, fun _ _ ↦ hh⟩
    exact ⟨∅, fun u v ↦ (e ⟨u, v⟩).elim⟩
  choose l hl using ht
  exact ⟨l, h, hs, hc, ha, hg, hb, fun s hs t ht ↦ hl s t hs ht⟩

namespace Parameters

variable (r : Parameters p A v l)

include r

theorem value (hs : s ∈ finSeqs ZFSet.omega) (ht : t ∈ S) : l s t ∈ S :=
  (p.parts (r.graphs _ ht).code.mem (r.labels _ hs _ ht)).2

theorem computes (hs : s ∈ finSeqs ZFSet.omega) (ht : t ∈ S) :
    p.Computes (apply A t) s y ↔ l s t = y :=
  ⟨fun h ↦ p.unique (r.graphs _ ht) (r.labels _ hs _ ht) h, fun h ↦ h ▸ r.labels _ hs _ ht⟩

theorem formula : Definable3 M.carrier fun s t y ↦ p.Computes (apply A t) s y := by
  unfold Labelling.Computes
  zfparams [F.poset.P_mem, p.numbers.mem, p.guides, r.base.mem_S,
    tests_mem r.base.mem_X r.base.mem_S, p.alphabet, p.vertices, p.vertex, p.certs, r.mem]
    using [LabelRule.labelled]

theorem internal (hs : s ∈ finSeqs ZFSet.omega) :
    ∃ g ∈ M.carrier, ∀ t ∈ S, ∀ z ∈ S, row g t z ↔ l s t = z := by
  have hv := trans (finSeqs_mem_of_mem (omega_mem (M := M.carrier))) hs
  have hd : Definable2 M.carrier fun t z ↦ p.Computes (apply A t) s z := by zfdef [r.formula]
  refine ⟨_, pairSep_mem hd r.base.mem_S r.base.mem_S, fun t ht z hz ↦ ?_⟩
  exact Filling.pair_mem_pairSep.trans
    ((and_iff_right ht).trans ((and_iff_right hz).trans (r.computes hs ht)))

end Parameters

end TopologyByExample.Forcing.CaptureFan
