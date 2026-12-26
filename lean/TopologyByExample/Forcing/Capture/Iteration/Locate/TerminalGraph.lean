/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.ChartAnswers
public import TopologyByExample.Forcing.Capture.Iteration.Locate.ProjectChart
public import TopologyByExample.Forcing.Capture.Iteration.Locate.ProjectConfigurations

/-!
# Terminal answers for an array of labels

Project the graph as a scalar test in the argument and the answer.
When some answer is purely true, its germ is principal, so the
projected variable has that label. Restricting to the image of a
chart gives the initial graph of the domain recurrence.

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
  {v : ZFSet.{u} → J.augmented.ElementName T}

/-- The graph on the projected principal germs is Borel. -/
theorem VariableCode.principal (he : VariableCode S v E) (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (L : GermMap (ha.pureHom hi) T U)
    (hp : Named I.augmented S (tests M.carrier X S) (C.rho f i j S E))
    (x : I.augmented.Generics) :
    PartialGraph (M.extend _ x.property).carrier X S (fun t ↦ (L.label (v t)).eval x)
      fun t ↦ ∃ z ∈ S, Happens (C.rho f i j S E) x.val (ZFSet.pair t z) := by
  have hz t (ht : t ∈ S) z (hz : z ∈ S)
      (hw : Happens (C.rho f i j S E) x.val (ZFSet.pair t z)) :
      (L.label (v t)).eval x = z :=
    L.fixed _ _ _ (((ha.eventually_happens hi x h.mem_S (h.domain.pair ht hz)
      he.toCode).mpr hw).mono fun y hy ↦ (he.pair h.domain y ht hz).mp hy)
  refine ⟨_, ((configuration_iff h hs).mp hp).2 _ x.property, fun t ht z hu ↦ ?_⟩
  refine hp.toCode.eval_iff.trans ⟨fun hh ↦ ⟨⟨_, hu, hh⟩, hz t ht z hu hh⟩, ?_⟩
  rintro ⟨⟨w, hw, hh⟩, e⟩
  exact (show w = z from (hz _ ht _ hw hh).symm.trans e) ▸ hh

/-- Initial events come from all the projected principal answers along a chart. -/
theorem VariableCode.initial (he : VariableCode S v E) (h : Base M.carrier X S)
    (hs : Sections M.carrier X) (hm : m ∈ ZFSet.omega) (hb : b ∈ charts M.carrier X S m)
    (hw : ∀ x : I.augmented.Generics, Sections (M.extend _ x.property).carrier X)
    (L : GermMap (ha.pureHom hi) T U)
    (hp : Named I.augmented S (tests M.carrier X S) (C.rho f i j S E)) :
    AlongChart X S (tuples M.carrier X m) b
      (answersAt S (tuples M.carrier X m) b I.augmented.P (C.rho f i j S E))
      (fun t ↦ L.label (v t)) := by
  intro x
  have hv : M.carrier ⊆ (M.extend _ x.property).carrier :=
    subset_genericExtension _ x.property.one_mem
  refine (he.principal h hs L hp x).restrict (h.lift hv)
    ((hp.borel_answersAt h hs hm hb hw).image h hm hb x (hw x)) ?_
  rintro _ _ ⟨u, hu, hh, rfl⟩
  exact (hp.toCode.happens_answersAt hu).mp hh

end TopologyByExample.Forcing.CaptureEvents
