/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Inducing.Projection
import TopologyByExample.Theorems.AlphaRigidity.Incidence
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The full dichotomy through an inducing map

Disjointness upstairs becomes a bound on the occurrences of each point downstairs.
The bound uses the actual fibre, which may be empty or infinite. The full selection
hypothesis is tested on the projected rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

open Transversal

variable {X Y : Type*} {f : X → Y} {t : ℕ → Set Y}

/-- A distinct point in the fibre can be assigned to every occurrence of its image. -/
@[expose] def Transversal.FitsFibres (f : X → Y) (t : ℕ → Set Y) : Prop :=
  ∀ z, Nonempty ({i | z ∈ t i} ↪ (f ⁻¹' {z}))

/-- The occurrence bound persists on any submatrix of distinct rows. -/
theorem Transversal.FitsFibres.reindex (h : FitsFibres f t) {e : ℕ → ℕ}
    (he : Injective e) {r : ℕ → Set Y} (hr : ∀ i, r i ⊆ t (e i)) : FitsFibres f r := by
  intro z
  let j : {i | z ∈ r i} ↪ {i | z ∈ t i} :=
    ⟨fun i ↦ ⟨e i.val, hr _ i.property⟩, fun _ _ h ↦
      Subtype.ext (he (congrArg Subtype.val h))⟩
  exact ⟨j.trans (h z).some⟩

variable [TopologicalSpace X] [TopologicalSpace Y] {x : X}

/-- Every admissible projected matrix has a disjoint lift on which the map is
injective in each row. -/
theorem Transversal.FitsFibres.lift (h : FitsFibres f t) (hf : IsInducing f)
    (ht : Rows (f x) t) :
    ∃ s, Rows x s ∧ Pairwise (Disjoint on s) ∧ (∀ i, InjOn f (s i)) ∧
      (fun i ↦ f '' s i) = t := by
  obtain ⟨r, hd, he⟩ := Fibres.disjoint_lift h
  choose s hsub hi hs using fun i ↦
    (show SurjOn f (r i) (t i) from (he i).symm.subset).exists_subset_injOn_image_eq
  refine ⟨s, fun i ↦ ?_, fun i j hij ↦ (hd hij).mono (hsub i) (hsub j), hi, funext hs⟩
  exact ⟨countable_of_injective_of_countable_image (hi i) (by rw [hs]; exact (ht i).1),
    .of_image f (by rw [hs]; exact (ht i).2.1),
    Converges.of_image_injOn (by rw [hs]; exact (ht i).2.2) hf (hi i)⟩

/-- An exact test downstairs for the full dichotomy upstairs. The input rows may
overlap precisely as far as the fibres permit. -/
theorem fullAt_iff_fibres (hf : IsInducing f) :
    FullAt x ↔ ∀ t, Rows (f x) t → FitsFibres f t → HasFull (f x) t →
      ∃ A, Converges (f x) A ∧ Captures t A .half := by
  constructor
  · intro h t ht hm hh
    obtain ⟨s, hs, hd, hi, rfl⟩ := hm.lift hf ht
    obtain ⟨B, hb, hc⟩ := h s hs hd (hh.of_image hf hs hi)
    simp only [Captures] at hc
    refine ⟨_, hb.map hf.continuous, hc.mono ?_⟩
    intro i hi
    refine ((show (s i \ B).Finite from hi).image f).subset ?_
    rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
    exact ⟨z, ⟨hz, fun h ↦ hn (mem_image_of_mem _ h)⟩, rfl⟩
  intro h s hs hd hh
  rcases {i | (f '' s i).Finite}.finite_or_infinite with hF | hF
  case inr => exact hs.capture_of_finite_images hf hF
  let u := hF.infinite_compl.natEmbedding _
  let e (i) := (u i).val
  have he : Injective e := Subtype.val_injective.comp u.injective
  have hr : Rows (f x) (fun i ↦ f '' s (e i)) := fun i ↦
    ⟨(hs _).1.image f, (u i).property, (hs _).2.2.map hf.continuous⟩
  have hd' : Pairwise (Disjoint on s ∘ e) := fun _ _ hij ↦ hd (he.ne hij)
  have ht : HasFull x (s ∘ e) := HasFull.reindex hh hs he fun _ ↦ Subset.rfl
  obtain ⟨A, ha, hm⟩ := h _ hr (Fibres.occurrences f hd') (ht.image hf.continuous)
  obtain ⟨B, hb, hl⟩ := hs.lift_inducing hf ha
  simp only [Captures] at hm
  refine ⟨B, hb, (hm.image he.injOn).mono ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  exact (hl _).1 hi

end TopologyByExample.Alpha
