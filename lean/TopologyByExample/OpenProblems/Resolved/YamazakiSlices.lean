/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.YamazakiStrat
public import TopologyByExample.OpenProblems.Resolved.YamazakiShrink
import Mathlib.Tactic.Choose

/-!
# Discrete families in the horizontal slices of a product

A rectangle is good if it meets at most one member of the family.
At level n replace the vertical sides of all good open rectangles by
their nth stratification pieces. Shrink this countable cover.

At a fixed height t, project onto X all points of a given label whose
punctured neighbourhood contains t. Intersect the closure of each
projection with the slice at t of the closed shrunken region. In that
slice a good rectangle controls every projection, giving a discrete
family in X. We can therefore expand it by collectionwise normality.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.Yamazaki

variable {X Y ι : Type} [TopologicalSpace X] [TopologicalSpace Y]
  (S : Strat Y) (F : ι → Set (X × Y))

private def good (U : Set X) (V : Set Y) : Prop :=
  ∀ i j, ((U ×ˢ V) ∩ F i).Nonempty → ((U ×ˢ V) ∩ F j).Nonempty → i = j

private def region (n : ℕ) : Set (X × Y) :=
  {z | ∃ U V, IsOpen U ∧ IsOpen V ∧ good F U V ∧ z.1 ∈ U ∧ z.2 ∈ S.G n V}

private theorem region_open (n : ℕ) : IsOpen (region S F n) := by
  refine isOpen_prod_iff.mpr ?_
  rintro x y ⟨U, V, hu, hv, h, hx, hy⟩
  exact ⟨U, S.G n V, hu, (S.shrink n V hv).1, hx, hy,
    fun _ hz ↦ ⟨U, V, hu, hv, h, hz.1, hz.2⟩⟩

private theorem region_cover (hd : IsDiscreteFamily F) (z : X × Y) :
    ∃ n, z ∈ region S F n := by
  obtain ⟨O, ho, hz, hone⟩ := hd z
  obtain ⟨U, V, hu, hv, hx, hy, hsub⟩ := isOpen_prod_iff.mp ho z.1 z.2 hz
  obtain ⟨n, hn⟩ := S.hit hv hy
  refine ⟨n, U, V, hu, hv, ?_, hx, hn⟩
  rintro i j ⟨a, ha, hai⟩ ⟨b, hb, hbj⟩
  exact hone i j ⟨a, hsub ha, hai⟩ ⟨b, hsub hb, hbj⟩

private def proj (n : ℕ) (t : Y) (i : ι) : Set X :=
  {x | ∃ y, t ∈ S.R n y ∧ (x, y) ∈ F i}

private def slice (W : Set (X × Y)) (t : Y) : Set X :=
  (fun x ↦ (x, t)) ⁻¹' closure W

private theorem slice_closed (W : Set (X × Y)) (t : Y) : IsClosed (slice W t) :=
  isClosed_closure.preimage (continuous_id.prodMk continuous_const)

variable [T1Space Y]

private theorem discrete (n : ℕ) (W : Set (X × Y)) (hw : closure W ⊆ region S F n)
    (t : Y) : IsDiscreteFamily (fun i ↦ slice W t ∩ closure (proj S F n t i)) := by
  intro x
  by_cases h : x ∈ slice W t
  · obtain ⟨U, V, hu, hv, hg, hx, ht⟩ := hw (show (x, t) ∈ closure W from h)
    have meets (i : ι) (hi : (U ∩ (slice W t ∩ closure (proj S F n t i))).Nonempty) :
        ((U ×ˢ V) ∩ F i).Nonempty := by
      obtain ⟨a, ha, _, ha'⟩ := hi
      obtain ⟨b, hb, y, hy, hby⟩ := mem_closure_iff.mp ha' U hu ha
      exact ⟨(b, y), ⟨hb, S.near hv ht hy⟩, hby⟩
    exact ⟨U, hu, hx, fun i j hi hj ↦ hg i j (meets i hi) (meets j hj)⟩
  · refine ⟨(slice W t)ᶜ, (slice_closed W t).isOpen_compl, h, ?_⟩
    rintro i j ⟨a, ha, ha', _⟩ _
    exact False.elim (ha ha')

/-- For every point of the family, a whole neighbourhood of vertical labels
assigns its horizontal coordinate to the right open set at the same level. -/
public theorem horizontal (S : Strat Y) [NormalSpace (X × Y)]
    [CountablyParacompactSpace (X × Y)] (hX : IsCollectionwiseNormal X)
    (F : ι → Set (X × Y)) (hd : IsDiscreteFamily F) :
    ∃ U : ℕ → Y → ι → Set X, (∀ n t i, IsOpen (U n t i)) ∧
      (∀ n t, Pairwise (fun i j ↦ Disjoint (U n t i) (U n t j))) ∧
      ∀ i x y, (x, y) ∈ F i → ∃ n V, IsOpen V ∧ y ∈ V ∧ ∀ t ∈ V, x ∈ U n t i := by
  obtain ⟨W, hw, hcov⟩ := shrink _ (region_open S F) (region_cover S F hd)
  have expand (n : ℕ) (t : Y) := hX ι
    (fun i ↦ slice (W n) t ∩ closure (proj S F n t i))
    (fun _ ↦ (slice_closed _ _).inter isClosed_closure)
    (discrete S F n (W n) (hw n).2 t)
  choose U hu hp using expand
  refine ⟨U, fun n t i ↦ (hu n t i).1, hp, ?_⟩
  intro i x y h
  obtain ⟨n, hn⟩ := hcov (x, y)
  refine ⟨n, ((fun t ↦ (x, t)) ⁻¹' W n) ∩ S.R n y,
    ((hw n).1.preimage (continuous_const.prodMk continuous_id)).inter (S.open_R n y),
    ⟨hn, S.self_R n y⟩, ?_⟩
  intro t ht
  exact (hu n t i).2 ⟨subset_closure ht.1, subset_closure ⟨y, ht.2, h⟩⟩

end TopologyByExample.OpenProblems.Resolved.Yamazaki
