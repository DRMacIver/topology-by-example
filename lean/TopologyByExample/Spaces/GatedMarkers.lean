/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedData
import TopologyByExample.Spaces.StoneCechNaturals
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Order.Lattice

/-!
# Almost disjoint coordinates for suppressing sequences

Each sequence uses coordinates of a branch through the binary tree. A finite
minimum defining a gate admits each coordinate once its sequence is sufficiently
close to the side containing its limit. For finitely many branches, one private
coordinate per branch suffices to switch off all sufficiently late gates at once.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.Gated

variable {J : Type}

namespace Marker

private theorem branches (e : J ↪ ℝ) :
    ∃ A : J → Set ℕ, (∀ j, (A j).Infinite) ∧ ∀ i j, i ≠ j → (A i ∩ A j).Finite := by
  have h : #ℝ = #(ℕ → Bool) := by
    rw [mk_real, mk_arrow, mk_nat, mk_bool, lift_id, lift_id, two_power_aleph0]
  let b := e.trans (Cardinal.eq.mp h).some.toEmbedding
  exact ⟨fun j ↦ range (StoneCechNaturals.branchCode (b j)),
    fun j ↦ infinite_range_of_injective (StoneCechNaturals.branchCode_injective _),
    fun i j hij ↦ StoneCechNaturals.finite_range_branchCode_inter (b.injective.ne hij)⟩

private def side (u : I) : I := if (u : ℝ) < 1 / 2 then 1 else 0

private def d (u x : I) : ℝ := if (u : ℝ) < 1 / 2 then 1 - x else x

private theorem continuous_d (u : I) : Continuous (d u) := by
  unfold d
  split <;> fun_prop

private theorem far (u : I) : 1 / 3 < d u u := by
  unfold d
  split <;> linarith

private theorem near (u : I) : d u (side u) < 1 / 6 := by
  unfold d side
  split <;> norm_num

private theorem decrease {u x y : I} (h : y ∈ uIcc x (side u)) : d u y ≤ d u x := by
  by_cases hu : (u : ℝ) < 1 / 2
  · rw [side, ite_eq_left hu, uIcc_of_le (show x ≤ (1 : I) from le_top)] at h
    simp only [d, ite_eq_left hu]
    exact sub_le_sub le_rfl (show (x : ℝ) ≤ y from h.1)
  · rw [side, ite_eq_right hu, uIcc_of_ge (show (0 : I) ≤ x from bot_le)] at h
    simp only [d, ite_eq_right hu]
    exact h.2

private def clamp (t : ℝ) : I :=
  ⟨max 0 (min 1 (6 * t - 1)), le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private theorem continuous_clamp : Continuous clamp := by unfold clamp; fun_prop

private theorem mono_clamp : Monotone clamp := by
  intro a b h
  exact max_le_max le_rfl (min_le_min le_rfl
    (sub_le_sub (mul_le_mul_of_nonneg_left h (by norm_num : (0 : ℝ) ≤ 6)) le_rfl))

private theorem full {t : ℝ} (h : 1 / 3 < t) : clamp t = 1 := by
  apply Subtype.ext
  simp [clamp, min_eq_left (show 1 ≤ 6 * t - 1 by linarith)]

private theorem off {t : ℝ} (h : t < 1 / 6) : clamp t = 0 := by
  apply Subtype.ext
  exact max_eq_left ((min_le_right (1 : ℝ) (6 * t - 1)).trans (by linarith))

open scoped Classical in
private def active (A : Set ℕ) (u x : ℕ → I) (n : ℕ) : Finset ℕ :=
  (Finset.range n).filter fun i ↦ i ∈ A ∧ 1 / 3 < d (u i) (x i)

private def gate (A : Set ℕ) (u x : ℕ → I) (n : ℕ) : C((ℕ → I), I) where
  toFun y := (active A u x n).inf (fun i ↦ clamp (d (u i) (y i)))
  continuous_toFun := Continuous.finset_inf_apply
    (f := fun i (y : ℕ → I) ↦ clamp (d (u i) (y i)))
    (fun i _ ↦ continuous_clamp.comp ((continuous_d _).comp (continuous_apply i)))

private theorem gate_full (A : Set ℕ) (u x : ℕ → I) (n : ℕ) : gate A u x n x = 1 := by
  classical
  apply le_antisymm le_top
  exact Finset.le_inf fun i hi ↦ (full (Finset.mem_filter.mp hi).2.2).ge

private theorem markers {A : J → Set ℕ} (ha : ∀ j, (A j).Infinite)
    (had : ∀ i j, i ≠ j → (A i ∩ A j).Finite) (F : Finset J) (K : Finset ℕ) :
    ∃ m : J → ℕ, ∀ j, m j ∉ K ∧ m j ∈ A j ∧ ∀ k ∈ F, m j ∈ A k → j = k := by
  classical
  refine Classical.axiomOfChoice (r := fun j i ↦
    i ∉ K ∧ i ∈ A j ∧ ∀ k ∈ F, i ∈ A k → j = k) ?_
  intro j
  have h := K.finite_toSet.union ((F.erase j).finite_toSet.biUnion
    (fun k hk ↦ had j k (Finset.mem_erase.mp hk).1.symm))
  obtain ⟨i, hi, hn⟩ := ((ha j).sdiff h).nonempty
  refine ⟨i, fun hk ↦ hn (Or.inl hk), hi, fun k hk hik ↦ ?_⟩
  by_contra ne
  exact hn (Or.inr (mem_iUnion₂.mpr ⟨k, Finset.mem_erase.mpr ⟨Ne.symm ne,hk⟩, hi, hik⟩))

