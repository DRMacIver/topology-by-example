/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CosetRing
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.MetricSpace.Polish

/-!
# A discrete direct sum of binary groups

The coefficient rows and the moment tracks both have this form. The
entire row or track carries the discrete topology. For countable indices
the resulting group is Polish.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- A discrete group of finitely supported binary functions. -/
def DiscreteSum (ι : Type) := ι →₀ Scalar

namespace DiscreteSum

variable {ι : Type}

instance : AddCommGroup (DiscreteSum ι) := inferInstanceAs (AddCommGroup (ι →₀ Scalar))
instance [Countable ι] : Countable (DiscreteSum ι) := inferInstanceAs (Countable (ι →₀ Scalar))
instance : TopologicalSpace (DiscreteSum ι) := ⊥
instance : DiscreteTopology (DiscreteSum ι) := ⟨rfl⟩

/-- Read one coordinate of the discrete sum. -/
def atIndex (i : ι) : DiscreteSum ι →+ Scalar where
  toFun f := (show ι →₀ Scalar from f) i
  map_zero' := rfl
  map_add' _ _ := rfl

@[ext] theorem ext {a b : DiscreteSum ι} (h : ∀ i, atIndex i a = atIndex i b) :
    a = b := Finsupp.ext h

/-- Assemble the discrete data from a function with finite support. -/
def pack (a : ι → Scalar) (h : (support a).Finite) : DiscreteSum ι :=
  Finsupp.ofSupportFinite a h

theorem atIndex_pack (a : ι → Scalar) (h : (support a).Finite) (i : ι) :
    atIndex i (pack a h) = a i := rfl

theorem finite (x : DiscreteSum ι) : {i | atIndex i x ≠ 0}.Finite :=
  (show ι →₀ Scalar from x).support.finite_toSet.subset
    (fun _ h ↦ Finsupp.mem_support_iff.mpr h)

theorem continuous_atIndex (i : ι) : Continuous (atIndex i) :=
  continuous_of_discreteTopology

end DiscreteSum

end Moment

end TopologyByExample.ConnectedCuts.Boolean
