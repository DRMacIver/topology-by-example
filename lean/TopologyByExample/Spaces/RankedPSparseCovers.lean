/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPDegree
public import TopologyByExample.Spaces.RankedPCylinders

/-!
# Continuum-sized subcovers of the sparse mode

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open OpenProblems

theorem sparse_covers (A : Type) : CoverBound (Space A .sparse) 𝔠 := by
  intro ι U ho hc
  obtain ⟨M, hm, h⟩ := reflected_cylinders U ho hc
  have hp := parts_le hm
  let T := {t : bounds M × parts M × parts M |
    ∃ i, Refines U t.1.val t.2.1.val t.2.2.val i}
  have hT : #T ≤ 𝔠 := by
    apply (mk_set_le T).trans
    simp only [mk_prod, lift_id]
    exact (mul_le_mul' (bounds_le hm)
      ((mul_le_mul' hp hp).trans_eq (mul_eq_self aleph0_le_continuum))).trans_eq
        (mul_eq_self aleph0_le_continuum)
  choose i hi using fun t : T ↦ t.property
  refine ⟨range i, mk_range_le.trans hT, ?_⟩
  rintro ⟨_, a, ha, rfl⟩
  obtain ⟨r, hr, P, hP, N, hN, hle, hsub, hmiss, hex⟩ := h a ha
  let t : T := ⟨(⟨r, hr⟩, ⟨P, hP⟩, ⟨N, hN⟩), hex⟩
  exact ⟨i t, mem_range_self _, hi t a ha hle hsub hmiss⟩

theorem sparse_degree_le (A : Type) : topLindelofDegree (Space A .sparse) ≤ 𝔠 :=
  coverBound_iff.mp (sparse_covers A)

end TopologyByExample.RankedP
