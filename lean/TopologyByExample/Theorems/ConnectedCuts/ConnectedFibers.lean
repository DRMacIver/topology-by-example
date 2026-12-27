/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ComponentIncidence
public import TopologyByExample.Theorems.ConnectedCuts.ProjectiveFinite

/-!
# Projective bounds on connected fibers

A fiber is preconnected when any two points belonging to it are in
one component. Universally quantifying over pairs preserves the second
projective level. Nonemptiness adds an analytic condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open MeasureTheory DescriptiveSetTheory

variable {X : Type} {Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

theorem preconnected_iff_pairs (S : Set X) :
    IsPreconnected S ↔ ∀ p : X × X, (p.1 ∈ S ∧ p.2 ∈ S) → p.2 ∈ connectedComponentIn S p.1 := by
  constructor
  · intro h p hp
    rw [h.connectedComponentIn hp.1]
    exact hp.2
  intro h
  rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isPreconnected_empty
  have he : S = connectedComponentIn S x := Subset.antisymm
    (fun y hy ↦ h (x, y) ⟨hx, hy⟩) (connectedComponentIn_subset S x)
  rw [he]
  exact isPreconnected_connectedComponentIn

variable [PolishSpace X] [PolishSpace Z] {Y : Z → Set X}

theorem preconnected_fibers (hY : BorelFamily Y) : Pi12 {z | IsPreconnected (Y z)} := by
  let T := {p : Z × X × X | p.2.1 ∈ Y p.1 ∧ p.2.2 ∈ Y p.1}
  let U := {p : Z × X × X | p.2.2 ∈ connectedComponentIn (Y p.1) p.2.1}
  have h : BorelFamily (fun p : Z × X × X ↦ Y p.1) := hY.comp continuous_fst
  have ht : MeasurableSet[borel (Z × X × X)] T :=
    (h.at_point (continuous_fst.comp continuous_snd)).inter
      (h.at_point (continuous_snd.comp continuous_snd))
  have he : {z | IsPreconnected (Y z)} = {z | ∀ p : X × X, (z, p) ∈ Tᶜ ∪ U} := by
    ext z
    simp only [mem_ofPred_eq, preconnected_iff_pairs, mem_union, mem_compl_iff, T, U,
      imp_iff_not_or]
  rw [he]
  exact ((Pi12.of_borel ht.compl).union (component_relation hY)).forall

theorem nonempty_fibers (hY : BorelFamily Y) : AnalyticSet {z | (Y z).Nonempty} := by
  let A := {p : Z × X | p.2 ∈ Y p.1}
  have he : {z | (Y z).Nonempty} = Prod.fst '' A := by
    ext z
    simp [A, Set.Nonempty]
  have ha : AnalyticSet A := by
    have hm : MeasurableSet[borel (Z × X)] A := hY
    simpa only [compl_compl] using borel_coanalytic hm.compl
  rw [he]
  exact ha.image_of_continuous continuous_fst

theorem connected_fibers (hY : BorelFamily Y) : Pi12 {z | IsConnected (Y z)} :=
  (Pi12.of_analytic (nonempty_fibers hY)).inter (preconnected_fibers hY)

end Components

end TopologyByExample.ConnectedCuts
