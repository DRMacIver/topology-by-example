/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchHereditary

/-!
# The recursion and projection properties together

Collect the simultaneous avoidance, patch recursion and coordinate
statements for the construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Topology BernsteinRecursion

/-- Two fresh codes per stage with global distinctness and avoidance. -/
theorem schedule :
    Function.Injective apex ∧ Function.Injective reserve ∧
    Disjoint (range apex) (range reserve) ∧
    (∀ d, ¬(listing d).target.Countable → apex d ∈ (listing d).target) ∧
    ∀ d e, d ≤ e → ∀ n i, (listing d n i).1.1 ≠ apex e ∧
      (listing d n i).1.1 ≠ reserve e := by
  refine ⟨apex_injective, reserve_injective, disjoint_ranges candidates candidates_size,
    fun _ h ↦ apex_mem h, fun d e h n i ↦ ?_⟩
  exact ⟨fun he ↦ (earlier n i he).not_ge h, fun he ↦
    (pairs_spec candidates candidates_size e).2.1.2 ⟨(⟨d, h⟩, n, i), he⟩⟩

/-- The well-founded equations define a system of paired patches. -/
theorem Forest.construct (T : Forest) :
    ∃ M : System,
      (∀ x : Point, T.branch x.1 = none → M.patch x = {x}) ∧
      ∀ (x : Point) (q : Branch), T.branch x.1 = some q →
        M.patch x = insert x
          (⋃ n, M.patch (q.child (x.2, n)) ∩ Prod.fst ⁻¹' q.block (x.2, n)) :=
  ⟨T.system, fun _ h ↦ T.singleton h, fun _ _ h ↦ T.decompose h⟩

/-- The cut bases and relative code embeddings, with clopenness. -/
theorem System.coordinates (M : System) :
    T2Space M.Space ∧ Continuous M.code ∧
    ∀ a : Point, (𝓝 (M.point a)).HasBasis (fun _ ↦ True) (M.cut a) ∧
      IsClosedEmbedding (fun x : M.sheet a ↦ M.code x.val) ∧ IsCompact (M.sheet a) ∧
      IsClopen (M.sheet a) ∧ ∀ n, IsClopen (M.cut a n) :=
  ⟨inferInstance, M.continuous_code, fun a ↦
    ⟨M.basis a, M.sheet_embedding a, M.sheet_compact a, M.sheet_clopen a,
      fun n ↦ ⟨(M.cut_compact a n).isClosed, M.open_cut a n⟩⟩⟩

end TopologyByExample.TwinPatches
