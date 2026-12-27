/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PowerRowsCardinal
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Data.Set.Finite.Powerset

/-!
# Finite prefixes give convergent sequences

Every row depending on finitely many initial bits belongs to every matrix.
Indicators of disjoint cones of finite height converge to the zero row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PowerRows

open WideLindelof Order

variable (m : Matrix)

/-- Inclusion of every function of the initial bits below a finite height. -/
theorem contains_prefix {a : I} (ha : (Iio a).Finite) (u : Row) :
    (fun x : Column ↦ u (x ∩ Iio a)) ∈ range m.row := by
  classical
  let p := ha.powerset.toFinset.image fun s ↦ rule a s (u s)
  have hr : Realizes (fun x ↦ u (x ∩ Iio a)) p := by
    intro r hr
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp hr
    have hs' : s ⊆ Iio a := ha.powerset.mem_toFinset.mp hs
    intro x hx
    exact congrArg u ((show x ∩ Iio a = s ∩ Iio a from hx).trans
      (inter_eq_self_of_subset_left hs'))
  obtain ⟨i, hi⟩ := m.seed ⟨p, _, hr⟩
  refine ⟨i, funext fun x ↦ hi (rule a (x ∩ Iio a) (u (x ∩ Iio a))) ?_ x ?_⟩
  · exact Finset.mem_image_of_mem _ (ha.powerset.mem_toFinset.mpr inter_subset_right)
  · exact (inter_eq_self_of_subset_left inter_subset_right).symm

/-- The initial level of the sequence of finite prefixes. -/
local instance prefixBot : OrderBot I := WellFoundedLT.toOrderBot I

/-- Extending a finite prefix by one bit. -/
local instance prefixSucc : SuccOrder I := SuccOrder.ofLinearWellFoundedLT I

private def level : ℕ → I
  | 0 => ⊥
  | n + 1 => succ (level n)

private theorem level_mono : StrictMono level := strictMono_nat_of_lt_succ fun n ↦
  show level n < succ (level n) from lt_succ _

private theorem finite_level (n : ℕ) : (Iio (level n)).Finite := by
  induction n with
  | zero => simp [level]
  | succ n ih =>
    rw [level, Iio_succ_eq_insert]
    exact ih.insert _

open Classical in
private def test (n : ℕ) : Row := fun x ↦ decide (x = {level n})

private def pulse (n : ℕ) : m.space :=
  ⟨_, contains_prefix m (finite_level (n + 1)) (test n)⟩

private theorem pulse_eq (n : ℕ) (x : Column) :
    (pulse m n).val x = true ↔ x ∩ Iio (level (n + 1)) = {level n} := by
  simp only [pulse, test, decide_eq_true_eq]

private theorem unique_pulse {x : Column} {n k : ℕ}
    (hn : (pulse m n).val x = true) (hk : (pulse m k).val x = true) : n = k := by
  wlog h : n ≤ k
  · exact (this m hk hn (le_of_not_ge h)).symm
  rw [pulse_eq] at hn hk
  have hi (t : ℕ) (he : x ∩ Iio (level (t + 1)) = {level t}) : level t ∈ x :=
    (show level t ∈ x ∩ Iio (level (t + 1)) by rw [he]; simp).1
  have hm : level n ∈ x ∩ Iio (level (k + 1)) :=
    ⟨hi n hn, level_mono (Nat.lt_succ_of_le h)⟩
  rw [hk, mem_singleton_iff] at hm
  exact level_mono.injective hm

theorem has_sequence_row : HasNontrivialConvergentSequence m.space := by
  let z : m.space := ⟨_, contains_prefix m (finite_level 0) (fun _ ↦ false)⟩
  refine ⟨pulse m, z, ?_, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩
  · intro n k h
    have hh : (pulse m n).val {level n} = true :=
      (pulse_eq m _ _).mpr (singleton_inter_of_mem (level_mono (Nat.lt_succ_self n)))
    exact unique_pulse m hh (h ▸ hh)
  apply tendsto_const_nhds.congr'
  by_cases h : ∃ n, (pulse m n).val x = true
  · obtain ⟨n, hn⟩ := h
    refine eventually_atTop.mpr ⟨n + 1, fun k hk ↦ ?_⟩
    exact (Bool.eq_false_iff.mpr fun he ↦
      (Nat.ne_of_lt hk) (unique_pulse m hn he)).symm
  exact Eventually.of_forall fun k ↦ (Bool.eq_false_iff.mpr fun he ↦ h ⟨k, he⟩).symm

/-- A sequence of constant tuples converging to the tuple of zero rows. -/
theorem has_sequence (A : Type) [Nonempty A] :
    HasNontrivialConvergentSequence (A → m.space) := by
  obtain ⟨f, x, hi, ht⟩ := (has_sequence_row m).out
  let e : m.space → (A → m.space) := fun v _ ↦ v
  exact ⟨e ∘ f, e x, (constants m A).injective.comp hi,
    ((constants m A).continuous.tendsto x).comp ht⟩

end TopologyByExample.PowerRows
