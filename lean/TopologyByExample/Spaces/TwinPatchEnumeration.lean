/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchRequests
public import TopologyByExample.Theorems.SparseTwin022

/-!
# Enumerating binary-labelled requests

Each uncountable closed target contains a copy of Cantor space.
Removing all the codes mentioned so far leaves continuum many choices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Cardinal BernsteinRecursion

theorem request_size : #Request = 𝔠 := by
  change #(ℕ → ℕ → Point × Code) = 𝔠
  rw [mk_arrow, mk_arrow, mk_prod, point_size, code_size, mk_nat]
  simp only [lift_id, continuum_mul_self, continuum_power_aleph0]

/-- A transfinite enumeration of the requests. -/
def listing : Index ≃ Request := Cardinal.eq.mp (cardinal_index.trans request_size.symm) |>.some

/-- Codes mentioned as input points up to and including a given stage. -/
def forbidden (d : Index) : Set Code :=
  range (fun p : (Iic d) × ℕ × ℕ ↦ (listing p.1.val p.2.1 p.2.2).1.1)

theorem forbidden_lt (d : Index) : #(forbidden d) < 𝔠 := by
  have hd : #(Iic d) < 𝔠 := by
    rw [← insert_Iio]
    exact mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le (cardinal_initial d))
  apply mk_range_le.trans_lt
  simp only [mk_prod, mk_nat, lift_id, aleph0_mul_aleph0]
  exact mul_lt_of_lt aleph0_lt_continuum.le hd aleph0_lt_continuum

theorem target_size (r : Request) (h : ¬r.target.Countable) : #r.target = 𝔠 := by
  have : PolishSpace (ℕ → Bool) := {}
  obtain ⟨f, hf, -, hi⟩ := r.closed.exists_nat_bool_injection_of_not_countable h
  refine le_antisymm ((mk_set_le _).trans_eq code_size) ?_
  exact (mk_range_eq f hi |>.trans code_size).symm.le.trans (mk_le_mk_of_subset hf)

/-- At an uncountable target the new apex must belong to that target. -/
def candidates (d : Index) : Set Code :=
  {a | ¬(listing d).target.Countable → a ∈ (listing d).target} \ forbidden d

theorem candidates_size (d : Index) : #(candidates d) = 𝔠 := by
  refine le_antisymm ((mk_set_le _).trans_eq code_size) ?_
  by_contra! ht
  let C := {a | ¬(listing d).target.Countable → a ∈ (listing d).target}
  have he : #C = 𝔠 := by
    by_cases h : (listing d).target.Countable
    · rw [show C = Set.univ by ext x; simp [C, h], mk_univ, code_size]
    · rw [show C = (listing d).target by ext x; simp [C, h], target_size _ h]
  have hi : C ⊆ candidates d ∪ forbidden d := fun a ha ↦ by
    by_cases h : a ∈ forbidden d
    · exact Or.inr h
    · exact Or.inl ⟨ha, h⟩
  exact ((mk_le_mk_of_subset hi).trans_lt ((mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le ht (forbidden_lt d)))).ne he

end TopologyByExample.TwinPatches
