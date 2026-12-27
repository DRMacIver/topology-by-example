/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ConnectedFibers
public import TopologyByExample.Theorems.ConnectedCuts.WitnessPair

/-!
# Nonsmall fibers with a common countable core

Taking two distinct points of the countable core is a countable choice.
Testing every single-point deletion is universal quantification over
the ambient Polish space. Both operations preserve the Π¹₂ bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace Components

open MeasureTheory DescriptiveSetTheory
open Conj5Restoration

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
  [PolishSpace X] [PolishSpace Z] {Y : Z → Set X} {D : Set X}

theorem witness_pair_pi12 (hY : BorelFamily Y) (hD : D.Countable) :
    Pi12 {z | WitnessPair D (Y z)} := by
  have := hD.to_subtype
  let I := {p : D × D // p.1 ≠ p.2}
  let P := fun i : I ↦ {z | i.val.2.val ∈ connectedComponentIn (Y z) i.val.1.val}
  have he : {z | WitnessPair D (Y z)} = ⋃ i, P i := by
    ext z
    constructor
    · rintro ⟨x, y, hn, hy⟩
      exact mem_iUnion.mpr ⟨⟨(x, y), hn⟩, hy⟩
    intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact ⟨i.val.1, i.val.2, i.property, hi⟩
  rw [he]
  exact Pi12.iUnion fun i ↦ component_incidence hY continuous_const continuous_const

omit [PolishSpace Z] in
theorem BorelFamily.punctures (hY : BorelFamily Y) :
    BorelFamily (fun p : Z × X ↦ Y p.1 \ {p.2}) := by
  have he : IsClosed {z : (Z × X) × X | z.2 = z.1.2} :=
    isClosed_eq continuous_snd (continuous_snd.comp continuous_fst)
  exact MeasurableSet.inter (hY.comp (show Continuous (Prod.fst : Z × X → Z) from
    continuous_fst)) (borel_closed he).compl

theorem nonsmall_pi12 [BiconnectedSpace X] (hY : BorelFamily Y) (hD : D.Countable)
    (ht : ∀ z, IsTotallyDisconnected (Y z \ D)) :
    Pi12 {z | ¬ Conj5Restoration.Small (Y z)} := by
  have he : {z | ¬ Conj5Restoration.Small (Y z)} =
      {z | WitnessPair D (Y z)} ∩ {z | ∀ x, WitnessPair D (Y z \ {x})} := by
    ext z
    exact not_small_iff_pairs (ht z)
  rw [he]
  exact (witness_pair_pi12 hY hD).inter (witness_pair_pi12 hY.punctures hD).forall

end Components

end TopologyByExample.ConnectedCuts
