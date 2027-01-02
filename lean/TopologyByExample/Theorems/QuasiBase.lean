/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs

/-!
# Quasi-metrics from a countable base

A countable array of basic opens induces an asymmetric distance. Each row tests
whether the least index witnessing membership can increase. Distances decrease
with the index of the row. In a forward Cauchy sequence the least witness in
each row stabilizes, so a point realizing the limiting answers to the basic
membership questions is a symmetric limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Filter Set TopologicalSpace

namespace TopologyByExample

namespace QuasiBase

variable {X : Type*}

private def Tests (U : ℕ → Set X) (x y : X) : Prop :=
  ∀ j, x ∈ U j → ∃ k ≤ j, y ∈ U k

private theorem Tests.refl {U : ℕ → Set X} {x : X} : Tests U x x :=
  fun j hj ↦ ⟨j, le_rfl, hj⟩

private theorem Tests.trans {U : ℕ → Set X} {x y z : X}
    (h : Tests U x y) (h' : Tests U y z) : Tests U x z := by
  intro j hj
  obtain ⟨k, hk, hy⟩ := h j hj
  obtain ⟨l, hl, hz⟩ := h' k hy
  exact ⟨l, hl.trans hk, hz⟩

private theorem tests_eventually [TopologicalSpace X] {U : ℕ → Set X}
    (ho : ∀ j, IsOpen (U j)) (x : X) :
    ∀ᶠ y in 𝓝 x, Tests U x y := by
  classical
  by_cases h : ∃ j, x ∈ U j
  · filter_upwards [(ho _).mem_nhds (Nat.find_spec h)] with y hy j hj
    exact ⟨_, Nat.find_min' h hj, hy⟩
  · exact Eventually.of_forall fun _ j hj ↦ (h ⟨j, hj⟩).elim

private noncomputable def weight (i : ℕ) : ℝ := 1 / (i + 1 : ℝ)

private theorem weight_pos (i : ℕ) : 0 < weight i := by
  unfold weight
  positivity

private theorem weight_anti : Antitone weight := by
  intro i j hij
  exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hij)

variable (U : ℕ → ℕ → Set X)

open Classical in
private noncomputable def loss (x y : X) (i : ℕ) : ℝ :=
  if Tests (U i) x y then 0 else weight i

private noncomputable def d (x y : X) : ℝ := ⨆ i, loss U x y i

private theorem loss_le (x y : X) (i : ℕ) : loss U x y i ≤ weight i := by
  unfold loss
  split
  · exact (weight_pos _).le
  · exact le_rfl

private theorem d_nonneg (x y : X) : 0 ≤ d U x y := by
  refine Real.iSup_nonneg fun i ↦ ?_
  unfold loss
  split
  · exact le_rfl
  · exact (weight_pos _).le

private theorem tests_of_lt {x y : X} {i : ℕ} (h : d U x y < weight i) :
    Tests (U i) x y := by
  have hb : BddAbove (range (loss U x y)) := by
    refine ⟨weight 0, ?_⟩
    rintro _ ⟨j, rfl⟩
    exact (loss_le _ _ _ _).trans (weight_anti (Nat.zero_le _))
  by_contra hn
  have hl := (le_ciSup hb i).trans_lt h
  simp [loss, hn] at hl

private theorem d_self (x : X) : d U x x = 0 := by
  exact le_antisymm (ciSup_le fun _ ↦ by simp [loss, Tests.refl]) (d_nonneg _ _ _)

private theorem d_triangle (x y z : X) : d U x z ≤ d U x y + d U y z := by
  refine ciSup_le fun i ↦ ?_
  by_cases h : weight i ≤ d U x y + d U y z
  · exact (loss_le _ _ _ _).trans h
  have hxy : d U x y < weight i := lt_of_le_of_lt (le_add_of_nonneg_right (d_nonneg _ _ _))
    (lt_of_not_ge h)
  have hyz : d U y z < weight i := lt_of_le_of_lt (le_add_of_nonneg_left (d_nonneg _ _ _))
    (lt_of_not_ge h)
  rw [loss, ite_eq_left ((tests_of_lt U hxy).trans (tests_of_lt U hyz))]
  exact add_nonneg (d_nonneg _ _ _) (d_nonneg _ _ _)

