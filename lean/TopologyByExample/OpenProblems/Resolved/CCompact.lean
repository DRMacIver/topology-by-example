/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.QagtPartQ1
import Mathlib.Topology.Order.Compact

/-!
# `C`-compact sets in products with a compact factor

If `K` is a compact subset of `X` and `D` is `C`-compact in `Z`, then `K × D` is `C`-compact in
`X × Z`. There are also two criteria by which a set is seen not to be `C`-compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CCompact

open QagtPartQ1

variable {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]

/-- Continuous real functions are bounded on a `C`-compact set. -/
public theorem exists_bound {C : Set X} (hC : IsCCompactSubset C) {g : X → ℝ}
    (hg : Continuous g) : ∃ M : ℕ, ∀ x ∈ C, |g x| ≤ M := by
  obtain ⟨M, hM⟩ := (hC ⟨g, hg⟩).isBounded.exists_norm_le
  obtain ⟨n, hn⟩ := exists_nat_ge M
  exact ⟨n, fun x hx ↦ (hM _ ⟨x, hx, rfl⟩).trans hn⟩

/-- A continuous real function that takes arbitrarily small values on a `C`-compact set has a zero
in the set. -/
public theorem exists_zero {C : Set X} (hC : IsCCompactSubset C) {g : X → ℝ} (hg : Continuous g)
    (h : ∀ ε > 0, ∃ x ∈ C, |g x| < ε) : ∃ x ∈ C, g x = 0 := by
  have h0 : (0 : ℝ) ∈ closure (g '' C) := by
    refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
    obtain ⟨x, hx, hxε⟩ := h ε hε
    exact ⟨g x, ⟨x, hx, rfl⟩, by simpa [Real.dist_eq] using hxε⟩
  have hcl : IsClosed (g '' C) := (hC ⟨g, hg⟩).isClosed
  rw [hcl.closure_eq] at h0
  exact h0

/-- The product of a compact set and a `C`-compact set is `C`-compact. -/
public theorem isCompact_image {K : Set X} (hK : IsCompact K) {D : Set Z}
    (hD : IsCCompactSubset D) (f : C(X × Z, ℝ)) : IsCompact (f '' (K ×ˢ D)) := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · simp
  have hbdd (g : X → ℝ) (hg : Continuous g) : BddAbove (g '' K) ∧ BddBelow (g '' K) :=
    ⟨(hK.image hg).bddAbove, (hK.image hg).bddBelow⟩
  refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
  · refine isClosed_of_closure_subset fun c hc ↦ ?_
    have hm : Continuous fun z ↦ sInf ((fun x ↦ |f (x, z) - c|) '' K) :=
      hK.continuous_sInf (f := fun z x ↦ |f (x, z) - c|) (by fun_prop)
    obtain ⟨z, hz, hz0⟩ := exists_zero hD hm fun ε hε ↦ by
      obtain ⟨_, ⟨⟨x, z⟩, hxz, rfl⟩, hd⟩ := Metric.mem_closure_iff.mp hc ε hε
      refine ⟨z, hxz.2, ?_⟩
      have h0 : 0 ≤ sInf ((fun x ↦ |f (x, z) - c|) '' K) :=
        Real.sInf_nonneg (by rintro _ ⟨x, -, rfl⟩; exact abs_nonneg _)
      rw [abs_of_nonneg h0]
      refine (csInf_le (hbdd (fun x ↦ |f (x, z) - c|) (by fun_prop)).2 ⟨x, hxz.1, rfl⟩).trans_lt ?_
      rwa [dist_comm, Real.dist_eq] at hd
    obtain ⟨x, hx, hx0⟩ := (hK.image (f := fun x ↦ |f (x, z) - c|) (by fun_prop)).sInf_mem
      (hne.image _)
    refine ⟨(x, z), ⟨hx, hz⟩, ?_⟩
    have hx1 : |f (x, z) - c| = 0 := hx0.trans hz0
    exact sub_eq_zero.mp (abs_eq_zero.mp hx1)
  · have hm : Continuous fun z ↦ sSup ((fun x ↦ |f (x, z)|) '' K) :=
      hK.continuous_sSup (f := fun z x ↦ |f (x, z)|) (by fun_prop)
    obtain ⟨M, hM⟩ := exists_bound hD hm
    refine isBounded_iff_forall_norm_le.mpr ⟨M, ?_⟩
    rintro _ ⟨⟨x, z⟩, hxz, rfl⟩
    refine (le_csSup (hbdd (fun x ↦ |f (x, z)|) (by fun_prop)).1 ⟨x, hxz.1, rfl⟩).trans ?_
    exact (le_abs_self _).trans (hM z hxz.2)

end TopologyByExample.OpenProblems.Resolved.CCompact
