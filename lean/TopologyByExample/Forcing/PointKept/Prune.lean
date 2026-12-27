/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import TopologyByExample.Forcing.MeasuredQSet.Numbers
public import TopologyByExample.Forcing.PartitionTight.Pieces
public import TopologyByExample.Forcing.PointKept.Measure
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pruning a tree which reads a slalom

A tree of finite sequences reads a sequence of small sets `R j` of strings: the set `R j` is decided
at the nodes of a certain length. Let `y j` be a sequence of strings. We want to prune the tree such
that no node decides that `y j` belongs to `R j`, and such that the pruning depends only on few
possible values.

At the level `i` we consider only the active places `j ≤ i`, at which `y j` belongs to `R j` with a
measure of at least `2 ^ (-√k)`, where `k = Num.k i`, above some node of length at most `i + 1`.
There are few strings with this property. The state of a node is the measure, above the node, of the
event that `y j` belongs to `R j` for some active place `j`. At each node we keep the immediate
successors whose state is not much larger. Newly active places have small measures. So the state
stays below `1 / 2`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.PointKept

open MeasuredQSet PartitionTight CreatureQSet

variable {O : List ℕ → Finset ℕ} {G H : List ℕ → Prop} {e e' : ℕ} {u : List ℕ}

/-! ### The measure of an event which is decided at some level -/

/-- The event `G` is not changed by adding labels of the tree to nodes of length at least `e`. -/
def Stable (O : List ℕ → Finset ℕ) (G : List ℕ → Prop) (e : ℕ) : Prop :=
  ∀ u : List ℕ, e ≤ u.length → ∀ d ∈ O u, (G (app u d) ↔ G u)

/-- The measure above the node `u` of the event `G` at the nodes of length `e`. -/
noncomputable def mass (O : List ℕ → Finset ℕ) (G : List ℕ → Prop) (e : ℕ) (u : List ℕ) : ℝ :=
  meas app O G (e - u.length) u

/-- The length of an extension by one label. -/
@[simp] theorem length_app (u : List ℕ) (d : ℕ) : (app u d).length = u.length + 1 := by simp [app]

/-- Stable events are stable from later levels on. -/
theorem Stable.mono (h : Stable O G e) (he : e ≤ e') : Stable O G e' :=
  fun u hu ↦ h u (he.trans hu)

/-- Measures are not negative. -/
theorem mass_nonneg : 0 ≤ mass O G e u := meas_nonneg _ _

/-- Measures are at most one. -/
theorem mass_le_one : mass O G e u ≤ 1 := meas_le_one _ _

private theorem meas_stable (h : Stable O G e) (hO : ∀ t, (O t).Nonempty) (n : ℕ)
    (hu : e ≤ u.length) : meas app O G n u = meas app O G 0 u := by
  classical
  induction n generalizing u with
  | zero => rfl
  | succ n ih =>
    have hc : ((O u).card : ℝ) ≠ 0 := by exact_mod_cast (hO u).card_pos.ne'
    have h1 : ∀ d ∈ O u, meas app O G n (app u d) = meas app O G 0 u := fun d hd ↦ by
      rw [ih (by rw [length_app]; omega)]
      simp only [meas, h u hu d hd]
    rw [meas_succ, Finset.sum_congr rfl h1, Finset.sum_const, nsmul_eq_mul]
    field_simp

/-- The measure of a decided event. -/
theorem mass_of_decided (hu : e ≤ u.length) :
    open Classical in mass O G e u = if G u then 1 else 0 := by
  rw [mass, Nat.sub_eq_zero_of_le hu]
  rfl

/-- The measure does not depend on the level at which the event is considered. -/
theorem mass_eq_of_le (h : Stable O G e) (hO : ∀ t, (O t).Nonempty) (he : e ≤ e') (u : List ℕ) :
    mass O G e' u = mass O G e u := by
  unfold mass
  obtain ⟨n, hn⟩ : ∃ n, e - u.length = n := ⟨_, rfl⟩
  rw [hn]
  induction n generalizing u with
  | zero => exact meas_stable h hO _ (by omega)
  | succ n ih =>
    obtain ⟨m, hm⟩ : ∃ m, e' - u.length = m + 1 := ⟨e' - u.length - 1, by omega⟩
    rw [hm, meas_succ, meas_succ]
    congr 1
    refine Finset.sum_congr rfl fun d _ ↦ ?_
    rw [← ih (app u d) (by rw [length_app]; omega), length_app]
    congr 1
    omega

/-- The measure at a node is the average of the measures at the immediate successors. -/
theorem sum_mass (h : Stable O G e) (hO : ∀ t, (O t).Nonempty) (u : List ℕ) :
    ∑ d ∈ O u, mass O G e (app u d) = mass O G e u * (O u).card := by
  have hc : ((O u).card : ℝ) ≠ 0 := by exact_mod_cast (hO u).card_pos.ne'
  have he : e ≤ max e (u.length + 1) := le_max_left _ _
  rw [← mass_eq_of_le h hO he u, Finset.sum_congr rfl fun d _ ↦
    (mass_eq_of_le h hO he (app u d)).symm]
  simp only [mass, length_app]
  obtain ⟨m, hm⟩ : ∃ m, max e (u.length + 1) - u.length = m + 1 :=
    ⟨max e (u.length + 1) - u.length - 1, by omega⟩
  rw [hm, meas_succ, div_mul_cancel₀ _ hc]
  refine Finset.sum_congr rfl fun d _ ↦ ?_
  congr 1
  omega

private theorem meas_le_add {ι : Type*} {s : Finset ι} {K : ι → List ℕ → Prop}
    (h : ∀ v, G v → H v ∨ ∃ i ∈ s, K i v) (n : ℕ) (u : List ℕ) :
    meas app O G n u ≤ meas app O H n u + ∑ i ∈ s, meas app O (K i) n u := by
  classical
  induction n generalizing u with
  | zero =>
    have h0 : ∀ i ∈ s, (0 : ℝ) ≤ meas app O (K i) 0 u := fun i _ ↦ meas_nonneg _ _
    by_cases hG : G u
    · have h1 : meas app O G 0 u = 1 := by simp [meas, hG]
      rcases h u hG with hH | ⟨i, hi, hK⟩
      · have h2 : meas app O H 0 u = 1 := by simp [meas, hH]
        have := Finset.sum_nonneg h0
        linarith
      · have h2 : meas app O (K i) 0 u = 1 := by simp [meas, hK]
        have h3 := Finset.single_le_sum h0 hi
        have := meas_nonneg (ext := app) (O := O) (G := H) 0 u
        linarith
    · have h1 : meas app O G 0 u = 0 := by simp [meas, hG]
      rw [h1]
      exact add_nonneg (meas_nonneg _ _) (Finset.sum_nonneg h0)
  | succ n ih =>
    simp only [meas_succ]
    rw [← Finset.sum_div, ← add_div, Finset.sum_comm, ← Finset.sum_add_distrib]
    exact div_le_div_of_nonneg_right (Finset.sum_le_sum fun d _ ↦ ih _) (Nat.cast_nonneg _)

/-- **Measures of unions.** -/
theorem mass_le_add {ι : Type*} {s : Finset ι} {K : ι → List ℕ → Prop}
    (h : ∀ v, G v → H v ∨ ∃ i ∈ s, K i v) (e : ℕ) (u : List ℕ) :
    mass O G e u ≤ mass O H e u + ∑ i ∈ s, mass O (K i) e u := meas_le_add h _ _

/-- Few elements belong to a random set with a large measure. -/
theorem sum_mass_le {β : Type*} {R : List ℕ → Set β} {w : ℕ} (hR : ∀ v, (R v).encard ≤ w)
    (hO : ∀ t, (O t).Nonempty) (F : Finset β) (e : ℕ) (u : List ℕ) :
    ∑ σ ∈ F, mass O (fun v ↦ σ ∈ R v) e u ≤ w := by
  classical
  unfold mass
  generalize e - u.length = n
  induction n generalizing u with
  | zero =>
    have h1 : ((F.filter fun σ ↦ σ ∈ R u).card : ℕ∞) ≤ w := by
      rw [← Set.encard_coe_eq_coe_finsetCard]
      exact (Set.encard_le_encard fun σ hσ ↦ (Finset.mem_filter.mp hσ).2).trans (hR u)
    simp only [meas, Finset.sum_boole]
    exact_mod_cast h1
  | succ n ih =>
    have hc : (0 : ℝ) < (O u).card := by exact_mod_cast (hO u).card_pos
    simp only [meas_succ]
    rw [← Finset.sum_div, Finset.sum_comm, div_le_iff₀ hc]
    refine (Finset.sum_le_card_nsmul _ _ _ fun d _ ↦ ih _).trans ?_
    rw [nsmul_eq_mul, mul_comm]

/-! ### Most successors have a small value -/

/-- **Many labels have a small value.** -/
theorem card_small_values {A : Finset ℕ} {f : ℕ → ℝ} {c : ℝ} {i C : ℕ} (hf : ∀ d ∈ A, 0 ≤ f d)
    (hc : 0 ≤ c) (h : ∑ d ∈ A, f d = c * A.card) (hC : 2 ^ (i + 2) ≤ C) :
    open Classical in
    A.card ≤ 16 * C * (A.filter fun d ↦ f d ≤ (1 + 1 / 2 ^ (i + 1)) * c).card := by
  classical
  let δ : ℝ := 1 / 2 ^ (i + 1)
  have hδ : 0 < δ := by positivity
  let B := A.filter fun d ↦ f d ≤ (1 + δ) * c
  let B' := A.filter fun d ↦ ¬ f d ≤ (1 + δ) * c
  have hcard : (A.card : ℝ) = B.card + B'.card := by
    exact_mod_cast (Finset.card_filter_add_card_filter_not (s := A) _).symm
  have h1 : (B'.card : ℝ) * (1 + δ) ≤ A.card := by
    have h2 : B'.card * ((1 + δ) * c) ≤ c * A.card := by
      rw [← h, ← nsmul_eq_mul]
      refine (Finset.card_nsmul_le_sum _ _ _ fun d hd ↦
        (not_le.mp (Finset.mem_filter.mp hd).2).le).trans ?_
      exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _) fun d hd _ ↦ hf d hd
    rcases hc.eq_or_lt with rfl | hc
    · have h3 : ∀ d ∈ A, f d = 0 := (Finset.sum_eq_zero_iff_of_nonneg hf).mp (by simpa using h)
      have : B' = ∅ := Finset.filter_eq_empty_iff.mpr fun d hd ↦ by simp [h3 d hd]
      rw [this]
      simp
    · refine le_of_mul_le_mul_right ?_ hc
      linarith
  have h2 : (A.card : ℝ) * δ ≤ (1 + δ) * B.card := by
    have : (1 + δ) * (B.card : ℝ) = (1 + δ) * A.card - B'.card * (1 + δ) := by rw [hcard]; ring
    linarith
  have h3 : δ * 2 ^ (i + 1) = 1 := by
    simp only [δ]
    field_simp
  have h4 : (A.card : ℝ) ≤ (2 ^ (i + 1) + 1) * B.card := by
    have := mul_le_mul_of_nonneg_right h2 (show (0 : ℝ) ≤ 2 ^ (i + 1) by positivity)
    calc (A.card : ℝ) = A.card * δ * 2 ^ (i + 1) := by rw [mul_assoc, h3, mul_one]
      _ ≤ (1 + δ) * B.card * 2 ^ (i + 1) := this
      _ = (2 ^ (i + 1) + δ * 2 ^ (i + 1)) * B.card := by ring
      _ = _ := by rw [h3]
  have h5 : A.card ≤ (2 ^ (i + 1) + 1) * B.card := by exact_mod_cast h4
  refine h5.trans (Nat.mul_le_mul_right _ ?_)
  have h6 : 2 ^ (i + 2) = 2 * 2 ^ (i + 1) := by ring
  have := Nat.one_le_two_pow (n := i + 1)
  omega

/-! ### Slaloms which are read by a tree -/

/-- The tree `O` reads the sequence of sets `R j` of strings: the nodes of length `e j` decide the
set `R j`, which has at most `w j` elements. -/
structure Reads (O : List ℕ → Finset ℕ) (R : ℕ → List ℕ → Set Str) (e w : ℕ → ℕ) : Prop where
  ne : ∀ t, (O t).Nonempty
  stable : ∀ (j : ℕ) (σ : Str), Stable O (fun v ↦ σ ∈ R j v) (e j)
  card_le : ∀ j v, (R j v).encard ≤ w j

/-- The entries of the sequence are possible labels. -/
def Full (u : List ℕ) : Prop := ∀ i d : ℕ, u[i]? = some d → d < labels i

/-- The string `σ` belongs to `R j` with a measure of at least `2 ^ (-√k)`, where `k = Num.k i`,
above some node of length at most `i + 1`. -/
def Heavy (O : List ℕ → Finset ℕ) (R : ℕ → List ℕ → Set Str) (e : ℕ → ℕ) (i j : ℕ) (σ : Str) :
    Prop :=
  ∃ u : List ℕ, Full u ∧ u.length ≤ i + 1 ∧
    1 ≤ (2 : ℝ) ^ (Num.k i).sqrt * mass O (fun v ↦ σ ∈ R j v) (e j) u

/-- Some string on the list belongs to the set at its place. -/
def Meets (R : ℕ → List ℕ → Set Str) (τ : List (Option Str)) (v : List ℕ) : Prop :=
  ∃ (j : ℕ) (σ : Str), τ[j]? = some (some σ) ∧ σ ∈ R j v

/-- The latest level at which the first sets are decided. -/
def latest (e : ℕ → ℕ) (i : ℕ) : ℕ := (Finset.range (i + 1)).sup e

/-- The levels of the first places are at most the latest one. -/
theorem le_latest {e : ℕ → ℕ} {i j : ℕ} (h : j ≤ i) : e j ≤ latest e i :=
  Finset.le_sup (f := e) (Finset.mem_range.mpr (by omega))

/-- The latest level increases with the number of places. -/
theorem latest_mono {e : ℕ → ℕ} {i i' : ℕ} (h : i ≤ i') : latest e i ≤ latest e i' :=
  Finset.sup_mono (Finset.range_mono (by omega))

variable {R : ℕ → List ℕ → Set Str} {e w : ℕ → ℕ} {y : ℕ → Str} {i j k d : ℕ}

/-- The event that a string on a list of bounded length belongs to its set is stable. -/
theorem Reads.stable_meets (h : Reads O R e w) {τ : List (Option Str)} (hτ : τ.length ≤ i + 1) :
    Stable O (Meets R τ) (latest e i) := fun u hu d hd ↦ by
  refine exists_congr fun j ↦ exists_congr fun σ ↦ and_congr_right fun hj ↦ ?_
  have : j < τ.length := (List.getElem?_eq_some_iff.mp hj).1
  exact h.stable j σ u ((le_latest (by omega)).trans hu) d hd

/-- The place `j` is active at the level `i`. -/
def Active (O : List ℕ → Finset ℕ) (R : ℕ → List ℕ → Set Str) (e : ℕ → ℕ) (y : ℕ → Str)
    (k i j : ℕ) : Prop := k ≤ j ∧ j ≤ i ∧ Heavy O R e i j (y j)

open Classical in
/-- The list of the strings at the active places. -/
noncomputable def actives (O : List ℕ → Finset ℕ) (R : ℕ → List ℕ → Set Str) (e : ℕ → ℕ)
    (y : ℕ → Str) (k i : ℕ) : List (Option Str) :=
  (List.range (i + 1)).map fun j ↦ if Active O R e y k i j then some (y j) else none

/-- The strings at the active places. -/
theorem getElem?_actives {σ : Str} :
    (actives O R e y k i)[j]? = some (some σ) ↔ Active O R e y k i j ∧ σ = y j := by
  classical
  rw [actives, List.getElem?_map]
  by_cases hj : j < i + 1
  · rw [List.getElem?_range hj, Option.map_some, Option.some_inj]
    split_ifs with h
    · rw [Option.some_inj]
      exact ⟨fun h' ↦ ⟨h, h'.symm⟩, fun h' ↦ h'.2.symm⟩
    · exact ⟨fun h' ↦ by simp at h', fun h' ↦ (h h'.1).elim⟩
  · rw [List.getElem?_eq_none (by simpa using hj)]
    exact ⟨fun h ↦ by simp at h, fun h ↦ (hj (by have := h.1.2.1; omega)).elim⟩

/-- The length of the list of active places. -/
@[simp] theorem length_actives : (actives O R e y k i).length = i + 1 := by simp [actives]

/-- The state of a node: the measure of the event that `y j` belongs to `R j` for some active place
`j`. -/
noncomputable def state (O : List ℕ → Finset ℕ) (R : ℕ → List ℕ → Set Str) (e : ℕ → ℕ)
    (y : ℕ → Str) (k i : ℕ) (u : List ℕ) : ℝ :=
  mass O (Meets R (actives O R e y k i)) (latest e i) u

/-- The labels at `u` which do not increase the measure of the strings on the list too much. -/
def Kept (O : List ℕ → Finset ℕ) (R : ℕ → List ℕ → Set Str) (e : ℕ → ℕ) (τ : List (Option Str))
    (u : List ℕ) (d : ℕ) : Prop :=
  mass O (Meets R τ) (latest e u.length) (app u d) ≤
    (1 + 1 / 2 ^ (u.length + 1)) * mass O (Meets R τ) (latest e u.length) u

/-- **Many labels are kept.** -/
theorem Reads.card_kept (h : Reads O R e w) {τ : List (Option Str)}
    (hτ : τ.length ≤ u.length + 1) {C : ℕ} (hC : 2 ^ (u.length + 2) ≤ C) :
    open Classical in (O u).card ≤ 16 * C * ((O u).filter (Kept O R e τ u)).card :=
  card_small_values (fun _ _ ↦ mass_nonneg) mass_nonneg (sum_mass (h.stable_meets hτ) h.ne u) hC

/-- **The state increases slowly.** -/
theorem Reads.state_app_le (h : Reads O R e w) (hu : Full (app u d)) (hi : u.length = i)
    (hd : Kept O R e (actives O R e y k i) u d) (hy : k ≤ i + 1 → ¬ Heavy O R e (i + 1) (i + 1)
      (y (i + 1))) (hs : state O R e y k i u ≤ 1 / 2 - 1 / 2 ^ i)
    (hε : (i + 1) * 2 ^ (i + 2) ≤ 2 ^ (Num.k i).sqrt) :
    state O R e y k (i + 1) (app u d) ≤ 1 / 2 - 1 / 2 ^ (i + 1) := by
  classical
  subst hi
  set i := u.length
  let s := (Finset.range (i + 1)).filter fun j ↦ ¬ Heavy O R e i j (y j)
  have h1 : ∀ v, Meets R (actives O R e y k (i + 1)) v → Meets R (actives O R e y k i) v ∨
      ∃ j ∈ s, y j ∈ R j v := by
    rintro v ⟨j, σ, hj, hσ⟩
    obtain ⟨⟨hkj, hji, hH⟩, rfl⟩ := getElem?_actives.mp hj
    have hj1 : j ≠ i + 1 := by
      rintro rfl
      exact hy hkj hH
    by_cases hj2 : Heavy O R e i j (y j)
    · exact .inl ⟨j, _, getElem?_actives.mpr ⟨⟨hkj, by omega, hj2⟩, rfl⟩, hσ⟩
    · exact .inr ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (by omega), hj2⟩, hσ⟩
  have h2 := mass_le_add (O := O) h1 (latest e (i + 1)) (app u d)
  have hP : (0 : ℝ) < 2 ^ (Num.k i).sqrt := by positivity
  have h3 : ∀ j ∈ s, mass O (fun v ↦ y j ∈ R j v) (latest e (i + 1)) (app u d) ≤
      1 / 2 ^ (Num.k i).sqrt := fun j hj ↦ by
    obtain ⟨hj1, hj2⟩ := Finset.mem_filter.mp hj
    have hj1 := Finset.mem_range.mp hj1
    rw [mass_eq_of_le (h.stable j _) h.ne (le_latest (by omega))]
    rw [le_div_iff₀ hP, mul_comm]
    by_contra hc
    exact hj2 ⟨_, hu, by simp [i], (not_le.mp hc).le⟩
  have h4 : ∑ j ∈ s, mass O (fun v ↦ y j ∈ R j v) (latest e (i + 1)) (app u d) ≤
      1 / 2 ^ (i + 2) := by
    refine (Finset.sum_le_card_nsmul _ _ _ h3).trans ?_
    have h5 : (s.card : ℝ) ≤ i + 1 := by
      exact_mod_cast (Finset.card_filter_le _ _).trans (Finset.card_range _).le
    have h6 : ((i : ℝ) + 1) * 2 ^ (i + 2) ≤ 2 ^ (Num.k i).sqrt := by exact_mod_cast hε
    rw [nsmul_eq_mul, mul_one_div, div_le_div_iff₀ hP (by positivity), one_mul]
    exact (mul_le_mul_of_nonneg_right h5 (by positivity)).trans h6
  have h5 : mass O (Meets R (actives O R e y k i)) (latest e (i + 1)) (app u d) ≤
      (1 + 1 / 2 ^ (i + 1)) * (1 / 2 - 1 / 2 ^ i) := by
    rw [mass_eq_of_le (h.stable_meets length_actives.le) h.ne
      (latest_mono (Nat.le_succ i))]
    exact hd.trans (mul_le_mul_of_nonneg_left hs (by positivity))
  have h7 : (1 : ℝ) / 2 ^ i = 4 * (1 / 2 ^ (i + 2)) := by
    rw [pow_add]
    field_simp
    norm_num
  have h8 : (1 : ℝ) / 2 ^ (i + 1) = 2 * (1 / 2 ^ (i + 2)) := by
    rw [pow_succ _ (i + 1)]
    field_simp
  have h9 : (0 : ℝ) < 1 / 2 ^ (i + 2) := by positivity
  rw [h7, h8] at h5
  unfold state
  rw [h8]
  nlinarith

/-- **The start of the pruning.** At the first place under consideration the state is zero. -/
theorem state_start (hy : ¬ Heavy O R e k k (y k)) (hk : 1 ≤ k) (u : List ℕ) :
    state O R e y k k u ≤ 1 / 2 - 1 / 2 ^ k := by
  have h1 : ∀ v, Meets R (actives O R e y k k) v → False ∨ ∃ j ∈ (∅ : Finset ℕ), y j ∈ R j v := by
    rintro v ⟨j, σ, hj, -⟩
    obtain ⟨⟨hkj, hjk, hH⟩, -⟩ := getElem?_actives.mp hj
    obtain rfl := le_antisymm hjk hkj
    exact (hy hH).elim
  have h2 := mass_le_add (O := O) h1 (latest e k) u
  have h3 : ∀ n u, meas app O (fun _ ↦ False) n u = 0 := by
    intro n
    induction n with
    | zero => simp [meas]
    | succ n ih => simp [meas_succ, ih]
  rw [Finset.sum_empty, add_zero, mass, mass, h3] at h2
  have h4 : (1 : ℝ) / 2 ^ k ≤ 1 / 2 := one_div_le_one_div_of_le two_pos
    (by simpa using pow_le_pow_right₀ (one_le_two (α := ℝ)) hk)
  unfold state mass
  linarith

/-! ### Trees which agree up to some level -/

/-- Measures of events which are decided at the level `l` agree for trees which agree up to `l`. -/
theorem mass_congr {O' : List ℕ → Finset ℕ} {e l : ℕ} (hO : ∀ t, (O t).Nonempty)
    (hO' : ∀ t, (O' t).Nonempty) (h : ∀ t, t.length < l → O' t = O t) (hG : Stable O G e)
    (hH : Stable O' H e') (he : e ≤ l) (he' : e' ≤ l) (hGH : ∀ v, v.length = l → (H v ↔ G v))
    (hu : u.length ≤ l) : mass O' H e' u = mass O G e u := by
  rw [← mass_eq_of_le hG hO he, ← mass_eq_of_le hH hO' he']
  unfold mass
  obtain ⟨n, hn⟩ : ∃ n, l - u.length = n := ⟨_, rfl⟩
  rw [hn]
  induction n generalizing u with
  | zero =>
    have h1 := hGH u (by omega)
    by_cases h2 : G u
    · simp [meas, h2, h1.mpr h2]
    · simp [meas, h2, mt h1.mp h2]
  | succ n ih =>
    rw [meas_succ, meas_succ, h u (by omega)]
    congr 1
    exact Finset.sum_congr rfl fun d _ ↦ ih (by rw [length_app]; omega)
      (by rw [length_app]; omega)

/-- **The state is not changed by a change of the tree above some level.** -/
theorem Reads.state_congr {O' : List ℕ → Finset ℕ} {R' : ℕ → List ℕ → Set Str}
    {e' w' : ℕ → ℕ} {L l : ℕ} (h : Reads O R e w) (h' : Reads O' R' e' w') (hL : L < l)
    (hO : ∀ t, t.length < l → O' t = O t) (he : ∀ j < L, e j ≤ l) (he' : ∀ j < L, e' j ≤ l)
    (hR : ∀ j < L, ∀ v, v.length = l → R' j v = R j v)
    (hy : k ≤ L → ¬ Heavy O R e L L (y L)) (hy' : k ≤ L → ¬ Heavy O' R' e' L L (y L))
    (hu : u.length = L) : state O' R' e' y k L u = state O R e y k L u := by
  classical
  have h1 {j : ℕ} (hj : j < L) (σ : Str) : Heavy O' R' e' L j σ ↔ Heavy O R e L j σ := by
    refine exists_congr fun v ↦ and_congr_right fun _ ↦ and_congr_right fun hv ↦ ?_
    rw [mass_congr h.ne h'.ne hO (h.stable j σ) (h'.stable j σ) (he j hj) (he' j hj)
      (fun v hv ↦ by rw [hR j hj v hv]) (by omega)]
  have h2 {j : ℕ} (hj : j ≤ L) : Active O' R' e' y k L j ↔ Active O R e y k L j := by
    refine and_congr_right fun hkj ↦ and_congr_right fun _ ↦ ?_
    rcases hj.eq_or_lt with rfl | hj
    · exact iff_of_false (hy' hkj) (hy hkj)
    · exact h1 hj _
  have h3 : actives O' R' e' y k L = actives O R e y k L :=
    List.map_congr_left fun j hj ↦ by rw [h2 (by simpa [Nat.lt_succ_iff] using hj)]
  have h4 {j : ℕ} (hj : Active O R e y k L j) : j < L := by
    refine hj.2.1.lt_of_ne ?_
    rintro rfl
    exact hy hj.1 hj.2.2
  have hs : Stable O (Meets R (actives O R e y k L)) l := fun v hv d hd ↦
    exists_congr fun j ↦ exists_congr fun σ ↦ and_congr_right fun hj ↦
      h.stable j σ v ((he j (h4 (getElem?_actives.mp hj).1)).trans hv) d hd
  have hs' : Stable O' (Meets R' (actives O R e y k L)) l := fun v hv d hd ↦
    exists_congr fun j ↦ exists_congr fun σ ↦ and_congr_right fun hj ↦
      h'.stable j σ v ((he' j (h4 (getElem?_actives.mp hj).1)).trans hv) d hd
  unfold state
  rw [h3, ← mass_eq_of_le (h.stable_meets length_actives.le) h.ne (le_max_left (latest e L) l),
    ← mass_eq_of_le (h'.stable_meets length_actives.le) h'.ne (le_max_left (latest e' L) l),
    mass_eq_of_le hs h.ne (le_max_right _ _), mass_eq_of_le hs' h'.ne (le_max_right _ _)]
  refine mass_congr h.ne h'.ne hO hs hs' le_rfl le_rfl (fun v hv ↦ exists_congr fun j ↦
    exists_congr fun σ ↦ and_congr_right fun hj ↦ ?_) (hu.le.trans hL.le)
  rw [hR j (h4 (getElem?_actives.mp hj).1) v hv]

/-- **Nodes with a small state do not decide that the string belongs to the set.** -/
theorem Reads.notMem_of_state (h : Reads O R e w) (hu : Full u) (hi : u.length = i)
    (hs : state O R e y k i u < 1) (hkj : k ≤ j) (hji : j ≤ i) (hej : e j ≤ i) : y j ∉ R j u := by
  classical
  intro hy
  have h1 : mass O (fun v ↦ y j ∈ R j v) (e j) u = 1 := by
    rw [mass_of_decided (hej.trans hi.ge), ite_eq_left hy]
  have h2 : Active O R e y k i j := ⟨hkj, hji, u, hu, by omega, by
    rw [h1, mul_one]
    exact one_le_pow₀ one_le_two⟩
  have h3 : ∀ v, y j ∈ R j v → Meets R (actives O R e y k i) v ∨
      ∃ j ∈ (∅ : Finset ℕ), y j ∈ R j v := fun v hv ↦
    .inl ⟨j, _, getElem?_actives.mpr ⟨h2, rfl⟩, hv⟩
  have h4 := mass_le_add (O := O) h3 (latest e i) u
  rw [mass_eq_of_le (h.stable j _) h.ne (le_latest hji), h1, Finset.sum_empty, add_zero] at h4
  exact absurd hs (not_lt.mpr h4)

end TopologyByExample.Forcing.PointKept
