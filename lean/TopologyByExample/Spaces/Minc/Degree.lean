/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.Minc.Channels
public import TopologyByExample.Spaces.Minc.Grid
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# Mod-two degree on the double square

Use the signs of the components of a map omitting zero to calculate
a parity invariant under homotopy. A parametrization of the boundary
of a cube has parity one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Minc

/-! ## Fine grids on the double square

A surface parameter is two copies of the unit square whose corresponding
edges are identified. Only a matching condition is needed, with no
choice of triangulation or orientation.
-/

section

open Set Function Filter Topology

/-- Parameter square. -/
abbrev Tile := unitInterval × unitInterval

/-- Its four edges. -/
def rim (p : Tile) := p.1 = 0 ∨ p.1 = 1 ∨ p.2 = 0 ∨ p.2 = 1

/-- A continuous map on two squares agreeing on their common boundary. -/
structure Surface (X : Type*) [TopologicalSpace X] where
  /-- Values in each chart. -/
  val : Bool → Tile → X
  /-- Continuity on each square. -/
  cont : ∀ s, Continuous (val s)
  /-- Matching on the sides. -/
  glue : ∀ p, rim p → val false p = val true p

/-- The ith coordinate of an evenly subdivided interval, clamped at one. -/
def mark (n i : ℕ) : unitInterval :=
  ⟨(min i n : ℕ) / (n : ℝ), unitInterval.div_mem (by positivity) (by positivity)
    (by exact_mod_cast min_le_right i n)⟩

theorem mark_val {n i : ℕ} (h : i ≤ n) : (mark n i : ℝ) = i / (n : ℝ) := by
  simp [mark, min_eq_left h]

theorem mark_zero (n : ℕ) : mark n 0 = 0 := by
  ext
  rw [mark_val (Nat.zero_le n)]
  simp

theorem mark_last {n : ℕ} (h : 0 < n) : mark n n = 1 := by
  ext
  rw [mark_val le_rfl, div_self (by positivity)]
  rfl

theorem mark_dist {n i : ℕ} (h : i < n) :
    dist (mark n (i + 1)) (mark n i) = 1 / (n : ℝ) := by
  rw [Subtype.dist_eq, Real.dist_eq, mark_val h, mark_val h.le, Nat.cast_succ,
    ← sub_div, add_sub_cancel_left, abs_of_nonneg (by positivity)]

theorem mark_block {i j n m : ℕ} (hn : 0 < n) (hm : 0 < m) (hi : i < n) (hj : j ≤ m) :
    dist (mark (n * m) (i * m + j)) (mark (n * m) (i * m)) ≤ 1 / (n : ℝ) := by
  have htop : i * m + j ≤ n * m := by
    apply le_trans (Nat.add_le_add_left hj (i * m))
    rw [← Nat.succ_mul]
    exact Nat.mul_le_mul_right m hi
  rw [Subtype.dist_eq, Real.dist_eq, mark_val htop, mark_val (Nat.mul_le_mul_right m hi.le),
    Nat.cast_add, ← sub_div, add_sub_cancel_left, abs_of_nonneg (by positivity), Nat.cast_mul]
  have e : (j : ℝ) ≤ (m : ℝ) := by exact_mod_cast hj
  field_simp
  exact e

/-- The location of a grid vertex. -/
def atVertex (n i j : ℕ) : Tile := (mark n i, mark n j)

theorem tile_near {n i j : ℕ} (hi : i < n) (hj : j < n)
    {δ : ℝ} (h : 1 / (n : ℝ) < δ) :
    let U := Metric.ball (atVertex n i j) δ
    atVertex n i j ∈ U ∧ atVertex n (i + 1) j ∈ U ∧
      atVertex n i (j + 1) ∈ U ∧ atVertex n (i + 1) (j + 1) ∈ U := by
  have h0 : 0 < δ := lt_of_le_of_lt (by positivity) h
  rw [one_div] at h
  simp [Metric.mem_ball, atVertex, Prod.dist_eq, mark_dist hi, mark_dist hj, h, h0]

