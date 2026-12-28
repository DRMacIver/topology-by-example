/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Letters.GuidedProjection
public import TopologyByExample.Forcing.Capture.Signs.Letters.PatternLabels
public import TopologyByExample.Forcing.Capture.Signs.Projections.PolynomialProjection
public import TopologyByExample.Forcing.Model.Elements

/-!
# Restricting a polynomial projection to the last forcing

The Boolean comparison, tightness and coefficient limits all pull back
to the filter of the given guide. Thus the proof of a bound at an
external assignment of signs can be localized to one forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel CaptureSmall.Walsh ForcingPoset Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {j f Y s k T T' : ZFSet.{u}} {I : C.Iter f (insert j j)} {W Z : I.prev.poset.Name}
  {B : GuideLink I W Y} {ha : Answers I.prev I}
  {K : GermMap (ha.pureHom (subset_insert_self _)) T T'} (a : B.Selects Z K)
  (hg : IsGeneric I.prev.poset G)
  {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))
  (hc : C.Sound f (insert j j)) (hs : C.Pattern j s)

include a

/-- Read the projection on the single guide, using the original output basis. -/
theorem Selects.guidedProjection (ht : T ∈ M.carrier) (hk : k ∈ C.indices)
    (hsk : ZFSet.pair j k ∈ s) (D : Q.ConeBasis (apply (W.eval hg) k).toSet)
    (hl : LabelLaw Q T T' (apply (W.eval hg) k) (Z.eval hg) k)
    {v : I.augmented.Generics → ℕ ↪ ZFSet.{u}} {F : I.augmented.Generics → ℕ → Series ℕ}
    {u : ℕ ↪ ZFSet.{u}} {L : ℕ → Series ℕ}
    (p : Projection K (hs.point (hc.cut (subset_insert_self _)) ⟨G, hg⟩) v F u L) :
    Nonempty (GuidedProjection D.filter T T' (Z.eval hg) k
      (v ∘ B.assignedPoint hg hQ hc hs) (F ∘ B.assignedPoint hg hQ hc hs) u L) := by
  have htend := B.tendsto_assigned hg hQ hc hs ha hk hsk D
  refine ⟨⟨p.pos ∘ B.assignedPoint hg hQ hc hs, ?_, ?_, ?_, ?_⟩⟩
  · intro i
    rw [← p.reps.label i]
    exact (K.label _).mem _
  · intro i
    obtain ⟨b, hb, E, he, hm⟩ := a.at_pattern hg hQ hc hs ht hsk hl (p.reps.var i)
    refine ⟨b, ?_, E, he, (p.reps.label i) ▸ hm⟩
    filter_upwards [htend.eventually (p.reps.read i)] with x hx
    exact (hb x).trans hx
  · intro n ε hε
    obtain ⟨A, hA⟩ := p.tight n ε hε
    exact ⟨A, htend.eventually hA⟩
  exact fun n m ↦ (p.projects n m).comp htend

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink
