/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Entourages controlling a uniformly continuous map on a subspace

Choose symmetric entourages whose triple composites fit in the previous level
and whose traces bound the oscillation on the given subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open scoped Uniformity SetRel NNReal

noncomputable section

variable {X : Type*} [UniformSpace X] {Y : Type*} [PseudoMetricSpace Y] {A : Set X}

/-- An entourage sequence for the path pseudometric construction. -/
structure Chain (f : A → Y) where
  /-- The relations. -/
  U : ℕ → SetRel X X
  /-- They are entourages. -/
  mem : ∀ n, U n ∈ 𝓤 X
  /-- The zeroth relation is universal. -/
  zero : U 0 = univ
  /-- Each relation is symmetric. -/
  symm : ∀ n, (U n).IsSymm
  /-- Every three links give a link at the previous scale. -/
  triple : ∀ n, U (n + 1) ○ (U (n + 1) ○ U (n + 1)) ⊆ U n
  /-- Related points of the subspace have close images. -/
  control : ∀ n (a b : A), (a.val, b.val) ∈ U n → dist (f a) (f b) ≤ (1 / 2 : ℝ) ^ n

theorem exists_chain {f : A → Y} (hf : UniformContinuous f)
    (hb : ∀ a b, dist (f a) (f b) ≤ 1) : Nonempty (Chain f) := by
  let E := {U : SetRel X X // U ∈ 𝓤 X}
  have step (n : ℕ) (u : E) : ∃ v : E, v.val.IsSymm ∧
      v.val ○ (v.val ○ v.val) ⊆ u.val ∧
      ∀ a b : A, (a.val, b.val) ∈ v.val → dist (f a) (f b) ≤ (1 / 2 : ℝ) ^ (n + 1) := by
    have ht := hf (Metric.dist_mem_uniformity (α := Y)
      (pow_pos (half_pos (one_pos : (0 : ℝ) < 1)) (n + 1)))
    rw [uniformity_setCoe, mem_map, mem_comap] at ht
    obtain ⟨t, ht, hs⟩ := ht
    obtain ⟨v, hv, hc⟩ := comp3_mem_uniformity u.property
    obtain ⟨w, ⟨hw, hsw⟩, h⟩ :=
      UniformSpace.hasBasis_symmetric.mem_iff.mp (inter_mem hv ht)
    refine ⟨⟨w, hw⟩, hsw, ?_, fun a b hab ↦ ?_⟩
    · have hwv : w ⊆ v := h.trans inter_subset_left
      exact (SetRel.comp_subset_comp hwv (SetRel.comp_subset_comp hwv hwv)).trans hc
    · exact le_of_lt (hs (a := (a, b)) (h hab).2)
  choose next hn using step
  let V : ℕ → E := Nat.rec ⟨univ, univ_mem⟩ next
  refine ⟨fun n ↦ (V n).val, fun n ↦ (V n).property, rfl, ?_, fun n ↦ (hn n (V n)).2.1, ?_⟩
  · rintro (_ | n)
    · exact show SetRel.IsSymm (univ : SetRel X X) from inferInstance
    · exact (hn n (V n)).1
  · rintro (_ | n)
    · exact fun a b _ ↦ by rw [pow_zero]; exact hb a b
    · exact (hn n (V n)).2.2

namespace Chain

variable {f : A → Y} (c : Chain f)

theorem anti : Antitone c.U := by
  apply antitone_nat_of_succ_le
  intro n
  have := isRefl_of_mem_uniformity (c.mem (n + 1))
  exact SetRel.left_subset_comp.trans <|
    (SetRel.comp_subset_comp_right SetRel.left_subset_comp).trans (c.triple n)

/-- Edge cost before passing to the path pseudometric. -/
def weight (x y : X) : ℝ≥0 :=
  ⨅ n : {n // (x, y) ∈ c.U n}, (1 / 2 : ℝ≥0) ^ n.val

theorem weight_le {x y : X} {n : ℕ} (h : (x, y) ∈ c.U n) :
    c.weight x y ≤ (1 / 2 : ℝ≥0) ^ n :=
  ciInf_le (f := fun i : {i // (x, y) ∈ c.U i} ↦ (1 / 2 : ℝ≥0) ^ i.val)
    (OrderBot.bddBelow _) ⟨n, h⟩

theorem le_weight {x y : X} {r : ℝ≥0} (h : ∀ n, (x, y) ∈ c.U n → r ≤ (1 / 2 : ℝ≥0) ^ n) :
    r ≤ c.weight x y := by
  have : Nonempty {n // (x, y) ∈ c.U n} := ⟨0, by rw [c.zero]; trivial⟩
  exact le_ciInf fun n ↦ h _ n.property

end Chain
end
end TopologyByExample.InjectiveGroup