theorem small_boxes {X : Type*} [MetricSpace X] [CompactSpace X] (P : Set X → Prop)
    (h : ∀ x, ∃ V ∈ 𝓝 x, P V) :
    ∃ δ > 0, ∀ x : X, ∃ V, Metric.ball x δ ⊆ V ∧ P V := by
  choose V hv hp using h
  obtain ⟨δ, hδ, hl⟩ := lebesgue_number_lemma_of_metric (c := fun x ↦ interior (V x))
    isCompact_univ (fun _ ↦ isOpen_interior) (fun x _ ↦ mem_iUnion.mpr ⟨x,
      mem_interior_iff_mem_nhds.mpr (hv x)⟩)
  refine ⟨δ, hδ, fun x ↦ ?_⟩
  obtain ⟨y, hy⟩ := hl x (mem_univ _)
  exact ⟨V y, hy.trans interior_subset, hp y⟩

namespace Surface

variable {X : Type*} [TopologicalSpace X] (f : Surface X)

/-- Evaluate at the grid vertices. -/
def grid (n : ℕ) : Grid.Pair X := fun b i j ↦ f.val b (atVertex n i j)

theorem matched {n : ℕ} (h : 0 < n) : Grid.Matched n (f.grid n) := by
  intro i _ j _ e
  apply f.glue
  rcases e with rfl | rfl | rfl | rfl
  · exact Or.inl (mark_zero _)
  · exact Or.inr (Or.inl (mark_last h))
  · exact Or.inr (Or.inr (Or.inl (mark_zero _)))
  exact Or.inr (Or.inr (Or.inr (mark_last h)))

/-- Every local configuration occurs in a single prescribed neighborhood
on all sufficiently fine grids. -/
theorem small (P : Set X → Prop)
    (h : ∀ s t, ∃ V ∈ 𝓝 (f.val s t), P V) :
    ∀ᶠ n : ℕ in atTop, ∀ s, ∀ i < n, ∀ j < n,
      ∃ V, P V ∧ f.grid n s i j ∈ V ∧ f.grid n s (i + 1) j ∈ V ∧
        f.grid n s i (j + 1) ∈ V ∧ f.grid n s (i + 1) (j + 1) ∈ V := by
  apply eventually_all.mpr
  intro s
  obtain ⟨δ, hδ, hu⟩ := small_boxes (fun U ↦ ∃ V, P V ∧ U ⊆ f.val s ⁻¹' V) (by
    intro t
    obtain ⟨V, hv, hp⟩ := h s t
    exact ⟨_, (f.cont s).continuousAt.preimage_mem_nhds hv, V, hp, Subset.rfl⟩)
  filter_upwards [tendsto_one_div_atTop_nhds_zero_nat.eventually (gt_mem_nhds hδ)] with n hn
  intro i hi j hj
  obtain ⟨U, hU, V, hV, hUV⟩ := hu (atVertex n i j)
  obtain ⟨a, b, c, d⟩ := tile_near hi hj hn
  exact ⟨V, hV, hUV (hU a), hUV (hU b), hUV (hU c), hUV (hU d)⟩

end Surface

end

/-! ## Parity degree and its homotopy invariance

The test for a point missing from a spherical map is computed on fine
double grids. Homotopy invariance reduces to comparing two consecutive
time layers with one constant sign on every little cube.
-/

section

open Set Function Filter Topology

/-- Indicator of a nonnegative real. -/
def bit (r : ℝ) : F := if 0 ≤ r then 1 else 0

theorem bit_of_nonneg {r : ℝ} (h : 0 ≤ r) : bit r = 1 := ite_eq_left h

theorem bit_of_neg {r : ℝ} (h : r < 0) : bit r = 0 := ite_eq_right h.not_ge

theorem bit_stable {X : Type*} [TopologicalSpace X] {f : X → ℝ} {x : X}
    (h : ContinuousAt f x) (ne : f x ≠ 0) : ∀ᶠ y in 𝓝 x, bit (f y) = bit (f x) := by
  rcases ne.lt_or_gt with e | e
  · filter_upwards [h.eventually (gt_mem_nhds e)] with y hy
    exact (bit_of_neg hy).trans (bit_of_neg e).symm
  filter_upwards [h.eventually (lt_mem_nhds e)] with y hy
  exact (bit_of_nonneg (le_of_lt hy)).trans (bit_of_nonneg e.le).symm

