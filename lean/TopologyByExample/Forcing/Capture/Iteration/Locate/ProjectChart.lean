/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.ChartDomain
public import TopologyByExample.Forcing.Capture.Frame.Events.GuardedVariables
public import TopologyByExample.Forcing.Capture.Iteration.Pure.EventFilter
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Projects

/-!
# Projecting a partial graph along a chart

Fill in the missing values to project a Borel family. The projected
labels are correct on the image of the projected tuple domain since
each tuple there gives a witness of equality of germs. Projection
need not commute with the existential quantifier defining the image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel ForcingPoset CaptureVertices CaptureTraces CaptureFrame
open CaptureIteration CaptureIteration.Plan CaptureLocate

variable {M : CTM.{u}} {C : Plan M.carrier true} {S X T U b m E i j f : ZFSet.{u}}
  {I : C.Iter f i} {J : C.Iter f j} {ha : Answers I J} {hi : i ⊆ j}
  {L : GermMap (ha.pureHom hi) T U} {v : ZFSet.{u} → J.augmented.ElementName T}
  {w : ZFSet.{u} → I.augmented.ElementName U}

/-- Transfer Borel measurability on a partial domain by pure projection. -/
theorem AlongChart.project (h : Base M.carrier X S) (hm : m ∈ ZFSet.omega)
    (hb : b ∈ charts M.carrier X S m) (ht : T ∈ M.carrier) (hts : T ⊆ S)
    (hs : ∀ x : I.augmented.Generics, Sections (M.extend _ x.property).carrier X)
    (hs' : ∀ y : J.augmented.Generics, Sections (M.extend _ y.property).carrier X)
    (hp : Projects I J X m) (hl : BorelVariables X S L)
    (hv : VariableFamily S v) (hw : ∀ t x, (L.label (v t)).eval x = (w t).eval x)
    (he : Borel J.augmented X m E) (hg : AlongChart X S (tuples M.carrier X m) b E v) :
    AlongChart X S (tuples M.carrier X m) b (C.rho f i j (tuples M.carrier X m) E) w := by
  have hm' := trans (omega_mem (M := M.carrier)) hm
  have hT := tuples_mem _ h.mem_X _ hm'
  have hb' := trans (charts_mem h.mem_X h.mem_S _ hm') hb
  obtain ⟨F, hf, hh⟩ := he.toCode.image h.mem_S hT hb'
  obtain ⟨G, hy, -⟩ := exists_generic M J.augmented J.augmented.one_mem_P
  obtain ⟨v', hv', hg', ha'⟩ := hv.totalize h ht hts ((v ∅).mem ⟨G, hy⟩) hf hs' fun y ↦ by
    obtain ⟨g, h₁, h₂⟩ := hg y
    exact ⟨g, h₁, fun _ ht _ hz ↦ (h₂ _ ht _ hz).trans (and_congr (hh y _ ht).symm Iff.rfl)⟩
  intro x
  have hx : M.carrier ⊆ (M.extend _ x.property).carrier :=
    subset_genericExtension _ x.property.one_mem
  have hd := (hp E he).image h hm hb x (hs x)
  have hx' := h.lift hx
  obtain ⟨A, hA, hA'⟩ := hl v' hv' hg' x
  refine PartialGraph.of_check hx' ((hx'.and (hx'.pred hd (.left .var))
    (hx'.pred hA (.pair (.left .var) (.right .var)))).of_iff fun u hu ↦ ?_)
  obtain ⟨ht', hz⟩ := h.domain.projections hu
  rw [ZFSet.mem_sep, and_iff_right ht']
  refine and_congr_right fun h' ↦ ?_
  obtain ⟨a, ha₁, ha₂, e⟩ := h'
  have heq : (L.label (v' (Capture.Trace.unpack u).1)).eval x =
      (L.label (v (Capture.Trace.unpack u).1)).eval x :=
    (L.eq_iff _ _ x).mpr (((ha.eventually_happens hi x hT ha₁ he.toCode).mpr ha₂).mono
      fun y hy ↦ ha' _ ht' y ((hh y _ ht').mpr ⟨_, ha₁, hy, e⟩))
  exact (hA' _ ht' _ hz).trans (by rw [heq, hw])

end TopologyByExample.Forcing.CaptureEvents