private theorem small_of_tests {x y : X} {N : ℕ}
    (h : ∀ i ∈ Iio N, Tests (U i) x y) : d U x y ≤ weight N := by
  refine ciSup_le fun i ↦ ?_
  rcases lt_or_ge i N with hi | hi
  · rw [loss, ite_eq_left (h i hi)]
    exact (weight_pos _).le
  · exact (loss_le _ _ _ _).trans (weight_anti hi)

private theorem ball_mem [TopologicalSpace X] (ho : ∀ i j, IsOpen (U i j))
    (x : X) (ε : ℝ) (hε : 0 < ε) :
    {y | d U x y < ε} ∈ 𝓝 x := by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  have h : ∀ᶠ y in 𝓝 x, ∀ i ∈ Iio N, Tests (U i) x y :=
    (eventually_all_finite (finite_Iio N)).2 fun i _ ↦ tests_eventually (ho i) x
  exact h.mono fun _ hy ↦ (small_of_tests U hy).trans_lt hN

private theorem stable {V : ℕ → Set X} {u : ℕ → X}
    (h : ∃ N, ∀ n ≥ N, ∀ m ≥ n, Tests V (u n) (u m)) :
    (∀ᶠ n in atTop, ∀ j, u n ∉ V j) ∨
    ∃ j, ∀ᶠ n in atTop, u n ∈ V j ∧ ∀ k < j, u n ∉ V k := by
  classical
  obtain ⟨N, hN⟩ := h
  by_cases he : ∃ j, ∃ n ≥ N, u n ∈ V j
  · obtain ⟨n, hn, hx⟩ := Nat.find_spec he
    refine .inr ⟨Nat.find he, ?_⟩
    filter_upwards [eventually_ge_atTop n] with m hm
    have hl (k) (hk : k < Nat.find he) (hy : u m ∈ V k) : False :=
      Nat.find_min he hk ⟨m, hn.trans hm, hy⟩
    obtain ⟨k, hk, hy⟩ := hN n hn m hm _ hx
    have heq : k = Nat.find he := hk.eq_of_not_lt fun hlt ↦ hl k hlt hy
    exact ⟨heq ▸ hy, hl⟩
  · exact .inl (eventually_atTop.2 ⟨N, fun n hn j hj ↦ he ⟨j, n, hn, hj⟩⟩)

