/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin018
public import TopologyByExample.Wip.Subspaces.Extensions
public import TopologyByExample.Wip.Subspaces.Placement
import TopologyByExample.Theorems.SubspaceMaps

/-!
# Embeddings for the marked sum construction

Slices and their sums give the five possible triples of openness, closedness and
local closedness. Further closed embeddings supply individual changes in the subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IndependentProjection.Placement

open Subspaces SubspaceExperiment

variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]

/-- A closed point in the second factor gives a closed slice. -/
theorem closedRight {p : Z} (hp : IsClosed ({p} : Set Z)) :
    IsClosedEmbedding (fun y : Y ↦ (y, p)) := by
  refine ⟨isEmbedding_prodMkLeft p, ?_⟩
  rw [range_slice]
  exact hp.preimage continuous_snd

/-- A vertical interval over a closed point of the sphere is closed in the cylinder. -/
theorem closedLeft {p : Z} (hp : IsClosed ({p} : Set Z)) :
    IsClosedEmbedding (fun y : Y ↦ (p, y)) := by
  have hr : range (fun y : Y ↦ (p, y)) = Prod.fst ⁻¹' {p} := by
    ext ⟨z, y⟩
    exact ⟨fun ⟨_, h⟩ ↦ (congrArg Prod.fst h).symm, fun h ↦ ⟨y, Prod.ext (Eq.symm h) rfl⟩⟩
  exact ⟨isEmbedding_prodMkRight p, hr.symm ▸ hp.preimage continuous_fst⟩

/-- The original space over a closed point, in a product with its open extension. -/
theorem openClosedSlice {p : Z} (hp : IsClosed ({p} : Set Z)) :
    ∃ f : Y → OpenExtension Y × Z, IsEmbedding f ∧ IsLocallyClosed (range f) := by
  have h := closedRight (Y := OpenExtension Y) hp
  exact ⟨_, h.isEmbedding.comp OpenExtension.isEmbedding_some,
    SubspaceMaps.locallyClosed_comp OpenExtension.isOpen_range_some.isLocallyClosed
      h.isEmbedding h.isClosed_range.isLocallyClosed⟩

/-- The identity gives a clopen image. -/
theorem clopen (Y : Type*) [TopologicalSpace Y] :
    Matches ⟨True, True, True⟩ (id : Y → Y) := by
  refine ⟨IsEmbedding.id, ?_, ?_, ?_⟩ <;> simp [isOpen_univ.isLocallyClosed]

/-- An isolated point of the original space gives an open, nonclosed slice in
the product with its open extension. -/
theorem openOnly [Nonempty Y] {p : Z} (hp : IsOpen ({p} : Set Z)) :
    Matches ⟨True, False, True⟩ (fun y : Y ↦ (y, OpenExtension.some p)) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  have ho : IsOpen ({OpenExtension.some p} : Set (OpenExtension Z)) := by
    simpa only [image_singleton] using OpenExtension.isOpen_image_some hp
  have hn : ¬IsClosed ({OpenExtension.some p} : Set (OpenExtension Z)) :=
    fun h ↦ OpenExtension.some_ne_point p
      ((OpenExtension.isClosed_iff.mp h).2 (singleton_nonempty _)).symm
  refine ⟨isEmbedding_prodMkLeft _, ?_, ?_, ?_⟩ <;> rw [range_slice]
  · exact iff_true_intro (ho.preimage continuous_snd)
  · exact iff_false_intro fun hc ↦
      hn (hc.preimage (continuous_const (y := y) |>.prodMk continuous_id))
  · exact iff_true_intro (ho.preimage continuous_snd).isLocallyClosed

/-- Use a nonisolated closed point, for instance in the interval. -/
theorem closedOnly [Nonempty Y] {p : Z} (hp : IsClosed ({p} : Set Z))
    (hn : ¬IsOpen ({p} : Set Z)) :
    Matches ⟨False, True, True⟩ (fun y : Y ↦ (y, p)) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  have h := closedRight (Y := Y) hp
  refine ⟨h.isEmbedding, iff_false_intro fun ho ↦ hn ?_, iff_true_intro h.isClosed_range,
    iff_true_intro h.isClosed_range.isLocallyClosed⟩
  rw [range_slice] at ho
  exact ho.preimage (continuous_const (y := y) |>.prodMk continuous_id)

