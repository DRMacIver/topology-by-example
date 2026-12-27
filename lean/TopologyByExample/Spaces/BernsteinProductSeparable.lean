/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinProductBasic
public import TopologyByExample.Theorems.SparseTwin007

/-!
# The exact separability threshold for products of splitting Bernstein groups

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BernsteinCross

open BernsteinAction

open OpenProblems.Solutions.CompactAbelian

variable (A : Set Index)

/-- Apply the Hewitt–Marczewski–Pondiczery theorem to discrete countable
spaces, then choose a dense sequence in each target separately. -/
theorem separable (h : #A ≤ 𝔠) : SeparableSpace (Product A) := by
  have he : #A ≤ #(ℕ → Bool) := by
    rwa [← power_def, mk_bool, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp he
  have : SeparableSpace (A → ℕ) := separableSpace_pi_of_injective e e.injective
  choose f hf using fun i : A ↦ exists_dense_seq (Space i.val)
  have hd : DenseRange (Pi.map f) := DenseRange.piMap hf
  exact hd.separableSpace (continuous_pi fun i ↦
    (continuous_of_discreteTopology (f := f i)).comp (continuous_apply i))

/-- The coordinate functions to the plane are determined by their
restrictions to a countable dense sequence. -/
theorem index_bound [SeparableSpace (Product A)] : #A ≤ 𝔠 := by
  classical
  obtain ⟨d, hd⟩ := exists_dense_seq (Product A)
  let f (i : A) (x : Product A) : Plane := (x i).val
  have hf (i : A) : Continuous (f i) := continuous_subtypeVal.comp (continuous_apply i)
  have hi : Injective (fun i ↦ f i ∘ d) := by
    intro i j he
    by_contra hij
    have he' : f i = f j := hd.equalizer (hf i) (hf j) he
    have := nontrivial i.val
    obtain ⟨x, hx⟩ := exists_ne (0 : Space i.val)
    have h := congrFun he' (update (0 : Product A) i x)
    change (update (0 : Product A) i x i).val = (update (0 : Product A) i x j).val at h
    rw [update_self, update_of_ne (Ne.symm hij)] at h
    exact hx (Subtype.ext h)
  calc
    #A ≤ #(ℕ → Plane) := mk_le_of_injective hi
    _ = 𝔠 := by
      rw [← power_def, mk_nat, show #Plane = 𝔠 by
        rw [Plane, mk_prod, lift_id, mk_real, mul_eq_self aleph0_le_continuum],
        continuum_power_aleph0]

end TopologyByExample.BernsteinCross
