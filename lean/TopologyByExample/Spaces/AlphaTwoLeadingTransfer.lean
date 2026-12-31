/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoLeadingLabels
public import TopologyByExample.Theorems.AlphaTwoCoordinate

/-!
# Lifting convergence from the space of labels

On a single neighbourhood of each centre, all neighbourhoods are read
through the label map. This suffices for the Fréchet property and four
of the five α-properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.Alpha.Leading

variable {X : Type*} [TopologicalSpace X] {r : X} {e : ℕ ≃ {x : X // x ≠ r}}
  {x : Group e} {k : Kind}

omit [TopologicalSpace X] in
/-- Inside the positive cone, membership is decided by the label. -/
theorem positive_subset (x : Group e) (U : Set X) :
    basic x univ ∩ label x ⁻¹' U ⊆ basic x U := by
  rintro y ⟨rfl | ⟨i, -, hs⟩, hy⟩
  · exact self_mem _ _
  exact .inr ⟨i, hs.label_eq ▸ (show label x y ∈ U from hy), hs⟩

/-- Given a closure point first restrict to positive moves. Then any
sequence of labels converging to the root can be lifted. -/
theorem frechet (h : FrechetUrysohnSpace X) (e : ℕ ≃ {x : X // x ≠ r}) :
    FrechetUrysohnSpace (Group e) := by
  refine ⟨fun S x hx ↦ ?_⟩
  let A := basic x univ ∩ S
  have hr : r ∈ closure (label x '' A) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨y, hy, hs⟩ := mem_closure_iff_nhds.mp hx _ (basic_mem x hu)
    exact ⟨_, label_mem (mem_of_mem_nhds hu) hy, y, ⟨basic_mono _ (subset_univ _) hy, hs⟩, rfl⟩
  obtain ⟨a, ha, ht⟩ := mem_closure_iff_seq_limit.mp hr
  choose y hy he using ha
  refine ⟨y, fun n ↦ (hy n).2, tendsto_def.mpr fun V hv ↦ ?_⟩
  obtain ⟨U, hu, hsub⟩ := basic_inside hv
  filter_upwards [ht.eventually (eventually_mem_set.mpr hu)] with n hn
  exact hsub (positive_subset x U ⟨(hy n).1, show label x (y n) ∈ U by rwa [he]⟩)

variable [T1Space X]

/-- Except for the disjoint-row property, all α-properties lift from the labels. -/
theorem lift (hk : k ≠ .half) (h : Space k X) (e : ℕ ≃ {x : X // x ≠ r}) :
    Space k (Group e) := by
  refine of_local_coordinate hk h fun x ↦
    ⟨label x, label_continuous x, fun _ ↦ basic x univ, antitone_const, fun _ ↦
      basic_mem x univ_mem, fun V hv ↦ ?_⟩
  obtain ⟨U, hu, hsub⟩ := basic_inside hv
  exact ⟨0, U, by rwa [label_self], (positive_subset x U).trans hsub⟩

/-- If the nonroot points are isolated, these four α-properties
agree on the label space and on every dense set in the group. -/
theorem dense_iff (ho : ∀ x : X, x ≠ r → IsOpen {x}) {D : Set (Group e)}
    (hd : Dense D) (hk : k ≠ .half) : Space k D ↔ Space k X := by
  obtain ⟨f, hf⟩ := dense_embedding ho hd
  refine ⟨fun _ ↦ of_embedding hf, fun h ↦ ?_⟩
  have := lift hk h e
  exact of_embedding IsEmbedding.subtypeVal

/-- In particular these properties agree on the group itself. -/
theorem group_iff (ho : ∀ x : X, x ≠ r → IsOpen {x})
    (e : ℕ ≃ {x : X // x ≠ r}) (hk : k ≠ .half) :
    Space k (Group e) ↔ Space k X :=
  ⟨fun _ ↦ (dense_iff (e := e) ho dense_univ hk).mp (of_embedding IsEmbedding.subtypeVal),
    fun h ↦ lift hk h e⟩

end TopologyByExample.Alpha.Leading