private theorem eventual_active {A : Set ℕ} {u : ℕ → I} {s : ℕ → ℕ → I}
    (hs : Tendsto s atTop (𝓝 u)) {i : ℕ} (hi : i ∈ A) :
    ∀ᶠ n in atTop, i ∈ active A u (s n) n := by
  classical
  have ht := ((continuous_d (u i)).tendsto (u i)).comp (tendsto_pi_nhds.mp hs i)
  filter_upwards [eventually_gt_atTop i, ht.eventually (lt_mem_nhds (far (u i)))]
    with n hn h
  exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hn, hi, h⟩

private theorem gate_off {A : Set ℕ} {u x y : ℕ → I} {n i : ℕ}
    (hi : i ∈ active A u x n) (h : d (u i) (y i) < 1 / 6) :
    gate A u x n y = 0 :=
  le_antisymm ((Finset.inf_le (f := fun k ↦ clamp (d (u k) (y k))) hi).trans
    (off h).le) bot_le

private theorem gate_decreases {A : Set ℕ} {u x y z : ℕ → I} {n : ℕ}
    (h : ∀ i ∈ A, d (u i) (z i) ≤ d (u i) (y i)) :
    gate A u x n z ≤ gate A u x n y := by
  classical
  refine Finset.le_inf (s := active A u x n) (f := fun k ↦ clamp (d (u k) (y k))) fun i hi ↦ ?_
  exact (Finset.inf_le (f := fun k ↦ clamp (d (u k) (z k))) hi).trans
    (mono_clamp (h i (Finset.mem_filter.mp hi).2.1))

end Marker

open Marker
/-- Switch off finitely many tests simultaneously while leaving every designated
sequence term fully exposed to its own test. -/
theorem makeGates (e : J ↪ ℝ) (s : J → ℕ → ℕ → I)
    (hs : ∀ j, ∃ u, Tendsto (s j) atTop (𝓝 u)) :
    ∃ G : Gates J, ∀ j n, G.g j n (s j n) = 1 := by
  classical
  choose u hu using hs
  obtain ⟨A, ha, had⟩ := branches e
  refine ⟨⟨fun j n ↦ gate (A j) (u j) (s j n) n, ?_⟩, fun j n ↦ gate_full _ _ _ _⟩
  intro F K
  obtain ⟨m, hm⟩ := markers ha had F K
  let P := fun i ↦ ∃ j ∈ F, m j = i
  let move : C((ℕ → I), ℕ → I) :=
    ⟨fun y i ↦ if h : P i then side (u h.choose i) else y i, by
      apply continuous_pi
      intro i
      by_cases h : P i
      · simp only [dite_eq_left h]
        exact continuous_const
      · simp only [dite_eq_right h]
        exact continuous_apply i⟩
  have fix (y : ℕ → I) (i : ℕ) (h : ¬P i) : move y i = y i := dite_eq_right h
  have hit (y : ℕ → I) (j : J) (hj : j ∈ F) : move y (m j) = side (u j (m j)) := by
    have h : P (m j) := ⟨j, hj, rfl⟩
    have he : h.choose = j := (hm h.choose).2.2 j hj
      (h.choose_spec.2.symm ▸ (hm j).2.1)
    exact (dite_eq_left h).trans (by rw [he])
  have ev : ∀ᶠ n in atTop, ∀ j ∈ F, m j ∈ active (A j) (u j) (s j n) n :=
    (eventually_all_finset F).mpr fun j _ ↦ eventual_active (hu j) (hm j).2.1
  obtain ⟨N, hN⟩ := eventually_atTop.1 ev
  let O := ⋂ j ∈ F, {y : ℕ → I | d (u j (m j)) (y (m j)) < 1 / 6}
  refine ⟨move, O, N, ?_, ?_, ?_, ?_, ?_⟩
  · exact isOpen_biInter_finset fun j _ ↦
      isOpen_lt ((continuous_d _).comp (continuous_apply _)) continuous_const
  · intro y
    refine mem_iInter₂.mpr fun j hj ↦ ?_
    change d (u j (m j)) (move y (m j)) < 1 / 6
    rw [hit y j hj]
    exact near _
  · intro y i hi
    apply fix
    rintro ⟨j, _, rfl⟩
    exact (hm j).1 hi
  · intro y hy j hj n hn
    exact gate_off (hN n hn j hj) (mem_iInter₂.mp hy j hj)
  · intro y z hz j hj n
    apply gate_decreases
    intro i hi
    have h := hz i
    by_cases hp : P i
    · obtain ⟨k, hk, rfl⟩ := hp
      obtain rfl := (hm k).2.2 j hj hi
      rw [hit y k hk] at h
      exact decrease h
    · rw [fix y i hp, uIcc_self, mem_singleton_iff] at h
      exact le_of_eq (congrArg _ h)

end TopologyByExample.Gated