/-- The parity summand for a map omitting the origin. -/
def test {X : Type*} (f : X → Point) : Grid.Cell X :=
  Grid.index (fun x ↦ bit (f x).1) (fun x ↦ bit (f x).2.1) (fun x ↦ bit (f x).2.2)

/-- Finite parity count on the double grid of size n. -/
def degree (n : ℕ) (f : Bool → Tile → Point) :=
  Grid.both n (fun b i j ↦ f b (atVertex n i j)) (test id)

/-- A common parity on all sufficiently fine grids. -/
def Parity (f : Bool → Tile → Point) (e : F) :=
  ∀ᶠ n : ℕ in atTop, degree n f = e

theorem degree_test {X : Type*} [TopologicalSpace X] (S : Surface X)
    (f : X → Point) (n : ℕ) :
    Grid.both n (S.grid n) (test f) = degree n (fun s p ↦ f (S.val s p)) := rfl

namespace Parity

/-- One sign is constant throughout this set. -/
def Stable {X : Type*} (f : X → Point) (U : Set X) :=
  (∃ v, ∀ x ∈ U, bit (f x).1 = v) ∨ (∃ v, ∀ x ∈ U, bit (f x).2.1 = v) ∨
    (∃ v, ∀ x ∈ U, bit (f x).2.2 = v)

theorem stable_near {X : Type*} [TopologicalSpace X] {f : X → Point}
    (h : Continuous f) (hn : ∀ x, f x ≠ 0) (x : X) :
    ∃ U ∈ 𝓝 x, Stable f U := by
  by_cases hx : (f x).1 = 0
  · by_cases hy : (f x).2.1 = 0
    · have hz : (f x).2.2 ≠ 0 := fun he ↦ hn x (Prod.ext hx (Prod.ext hy he))
      exact ⟨_, bit_stable h.snd.snd.continuousAt hz, Or.inr (Or.inr ⟨_, fun _ ht ↦ ht⟩)⟩
    exact ⟨_, bit_stable h.snd.fst.continuousAt hy, Or.inr (Or.inl ⟨_, fun _ ht ↦ ht⟩)⟩
  exact ⟨_, bit_stable h.fst.continuousAt hx, Or.inl ⟨_, fun _ ht ↦ ht⟩⟩

/-- The parameter cube for the subdivision of a homotopy. -/
abbrev Cube := unitInterval × Tile

