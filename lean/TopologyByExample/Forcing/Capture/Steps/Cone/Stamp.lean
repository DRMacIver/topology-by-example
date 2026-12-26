/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointStamp

/-!
# Reading a signed guide on a positive cone

Recover the station with the recorded rankings, comparisons and
transversals. On a club of stages its sign and evaluation laws hold
for all earlier tests on each permitted pool. The same station can
be used with each tag, by changing just the tag field.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PositiveCone

open Filter TransitiveModel CaptureTraces CaptureFrame CaptureSmall CaptureSmall.Program
open CaptureSmall.Germ CaptureSmall.JointCheck

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X m U w q J T : ZFSet.{u}}
  {C : PositiveCone V X m} {N : Device.{u}}

/-- The station and its club of successful stages, specified by the given tuple. -/
structure SignedStation (g : C.Guide U) (N : Device.{u}) (S w q J T : ZFSet.{u}) where
  /-- Common data for all tags. -/
  station : JointStation V S X (tests V X S) U ∅
  /-- Ordinary filter of points on the cone. -/
  points : station.letters.filter = g.points
  /-- The labelling of vertices is the prescribed one. -/
  vertices : station.w = w
  /-- The guide acts on the test algebra restricted to the cone. -/
  filter : Capture.Trace.TestFilter (tests V X S) C.base U
  /-- Ranking of tests. -/
  r : ZFSet.{u}
  /-- Club of indices. -/
  b : ZFSet.{u}
  /-- The data are the entries of the certificate. -/
  stamp : T = Rule.stamp (arraysOn S (tests V X S) S) r station.s station.E station.Q station.c b
  /-- The test ranks are internal and injective. -/
  ranked : Ranked V (tests V X S) r
  /-- The array ranks are determined by the test ranks. -/
  ranks : station.s = restrict r (arraysOn S (tests V X S) S)
  /-- The club belongs to the model. -/
  mem : b ∈ V
  /-- The set of indices is closed and unbounded. -/
  club : IsClubIn V b
  /-- Every index on the club has the requisite answers. -/
  rows : ∀ δ ∈ b, AtRow V N S (tests V X S) C.base (arraysOn S (tests V X S) S)
    r station.s station.w q J U station.E station.Q station.c δ

/-- The recorded tables give the actual station on the guide. -/
theorem Guide.signedStation (g : C.Guide U) (h : Base V X S) (hs : Sections V X)
    (hc : CHIn V) (hw : w ∈ V) (hi : IsInjection (aleph1In V) X w)
    (ht : Stamped V N S (tests V X S) C.base (aleph1In V) w q J U T) :
    Nonempty (SignedStation g N S w q J T) := by
  obtain ⟨A, _, r, hr, s, _, E, hE, Q, hQ, c, hc', b, hb, ht, rfl, hi', rfl,
    he, hf, heq, hfx, hst, hclub, hh⟩ := ht
  have ha := h.stored hc
  have hr' : Ranked V (tests V X S) r := ⟨ha.tests, hr, hi'⟩
  have hu : TablesOn V S (tests V X S) S U E Q :=
    ⟨hE, hQ, he, hf, fun _ _ _ _ hf hg hx hy ↦ heq _ hf _ hg _ hx _ hy,
      fun _ _ _ hf hx hy ↦ hfx _ hf _ hx _ hy⟩
  have hl := hst.catalogue (hu.classes (g.letters h) ha ha.domain) (hr'.jointArrays ha) hw hi hc'
  exact ⟨⟨h.frame hs, ha, g.letters h, g.decisions h hs, h.domain.empty, E, Q, _, w, c,
    hu, hl⟩, rfl, rfl, g.testFilter h hs, r, b, ht, hr', rfl, hb, hclub, hh⟩

/-- The station gives both row laws simultaneously on every permitted earlier pool. -/
theorem SignedStation.good {g : C.Guide U} (a : SignedStation g N S w q J T)
    (hn : N.Correct q) (hj : J ∈ V) :
    ∀ᶠ δ in clubs V, ∀ k, ∀ hk : k ∈ S, ∀ Z ∈ tests V X S, ∀ Y,
      apply J δ = Levels.mark k Y Z → ZFSet.omega ⊆ Y →
      Diagram.Approved S (tests V X S) (early (tests V X S) a.r δ) Y Z →
      ∀ W ∈ early (tests V X S) a.r δ, ZFSet.omega ⊆ W → W ⊆ Y →
        (a.station.retag hk).Good (early (tests V X S) a.r δ) W Z := by
  have hh : ∀ᶠ δ in clubs V, δ ∈ a.b := ⟨_, a.mem, a.club, fun _ h ↦ h⟩
  filter_upwards [hh, joint_ops a.station.frame a.station.stored a.ranked] with
    δ hδ ho k hk Z hZ Y he hy hg W hw hω hu
  have hY := Levels.row_pool hj (a.club.1 hδ) he
  exact (a.station.retag hk).good hn a.filter ho
    (a.rows δ hδ k hk Z hZ Y hY he hy ((Rule.grading_iff hn).mpr hg)) hZ hw hω hu

end TopologyByExample.Forcing.PositiveCone
