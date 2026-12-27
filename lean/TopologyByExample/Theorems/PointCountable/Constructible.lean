/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Basis
public import TopologyByExample.Theorems.Approachability.Constructible
public import TopologyByExample.Cardinals.GchBaseConsistency

/-!
# Weakly uniform bases under constructibility

The argument uses the weak approachability of the constructible universe
at successors of singular cardinals of countable cofinality. It also applies
when nonisolated points are merely limits of countable sets of other points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PointCountable

open Set
open Forcing TopologicalSpace Cardinal

/-- The pairwise finite-intersection case of the thinning theorem of Balogh,
Davis, Just, Shelah and Szeptycki in the constructible universe. -/
theorem thin_constructible (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0})
    {I B : Type} {A : I → Set B} (h : ∀ ⦃x y⦄, x ≠ y → (A x ∩ A y).Finite) :
    CanThin A := by
  have hg := Cardinals.gchIn_univ_iff.mp (gchIn_of_satisfies_axL hL)
  apply of_square
  refine PointCountable.of_gch hg ?_ (square_rows h)
  intro μ hm hc _
  exact Approachability.weak_approach
    ((satisfies_axL_iff TransitiveModel.trans (mem_univ _)).mp hL) (hg ℵ₀ le_rfl) hm.le hc

variable {X : Type} [TopologicalSpace X] [T1Space X] {B : Set (Set X)}

/-- Under constructibility, the weakly uniform base can be modified to a
point-countable one without a cardinality bound on the isolated part. -/
theorem of_constructible (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0})
    (hb : IsTopologicalBasis B) (hw : WeaklyUniform B) (hc : CountableAccumulation X) :
    HasPointCountableBase X :=
  of_thinning hb hw hc (thin_constructible hL (isolated_finite hw))

theorem of_firstCountable [FirstCountableTopology X]
    (hL : Satisfies (Set.univ : Set ZFSet.{0}) axL.{0})
    (hb : IsTopologicalBasis B) (hw : WeaklyUniform B) : HasPointCountableBase X :=
  of_constructible hL hb hw of_frechet

end TopologyByExample.PointCountable
