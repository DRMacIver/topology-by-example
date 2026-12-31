/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin007
public import Mathlib.Analysis.Real.Cardinality

/-!
# Disjoint countably closed dense sets in a separable cube

Use one block of continuum many coordinates for each integer.
Countable changes cannot turn the characteristic function of
one block into that of another.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

namespace Tails

/-- The cube is indexed by countably many blocks of real coordinates. -/
abbrev Cube := (ℕ × ℝ) → Bool

/-- A countable dense sequence exists by the separable product theorem. -/
theorem separable : SeparableSpace Cube := by
  have hk : #(ℕ × ℝ) ≤ #(ℕ → Bool) := by
    rw [mk_prod,lift_id,lift_id,mk_nat,mk_real,mk_arrow,mk_bool,lift_id,lift_id,
      mk_nat,aleph0_mul_continuum]
    exact le_rfl
  let e : ℕ × ℝ ↪ (ℕ → Bool) := hk.some
  exact OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective

/-- The characteristic function of a single block. -/
def pattern (i : ℕ) (t : ℕ × ℝ) : Bool := decide (t.1 = i)

/-- The corresponding Σ-product. -/
def tail (i : ℕ) : Set Cube := {x | {t | x t ≠ pattern i t}.Countable}

/-- Different blocks give disjoint Σ-products. -/
theorem disjoint : Pairwise fun i j ↦ Disjoint (tail i) (tail j) := by
  intro i j hij
  refine disjoint_left.mpr fun x hi hj ↦ ?_
  let f (r : ℝ) := (i,r)
  have hf : Injective f := fun _ _ h ↦ congrArg Prod.snd h
  have hc : (univ : Set ℝ).Countable := by
    have h := (show {t | x t ≠ pattern i t}.Countable from hi).union hj
    refine (h.preimage hf).mono fun r _ ↦ ?_
    by_cases e : x (f r) = pattern i (f r)
    · exact Or.inr (fun he ↦ by simpa [f,pattern,hij] using e.symm.trans he)
    exact Or.inl e
  exact not_countable (countable_univ_iff.mp hc)

/-- Finite changes of the pattern suffice for density. -/
theorem dense (i : ℕ) : Dense (tail i) := by
  refine dense_iff_inter_open.mpr fun U hu ⟨x,hx⟩ ↦ ?_
  obtain ⟨F,u,ho,hs⟩ := isOpen_pi_iff.mp hu x hx
  let y : Cube := fun t ↦ if t ∈ F then x t else pattern i t
  refine ⟨y,hs (fun t ht ↦ ?_),?_⟩
  · rw [show y t = x t from ite_eq_left ht]
    exact (ho t ht).2
  refine F.finite_toSet.countable.mono fun t ht ↦ by_contra fun hn ↦ ?_
  exact ht (ite_eq_right hn)

/-- The closure of a countable subset stays in its Σ-product. -/
theorem countably_closed (i : ℕ) {S : Set Cube} (hs : S ⊆ tail i) (hc : S.Countable) :
    closure S ⊆ tail i := by
  let B := ⋃ x ∈ S, {t | x t ≠ pattern i t}
  have hb : B.Countable := hc.biUnion fun x hx ↦ hs hx
  refine fun x hx ↦ hb.mono fun t ht ↦ by_contra fun hn ↦ ?_
  have hm : S ⊆ (fun y : Cube ↦ y t) ⁻¹' {pattern i t} := by
    exact fun y hy ↦ by_contra fun h ↦ hn (mem_iUnion₂.mpr ⟨y,hy,h⟩)
  exact ht (closure_minimal hm (isClosed_singleton.preimage (continuous_apply t)) hx)

end Tails

end TopologyByExample.SpreadClosure
