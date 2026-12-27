/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.Consolidated.GeneralLayer019
import TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SparseTwin085

/-!
# A regular submetrizable space which is not completely regular

Partition the real line into sets `D₀, D₁, …`, each of which meets every residual subset of every
interval. Take countably many copies of the line. In the `n`-th copy a point of `D_j` has as
neighbourhoods cones of isolated points in the `j`-th and the `(j + 1)`-st of countably many
rational half-planes. Finally add a point at infinity; its neighbourhoods contain in all but
finitely many copies everything of level greater than some number.

The space is regular, and four real functions separate its points. By the Baire category theorem a
continuous function that is at least `a` on `D_j ∩ I`, for an interval `I`, is almost at least `a`
on `D_{j+1} ∩ J` for some interval `J ⊆ I`. So no continuous function separates the point at
infinity from the closed set formed by the copies of `D₀`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RationalCones

open FrontierMined

private theorem exists_level : ∃ l : ℝ → ℕ, ∀ (U : ℕ → Set ℝ), (∀ m, IsOpen (U m) ∧ Dense (U m)) →
    ∀ a b : ℝ, a < b → ∀ j, ∃ x ∈ Ioo a b, (∀ m, x ∈ U m) ∧ l x = j := by
  obtain ⟨Z, hZ⟩ := BrandenburgMysior.exists_partition (X := ℝ) (aleph0_le_mk ℝ)
    BernsteinNiemytzkiCorkscrew.targetSet
    (BernsteinNiemytzkiCorkscrew.cardinal_target_le.trans mk_real.ge)
  refine ⟨fun x ↦ (Z x).toNat, fun U hU a b hab j ↦ ?_⟩
  obtain ⟨p, hap, hpb⟩ := exists_rat_btwn hab
  obtain ⟨r, hpr, hrb⟩ := exists_rat_btwn hpb
  let t : BernsteinNiemytzkiCorkscrew.Target :=
    (fun m ↦ ⟨U m, hU m⟩, ⟨(p, r), by exact_mod_cast hpr⟩)
  have h1 := hZ t ((BernsteinNiemytzkiCorkscrew.cardinal_targetSet t).trans mk_real.symm) j
  have h2 : Nonempty ↥(BernsteinNiemytzkiCorkscrew.targetSet t ∩ Z ⁻¹' {(j : ℤ)}) := by
    rw [← mk_ne_zero_iff, h1]
    exact mk_ne_zero ℝ
  obtain ⟨x, ⟨hx, hxI⟩, hxZ⟩ := h2
  refine ⟨x, ⟨hap.trans hxI.1, hxI.2.trans hrb⟩, mem_iInter.mp hx, ?_⟩
  change (Z x).toNat = j
  rw [show Z x = j from hxZ, Int.toNat_natCast]

private def level : ℝ → ℕ := exists_level.choose

private theorem level_spec {U : ℕ → Set ℝ} (hU : ∀ m, IsOpen (U m) ∧ Dense (U m)) {a b : ℝ}
    (hab : a < b) (j : ℕ) : ∃ x ∈ Ioo a b, (∀ m, x ∈ U m) ∧ level x = j :=
  exists_level.choose_spec U hU a b hab j

/-- The points of the space. -/
private inductive P : Type
  /-- The point at infinity. -/
  | top : P
  /-- A point of a copy of the real line. -/
  | ax (n : ℕ) (x : ℝ) : P
  /-- An isolated point: the copy, the half-plane, the abscissa and the index of the height. -/
  | iso (n j : ℕ) (q : ℚ) (m : ℕ) : P

open P

/-- The neighbourhoods of a point of a line. -/
private def cone (n : ℕ) (x : ℝ) (k : ℕ) : Set P :=
  {p | p = ax n x ∨ ∃ j q m, p = iso n j q m ∧ (j = level x ∨ j = level x + 1) ∧ k ≤ m ∧
    |(q : ℝ) - x| < 1 / ((m : ℝ) + 1)}

/-- The neighbourhoods of the point at infinity. -/
private def tail (k : ℕ) : Set P :=
  {p | p = top ∨ (∃ n x, p = ax n x ∧ k ≤ n ∧ k < level x) ∨
    ∃ n j q m, p = iso n j q m ∧ k ≤ n ∧ k < j}

private theorem cone_anti (n x) : Antitone (cone n x) := fun _ _ h _ hp ↦
  hp.imp_right fun ⟨j, q, m, h1, h2, h3, h4⟩ ↦ ⟨j, q, m, h1, h2, h.trans h3, h4⟩

private theorem tail_anti : Antitone tail := fun _ _ h _ hp ↦
  hp.imp_right fun hp ↦ hp.imp (fun ⟨n, x, h1, h2, h3⟩ ↦ ⟨n, x, h1, h.trans h2, h.trans_lt h3⟩)
    fun ⟨n, j, q, m, h1, h2, h3⟩ ↦ ⟨n, j, q, m, h1, h.trans h2, h.trans_lt h3⟩

private instance : TopologicalSpace P where
  IsOpen U := (top ∈ U → ∃ k, tail k ⊆ U) ∧ ∀ n x, ax n x ∈ U → ∃ k, cone n x k ⊆ U
  isOpen_univ := ⟨fun _ ↦ ⟨0, subset_univ _⟩, fun _ _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun h ↦ ?_, fun n x h ↦ ?_⟩
    · obtain ⟨k, hk⟩ := hU.1 h.1
      obtain ⟨l, hl⟩ := hV.1 h.2
      exact ⟨max k l, subset_inter ((tail_anti (le_max_left k l)).trans hk)
        ((tail_anti (le_max_right k l)).trans hl)⟩
    · obtain ⟨k, hk⟩ := hU.2 n x h.1
      obtain ⟨l, hl⟩ := hV.2 n x h.2
      exact ⟨max k l, subset_inter ((cone_anti n x (le_max_left k l)).trans hk)
        ((cone_anti n x (le_max_right k l)).trans hl)⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨U, hU, h⟩ ↦ ?_, fun n x ⟨U, hU, h⟩ ↦ ?_⟩
    · obtain ⟨k, hk⟩ := (hS U hU).1 h
      exact ⟨k, hk.trans (subset_sUnion_of_mem hU)⟩
    · obtain ⟨k, hk⟩ := (hS U hU).2 n x h
      exact ⟨k, hk.trans (subset_sUnion_of_mem hU)⟩

private theorem isOpen_iff {U : Set P} : IsOpen U ↔ (top ∈ U → ∃ k, tail k ⊆ U) ∧
    ∀ n x, ax n x ∈ U → ∃ k, cone n x k ⊆ U := Iff.rfl

private theorem isOpen_cone (n x k) : IsOpen (cone n x k) := by
  refine isOpen_iff.mpr ⟨fun h ↦ ?_, fun n' x' h ↦ ?_⟩
  · rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h
  · rcases h with h | ⟨_, _, _, h, -⟩
    · cases h
      exact ⟨k, subset_rfl⟩
    · cases h

private theorem isOpen_tail (k) : IsOpen (tail k) := by
  refine isOpen_iff.mpr ⟨fun h ↦ ⟨k, subset_rfl⟩, fun n' x' h ↦ ?_⟩
  rcases h with h | ⟨_, _, h, h1, h2⟩ | ⟨_, _, _, _, h, -⟩
  · cases h
  · cases h
    refine ⟨0, ?_⟩
    rintro p (rfl | ⟨j, q, m, rfl, hj, -⟩)
    · exact .inr (.inl ⟨_, _, rfl, h1, h2⟩)
    · exact .inr (.inr ⟨_, _, _, _, rfl, h1, by omega⟩)
  · cases h

private theorem isOpen_iso (n j q m) : IsOpen ({iso n j q m} : Set P) :=
  isOpen_iff.mpr ⟨fun h ↦ (nomatch (h : top = iso n j q m)),
    fun n' x' h ↦ (nomatch (h : ax n' x' = iso n j q m))⟩

private theorem mem_cone (n x k) : ax n x ∈ cone n x k := .inl rfl

private theorem mem_tail (k) : top ∈ tail k := .inl rfl

private theorem nhds_ax (n x) : (𝓝 (ax n x)).HasBasis (fun _ : ℕ ↦ True) (cone n x) :=
  ⟨fun s ↦ by
    constructor
    · intro h
      obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp h
      obtain ⟨k, hk⟩ := (isOpen_iff.mp ho).2 n x hx
      exact ⟨k, trivial, hk.trans hU⟩
    · rintro ⟨k, -, hk⟩
      exact mem_of_superset ((isOpen_cone n x k).mem_nhds (mem_cone n x k)) hk⟩

private theorem nhds_top : (𝓝 top).HasBasis (fun _ : ℕ ↦ True) tail :=
  ⟨fun s ↦ by
    constructor
    · intro h
      obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp h
      obtain ⟨k, hk⟩ := (isOpen_iff.mp ho).1 hx
      exact ⟨k, trivial, hk.trans hU⟩
    · rintro ⟨k, -, hk⟩
      exact mem_of_superset ((isOpen_tail k).mem_nhds (mem_tail k)) hk⟩

/-- A cone is disjoint from small cones at other points. -/
private theorem isClosed_cone (n x k) : IsClosed (cone n x k) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun _ ↦ ⟨n + 1, ?_⟩, fun n' x' h ↦ ?_⟩)
  · rintro p hp (rfl | ⟨j, q, m, rfl, -⟩)
    · rcases hp with h | ⟨_, _, h, h1, -⟩ | ⟨_, _, _, _, h, -⟩ <;> cases h
      omega
    · rcases hp with h | ⟨_, _, h, -⟩ | ⟨_, _, _, _, h, h1, -⟩ <;> cases h
      omega
  · by_cases hn : n' = n
    · subst hn
      have hx : x' ≠ x := fun hx ↦ h (hx ▸ mem_cone n' x k)
      obtain ⟨l, hl⟩ := exists_nat_one_div_lt (half_pos (abs_pos.mpr (sub_ne_zero.mpr hx)))
      refine ⟨l, ?_⟩
      rintro p (rfl | ⟨j, q, m, rfl, -, hm, hq⟩)
      · exact h
      · rintro (h | ⟨_, _, _, h, -, -, hq'⟩) <;> cases h
        have h1 : 1 / ((m : ℝ) + 1) ≤ 1 / ((l : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hm)
        have h2 : |x' - x| ≤ |(q : ℝ) - x'| + |(q : ℝ) - x| := by
          rw [abs_sub_comm (q : ℝ) x']
          simpa using abs_add_le (x' - q) ((q : ℝ) - x)
        linarith
    · refine ⟨0, ?_⟩
      rintro p (rfl | ⟨j, q, m, rfl, -⟩)
      · exact h
      · rintro (h | ⟨_, _, _, h, -⟩) <;> cases h
        exact hn rfl

private theorem closure_tail (k) : closure (tail (k + 1)) ⊆ tail k := by
  rintro (_ | ⟨n, x⟩ | ⟨n, j, q, m⟩) h
  · exact mem_tail k
  · obtain ⟨p, hp, hp'⟩ := mem_closure_iff.mp h _ (isOpen_cone n x 0) (mem_cone n x 0)
    refine .inr (.inl ⟨_, _, rfl, ?_⟩)
    rcases hp with rfl | ⟨j, q, m, rfl, hj, -⟩
    · rcases hp' with h | ⟨_, _, h, h1, h2⟩ | ⟨_, _, _, _, h, -⟩ <;> cases h
      omega
    · rcases hp' with h | ⟨_, _, h, -⟩ | ⟨_, _, _, _, h, h1, h2⟩ <;> cases h
      omega
  · obtain ⟨p, rfl, hp'⟩ := mem_closure_iff.mp h _ (isOpen_iso n j q m) rfl
    exact tail_anti k.le_succ hp'

private theorem isClosed_iso (n j q m) : IsClosed ({iso n j q m} : Set P) := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr ⟨fun _ ↦ ⟨j, ?_⟩, fun n' x' _ ↦ ⟨m + 1, ?_⟩⟩)
  · rintro _ hp rfl
    rcases hp with h | ⟨_, _, h, -⟩ | ⟨_, _, _, _, h, -, h1⟩ <;> cases h
    omega
  · rintro _ hp rfl
    rcases hp with h | ⟨_, _, _, h, -, h1, -⟩ <;> cases h
    omega

private instance : RegularSpace P := by
  refine .of_exists_mem_nhds_isClosed_subset ?_
  rintro (_ | ⟨n, x⟩ | ⟨n, j, q, m⟩) s hs
  · obtain ⟨k, -, hk⟩ := nhds_top.mem_iff.mp hs
    exact ⟨_, mem_of_superset ((isOpen_tail (k + 1)).mem_nhds (mem_tail _)) subset_closure,
      isClosed_closure, (closure_tail k).trans hk⟩
  · obtain ⟨k, -, hk⟩ := (nhds_ax n x).mem_iff.mp hs
    exact ⟨_, (isOpen_cone n x k).mem_nhds (mem_cone n x k), isClosed_cone n x k, hk⟩
  · exact ⟨_, (isOpen_iso n j q m).mem_nhds rfl, isClosed_iso n j q m,
      singleton_subset_iff.mpr (mem_of_mem_nhds hs)⟩

/-! ### Submetrizability -/

private theorem continuous_of_bound {f : P → ℝ} (h0 : f top = 0)
    (hax : ∀ n x, |f (ax n x)| ≤ 2 / ((n : ℝ) + 1))
    (hiso : ∀ n j q m, |f (iso n j q m)| ≤ 2 / ((n : ℝ) + 1))
    (hc : ∀ n x, ∀ ε > 0, ∃ k : ℕ, ∀ j (q : ℚ) m, k ≤ m → |(q : ℝ) - x| < 1 / ((m : ℝ) + 1) →
      |f (iso n j q m) - f (ax n x)| < ε) : Continuous f := by
  refine continuous_iff_continuousAt.mpr ?_
  rintro (_ | ⟨n, x⟩ | ⟨n, j, q, m⟩)
  · refine (nhds_top.tendsto_iff Metric.nhds_basis_ball).mpr fun ε hε ↦ ?_
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (half_pos hε)
    have key {n : ℕ} (hn : k ≤ n) : 2 / ((n : ℝ) + 1) < ε := by
      have h1 : 1 / ((n : ℝ) + 1) ≤ 1 / ((k : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hn)
      have h2 : 2 / ((n : ℝ) + 1) = 2 * (1 / ((n : ℝ) + 1)) := by ring
      linarith
    refine ⟨k, trivial, ?_⟩
    rintro p (rfl | ⟨n, x, rfl, hn, -⟩ | ⟨n, j, q, m, rfl, hn, -⟩)
    · exact Metric.mem_ball_self hε
    · rw [Metric.mem_ball, Real.dist_eq, h0, sub_zero]
      exact (hax n x).trans_lt (key hn)
    · rw [Metric.mem_ball, Real.dist_eq, h0, sub_zero]
      exact (hiso n j q m).trans_lt (key hn)
  · refine ((nhds_ax n x).tendsto_iff Metric.nhds_basis_ball).mpr fun ε hε ↦ ?_
    obtain ⟨k, hk⟩ := hc n x ε hε
    refine ⟨k, trivial, ?_⟩
    rintro p (rfl | ⟨j, q, m, rfl, -, hm, hq⟩)
    · exact Metric.mem_ball_self hε
    · exact hk j q m hm hq
  · exact (continuousAt_const (y := f (iso n j q m))).congr
      (mem_of_superset ((isOpen_iso n j q m).mem_nhds rfl) fun p hp ↦
        congrArg f (show iso n j q m = p from (show p = iso n j q m from hp).symm))

/-- Four real functions that together separate the points. -/
private def coord : P → ℝ × ℝ × ℝ × ℝ
  | top => (0, 0, 0, 0)
  | ax n x => (1 / ((n : ℝ) + 1), Real.arctan x / ((n : ℝ) + 1), 0, 0)
  | iso n j q m => (1 / ((n : ℝ) + 1), Real.arctan q / ((n : ℝ) + 1),
      1 / (((n : ℝ) + 1) * ((m : ℝ) + 1)), 1 / (((n : ℝ) + 1) * ((m : ℝ) + 1) * ((j : ℝ) + 1)))

private theorem arctan_bound (x : ℝ) (n : ℕ) :
    |Real.arctan x / ((n : ℝ) + 1)| ≤ 2 / ((n : ℝ) + 1) := by
  rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
  refine div_le_div_of_nonneg_right (abs_le.mpr ⟨?_, ?_⟩) (by positivity)
  · linarith [Real.neg_pi_div_two_lt_arctan x, Real.pi_le_four]
  · linarith [Real.arctan_lt_pi_div_two x, Real.pi_le_four]

private theorem frac_bound {n : ℕ} {t : ℝ} (ht : 1 ≤ t) :
    |1 / (((n : ℝ) + 1) * t)| ≤ 2 / ((n : ℝ) + 1) := by
  have h0 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  rw [abs_of_pos (by positivity), div_le_div_iff₀ (by positivity) h0]
  nlinarith

private theorem small_frac {n : ℕ} {ε : ℝ} (hε : 0 < ε) : ∃ k : ℕ, ∀ m, k ≤ m → ∀ t : ℝ, 1 ≤ t →
    |1 / (((n : ℝ) + 1) * ((m : ℝ) + 1) * t) - 0| < ε := by
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
  refine ⟨k, fun m hm t ht ↦ ?_⟩
  rw [sub_zero, abs_of_pos (by positivity)]
  refine lt_of_le_of_lt ?_ hk
  refine one_div_le_one_div_of_le (by positivity) ?_
  have h1 : (k : ℝ) + 1 ≤ (m : ℝ) + 1 := by exact_mod_cast Nat.succ_le_succ hm
  have h2 : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [n.cast_nonneg (α := ℝ)]
  calc (k : ℝ) + 1 ≤ (m : ℝ) + 1 := h1
    _ ≤ ((n : ℝ) + 1) * ((m : ℝ) + 1) := le_mul_of_one_le_left (by positivity) h2
    _ ≤ _ := le_mul_of_one_le_right (by positivity) ht

private theorem continuous_coord : Continuous coord := by
  have h1 (m : ℕ) : (1 : ℝ) ≤ (m : ℝ) + 1 := by linarith [m.cast_nonneg (α := ℝ)]
  refine Continuous.prodMk ?_ (Continuous.prodMk ?_ (Continuous.prodMk ?_ ?_))
  · refine continuous_of_bound rfl (fun n x ↦ ?_) (fun n j q m ↦ ?_) fun n x ε hε ↦
      ⟨0, fun j q m _ _ ↦ ?_⟩
    · simpa [coord] using frac_bound (n := n) le_rfl
    · simpa [coord] using frac_bound (n := n) le_rfl
    · simpa [coord] using hε
  · refine continuous_of_bound rfl (fun n x ↦ arctan_bound x n) (fun n j q m ↦ arctan_bound q n)
      fun n x ε hε ↦ ?_
    obtain ⟨δ, hδ, h⟩ := Metric.continuous_iff.mp
      (Real.continuous_arctan.div_const ((n : ℝ) + 1)) x ε hε
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hδ
    refine ⟨k, fun j q m hm hq ↦ h q ?_⟩
    rw [Real.dist_eq]
    exact hq.trans_le ((one_div_le_one_div_of_le (by positivity)
      (by exact_mod_cast Nat.succ_le_succ hm)).trans hk.le)
  · refine continuous_of_bound rfl (fun n x ↦ ?_) (fun n j q m ↦ frac_bound (h1 m))
      fun n x ε hε ↦ ?_
    · simp only [abs_zero]
      positivity
    · obtain ⟨k, hk⟩ := small_frac (n := n) hε
      refine ⟨k, fun j q m hm _ ↦ ?_⟩
      simpa [coord] using hk m hm 1 le_rfl
  · refine continuous_of_bound rfl (fun n x ↦ ?_) (fun n j q m ↦ ?_) fun n x ε hε ↦ ?_
    · simp only [abs_zero]
      positivity
    · simp only [mul_assoc]
      exact frac_bound (one_le_mul_of_one_le_of_one_le (h1 m) (h1 j))
    · obtain ⟨k, hk⟩ := small_frac (n := n) hε
      exact ⟨k, fun j q m hm _ ↦ hk m hm _ (h1 j)⟩

private theorem one_div_inj' {a b : ℝ} (h : 1 / a = 1 / b) : a = b := by
  rw [one_div, one_div] at h
  exact inv_injective h

private theorem inv_inj {n n' : ℕ} (h : 1 / ((n : ℝ) + 1) = 1 / ((n' : ℝ) + 1)) : n = n' := by
  have h1 := one_div_inj' h
  exact_mod_cast add_right_cancel h1

private theorem injective_coord : Function.Injective coord := by
  have hpos (n : ℕ) : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  rintro (_ | ⟨n, x⟩ | ⟨n, j, q, m⟩) (_ | ⟨n', x'⟩ | ⟨n', j', q', m'⟩) h
  · rfl
  · exact ((one_div_pos.mpr (hpos n')).ne (Prod.ext_iff.mp h).1).elim
  · exact ((one_div_pos.mpr (hpos n')).ne (Prod.ext_iff.mp h).1).elim
  · exact ((one_div_pos.mpr (hpos n)).ne' (Prod.ext_iff.mp h).1).elim
  · obtain rfl := inv_inj (Prod.ext_iff.mp h).1
    have h2 := (Prod.ext_iff.mp (Prod.ext_iff.mp h).2).1
    rw [Real.arctan_injective ((div_left_inj₀ (hpos n).ne').mp h2)]
  · have h2 := (Prod.ext_iff.mp (Prod.ext_iff.mp (Prod.ext_iff.mp h).2).2).1
    exact ((one_div_pos.mpr (mul_pos (hpos n') (hpos m'))).ne h2).elim
  · exact ((one_div_pos.mpr (hpos n)).ne' (Prod.ext_iff.mp h).1).elim
  · have h2 := (Prod.ext_iff.mp (Prod.ext_iff.mp (Prod.ext_iff.mp h).2).2).1
    exact ((one_div_pos.mpr (mul_pos (hpos n) (hpos m))).ne' h2).elim
  · obtain rfl := inv_inj (Prod.ext_iff.mp h).1
    have h2 := (Prod.ext_iff.mp (Prod.ext_iff.mp h).2).1
    have h3 := (Prod.ext_iff.mp (Prod.ext_iff.mp (Prod.ext_iff.mp h).2).2).1
    have h4 := (Prod.ext_iff.mp (Prod.ext_iff.mp (Prod.ext_iff.mp h).2).2).2
    have h5 : (q : ℝ) = q' := Real.arctan_injective ((div_left_inj₀ (hpos n).ne').mp h2)
    have h6 : (m : ℝ) + 1 = m' + 1 := mul_left_cancel₀ (hpos n).ne' (one_div_inj' h3)
    obtain rfl : m = m' := by exact_mod_cast add_right_cancel h6
    have h7 : (j : ℝ) + 1 = j' + 1 :=
      mul_left_cancel₀ (mul_pos (hpos n) (hpos m)).ne' (one_div_inj' h4)
    obtain rfl : j = j' := by exact_mod_cast add_right_cancel h7
    obtain rfl : q = q' := by exact_mod_cast h5
    rfl

private instance : SubmetrizableSpace P :=
  ⟨⟨TopologicalSpace.induced coord inferInstance, continuous_iff_le_induced.mp continuous_coord,
    @IsEmbedding.metrizableSpace P (ℝ × ℝ × ℝ × ℝ) (TopologicalSpace.induced coord inferInstance)
      _ _ coord (@IsEmbedding.mk P _ (TopologicalSpace.induced coord inferInstance) _ coord
        (@IsInducing.induced P _ _ coord) injective_coord)⟩⟩

/-! ### Failure of complete regularity -/

private theorem step {g : P → ℝ} (hg : Continuous g) {n i : ℕ} {a b c δ : ℝ} (hab : a < b)
    (hδ : 0 < δ) (h : ∀ x ∈ Ioo a b, level x = i → c ≤ g (ax n x)) :
    ∃ a' b', a' < b' ∧ ∀ x ∈ Ioo a' b', level x = i + 1 → c - δ ≤ g (ax n x) := by
  let S (m : ℕ) : Set ℝ := {x | ∀ (q : ℚ) m', m ≤ m' → |(q : ℝ) - x| < 1 / ((m' : ℝ) + 1) →
    c - δ < g (iso n (i + 1) q m')}
  obtain ⟨m, hm⟩ : ∃ m, (interior (closure (S m))).Nonempty := by
    by_contra! hcon
    obtain ⟨x, hx, hxU, hxl⟩ := level_spec (U := fun m ↦ (closure (S m))ᶜ)
      (fun m ↦ ⟨isClosed_closure.isOpen_compl, interior_eq_empty_iff_dense_compl.mp (hcon m)⟩)
      hab i
    have h1 : ∀ᶠ p in 𝓝 (ax n x), c - δ < g p :=
      hg.continuousAt.eventually (lt_mem_nhds (by linarith [h x hx hxl]))
    obtain ⟨m, -, hm⟩ := (nhds_ax n x).mem_iff.mp h1
    refine hxU m (subset_closure fun q m' hm' hq ↦ ?_)
    exact hm (.inr ⟨_, _, _, rfl, .inr (by rw [hxl]), hm', hq⟩)
  obtain ⟨y, hy⟩ := hm
  obtain ⟨a', b', hy', hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (isOpen_interior.mem_nhds hy)
  refine ⟨a', b', hy'.1.trans hy'.2, fun x hx hxl ↦ ?_⟩
  by_contra! hcon
  have h1 : ∀ᶠ p in 𝓝 (ax n x), g p < c - δ := hg.continuousAt.eventually (gt_mem_nhds hcon)
  obtain ⟨l, -, hl⟩ := (nhds_ax n x).mem_iff.mp h1
  let M := max m l
  have hM : (0 : ℝ) < 1 / ((M : ℝ) + 1) := by positivity
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show x < min b' (x + 1 / ((M : ℝ) + 1)) from
    lt_min hx.2 (by linarith))
  have hqI : (q : ℝ) ∈ Ioo a' b' := ⟨hx.1.trans hq1, hq2.trans_le (min_le_left _ _)⟩
  obtain ⟨s, hs, hsq⟩ := Metric.mem_closure_iff.mp (interior_subset (hsub hqI)) _ hM
  have h2 : c - δ < g (iso n (i + 1) q M) := hs q M (le_max_left _ _) hsq
  have h3 : g (iso n (i + 1) q M) < c - δ := hl (.inr ⟨_, _, _, rfl, .inl hxl.symm,
    le_max_right _ _, by
      rw [abs_of_pos (sub_pos.mpr hq1)]
      linarith [hq2.trans_le (min_le_right _ _)]⟩)
  exact lt_asymm h2 h3

private theorem not_completelyRegular : ¬ CompletelyRegularSpace P := by
  intro hcr
  obtain ⟨f, hf, hf0, hf1⟩ := hcr.completely_regular top (tail 0)ᶜ
    (isOpen_tail 0).isClosed_compl fun h ↦ h (mem_tail 0)
  let g (p : P) : ℝ := f p
  have hg : Continuous g := continuous_subtypeVal.comp hf
  have h0 : g top = 0 := congrArg Subtype.val hf0
  have h1 : ∀ᶠ p in 𝓝 top, g p < 1 / 2 :=
    hg.continuousAt.eventually (gt_mem_nhds (by rw [h0]; norm_num))
  obtain ⟨k, -, hk⟩ := nhds_top.mem_iff.mp h1
  have hδ : (0 : ℝ) < 1 / (2 * (k : ℝ) + 4) := by positivity
  have key (i : ℕ) : ∃ a b : ℝ, a < b ∧ ∀ x ∈ Ioo a b, level x = i →
      1 - i * (1 / (2 * (k : ℝ) + 4)) ≤ g (ax k x) := by
    induction i with
    | zero =>
      refine ⟨0, 1, zero_lt_one, fun x _ hx ↦ ?_⟩
      have h2 : ax k x ∈ (tail 0)ᶜ := by
        rintro (h | ⟨_, _, h, -, h3⟩ | ⟨_, _, _, _, h, -⟩) <;> cases h
        omega
      have h3 : g (ax k x) = 1 := congrArg Subtype.val (hf1 h2)
      rw [h3]
      simp
    | succ i ih =>
      obtain ⟨a, b, hab, h⟩ := ih
      obtain ⟨a', b', hab', h'⟩ := step hg hab hδ h
      refine ⟨a', b', hab', fun x hx hxl ↦ le_trans (le_of_eq ?_) (h' x hx hxl)⟩
      push_cast
      ring
  obtain ⟨a, b, hab, h⟩ := key (k + 1)
  obtain ⟨x, hx, -, hxl⟩ := level_spec (U := fun _ ↦ univ) (fun _ ↦ ⟨isOpen_univ, dense_univ⟩)
    hab (k + 1)
  have h2 := h x hx hxl
  have h3 : g (ax k x) < 1 / 2 := hk (.inr (.inl ⟨_, _, rfl, le_rfl, by omega⟩))
  have h4 : ((k + 1 : ℕ) : ℝ) * (1 / (2 * (k : ℝ) + 4)) ≤ 1 / 2 := by
    rw [mul_one_div, div_le_div_iff₀ (by positivity) (by norm_num)]
    push_cast
    linarith
  linarith

/-- A regular submetrizable space need not be completely regular. -/
public theorem op11039 : Curated100Frontier11039 :=
  ⟨P, inferInstance, inferInstance, inferInstance, not_completelyRegular⟩

/-- A regular submetrizable space need not be realcompact. -/
public theorem op7613 : Curated100Frontier7613 :=
  ⟨P, inferInstance, inferInstance, inferInstance, fun _ ↦ not_completelyRegular inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.RationalCones
