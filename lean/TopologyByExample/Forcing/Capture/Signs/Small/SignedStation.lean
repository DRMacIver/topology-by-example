/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Station
public import TopologyByExample.Forcing.Capture.Signs.Small.RuleStamp
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Initial
public import TopologyByExample.Forcing.Capture.Frame.Base.PredictionStep
import TopologyByExample.Forcing.Capture.Frame.Traces.Compression

/-!
# Reading the stations of a signed guide

A single certificate gives the same rankings, comparison tables and
club at all levels. Restricting those comparisons to the current level
recovers the data for transfer of a sign series. The construction works
also for the one-level family of a fan.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Rule

open TransitiveModel Capture.Trace CaptureGuides Germ Program Levels

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S B X Ω π w q J R α k δ W Y Z : ZFSet.{u}} {N : Device.{u}}

/-- The common data of the stations, as read from the signed family. -/
structure Stations (V : Set ZFSet.{u}) [TransitiveModel V] (N : Device.{u})
    (S X B Ω π w q J R : ZFSet.{u}) where
  /-- Numbering of tests. -/
  r : ZFSet.{u}
  /-- Numbering of arrays. -/
  s : ZFSet.{u}
  /-- Equality table. -/
  E : ZFSet.{u}
  /-- Table of principal germs. -/
  Q : ZFSet.{u}
  /-- Table of transversals. -/
  c : ZFSet.{u}
  /-- Indices at which the sign requests are met. -/
  b : ZFSet.{u}
  /-- These are the entries of the given certificate. -/
  stamp_eq : apply R (aleph1In V) = stamp (indices S B Ω) r s E Q c b
  /-- The test ranks are internal and injective. -/
  tests : Ranked V B r
  /-- The array ranks are internal and injective. -/
  arrays : Ranked V (indices S B Ω) s
  /-- The labelling data for variables. -/
  book : Catalogue V S X B (indices S B Ω) E Q s w c
  /-- The levels give the same identification on every common refinement. -/
  coherent : Coherent S (indices S B Ω) Ω π (restrict R Ω) E Q
  /-- The common club is internal. -/
  mem : b ∈ V
  /-- The common set of good indices is closed and unbounded. -/
  club : IsClubIn V b
  /-- Each good index fulfils the indicated sign requests. -/
  answers : ∀ δ ∈ b,
    AtRow N S B (indices S B Ω) r s w q J (restrict R Ω) E Q c δ

/-- Extract all levels from the signed graph, keeping the transversals recorded there. -/
theorem Signed.stations (h : Signed N S B (aleph1In V) Ω π w q J R) (hR : R ∈ V)
    (hn : N.Correct q) (hw : w ∈ V) (hi : IsInjection (aleph1In V) X w)
    (F : Frame V S X B) (hs : Stored V S B) (T : CaptureGuides.Levels V Ω π)
    (H : Family V S B Ω π inhabited (restrict R Ω)) :
    Nonempty (Stations V N S X B Ω π w q J R) := by
  obtain ⟨I, hi'⟩ := presents_inhabited V
  let K := tree F hs T hi'
  obtain ⟨r, s, E, Q, c, b, he, hr, ha, hc, hc', -, hstd, hb, hb', hg⟩ :=
    (stamped_iff (apply_mem hR aleph1In_mem) hs.tests hn).mp h.2
  exact ⟨r, s, E, Q, c, b, he, hr, ha, hstd.catalogue (hc.classes K H) ha hw hi hc',
    hc.coherent K H, hb, hb', hg⟩

namespace Stations

variable (p : Stations V N S X B Ω π w q J R)
  (F : Frame V S X B) (hs : Stored V S B) (T : CaptureGuides.Levels V Ω π)
  (H : Family V S B Ω π inhabited (restrict R Ω)) (hα : α ∈ Ω) (hk : k ∈ S)

/-- At a fixed level, comparing two germs uses only the local ultrafilter. -/
def station : Station V S X B where
  frame := F
  stored := hs
  A := indices S B Ω
  r := p.r
  s := p.s
  w := w
  k := k
  level := α
  D := restrict R Ω
  E := p.E
  Q := p.Q
  c := p.c
  tag := hk
  avail _ := index hα
  ultra := H.ultra _ hα
  measurable := H.limits _ hα
  book := p.book
  same_iff f g x y hf hg hx hy := by
    have hh := p.coherent.1 _ (index hα hf) _ (index hα hg) _ hx _ hy _ hα
      (by simp only [Levels.height, unpack_pair]; exact fun _ h ↦ h)
      (by simp only [Levels.height, unpack_pair]; exact fun _ h ↦ h)
    refine hh.trans (Levels.congr (H.ultra _ hα) fun l hl ↦ ?_)
    simp only [Levels.read, Levels.height, Levels.array, unpack_pair, T.refl _ hα _ hl]
  fixed_iff f x y hf hx hy := by
    simpa only [Levels.Fixed, Levels.height, Levels.array, unpack_pair] using
      p.coherent.2 _ (index hα hf) _ hx _ hy

/-- The prescribed row applies to every station with this tag and every permitted pool. -/
theorem good (hn : N.Correct q) (hd : δ ∈ p.b) (hw : W ∈ B) (hz : Z ∈ B)
    (hp : Permitted p.r δ Y W) (he : apply J δ = mark k Y Z) (hy : ZFSet.omega ⊆ Y)
    (hg : Diagram.Approved S B (early B p.r δ) Y Z) :
    (p.station F hs T H hα hk).Good δ W Z :=
  ⟨hw, hz, N, q, Y, hn, hp, p.answers δ hd _ hk _ hz _ he hy hg⟩

end Stations

/-- The single node filter of a fan supplies the family used by `Signed.stations`. -/
theorem Signed.fan_family
    (h : Signed N S B (aleph1In V) {∅} flat w q J R) (hR : R ∈ V)
    (hu : Narrow.IsUltra V (apply R ∅)) (hl : Measurable S B (apply R ∅)) :
    Family V S B {∅} flat inhabited (restrict R {∅}) := by
  have hs : ({∅} : ZFSet.{u}) ⊆ insert (aleph1In V) {∅} := fun _ ha ↦
    ZFSet.mem_insert_of_mem _ ha
  have h₀ : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have he := CaptureTraces.read_restrict h.1 hs h₀
  have hf := CaptureTraces.restrict_func h.1 hs
  have ha := Ultra.of_free hu
  refine ⟨restrict_mem hR (singleton_mem (empty_mem V)), ⟨?_, hf.2⟩, ?_, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain rfl := ZFSet.mem_singleton.mp hx
    have hy := he.symm.trans (apply_eq_of_mem (isFunction_of_isFunc hf) hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy ▸
      (mem_powersetIn (powersetIn_mem omega_mem)).mpr ⟨apply_mem hR (empty_mem _), ha.sub⟩⟩
  · intro a h
    rw [ZFSet.mem_singleton.mp h, he]
    exact ha
  · intro a h
    rw [ZFSet.mem_singleton.mp h, he]
    exact ha.witness
  · intro a h b h' _
    rw [ZFSet.mem_singleton.mp h, ZFSet.mem_singleton.mp h', he]
    exact fun A hA ↦ ⟨A, hA, fun l hl ↦ by simpa only [down_flat (ha.nat hA hl)] using hl⟩
  intro a h
  rw [ZFSet.mem_singleton.mp h, he]
  exact hl

end TopologyByExample.Forcing.CaptureSmall.Rule
