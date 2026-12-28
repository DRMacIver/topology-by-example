/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.MarkerDimension
public import TopologyByExample.OpenProblems.Resolved.LelekProjection

/-!
# Extracting a weakly infinite-dimensional space from an essential section

Fix a projection to a zero-dimensional parameter space and one section
with Gδ closed tests. Suppose two closed faces are essential on the
section in the sense that every partition between them meets the
section in a set which is not countable-dimensional. The projection
and both faces survive the Lelek construction. A nested partition
between the faces then provides exactly the setting for the markers.

The argument follows the strategy of van Mill and Pol, *A complete
C-space whose square is strongly infinite-dimensional* (2006), Section 3.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.VanMillPol


open PolishSpaces

variable {E D K : Type} [TopologicalSpace E] [TopologicalSpace D] [TopologicalSpace K]

/-- Pull a partition back along a continuous map. -/
theorem pull_partition {f : E → K} (hf : Continuous f) {L A B : Set K}
    (h : IsPartitionBetween L A B) :
    IsPartitionBetween (f ⁻¹' L) (f ⁻¹' A) (f ⁻¹' B) := by
  obtain ⟨hl, U, V, hu, hv, hd, ha, hb, he⟩ := h
  refine ⟨hl.preimage hf, f ⁻¹' U, f ⁻¹' V, hu.preimage hf, hv.preimage hf,
    hd.preimage f, preimage_mono ha, preimage_mono hb, ?_⟩
  rw [← preimage_union, he, preimage_compl]

private theorem noncd {e : E → K} {S : Set E} (he : IsEmbedding (e ∘ (Subtype.val : S → E)))
    {Z : Set K} (hn : ¬ CountableDimensionalSpace (e ⁻¹' Z ∩ S : Set E)) :
    ¬ CountableDimensionalSpace (Z ∩ e '' S : Set K) := by
  intro h
  let T := e ⁻¹' Z ∩ S
  let i := Set.inclusion (inter_subset_right : T ⊆ S)
  have hi : IsEmbedding i := IsEmbedding.inclusion _
  let j (x : T) : (Z ∩ e '' S : Set K) := ⟨e x.val, x.property.1, mem_image_of_mem _ x.property.2⟩
  have hc : IsEmbedding (Subtype.val ∘ j) :=
    (show IsEmbedding ((e ∘ (Subtype.val : S → E)) ∘ i) from he.comp hi)
  exact hn (countableDimensionalSpace_of_isEmbedding
    (IsEmbedding.of_comp (f := j) (g := Subtype.val)
      (hc.continuous.subtype_mk _) continuous_subtypeVal hc))

private theorem section_gdelta [MetrizableSpace E] {p : E → D} (hp : Continuous p)
    {s : D → E} (hi : Function.LeftInverse p s) (ht : ClosedTests univ s) :
    IsGδ (range s) := by
  have hh := ht p hp {q : E × E | q.1 = q.2} (isClosed_eq continuous_fst continuous_snd)
  have he : range s = {z | p z ∈ (univ : Set D) ∧ z = s (p z)} := by
    ext x
    exact ⟨by rintro ⟨y, rfl⟩; exact ⟨trivial, congrArg s (hi y).symm⟩,
      fun h ↦ ⟨p x, h.2.symm⟩⟩
  rw [he]
  exact hh

private theorem projected_reference [TotallyDisconnectedSpace D] (e : E → K)
    (he : Continuous e) (a : K → D) (ha : Continuous a) (s : D → E)
    (hs : ClosedTests univ s) [MetrizableSpace K] :
    ∃ F : Reference K, F.f = e ∘ s ∘ a := by
  refine ⟨⟨e ∘ s ∘ a, fun T hc ↦ ?_, fun {C} hh x hx y hy ↦ ?_⟩, rfl⟩
  · let f (z : K × E) := (z.1, e z.2)
    have hf : Continuous f := continuous_fst.prodMk (he.comp continuous_snd)
    have h := hs a ha _ (hc.preimage hf)
    simpa only [mem_univ, true_and, mem_preimage, f, Function.comp_apply] using h
  · have ht := TotallyDisconnectedSpace.isTotallyDisconnected_univ (a '' C)
      (subset_univ _) (hh.image a ha.continuousOn)
    exact congrArg (e ∘ s) (ht (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

/-- A totally disconnected Polish space lying strictly beyond countable
dimension but still weakly infinite-dimensional. -/
def Seed : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), PolishSpace X ∧ Nonempty X ∧
    TotallyDisconnectedSpace X ∧ ¬ CountableDimensionalSpace X ∧ WeaklyInfiniteDimensionalSpace X

/-- One essential section suffices to realize the intermediate dimension. -/
theorem from_section [CompactSpace E] [MetrizableSpace E] [MetrizableSpace D]
    [TotallyDisconnectedSpace D] [CountableDimensionalSpace D] (p : E → D) (hp : Continuous p)
    (s : D → E) (hi : Function.LeftInverse p s) (ht : ClosedTests univ s)
    (u : E → unitInterval) (hu : Continuous u)
    (hits : ∀ L, IsPartitionBetween L {x | u x = 0} {x | u x = 1} →
      ¬ CountableDimensionalSpace (L ∩ range s : Set E)) : Seed := by
  obtain ⟨W, hw, e, he, hem, hep, heu, hc⟩ := project p u hp hu (section_gdelta hp hi ht)
  have : CompactSpace W := isCompact_iff_compactSpace.mp hw
  let := metrizableSpaceMetric W
  let a (x : W) := x.val.1
  let b (x : W) := x.val.2.1
  have ha : Continuous a := continuous_fst.comp continuous_subtypeVal
  have hb : Continuous b := continuous_fst.comp (continuous_snd.comp continuous_subtypeVal)
  obtain ⟨F, hf⟩ := projected_reference e he a ha s ht
  have heq : {x | F.f x = x} = e '' range s := by
    ext x
    constructor
    · intro hx
      exact ⟨s (a x), mem_range_self _, (congrFun hf x).symm.trans hx⟩
    · rintro ⟨_, ⟨d, rfl⟩, rfl⟩
      have he' : a (e (s d)) = d := (hep _).trans (hi d)
      exact (congrFun hf _).trans (congrArg (e ∘ s) he')
  have hd : Disjoint {x | b x = 0} {x | b x = 1} := by
    apply disjoint_left.mpr
    intro x hx hy
    exact zero_ne_one ((show b x = 0 from hx).symm.trans hy)
  obtain ⟨Z, hz, hn⟩ := nested_partition (isClosed_eq hb continuous_const)
    (isClosed_eq hb continuous_const) hd
  have hp' : IsPartitionBetween (e ⁻¹' Z) {x | u x = 0} {x | u x = 1} := by
    have h := pull_partition he hz
    simpa only [preimage, mem_ofPred_eq, b, heu] using h
  have hbad : ¬ CountableDimensionalSpace (Z ∩ e '' range s : Set W) :=
    noncd hem (hits _ hp')
  rw [← heq] at hc hbad
  obtain ⟨U, hg, htd, hncd, hwid⟩ := marker_dimension F hz.1 hn hc hbad
  refine ⟨U, inferInstance, hg.polishSpace, ?_, htd, hncd, hwid⟩
  by_contra! h
  exact hncd countableDimensional_of_subsingleton

end TopologyByExample.OpenProblems.Resolved.VanMillPol
