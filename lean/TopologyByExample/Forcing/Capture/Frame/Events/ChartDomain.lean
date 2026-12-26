/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.PartialGraph
public import TopologyByExample.Forcing.Capture.Frame.Events.VariableEvents
public import TopologyByExample.Forcing.Capture.Frame.Configurations.TupleTests
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Extension
public import TopologyByExample.Forcing.Capture.Frame.Events.Borel

/-!
# Partial graphs on images of tuple events

An open event parameterized by tuples yields an open event on
configurations by taking the image under a chart. Under the section
property this operation also preserves measurability in each extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureFrame

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X S T E F U b m : ZFSet.{u}} {v : ZFSet.{u} → P.ElementName T}

/-- Image of a predicate restricted to a given domain. -/
def through (U b : ZFSet.{u}) (D : ZFSet.{u} → Prop) (t : ZFSet.{u}) : Prop :=
  ∃ u ∈ U, D u ∧ apply b u = t

/-- The image at every generic point can be read from one open code. -/
theorem Code.image (he : Code P U E) (hs : S ∈ M.carrier) (hu : U ∈ M.carrier)
    (hb : b ∈ M.carrier) :
    ∃ F, Code P S F ∧ ∀ x : P.Generics, ∀ t ∈ S,
      Happens F x.val t ↔ through U b (Happens E x.val) t := by
  let R p t := ∃ u ∈ U, At E p u ∧ apply b u = t
  have hr : Definable2 M.carrier R := by
    have hv := he.mem
    unfold R
    zfdef [def_at, def_app, app_mem]
  refine ⟨_, Code.of_pred hs hr ?_, fun x t ht ↦ ?_⟩
  · rintro _ _ _ _ h _ _ ⟨u, hu, ha, e⟩
    exact ⟨u, hu, he.down h ha, e⟩
  constructor
  · rintro ⟨p, hp, ha⟩
    obtain ⟨-, -, u, hu, ha, e⟩ := Filling.pair_mem_pairSep.mp ha
    exact ⟨u, hu, ⟨p, hp, ha⟩, e⟩
  rintro ⟨u, hu, ⟨p, hp, ha⟩, e⟩
  exact ⟨p, hp, Filling.pair_mem_pairSep.mpr ⟨x.property.subset hp, ht, u, hu, ha, e⟩⟩

/-- Image of a Borel tuple event by an old chart. -/
theorem Borel.image (he : Borel P X m E) (h : Base M.carrier X S)
    (hm : m ∈ ZFSet.omega) (hb : b ∈ charts M.carrier X S m)
    (x : P.Generics) (hs : Sections (M.extend _ x.property).carrier X) :
    Check (M.extend _ x.property).carrier X S
      (through (tuples M.carrier X m) b (Happens E x.val)) := by
  have hi : M.carrier ⊆ (M.extend _ x.property).carrier :=
    subset_genericExtension _ x.property.one_mem
  have hw := h.lift hi
  have ht := hw.image_borel hs hm (h.absolute hw hm ▸ hb) (he.happens h.mem_X hm x.property)
  rw [tuples_ext hi h.mem_X hm] at ht
  refine (hw.check_mem ht).of_iff fun t hu ↦ ?_
  rw [mem_picture, and_iff_right hu]
  exact ⟨fun ⟨u, h, e⟩ ↦ ⟨u, (ZFSet.mem_sep.mp h).1, (ZFSet.mem_sep.mp h).2, e⟩,
    fun ⟨u, h, h', e⟩ ↦ ⟨u, ZFSet.mem_sep.mpr ⟨h, h'⟩, e⟩⟩

/-- The family has a Borel graph on the chart image of the given event. -/
def AlongChart (X S U b E : ZFSet.{u}) (v : ZFSet.{u} → P.ElementName T) : Prop :=
  ∀ x : P.Generics, PartialGraph (M.extend _ x.property).carrier X S
    (fun t ↦ (v t).eval x) (through U b (Happens E x.val))

/-- Join the restrictions to two events. -/
theorem AlongChart.or (he : AlongChart X S U b E v) (hf : AlongChart X S U b F v)
    (h : Base M.carrier X S) : AlongChart X S U b (E ∪ F) v := by
  intro x
  have hi : M.carrier ⊆ (M.extend _ x.property).carrier :=
    subset_genericExtension _ x.property.one_mem
  obtain ⟨g, hg, hh⟩ := (he x).or (hf x) (h.lift hi)
  refine ⟨g, hg, fun t ht z hz ↦ (hh t ht z hz).trans (and_congr_left fun _ ↦ ?_)⟩
  simp only [through, happens_or, or_and_right, and_or_left, exists_or]

end TopologyByExample.Forcing.CaptureEvents
