/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.SmallChange.Witness
public import TopologyByExample.Forcing.Cichon.InternalNull.Forward

/-!
# Positive intersection with a cylinder as an arithmetic test

Positive measure means some positive dyadic lower bound works at
every finite approximation. For each approximation the selected strip
only uses finitely many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.NullTrees

open Preparation Preparation.Random Cichon.Localization MeasureTheory Arithmetic

private def stage (p : Key) (n m : ℕ) (z : ℕ → ℕ) : Prop :=
  (2⁻¹ : ℝ) ^ n ≤ μ.real ((strip (trim z p.1) 2 (m + 2))ᶜ ∩ {x | take x p.2.1 = p.2.2})

private theorem finite_stage (p : Key) (n m : ℕ) (z : ℕ → ℕ) (h : stage p n m z) :
    ∃ s : Finset ℕ, ∀ y : ℕ → ℕ, (∀ i ∈ s, z i = y i) → stage p n m y := by
  refine ⟨Finset.Ico 2 (m + 2), fun y he => ?_⟩
  have hs : strip (trim z p.1) 2 (m + 2) = strip (trim y p.1) 2 (m + 2) := by
    refine Set.iUnion₂_congr fun i hi => ?_
    simp only [trim, he i hi]
  unfold stage at h ⊢
  rwa [← hs]

theorem test_positive : Test.{u} fun p : Key => fun z => Positive z p := by
  have ht : Test.{u} fun a : (Key × ℕ) × ℕ => stage a.1.1 a.1.2 a.2 :=
    Test.of_finite fun _ => finite_stage _ _ _
  have hu := Test.all (r := fun (a : Key × ℕ) m => stage a.1 a.2 m) ht
  refine (Test.ex (r := fun p n z => ∀ m, stage p n m z) hu).congr ?_
  rintro ⟨k, n, v⟩ z
  have he : cylinder (node.{u} v) = {x | take x n = v} := Set.ext (in_cylinder v)
  have hc : IsClopen {x | take x n = v} := he ▸ cylinder_clopen (node_binary.{u} v)
  change (∃ j, ∀ m, (2⁻¹ : ℝ) ^ j ≤ μ.real
    ((strip (trim z k) 2 (m + 2))ᶜ ∩ {x | take x n = v})) ↔
      0 < μ.real (kernel (trim z k) ∩ {x | take x n = v})
  simp_rw [← kernel_bound_iff _ hc]
  refine ⟨?_, fun h => (exists_pow_lt_of_lt_one h (by norm_num : (2⁻¹ : ℝ) < 1)).imp ?_⟩
  · rintro ⟨j, hj⟩
    exact lt_of_lt_of_le (by positivity) hj
  · exact fun _ hj => hj.le

theorem test_forward : Test.{u} fun a : ℕ × ℕ => fun z => forward z a.1 = a.2 := by
  have h := test_positive.{u}.reindex fun a : ℕ × ℕ => Function.invFun index a.1
  refine ((h.conj (Test.const fun a => 1 = a.2)).disj
    (h.neg.conj (Test.const fun a => 0 = a.2))).congr ?_
  intro a z
  simp only [forward]
  split
  next h => simp [h]
  next h => simp [h]

end TopologyByExample.Forcing.Reflection.NullTrees
