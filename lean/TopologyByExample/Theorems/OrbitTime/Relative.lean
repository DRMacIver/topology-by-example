/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitTime.Escape
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Prescribed increments and prescribed values

Near a set with a uniform escape bound one can integrate arbitrary
continuous functions by finite sums. The result can be freely prescribed
where neither immediate neighbour belongs to the set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.FixedPointIndex.OrbitTime

variable {X : Type*} [TopologicalSpace X] [T4Space X] {K A : Set X}
  {n : ℕ} {f : X ≃ₜ X}

/-- Solve the additive equation with a given continuous increment. -/
theorem Leaves.integrate (h : Leaves f K n) (hk : IsClosed K) (c : C(X, ℝ)) :
    ∃ (U : Set X) (r : C(X, ℝ)), IsOpen U ∧ K ⊆ U ∧ ∀ x ∈ U, r (f x) = r x + c x := by
  obtain ⟨U, b, hu, hU, _, hb, hcut⟩ := h.cutoff hk
  refine ⟨U, ⟨fun x ↦ along f.symm b c n (f.symm x),
    (continuous_along f.symm b.continuous c.continuous n).comp f.symm.continuous⟩, hu, hU,
    fun x hx ↦ ?_⟩
  change along f.symm b c n (f.symm (f x)) = along f.symm b c n (f.symm x) + c x
  rw [f.symm_apply_apply, hcut.symm.sum c x, hb _ hx, one_mul, add_comm]

private theorem plateaus {B : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) :
    ∃ (V W : Set X) (u : C(X, ℝ)), IsOpen V ∧ IsOpen W ∧ A ⊆ V ∧ B ⊆ W ∧
      (∀ x ∈ V, u x = 1) ∧ ∀ x ∈ W, u x = 0 := by
  obtain ⟨V, hv, hv', ht⟩ := normal_exists_closure_subset ha hb.isOpen_compl
    hd.subset_compl_right
  obtain ⟨W, hw, hw', hs⟩ := normal_exists_closure_subset hb isClosed_closure.isOpen_compl
    (fun _ hx hy ↦ ht hy hx)
  obtain ⟨u, hu, hu', -⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
    isClosed_closure (disjoint_left.mpr fun _ hx hy ↦ hs hx hy)
  exact ⟨V, W, u, hv, hw, hv', hw', fun _ hx ↦ hu' (subset_closure hx),
    fun _ hx ↦ hu (subset_closure hx)⟩

/-- Prescribe the primitive near a closed part of the set
which no one-step return enters or leaves. -/
theorem Leaves.relative (h : Leaves f K n) (hk : IsClosed K)
    (ha : IsClosed A) (ha' : A ⊆ K)
    (h₁ : ∀ x ∈ A, f x ∉ K) (h₂ : ∀ x ∈ A, f.symm x ∉ K)
    (c d : C(X, ℝ)) :
    ∃ (U V : Set X) (r : C(X, ℝ)), IsOpen U ∧ IsOpen V ∧ K ⊆ U ∧ A ⊆ V ∧
      (∀ x ∈ U, r (f x) = r x + c x) ∧ EqOn r d V := by
  obtain ⟨S, r, hs, hS, hr⟩ := h.integrate hk c
  let B := f ⁻¹' K ∪ f.symm ⁻¹' K
  have hb : IsClosed B := (hk.preimage f.continuous).union (hk.preimage f.symm.continuous)
  have hd : Disjoint A B := disjoint_left.mpr fun x hx hy ↦ hy.elim (h₁ x hx) (h₂ x hx)
  obtain ⟨V, W, u, hv, hw, hV, hW, hu, hz⟩ := plateaus ha hb hd
  let w := fun x ↦ u x * (d x - r x)
  have hc : Continuous w := u.continuous.mul (d.continuous.sub r.continuous)
  let U := S ∩ (f ⁻¹' W ∩ f.symm ⁻¹' W)
  have ho : IsOpen U := hs.inter ((hw.preimage f.continuous).inter (hw.preimage f.symm.continuous))
  have hU : K ⊆ U := by
    intro x hx
    refine ⟨hS hx, hW (Or.inr ?_), hW (Or.inl ?_)⟩
    · simpa
    · simpa
  have hwz (y : X) (hy : y ∈ W) : w y = 0 := by simp [w, hz _ hy]
  refine ⟨U, V ∩ U, ⟨fun x ↦ r x + w x + w (f.symm x),
    (r.continuous.add hc).add (hc.comp f.symm.continuous)⟩,
    ho, hv.inter ho, hU, subset_inter hV (ha'.trans hU), fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · change r (f x) + w (f x) + w (f.symm (f x)) = r x + w x + w (f.symm x) + c x
    rw [hr x hx.1, hwz _ hx.2.1, f.symm_apply_apply, hwz _ hx.2.2, add_zero, add_zero]
    exact add_right_comm ..
  change r x + w x + w (f.symm x) = d x
  rw [hwz _ hx.2.2.2, add_zero]
  simp [w, hu _ hx.1]

assert_standard_axioms Leaves.relative

end TopologyByExample.FixedPointIndex.OrbitTime
