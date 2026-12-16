/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.Polish.Bundle01
import Mathlib.Data.Finset.Max
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.FinCases
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.Instances.Rat

/-!
# Radii for a spike construction

The radii tend to zero. The designated spheres miss all marked points.
At stage n the new ball avoids the earlier spheres for the two fixed
levels and those for the thresholds indexed by k ≤ n.

This file was written by Codex (OpenAI's AI model) working under the direction
of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Conj5Spikes

variable {X ι : Type*} [MetricSpace X]

/-- A recurrent sequence of centers with shrinking radii that avoid designated distances. -/
structure Schedule (e : ι → X) where
  /-- Index of the marked point visited at this stage. -/
  idx : ℕ → ι
  /-- A dense sequence of thresholds in the open unit interval. -/
  q : ℕ → ℝ
  /-- The positive length scale of each modification. -/
  r : ℕ → ℝ
  often : ∀ (i : ι) (N : ℕ), ∃ n ≥ N, idx n = i
  qpos : ∀ k, 0 < q k
  qlt : ∀ k, q k < 1
  dense : ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 → ∃ k, a < q k ∧ q k < b
  rpos : ∀ n, 0 < r n
  lim : Tendsto r atTop (𝓝 0)
  miss : ∀ (i : ι) (n k : ℕ) (d : ℝ),
    (d = 1 ∨ d = 2 ∨ d = 2 + q k ∨ d = 2 - q k) →
      dist (e i) (e (idx n)) ≠ d * r n
  gap : ∀ (m n k : ℕ), m < n → k ≤ n → ∀ d : ℝ,
    (d = 1 ∨ d = 2 ∨ d = 2 + q k ∨ d = 2 - q k) →
      3 * r n < |dist (e (idx n)) (e (idx m)) - d * r m|

private noncomputable def factor (q : ℝ) (j : Fin 4) : ℝ :=
  if j = 0 then 1 else if j = 1 then 2 else if j = 2 then 2 + q else 2 - q

private theorem factor_pos {q : ℝ} (hq₀ : 0 < q) (hq₁ : q < 1) (j : Fin 4) :
    0 < factor q j := by
  fin_cases j <;> norm_num [factor] <;> linarith

private theorem exists_factor {q d : ℝ}
    (hd : d = 1 ∨ d = 2 ∨ d = 2 + q ∨ d = 2 - q) :
    ∃ j, d = factor q j := by
  rcases hd with rfl | rfl | rfl | rfl
  · exact ⟨0, by norm_num [factor]⟩
  · exact ⟨1, by norm_num [factor]⟩
  · exact ⟨2, by norm_num [factor]⟩
  · exact ⟨3, by norm_num [factor]⟩

/-- Choose each radius below the finitely many previous gaps and outside the
countable set of forbidden radii. -/
theorem exists_schedule [Nonempty ι] [Countable ι] (e : ι → X) :
    Nonempty (Schedule e) := by
  classical
  obtain ⟨a, ha⟩ := exists_surjective_nat ι
  let idx (n : ℕ) := a (Nat.unpair n).1
  have hoften (i : ι) (N : ℕ) : ∃ n ≥ N, idx n = i := by
    obtain ⟨m, rfl⟩ := ha i
    refine ⟨Nat.pair m N, Nat.right_le_pair m N, ?_⟩
    simp [idx, Nat.unpair_pair]
  let R := {t : ℚ // 0 < (t : ℝ) ∧ (t : ℝ) < 1}
  have : Nonempty R := ⟨⟨1 / 2, by norm_num⟩⟩
  obtain ⟨b, hb⟩ := exists_surjective_nat R
  let q (k : ℕ) : ℝ := (b k).val
  have hq₀ (k : ℕ) : 0 < q k := (b k).prop.1
  have hq₁ (k : ℕ) : q k < 1 := (b k).prop.2
  have hq_dense (u v : ℝ) (hu : 0 ≤ u) (huv : u < v) (hv : v ≤ 1) :
      ∃ k, u < q k ∧ q k < v := by
    obtain ⟨t, hut, htv⟩ := exists_rat_btwn huv
    obtain ⟨k, hk⟩ := hb ⟨t, hu.trans_lt hut, htv.trans_le hv⟩
    refine ⟨k, ?_⟩
    simp only [q, hk, hut, htv, and_self]
  let Radius (n : ℕ) := {r : ℝ // 0 < r ∧ r < 1 / (n + 1 : ℝ) ∧
    ∀ (i : ι) (k : ℕ) (j : Fin 4), dist (e i) (e (idx n)) ≠ factor (q k) j * r}
  have step (n : ℕ) (prev : ∀ m < n, Radius m) :
      ∃ r : Radius n, ∀ (m : Fin n) (k : Fin (n + 1)) (j : Fin 4),
        3 * r.val < |dist (e (idx n)) (e (idx m)) -
          factor (q k) j * (prev m m.isLt).val| := by
    let gap (p : Fin n × Fin (n + 1) × Fin 4) :=
      |dist (e (idx n)) (e (idx p.1)) - factor (q p.2.1) p.2.2 * (prev p.1 p.1.isLt).val|
    have hg (p : Fin n × Fin (n + 1) × Fin 4) : 0 < gap p :=
      abs_pos.mpr (sub_ne_zero.mpr ((prev p.1 p.1.isLt).prop.2.2 (idx n) p.2.1 p.2.2))
    let candidates := insert (3 / (n + 1 : ℝ)) (Finset.univ.image gap)
    have hne : candidates.Nonempty := Finset.insert_nonempty _ _
    let δ := candidates.min' hne
    have hδ : 0 < δ := by
      have hmem : δ ∈ candidates := Finset.min'_mem _ _
      rcases Finset.mem_insert.mp hmem with he | he
      · rw [he]
        positivity
      · obtain ⟨p, -, hp⟩ := Finset.mem_image.mp he
        rw [← hp]
        exact hg p
    have hδ_bound : δ ≤ 3 / (n + 1 : ℝ) :=
      candidates.min'_le _ (Finset.mem_insert_self _ _)
    let forbidden : Set ℝ := range fun p : ι × ℕ × Fin 4 ↦
      dist (e p.1) (e (idx n)) / factor (q p.2.1) p.2.2
    have hc : forbidden.Countable := countable_range _
    obtain ⟨r, hr, havoid⟩ := (hc.dense_compl ℝ).inter_open_nonempty
      (Ioo 0 (δ / 3)) isOpen_Ioo (nonempty_Ioo.mpr (by positivity))
    have hrpos : 0 < r := hr.1
    have hrδ : 3 * r < δ := by
      have h := hr.2
      linarith
    have hrbound : r < 1 / (n + 1 : ℝ) := by
      rw [one_div]
      rw [div_eq_mul_inv] at hδ_bound
      linarith
    have hrmiss (i : ι) (k : ℕ) (j : Fin 4) :
        dist (e i) (e (idx n)) ≠ factor (q k) j * r := by
      intro he
      apply havoid
      exact ⟨(i, k, j), (div_eq_iff (factor_pos (hq₀ k) (hq₁ k) j).ne').2
        (he.trans (mul_comm _ _))⟩
    refine ⟨⟨r, hrpos, hrbound, hrmiss⟩, fun m k j ↦ hrδ.trans_le ?_⟩
    exact candidates.min'_le _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem gap
      (Finset.mem_univ (m, k, j))))
  let r (n : ℕ) : Radius n := n.strongRecOn fun n prev ↦ (step n prev).choose
  have heq (n : ℕ) : r n = (step n (fun m _ ↦ r m)).choose :=
    Nat.strongRecOn_eq _ _
  refine ⟨⟨idx, q, fun n ↦ (r n).val, hoften, hq₀, hq₁, hq_dense, ?_, ?_, ?_, ?_⟩⟩
  · exact fun n ↦ (r n).prop.1
  · exact squeeze_zero (fun n ↦ (r n).prop.1.le) (fun n ↦ (r n).prop.2.1.le)
      tendsto_one_div_add_atTop_nhds_zero_nat
  · intro i n k d hd
    obtain ⟨j, rfl⟩ := exists_factor hd
    exact (r n).prop.2.2 i k j
  · intro m n k hmn hkn d hd
    obtain ⟨j, rfl⟩ := exists_factor hd
    have h := (step n (fun m _ ↦ r m)).choose_spec ⟨m, hmn⟩ ⟨k, Nat.lt_succ_of_le hkn⟩ j
    rw [heq n]
    exact h

end TopologyByExample.Conj5Spikes