private theorem tests_of_stable {V : ℕ → Set X} {u : ℕ → X} {x : X}
    (h : ∃ N, ∀ n ≥ N, ∀ m ≥ n, Tests V (u n) (u m))
    (hx : ∀ j, x ∈ V j ↔ ∀ᶠ n in atTop, u n ∈ V j) :
    ∀ᶠ n in atTop, Tests V x (u n) ∧ Tests V (u n) x := by
  rcases stable h with h | ⟨j, hj⟩
  · filter_upwards [h] with n hn
    refine ⟨fun i hi ↦ ?_, fun i hi ↦ (hn i hi).elim⟩
    obtain ⟨m, hm, hm'⟩ := (h.and ((hx i).1 hi)).exists
    exact (hm i hm').elim
  · have hxj := (hx j).2 (hj.mono fun _ h' ↦ h'.1)
    filter_upwards [hj] with n hn
    constructor
    · intro i hi
      obtain ⟨m, hm, hm'⟩ := (hj.and ((hx i).1 hi)).exists
      exact ⟨j, le_of_not_gt fun hl ↦ hm.2 i hl hm', hn.1⟩
    · exact fun i hi ↦ ⟨j, le_of_not_gt fun hl ↦ hn.2 i hl hi, hxj⟩

variable [TopologicalSpace X]

private theorem basis (ho : ∀ i j, IsOpen (U i j)) {B : ℕ → Set X}
    (hb : IsTopologicalBasis (range B))
    (hs : ∀ k, ∃ i, ∀ x y, Tests (U i) x y → x ∈ B k → y ∈ B k) (x : X) :
    (𝓝 x).HasBasis (fun ε : ℝ ↦ 0 < ε) (fun ε ↦ {y | d U x y < ε}) := by
  constructor
  intro s
  constructor
  · intro h
    obtain ⟨_, ⟨k, rfl⟩, hx, hsub⟩ := hb.mem_nhds_iff.mp h
    obtain ⟨i, hi⟩ := hs k
    exact ⟨weight i, weight_pos i, fun _ hy ↦ hsub (hi _ _ (tests_of_lt U hy) hx)⟩
  · rintro ⟨ε, hε, hsub⟩
    exact mem_of_superset (ball_mem U ho x ε hε) hsub

variable [T0Space X]

private noncomputable def metric (ho : ∀ i j, IsOpen (U i j)) {B : ℕ → Set X}
    (hb : IsTopologicalBasis (range B))
    (hs : ∀ k, ∃ i, ∀ x y, Tests (U i) x y → x ∈ B k → y ∈ B k) :
    CompatibleQuasiMetric X where
  d := d U
  nonneg := d_nonneg U
  self := d_self U
  triangle := d_triangle U
  basis := basis U ho hb hs
  sep := by
    have spec (x y) (h : d U x y = 0) : y ⤳ x := by
      apply specializes_iff_forall_open.2
      intro s hso hx
      obtain ⟨ε, hε, hsub⟩ := (basis U ho hb hs x).mem_iff.1 (hso.mem_nhds hx)
      exact hsub (show d U x y < ε from h.symm ▸ hε)
    exact fun x y hxy hyx ↦
      (inseparable_iff_specializes_and.2 ⟨spec y x hyx, spec x y hxy⟩).eq

omit [TopologicalSpace X] [T0Space X] in
private theorem row_control {V : ℕ → Set X} {u : ℕ → X}
    (h : ∃ N, ∀ n ≥ N, ∀ m ≥ n, Tests V (u n) (u m))
    (hne : ∀ᶠ n in atTop, ∃ j, u n ∈ V j) :
    ∃ j, ∀ᶠ n in atTop, u n ∈ V j := by
  rcases stable h with h | ⟨j, hj⟩
  · obtain ⟨_, hm, j, hj⟩ := (h.and hne).exists
    exact (hm j hj).elim
  · exact ⟨j, hj.mono fun _ h' ↦ h'.1⟩

end QuasiBase

open QuasiBase

variable {X : Type*} [TopologicalSpace X] [T0Space X]

/-- Every second countable T₀ space admits a compatible quasi-metric. -/
theorem quasiMetrizable_of_secondCountable [SecondCountableTopology X] :
    QuasiMetrizableSpace X := by
  obtain ⟨b, hc, _, hb⟩ := exists_countable_basis X
  obtain ⟨B, he⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  have hb' : IsTopologicalBasis (range B) := he ▸ hb.insert_empty
  refine ⟨metric (fun i _ ↦ B i) (fun i _ ↦ hb'.isOpen (mem_range_self i)) hb' ?_⟩
  intro k
  refine ⟨k, fun x y h hx ↦ ?_⟩
  obtain ⟨_, _, hy⟩ := h 0 hx
  exact hy

/-- Countably many covers suffice for completeness if every sequence whose basic
membership answers stabilize and which eventually chooses a member of each
eventually visited cover has a point realizing its limiting answers. -/
theorem complete_of_covers (B : ℕ → Set X) (hb : IsTopologicalBasis (range B))
    {ι : Type*} [Countable ι] (C : ι → Set ℕ)
    (hr : ∀ u : ℕ → X, (∀ k, (∀ᶠ n in atTop, u n ∈ B k) ∨ (∀ᶠ n in atTop, u n ∉ B k)) →
      (∀ i, (∀ᶠ n in atTop, ∃ k ∈ C i, u n ∈ B k) → ∃ k ∈ C i, ∀ᶠ n in atTop, u n ∈ B k) →
      ∃ x, ∀ k, x ∈ B k ↔ ∀ᶠ n in atTop, u n ∈ B k) :
    CompletelyQuasiMetrizableSpace X := by
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ ⊕ ι)
  let R : ℕ → Set ℕ := Sum.elim (fun k ↦ {k}) C ∘ f
  have single (k : ℕ) : ∃ i, R i = {k} := by
    obtain ⟨i, hi⟩ := hf (.inl k)
    exact ⟨i, by simp [R, hi]⟩
  let W (i j : ℕ) := {x | j ∈ R i ∧ x ∈ B j}
  have ho (i j) : IsOpen (W i j) := by
    by_cases h : j ∈ R i
    · simpa [W, h] using hb.isOpen (mem_range_self j)
    · simp [W, h]
  have hs (k) : ∃ i, ∀ x y, Tests (W i) x y → x ∈ B k → y ∈ B k := by
    obtain ⟨i, hi⟩ := single k
    refine ⟨i, fun x y h hx ↦ ?_⟩
    obtain ⟨j, _, hj, hy⟩ := h k ⟨by simp [hi], hx⟩
    have he : j = k := by simpa [hi] using hj
    exact he ▸ hy
  refine ⟨metric W ho hb hs, fun u hu ↦ ?_⟩
  have hc (i) : ∃ N, ∀ n ≥ N, ∀ m ≥ n, Tests (W i) (u n) (u m) := by
    obtain ⟨N, hN⟩ := hu _ (weight_pos i)
    exact ⟨N, fun n hn m hm ↦ tests_of_lt W (hN n hn m hm)⟩
  have hmem (k) : (∀ᶠ n in atTop, u n ∈ B k) ∨ (∀ᶠ n in atTop, u n ∉ B k) := by
    obtain ⟨i, hi⟩ := single k
    rcases stable (hc i) with h | ⟨j, hj⟩
    · exact .inr (h.mono fun _ hn hx ↦ hn k ⟨by simp [hi], hx⟩)
    obtain ⟨_, ⟨hjk, _⟩, _⟩ := hj.exists
    have he : j = k := by simpa [hi] using hjk
    exact .inl (he ▸ hj.mono fun _ hn ↦ hn.1.2)
  have hcov (l) (h : ∀ᶠ n in atTop, ∃ k ∈ C l, u n ∈ B k) :
      ∃ k ∈ C l, ∀ᶠ n in atTop, u n ∈ B k := by
    obtain ⟨i, hi⟩ := hf (.inr l)
    have he : R i = C l := by simp [R, hi]
    obtain ⟨j, hj⟩ := row_control (hc i) (by simpa [W, he] using h)
    obtain ⟨_, hj', _⟩ := hj.exists
    exact ⟨j, he ▸ hj', hj.mono fun _ hn ↦ hn.2⟩
  obtain ⟨x, hx⟩ := hr u hmem hcov
  have hW (i j) : x ∈ W i j ↔ ∀ᶠ n in atTop, u n ∈ W i j := by
    exact ⟨fun hj ↦ ((hx j).mp hj.2).mono fun _ hn ↦ ⟨hj.1, hn⟩,
      fun he ↦ ⟨he.exists.choose_spec.1, (hx j).mpr (he.mono fun _ hn ↦ hn.2)⟩⟩
  refine ⟨x, fun ε hε ↦ ?_⟩
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  have hall : ∀ᶠ n in atTop, ∀ i ∈ Iio N, Tests (W i) x (u n) ∧ Tests (W i) (u n) x :=
    (eventually_all_finite (finite_Iio N)).2 fun i _ ↦ tests_of_stable (hc i) (hW i)
  filter_upwards [hall] with n hn
  exact ⟨(small_of_tests W (fun i hi ↦ (hn i hi).1)).trans_lt hN,
    (small_of_tests W (fun i hi ↦ (hn i hi).2)).trans_lt hN⟩

end TopologyByExample
