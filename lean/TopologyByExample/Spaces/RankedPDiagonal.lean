/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPSparseCovers
public import TopologyByExample.Spaces.RankedPTopology
public import TopologyByExample.Theorems.SparseTwin062

/-!
# A neighbourhood assignment escaping all closed discrete kernels

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

variable {A : Type}

/-- A chosen valid representative of a support in the sparse mode. -/
def rep (x : Space A .sparse) : Label A := x.mem.choose

theorem rep_valid (x : Space A .sparse) : Valid (rep x) := x.mem.choose_spec.1

theorem rep_supp (x : Space A .sparse) : supp (rep x) = x.val := x.mem.choose_spec.2

theorem sparse_closed_discrete {D : Set (Space A .sparse)} (hc : IsClosed D)
    (hd : IsDiscrete D) (b : Label A) (hb : Valid b) : SparseAt (rep '' D) b := by
  let x := point b hb
  obtain ⟨V, hv, hx, hiso⟩ := isolation hc hd x
  obtain ⟨K, hk, hpat⟩ := isOpen_iff.mp hv _ hx
  refine ⟨insert (rep x) K, hk.insert _, ?_⟩
  rintro _ ⟨y, hy, rfl⟩ h
  rw [rep_supp] at h
  exact Or.inl (congrArg rep (hiso y hy (hpat (h.mono (subset_insert _ _)))))

/-- The representatives of a closed discrete set constitute an admissible support. -/
theorem diagonal [Nonempty A] {D : Set (Space A .sparse)} (hc : IsClosed D)
    (hd : IsDiscrete D) : rep '' D ∈ family A .sparse := by
  refine assemble (mk_image_le.trans ((sparse_covers A).discrete hc hd)) ?_
    (sparse_closed_discrete hc hd)
  rintro _ ⟨d, _, rfl⟩
  exact rep_valid d

/-- On the sparse space, the test omitting a point's representative defeats
every closed discrete kernel. -/
theorem not_d_sparse (A : Type) [Nonempty A] :
    ¬VanDouwenDSpace (Space A .sparse) := by
  intro h
  let N (x : Space A .sparse) := {y : Space A .sparse | rep x ∉ y.val}
  have hN (x) : x ∈ N x ∧ IsOpen (N x) := by
    refine ⟨fun hx ↦ ?_, (test_clopen (rep x)).isClosed.isOpen_compl⟩
    have hm : rep x ∈ supp (rep x) := by rwa [rep_supp]
    exact (lt_irrefl _) (((valid_iff _).mp (rep_valid x)).1 _ hm).1
  obtain ⟨D, hc, hd, hcover⟩ := h N hN
  let y : Space A .sparse := ⟨rep '' D, diagonal hc hd⟩
  obtain ⟨x, hx, hm⟩ := mem_iUnion₂.mp (show y ∈ ⋃ x ∈ D, N x by rw [hcover]; trivial)
  exact hm (mem_image_of_mem rep hx)

end TopologyByExample.RankedP
