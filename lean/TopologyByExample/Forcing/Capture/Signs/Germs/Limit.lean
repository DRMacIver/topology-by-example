/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Filled
public import TopologyByExample.Forcing.Capture.Signs.Germs.CutDiagram
public import TopologyByExample.Forcing.Capture.Signs.Germs.Gaps

/-!
# Label projections at an arbitrary limit

A gap in a generated chart would propagate along every intervening
segment. Fusion would give a gap together with a principal germ,
contradicting the terminal rule. Thus all generated charts are total.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j k l f δ Y E A : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E) (J : C.Iter f j) (hj : j ⊆ δ) (D : L.Below J hj)
  (hl : ∀ i ∈ j, insert i i ∈ j) {a : Variable Y J}

include D hl in
/-- The absence of a label at one cut forces its pure absence at every later cut. -/
theorem propagate (ha : a.Realizes A) (hm : l ∈ M.carrier) (ho : o ⊆ l) :
    (L.events J ha.code.mem hm).Propagates ∅ := by
  intro i hi k hk h G hg he
  let I := J.stage i hi
  let N := J.stage k hk
  let x : I.augmented.Generics := ⟨G, hg⟩
  obtain ⟨hli, hgap⟩ := (L.happens_gaps J ha.code.mem I x).mp he
  have hoi : o ⊆ i := fun _ e ↦ hli (ho e)
  let u : Proper o j := ⟨i, hoi, hi⟩
  let v : Proper o j := ⟨k, fun _ e ↦ h (hoi e), hk⟩
  have hδ : k ⊆ δ := fun _ e ↦ hj (J.ord.isTransitive _ hk e)
  have hc := (L.events J ha.code.mem hm).code _ hk
  refine ((L.answers I N hoi h hδ).eventually_happens h x (singleton_mem (empty_mem _))
    (ZFSet.mem_singleton.mpr rfl) hc).mp ?_
  have hp := (L.chart J hj D hl ha).propagate (i := u) (j := v) (x := x) h hgap
  exact hp.mono fun y hy ↦ (L.happens_gaps J ha.code.mem N y).mpr
    ⟨fun _ e ↦ h (hli e), hy⟩

include D hl in
/-- Every chart at a proper cut has a value at every point. -/
theorem total (ha : a.Realizes A) (I : C.Iter f i) (ho : o ⊆ i) (hi : i ∈ j)
    (x : I.augmented.Generics) : ∃ t, Happens (L.result i j A) x.val t := by
  by_contra hn
  have h₀ := (L.happens_gaps (l := i) J ha.code.mem I x).mpr ⟨fun _ h ↦ h, hn⟩
  have b : Mixing J := fun _ h ↦ L.mixing _ (hj h)
  have hcover (G) (hg : IsGeneric J.augmented G) : ∃ t, Happens A G t :=
    ⟨_, (ha.iff ⟨G, hg⟩ _).mpr rfl⟩
  obtain ⟨k, hk, h, G, hg, he, t, ht, ht'⟩ := (L.events J ha.code.mem I.mem).stabilize b
    (L.sound.cut hj) hl (singleton_mem (empty_mem _)) (ZFSet.mem_singleton.mpr rfl)
    (L.propagate J hj D hl ha I.mem ho) (L.alphabet J) ha.code hcover hi x.property h₀
  let N := J.stage k hk
  let y : N.augmented.Generics := ⟨G, hg⟩
  have hok : o ⊆ k := fun _ e ↦ h (ho e)
  have hkj := J.ord.isTransitive _ hk
  exact ((L.happens_gaps J ha.code.mem N y).mp he).2
    ⟨_, L.terminal hok hkj hj ha y ((L.eventually_constant hok hkj hj ha y ht).mpr ht')⟩

/-- The diagram filled by choosing an arbitrary graph for each input name. -/
def filled : (L.diagram J hj D).Filled where
  chart a := L.chart J hj D hl (a.exists_realizes (L.alphabet J)).choose_spec
  total a i x := L.total J hj D hl (a.exists_realizes (L.alphabet J)).choose_spec
    (J.stage _ i.property.2) i.property.1 i.property.2 x

/-- The projection from a limit ordinal, with the required graph for every
input code, irrespective of the choices made in filling the diagram. -/
def limit (I : C.Iter f i) (ho : o ⊆ i) (hi : i ∈ j) :
    L.Projection I J ho (J.ord.isTransitive _ hi) hj where
  map := (L.filled J hj D hl).projection ⟨i, ho, hi⟩
  realizes a _ ha := (L.filled J hj D hl).realizes a (L.chart J hj D hl ha)
    ⟨i, ho, hi⟩ (L.total J hj D hl ha I ho hi)

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