/-- An open, nonclosed image and a closed, nonopen image give a locally closed
image with neither of the stronger properties. -/
theorem locallyClosedOnly {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : Y → Z} {g : A → B} (hf : Matches ⟨True, False, True⟩ f)
    (hg : Matches ⟨False, True, True⟩ g) :
    Matches ⟨False, False, True⟩ (Sum.map f g) :=
  ⟨sum_embedding hf.toIsEmbedding hg.toIsEmbedding,
   iff_false_intro fun h ↦ hg.opened.mp (sum_open.mp h).2,
   iff_false_intro fun h ↦ hf.closed.mp (sum_closed.mp h).1,
   iff_true_intro (sum_locallyClosed.mpr ⟨hf.locallyClosed.mpr trivial,
     hg.locallyClosed.mpr trivial⟩)⟩

/-- A slice of the indiscrete double is dense and fails local closedness. -/
theorem noLocal (Y : Type*) [TopologicalSpace Y] [Nonempty Y] :
    ∃ f : Y → Y × WithTopology Bool ⊤, Matches ⟨False, False, False⟩ f := by
  obtain ⟨f, he, _, hd, hn⟩ := (indiscreteDouble Y).2
  have hl : ¬IsLocallyClosed (range f) :=
    fun h ↦ hn (SubspaceMaps.open_of_locallyClosed_dense he h hd).isOpen_range
  exact ⟨f, he, iff_false_intro hn, iff_false_intro fun hc ↦ hl hc.isLocallyClosed,
    iff_false_intro hl⟩

open OpenExtension in
/-- The added point and any old closed point form a closed Sierpiński pair. -/
theorem closedSierpinski {p : Z} (hp : IsClosed ({p} : Set Z)) :
    ∃ f : Prop → OpenExtension Z, IsClosedEmbedding f := by
  classical
  let f := fun q : Prop ↦ if q then OpenExtension.some p else OpenExtension.point
  have hc : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro q
    by_cases h : q
    · rw [eq_true h, ContinuousAt, nhds_true]
      exact tendsto_pure_nhds _ _
    · rw [eq_false h, ContinuousAt, show f False = point by simp [f], nhds_point]
      exact Filter.tendsto_top
  have hi : Function.LeftInverse (· ∈ range (OpenExtension.some : Z → OpenExtension Z)) f := by
    intro q
    by_cases h : q <;> simp [f, h]
  refine ⟨f, hi.isEmbedding (isOpen_iff_continuous_mem.mp isOpen_range_some) hc,
    isClosed_iff.mpr ⟨?_, fun _ ↦ ⟨False, by simp [f]⟩⟩⟩
  have hr : OpenExtension.some ⁻¹' range f = {p} := by
    ext x
    constructor
    · rintro ⟨q, h⟩
      by_cases hq : q
      · simpa [f, hq, eq_comm] using h
      · simp [f, hq] at h
    · rintro rfl
      exact ⟨True, by simp [f]⟩
  exact hr.symm ▸ hp

/-- The closed broom as a closed subspace of the square. -/
theorem broom : ∃ f : ClosedInfiniteBroom → unitInterval × unitInterval,
    IsClosedEmbedding f := by
  have h (x : ClosedInfiniteBroom) : x.val ∈ unitInterval ×ˢ unitInterval := by
    obtain ⟨x, hx⟩ := x
    rw [Broom.closedInfiniteBroom_eq] at hx
    obtain ⟨⟨t, s⟩, ⟨ht, hs⟩, rfl⟩ := hx
    exact ⟨ht, unitInterval.mul_mem ht (CombSpace.teeth_subset_Icc hs)⟩
  let f : ClosedInfiniteBroom → unitInterval × unitInterval := fun x ↦
    (⟨x.val.1, (h x).1⟩, ⟨x.val.2, (h x).2⟩)
  have hc : Continuous f := by unfold f; fun_prop
  exact ⟨f, hc.isClosedEmbedding fun _ _ h ↦ Subtype.ext
    (Prod.ext (congrArg (fun x ↦ x.1.val) h) (congrArg (fun x ↦ x.2.val) h))⟩

end TopologyByExample.IndependentProjection.Placement
