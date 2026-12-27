/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchJob
public import TopologyByExample.Theorems.SparseTwin022

/-!
# An enumeration of requests

The witnesses for simultaneous targets do not affect the cardinality
bound. The input codes mentioned so far occupy fewer than continuum
many positions at each stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Cardinal Function TopologicalSpace BernsteinRecursion
open TwinPatches (code_size)

theorem countable_power {A B : Type} [Countable A] (h : #B ≤ 𝔠) : #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right h).trans ((power_le_power_left
    aleph0_lt_continuum.ne_bot mk_le_aleph0).trans_eq continuum_power_aleph0)

theorem prod_size {A B : Type} (ha : #A ≤ 𝔠) (hb : #B ≤ 𝔠) : #(A × B) ≤ 𝔠 := by
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ha hb).trans_eq continuum_mul_self

variable (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] [Countable Y]

theorem job_size : #(Job Y) ≤ 𝔠 := by
  have hy : #Y ≤ 𝔠 := mk_le_aleph0.trans aleph0_lt_continuum.le
  let f : Job Y → (Bool → Y) × Table Y := fun r ↦ (r.label, r.row)
  have hi : Injective f := by
    rintro ⟨y, r, h, hr⟩ ⟨z, s, h', hs⟩ h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    rfl
  exact (mk_le_of_injective hi).trans (prod_size (countable_power hy)
    (countable_power (countable_power (countable_power (prod_size code_size.le hy)))))

variable [Nontrivial Y]

theorem exists_listing : ∃ f : Index → Job Y, Surjective f := by
  have : Nonempty (Job Y) := job_exists
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp ((job_size Y).trans_eq cardinal_index.symm)
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

/-- A listing covering every job. -/
def listing : Index → Job Y := (exists_listing Y).choose

theorem listing_surj : Surjective (listing Y) := (exists_listing Y).choose_spec

/-- All inputs up to the current stage, together with the reserved dense sequence. -/
def forbidden (d : Index) : Set Code :=
  range dense ∪ range (fun p : (Iic d) × ℕ × ℕ × Bool ↦
    ((listing Y p.1.val).row p.2.1 p.2.2.1 p.2.2.2).1)

theorem forbidden_lt (d : Index) : #(forbidden Y d) < 𝔠 := by
  have hd : #(Iic d) < 𝔠 := by
    rw [← insert_Iio]
    exact mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le (cardinal_initial d))
  refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le
    (mk_range_le.trans_lt (mk_le_aleph0.trans_lt aleph0_lt_continuum)) (mk_range_le.trans_lt ?_))
  rw [mk_prod, lift_id, lift_id]
  exact mul_lt_of_lt aleph0_lt_continuum.le hd (mk_le_aleph0.trans_lt aleph0_lt_continuum)

end TopologyByExample.FibrePatches
