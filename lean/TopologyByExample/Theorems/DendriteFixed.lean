/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendritePrefixAttachments
public import TopologyByExample.Theorems.PeanoRecognition
import TopologyByExample.Spaces.UnitInterval

/-!
# Fixed points on dendrites

Attaching one interval at a point preserves the fixed-point property. The
successive hulls of the initial segments of a dense sequence therefore have
the fixed-point property. Retractions onto these finite trees converge
uniformly to the identity, so every continuous self-map of a dendrite has
arbitrarily small displacement somewhere. Compactness gives a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace DendriteTheory

namespace ArcAttachment

/-- Attaching a single arc at one point preserves the fixed-point property. -/
theorem fixedPointProperty {X : Type*} [TopologicalSpace X] (p : X)
    (h : FixedPointProperty X) : FixedPointProperty (Space p) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out (fun x ↦ projection p (f (base p x)))
    ((projection p).continuous.comp (hf.comp (base p).continuous))
  change (f (base p x)).val.1 = x at hx
  rcases (f (base p x)).property with hz | hp
  · exact ⟨base p x, Subtype.ext (Prod.ext hx hz)⟩
  have hxp : x = p := hx.symm.trans hp
  subst x
  obtain ⟨t, ht⟩ := UnitInterval.exists_isFixedPt
    ((height p).continuous.comp (hf.comp (arm p).continuous))
  change (f (arm p t)).val.2 = t at ht
  refine ⟨arm p t, Subtype.ext (Prod.ext ?_ ht)⟩
  change (f (arm p t)).val.1 = p
  rcases (f (arm p t)).property with hz | hp'
  · have ht₀ : t = 0 := ht.symm.trans hz
    subst t
    exact hp
  · exact hp'

end ArcAttachment

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
  [InjectivelyPathConnectedSpace X]

/-- Every finite subtree spanned by the root and the first few terms of a sequence
has the fixed-point property. -/
theorem prefix_fixedPointProperty (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X) (n : ℕ) :
    FixedPointProperty (PrefixStage a d n) := by
  induction n with
  | zero =>
    change FixedPointProperty (prefixCarrier a d 0)
    rw [prefixCarrier_zero]
    exact ⟨fun f _ ↦ ⟨⟨a, rfl⟩, Subsingleton.elim _ _⟩⟩
  | succ n ih =>
    by_cases hn : d n ∈ prefixCarrier a d n
    · change FixedPointProperty (prefixCarrier a d (n + 1))
      rw [prefixCarrier_succ_eq hX a d n hn]
      exact ih
    exact (Homeomorph.fixedPointProperty_iff (prefixAttachmentHomeomorph hX a d n hn)).mp
      (ArcAttachment.fixedPointProperty _ ih)

/-- Retractions onto the finite subtrees approximate a fixed point arbitrarily closely. -/
theorem exists_small_displacement (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X)
    (hd : DenseRange d) {f : X → X} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ x, dist x (f x) < ε := by
  obtain ⟨n, hn⟩ := prefixCoordinate_eventually_close hX a d hd hε
  obtain ⟨x, hx⟩ := (prefix_fixedPointProperty hX a d n).out
    (fun x ↦ prefixCoordinate hX a d n (f x.val))
    ((prefixCoordinate hX a d n).continuous.comp (hf.comp continuous_subtypeVal))
  have h := hn n le_rfl (f x.val)
  rw [hx] at h
  exact ⟨x.val, h⟩

end DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- Every dendrite has the fixed-point property. -/
theorem DendriteSpace.fixedPointProperty (hX : DendriteSpace X) : FixedPointProperty X := by
  obtain ⟨hcomp, hmetr, hconn, hlc, hcircle⟩ := hX
  let := metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨a, _, ha⟩ :=
    isCompact_univ.exists_isMinOn univ_nonempty (continuous_id.dist hf).continuousOn
  refine ⟨a, ?_⟩
  by_contra hne
  obtain ⟨x, hx⟩ := DendriteTheory.exists_small_displacement hcircle a (denseSeq X)
    (denseRange_denseSeq X) hf (dist_pos.mpr (Ne.symm hne))
  exact hx.not_ge (ha (mem_univ x))

/-- A nonempty compact connected locally connected metrizable space with no embedded
circle has the fixed-point property. -/
theorem NoSimpleClosedCurve.fixedPointProperty [CompactSpace X] [PreconnectedSpace X]
    [MetrizableSpace X] [LocallyConnectedSpace X] [Nonempty X] (h : NoSimpleClosedCurve X) :
    FixedPointProperty X :=
  DendriteSpace.fixedPointProperty ⟨inferInstance, inferInstance, ⟨inferInstance⟩, inferInstance, h⟩

/-- In a nonempty Peano continuum of dimension at most one, the only obstruction
to the fixed-point property is an embedded circle. -/
theorem PolishSpaces.fixedPointProperty_iff_noSimpleClosedCurve [CompactSpace X]
    [PreconnectedSpace X] [MetrizableSpace X] [LocallyConnectedSpace X] [Nonempty X]
    [DimAtMostOneSpace X] : FixedPointProperty X ↔ NoSimpleClosedCurve X := by
  refine ⟨fun h e he ↦ ?_, NoSimpleClosedCurve.fixedPointProperty⟩
  obtain ⟨r, hr⟩ := PolishSpaces.circle_extension (e.continuous.isClosedEmbedding he)
    (ContinuousMap.id Circle)
  obtain ⟨x, hx⟩ := h.out (fun x ↦ e (-(r x))) (e.continuous.comp r.continuous.neg)
  exact Circle.neg_ne_self _ ((hr _).symm.trans (congrArg r hx))

end TopologyByExample
