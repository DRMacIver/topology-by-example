/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
import TopologyByExample.Theorems.NoetherianDispersion
import Mathlib.Topology.Separation.Connected

/-!
# Dispersion sets in spaces with no infinite discrete subspace

The totally disconnected complement of a dispersion set is T₁, so the
absence of infinite discrete subspaces makes the complement Noetherian.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [NoInfiniteDiscreteSubspace X]

/-- Every totally disconnected subspace is finite. In particular, every dispersion set
has finite complement. -/
theorem IsTotallyDisconnected.finite_of_noInfiniteDiscreteSubspace {s : Set X}
    (hs : IsTotallyDisconnected s) : s.Finite := by
  have : TotallyDisconnectedSpace s := totallyDisconnectedSpace_subtype_iff.mpr hs
  have : NoInfiniteDiscreteSubspace s := NoInfiniteDiscreteSubspace.of_embedding
    IsEmbedding.subtypeVal
  have : NoetherianSpace s := NoInfiniteDiscreteSubspace.noetherian
  rw [← finite_coe_iff, ← finite_univ_iff]
  exact IsTotallyDisconnected.finite_of_noetherianSpace
    TotallyDisconnectedSpace.isTotallyDisconnected_univ

/-- A dispersion point and its finite complement exhaust the space. -/
theorem HasDispersionPoint.finite_of_noInfiniteDiscreteSubspace [HasDispersionPoint X] :
    Finite X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  rw [← finite_univ_iff, ← union_compl_self ({p} : Set X)]
  exact (finite_singleton p).union (IsTotallyDisconnected.finite_of_noInfiniteDiscreteSubspace hp)

/-- A countable dispersion set leaves only finitely many points. -/
theorem HasCountableDispersionSet.countable_of_noInfiniteDiscreteSubspace
    [HasCountableDispersionSet X] : Countable X := by
  obtain ⟨D, hd, hs⟩ := HasCountableDispersionSet.exists_set (X := X)
  rw [← countable_univ_iff, ← union_compl_self D]
  exact hd.union (IsTotallyDisconnected.finite_of_noInfiniteDiscreteSubspace hs).countable

end TopologyByExample
