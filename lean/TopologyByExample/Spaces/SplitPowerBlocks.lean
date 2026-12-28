/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerLarge

/-!
# Disjoint finite blocks of rows in a continuum power

Each column prescribes one slot per block in which the default
value is replaced by one of two distinguished values. An injective
sequence has a subsequence using distinct blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal

namespace Blocks

/-- Slot number within its block. -/
abbrev Row := {p : ℕ × ℕ // p.2 ≤ p.1}

/-- In each column use half of the code to pick a slot, and its parity for the value. -/
def entry {X I : Type} (d : ℕ → I → X) (a b : X) (code : I → ℕ → ℕ)
    (p : Row) (i : I) : X :=
  if code i p.val.1 / 2 = p.val.2 then
    if code i p.val.1 % 2 = 0 then a else b
  else d (Nat.unpair p.val.1).1 i

theorem numberings {I : Type} (h : #I = 𝔠) : Nonempty (I ≃ (ℕ → ℕ)) :=
  Cardinal.eq.mp (by rw [h, ← power_def, mk_nat, aleph0_power_aleph0])

theorem unbounded (p : ℕ → Row) (hp : Injective p) :
    Tendsto (fun n ↦ (p n).val.1) atTop atTop := by
  refine tendsto_atTop.mpr fun k ↦ ?_
  have h := ((finite_Iio k).prod (finite_Iio k)).preimage (Subtype.val_injective.comp hp).injOn
  obtain ⟨m, hm⟩ := h.bddAbove
  filter_upwards [eventually_gt_atTop m] with n hn
  exact le_of_not_gt fun ht ↦ hn.not_ge (hm ⟨ht, (p n).property.trans_lt ht⟩)

open Classical in
theorem prescribe {X I : Type} (d : ℕ → I → X) (a b : X)
    (code : I ≃ (ℕ → ℕ)) (p : ℕ → Row) (hp : Injective p) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ S : Set ℕ, ∃ i, ∀ n,
      entry d a b code (p (φ n)) i = if n ∈ S then a else b := by
  classical
  obtain ⟨φ, hφ, hs⟩ := strictMono_subseq_of_tendsto_atTop (unbounded p hp)
  refine ⟨φ, hφ, fun S ↦ ?_⟩
  let f (n : ℕ) := (p (φ n)).val.1
  have hi : Injective f := hs.injective
  let g (n : ℕ) := 2 * (p (φ n)).val.2 + if n ∈ S then 0 else 1
  obtain ⟨i, he⟩ := code.surjective (extend f g (fun _ ↦ 0))
  refine ⟨i, fun n ↦ ?_⟩
  have hc : code i (p (φ n)).val.1 = g n := congrFun he (f n) |>.trans (hi.extend_apply _ _ n)
  have hu : g n / 2 = (p (φ n)).val.2 := by unfold g; split <;> omega
  rw [entry, hc, ite_eq_left hu]
  by_cases h : n ∈ S
  · have hv : g n % 2 = 0 := by simp [g, h]
    rw [ite_eq_left hv, ite_eq_left h]
  have hv : g n % 2 ≠ 0 := by simp [g, h]
  rw [ite_eq_right hv, ite_eq_right h]

theorem density {X I : Type} [TopologicalSpace X] {d : ℕ → I → X} (hd : DenseRange d)
    (a b : X) (code : I → ℕ → ℕ) : DenseRange (entry d a b code) := by
  classical
  apply dense_iff_inter_open.mpr
  intro U hu hn
  obtain ⟨k, hk⟩ := hd.exists_mem_open hu hn
  obtain ⟨F, V, hv, hs⟩ := isOpen_pi_iff.mp hu _ hk
  let n := Nat.pair k F.card
  let s := F.image fun i ↦ code i n / 2
  have hc : s.card < (Finset.range (n + 1)).card := by
    rw [Finset.card_range]
    exact Nat.lt_succ_of_le (Finset.card_image_le.trans (Nat.right_le_pair _ _))
  obtain ⟨j, hj, h⟩ := Finset.exists_mem_notMem_of_card_lt_card hc
  let p : Row := ⟨(n, j), Nat.le_of_lt_succ (Finset.mem_range.mp hj)⟩
  refine ⟨_, hs ?_, mem_range_self p⟩
  intro i hi
  have hm : code i n / 2 ≠ j := fun e ↦ h (Finset.mem_image.mpr ⟨i, hi, e⟩)
  have he : entry d a b code p i = d k i := by
    unfold entry
    rw [ite_eq_right hm]
    simp [p, n]
  rw [he]
  exact (hv i hi).2

variable {X I : Type}

open Classical in
/-- Two fixed values and enough columns to read every two-colouring. -/
def Reads (a b : X) (u : ℕ → I → X) : Prop :=
  ∀ S : Set ℕ, ∃ i, ∀ n, u n i = if n ∈ S then a else b

theorem dense_rows [TopologicalSpace X] [SeparableSpace X] [Nonempty X] (a b : X)
    (h : #I = 𝔠) : ∃ D : Set (I → X), D.Countable ∧ Dense D ∧
      ∀ u : ℕ → I → X, Injective u → (∀ n, u n ∈ D) →
        ∃ φ : ℕ → ℕ, StrictMono φ ∧ Reads a b (u ∘ φ) := by
  have : SeparableSpace (I → X) := power_separable h.le
  obtain ⟨d, hd⟩ := exists_dense_seq (I → X)
  obtain ⟨code⟩ := numberings h
  refine ⟨_, countable_range _, density hd a b code, fun u hi hu ↦ ?_⟩
  choose p hp using hu
  have hm : Injective p := fun m n e ↦
    hi ((hp m).symm.trans ((congrArg _ e).trans (hp n)))
  obtain ⟨φ, hφ, hs⟩ := prescribe d a b code p hm
  refine ⟨φ, hφ, fun S ↦ ?_⟩
  obtain ⟨i, he⟩ := hs S
  exact ⟨i, fun n ↦ (congrFun (hp (φ n)).symm i).trans (he n)⟩

end Blocks

end TopologyByExample.SplitPower
