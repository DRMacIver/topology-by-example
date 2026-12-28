/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.Resolved.ExtentOmega
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Connected regular Lindelöf spaces are resolvable

Closed discrete subsets of a Lindelöf space are countable. A nonempty open subset of an infinite
connected `T₁` Lindelöf regular space is uncountable, because the space is normal and a continuous
real-valued function that vanishes outside the open set and is not zero takes an interval of values.
By the theorem of Juhász, Soukup and Szentmiklóssy on regular spaces of small extent, the space has
infinitely many pairwise disjoint dense subsets.

## References

* I. Juhász, L. Soukup, Z. Szentmiklóssy, *Regular spaces of small extent are ω-resolvable*,
  Fund. Math. 228 (2015), 27–46, Theorem 3.1.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LindelofResolvable

/-- Nonempty open subsets of a connected normal `T₁` space with at least two points are
uncountable. -/
theorem not_countable_of_isOpen {X : Type} [TopologicalSpace X] [T1Space X] [NormalSpace X]
    [ConnectedSpace X] [Nontrivial X] {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    ¬ U.Countable := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := exists_ne x
  intro hc
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
    (hU.isClosed_compl.union (isClosed_singleton (x := y))) (isClosed_singleton (x := x)) (by
      rw [disjoint_singleton_right]
      rintro (h | h)
      exacts [h hx, hy h.symm])
  have hsub : Ioc (0 : ℝ) 1 ⊆ f '' U := by
    intro r hr
    obtain ⟨z, hz⟩ := mem_range_of_exists_le_of_exists_ge f.continuous
      ⟨y, (hf0 (Or.inr rfl)).trans_le hr.1.le⟩ ⟨x, hr.2.trans_eq (hf1 rfl).symm⟩
    refine ⟨z, ?_, hz⟩
    by_contra hzU
    exact hr.1.ne ((hf0 (Or.inl hzU)).symm.trans hz)
  exact (Cardinal.Real.Ioc_countable_iff.mp ((hc.image f).mono hsub)).not_gt one_pos

/-- There is no infinite regular `T₁` connected Lindelöf irresolvable space. -/
theorem op2664 : ¬ GeneralAndOrdered.PavlovConnectedLindelofIrresolvable := by
  rintro ⟨X, _, _, _, _, _, _, hres⟩
  have h : OmegaResolvableSpace X := ExtentResolvability.op11743 X
    (StrictExtent.strict_iff.mpr ⟨ℵ₀, le_rfl, fun D hD hd ↦ ?_, fun U hU hne ↦ ?_⟩)
  · obtain ⟨A, B, h⟩ := h.resolvable
    exact hres ⟨A, B, h⟩
  · rw [le_aleph0_iff_set_countable]
    have := isLindelof_iff_lindelofSpace.mp hD.isLindelof
    have := hd.to_subtype
    exact countable_coe_iff.mp countable_of_Lindelof_of_discrete
  · by_contra! hle
    exact not_countable_of_isOpen hU hne (le_aleph0_iff_set_countable.mp hle)

end TopologyByExample.OpenProblems.Resolved.LindelofResolvable
