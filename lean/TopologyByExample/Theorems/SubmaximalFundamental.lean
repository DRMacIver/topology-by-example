/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubmaximalFiniteImage
public import TopologyByExample.Theorems.OrderGraphFundamental
import TopologyByExample.Theorems.DomainTheoryCore
import Mathlib.Tactic.TypeStar

/-!
# Fundamental groups of submaximal spaces

The Alexandrov topology of the specialisation order retains all paths
and their homotopies. The order has height at most one, giving freeness
of the fundamental groups without separation or finiteness assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology WithUpperSet
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Under the T₁⁄₂ axiom no three distinct specialisations form a chain. -/
theorem THalfSpace.height [T0Space X] (h : THalfSpace X) :
    let _ := specializationOrder X
    FinitePoset.HeightAtMostOne X := by
  let := specializationOrder X
  change FinitePoset.HeightAtMostOne X
  intro a b c hab hbc
  rcases h b with ho | hc
  · exact hbc.ne.symm ((show c ⤳ b from hbc.le).mem_open ho rfl)
  exact hab.ne ((show b ⤳ a from hab.le).mem_closed hc rfl)

namespace SubmaximalSpace

/-- The fundamental group at every point of a submaximal space is free. -/
theorem free_fundamentalGroup (h : SubmaximalSpace X) (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  have : TDSpace X := h.tHalf.td
  have : T0Space X := t0Space_of_tdSpace
  let := specializationOrder X
  let d : C(WithUpperSet X, X) := ⟨ofUpperSet, continuous_def.mpr fun U hu ↦
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ha ↦
      (show ofUpperSet b ⤳ ofUpperSet a from hab).mem_open hu ha⟩
  have hlift {P : Type} [TopologicalSpace P] [CompactSpace P] [LocallyConnectedSpace P]
      (f : C(P, X)) : Continuous (toUpperSet ∘ f) := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
    have hn := (h.isOpen_specializes f (f p)).mem_nhds
      (show p ∈ {q | f q ⤳ f p} from specializes_rfl)
    exact Filter.mem_of_superset hn fun q hq ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu (show toUpperSet (f p) ≤
        toUpperSet (f q) from hq) hp
  let y := toUpperSet x
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hh (p q : Path y y)
      (H : Path.Homotopy (p.map d.continuous) (q.map d.continuous)) : p.Homotopic q := by
    exact ⟨{
      toFun z := toUpperSet (H z)
      continuous_toFun := hlift H.toHomotopy.toContinuousMap
      map_zero_left := fun t ↦ congrArg toUpperSet (H.map_zero_left t)
      map_one_left := fun t ↦ congrArg toUpperSet (H.map_one_left t)
      prop' := fun t s hs ↦ congrArg toUpperSet (H.prop t s hs) }⟩
  have hbij : Function.Bijective (FundamentalGroup.map d y) := by
    constructor
    · rintro ⟨p⟩ ⟨q⟩
      refine Quotient.inductionOn₂ p q fun a b he ↦ ?_
      obtain ⟨H⟩ : (a.map d.continuous).Homotopic (b.map d.continuous) :=
        Quotient.exact (congrArg CategoryTheory.End.asHom he)
      exact congrArg CategoryTheory.End.of (Quotient.sound (hh a b H))
    rintro ⟨p⟩
    refine Quotient.inductionOn p fun a ↦ ?_
    let q : Path y y :=
      { toFun t := toUpperSet (a t)
        continuous_toFun := hlift a.toContinuousMap
        source' := congrArg toUpperSet a.source
        target' := congrArg toUpperSet a.target }
    exact ⟨FundamentalGroup.fromPath ⟦q⟧, rfl⟩
  have := FinitePoset.free_fundamentalGroup h.tHalf.height x
  exact IsFreeGroup.ofMulEquiv (MulEquiv.ofBijective _ hbij)

/-- A submaximal space has torsion-free fundamental groups. -/
theorem torsionFree_fundamentalGroup (h : SubmaximalSpace X) :
    TorsionFreeFundamentalGroupSpace X :=
  FinitePoset.torsionFreeFundamentalGroup_of_freeFundamentalGroup h.free_fundamentalGroup

end SubmaximalSpace

end TopologyByExample
