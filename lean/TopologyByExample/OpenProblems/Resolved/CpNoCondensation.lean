/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpOmegaDual
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# A connected space cannot condense onto a nontrivial Tychonoff P-space

A continuous real-valued function separating two points of the target
has a clopen zero set. Its inverse image would disconnect the domain.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.CpConnected

public theorem no_condensation (X : Type) [TopologicalSpace X] [PreconnectedSpace X]
    [Nontrivial X] : ¬ ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      T35Space Y ∧ IsPSpace Y ∧ Continuous f ∧ Function.Bijective f := by
  rintro ⟨Y, t, f, hY, hp, hf, hinj, -⟩
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨u, hu, hx, hy⟩ := CompletelyRegularSpace.completely_regular (f x) {f y}
    isClosed_singleton (hinj.ne hxy)
  have h1 : u (f y) = 1 := hy (mem_singleton _)
  have h0 : IsClopen (u ⁻¹' {0}) := by
    refine ⟨isClosed_singleton.preimage hu, ?_⟩
    have hg : IsGδ (u ⁻¹' {0}) := isClosed_singleton.isGδ.preimage hu
    obtain ⟨V, hv, he⟩ := hg.eq_iInter_nat
    rw [he]
    exact hp V hv
  have hall := (h0.preimage hf).eq_univ ⟨x, hx⟩
  have hzero : u (f y) = 0 := (Set.ext_iff.mp hall y).mpr (mem_univ y)
  exact zero_ne_one (hzero.symm.trans h1)

end TopologyByExample.OpenProblems.Resolved.CpConnected
