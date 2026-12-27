/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointArray
public import TopologyByExample.Spaces.IdealPointClosure

/-!
# Sequential obstruction at the distinguished point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.IdealPoint

namespace Ranked

open RankedSupports Copies

/-- A positive countable set avoiding all limits of its sequences at the
distinguished point. -/
theorem witness :
    ∃ A : Set Index, A.Countable ∧ family.star ∈ closure (family.point '' A) ∧
      ¬ ∃ u : ℕ → family.Domain, (∀ i, u i ∈ family.point '' A) ∧
        Tendsto u atTop (𝓝 family.star) := by
  obtain ⟨E⟩ := thin_rows
  refine ⟨⋃ n, E.rows n, countable_iUnion (fun n ↦ family.countable (E.small n)),
    family.accumulates.mpr E.positive, ?_⟩
  rintro ⟨u, hu, ht⟩
  choose x hx he using fun i ↦ hu i
  rw [show u = family.point ∘ x from (funext he).symm] at ht
  have hn := family.converges.mp ht
  have hs (n : ℕ) : (range x ∩ E.rows n).Finite := by
    obtain ⟨m, hm⟩ := eventually_atTop.1 (hn _ (E.small n))
    apply ((finite_Iio m).image x).subset
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, mem_Iio.mpr (lt_of_not_ge fun h ↦ hm j h hj), rfl⟩
  have hp := E.thin (range x) (range_subset_iff.mpr hx) hs
  obtain ⟨i, hi⟩ := (hn _ hp).exists
  exact hi (mem_range_self _)

theorem not_frechet : ¬FrechetUrysohnSpace family.Domain := by
  intro hf
  obtain ⟨A, _, h, hn⟩ := witness
  exact hn (mem_closure_iff_seq_limit.mp h)

/-- The marked labels, by contrast, do approach the extra point. -/
def marks (n : ℕ) : Index := ⟨mark n, mark_valid RankedIdeal.rich n⟩

theorem marks_injective : Injective marks :=
  fun _ _ he ↦ Copies.injective (congrArg Subtype.val he)

theorem tends : Tendsto (family.point ∘ marks) atTop (𝓝 family.star) := by
  apply family.converges.mpr
  rintro A ⟨a, ha, hs⟩
  have hf := Copies.finite RankedIdeal.rich ⟨code a, a, ha, rfl⟩
  have hi : Injective (rangeFactorization mark) :=
    fun _ _ he ↦ Copies.injective (congrArg Subtype.val he)
  have hit := (hf.preimage hi.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at hit
  filter_upwards [hit] with i h
  exact fun he ↦ h ((code_true _ _).mpr (hs _ he))

end Ranked

end TopologyByExample.IdealPoint