/-- Two temporal layers of the same homotopy. -/
def layers (H : Bool → Cube → Point) (hc : ∀ b, Continuous (H b))
    (hg : ∀ t p, rim p → H false (t, p) = H true (t, p))
    (t t' : unitInterval) : Surface (Point × Point) where
  val b p := (H b (t, p), H b (t', p))
  cont b := ((hc b).comp (continuous_const.prodMk continuous_id)).prodMk
    ((hc b).comp (continuous_const.prodMk continuous_id))
  glue p hp := Prod.ext (hg _ p hp) (hg _ p hp)

theorem step (H : Bool → Cube → Point) (hc : ∀ b, Continuous (H b))
    (hg : ∀ t p, rim p → H false (t, p) = H true (t, p))
    {n k : ℕ} (hn : 0 < n) (hk : k < n)
    (h : ∀ b, ∀ i < n, ∀ j < n, ∃ δ > 1 / (n : ℝ), ∃ U,
      Metric.ball (mark n k, atVertex n i j) δ ⊆ U ∧ Stable (H b) U) :
    degree n (fun b p ↦ H b (mark n k, p)) =
      degree n (fun b p ↦ H b (mark n (k + 1), p)) := by
  let L := layers H hc hg (mark n k) (mark n (k + 1))
  refine Grid.change_grid (L.matched hn)
    (p := fun x ↦ bit x.1.1) (q := fun x ↦ bit x.1.2.1) (r := fun x ↦ bit x.1.2.2)
    (p' := fun x ↦ bit x.2.1) (q' := fun x ↦ bit x.2.2.1) (r' := fun x ↦ bit x.2.2.2) ?_
  intro b i hi j hj
  obtain ⟨δ, hδ, U, hU, hs⟩ := h b i hi j hj
  have hd : 0 < δ := lt_of_le_of_lt (by positivity) hδ
  have aux {p} (hp : p ∈ Metric.ball (atVertex n i j) δ) :
      (mark n k, p) ∈ U ∧ (mark n (k + 1), p) ∈ U := by
    exact ⟨hU (by rw [Metric.mem_ball, Prod.dist_eq, dist_self]
                  exact max_lt hd hp),
      hU (by rw [Metric.mem_ball, Prod.dist_eq, mark_dist hk]
             exact max_lt hδ hp)⟩
  obtain ⟨a, c, d, e⟩ := tile_near hi hj hδ
  rcases hs with ⟨v, hv⟩ | ⟨v, hv⟩ | ⟨v, hv⟩
  · left
    exact ⟨v, hv _ (aux a).1, hv _ (aux c).1, hv _ (aux d).1, hv _ (aux e).1,
      hv _ (aux a).2, hv _ (aux c).2, hv _ (aux d).2, hv _ (aux e).2⟩
  · right; left
    exact ⟨v, hv _ (aux a).1, hv _ (aux c).1, hv _ (aux d).1, hv _ (aux e).1,
      hv _ (aux a).2, hv _ (aux c).2, hv _ (aux d).2, hv _ (aux e).2⟩
  right; right
  exact ⟨v, hv _ (aux a).1, hv _ (aux c).1, hv _ (aux d).1, hv _ (aux e).1,
    hv _ (aux a).2, hv _ (aux c).2, hv _ (aux d).2, hv _ (aux e).2⟩

theorem invariant (H : Bool → Cube → Point) (hc : ∀ b, Continuous (H b))
    (hg : ∀ t p, rim p → H false (t, p) = H true (t, p)) (hne : ∀ b x, H b x ≠ 0) :
    ∀ᶠ n : ℕ in atTop, degree n (fun b p ↦ H b (0, p)) = degree n (fun b p ↦ H b (1, p)) := by
  have hs (b) : ∀ᶠ n : ℕ in atTop, ∀ x, ∃ δ > 1 / (n : ℝ), ∃ U,
      Metric.ball x δ ⊆ U ∧ Stable (H b) U := by
    obtain ⟨δ, hδ, h⟩ := small_boxes _ (stable_near (hc b) (hne b))
    filter_upwards [tendsto_one_div_atTop_nhds_zero_nat.eventually (gt_mem_nhds hδ)] with n hn
    exact fun x ↦ ⟨δ, hn, h x⟩
  filter_upwards [eventually_gt_atTop 0, eventually_all.mpr hs] with n hn hx
  let w (k : ℕ) := degree n (fun b p ↦ H b (mark n k, p))
  have hh (k) (hk : k ≤ n) : w 0 = w k := by
    induction k with
    | zero => rfl
    | succ k ih =>
      exact (ih (Nat.le_of_succ_le hk)).trans (step H hc hg hn hk fun b _ _ _ _ ↦ hx b _)
  simpa only [w, mark_zero, mark_last hn] using hh n le_rfl

/-- Transfer a known parity along a homotopy. -/
theorem homotopy {f g : Bool → Tile → Point} {e : F} (h : Parity f e)
    (H : Bool → Cube → Point) (hc : ∀ b, Continuous (H b))
    (hg : ∀ t p, rim p → H false (t, p) = H true (t, p)) (hne : ∀ b x, H b x ≠ 0)
    (h0 : ∀ b p, H b (0, p) = f b p) (h1 : ∀ b p, H b (1, p) = g b p) : Parity g e := by
  filter_upwards [h, invariant H hc hg hne] with n hn he
  simpa only [h0, h1, hn] using he.symm

/-- A constant third sign makes the parity zero. -/
theorem third {f : Bool → Tile → Point} (c : F) (h : ∀ b p, bit (f b p).2.2 = c) :
    Parity f 0 := by
  apply Eventually.of_forall
  intro n
  rw [degree, ← Grid.both_zero n (fun b i j ↦ f b (atVertex n i j))]
  refine Grid.both_congr fun b i _ j _ ↦ ?_
  simp only [Grid.cell, test, Grid.index, Grid.cup, Grid.diff, id_eq, h, twice, mul_zero,
    Pi.zero_apply, add_zero]

end Parity

/-- Parity at an omitted point of the surface. -/
def AtPoint (S : Surface Point) (q : Point) (e : F) :=
  Parity (fun b p ↦ q - S.val b p) e

theorem AtPoint.path {S : Surface Point} {p q : Point} {e : F} (h : AtPoint S p e)
    (γ : unitInterval → Point) (hc : Continuous γ) (h0 : γ 0 = p) (h1 : γ 1 = q)
    (hne : ∀ t b x, γ t ≠ S.val b x) : AtPoint S q e :=
  Parity.homotopy h (fun b a ↦ γ a.1 - S.val b a.2)
    (fun b ↦ (hc.comp continuous_fst).sub ((S.cont b).comp continuous_snd))
    (fun _ x hx ↦ congrArg (_ - ·) (S.glue x hx)) (fun b a ↦ sub_ne_zero.mpr (hne a.1 b a.2))
    (fun _ _ ↦ congrArg (· - _) h0) (fun _ _ ↦ congrArg (· - _) h1)

end

/-! ## The enclosing surface of parity one

Normalize the two graphs of the positive and negative distance to the edge
of the parameter square. Only the grid cell spanning the two axial sign
changes can contribute to the parity calculation.
-/

section

open Set Function Filter Topology

namespace Shell

/-- Centre and double an interval coordinate. -/
def lin (x : unitInterval) := 2 * (x : ℝ) - 1

theorem lin_abs (x : unitInterval) : |lin x| ≤ 1 := by
  rw [lin, abs_le]
  constructor <;> linarith [x.property.1, x.property.2]

theorem lin_strict {x : unitInterval} (a : 0 < (x : ℝ)) (b : (x : ℝ) < 1) :
    |lin x| < 1 := by
  rw [lin, abs_lt]
  constructor <;> linarith

/-- The radius in the parameter square. -/
def radius (p : Tile) := max |lin p.1| |lin p.2|

theorem rim_eq {p : Tile} (h : rim p) : radius p = 1 := by
  apply le_antisymm (max_le (lin_abs _) (lin_abs _))
  rcases h with h | h | h | h
  · exact le_max_of_le_left (by rw [h]; norm_num [lin])
  · exact le_max_of_le_left (by rw [h]; norm_num [lin])
  · exact le_max_of_le_right (by rw [h]; norm_num [lin])
  exact le_max_of_le_right (by rw [h]; norm_num [lin])

/-- Two graphs with matching boundary. -/
def graph (s : Bool) (p : Tile) : Point :=
  (if s then radius p - 1 else 1 - radius p, lin p.1, lin p.2)

theorem graph_ne (s : Bool) (p : Tile) : graph s p ≠ 0 := by
  intro e
  have h₁ : lin p.1 = 0 := congrArg (fun q : Point ↦ q.2.1) e
  have h₂ : lin p.2 = 0 := congrArg (fun q : Point ↦ q.2.2) e
  cases s <;> simp [graph, radius, h₁, h₂] at e

theorem graph_cont (s : Bool) : Continuous (graph s) := by
  cases s <;> unfold graph radius lin <;> dsimp <;> fun_prop

/-- Project the two graphs to the boundary of the unit cube. -/
def shell : Surface Point where
  val s p := ‖graph s p‖⁻¹ • graph s p
  cont s := ((graph_cont s).norm.inv₀ (fun p ↦ norm_ne_zero_iff.mpr (graph_ne s p))).smul
    (graph_cont s)
  glue p h := by simp [graph, rim_eq h]

theorem norm_shell (s p) : ‖shell.val s p‖ = 1 := by
  rw [shell, norm_smul, Real.norm_eq_abs,
    abs_of_pos (inv_pos.mpr (norm_pos_iff.mpr (graph_ne s p))),
    inv_mul_cancel₀ (norm_ne_zero_iff.mpr (graph_ne s p))]

theorem sign_mul {a : ℝ} (ha : 0 < a) (b : ℝ) : bit (a * b) = bit b := by
  simp [bit, mul_nonneg_iff_of_pos_left ha]

theorem sign_x (s p) : bit (shell.val s p).1 = bit (graph s p).1 :=
  sign_mul (inv_pos.mpr (norm_pos_iff.mpr (graph_ne s p))) _

theorem sign_y (s p) : bit (shell.val s p).2.1 = bit (lin p.1) :=
  sign_mul (inv_pos.mpr (norm_pos_iff.mpr (graph_ne s p))) _

theorem sign_z (s p) : bit (shell.val s p).2.2 = bit (lin p.2) :=
  sign_mul (inv_pos.mpr (norm_pos_iff.mpr (graph_ne s p))) _

/-- Change of the axial sign on an interval of the grid. -/
def jump (n i : ℕ) := bit (lin (mark n i)) + bit (lin (mark n (i + 1)))

theorem jump_inside {n i : ℕ} (hn : 3 ≤ n) (hi : i < n) (h : jump n i ≠ 0) :
    |lin (mark n i)| < 1 := by
  have hn' : 0 < n := by omega
  have hp : 0 < (n : ℝ) := by exact_mod_cast hn'
  have hin : 0 < i := by
    by_contra! hn0
    have eq : i = 0 := by omega
    subst i
    apply h
    have e : lin (mark n 1) < 0 := by
      rw [lin, mark_val (show 1 ≤ n by omega), Nat.cast_one, ← mul_div_assoc, mul_one,
        sub_neg, div_lt_iff₀ hp, one_mul]
      exact_mod_cast (show 2 < n by omega)
    rw [jump, mark_zero, bit_of_neg (by norm_num [lin]), bit_of_neg e, add_zero]
  apply lin_strict
  · rw [mark_val hi.le]
    positivity
  rw [mark_val hi.le, div_lt_one hp]
  exact_mod_cast hi

theorem contribution (n i j : ℕ) (s : Bool) :
    Grid.cell (test id) (shell.grid n s) i j =
      bit (graph s (atVertex n i j)).1 * (jump n i * jump n j) := by
  simp only [Grid.cell, test, Grid.index, Grid.cup, Grid.diff, Surface.grid, id_eq, sign_x,
    sign_y, sign_z, atVertex, jump, twice, zero_mul, add_zero]

theorem paired {n : ℕ} (hn : 3 ≤ n) {i j} (hi : i < n) (hj : j < n) :
    Grid.cell (test id) (shell.grid n false) i j + Grid.cell (test id) (shell.grid n true) i j =
      jump n i * jump n j := by
  rw [contribution, contribution]
  by_cases a : jump n i = 0
  · simp [a]
  by_cases b : jump n j = 0
  · simp [b]
  have e : radius (atVertex n i j) < 1 :=
    max_lt (jump_inside hn hi a) (jump_inside hn hj b)
  simp only [graph, Bool.false_eq_true, ↓reduceIte, bit_of_nonneg (sub_nonneg.mpr e.le),
    bit_of_neg (sub_neg.mpr e), one_mul, zero_mul, add_zero]

theorem sum_jump {n : ℕ} (hn : 0 < n) :
    ∑ i ∈ Finset.range n, jump n i = 1 := by
  rw [show (∑ i ∈ Finset.range n, jump n i) = _ from
    Grid.telescope n (fun i ↦ bit (lin (mark n i))), mark_zero, mark_last hn]
  norm_num [bit, lin]

/-- The canonical enclosing surface has odd parity. -/
theorem parity : Parity shell.val 1 := by
  filter_upwards [eventually_ge_atTop 3] with n hn
  have hp : 0 < n := by omega
  have he : degree n shell.val = Grid.total n (fun i j ↦ jump n i * jump n j) := by
    change Grid.both n (shell.grid n) (test id) = _
    rw [Grid.both, Grid.total, Grid.total, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i hi ↦ ?_
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun j hj ↦ paired hn (Finset.mem_range.mp hi)
      (Finset.mem_range.mp hj)
  rw [he]
  simp only [Grid.total, ← Finset.mul_sum, sum_jump hp, mul_one]

end Shell

end

end TopologyByExample.Minc
