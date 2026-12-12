/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Choose
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Classes
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Split
public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Uniform

/-!
# Rational homology and covering dimension

Apply the approximation to the identity map. Arbitrary representatives
can be subdivided until they are small, so the approximating operator
surjects onto homology after projection. It uses finitely many simplices
in each degree and is zero on small chains above the dimension bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology Convexity
open scoped unitInterval

namespace TopologyByExample.Lefschetz

open Metric

variable {X : Type*} [MetricSpace X] [CompactSpace X] {d : ℕ}

omit [CompactSpace X] in
theorem empty_homology [IsEmpty X] (n : ℕ) :
    Subsingleton (SingularHomology ℚ X n) := by
  obtain ⟨A⟩ := exists_retraction X
  constructor
  intro a b
  have h : A.rep n a = A.rep n b := by
    ext s
    exact isEmptyElim (s (.single 0))
  exact Function.LeftInverse.injective (A.proj_rep n) h

/-- For a compact locally contractible metric space of covering dimension at most d,
rational homology is finite-dimensional and vanishes in degrees greater than d. -/
theorem finite_homology (lc : LocallyContractibleSpace X) (hd : CoveringDimLe X d) (n : ℕ) :
    Module.Finite ℚ (SingularHomology ℚ X n) ∧
      (d < n → Subsingleton (SingularHomology ℚ X n)) := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    have := empty_homology (X := X) n
    exact ⟨inferInstance, fun _ ↦ this⟩
  | inr hne =>
    obtain ⟨A⟩ := exists_retraction X
    obtain ⟨m, P, r, δ, hδ, _, h, ho, hf⟩ :=
      choose_scheme lc (.id X) hd (le_max_left d (n + 1)) zero_lt_one
    have surj (z : SingularHomology ℚ X n) :
        ∃ c : Ch X n, (∀ s ∈ c.support, ∃ x, range s ⊆ ball x δ) ∧
          A.proj n (P.approx n c) = z := by
      obtain ⟨k, hk⟩ := (eventually_small_on hδ (A.rep n z).support).exists
      have hs := hk (A.rep n z) Finset.Subset.rfl
      refine ⟨_, hs, ?_⟩
      have hz := A.approx_class h hf n (by omega) k z hs
      rw [singularHomologyMap_id] at hz
      exact hz
    constructor
    · obtain ⟨t, ht⟩ := P.finite_approx n
      apply Module.Finite.of_fg_top
      refine Submodule.fg_def.mpr ⟨_, t.finite_toSet.image (fun s ↦ A.proj n (vec s)), ?_⟩
      apply Submodule.eq_top_iff'.mpr
      intro z
      obtain ⟨c, _, hc⟩ := surj z
      rw [← hc, expand (P.approx n c), map_sum]
      apply Submodule.sum_mem
      intro s hs
      rw [map_smul]
      exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨s, ht c hs, rfl⟩)
    · intro hn
      cases n with
      | zero => omega
      | succ j =>
        have hz (z : SingularHomology ℚ X (j + 1)) : z = 0 := by
          obtain ⟨c, hs, hc⟩ := surj z
          have hzero : P.approx (j + 1) c = 0 := by
            apply eq_on_support (P.approx (j + 1)) 0 (c := c)
            intro s hsc
            obtain ⟨x, hx⟩ := hs s hsc
            rw [P.approx_succ, P.boundary_zero j s, map_zero, LinearMap.zero_apply]
            rw [← ncard_coe_finset]
            exact (ncard_le_ncard (Control.nearby hx)).trans ((ho x).trans hn)
          rw [← hc, hzero, map_zero]
        exact ⟨fun a b ↦ (hz a).trans (hz b).symm⟩

end TopologyByExample.Lefschetz
