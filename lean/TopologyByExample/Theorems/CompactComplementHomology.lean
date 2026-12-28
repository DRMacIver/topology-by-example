/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CwManifoldConvex
import all TopologyByExample.Theorems.CwManifoldConvex
import all TopologyByExample.Theorems.CwManifoldCycles

/-!
# High homology of complements of Euclidean compacta

A cycle outside a compact set still misses a finite union of small closed
balls covering the set. Above the dimension of the surrounding sphere,
Mayer–Vietoris already kills the cycle in the complement of that union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

namespace LocalModels.Fundamental

universe u

/-- The complement of a compact set in dimension `n + 1 ≥ 2` has no homology with
field coefficients in degrees greater than `n`. -/
theorem euclidean_higher (F : Type) [Field F] {n m : ℕ}
    {K : Set (ULift.{u} (Fin (n + 1) → ℝ))} (hn : 1 ≤ n) (hk : IsCompact K) (hm : n < m) :
    Subsingleton (SingularHomology F (Kᶜ : Set _) m) := by
  let h := convexBasis.{u} F hn
  refine subsingleton_of_forall_eq 0 fun z ↦ ?_
  obtain ⟨L, hL, e, w, hw⟩ := h.approx (A := K) (j := m) hk (subset_univ _) z
  have hd := Hull.drop hL
  have hz : w = 0 := (hd.higher h.compact h.inter
    (fun B hb ↦ (h.basic B hb).1) m hm).elim _ _
  exact hw.symm.trans ((congrArg (res e m) hz).trans (map_zero _))

end LocalModels.Fundamental

end TopologyByExample
