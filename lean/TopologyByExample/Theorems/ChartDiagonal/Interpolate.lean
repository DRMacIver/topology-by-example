/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Radius
import Mathlib.Topology.TietzeExtension

/-!
# Interpolation off the origin

We can prescribe the translation at countably many positive distances
by choosing each distance smaller than the previous one. The only
accumulation point of the distances is zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

/-- The positive half-line, with zero omitted. -/
abbrev Positive := Ioi (0 : ℝ)

private theorem closed_sequence {d : ℕ → Positive} (hi : Injective d)
    (ht : Tendsto (fun n ↦ (d n).val) atTop (𝓝 0)) : IsClosedEmbedding d := by
  classical
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_of_discreteTopology hi
  intro S _
  let f (n : ℕ) := if n ∈ S then (d n).val else 0
  have hf : Tendsto f atTop (𝓝 0) := by
    apply squeeze_zero _ _ ht <;> intro n <;> unfold f <;> split
    · exact (d n).property.le
    · exact le_rfl
    · exact le_rfl
    exact (d n).property.le
  have he : d '' S = Subtype.val ⁻¹' insert 0 (range f) := by
    ext p
    constructor
    · rintro ⟨n, hn, rfl⟩
      exact Or.inr ⟨n, ite_eq_left hn⟩
    rintro (h | ⟨n, hn⟩)
    · exact (p.property.ne' h).elim
    by_cases h : n ∈ S
    · exact ⟨n, h, Subtype.ext ((ite_eq_left h).symm.trans hn)⟩
    exact (p.property.ne (hn.symm.trans (ite_eq_right h)).symm).elim
  rw [he]
  exact hf.isCompact_insert_range.isClosed.preimage continuous_subtypeVal

/-- Meet countably many conditions on a continuous function, each
condition at some positive distance chosen for it. -/
theorem interpolate {ι : Type*} {J : Set ι} (hc : J.Countable)
    (R : ι → Positive → ℝ → Prop)
    (h : ∀ j ∈ J, ∀ ε : ℝ, 0 < ε → ∃ d b, d.val < ε ∧ R j d b) :
    ∃ f : C(Positive, ℝ), ∀ j ∈ J, ∃ d, R j d (f d) := by
  rcases J.eq_empty_or_nonempty with rfl | hn
  · exact ⟨0, by simp⟩
  obtain ⟨j, hj⟩ := hc.exists_eq_range hn
  have hh (n : ℕ) (r : Positive) :
      ∃ d b, d.val < min (radius n) r.val ∧ R (j n) d b :=
    h _ (hj.symm ▸ mem_range_self n) _ (lt_min (radius_pos n) r.property)
  choose D B hd hr using hh
  let r (n : ℕ) : Positive := Nat.rec ⟨1, zero_lt_one⟩ D n
  let d (n : ℕ) := D n (r n)
  have hm : StrictAnti fun n ↦ (d n).val := strictAnti_nat_of_succ_lt fun n ↦
    (lt_min_iff.mp (hd (n + 1) _)).2
  have ht : Tendsto (fun n ↦ (d n).val) atTop (𝓝 0) :=
    squeeze_zero (fun n ↦ (d n).property.le)
      (fun n ↦ (lt_min_iff.mp (hd n _)).1.le) radius_zero
  have he := closed_sequence (d := d) (fun i k h ↦ hm.injective (congrArg Subtype.val h)) ht
  let v : C(ℕ, ℝ) := ⟨fun n ↦ B n (r n), continuous_of_discreteTopology⟩
  obtain ⟨f, hf⟩ := v.exists_extension' he
  refine ⟨f, ?_⟩
  rw [hj]
  rintro _ ⟨n, rfl⟩
  refine ⟨d n, ?_⟩
  rw [show f (d n) = v n from congrFun hf n]
  exact hr n (r n)

end TopologyByExample.ChartDiagonal
