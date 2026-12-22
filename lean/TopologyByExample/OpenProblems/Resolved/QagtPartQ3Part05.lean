/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Order.CompletePartialOrder
import Mathlib.Algebra.CharP.Defs
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Theorems.Consolidated.TbeOp0607
import TopologyByExample.OpenProblems.Resolved.QagtPartQ3
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part04

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part05`

Consolidated from 14 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CSigma/ProductRows.lean
section _Consolidated_001

/-!
# Markers and private rows in `K × (0, 1]`

This file builds the retained subset `P×` of Chen and He's product counterexample
(*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint,
§5.2): a subset of `X = K × (0, 1]` made of *marker points* and *private rows*.

* A sequence `θ` of rationals in `(0, 1)` takes every such value infinitely often, and
  `β i n = θ i + (1 - θ i) / (n + 2)` decreases strictly to `θ i` (Chen–He (13), shifted to start
  at `n = 0`).
* The marker points are the points `(f, β i n)` with `f i = n` (Chen–He (14)).
* A *row datum* `τ = (a, H, b, r)` consists of profiles `a, b`, a finite set `H` of coordinates
  and a rational height `r ∈ (0, 1]`. An injection `priv` assigns to each row datum a private
  coordinate outside `H` and outside the support of `b` (Chen–He (16)). The row
  `row τ n = (b ⊓ u a H n ⊓ z (priv τ) n, (n + 1)/(n + 2) · r)` increases with `n` to `(b, r)`
  when `b ≤ a` (Chen–He Lemma 5.5).
* `InP` is the least set containing the markers and the rows of each of its points `(b, r)` along
  every row datum `(a, H, b, r)` with `b ≤ a`.

Chen–He build `P×` by stages `P×_m` and use triples `(a, H, q)` with `supp a ⊆ H`; we use an
inductive predicate instead of stages, and drop the condition `supp a ⊆ H`, which is not needed.
They take the coordinates and values in the positive integers; we use `ℕ` and `ℕ∞` and shift
the row levels and marker indices to start at `0`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open TopologyByExample.OpenProblems.QagtPartQ3

namespace Product

/-- The ambient dcpo `X = K × (0, 1]`. -/
abbrev X : Type := KDcpo × UnitIoc

/-- Rational heights in `(0, 1]`. -/
abbrev Qr : Type := {r : ℚ // 0 < r ∧ r ≤ 1}

/-- A rational height as a point of `(0, 1]`. -/
def toI (r : Qr) : UnitIoc :=
  ⟨(r.val : ℝ), by exact_mod_cast r.property.1, by exact_mod_cast r.property.2⟩

theorem toI_le_toI {r s : Qr} : toI r ≤ toI s ↔ r.val ≤ s.val := by
  change (r.val : ℝ) ≤ (s.val : ℝ) ↔ _
  exact_mod_cast Iff.rfl

/-! ### The sequence `θ` and the marker heights -/

theorem exists_enum : ∃ e : ℕ → ℚ, {q : ℚ | 0 < q ∧ q < 1} = range e :=
  Set.Countable.exists_eq_range (Set.to_countable _) ⟨1 / 2, by norm_num, by norm_num⟩

/-- An enumeration of the rationals in `(0, 1)`. -/
noncomputable def enum : ℕ → ℚ := exists_enum.choose

theorem enum_mem (k : ℕ) : 0 < enum k ∧ enum k < 1 := by
  have := exists_enum.choose_spec
  have h : enum k ∈ range exists_enum.choose := ⟨k, rfl⟩
  rw [← this] at h
  exact h

/-- A sequence of rationals in `(0, 1)` taking every such value infinitely often. -/
noncomputable def θ (i : ℕ) : ℚ := enum (Nat.unpair i).1

theorem θ_mem (i : ℕ) : 0 < θ i ∧ θ i < 1 := enum_mem _

/-- Every rational in `(0, 1)` is a value of `θ` at an index outside any given finite set. -/
theorem exists_θ_eq {c : ℚ} (hc0 : 0 < c) (hc1 : c < 1) (F : Finset ℕ) :
    ∃ i ∉ F, θ i = c := by
  have h : c ∈ range enum := by
    rw [show range enum = range exists_enum.choose from rfl, ← exists_enum.choose_spec]
    exact ⟨hc0, hc1⟩
  obtain ⟨k, rfl⟩ := h
  refine ⟨Nat.pair k (F.sup id + 1), fun hmem ↦ ?_, by simp only [θ, Nat.unpair_pair]⟩
  have h1 := Finset.le_sup (f := id) hmem
  have h2 := Nat.right_le_pair k (F.sup id + 1)
  simp only [id] at h1
  omega

/-- The marker heights `β i n = θ i + (1 - θ i) / (n + 2)`. -/
noncomputable def β (i n : ℕ) : ℚ := θ i + (1 - θ i) / (n + 2)

theorem β_pos (i n : ℕ) : 0 < β i n := by
  have := θ_mem i
  have : 0 < (1 - θ i) / (n + 2) := div_pos (by linarith) (by positivity)
  unfold β; linarith

theorem θ_lt_β (i n : ℕ) : θ i < β i n := by
  have := θ_mem i
  have : 0 < (1 - θ i) / (n + 2) := div_pos (by linarith) (by positivity)
  unfold β; linarith

theorem β_lt_one (i n : ℕ) : β i n < 1 := by
  have := θ_mem i
  have h : (1 - θ i) / (n + 2) < 1 - θ i := by
    rw [div_lt_iff₀ (by positivity)]
    nlinarith
  unfold β; linarith

/-- `β i` is strictly decreasing. -/
theorem β_lt_β {i n m : ℕ} (h : n < m) : β i m < β i n := by
  have := θ_mem i
  unfold β
  have : (1 - θ i) / ((m : ℚ) + 2) < (1 - θ i) / ((n : ℚ) + 2) := by
    apply div_lt_div_of_pos_left (by linarith) (by positivity)
    exact_mod_cast (by omega : n + 2 < m + 2)
  linarith

/-- `β i` is injective in the strong form: comparability of heights reverses comparability of
indices. -/
theorem le_of_β_le {i n m : ℕ} (h : β i n ≤ β i m) : m ≤ n := by
  by_contra hmn
  exact absurd h (not_le.2 (β_lt_β (not_le.1 hmn)))

/-- `β i n` tends to `θ i`: it is eventually below any real number above `θ i`. -/
theorem exists_β_le {i : ℕ} {t : ℝ} (ht : (θ i : ℝ) < t) :
    ∃ N : ℕ, ∀ n ≥ N, (β i n : ℝ) ≤ t := by
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / (t - θ i))
  refine ⟨N, fun n hn ↦ ?_⟩
  have hθ := θ_mem i
  have hpos : (0 : ℝ) < t - θ i := by linarith
  have hθ1 : (θ i : ℝ) < 1 := by exact_mod_cast hθ.2
  have hn' : (1 : ℝ) / (t - θ i) < n + 2 := by
    have : (N : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have key : (1 - (θ i : ℝ)) / ((n : ℝ) + 2) ≤ t - θ i := by
    rw [div_le_iff₀ (by positivity)]
    rw [div_lt_iff₀ hpos] at hn'
    have hθ0 : (0 : ℝ) < θ i := by exact_mod_cast hθ.1
    nlinarith
  push_cast [β]
  linarith

/-- The marker height as a point of `Qr`. -/
noncomputable def βq (i n : ℕ) : Qr := ⟨β i n, β_pos i n, (β_lt_one i n).le⟩

/-! ### Profiles used in rows -/

/-- `u a H n`: the value `min (a i) n` on `H` and `⊤` off `H` (Chen–He (17)). -/
noncomputable def uProf (a : KDcpo) (H : Finset ℕ) (n : ℕ) : ℕ → ℕ∞ :=
  fun i ↦ if i ∈ H then min (a.val i) n else ⊤

/-- `z k n`: the value `n` at `k` and `⊤` elsewhere (Chen–He (18)). -/
noncomputable def zProf (k n : ℕ) : ℕ → ℕ∞ := fun i ↦ if i = k then n else ⊤

/-- The profile with value `n` at `k` and `⊤` elsewhere, as a point of `K`. -/
noncomputable def zK (k n : ℕ) : KDcpo :=
  ⟨zProf k n, (Set.finite_singleton k).subset fun i hi ↦ by
    by_contra hik
    rw [mem_singleton_iff] at hik
    exact hi (by simp only [zProf, hik, ↓reduceIte])⟩

theorem zK_self (k n : ℕ) : (zK k n).val k = n := by simp only [ne_eq, zK, zProf, ↓reduceIte]

theorem zK_ne {k n i : ℕ} (h : i ≠ k) : (zK k n).val i = ⊤ := by simp only [ne_eq, zK, zProf, h,
    ↓reduceIte]

/-- The profile `a` with its value at `i` replaced by `n`. -/
noncomputable def upd (a : KDcpo) (i n : ℕ) : KDcpo :=
  ⟨Function.update a.val i n, (a.supp_finite.insert i).subset fun j hj ↦ by
    by_cases hji : j = i
    · exact Or.inl hji
    · refine Or.inr ?_
      exact (by simpa [Function.update, hji] using hj : a.val j ≠ ⊤)⟩

theorem upd_self (a : KDcpo) (i n : ℕ) : (upd a i n).val i = n := by simp only [ne_eq, upd,
    Function.update_self]

theorem upd_ne {a : KDcpo} {i j : ℕ} (n : ℕ) (h : j ≠ i) : (upd a i n).val j = a.val j := by
  simp only [ne_eq, upd, h, not_false_eq_true, Function.update_of_ne]

/-! ### Row data and private coordinates -/

/-- A row datum `(a, H, b, r)`. -/
structure Tau where
  /-- The ambient profile to be approximated. -/
  a : KDcpo
  /-- A finite set of coordinates. -/
  H : Finset ℕ
  /-- The first coordinate of the endpoint. -/
  b : KDcpo
  /-- The height of the endpoint. -/
  r : Qr

instance : Countable Tau := by
  refine Function.Injective.countable (f := fun τ : Tau ↦ (τ.a, τ.H, τ.b, τ.r)) ?_
  rintro ⟨a, H, b, r⟩ ⟨a', H', b', r'⟩ h
  simp only [Prod.mk.injEq] at h
  obtain ⟨rfl, rfl, rfl, rfl⟩ := h
  rfl

/-- The coordinates a private coordinate must avoid. -/
noncomputable def forbidden (τ : Tau) : Finset ℕ := τ.H ∪ τ.b.supp_finite.toFinset

/-- A fixed injection of row data into `ℕ`. -/
noncomputable def tauCode : Tau → ℕ := (Countable.exists_injective_nat Tau).choose

theorem tauCode_injective : Function.Injective tauCode :=
  (Countable.exists_injective_nat Tau).choose_spec

/-- The private coordinate of a row datum. -/
noncomputable def priv (τ : Tau) : ℕ := Nat.pair (tauCode τ) ((forbidden τ).sup id + 1)

theorem priv_injective : Function.Injective priv := fun τ τ' h ↦ by
  have := congrArg (fun k ↦ (Nat.unpair k).1) h
  simp only [priv, Nat.unpair_pair] at this
  exact tauCode_injective this

theorem priv_notMem_forbidden (τ : Tau) : priv τ ∉ forbidden τ := fun hmem ↦ by
  have h1 := Finset.le_sup (f := id) hmem
  have h2 := Nat.right_le_pair (tauCode τ) ((forbidden τ).sup id + 1)
  simp only [id] at h1
  unfold priv at h1
  omega

theorem priv_notMem_H (τ : Tau) : priv τ ∉ τ.H := fun h ↦
  priv_notMem_forbidden τ (Finset.mem_union_left _ h)

theorem b_priv (τ : Tau) : τ.b.val (priv τ) = ⊤ := by
  by_contra h
  exact priv_notMem_forbidden τ (Finset.mem_union_right _ (by simpa [KDcpo.supp] using h))

/-! ### Rows -/

/-- The first coordinate of `row τ n`. -/
noncomputable def rowK (τ : Tau) (n : ℕ) : KDcpo :=
  ⟨fun i ↦ min (τ.b.val i) (min (uProf τ.a τ.H n i) (zProf (priv τ) n i)), by
    refine ((τ.b.supp_finite.union τ.H.finite_toSet).union
      (Set.finite_singleton (priv τ))).subset fun i hi ↦ ?_
    by_contra hni
    simp only [mem_union, not_or] at hni
    obtain ⟨⟨hb, hH⟩, hk⟩ := hni
    apply hi
    have hb' : τ.b.val i = ⊤ := KDcpo.not_mem_supp.1 hb
    have hu : uProf τ.a τ.H n i = ⊤ := by simp only [uProf, show i ∉ τ.H from hH, ↓reduceIte]
    have hz : zProf (priv τ) n i = ⊤ := by simp only [zProf, show i ≠ priv τ from hk, ↓reduceIte]
    simp only [ne_eq, hb', hu, hz, min_self]⟩

/-- The height of `row τ n`: `(n + 1)/(n + 2) · r`. -/
noncomputable def rowH (τ : Tau) (n : ℕ) : Qr :=
  ⟨(n + 1) / (n + 2) * τ.r.val, by
    have := τ.r.property
    refine ⟨mul_pos (by positivity) this.1, ?_⟩
    have : ((n : ℚ) + 1) / (n + 2) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
    nlinarith⟩

/-- The row `row τ n` (Chen–He (19)). -/
noncomputable def row (τ : Tau) (n : ℕ) : X := (rowK τ n, toI (rowH τ n))

/-- The row takes the value `n` at its private coordinate (Chen–He (21)). -/
theorem rowK_priv (τ : Tau) (n : ℕ) : (rowK τ n).val (priv τ) = n := by
  simp only [ne_eq, rowK, uProf, zProf, b_priv, priv_notMem_H, ↓reduceIte, le_top, inf_of_le_right]

theorem rowK_le_b (τ : Tau) (n : ℕ) : rowK τ n ≤ τ.b := KDcpo.le_def.2 fun _ ↦ min_le_left _ _

theorem rowH_lt (τ : Tau) (n : ℕ) : (rowH τ n).val < τ.r.val := by
  have := τ.r.property
  change ((n : ℚ) + 1) / (n + 2) * τ.r.val < τ.r.val
  have : ((n : ℚ) + 1) / (n + 2) < 1 := by rw [div_lt_one (by positivity)]; linarith
  nlinarith

theorem rowK_mono (τ : Tau) {n m : ℕ} (h : n ≤ m) : rowK τ n ≤ rowK τ m := by
  have h' : (n : ℕ∞) ≤ m := by exact_mod_cast h
  refine KDcpo.le_def.2 fun i ↦ ?_
  simp only [rowK]
  refine min_le_min le_rfl (min_le_min ?_ ?_)
  · simp only [uProf]; split_ifs
    · exact min_le_min le_rfl h'
    · exact le_rfl
  · simp only [zProf]; split_ifs
    · exact h'
    · exact le_rfl

theorem rowH_mono (τ : Tau) {n m : ℕ} (h : n ≤ m) : (rowH τ n).val ≤ (rowH τ m).val := by
  have := τ.r.property
  change ((n : ℚ) + 1) / (n + 2) * τ.r.val ≤ ((m : ℚ) + 1) / (m + 2) * τ.r.val
  refine mul_le_mul_of_nonneg_right ?_ this.1.le
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have : (n : ℚ) ≤ m := by exact_mod_cast h
  nlinarith

theorem row_mono (τ : Tau) {n m : ℕ} (h : n ≤ m) : row τ n ≤ row τ m :=
  ⟨rowK_mono τ h, toI_le_toI.2 (rowH_mono τ h)⟩

theorem row_le (τ : Tau) (n : ℕ) : row τ n ≤ (τ.b, toI τ.r) :=
  ⟨rowK_le_b τ n, toI_le_toI.2 (rowH_lt τ n).le⟩

/-- Finite values of `b` are reached by the rows. -/
theorem natCast_le_rowK {τ : Tau} (hba : τ.b ≤ τ.a) {i m : ℕ} (hm : (m : ℕ∞) ≤ τ.b.val i) :
    (m : ℕ∞) ≤ (rowK τ m).val i := by
  simp only [rowK]
  refine le_min hm (le_min ?_ ?_)
  · simp only [uProf]; split_ifs
    · exact le_min (hm.trans (KDcpo.le_def.1 hba i)) le_rfl
    · exact le_top
  · simp only [zProf]; split_ifs
    · exact le_rfl
    · exact le_top

/-- **Chen–He, Lemma 5.5.** If `b ≤ a`, the rows along any unbounded set of levels have least
upper bound `(b, r)`. -/
theorem isLUB_row {τ : Tau} (hba : τ.b ≤ τ.a) {N : Set ℕ} (hN : ∀ m, ∃ n ∈ N, m ≤ n) :
    IsLUB (row τ '' N) (τ.b, toI τ.r) := by
  refine ⟨by rintro _ ⟨n, -, rfl⟩; exact row_le τ n, fun u hu ↦ ?_⟩
  have hall : ∀ m, row τ m ≤ u := fun m ↦ by
    obtain ⟨n, hn, hmn⟩ := hN m
    exact (row_mono τ hmn).trans (hu ⟨n, hn, rfl⟩)
  refine ⟨KDcpo.le_def.2 fun i ↦ ?_, ?_⟩
  · refine ENat.forall_natCast_le_iff_le.1 fun m hm ↦ ?_
    exact (natCast_le_rowK hba hm).trans (KDcpo.le_def.1 (hall m).1 i)
  · change (τ.r.val : ℝ) ≤ u.2.val
    by_contra hlt
    push Not at hlt
    have hr := τ.r.property
    have hrpos : (0 : ℝ) < τ.r.val := by exact_mod_cast hr.1
    obtain ⟨m, hm⟩ := exists_nat_gt ((τ.r.val : ℝ) / (τ.r.val - u.2.val))
    have h1 : ((rowH τ m).val : ℝ) ≤ u.2.val := (hall m).2
    have h2 : ((rowH τ m).val : ℝ) = ((m : ℝ) + 1) / (m + 2) * τ.r.val := by
      simp only [rowH, Rat.cast_mul, Rat.cast_div, Rat.cast_add, Rat.cast_natCast, Rat.cast_one,
          Rat.cast_ofNat]
    rw [h2] at h1
    have hd : (0 : ℝ) < τ.r.val - u.2.val := by linarith
    rw [div_lt_iff₀ hd] at hm
    rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)] at h1
    nlinarith

/-- A row lies below any point that dominates the ambient approximation `u a H n` and the row
height. -/
theorem row_le_of {τ : Tau} {n : ℕ} {y : X} (hH : ∀ i ∈ τ.H, min (τ.a.val i) n ≤ y.1.val i)
    (hnH : ∀ i ∉ τ.H, y.1.val i = ⊤) (hy : (rowH τ n).val ≤ (y.2.val : ℝ)) : row τ n ≤ y := by
  refine ⟨KDcpo.le_def.2 fun i ↦ ?_, hy⟩
  change min (τ.b.val i) (min (uProf τ.a τ.H n i) (zProf (priv τ) n i)) ≤ y.1.val i
  refine (min_le_right _ _).trans ((min_le_left _ _).trans ?_)
  simp only [uProf]
  split_ifs with hi
  · exact hH i hi
  · rw [hnH i hi]

/-! ### The retained set -/

/-- The retained set `P×`: marker points, and rows of retained points along row data `(a, H, b, r)`
with `b ≤ a` (Chen–He (14) and (22)). -/
inductive InP : X → Prop
  | marker (f : KDcpo) (i n : ℕ) (hf : f.val i = n) : InP (f, toI (βq i n))
  | row (τ : Tau) (n : ℕ) (hba : τ.b ≤ τ.a) (hq : InP (τ.b, toI τ.r)) : InP (row τ n)

/-- The retained set as a set. -/
def PSet : Set X := {x | InP x}

/-- Every retained point has a rational height. -/
theorem InP.exists_height {x : X} (hx : InP x) : ∃ r : Qr, x.2 = toI r := by
  cases hx with
  | marker f i n _ => exact ⟨βq i n, rfl⟩
  | row τ n _ _ => exact ⟨rowH τ n, rfl⟩

/-- A marker certificate of a retained point at coordinate `i`. -/
def MarkerAt (x : X) (i : ℕ) : Prop := ∃ n : ℕ, x.1.val i = n ∧ x.2 = toI (βq i n)

/-- A row certificate of a retained point at coordinate `k`. -/
def RowAt (x : X) (k : ℕ) : Prop :=
  ∃ τ : Tau, ∃ n : ℕ, priv τ = k ∧ τ.b ≤ τ.a ∧ InP (τ.b, toI τ.r) ∧ x = row τ n

/-- Every retained point has a marker or a row certificate. -/
theorem InP.cert {x : X} (hx : InP x) : (∃ i, MarkerAt x i) ∨ ∃ k, RowAt x k := by
  cases hx with
  | marker f i n hf => exact Or.inl ⟨i, n, hf, rfl⟩
  | row τ n hba hq => exact Or.inr ⟨priv τ, τ, n, rfl, hba, hq, rfl⟩

theorem MarkerAt.mem_supp {x : X} {i : ℕ} (h : MarkerAt x i) : i ∈ x.1.supp := by
  obtain ⟨n, hn, -⟩ := h
  simp only [KDcpo.supp, ne_eq, mem_ofPred_eq, hn, ENat.natCast_ne_top, not_false_eq_true]

theorem RowAt.mem_supp {x : X} {k : ℕ} (h : RowAt x k) : k ∈ x.1.supp := by
  obtain ⟨τ, n, rfl, -, -, rfl⟩ := h
  change (rowK τ n).val (priv τ) ≠ ⊤
  rw [rowK_priv]
  exact ENat.natCast_ne_top n

end Product

end TopologyByExample.OpenProblems.Solutions.CSigma

end
end _Consolidated_001

-- Source: CSigma/FrameRetained.lean
section _Consolidated_002

/-!
# The retained profiles form a proper 2-equable sub-dcpo

For a coordinate system on a countable complete lattice `A`, the retained set of
`WithBot (Profile A)` (the bottom, the markers and the private rows of retained endpoints) is
closed under directed suprema, has directed lifting and is dense (`isTwoEquable_retained`), and
has no greatest element (`retained_no_top`). These are Chen and He's Theorem 6.7,
Proposition 6.8 and Proposition 6.10 (*Cσ-unique dcpos: intrinsic characterizations and
counterexamples*, arXiv:2609.40191, preprint). Consequently the complete lattice
`WithBot (Profile A)` and the dcpo of retained points have isomorphic lattices of Scott-closed
sets but are not order-isomorphic (`not_zhaoCompleteLatticeCSigmaDetermined`; Chen–He,
Theorem 6.11).

Departures from Chen–He's proofs. Instead of reducing directed sets to increasing cofinal
sequences (which needs countability of the ambient lattice), closure under directed suprema
restricts a directed set to the part above one of its profiles, where all supports lie in one
finite set, and uses `exists_cofinal_fiber` to find a cofinal part with a single certificate; a
cofinal part of private rows of one key either has a greatest element or reaches arbitrarily high
levels. Directed lifting likewise takes `H` to be the support of one profile of the directed set
and uses compactness coordinatewise. Density is proved in the form (SD) from Chen–He's
bridge-density witnesses `v_n ≤ c_n ≤ a`.

The arXiv version of Chen–He (v1) was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open Profile TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

variable {A : Type} [CompleteLattice A]

/-- A monotone sequence of profiles whose coordinates increase to those of `a`, restricted to a
set reaching arbitrarily far along it, has least upper bound `a`. -/
theorem isLUB_of_seq {g : ℕ → Profile A} (hg : Monotone g) {a : Profile A}
    (ha : ∀ i, ⨆ n, (g n).val i = a.val i) {S : Set (WithBot (Profile A))}
    (h1 : ∀ y ∈ S, ∃ n, y = ↑(g n)) (h2 : ∀ n, ∃ m, n ≤ m ∧ (↑(g m) : WithBot _) ∈ S) :
    IsLUB S (a : WithBot (Profile A)) := by
  constructor
  · intro y hy
    obtain ⟨n, rfl⟩ := h1 y hy
    exact WithBot.coe_le_coe.2 fun i ↦ ha i ▸ le_iSup (fun n ↦ (g n).val i) n
  · intro u hu
    obtain ⟨m, -, hm⟩ := h2 0
    induction u using WithBot.recBotCoe with
    | bot => exact absurd (hu hm) (WithBot.not_coe_le_bot _)
    | coe w =>
      refine WithBot.coe_le_coe.2 fun i ↦ (ha i).symm.le.trans (iSup_le fun n ↦ ?_)
      obtain ⟨m, hnm, hm⟩ := h2 n
      exact (hg hnm i).trans (WithBot.coe_le_coe.1 (hu hm) i)

/-- The profiles of a directed set form a directed set. -/
theorem directedOn_profs {E : Set (WithBot (Profile A))} (hE : DirectedOn (· ≤ ·) E) :
    DirectedOn (· ≤ ·) (profs E) := by
  intro f hf g hg
  obtain ⟨z, hz, hfz, hgz⟩ := hE _ hf _ hg
  induction z using WithBot.recBotCoe with
  | bot => exact absurd hfz (WithBot.not_coe_le_bot _)
  | coe w => exact ⟨w, hz, WithBot.coe_le_coe.1 hfz, WithBot.coe_le_coe.1 hgz⟩

/-- A point above a profile is a profile. -/
theorem exists_eq_coe_of_le {f : Profile A} {y : WithBot (Profile A)} (h : (f : WithBot _) ≤ y) :
    ∃ w : Profile A, y = ↑w ∧ f ≤ w := by
  induction y using WithBot.recBotCoe with
  | bot => exact absurd h (WithBot.not_coe_le_bot _)
  | coe w => exact ⟨w, rfl, WithBot.coe_le_coe.1 h⟩

namespace CoordSystem

variable (C : CoordSystem A) [Countable A]

/-- The marker profile with value `e i` at `r` and `⊤` elsewhere is retained. -/
theorem ret_single (r i : ℕ) : C.Ret (single r (C.e i)) :=
  .marker r i (by simp only [single_val, ↓reduceIte])

/-- **Chen–He, Theorem 6.7.** The retained set is closed under directed suprema. -/
theorem dirSupClosed_retained : DirSupClosed C.retained := by
  intro d hdP hne hdir x hx
  induction x using WithBot.recBotCoe with
  | bot => exact C.bot_mem_retained
  | coe p =>
  rw [C.coe_mem_retained]
  obtain ⟨a₀, ha₀⟩ := profs_nonempty_of_isLUB hx
  -- restrict to the part of `d` above `a₀`
  let d' := d ∩ Ici (a₀ : WithBot (Profile A))
  have hd'd : d' ⊆ d := inter_subset_left
  have hcof : ∀ b ∈ d, ∃ c ∈ d', b ≤ c := fun b hb ↦ by
    obtain ⟨c, hc, hac, hbc⟩ := hdir _ ha₀ b hb
    exact ⟨c, ⟨hc, hac⟩, hbc⟩
  have hdir' : DirectedOn (· ≤ ·) d' := DirectedOn.of_cofinal hdir hd'd hcof
  have hne' : d'.Nonempty := ⟨_, ha₀, mem_Ici.2 le_rfl⟩
  have hx' : IsLUB d' ↑p := (isLUB_iff_of_cofinal hd'd hcof).2 hx
  have hd'P : ∀ y ∈ d', ∃ f : Profile A, y = ↑f ∧ a₀ ≤ f ∧ C.Ret f := fun y hy ↦ by
    obtain ⟨f, rfl, hf⟩ := exists_eq_coe_of_le hy.2
    exact ⟨f, rfl, hf, C.coe_mem_retained.1 (hdP hy.1)⟩
  -- one certificate is cofinal
  classical
  let S : Finset (Bool × ℕ) := Finset.univ ×ˢ a₀.property.toFinset
  have hS : ∀ y ∈ d', C.cert y ∈ S := fun y hy ↦ by
    obtain ⟨f, rfl, hf, hfR⟩ := hd'P y hy
    exact Finset.mem_product.2 ⟨Finset.mem_univ _,
      a₀.property.mem_toFinset.2 (supp_anti hf (C.cert_spec hfR).1)⟩
  obtain ⟨c, hc⟩ := exists_cofinal_fiber hdir' hne' C.cert S hS
  let D := {y ∈ d' | C.cert y = c}
  have hDd' : D ⊆ d' := fun _ h ↦ h.1
  have hcofD : ∀ y ∈ d', ∃ z ∈ D, y ≤ z := fun y hy ↦ by
    obtain ⟨b, hb, hbc, hyb⟩ := hc y hy
    exact ⟨b, ⟨hb, hbc⟩, hyb⟩
  have hdirD : DirectedOn (· ≤ ·) D := DirectedOn.of_cofinal hdir' hDd' hcofD
  have hxD : IsLUB D ↑p := (isLUB_iff_of_cofinal hDd' hcofD).2 hx'
  obtain ⟨y₀, hy₀⟩ : D.Nonempty := by
    obtain ⟨z, hz, -⟩ := hcofD _ hne'.some_mem
    exact ⟨z, hz⟩
  obtain ⟨b, s⟩ := c
  cases b with
  | true =>
    -- marker case: one marker value at `s` throughout `D`
    have hmark : ∀ y ∈ D, ∃ f : Profile A, y = ↑f ∧ ∃ i, f.val s = C.e i := fun y hy ↦ by
      obtain ⟨f, rfl, -, hfR⟩ := hd'P y (hDd' hy)
      have hcert : C.cert f = (true, s) := hy.2
      obtain ⟨i, hi⟩ := (C.cert_spec hfR).2.1 (by rw [hcert])
      rw [hcert] at hi
      exact ⟨f, rfl, i, hi⟩
    obtain ⟨f₀, rfl, i₀, hi₀⟩ := hmark y₀ hy₀
    have hall : ∀ f : Profile A, (f : WithBot _) ∈ D → f.val s = C.e i₀ := by
      intro f hf
      obtain ⟨z, hz, hfz, h0z⟩ := hdirD _ hf _ hy₀
      obtain ⟨g, rfl, j, hj⟩ := hmark z hz
      obtain ⟨f', hf', i, hi⟩ := hmark _ hf
      obtain rfl := WithBot.coe_inj.1 hf'
      have h1 := WithBot.coe_le_coe.1 hfz s
      have h2 := WithBot.coe_le_coe.1 h0z s
      rw [hi, hj] at h1
      rw [hi₀, hj] at h2
      rw [hi, C.e_anti _ _ h1, ← C.e_anti _ _ h2]
    refine .marker s i₀ ?_
    rw [eq_iSup_of_isLUB hxD s]
    refine le_antisymm (iSup₂_le fun f hf ↦ (hall f hf).le) ?_
    exact (hi₀.symm.le).trans (le_iSup₂ (f := fun (f : Profile A) (_ : f ∈ profs D) ↦ f.val s)
      f₀ hy₀)
  | false =>
    -- row case: all of `D` lies on the rows of one key
    have hrow : ∀ y ∈ D, ∃ k n, priv k = s ∧ y = ↑(C.row k n) ∧ C.Ret k.1 := fun y hy ↦ by
      obtain ⟨f, rfl, -, hfR⟩ := hd'P y (hDd' hy)
      have hcert : C.cert f = (false, s) := hy.2
      obtain ⟨k, n, hk, rfl, hkR⟩ := (C.cert_spec hfR).2.2 (by rw [hcert])
      rw [hcert] at hk
      exact ⟨k, n, hk, rfl, hkR⟩
    obtain ⟨κ, -, hκ, -, hκR⟩ := hrow y₀ hy₀
    have hD : ∀ y ∈ D, ∃ n, y = ↑(C.row κ n) := fun y hy ↦ by
      obtain ⟨k, n, hk, rfl, -⟩ := hrow y hy
      obtain rfl := priv_injective (hk.trans hκ.symm)
      exact ⟨n, rfl⟩
    let N := {n | (↑(C.row κ n) : WithBot (Profile A)) ∈ D}
    have hNne : N.Nonempty := by
      obtain ⟨n, hn⟩ := hD y₀ hy₀
      exact ⟨n, show _ ∈ D from hn ▸ hy₀⟩
    by_cases hb : BddAbove N
    · -- a greatest row
      have hm : sSup N ∈ N := Nat.sSup_mem hNne hb
      have hgr : IsGreatest D ↑(C.row κ (sSup N)) := ⟨hm, fun y hy ↦ by
        obtain ⟨n, rfl⟩ := hD y hy
        exact WithBot.coe_le_coe.2 (C.row_mono κ (le_csSup hb hy))⟩
      rw [WithBot.coe_inj.1 (hxD.unique hgr.isLUB)]
      exact .row κ hκR _
    · -- the rows reach arbitrarily high levels
      rw [not_bddAbove_iff] at hb
      have hlub : IsLUB D ↑κ.1 := isLUB_of_seq (C.row_mono κ) (C.iSup_row κ) hD fun n ↦ by
        obtain ⟨m, hm, hnm⟩ := hb n
        exact ⟨m, hnm.le, hm⟩
      rw [WithBot.coe_inj.1 (hxD.unique hlub)]
      exact hκR

/-- **Chen–He, Proposition 6.8 (directed lifting).** -/
theorem lifting_retained (E : Set (WithBot (Profile A))) (hne : E.Nonempty)
    (hdir : DirectedOn (· ≤ ·) E) (x : WithBot (Profile A)) (hx : IsLUB E x)
    (p : WithBot (Profile A)) (hp : p ∈ C.retained) (hpx : p ≤ x) :
    ∃ B ⊆ C.retained, B.Nonempty ∧ DirectedOn (· ≤ ·) B ∧ IsLUB B p ∧
      ∀ b ∈ B, ∃ e ∈ E, b ≤ e := by
  induction p using WithBot.recBotCoe with
  | bot =>
    obtain ⟨e, he⟩ := hne
    exact ⟨{⊥}, by simpa only [singleton_subset_iff] using C.bot_mem_retained, singleton_nonempty _,
      directedOn_singleton _, isLUB_singleton, fun b hb ↦ ⟨e, he, by rw [hb]; exact bot_le⟩⟩
  | coe q =>
  rw [C.coe_mem_retained] at hp
  obtain ⟨a, rfl, hqa⟩ := exists_eq_coe_of_le hpx
  obtain ⟨y₀, hy₀⟩ := profs_nonempty_of_isLUB hx
  classical
  let κ : Key A := (q, y₀.property.toFinset)
  refine ⟨range fun n ↦ (↑(C.row κ n) : WithBot (Profile A)), ?_, range_nonempty _,
    directedOn_range.2 (WithBot.coe_mono.comp (C.row_mono κ)).directed_le,
    isLUB_of_seq (C.row_mono κ) (C.iSup_row κ) (fun y ⟨n, hn⟩ ↦ ⟨n, hn.symm⟩)
      fun n ↦ ⟨n, le_rfl, mem_range_self n⟩, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact C.coe_mem_retained.2 (.row κ hp n)
  rintro _ ⟨n, rfl⟩
  -- for each coordinate of `H`, a profile of `E` above the row there
  have hcoord : ∀ s ∈ κ.2, ∃ z ∈ E, ∃ w : Profile A, z = ↑w ∧ a.val s ⊓ C.t n ≤ w.val s := by
    intro s _
    obtain ⟨_, ⟨w, hw, rfl⟩, hle⟩ := C.compact n (a.val s ⊓ C.t n) inf_le_right
      ((fun f : Profile A ↦ f.val s) '' profs E) (a.val s) (Nonempty.image _ ⟨y₀, hy₀⟩)
      ((directedOn_profs hdir).mono_comp fun f g h ↦ le_iff.1 h s) (isLUB_coord hx s) inf_le_left
    exact ⟨_, hw, w, rfl, hle⟩
  choose! zf hzE hzw using hcoord
  obtain ⟨u, huE, hu⟩ := DirectedOn.exists_ub_finset hdir ⟨_, hy₀⟩
    (insert (y₀ : WithBot (Profile A)) (κ.2.image zf)) fun z hz ↦ by
      rcases Finset.mem_insert.1 hz with rfl | hz
      · exact hy₀
      · obtain ⟨s, hs, rfl⟩ := Finset.mem_image.1 hz
        exact hzE s hs
  obtain ⟨w, rfl, hyw⟩ := exists_eq_coe_of_le (hu _ (Finset.mem_insert_self _ _))
  refine ⟨_, huE, WithBot.coe_le_coe.2 fun s ↦ ?_⟩
  by_cases hs : s ∈ κ.2
  · obtain ⟨w', hw', hle⟩ := hzw s hs
    have hw'w : w' ≤ w := WithBot.coe_le_coe.1
      (hw' ▸ hu _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem zf hs)))
    rw [C.row_of_mem κ n hs]
    exact (inf_le_inf_right _ (le_iff.1 hqa s)).trans (hle.trans (hw'w s))
  · have : y₀.val s = ⊤ := by
      by_contra h
      exact hs (y₀.property.mem_toFinset.2 h)
    exact le_top.trans (this ▸ hyw s)

/-- **Chen–He, Proposition 6.8 (density).** A Scott-closed set containing the retained points
below `x` contains `x`; the witnesses are Chen–He's bridge-density sequences. -/
theorem dense_retained (x : WithBot (Profile A)) (G : Set (WithBot (Profile A)))
    (hG : ScottClosed G) (hP : ∀ p ∈ C.retained, p ≤ x → p ∈ G) : x ∈ G := by
  induction x using WithBot.recBotCoe with
  | bot => exact hP ⊥ C.bot_mem_retained le_rfl
  | coe a =>
  let r := priv ((a, ∅) : Key A)
  have har : a.val r = ⊤ := val_priv ((a, ∅) : Key A)
  have hc : ∀ n, (↑(a.update r (C.e n)) : WithBot (Profile A)) ∈ G := fun n ↦
    hP _ (C.coe_mem_retained.2 (.marker r n (by simp only [update_val, update_self])))
      (WithBot.coe_le_coe.2 fun s ↦ by
        by_cases hs : s = r
        · subst hs; rw [har]; exact le_top
        · rw [update_val, Function.update_of_ne hs])
  have hv : ∀ n, (↑(a.update r (C.t n)) : WithBot (Profile A)) ∈ G := fun n ↦
    hG.1 (WithBot.coe_le_coe.2 fun s ↦ by
      by_cases hs : s = r
      · subst hs; simp only [update_val, Function.update_self]; exact C.t_le_e n
      · rw [update_val, update_val, Function.update_of_ne hs, Function.update_of_ne hs])
      (hc n)
  have hmono : Monotone fun n ↦ a.update r (C.t n) := fun n m hnm s ↦ by
    by_cases hs : s = r
    · subst hs; simp only [update_val, Function.update_self]; exact C.t_mono hnm
    · rw [update_val, update_val, Function.update_of_ne hs, Function.update_of_ne hs]
  refine hG.2 (by rintro _ ⟨n, rfl⟩; exact hv n) (range_nonempty _)
    (directedOn_range.2 (WithBot.coe_mono.comp hmono).directed_le)
    (isLUB_of_seq hmono (fun s ↦ ?_) (fun y ⟨n, hn⟩ ↦ ⟨n, hn.symm⟩)
      fun n ↦ ⟨n, le_rfl, mem_range_self n⟩)
  by_cases hs : s = r
  · subst hs; simp only [update_val, Function.update_self, C.iSup_t, har]
  · simp only [update_val, Function.update_of_ne hs, iSup_const]

/-- The retained set satisfies the hypotheses of Chen–He's Proposition 3.4. -/
theorem isTwoEquable_retained : IsTwoEquable C.retained :=
  ⟨C.dirSupClosed_retained, C.lifting_retained, C.dense_retained⟩

/-- **Chen–He, Proposition 6.10.** The retained dcpo has no greatest element. -/
theorem retained_no_top (q : C.retained) : ∃ q' : C.retained, ¬ q' ≤ q := by
  obtain ⟨x, hx⟩ := q
  induction x using WithBot.recBotCoe with
  | bot =>
    exact ⟨⟨_, C.coe_mem_retained.2 (C.ret_single 0 0)⟩, WithBot.not_coe_le_bot _⟩
  | coe f =>
    obtain ⟨s, hs⟩ := (C.coe_mem_retained.1 hx).exists_ne_top
    refine ⟨⟨_, C.coe_mem_retained.2 (C.ret_single (s + 1) 0)⟩, fun h ↦ hs ?_⟩
    have := WithBot.coe_le_coe.1 (show (_ : WithBot (Profile A)) ≤ _ from h) s
    have hne : s ≠ s + 1 := (Nat.succ_ne_self s).symm
    simp only [single_val, hne, ↓reduceIte] at this
    exact top_le_iff.1 this

end CoordSystem

/-- **Chen–He, Theorem 6.11.** Any coordinate system on a countable complete lattice yields a
complete lattice that is not `C_σ`-determined. -/
theorem not_zhaoCompleteLatticeCSigmaDetermined (C : CoordSystem A) [Countable A] :
    ¬ ZhaoCompleteLatticeCSigmaDetermined := by
  intro hZ
  obtain ⟨hD, hdet⟩ := hZ (WithBot (Profile A))
  obtain ⟨hQ, hiso⟩ := isDcpo_and_areScottClosedIso hD C.isTwoEquable_retained
  exact not_arePosetIso_of_top (t := (⊤ : WithBot (Profile A))) (fun _ ↦ le_top)
    C.retained_no_top (hdet _ hQ hiso)

end TopologyByExample.OpenProblems.Solutions.CSigma

end
end _Consolidated_002

-- Source: CSigma/ProductClosure.lean
section _Consolidated_003

/-!
# The retained set `P×` has the Scott-closed sets of `K × (0, 1]`

For the retained set `P× ⊆ X = K × (0, 1]` of `ProductRows`, this file proves the three
conditions of `IsTwoEquable` and that `P×` has no greatest element, following Chen and He
(*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint):

* `dirSupClosed_PSet` (Chen–He, Theorem 5.7): `P×` is closed under directed suprema. Chen–He pass
  to a cofinal increasing sequence (using countability of `P×`) and then to a subsequence with a
  fixed certificate; we instead restrict a directed set to the part above one of its members,
  where only finitely many certificates occur, and take a cofinal class of points with one
  certificate (`exists_cofinal_fiber`). A marker class has constant marker index, because the
  marker heights decrease while the profile values increase; a row class lies on one private row
  and has either a greatest element or the endpoint of the row as supremum.
* `lifting_PSet` (Chen–He, Proposition 5.9): directed lifting, by the rows along the row datum
  `(sup E, supp y₀, b, r)` for a member `y₀` of the directed set `E`.
* `dense_PSet` (Chen–He, Lemma 5.8): the markers are dense below every point.
* `exists_not_le_PSet` (Chen–He, Proposition 5.6): `P×` has no greatest element.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.CSigma

open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.TbeOp0221

namespace Product

/-! ### Generalities -/

/-- The image of a directed set under a monotone map is directed. -/
theorem directedOn_image {α β : Type*} [Preorder α] [Preorder β] {f : α → β} (hf : Monotone f)
    {s : Set α} (hs : DirectedOn (· ≤ ·) s) : DirectedOn (· ≤ ·) (f '' s) := by
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  obtain ⟨c, hc, hac, hbc⟩ := hs a ha b hb
  exact ⟨f c, ⟨c, hc, rfl⟩, hf hac, hf hbc⟩

/-- A dcpo provides least upper bounds of nonempty directed sets. -/
theorem exists_isLUB_of_isDcpo {D : Type} [PartialOrder D] (hD : IsDcpo D) {A : Set D}
    (hne : A.Nonempty) (hdir : DirectedOn (· ≤ ·) A) : ∃ s, IsLUB A s := by
  obtain ⟨s, hs1, hs2⟩ := hD A hne fun a ha b hb ↦ hdir a ha b hb
  exact ⟨s, hs1, fun u hu ↦ hs2 u hu⟩

/-- `X = K × (0, 1]` is a dcpo. -/
theorem isDcpo_X : IsDcpo X := by
  intro d hne hdir
  have hdir' : DirectedOn (· ≤ ·) d := fun a ha b hb ↦ hdir a ha b hb
  obtain ⟨a, ha⟩ := exists_isLUB_of_isDcpo KDcpo.isDcpo (hne.image Prod.fst)
    (directedOn_image monotone_fst hdir')
  obtain ⟨t, ht⟩ := exists_isLUB_of_isDcpo UnitIoc.isDcpo (hne.image Prod.snd)
    (directedOn_image monotone_snd hdir')
  have h : IsLUB d (a, t) := isLUB_prod.2 ⟨ha, ht⟩
  exact ⟨(a, t), h.1, fun _ hu ↦ h.2 hu⟩

/-- A finite value below a supremum in `ℕ∞` is below some member. -/
theorem exists_le_of_le_biSup {α : Type*} {s : Set α} (hs : s.Nonempty) (g : α → ℕ∞) {m : ℕ}
    (hm : (m : ℕ∞) ≤ ⨆ a ∈ s, g a) : ∃ a ∈ s, (m : ℕ∞) ≤ g a := by
  cases m with
  | zero => obtain ⟨a, ha⟩ := hs; exact ⟨a, ha, by simp only [CharP.cast_eq_zero, zero_le]⟩
  | succ k =>
    have hk : (k : ℕ∞) < ⨆ a ∈ s, g a :=
      lt_of_lt_of_le (by exact_mod_cast Nat.lt_succ_self k) hm
    obtain ⟨a, ha, hka⟩ := lt_biSup_iff.1 hk
    exact ⟨a, ha, by push_cast; exact Order.add_one_le_of_lt hka⟩

/-- The first coordinate of the supremum of a nonempty set in `X` is coordinatewise. -/
theorem fst_val_of_isLUB {C : Set X} (hC : C.Nonempty) {x : X} (hx : IsLUB C x) (i : ℕ) :
    x.1.val i = ⨆ f ∈ Prod.fst '' C, f.val i :=
  KDcpo.val_of_isLUB (hC.image _) (isLUB_prod.1 hx).1 i

/-! ### Certificates -/

open Classical in
/-- A chosen certificate of a point: a marker or row coordinate. -/
noncomputable def cert (p : X) : Bool × ℕ :=
  if h : ∃ i, MarkerAt p i then (true, h.choose)
  else if h' : ∃ k, RowAt p k then (false, h'.choose) else (true, 0)

theorem cert_mem_supp {p : X} (hp : InP p) : (cert p).2 ∈ p.1.supp := by
  unfold cert
  split_ifs with h h'
  · exact h.choose_spec.mem_supp
  · exact h'.choose_spec.mem_supp
  · rcases hp.cert with h1 | h1
    · exact absurd h1 h
    · exact absurd h1 h'

theorem markerAt_of_cert {p : X} (hp : InP p) {i : ℕ} (h : cert p = (true, i)) :
    MarkerAt p i := by
  unfold cert at h
  split_ifs at h with h1 h2
  · cases h; exact h1.choose_spec
  · cases h
  · rcases hp.cert with h3 | h3
    · exact absurd h3 h1
    · exact absurd h3 h2

theorem rowAt_of_cert {p : X} {k : ℕ} (h : cert p = (false, k)) : RowAt p k := by
  unfold cert at h
  split_ifs at h with h1 h2
  · cases h
  · cases h; exact h2.choose_spec
  · simp only [Prod.mk.injEq, Bool.true_eq_false, false_and] at h

/-! ### Closure under directed suprema -/

/-- **Chen–He, Theorem 5.7.** The retained set is closed under directed suprema in `X`. -/
theorem dirSupClosed_PSet : DirSupClosed PSet := by
  intro d hd hne hdir x hx
  obtain ⟨p0, hp0⟩ := hne
  let d0 := d ∩ Ici p0
  have hd0 : d0 ⊆ d := inter_subset_left
  have hcof : ∀ a ∈ d, ∃ c ∈ d0, a ≤ c := fun a ha ↦ by
    obtain ⟨c, hc, h0c, hac⟩ := hdir p0 hp0 a ha
    exact ⟨c, ⟨hc, h0c⟩, hac⟩
  have hdir0 : DirectedOn (· ≤ ·) d0 := DirectedOn.of_cofinal hdir hd0 hcof
  have hx0 : IsLUB d0 x := (isLUB_iff_of_cofinal hd0 hcof).2 hx
  classical
  let S : Finset (Bool × ℕ) := Finset.univ ×ˢ p0.1.supp_finite.toFinset
  have hS : ∀ p ∈ d0, cert p ∈ S := fun p hp ↦ by
    refine Finset.mem_product.2 ⟨Finset.mem_univ _, ?_⟩
    rw [Set.Finite.mem_toFinset]
    exact KDcpo.supp_anti hp.2.1 (cert_mem_supp (hd hp.1))
  obtain ⟨c, hc⟩ := exists_cofinal_fiber hdir0 ⟨p0, hp0, mem_Ici.2 le_rfl⟩ cert S hS
  let C := {p | p ∈ d0 ∧ cert p = c}
  have hCd0 : C ⊆ d0 := fun p hp ↦ hp.1
  have hcofC : ∀ a ∈ d0, ∃ b ∈ C, a ≤ b := fun a ha ↦ by
    obtain ⟨b, hb, hbc, hab⟩ := hc a ha
    exact ⟨b, ⟨hb, hbc⟩, hab⟩
  have hdirC : DirectedOn (· ≤ ·) C := DirectedOn.of_cofinal hdir0 hCd0 hcofC
  have hxC : IsLUB C x := (isLUB_iff_of_cofinal hCd0 hcofC).2 hx0
  have hInP : ∀ p ∈ C, InP p := fun p hp ↦ hd (hd0 (hCd0 hp))
  obtain ⟨p1, hp1, -⟩ := hcofC p0 ⟨hp0, mem_Ici.2 le_rfl⟩
  obtain ⟨b, k⟩ := c
  cases b with
  | true =>
    -- a marker class: the marker index is constant
    have hmk : ∀ p ∈ C, MarkerAt p k := fun p hp ↦ markerAt_of_cert (hInP p hp) hp.2
    obtain ⟨n1, hn1, hh1⟩ := hmk p1 hp1
    have hidx : ∀ p ∈ C, ∀ q ∈ C, p ≤ q → ∀ n m : ℕ, p.1.val k = n →
        p.2 = toI (βq k n) → q.1.val k = m → q.2 = toI (βq k m) → n = m := by
      intro p _ q _ hpq n m hn hpn hm hqm
      have h1 : (n : ℕ∞) ≤ m := by rw [← hn, ← hm]; exact KDcpo.le_def.1 hpq.1 k
      have h2 : toI (βq k n) ≤ toI (βq k m) := by rw [← hpn, ← hqm]; exact hpq.2
      exact le_antisymm (by exact_mod_cast h1) (le_of_β_le (toI_le_toI.1 h2))
    have hall : ∀ p ∈ C, p.1.val k = n1 ∧ p.2 = toI (βq k n1) := fun p hp ↦ by
      obtain ⟨n, hn, hpn⟩ := hmk p hp
      obtain ⟨q, hq, hpq, hp1q⟩ := hdirC p hp p1 hp1
      obtain ⟨m, hm, hqm⟩ := hmk q hq
      have e1 := hidx p hp q hq hpq n m hn hpn hm hqm
      have e2 := hidx p1 hp1 q hq hp1q n1 m hn1 hh1 hm hqm
      exact ⟨by rw [hn, e1, ← e2], by rw [hpn, e1, ← e2]⟩
    have hx1 : x.1.val k = n1 := by
      rw [fst_val_of_isLUB ⟨p1, hp1⟩ hxC k]
      refine le_antisymm (iSup₂_le ?_) ?_
      · rintro _ ⟨p, hp, rfl⟩; exact (hall p hp).1.le
      · rw [← (hall p1 hp1).1]
        exact le_iSup₂ (f := fun (f : KDcpo) (_ : f ∈ Prod.fst '' C) ↦ f.val k) p1.1
          ⟨p1, hp1, rfl⟩
    have hx2 : x.2 = toI (βq k n1) := by
      have h := (isLUB_prod.1 hxC).2
      refine le_antisymm (h.2 ?_) ?_
      · rintro _ ⟨p, hp, rfl⟩; exact (hall p hp).2.le
      · rw [← (hall p1 hp1).2]; exact h.1 ⟨p1, hp1, rfl⟩
    have : x = (x.1, toI (βq k n1)) := Prod.ext rfl hx2
    rw [this]
    exact InP.marker x.1 k n1 hx1
  | false =>
    -- a row class: one private row
    have hrw : ∀ p ∈ C, RowAt p k := fun p hp ↦ rowAt_of_cert hp.2
    obtain ⟨τ, n1, hτk, hba, hq, hp1eq⟩ := hrw p1 hp1
    have hon : ∀ p ∈ C, ∃ n, p = row τ n := fun p hp ↦ by
      obtain ⟨τ', n, hτ'k, -, -, rfl⟩ := hrw p hp
      have : τ' = τ := priv_injective (hτ'k.trans hτk.symm)
      exact ⟨n, by rw [this]⟩
    let N := {n | row τ n ∈ C}
    have hCN : C = row τ '' N := by
      ext p
      refine ⟨fun hp ↦ ?_, ?_⟩
      · obtain ⟨n, rfl⟩ := hon p hp; exact ⟨n, hp, rfl⟩
      · rintro ⟨n, hn, rfl⟩; exact hn
    have hn1N : n1 ∈ N := by
      change row τ n1 ∈ C
      rw [← hp1eq]; exact hp1
    by_cases hbdd : BddAbove N
    · have hmax : sSup N ∈ N := Nat.sSup_mem ⟨n1, hn1N⟩ hbdd
      have hgr : IsGreatest C (row τ (sSup N)) := by
        refine ⟨hmax, ?_⟩
        rw [hCN]
        rintro _ ⟨n, hn, rfl⟩
        exact row_mono τ (le_csSup hbdd hn)
      rw [hxC.unique hgr.isLUB]
      exact hInP _ hmax
    · have hunb : ∀ m, ∃ n ∈ N, m ≤ n := fun m ↦ by
        by_contra hcon
        push Not at hcon
        exact hbdd ⟨m, fun n hn ↦ (hcon n hn).le⟩
      have h := isLUB_row hba hunb
      rw [← hCN] at h
      rw [hxC.unique h]
      exact hq

/-! ### Directed lifting -/

/-- **Chen–He, Proposition 5.9.** The retained set has directed lifting. -/
theorem lifting_PSet : ∀ E : Set X, E.Nonempty → DirectedOn (· ≤ ·) E → ∀ x, IsLUB E x →
    ∀ p ∈ PSet, p ≤ x →
      ∃ B ⊆ PSet, B.Nonempty ∧ DirectedOn (· ≤ ·) B ∧ IsLUB B p ∧ ∀ b ∈ B, ∃ e ∈ E, b ≤ e := by
  intro E hne hdir x hx p hp hpx
  obtain ⟨r, hr⟩ := InP.exists_height hp
  obtain ⟨y0, hy0⟩ := hne
  let τ : Tau := ⟨x.1, y0.1.supp_finite.toFinset, p.1, r⟩
  have hba : τ.b ≤ τ.a := hpx.1
  have hpeq : (τ.b, toI τ.r) = p := Prod.ext rfl hr.symm
  have hq : InP (τ.b, toI τ.r) := by rw [hpeq]; exact hp
  refine ⟨range (row τ), ?_, ⟨_, ⟨0, rfl⟩⟩, ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩; exact InP.row τ n hba hq
  · rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩
    exact ⟨row τ (max n m), ⟨_, rfl⟩, row_mono τ (le_max_left n m),
      row_mono τ (le_max_right n m)⟩
  · have h := isLUB_row hba (N := univ) fun m ↦ ⟨m, mem_univ m, le_rfl⟩
    rwa [image_univ, hpeq] at h
  · rintro _ ⟨n, rfl⟩
    -- coordinates on `H`
    have hcoord : ∀ i, ∃ e ∈ E, min (x.1.val i) n ≤ e.1.val i := fun i ↦ by
      have hle : min (x.1.val i) n ≤ ⨆ f ∈ Prod.fst '' E, f.val i := by
        rw [← fst_val_of_isLUB ⟨y0, hy0⟩ hx i]; exact min_le_left _ _
      have hfin : min (x.1.val i) n ≠ ⊤ :=
        ne_top_of_le_ne_top (ENat.natCast_ne_top n) (min_le_right _ _)
      obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 hfin
      rw [← hm] at hle ⊢
      obtain ⟨f, ⟨e, he, rfl⟩, hf⟩ := exists_le_of_le_biSup (s := Prod.fst '' E)
        ⟨y0.1, y0, hy0, rfl⟩
        (fun f : KDcpo ↦ f.val i) (m := m) hle
      exact ⟨e, he, hf⟩
    choose eI heI hle using hcoord
    -- the height
    have hheight : ∃ e ∈ E, ((rowH τ n).val : ℝ) < e.2.val := by
      have h := UnitIoc.isLUB_val ((show E.Nonempty from ⟨y0, hy0⟩).image Prod.snd)
        (isLUB_prod.1 hx).2
      have hlt : ((rowH τ n).val : ℝ) < x.2.val := by
        have h1 : ((rowH τ n).val : ℝ) < τ.r.val := by exact_mod_cast rowH_lt τ n
        have h2 : (τ.r.val : ℝ) ≤ x.2.val := by
          have := hpx.2
          rw [hr] at this
          exact this
        linarith
      obtain ⟨_, ⟨_, ⟨e, he, rfl⟩, rfl⟩, hlt', -⟩ := h.exists_between hlt
      exact ⟨e, he, hlt'⟩
    obtain ⟨e', he', he'h⟩ := hheight
    classical
    obtain ⟨u, huE, hu⟩ := DirectedOn.exists_ub_finset hdir ⟨y0, hy0⟩
      (insert y0 (insert e' (τ.H.image eI))) (by
        intro z hz
        simp only [Finset.mem_insert, Finset.mem_image] at hz
        rcases hz with rfl | rfl | ⟨i, -, rfl⟩
        · exact hy0
        · exact he'
        · exact heI i)
    refine ⟨u, huE, row_le_of (fun i hi ↦ ?_) (fun i hi ↦ ?_) ?_⟩
    · exact (hle i).trans (KDcpo.le_def.1 (hu _ (Finset.mem_insert_of_mem
      (Finset.mem_insert_of_mem (Finset.mem_image_of_mem eI hi)))).1 i)
    · have hy0i : y0.1.val i = ⊤ := by
        refine KDcpo.not_mem_supp.1 fun hmem ↦ hi ?_
        simpa [τ] using hmem
      exact top_unique ((le_of_eq hy0i.symm).trans (KDcpo.le_def.1 (hu y0 (by simp)).1 i))
    · exact he'h.le.trans (hu e' (by simp)).2

/-! ### Density -/

/-- **Chen–He, Lemma 5.8.** A Scott-closed set containing every retained point below `x`
contains `x`. -/
theorem dense_PSet : ∀ x : X, ∀ G : Set X, ScottClosed G → (∀ p ∈ PSet, p ≤ x → p ∈ G) →
    x ∈ G := by
  rintro ⟨a, t⟩ G hG hP
  -- every point `(a, c)` with `c` rational in `(0, t)` lies in `G`
  have step1 : ∀ c : Qr, (c.val : ℝ) < t.val → (a, toI c) ∈ G := by
    intro c hct
    have hc1 : c.val < 1 := by
      have : (c.val : ℝ) < 1 := lt_of_lt_of_le hct t.property.2
      exact_mod_cast this
    obtain ⟨i, hi, hθ⟩ := exists_θ_eq c.property.1 hc1 a.supp_finite.toFinset
    have hai : a.val i = ⊤ := KDcpo.not_mem_supp.1 fun h ↦ hi (by simpa using h)
    obtain ⟨N, hN⟩ := exists_β_le (i := i) (t := t.val) (by rw [hθ]; exact hct)
    have hupd_le : ∀ n, upd a i n ≤ a := fun n ↦ KDcpo.le_def.2 fun j ↦ by
      by_cases hj : j = i
      · subst hj; rw [hai]; exact le_top
      · rw [upd_ne n hj]
    have hmem : ∀ n ≥ N, (upd a i n, toI c) ∈ G := fun n hn ↦ by
      have hm : (upd a i n, toI (βq i n)) ∈ G :=
        hP _ (InP.marker _ i n (upd_self a i n)) ⟨hupd_le n, hN n hn⟩
      refine hG.1 (show ((upd a i n, toI c) : X) ≤ (upd a i n, toI (βq i n)) from
        ⟨le_rfl, toI_le_toI.2 ?_⟩) hm
      rw [← hθ]; exact (θ_lt_β i n).le
    let D := (fun n ↦ (upd a i n, toI c)) '' Ici N
    have hmono : Monotone fun n ↦ upd a i n := fun n m hnm ↦ KDcpo.le_def.2 fun j ↦ by
      by_cases hj : j = i
      · subst hj; rw [upd_self, upd_self]; exact_mod_cast hnm
      · rw [upd_ne n hj, upd_ne m hj]
    refine hG.2 (d := D) (by rintro _ ⟨n, hn, rfl⟩; exact hmem n hn)
      ⟨_, N, mem_Ici.2 le_rfl, rfl⟩ ?_ ⟨?_, ?_⟩
    · rintro _ ⟨n, hn, rfl⟩ _ ⟨m, -, rfl⟩
      refine ⟨_, ⟨max n m, mem_Ici.2 (le_max_of_le_left (mem_Ici.1 hn)), rfl⟩,
        ⟨hmono (le_max_left n m),
        le_rfl⟩, ⟨hmono (le_max_right n m), le_rfl⟩⟩
    · rintro _ ⟨n, -, rfl⟩; exact ⟨hupd_le n, le_rfl⟩
    · intro u hu
      refine ⟨KDcpo.le_def.2 fun j ↦ ?_, (hu ⟨N, mem_Ici.2 le_rfl, rfl⟩).2⟩
      by_cases hj : j = i
      · subst hj
        rw [hai]
        refine ENat.forall_natCast_le_iff_le.1 fun m _ ↦ ?_
        have h := KDcpo.le_def.1 (hu ⟨max m N, mem_Ici.2 (le_max_right m N), rfl⟩).1 j
        rw [upd_self] at h
        exact le_trans (by exact_mod_cast le_max_left m N) h
      · have h := KDcpo.le_def.1 (hu ⟨N, mem_Ici.2 le_rfl, rfl⟩).1 j
        rwa [upd_ne N hj] at h
  -- the points `(a, c)` have supremum `(a, t)`
  have hrat : ∀ s : ℝ, 0 ≤ s → s < t.val → ∃ c : Qr, s < c.val ∧ (c.val : ℝ) < t.val := by
    intro s hs hst
    obtain ⟨q, hsq, hqt⟩ := exists_rat_btwn hst
    have hq0 : 0 < q := by exact_mod_cast lt_of_le_of_lt hs hsq
    have hq1 : q ≤ 1 := by exact_mod_cast (hqt.trans_le t.property.2).le
    exact ⟨⟨q, hq0, hq1⟩, hsq, hqt⟩
  obtain ⟨c0, -, hc0⟩ := hrat 0 le_rfl t.property.1
  let D := (fun c : Qr ↦ ((a, toI c) : X)) '' {c : Qr | (c.val : ℝ) < t.val}
  refine hG.2 (d := D) (by rintro _ ⟨c, hc, rfl⟩; exact step1 c hc) ⟨_, c0, hc0, rfl⟩ ?_ ⟨?_, ?_⟩
  · rintro _ ⟨c, hc, rfl⟩ _ ⟨c', hc', rfl⟩
    rcases le_total c.val c'.val with h | h
    · exact ⟨_, ⟨c', hc', rfl⟩, ⟨le_rfl, toI_le_toI.2 h⟩, le_rfl⟩
    · exact ⟨_, ⟨c, hc, rfl⟩, le_rfl, ⟨le_rfl, toI_le_toI.2 h⟩⟩
  · rintro _ ⟨c, hc, rfl⟩; exact ⟨le_rfl, hc.le⟩
  · intro u hu
    refine ⟨(hu ⟨c0, hc0, rfl⟩).1, ?_⟩
    change t.val ≤ u.2.val
    by_contra hlt
    push Not at hlt
    obtain ⟨c, hc1, hc2⟩ := hrat u.2.val u.2.property.1.le hlt
    exact absurd (hu ⟨c, hc2, rfl⟩).2 (not_le.2 hc1)

/-! ### Conclusion -/

/-- The retained set satisfies the three conditions of Chen–He's Proposition 3.4. -/
theorem isTwoEquable_PSet : IsTwoEquable PSet :=
  ⟨dirSupClosed_PSet, lifting_PSet, dense_PSet⟩

/-- **Chen–He, Proposition 5.6.** The retained set has no greatest element. -/
theorem exists_not_le_PSet (q : PSet) : ∃ q' : PSet, ¬ q' ≤ q := by
  have hq : InP q.val := q.property
  obtain ⟨s, hs⟩ : (q.val.1.supp).Nonempty := by
    rcases hq.cert with ⟨i, hi⟩ | ⟨k, hk⟩
    · exact ⟨i, hi.mem_supp⟩
    · exact ⟨k, hk.mem_supp⟩
  obtain ⟨r, hr⟩ := Set.Infinite.exists_notMem_finset Set.infinite_univ
    q.val.1.supp_finite.toFinset
  refine ⟨⟨(zK r 0, toI (βq r 0)), InP.marker _ r 0 (zK_self r 0)⟩, fun hle ↦ ?_⟩
  have hsr : s ≠ r := fun h ↦ hr.2 (by rw [← h]; simpa only [Finite.mem_toFinset] using hs)
  have h := KDcpo.le_def.1 (show (zK r 0, toI (βq r 0)) ≤ q.val from hle).1 s
  rw [zK_ne hsr] at h
  exact hs (top_unique h)

/-- The greatest point of `X`. -/
noncomputable def topX : X := (KDcpo.top, ⟨1, one_pos, le_rfl⟩)

theorem le_topX (x : X) : x ≤ topX := ⟨KDcpo.le_top' x.1, x.2.property.2⟩

end Product

end TopologyByExample.OpenProblems.Solutions.CSigma

end
end _Consolidated_003

-- Source: CSigma/FrameRado.lean
section _Consolidated_004

/-!
# The Rado order and its lattice of lower sets

The *Rado order* is the set `R = {(m, n) : m < n}` of pairs of natural numbers ordered by
`(m, n) ≼ (m', n')` iff `m = m'` and `n ≤ n'`, or `n < m'`. Its lower sets form a countable
complete lattice `Down(R)` (Chen and He, *Cσ-unique dcpos: intrinsic characterizations and
counterexamples*, arXiv:2609.40191, preprint, Section 6.1, Proposition 6.1 and Lemma 6.2) which
carries the coordinate system `radoCoordSystem`: `t n = {(i, j) : j ≤ n + 1}` and
`e n = D_(n+2)`, where `D_m = {(i, j) : j < m or i = m}` is the lower set generated by the
`m`-th row.

Countability is proved directly rather than through the well-quasi-order property used by
Chen–He: a lower set other than `R` meets only finitely many rows, and its trace on each row is
an initial segment, recorded by an element of `ℕ∞`.

The arXiv version of Chen–He (v1) was read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.CSigma

/-- The points `(m, n)` of the Rado order, `m < n`. -/
@[ext]
structure Rado where
  /-- The row. -/
  m : ℕ
  /-- The position in the row. -/
  n : ℕ
  lt : m < n

namespace Rado

instance : PartialOrder Rado where
  le a b := (a.m = b.m ∧ a.n ≤ b.n) ∨ a.n < b.m
  le_refl a := Or.inl ⟨rfl, le_rfl⟩
  le_trans a b c hab hbc := by
    have := a.lt; have := b.lt; have := c.lt
    rcases hab with ⟨h1, h2⟩ | h1 <;> rcases hbc with ⟨h3, h4⟩ | h3
    · exact Or.inl ⟨h1.trans h3, h2.trans h4⟩
    · exact Or.inr (by omega)
    · exact Or.inr (by omega)
    · exact Or.inr (by omega)
  le_antisymm a b hab hba := by
    have := a.lt; have := b.lt
    rcases hab with ⟨h1, h2⟩ | h1 <;> rcases hba with ⟨h3, h4⟩ | h3
    · exact Rado.ext h1 (le_antisymm h2 h4)
    all_goals omega

theorem le_def {a b : Rado} : a ≤ b ↔ (a.m = b.m ∧ a.n ≤ b.n) ∨ a.n < b.m := Iff.rfl

/-- The lower set of points with second coordinate at most `n + 1`. -/
def t (n : ℕ) : LowerSet Rado :=
  ⟨{x | x.n ≤ n + 1}, fun a b hba ha ↦ by
    have := b.lt
    rcases le_def.1 hba with ⟨-, h⟩ | h
    · exact h.trans ha
    · change b.n ≤ n + 1
      have := a.lt
      change a.n ≤ n + 1 at ha
      omega⟩

/-- The lower set `D_m` generated by the `m`-th row. -/
def D (k : ℕ) : LowerSet Rado :=
  ⟨{x | x.n < k ∨ x.m = k}, fun a b hba ha ↦ by
    have := a.lt; have := b.lt
    change b.n < k ∨ b.m = k
    rcases le_def.1 hba with ⟨h1, h2⟩ | h1 <;> rcases ha with h | h
    · omega
    · omega
    · omega
    · omega⟩

theorem mem_t {x : Rado} {n : ℕ} : x ∈ t n ↔ x.n ≤ n + 1 := Iff.rfl

theorem mem_D {x : Rado} {k : ℕ} : x ∈ D k ↔ x.n < k ∨ x.m = k := Iff.rfl

theorem finite_t (n : ℕ) : ((t n : LowerSet Rado) : Set Rado).Finite := by
  let f : Rado → ℕ × ℕ := fun x ↦ (x.m, x.n)
  have hf : Function.Injective f := fun a b h ↦ Rado.ext (congrArg Prod.fst h)
    (congrArg Prod.snd h)
  refine ((Set.finite_Iic (n + 1)).prod (Set.finite_Iic (n + 1))).preimage hf.injOn |>.subset ?_
  intro x hx
  have := x.lt
  have hx' : x.n ≤ n + 1 := hx
  exact ⟨show x.m ≤ n + 1 by omega, hx'⟩

/-- A lower set with finitely many points is a compact element. -/
theorem isCompactElement_of_finite {x : LowerSet Rado} (hx : (x : Set Rado).Finite) :
    IsCompactElement x := by
  classical
  intro S u hne hdir hu hxu
  rw [hu.unique (isLUB_sSup S)] at hxu
  have hpt : ∀ p ∈ (x : Set Rado), ∃ y ∈ S, p ∈ y := fun p hp ↦
    LowerSet.mem_sSup_iff.1 (hxu hp)
  choose! yf hyS hpy using hpt
  obtain ⟨u, huS, hu⟩ := DirectedOn.exists_ub_finset hdir hne (hx.toFinset.image yf)
    fun y hy ↦ by
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.1 hy
      exact hyS p (hx.mem_toFinset.1 hp)
  exact ⟨u, huS, fun p hp ↦ hu _ (Finset.mem_image_of_mem yf (hx.mem_toFinset.2 hp)) (hpy p hp)⟩

/-- The trace of a lower set on row `i`, as an element of `ℕ∞`: one more than the largest
position in the row, or `⊤`. -/
noncomputable def rowLen (L : LowerSet Rado) (i : ℕ) : ℕ∞ :=
  ⨆ (j : ℕ) (_ : ∃ h : i < j, (⟨i, j, h⟩ : Rado) ∈ L), ((j + 1 : ℕ) : ℕ∞)

theorem mem_iff_lt_rowLen (L : LowerSet Rado) (x : Rado) :
    x ∈ L ↔ ((x.n : ℕ) : ℕ∞) < rowLen L x.m := by
  constructor
  · intro hx
    refine lt_of_lt_of_le ?_ (le_iSup₂ (f := fun (j : ℕ) (_ : ∃ h : x.m < j,
      (⟨x.m, j, h⟩ : Rado) ∈ L) ↦ ((j + 1 : ℕ) : ℕ∞)) x.n ⟨x.lt, hx⟩)
    exact_mod_cast Nat.lt_succ_self x.n
  · intro hx
    obtain ⟨j, hj⟩ := lt_iSup_iff.1 hx
    obtain ⟨⟨h, hmem⟩, hlt⟩ := lt_iSup_iff.1 hj
    have hle : x.n ≤ j := by exact_mod_cast Nat.lt_succ_iff.1 (by exact_mod_cast hlt)
    exact L.lower (show x ≤ (⟨x.m, j, h⟩ : Rado) from Or.inl ⟨rfl, hle⟩) hmem

/-- A lower set other than `R` lies in finitely many rows. -/
theorem m_le_of_notMem {L : LowerSet Rado} {z : Rado} (hz : z ∉ L) {x : Rado} (hx : x ∈ L) :
    x.m ≤ z.n := by
  by_contra h
  exact hz (L.lower (Or.inr (by omega)) hx)

instance : Countable (LowerSet Rado) := by
  classical
  let φ : LowerSet Rado → Option (List ℕ∞) := fun L ↦
    if h : ∃ z, z ∉ L then some ((List.range (h.choose.n + 1)).map (rowLen L)) else none
  refine Function.Injective.countable (f := φ) fun L L' hLL' ↦ ?_
  by_cases h : ∃ z, z ∉ L <;> by_cases h' : ∃ z, z ∉ L'
  · have e1 : φ L = some ((List.range (h.choose.n + 1)).map (rowLen L)) :=
      dite_eq_left_of_eq_true (eq_true h)
    have e2 : φ L' = some ((List.range (h'.choose.n + 1)).map (rowLen L')) :=
      dite_eq_left_of_eq_true (eq_true h')
    rw [e1, e2, Option.some_inj] at hLL'
    have hlen : h.choose.n + 1 = h'.choose.n + 1 := by
      simpa only [Nat.add_right_cancel_iff, List.length_map,
          List.length_range] using congrArg List.length hLL'
    have hrow : ∀ i, i < h.choose.n + 1 → rowLen L i = rowLen L' i := fun i hi ↦ by
      have := congrArg (fun l ↦ l[i]?) hLL'
      simp only [List.getElem?_map, List.getElem?_range hi,
        List.getElem?_range (hlen ▸ hi)] at this
      exact Option.some_inj.1 this
    refine LowerSet.ext (Set.ext fun x ↦ ?_)
    by_cases hx : x.m < h.choose.n + 1
    · change x ∈ L ↔ x ∈ L'
      rw [mem_iff_lt_rowLen, mem_iff_lt_rowLen, hrow _ hx]
    · constructor
      · intro hxL
        exact absurd (m_le_of_notMem h.choose_spec hxL) (by omega)
      · intro hxL
        exact absurd (m_le_of_notMem h'.choose_spec hxL) (by omega)
  · have e1 : φ L = some _ := dite_eq_left_of_eq_true (eq_true h)
    have e2 : φ L' = none := dite_eq_right_of_eq_false (eq_false h')
    rw [e1, e2] at hLL'
    exact absurd hLL' (Option.some_ne_none _)
  · have e1 : φ L = none := dite_eq_right_of_eq_false (eq_false h)
    have e2 : φ L' = some _ := dite_eq_left_of_eq_true (eq_true h')
    rw [e1, e2] at hLL'
    exact absurd hLL'.symm (Option.some_ne_none _)
  · push Not at h h'
    exact LowerSet.ext (Set.ext fun x ↦ ⟨fun _ ↦ h' x, fun _ ↦ h x⟩)

end Rado

open Rado

/-- The coordinate system on `Down(R)`: `t n = {(i, j) : j ≤ n + 1}` and `e n = D_(n+2)`
(Chen–He, equation (29) and Lemma 6.2). -/
noncomputable def radoCoordSystem : CoordSystem (LowerSet Rado) where
  t := Rado.t
  e n := D (n + 2)
  t_mono n n' h x hx := (mem_t.1 hx).trans (by omega)
  iSup_inf_t L := LowerSet.ext (Set.ext fun x ↦ by
    change x ∈ ⨆ n, L ⊓ Rado.t n ↔ x ∈ L
    simp only [LowerSet.mem_iSup_iff, LowerSet.mem_inf_iff, mem_t]
    exact ⟨fun ⟨_, h, _⟩ ↦ h, fun h ↦ ⟨x.n, h, by omega⟩⟩)
  compact n x hx := isCompactElement_of_finite ((finite_t n).subset hx)
  t_le_e n x hx := Or.inl (by have := mem_t.1 hx; omega)
  e_ne_top n h := by
    have : (⟨n + 3, n + 4, by omega⟩ : Rado) ∈ D (n + 2) := h ▸ LowerSet.mem_top
    rcases mem_D.1 this with h | h <;> simp at h
  e_anti n k h := by
    have hmem : (⟨n + 2, n + k + 3, by omega⟩ : Rado) ∈ D (n + 2) := Or.inr rfl
    rcases mem_D.1 (h hmem) with h | h <;> simp at h <;> omega

end TopologyByExample.OpenProblems.Solutions.CSigma

end
end _Consolidated_004

-- Source: TbeOp0607/Compact.lean
section _Consolidated_005

/-!
# The Hattori compactification

Label the split Cantor set by a value and a side. At a doubleton the right-hand
side includes the terminating binary expansion, and at a singleton it is the only
side. These labels give an order-preserving bijection onto the compactification
of Chatyrko and Karassev, hence a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

variable {Y : Set Cantor}

open QagtPartQ3

/-- A real point is ordinary if its fibre has no left-hand representative. -/
def ordinary (Y : Set Cantor) : Set ℝ := {x | ∀ p : Space Y, proj p = scale x → p ∈ right Y}

/-- The real line sits in the compactification on the right side of each doubleton. -/
def liftReal (A : Set ℝ) (x : ℝ) : HattoriCompCarrier A :=
  some (some ⟨(x, true), fun _ ↦ rfl⟩)

/-- The value of the label on the closed unit interval. -/
def valK {A : Set ℝ} : HattoriCompCarrier A → ℝ
  | none => 0
  | some none => 1
  | some (some p) => scale p.val.1

/-- Which labels are on the right. The left endpoint is included and the right one excluded. -/
def rightK {A : Set ℝ} : HattoriCompCarrier A → Prop
  | none => True
  | some none => False
  | some (some p) => p.val.2 = true

private theorem lt_iff {A : Set ℝ} (x y : HattoriCompCarrier A) :
    hattoriCompLt A x y ↔
      valK x < valK y ∨ (valK x = valK y ∧ ¬rightK x ∧ rightK y) := by
  rcases x with _ | (_ | x) <;> rcases y with _ | (_ | y)
  · simp only [hattoriCompLt, valK, lt_self_iff_false, not_and_self, and_false, or_self]
  · simp only [hattoriCompLt, valK, zero_lt_one, zero_ne_one, false_and, or_false]
  · simp only [hattoriCompLt, valK, (scale_mem y.val.1).1, true_or]
  · simp only [hattoriCompLt, valK, one_ne_zero, false_and, or_false, false_iff, not_lt,
      zero_le_one]
  · simp only [hattoriCompLt, valK, lt_self_iff_false, not_and_self, and_false, or_self]
  · have hy := (scale_mem y.val.1).2
    simp only [hattoriCompLt, valK, hy.not_gt, hy.ne', false_and, or_self]
  · have hx := (scale_mem x.val.1).1
    simp only [hattoriCompLt, valK, hx.not_gt, hx.ne', false_and, or_self]
  · simp only [hattoriCompLt, valK, (scale_mem x.val.1).2, true_or]
  · simp only [hattoriCompLt, valK, scale_mono.lt_iff_lt, scale_mono.injective.eq_iff, rightK,
      Bool.not_eq_true]

private theorem lt_cases {A : Set ℝ} (x y : HattoriCompCarrier A) (h : x ≠ y) :
    hattoriCompLt A x y ∨ hattoriCompLt A y x := by
  rcases x with _ | (_ | ⟨⟨x, a⟩, hx⟩) <;> rcases y with _ | (_ | ⟨⟨y, b⟩, hy⟩) <;>
    simp_all only [hattoriCompLt, ne_eq, Option.some.injEq, Subtype.mk.injEq, Prod.mk.injEq,
      not_true_eq_false, or_true, true_or]
  rcases lt_trichotomy x y with hl | rfl | hl
  · exact Or.inl (Or.inl hl)
  · cases a <;> cases b <;> simp_all
  · exact Or.inr (Or.inl hl)

private theorem lt_asymm {A : Set ℝ} {x y : HattoriCompCarrier A}
    (h : hattoriCompLt A x y) : ¬ hattoriCompLt A y x := by
  rw [lt_iff] at h ⊢
  grind

theorem open_below (A : Set ℝ) (x : HattoriCompCarrier A) :
    IsOpen[hattoriCompTop A] {z | hattoriCompLt A z x} :=
  isOpen_generateFrom_of_mem (Or.inl ⟨x, rfl⟩)

theorem open_above (A : Set ℝ) (x : HattoriCompCarrier A) :
    IsOpen[hattoriCompTop A] {z | hattoriCompLt A x z} :=
  isOpen_generateFrom_of_mem (Or.inr ⟨x, rfl⟩)

private theorem t2Compact (A : Set ℝ) : @T2Space _ (hattoriCompTop A) := by
  let := hattoriCompTop A
  have sep (x y : HattoriCompCarrier A) (h : hattoriCompLt A x y) :
      ∃ u v, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ y ∈ v ∧ Disjoint u v := by
    by_cases ht : ∃ z, hattoriCompLt A x z ∧ hattoriCompLt A z y
    · obtain ⟨z, hz, hz'⟩ := ht
      exact ⟨_, _, open_below A z, open_above A z, hz, hz',
        disjoint_left.mpr fun _ hp hq ↦ lt_asymm hp hq⟩
    · exact ⟨_, _, open_below A y, open_above A x, h, h,
        disjoint_left.mpr fun z hp hq ↦ ht ⟨z, hq, hp⟩⟩
  refine ⟨fun x y hn ↦ ?_⟩
  rcases lt_cases x y hn with h | h
  · exact sep x y h
  · obtain ⟨u, v, hu, hv, hy, hx, hd⟩ := sep y x h
    exact ⟨v, u, hv, hu, hx, hy, hd.symm⟩

/-- The two realizations of a point have the same projection and the same side. -/
def Represents (p : Space Y) (x : HattoriCompCarrier (ordinary Y)) : Prop :=
  proj p = valK x ∧ (p ∈ right Y ↔ rightK x)

private theorem has_label (hY : NoEventuallyConst Y) (p : Space Y) :
    ∃ x, Represents p x := by
  rcases (proj_mem p).1.eq_or_lt with h₀ | h₀
  · have he := (proj_zero_iff hY).mp h₀.symm
    subst p
    exact ⟨none, value_zero, iff_of_true ⟨side_true _, not_both (TailEq.refl _)⟩ trivial⟩
  rcases (proj_mem p).2.eq_or_lt with h₁ | h₁
  · have he := value_eq_one h₁
    have hn : p ∉ right Y := fun h ↦ h.2 (he ▸ TailEq.refl (fun _ ↦ true))
    exact ⟨some none, h₁, iff_of_false hn id⟩
  obtain ⟨r, hr⟩ := scale_onto ⟨h₀, h₁⟩
  by_cases h : p ∈ right Y
  · exact ⟨liftReal _ r, hr.symm, iff_of_true h rfl⟩
  · have hn : r ∉ ordinary Y := fun hx ↦ h (hx p hr.symm)
    exact ⟨some (some ⟨(r, false), fun hx ↦ (hn hx).elim⟩), hr.symm,
      iff_of_false h Bool.false_ne_true⟩

private theorem label_onto (x : HattoriCompCarrier (ordinary Y)) : ∃ p, Represents p x := by
  rcases x with _ | (_ | ⟨⟨r, b⟩, hr⟩)
  · exact ⟨first Y, value_zero, iff_of_true ⟨side_true _, not_both (TailEq.refl _)⟩ trivial⟩
  · exact ⟨mk (fun _ ↦ true) true, value_one, iff_of_false (fun h ↦ h.2 (TailEq.refl _)) id⟩
  cases b
  · have hn : r ∉ ordinary Y := fun h ↦ Bool.false_ne_true (hr h)
    change ¬∀ p : Space Y, proj p = scale r → p ∈ right Y at hn
    push Not at hn
    obtain ⟨p, hp, hp'⟩ := hn
    exact ⟨p, hp, iff_of_false hp' Bool.false_ne_true⟩
  · obtain ⟨p, hp, hp'⟩ := right_exists (Y := Y) _ (scale_mem r)
    exact ⟨p, hp, iff_of_true hp' rfl⟩

private theorem Represents.before (hY : NoEventuallyConst Y)
    {x y : HattoriCompCarrier (ordinary Y)} {p q : Space Y}
    (hp : Represents p x) (hq : Represents q y) : Before p q ↔ hattoriCompLt (ordinary Y) x y := by
  rw [before_iff hY, lt_iff, hp.1, hq.1, hp.2, hq.2]

/-- The split Cantor compactum is the Hattori compactification for this ordinary set. -/
theorem compact_equiv (hY : NoEventuallyConst Y) :
    letI := hattoriCompTop (ordinary Y)
    ∃ e : Space Y ≃ₜ HattoriCompCarrier (ordinary Y), ∀ p, Represents p (e p) := by
  let := hattoriCompTop (ordinary Y)
  have := t2Compact (ordinary Y)
  choose f hf using has_label hY
  have inj : Function.Injective f := by
    intro p q h
    have hh : ¬hattoriCompLt (ordinary Y) (f p) (f p) := fun he ↦ lt_asymm he he
    rcases before_cases p q with he | he | he
    · exact he
    · exact (hh (h.symm ▸ ((hf p).before hY (hf q)).mp he)).elim
    · exact (hh (h.symm ▸ ((hf q).before hY (hf p)).mp he)).elim
  have surj : Function.Surjective f := by
    intro x
    obtain ⟨p, hp⟩ := label_onto x
    refine ⟨p, by_contra fun hn ↦ ?_⟩
    have hne : ¬Before p p := by simp only [before_iff hY, lt_self_iff_false, not_and_self,
        and_false, or_self, not_false_eq_true]
    exact (lt_cases _ _ hn).elim
      (fun h ↦ hne (((hf p).before hY hp).mpr h))
      (fun h ↦ hne ((hp.before hY (hf p)).mpr h))
  let e := Equiv.ofBijective f ⟨inj, surj⟩
  have hc : Continuous f := by
    apply continuous_generateFrom_iff.mpr
    rintro _ (⟨y, rfl⟩ | ⟨y, rfl⟩) <;> obtain ⟨q, rfl⟩ := surj y
    · convert below_open q using 1
      ext p
      exact ((hf p).before hY (hf q)).symm
    · convert above_open q using 1
      ext p
      exact ((hf q).before hY (hf p)).symm
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := e) hc, hf⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0607

end
end _Consolidated_005

-- Source: TbeOp0221/Product.lean
section _Consolidated_006

/-!
# The product of the two sober dcpos is not sober

In `P₁ × P₂`, the lower set `A` of the diagonal tops `(t, t)` is Scott-closed and irreducible
but has no greatest element, so the Scott space of `P₁ × P₂` is not sober.

Closedness reduces to one coordinate at a time: for each element `y` of `P₂`, the lower set in
`P₁` of the tops above `y` is Scott-closed, and symmetrically. Irreducibility comes from the
irreducibility of `B` through the diagonal map `B → P₁ × P₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open Set BElt TopologyByExample.OpenProblems.QagtPartQ3

variable {I : Type} {σ : I → ℕ → ℕ × ℕ}

/-- The tops above an element of `Ext σ`. -/
def aboveE (x : Ext σ) : Set (ℕ × ℕ) := {t | x ≤ Ext.base (tp t)}

/-- A set of tops met finitely often by every chain is catcher-free. -/
theorem catcherFree_of_finite {Y : Set (ℕ × ℕ)} (h : ∀ i, {n | σ i n ∈ Y}.Finite) :
    CatcherFree σ Y := by
  rintro ⟨i, hi⟩
  obtain ⟨K, hK⟩ := (h i).bddAbove
  obtain ⟨n, hn, hy⟩ := hi (K + 1)
  have := hK hy
  omega

/-- A set of tops of bounded levels is catcher-free for the first dcpo. -/
theorem catcherFree_of_level_le {Y : Set (ℕ × ℕ)} {N : ℕ} (h : ∀ t ∈ Y, t.2 ≤ N) :
    CatcherFree σ₁ Y := by
  rintro ⟨g, hg⟩
  obtain ⟨n, hn, hy⟩ := hg (N + 1)
  have := h _ hy
  simp only [σ₁] at this
  omega

/-- The tops above an element of `Ext σ` are approximation-closed, provided each chain meets
each block at each level at most once. -/
theorem approxClosed_aboveE
    (hσ : ∀ i a b ℓ (w w' : Word), (code a b w, ℓ) ∈ range (σ i) →
      (code a b w', ℓ) ∈ range (σ i) → w = w') (x : Ext σ) : ApproxClosed (aboveE x) := by
  rcases Ext.cases' x with ⟨i, n, rfl⟩ | ⟨b, rfl⟩ | rfl
  · rintro ⟨m, n'⟩ h
    exfalso
    obtain ⟨a, b, ℓ, -, hinf⟩ := h.exists_infinite
    have mem : ∀ w, w ∈ {w : Word | (code a b w, ℓ) ∈ aboveE (Ext.chain i n : Ext σ)} →
        (code a b w, ℓ) ∈ range (σ i) := by
      intro w hw
      obtain ⟨n'', -, he⟩ := Ext.chain_le_base.mp hw
      exact ⟨n'', (tp_le_tp_iff.mp he.le).symm⟩
    exact hinf (Set.Subsingleton.finite fun w hw w' hw' ↦ hσ i a b ℓ w w' (mem w hw) (mem w' hw'))
  · exact approxClosed_above b
  · intro t h
    exact absurd (h.mono fun s (hs : (Ext.top : Ext σ) ≤ Ext.base (tp s)) ↦
      absurd hs Ext.not_top_le_base) (not_approx_empty t)

/-- A chain of the first dcpo meets each block at each level at most once. -/
theorem σ₁_block (g : ℕ → ℕ) (a b ℓ : ℕ) (w w' : Word) (h : (code a b w, ℓ) ∈ range (σ₁ g))
    (h' : (code a b w', ℓ) ∈ range (σ₁ g)) : w = w' := by
  obtain ⟨n, hn⟩ := h
  obtain ⟨n', hn'⟩ := h'
  simp only [σ₁, Prod.mk.injEq] at hn hn'
  obtain ⟨h1, rfl⟩ := hn
  obtain ⟨h2, rfl⟩ := hn'
  exact (code_inj (h1.symm.trans h2)).2.2

/-- A chain of the second dcpo meets each block at each level at most once. -/
theorem σ₂_block (p : ℕ × (ℕ → Word)) (a b ℓ : ℕ) (w w' : Word)
    (h : (code a b w, ℓ) ∈ range (σ₂ p)) (h' : (code a b w', ℓ) ∈ range (σ₂ p)) : w = w' := by
  obtain ⟨n, hn⟩ := h
  obtain ⟨n', hn'⟩ := h'
  obtain ⟨h1, h2, h3⟩ := code_inj (congrArg Prod.fst hn)
  obtain ⟨h1', h2', h3'⟩ := code_inj (congrArg Prod.fst hn')
  have : n = n' := by
    rw [← Nat.pair_unpair n, ← Nat.pair_unpair n', h1, h2, h1', h2']
  rw [← h3, ← h3', this]

/-- The tops above an element of `B` lie in boundedly many levels. -/
theorem above_level (b : BElt) : ∃ N, ∀ t ∈ above b, t.2 ≤ N := by
  cases b with
  | top m n =>
    refine ⟨n, fun t ht ↦ ?_⟩
    obtain ⟨-, h⟩ := top_le_top.mp ht
    omega
  | num m n a b k =>
    refine ⟨n + 1, fun t ht ↦ ?_⟩
    rcases ht with ⟨-, h⟩ | ⟨-, h, -⟩ | ⟨-, -, h, -⟩ <;> omega
  | word m n a b w =>
    refine ⟨n + 1, fun t ht ↦ ?_⟩
    rcases ht with ⟨-, h⟩ | ⟨-, h, -⟩ <;> omega

/-- The tops above an element of `B` are its home top and tops of a single block. -/
theorem above_block (b : BElt) :
    ∃ h : ℕ × ℕ, ∃ a c, ∀ t ∈ above b, t = h ∨ ∃ w, t.1 = code a c w := by
  cases b with
  | top m n =>
    refine ⟨(m, n), 0, 0, fun t ht ↦ Or.inl ?_⟩
    obtain ⟨h1, h2⟩ := top_le_top.mp ht
    exact Prod.ext h1.symm h2.symm
  | num m n a b k =>
    refine ⟨(m, n), a, b, fun t ht ↦ ?_⟩
    rcases ht with ⟨h1, h2⟩ | ⟨-, -, k', -, h⟩ | ⟨s, -, -, k', -, h⟩
    · exact Or.inl (Prod.ext h1 h2)
    · exact Or.inr ⟨_, h⟩
    · exact Or.inr ⟨_, h⟩
  | word m n a b w =>
    refine ⟨(m, n), a, b, fun t ht ↦ ?_⟩
    rcases ht with ⟨h1, h2⟩ | ⟨-, -, w', -, h⟩
    · exact Or.inl (Prod.ext h1 h2)
    · exact Or.inr ⟨_, h⟩

/-- The tops above an element of `P₂` are catcher-free for `P₁`. -/
theorem catcherFree₁ (y : P₂) : CatcherFree σ₁ (aboveE y) := by
  rcases Ext.cases' y with ⟨p, n, rfl⟩ | ⟨b, rfl⟩ | rfl
  · refine catcherFree_of_level_le (N := p.1) fun t ht ↦ ?_
    obtain ⟨n', -, he⟩ := Ext.chain_le_base.mp ht
    rw [tp_le_tp_iff.mp he.le]
    exact le_rfl
  · obtain ⟨N, hN⟩ := above_level b
    exact catcherFree_of_level_le hN
  · exact catcherFree_of_level_le (N := 0) fun t (ht : (Ext.top : P₂) ≤ Ext.base (tp t)) ↦
      absurd ht Ext.not_top_le_base

/-- The tops above an element of `P₁` are catcher-free for `P₂`. -/
theorem catcherFree₂ (x : P₁) : CatcherFree σ₂ (aboveE x) := by
  rcases Ext.cases' x with ⟨g, n, rfl⟩ | ⟨b, rfl⟩ | rfl
  · refine catcherFree_of_finite fun p ↦ Set.Subsingleton.finite fun n₁ h₁ n₂ h₂ ↦ ?_
    have key : ∀ n', σ₂ p n' ∈ aboveE (Ext.chain g n : P₁) → σ₂ p n' = σ₁ g p.1 := by
      intro n' h
      obtain ⟨m, -, he⟩ := Ext.chain_le_base.mp h
      have e := tp_le_tp_iff.mp he.le
      have hm : m = p.1 := by
        have := congrArg Prod.snd e
        simpa only [σ₁, σ₂] using this.symm
      rw [e, hm]
    exact σ₂_injective p ((key n₁ h₁).trans (key n₂ h₂).symm)
  · obtain ⟨h, a, c, hb⟩ := above_block b
    refine catcherFree_of_finite fun p ↦ ?_
    refine (((Set.finite_singleton h).preimage (σ₂_injective p).injOn).union
      (Set.finite_singleton (Nat.pair a c))).subset fun n hn ↦ ?_
    rcases hb _ hn with e | ⟨w, e⟩
    · exact Or.inl e
    · right
      obtain ⟨h1, h2, -⟩ := code_inj e
      rw [mem_singleton_iff, ← Nat.pair_unpair n, h1, h2]
  · exact catcherFree_of_finite fun p ↦ Set.finite_empty.subset
      fun n (hn : (Ext.top : P₁) ≤ Ext.base (tp (σ₂ p n))) ↦ absurd hn Ext.not_top_le_base

/-- For `y` in `P₂`, the lower set in `P₁` of the tops above `y` is Scott-closed. -/
theorem scottClosed_gen₁ (y : P₂) : ScottClosed (Ext.gen σ₁ (aboveE y)) :=
  Ext.scottClosed_gen σ₁_injective (approxClosed_aboveE σ₂_block y) (catcherFree₁ y)

/-- For `x` in `P₁`, the lower set in `P₂` of the tops above `x` is Scott-closed. -/
theorem scottClosed_gen₂ (x : P₁) : ScottClosed (Ext.gen σ₂ (aboveE x)) :=
  Ext.scottClosed_gen σ₂_injective (approxClosed_aboveE σ₁_block x) (catcherFree₂ x)

/-- The lower set of the diagonal tops of `P₁ × P₂`. -/
def diagSet : Set (P₁ × P₂) := {p | ∃ t, p.1 ≤ Ext.base (tp t) ∧ p.2 ≤ Ext.base (tp t)}

/-- The lower set of the diagonal tops is Scott-closed. -/
theorem scottClosed_diagSet : ScottClosed diagSet := by
  refine ⟨fun a b hba ⟨t, h1, h2⟩ ↦ ⟨t, hba.1.trans h1, hba.2.trans h2⟩, ?_⟩
  rintro d hd hne hdir ⟨x, y⟩ hxy
  obtain ⟨hx, hy⟩ := isLUB_prod.mp hxy
  simp only at hx hy
  have step1 : ∀ e0 ∈ d, ∃ t, x ≤ Ext.base (tp t) ∧ e0.2 ≤ Ext.base (tp t) := by
    intro e0 he0
    have hsub : Prod.fst '' {e | e ∈ d ∧ e0 ≤ e} ⊆ Ext.gen σ₁ (aboveE e0.2) := by
      rintro _ ⟨e, ⟨he, hle⟩, rfl⟩
      obtain ⟨t, h1, h2⟩ := hd he
      exact ⟨t, hle.2.trans h2, h1⟩
    have hdir1 : DirectedOn (· ≤ ·) (Prod.fst '' {e | e ∈ d ∧ e0 ≤ e}) := by
      rintro _ ⟨e, ⟨he, h0e⟩, rfl⟩ _ ⟨f, ⟨hf, h0f⟩, rfl⟩
      obtain ⟨g, hg, heg, hfg⟩ := hdir e he f hf
      exact ⟨g.1, ⟨g, ⟨hg, h0e.trans heg⟩, rfl⟩, heg.1, hfg.1⟩
    have hlub : IsLUB (Prod.fst '' {e | e ∈ d ∧ e0 ≤ e}) x := by
      refine ⟨?_, fun u hu ↦ hx.2 ?_⟩
      · rintro _ ⟨e, ⟨he, -⟩, rfl⟩
        exact hx.1 ⟨e, he, rfl⟩
      · rintro _ ⟨e, he, rfl⟩
        obtain ⟨g, hg, h0g, heg⟩ := hdir e0 he0 e he
        exact heg.1.trans (hu ⟨g, ⟨hg, h0g⟩, rfl⟩)
    obtain ⟨t, ht, hxt⟩ := (scottClosed_gen₁ e0.2).2 hsub ⟨e0.1, e0, ⟨he0, le_rfl⟩, rfl⟩ hdir1 hlub
    exact ⟨t, hxt, ht⟩
  have hsub : Prod.snd '' d ⊆ Ext.gen σ₂ (aboveE x) := by
    rintro _ ⟨e, he, rfl⟩
    obtain ⟨t, h1, h2⟩ := step1 e he
    exact ⟨t, h1, h2⟩
  have hdir2 : DirectedOn (· ≤ ·) (Prod.snd '' d) := by
    rintro _ ⟨e, he, rfl⟩ _ ⟨f, hf, rfl⟩
    obtain ⟨g, hg, h1, h2⟩ := hdir e he f hf
    exact ⟨g.2, ⟨g, hg, rfl⟩, h1.2, h2.2⟩
  obtain ⟨t, hxt, hyt⟩ := (scottClosed_gen₂ x).2 hsub (hne.image _) hdir2 hy
  exact ⟨t, hxt, hyt⟩

/-- The diagonal embedding of `B` into `P₁ × P₂`. -/
def diag (b : BElt) : P₁ × P₂ := (Ext.base b, Ext.base b)

/-- The diagonal embedding is monotone. -/
theorem diag_mono {b c : BElt} (h : b ≤ c) : diag b ≤ diag c :=
  ⟨Ext.base_le_base.mpr h, Ext.base_le_base.mpr h⟩

/-- Preimages of Scott-closed sets under the diagonal embedding are Scott-closed. -/
theorem scottClosed_preimage_diag {F : Set (P₁ × P₂)} (hF : ScottClosed F) :
    ScottClosed (diag ⁻¹' F) := by
  refine ⟨fun b c hcb hb ↦ hF.1 (diag_mono hcb) hb, ?_⟩
  intro D hD hne hdir x hx
  refine hF.2 (d := diag '' D) (by rintro _ ⟨b, hb, rfl⟩; exact hD hb) (hne.image _) ?_ ?_
  · rintro _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩
    obtain ⟨e, he, h1, h2⟩ := hdir b hb c hc
    exact ⟨diag e, ⟨e, he, rfl⟩, diag_mono h1, diag_mono h2⟩
  · refine ⟨?_, fun u hu ↦ ⟨?_, ?_⟩⟩
    · rintro _ ⟨b, hb, rfl⟩; exact diag_mono (hx.1 hb)
    · exact (Ext.isLUB_base hne hx).2 (by rintro _ ⟨b, hb, rfl⟩; exact (hu ⟨b, hb, rfl⟩).1)
    · exact (Ext.isLUB_base hne hx).2 (by rintro _ ⟨b, hb, rfl⟩; exact (hu ⟨b, hb, rfl⟩).2)

/-- The lower set of the diagonal tops is irreducible. -/
theorem ordIrred_diagSet : OrdIrred diagSet := by
  refine ⟨⟨diag (tp (0, 0)), (0, 0), le_rfl, le_rfl⟩, fun F₁ F₂ h₁ h₂ hcov ↦ ?_⟩
  have hcov' : ∀ t, tp t ∈ diag ⁻¹' F₁ ∨ tp t ∈ diag ⁻¹' F₂ := fun t ↦
    hcov ⟨t, le_rfl, le_rfl⟩
  have key : ∀ F : Set (P₁ × P₂), ScottClosed F → (∀ t, tp t ∈ diag ⁻¹' F) → diagSet ⊆ F :=
    fun F hF h p ⟨t, h1, h2⟩ ↦ hF.1 (show p ≤ diag (tp t) from ⟨h1, h2⟩) (h t)
  rcases tops_irred (scottClosed_preimage_diag h₁) (scottClosed_preimage_diag h₂) hcov' with
    h | h
  · exact Or.inl (key F₁ h₁ h)
  · exact Or.inr (key F₂ h₂ h)

/-- The lower set of the diagonal tops has no greatest element. -/
theorem diagSet_noGreatest : ∀ p ∈ diagSet, ∃ q ∈ diagSet, ¬ q ≤ p := by
  rintro p ⟨t, h1, -⟩
  refine ⟨diag (tp (t.1 + 1, t.2)), ⟨_, le_rfl, le_rfl⟩, fun hq ↦ ?_⟩
  have := tp_le_tp_iff.mp (Ext.base_le_base.mp (hq.1.trans h1))
  have := congrArg Prod.fst this
  simp only [Nat.add_eq_left, one_ne_zero] at this

/-- The Scott space of `P₁ × P₂` is not sober. -/
theorem not_sober_prod : ¬ @IsSoberSpace (P₁ × P₂) (scottTop (P₁ × P₂)) :=
  not_isSoberSpace_of scottClosed_diagSet ordIrred_diagSet diagSet_noGreatest

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_006

-- Source: TbeOp2254.lean
section _Consolidated_007

/-!
# A product of two `C_σ`-determined dcpos need not be `C_σ`-determined

Problem TBE-OP-2254 (Zhao, *Directed complete posets determined by Scott closed set lattices and
related work*, Questions Answers Gen. Topology 40(2) (2022), Problem 8) asks whether the product
`P × Q` of two `C_σ`-determined dcpos is `C_σ`-determined. Chen and He (*Cσ-unique dcpos:
intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint, Theorem 5.12)
answer no, and this file formalizes their counterexample:

* `KDcpo` (finite-support profiles `ℕ → ℕ∞`) and `UnitIoc` (the chain `(0, 1]`) are
  `C_σ`-determined (`Factors`);
* the retained subset `P×` of `K × (0, 1]` (`ProductRows`) is a sub-dcpo with directed lifting
  and dense markers (`ProductClosure`), so by Chen–He's Proposition 3.4 (`Restriction`) it is a
  dcpo whose Scott-closed-set lattice is isomorphic to that of `K × (0, 1]`;
* `K × (0, 1]` has a greatest element and `P×` has none, so they are not order-isomorphic.

Chen–He also prove that `K × (0, 1]` is sober; this is not needed for the statement and is not
formalized here. Chen–He call these dcpos *`C_σ`-unique*; the definition is the same.

The departures from the paper are listed in the docstrings of the imported files. The main one:
that `K` and `(0, 1]` are `C_σ`-determined is proved by a short direct argument
(`isCSigmaDetermined_of_lowerClosure`) that is not in the paper; for `K` Chen–He instead appeal to
results of He, Lyu, Chen and Kou on the two-element reflection, and for `(0, 1]` to a result of
Zhao and Xu on continuous dcpos, neither of which was read. The others are cofinal classes in
place of increasing sequences, an inductive retained set in place of stages, and `ℕ`-indexing in
place of positive integers. The arXiv version (v1) of Chen–He, an unrefereed preprint, and
Problem 8 of Zhao's survey were read directly.

## Main results

* `disproved`: the negation of the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2254

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.CSigma
open TopologyByExample.OpenProblems.Solutions.CSigma.Product

/-- **TBE-OP-2254** fails: `K` and `(0, 1]` are `C_σ`-determined dcpos, but their product is not,
since its Scott-closed-set lattice is isomorphic to that of the retained set `P×`, which has no
greatest element. -/
theorem disproved : ¬ QagtPartQ3.ZhaoProductOfCSigmaDeterminedDcpos := by
  intro h
  have hX := h KDcpo UnitIoc KDcpo.isCSigmaDetermined UnitIoc.isCSigmaDetermined
  obtain ⟨hdcpo, hiso⟩ := isDcpo_and_areScottClosedIso isDcpo_X isTwoEquable_PSet
  exact not_arePosetIso_of_top le_topX exists_not_le_PSet (hX.2 PSet hdcpo hiso)

end TopologyByExample.OpenProblems.Solutions.TbeOp2254

end
end _Consolidated_007

-- Source: TbeOp0810.lean
section _Consolidated_008

/-!
# A complete lattice that is not determined by its Scott-closed sets

Problem TBE-OP-0810 (Zhao, *Directed complete posets determined by Scott closed set lattices and
related work*, Questions Answers Gen. Topology 40 (2022), Problem 5) asks whether every complete
lattice `L` is `C_σ`-determined: whether every dcpo whose lattice of Scott-closed sets is
isomorphic to that of `L` is order-isomorphic to `L`. Chen and He answered no (*Cσ-unique dcpos:
intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint, Theorem 6.11),
with a countable frame `F` and a proper sub-dcpo `P_F` of `F` on which restriction of
Scott-closed sets is an isomorphism; `P_F` has no greatest element, so it is not
order-isomorphic to `F`.

The construction is formalized in the files `CSigma/Frame*.lean`, following Chen–He's
Section 6 with the coordinate lattice `Down(R)` of lower sets of the Rado order:

* `FrameProfile.lean`: the complete lattice `F` of finite-support profiles with a new bottom;
* `FrameRows.lean`: markers, private rows and the retained profiles, over an abstract
  coordinate system;
* `FrameRetained.lean`: the retained set is a sub-dcpo with directed lifting and density, hence
  (by `Restriction.lean`) a dcpo with the same Scott-closed-set lattice, and has no top;
* `FrameRado.lean`: the Rado coordinate system on `Down(R)`.

Departures from Chen–He: the retained set is defined inductively rather than in stages, and its
rows are keyed by pairs `(q, H)` rather than triples `(a, H, q)`; closure under directed suprema
and directed lifting are proved for directed sets directly, by a finite cofinal-class argument,
instead of through increasing cofinal sequences; density is proved in the form (SD) from the
bridge-density witnesses; countability of `Down(R)` is proved by describing lower sets row by
row instead of through the well-quasi-order property. Only the complete-lattice structure of `F`
is used; that `F` is a frame and its Scott space sober (the extra content needed for Zhao's
Problem 6) is not formalized here.

## Main result

* `disproved`: not every complete lattice is `C_σ`-determined.

The arXiv version of Chen–He (v1) and Problem 5 of Zhao's survey were read directly; Chen–He's
paper is an unrefereed preprint.

## References

* D. Zhao, *Directed complete posets determined by Scott closed set lattices and related work*,
  Questions Answers Gen. Topology 40 (2022), 91–106, Problem 5.
* Chen, He, *Cσ-unique dcpos: intrinsic characterizations and counterexamples*,
  arXiv:2609.40191 (preprint).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0810

open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.CSigma

/-- Not every complete lattice is `C_σ`-determined. -/
theorem disproved : ¬ ZhaoCompleteLatticeCSigmaDetermined :=
  not_zhaoCompleteLatticeCSigmaDetermined radoCoordSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp0810

end
end _Consolidated_008

-- Source: TbeOp2255.lean
section _Consolidated_009

/-!
# A sober countable complete lattice that is not determined by its Scott-closed sets

Problem TBE-OP-2255 (Zhao, *Directed complete posets determined by Scott closed set lattices and
related work*, Questions Answers Gen. Topology 40 (2022), Problem 6) asks whether every countable
complete lattice whose Scott space is sober is `C_σ`-determined. Chen and He answered no
(*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint,
Theorem 6.11; `C_σ`-unique there means `C_σ`-determined): the countable frame `F` of
finite-support profiles over the lattice `Down(R)` of lower sets of the Rado order, with a new
bottom, has a proper sub-dcpo with the same lattice of Scott-closed sets and no greatest
element. Its Scott space is sober because `F` is a countable
meet-continuous lattice (Xu–Ji, *Every countable meet-continuous lattice is Scott sober*,
arXiv:2609.19612, preprint, Theorem 1.1).

The failure of `C_σ`-determination is the construction formalized in the files `CSigma/Frame*.lean`
(problem TBE-OP-0810, with the departures from Chen–He listed there). Here we add sobriety of the
Scott space of `F`: `ScottSober/Isolation.lean` and `ScottSober/Sober.lean` formalize the sobriety
half of Xu–Ji's theorem, by a direct selection argument instead of through their product-topology
identity, and `CSigma/FrameMeet.lean` proves that `F` is countable and meet-continuous.

## Main result

* `disproved`: not every countable complete lattice with sober Scott space is `C_σ`-determined.

The arXiv versions (v1) of Chen–He and of Xu–Ji, both unrefereed preprints, and Problem 6 of
Zhao's article were read directly.

## References

* D. Zhao, *Directed complete posets determined by Scott closed set lattices and related work*,
  Questions Answers Gen. Topology 40 (2022), 91–106, Problem 6.
* Chen, He, *Cσ-unique dcpos: intrinsic characterizations and counterexamples*,
  arXiv:2609.40191 (preprint).
* X. Xu, W. Ji, *Every countable meet-continuous lattice is Scott sober*, arXiv:2609.19612
  (preprint).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2255

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.CSigma

/-- Not every countable complete lattice with sober Scott space is `C_σ`-determined. -/
theorem disproved : ¬ ZhaoSoberCountableCompleteLatticeCSigmaDetermined := by
  intro hZ
  obtain ⟨hD, hdet⟩ := hZ (WithBot (Profile (LowerSet Rado))) inferInstance
    isSoberSpace_withBotProfile
  obtain ⟨hQ, hiso⟩ := isDcpo_and_areScottClosedIso hD radoCoordSystem.isTwoEquable_retained
  exact not_arePosetIso_of_top (t := (⊤ : WithBot (Profile (LowerSet Rado)))) (fun _ ↦ le_top)
    radoCoordSystem.retained_no_top (hdet _ hQ hiso)

end TopologyByExample.OpenProblems.Solutions.TbeOp2255

end
end _Consolidated_009

-- Source: TbeOp0607/Section.lean
section _Consolidated_010

/-!
# The Hattori section and countable dense homogeneity

We compute the topology on the upper representatives directly from the rays generating
the compactification topology. An ambient matching which preserves a dense subspace
restricts to a matching on that subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

variable {Y : Set Cantor}

open QagtPartQ3

theorem upper_ray (A : Set ℝ) {x : ℝ} (hx : x ∈ Aᶜ) : IsOpen[hattoriTop A] (Ici x) := by
  let := hattoriTop A
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
  have h : y < y + 1 := lt_add_one y
  exact ⟨Ico x (y + 1), Ico_subset_Ici_self, isOpen_generateFrom_of_mem
    (Or.inr ⟨x, hx, y + 1, lt_of_le_of_lt hy h, rfl⟩), hy, h⟩

theorem finer (A : Set ℝ) {U : Set ℝ} (h : IsOpen U) : IsOpen[hattoriTop A] U :=
  isOpen_generateFrom_of_mem (Or.inl h)

/-- The topology induced by the right representatives is the Hattori topology. -/
theorem lift_embedding (A : Set ℝ) :
    @Topology.IsEmbedding ℝ _ (hattoriTop A) (hattoriCompTop A) (liftReal A) := by
  have inj : Function.Injective (liftReal A) := by
    intro x y he
    simpa only [liftReal, Option.some.injEq, Subtype.mk.injEq, Prod.mk.injEq, and_true] using he
  have fo (b : ℝ) := finer A (isOpen_Iio (a := b))
  have go (b : ℝ) := finer A (isOpen_Ioi (a := b))
  have eu (U : Set ℝ) (hU : IsOpen U) (x : ℝ) (hx : x ∈ U) :=
    mem_nhds_iff_exists_Ioo_subset.mp (hU.mem_nhds hx)
  let := hattoriTop A
  let := hattoriCompTop A
  refine ⟨⟨le_antisymm ?_ ?_⟩, inj⟩
  · rw [induced_generateFrom_eq]
    apply le_generateFrom
    rintro _ ⟨_, (⟨y, rfl⟩ | ⟨y, rfl⟩), rfl⟩
    · rcases y with _ | (_ | ⟨⟨y, b⟩, _⟩)
      · simp only [preimage, hattoriCompLt, liftReal, mem_ofPred_eq, ofPred_false, isOpen_empty]
      · simp only [preimage, hattoriCompLt, liftReal, mem_ofPred_eq, ofPred_true, isOpen_univ]
      · convert fo y using 1
        ext
        simp only [hattoriCompLt, preimage_ofPred_eq, liftReal, Bool.true_eq_false, false_and,
            and_false, or_false, mem_ofPred_eq, mem_Iio]
    · rcases y with _ | (_ | ⟨⟨y, b⟩, hy⟩)
      · simp only [preimage, hattoriCompLt, liftReal, mem_ofPred_eq, ofPred_true, isOpen_univ]
      · simp only [preimage, hattoriCompLt, liftReal, mem_ofPred_eq, ofPred_false, isOpen_empty]
      · cases b
        · have hn : y ∈ Aᶜ := fun h ↦ Bool.false_ne_true (hy h)
          convert upper_ray A hn using 1
          ext
          simp only [hattoriCompLt, preimage_ofPred_eq, liftReal, and_self, and_true,
              mem_ofPred_eq, mem_Ici, le_iff_lt_or_eq]
        · convert go y using 1
          ext
          simp only [hattoriCompLt, preimage_ofPred_eq, liftReal, Bool.true_eq_false, and_true,
              and_false, or_false, mem_ofPred_eq, mem_Ioi]
  · let T := induced (liftReal A) (hattoriCompTop A)
    have below (b : ℝ) : IsOpen[T] (Iio b) := by
      refine isOpen_induced_iff.mpr ⟨_, open_below A (liftReal A b), ?_⟩
      ext
      simp only [hattoriCompLt, liftReal, preimage_ofPred_eq, Bool.true_eq_false, and_true,
          and_false, or_false, mem_ofPred_eq, mem_Iio]
    have above (a : ℝ) : IsOpen[T] (Ioi a) := by
      refine isOpen_induced_iff.mpr ⟨_, open_above A (liftReal A a), ?_⟩
      ext
      simp only [hattoriCompLt, liftReal, preimage_ofPred_eq, Bool.true_eq_false, and_true,
          and_false, or_false, mem_ofPred_eq, mem_Ioi]
    apply le_generateFrom
    rintro U (hU | ⟨a, ha, b, -, rfl⟩)
    · refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
      obtain ⟨a, b, h, h'⟩ := eu _ hU _ hx
      exact ⟨_, h', (above a).inter (below b), h⟩
    · have ha' : IsOpen[T] (Ici a) := by
        let l : HattoriCompCarrier A :=
          some (some ⟨(a, false), fun h ↦ (ha h).elim⟩)
        refine isOpen_induced_iff.mpr ⟨_, open_above A l, ?_⟩
        ext
        simp only [hattoriCompLt, preimage_ofPred_eq, liftReal, and_self, and_true, mem_ofPred_eq,
            mem_Ici, le_iff_lt_or_eq, l]
      exact ha'.inter (below b)

private theorem section_iff (hY : NoEventuallyConst Y)
    {p : Space Y} {z : HattoriCompCarrier (ordinary Y)} (hp : Represents p z) :
    p ∈ sectionSet Y ↔ z ∈ range (liftReal (ordinary Y)) := by
  constructor
  · rintro ⟨hr, hn⟩
    have hz := hp.2.mp hr
    rcases z with _ | (_ | ⟨⟨x, b⟩, hx⟩)
    · exact (hn ((proj_zero_iff hY).mp hp.1)).elim
    · exact False.elim hz
    · change b = true at hz
      subst b
      exact ⟨x, rfl⟩
  · rintro ⟨x, rfl⟩
    refine ⟨hp.2.mpr rfl, fun h ↦ ?_⟩
    exact (scale_mem x).1.ne (((proj_zero_iff hY).mpr h).symm.trans hp.1)

/-- The embedding with its range and projection specified. -/
theorem section_embedding (hY : NoEventuallyConst Y) :
    ∃ i : ℝ → Space Y,
      @Topology.IsEmbedding _ _ (hattoriTop (ordinary Y)) _ i ∧
        range i = sectionSet Y ∧ ∀ x, proj (i x) = scale x := by
  let := hattoriCompTop (ordinary Y)
  obtain ⟨e, he⟩ := compact_equiv hY
  let := hattoriTop (ordinary Y)
  refine ⟨e.symm ∘ liftReal (ordinary Y), e.symm.isEmbedding.comp (lift_embedding _), ?_, ?_⟩
  · rw [range_comp, e.image_symm]
    ext p
    exact (section_iff hY (he p)).symm
  · intro x
    have h := (he (e.symm (liftReal (ordinary Y) x))).1
    rw [Homeomorph.apply_symm_apply] at h
    exact h

theorem right_model (hY : NoEventuallyConst Y) {x : Cantor} (hx : x ∈ Y) :
    mk x true ∈ sectionSet Y := by
  refine ⟨⟨side_true _, no_tail hY hx true⟩, fun h ↦ ?_⟩
  have he : x = fun _ ↦ false := congrArg base (show mk x true = first Y from h)
  exact no_tail hY hx false (he ▸ TailEq.refl _)

/-- A countable dense subset in the section, also dense in the ambient space. -/
theorem dense_section (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hne : Y.Nonempty) :
    ∃ T : Set (Space Y), T.Countable ∧ Dense T ∧ T ⊆ sectionSet Y := by
  obtain ⟨x, hx⟩ := hne
  refine ⟨_, (countable_tailClass x).image _, dense_image_mk hY (tailClass_meets_cone x) true,
    ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact right_model hY (hs (TailEq.symm hy) hx)

private theorem cdh_of_ambient {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    {i : X → Z} (hi : Topology.IsEmbedding i)
    (hsep : ∃ T : Set Z, T.Countable ∧ Dense T ∧ T ⊆ range i)
    (h : ∀ D E : Set Z, Dense D → D.Countable → D ⊆ range i →
      Dense E → E.Countable → E ⊆ range i →
      ∃ f : Z ≃ₜ Z, f '' D = E ∧ ∀ z, f z ∈ range i ↔ z ∈ range i) :
    IsCountablyDenseHomogeneous X := by
  obtain ⟨T, hc, hd, ht⟩ := hsep
  have hdr : DenseRange i := hd.mono ht
  constructor
  · refine ⟨i ⁻¹' T, hc.preimage hi.injective, hi.toIsInducing.dense_iff.mpr ?_⟩
    rw [image_preimage_eq_of_subset ht]
    exact fun x ↦ hd _
  intro D E hD hdD hE hdE
  obtain ⟨f, hf, hh⟩ := h (i '' D) (i '' E) (hdr.dense_image hi.continuous hdD)
    (hD.image _) (image_subset_range _ _) (hdr.dense_image hi.continuous hdE)
    (hE.image _) (image_subset_range _ _)
  let e := hi.toHomeomorph
  let g : range i ≃ₜ range i := f.subtype fun z ↦ (hh z).symm
  let r := (e.trans g).trans e.symm
  have hr (x : X) : i (r x) = f (i x) := congrArg Subtype.val (e.apply_symm_apply (g (e x)))
  refine ⟨r, image_injective.mpr hi.injective ?_⟩
  rw [image_image, ← hf, image_image]
  simp_rw [hr]

theorem line_cdh (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hL : LambdaPrime Y)
    (hne : Y.Nonempty) : @IsCountablyDenseHomogeneous ℝ (hattoriTop (ordinary Y)) := by
  obtain ⟨i, hi, hr, -⟩ := section_embedding hY
  let := hattoriTop (ordinary Y)
  apply cdh_of_ambient hi
  · rw [hr]
    exact dense_section hs hY hne
  · rw [hr]
    exact fun _ _ hd hdc hds he hec hes ↦ match_section hs hY hL hd hdc hds he hec hes

theorem compact_cdh (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    @IsCountablyDenseHomogeneous _ (hattoriCompTop (ordinary Y)) := by
  let := hattoriCompTop (ordinary Y)
  obtain ⟨e, -⟩ := compact_equiv hY
  apply cdh_of_ambient e.symm.isEmbedding
  · have := TbeOp0149.separableSpace hY
    obtain ⟨T, hc, hd⟩ := exists_countable_dense (Space Y)
    exact ⟨T, hc, hd, e.symm.surjective.range_eq.symm ▸ subset_univ _⟩
  · intro D E hd hdc _ he hec _
    obtain ⟨f, hf⟩ := match_dense hs hY hL hd hdc he hec
    exact ⟨f, hf, by simp only [e.symm.surjective.range_eq, mem_univ, implies_true]⟩

theorem not_cantor (hY : NoEventuallyConst Y) (hu : ¬Y.Countable) :
    ¬IsHomeoWith (hattoriCompTop (ordinary Y)) (inferInstance : TopologicalSpace Cantor) := by
  let := hattoriCompTop (ordinary Y)
  obtain ⟨e, -⟩ := compact_equiv hY
  rintro ⟨f, hf, hf'⟩
  let g : HattoriCompCarrier (ordinary Y) ≃ₜ Cantor := ⟨f, hf, hf'⟩
  exact not_metrizableSpace hu (e.trans g).isEmbedding.metrizableSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp0607

end
end _Consolidated_010

-- Source: TbeOp0221.lean
section _Consolidated_011

/-!
# The product of two sober dcpos need not be sober

Problem TBE-OP-0221 (Zhao, *Directed complete posets determined by Scott closed set lattices and
related work*, Questions Answers Gen. Topology 40 (2022), Problem 10) asks whether the product
of two dcpos whose Scott spaces are sober has a sober Scott space (for the Scott topology of the
product order, not the product topology). Miao, Xi, Jia, Li and Zhao answered no, with an
explicit pair of sober dcpos. This file formalizes a version of their construction.

* `B` (`TbeOp0221/Basic.lean`) is a poset of tops with, below each top, copies of a forest of
  numbers and words; a number or word of a copy also lies below further tops, at the same
  level or the next. Its directed sets are described in `TbeOp0221/Directed.lean`, and
  approximation of tops by sets of tops in `TbeOp0221/Approx.lean`.
* For a family `σ` of injective sequences of tops, `Ext σ` (`TbeOp0221/Ext.lean`) adds to `B` a
  chain below each sequence and a global top. It is a dcpo, and its Scott space is sober as soon
  as no irreducible, approximation-closed set of tops meets no chain infinitely often
  (`TbeOp0221/ExtSober.lean`, `TbeOp0221/Reduction.lean`).
* `P₁` uses one top per level, `P₂` one top per block at a fixed level; both are sober
  (`TbeOp0221/Comb.lean`).
* In `P₁ × P₂` the lower set of the diagonal tops is Scott-closed and irreducible (through the
  irreducibility of `B`, `TbeOp0221/BIrred.lean`) without a greatest element
  (`TbeOp0221/Product.lean`).

The construction follows the paper in its poset `B` and its two chain extensions, with all pairs
of indices allowed for the copies. The sobriety proofs are organized differently, around
approximation-closed sets of tops.

## Main result

* `disproved`: the product of two sober dcpos need not be sober.

The arXiv version of the paper of Miao, Xi, Jia, Li and Zhao (arXiv:2408.08587v4) and Zhao's
problem article were read directly in writing these files; the journal version of the paper was
not consulted.

## References

* D. Zhao, *Directed complete posets determined by Scott closed set lattices and related work*,
  Questions Answers Gen. Topology 40 (2022), 91–106, Problem 10.
* H. Miao, X. Xi, X. Jia, Q. Li, D. Zhao, *Products of two sober dcpo's need not be sober*,
  arXiv:2408.08587.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open TopologyByExample.OpenProblems.QagtPartQ3

/-- The product of two dcpos with sober Scott spaces need not have a sober Scott space. -/
theorem disproved : ¬ ZhaoProductOfSoberDcposIsSober := fun h ↦
  not_sober_prod (h P₁ P₂ (Ext.isDcpo σ₁_injective) (Ext.isDcpo σ₂_injective) P₁_sober P₂_sober)

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_011

-- Source: TbeOp0607/Local.lean
section _Consolidated_012

/-!
# Uncountably many one-sided points in each open set

Prefix replacement gives a copy of the splitting set in every cone. At a one-sided
point a basis must provide a set with that minimum. This rules out any nonempty open
subspace with a countable base.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

variable {Y : Set Cantor}

open QagtPartQ3 PiNat
open scoped Cardinal

private theorem split_not_ordinary {y : Cantor} (hy : y ∈ Y)
    {x : ℝ} (he : value y = scale x) : x ∉ ordinary Y := by
  intro h
  have hr := h (mk y false) he
  exact Bool.false_ne_true ((side_mk false hy).symm.trans hr.1)

/-- Every nonempty open set meets uncountably many splits. -/
theorem many_splits (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hu : ¬Y.Countable)
    {U : Set ℝ} (ho : IsOpen[hattoriTop (ordinary Y)] U) (hn : U.Nonempty) :
    ¬(U ∩ (ordinary Y)ᶜ).Countable := by
  let := hattoriTop (ordinary Y)
  obtain ⟨i, hi, hr, hp⟩ := section_embedding hY
  obtain ⟨V, hv, rfl⟩ := hi.toIsInducing.isOpen_iff.mp ho
  obtain ⟨x, hx⟩ := hn
  obtain ⟨q, j, hq⟩ := exists_coneSet_subset hY (hv.mem_nhds (show i x ∈ V from hx))
  let r := repl 0 (flip (base q) j) (j + 1)
  have hrinj : Function.Injective r := by
    have h := repl_injOn (s := base q) (m := 0) (flip (base q) j) (j + 1)
    rwa [cylinder_zero, injOn_univ] at h
  intro hc
  refine hu (((hc.image (base ∘ i)).preimage hrinj).mono fun y hy ↦ ?_)
  have hy' : r y ∈ Y := (repl_mem_iff hs _ _ _ _).mpr hy
  have hc' : r y ∈ cone (base q) j := by
    rw [cone_eq_cylinder]
    exact repl_mem_cylinder _ _ _ _
  obtain ⟨z, hz⟩ : mk (Y := Y) (r y) true ∈ range i := hr.symm ▸ right_model hY hy'
  have he : value (r y) = scale z := (congrArg proj hz).symm.trans (hp z)
  exact ⟨z, ⟨show i z ∈ V from hz.symm ▸ hq (mem_coneSet_mk hc' true),
    split_not_ordinary hy' he⟩, congrArg base hz⟩

theorem dense_splits (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hu : ¬Y.Countable) :
    Dense (ordinary Y)ᶜ := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  by_contra h
  exact many_splits hs hY hu (finer _ ho) hn
    ((not_nonempty_iff_eq_empty.mp h).symm ▸ countable_empty)

theorem size_splits (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hu : ¬Y.Countable) :
    ℵ₀ < #((ordinary Y)ᶜ : Set ℝ) := by
  let := hattoriTop (ordinary Y)
  have hn := many_splits hs hY hu isOpen_univ univ_nonempty
  rw [univ_inter] at hn
  exact lt_of_not_ge fun h ↦ hn (countable_coe_iff.mp (Cardinal.mk_le_aleph0_iff.mp h))

/-- No candidate containing a nonempty second-countable open summand can be the line. -/
theorem excludes_summand (hs : TailSaturated Y) (hY : NoEventuallyConst Y) (hu : ¬Y.Countable)
    {X Z : Type} [TopologicalSpace X] [SecondCountableTopology X] [Nonempty X]
    [tZ : TopologicalSpace Z] {g : X → Z} (hgc : Continuous g) (hgo : IsOpenMap g) :
    ¬IsHomeoWith (hattoriTop (ordinary Y)) tZ := by
  let := hattoriTop (ordinary Y)
  rintro ⟨e, he, he'⟩
  let h : ℝ ≃ₜ Z := ⟨e, he, he'⟩
  let f := h.symm ∘ g
  have hf : Continuous f := h.symm.continuous.comp hgc
  have ho : IsOpen (range f) := (h.symm.isOpenMap.comp hgo).isOpen_range
  apply many_splits hs hY hu ho (range_nonempty f)
  refine ((countable_countableBasis X).image (fun V ↦ sInf (f '' V))).mono ?_
  rintro _ ⟨⟨x, rfl⟩, hx⟩
  obtain ⟨V, hv, hxv, hsub⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
    (show x ∈ f ⁻¹' Ici (f x) from le_rfl) ((upper_ray _ hx).preimage hf)
  refine ⟨V, hv, IsLeast.csInf_eq ⟨⟨x, hxv, rfl⟩, ?_⟩⟩
  rintro _ ⟨z, hz, rfl⟩
  exact hsub hz

end TopologyByExample.OpenProblems.Solutions.TbeOp0607

end
end _Consolidated_012

-- Source: TbeOp0607/Size.lean
section _Consolidated_013

/-!
# A Cantor set of ordinary points

Apply the λ′ covering property with the countable dense set of eventually constant
sequences. The uncovered bases which are neither split nor eventually constant form
a dense Gδ subset of Cantor space. A Cantor set in it lifts continuously to the section.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

variable {Y : Set Cantor}

open QagtPartQ3 PiNat
open scoped Cardinal

private theorem dense_tail (hY : NoEventuallyConst Y) (x : Cantor) :
    Dense {y | TailEq y x} := by
  have hd := dense_image_mk hY (tailClass_meets_cone x) true
  have he : Function.Surjective (base (Y := Y)) := fun y ↦ ⟨mk y true, rfl⟩
  refine (he.denseRange.dense_image continuous_base hd).mono ?_
  rintro _ ⟨_, ⟨z, hz, rfl⟩, rfl⟩
  exact hz

private theorem dense_avoid_one (hY : NoEventuallyConst Y) (x : Cantor) :
    Dense ({x}ᶜ : Set Cantor) := by
  have hd : Dense evZero := dense_tail hY (fun _ ↦ false)
  have hd' : Dense evOne := dense_tail hY (fun _ ↦ true)
  by_cases h : x ∈ evZero
  · exact hd'.mono fun y hy he ↦ not_both h (he ▸ hy)
  · exact hd.mono fun y hy he ↦ h (he ▸ hy)

private theorem cantor_avoiding (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    ∃ f : Cantor → Cantor, Continuous f ∧ Function.Injective f ∧
      ∀ x, f x ∉ Y ∧ f x ∉ evZero ∧ f x ∉ evOne := by
  let D := evZero ∪ evOne
  have hD : D.Countable := (countable_tailClass _).union (countable_tailClass _)
  have hne : D.Nonempty := ⟨fun _ ↦ false, Or.inl (TailEq.refl (fun _ ↦ false))⟩
  obtain ⟨a, ha⟩ := hD.exists_eq_range hne
  obtain ⟨K, hK, hdis, hc⟩ := hL D hD
  let U := fun n ↦ (K n)ᶜ ∩ {a n}ᶜ
  have ho (n) : IsOpen (U n) := (hK n).isOpen_compl.inter isOpen_compl_singleton
  have hd (n) : Dense (U n) := by
    have hd' : Dense (K n)ᶜ :=
      (dense_tail hY (fun _ ↦ false)).mono fun _ hx hk ↦ disjoint_left.mp (hdis n) hk (Or.inl hx)
    exact hd'.inter_of_isOpen_left (dense_avoid_one hY _) (hK n).isOpen_compl
  let Z := ⋂ n, U n
  have hz : ¬Z.Countable := by
    intro h
    obtain ⟨b, hb⟩ := h.exists_eq_range (dense_iInter_of_isOpen ho hd).nonempty
    have hopen (n) : IsOpen (U n ∩ {b n}ᶜ) := (ho n).inter isOpen_compl_singleton
    have hdense (n) : Dense (U n ∩ {b n}ᶜ) :=
      (hd n).inter_of_isOpen_left (dense_avoid_one hY _) (ho n)
    obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen hopen hdense).nonempty
    have hxZ : x ∈ Z := mem_iInter.mpr fun i ↦ (mem_iInter.mp hx i).1
    obtain ⟨n, rfl⟩ : x ∈ range b := hb ▸ hxZ
    exact (mem_iInter.mp hx n).2 rfl
  have : PolishSpace Cantor := {}
  have : PolishSpace Z := (IsGδ.iInter_of_isOpen ho).polishSpace
  have hn : ¬(univ : Set Z).Countable :=
    fun h ↦ hz (countable_coe_iff.mp (countable_univ_iff.mp h))
  obtain ⟨f, -, hfc, hfi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hn
  refine ⟨fun x ↦ (f x).val, continuous_subtypeVal.comp hfc,
    Subtype.val_injective.comp hfi, fun x ↦ ?_⟩
  have hnot : (f x).val ∉ D := by
    rw [ha]
    rintro ⟨n, h⟩
    exact (mem_iInter.mp (f x).property n).2 h.symm
  refine ⟨fun h ↦ ?_, fun h ↦ hnot (Or.inl h), fun h ↦ hnot (Or.inr h)⟩
  obtain ⟨n, hn⟩ := hc _ h hnot
  exact (mem_iInter.mp (f x).property n).1 hn

private theorem single_fibre {x : Cantor} (hx : x ∉ Y) (hx₀ : x ∉ evZero) (hx₁ : x ∉ evOne)
    {q : Space Y} (h : proj q = value x) : q = mk x true := by
  rcases lexLt_trichotomy (base q) x with he | h' | h'
  · refine ext_of he ?_
    exact fun hy ↦ (hx (he ▸ hy)).elim
  · exact (hx₀ (tails_of_equal h' h).2).elim
  · exact (hx₁ (tails_of_equal h' h.symm).1).elim

/-- A continuous injection into the Hattori line with image in the ordinary part. -/
theorem cantor_ordinary (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    ∃ f : Cantor → ℝ, @Continuous _ _ _ (hattoriTop (ordinary Y)) f ∧
      Function.Injective f ∧ range f ⊆ ordinary Y := by
  obtain ⟨g, hgc, hgi, hg⟩ := cantor_avoiding hY hL
  let j (x : Cantor) : Space Y := mk (g x) true
  have hc : Continuous j := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    refine (nhds_basis_N (j x)).tendsto_right_iff.mpr fun n _ ↦ ?_
    have ho := (isOpen_cylinder (E := fun _ ↦ Bool) (g x) n).preimage hgc
    filter_upwards [ho.mem_nhds (show x ∈ g ⁻¹' _ from self_mem_cylinder (g x) n)] with y hy
    exact ⟨hy, fun h ↦ ((hg x).1 h).elim⟩
  have hj (x) : j x ∈ sectionSet Y := by
    refine ⟨⟨side_true _, (hg x).2.2⟩, fun h ↦ ?_⟩
    have he : g x = fun _ ↦ false := congrArg base (show j x = first Y from h)
    exact (hg x).2.1 (he ▸ TailEq.refl (fun _ ↦ false))
  obtain ⟨i, hi, hr, hp⟩ := section_embedding hY
  choose f hf using (show ∀ x, ∃ r, i r = j x from fun x ↦
    (show j x ∈ range i from hr.symm ▸ hj x))
  let := hattoriTop (ordinary Y)
  refine ⟨f, hi.continuous_iff.mpr ((show i ∘ f = j from funext hf).symm ▸ hc), ?_, ?_⟩
  · intro x y he
    apply hgi
    exact congrArg base ((hf x).symm.trans ((congrArg i he).trans (hf y)))
  · rintro _ ⟨x, rfl⟩ q hq
    have hv : proj q = value (g x) := hq.trans ((hp (f x)).symm.trans (congrArg proj (hf x)))
    rw [single_fibre (hg x).1 (hg x).2.1 (hg x).2.2 hv]
    exact (hj x).1

theorem size_ordinary (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    #(ordinary Y) = Cardinal.continuum.{0} := by
  obtain ⟨f, -, hi, hf⟩ := cantor_ordinary hY hL
  refine le_antisymm ((Cardinal.mk_set_le _).trans_eq Cardinal.mk_real) ?_
  have h := Cardinal.mk_le_mk_of_subset hf
  rwa [Cardinal.mk_range_eq _ hi, Cardinal.mk_arrow, Cardinal.mk_bool,
    Cardinal.lift_id, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.two_power_aleph0] at h

theorem not_sorgenfrey (hY : NoEventuallyConst Y) (hL : LambdaPrime Y) :
    ¬IsHomeoWith (hattoriTop (ordinary Y)) (inferInstance : TopologicalSpace SorgenfreyLine) := by
  obtain ⟨f, hc, hi, -⟩ := cantor_ordinary hY hL
  let := hattoriTop (ordinary Y)
  rintro ⟨e, he, -⟩
  have h := SorgenfreyLine.countable_of_isCompact (isCompact_range (he.comp hc))
  have hu := h.preimage (e.injective.comp hi)
  obtain ⟨x, hx⟩ := exists_not_mem_of_countable hu
  exact hx ⟨x, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0607

end
end _Consolidated_013

-- Source: TbeOp0607.lean
section _Consolidated_014

/-!
# Countable dense homogeneity of Hattori spaces and their compactifications

We answer Question 2.13 of Chatyrko and Karassev, *Countable dense homogeneity and
Hattori spaces*, Questions and Answers in General Topology **39** (2021), 73–87.
There is a CDH Hattori line outside the seven proposed types. Thus the answer to the
printed existence question is yes and the universal classification is false. The same
example refutes Conjecture 2.22 and answers Question 3.5 negatively.

The compactification is the split Cantor space of Hernández-Gutiérrez, Hrušák and
van Mill, *Countable dense homogeneity and λ-sets*, Fund. Math. **226** (2014), 157–172,
Theorems 5.5 and 5.7. We use the formalization by Lucas Wiman in `TbeOp0149`. Binary
expansions identify it with the compactification of a Hattori line. A refinement of the
matching argument preserves the right-hand section and yields CDH of the line itself.
Every nonempty open set has uncountably many points admitting a left-closed upper ray
as a neighborhood. The ordinary part contains a Cantor set.

Finally the negative answer to Question 4.13 for the Sorgenfrey square, proved by
Evgenii Pavlov in `TbeOp0412`, also refutes the general statement for small or Bernstein
sets. The empty set meets the small-set hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.TbeOp0149

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0607

open QagtPartQ3

/-- The seven spaces do not exhaust the CDH Hattori lines (TBE-OP-0607). -/
theorem disproved : ¬ChatyrkoKarassevOnlySevenCdhHattoriSpaces := by
  intro h
  obtain ⟨Y, hs, hY, hL, hu⟩ := exists_good_set
  have hc := line_cdh hs hY hL (ne_empty_iff_nonempty.mp fun he ↦ hu (he ▸ countable_empty))
  rcases h (ordinary Y) hc with hr | hb | hS | hrs | hrb | hsb | hrsb
  · exact excludes_summand hs hY hu continuous_id IsOpenMap.id hr
  · exact excludes_summand hs hY hu continuous_id IsOpenMap.id hb
  · exact not_sorgenfrey hY hL hS
  · exact excludes_summand hs hY hu continuous_inl isOpenMap_inl hrs
  · exact excludes_summand hs hY hu continuous_inl isOpenMap_inl hrb
  · exact excludes_summand hs hY hu continuous_inr isOpenMap_inr hsb
  · exact excludes_summand hs hY hu continuous_inl isOpenMap_inl hrsb

/-- An uncountable dense complement does not force the proposed sum (TBE-OP-1364). -/
theorem disproved1364 : ¬ChatyrkoKarassevDenseComplementCdhHattoriIsSum := by
  intro h
  obtain ⟨Y, hs, hY, hL, hu⟩ := exists_good_set
  have hc := line_cdh hs hY hL (ne_empty_iff_nonempty.mp fun he ↦ hu (he ▸ countable_empty))
  exact excludes_summand hs hY hu continuous_inr isOpenMap_inr
    (h (ordinary Y) (size_ordinary hY hL) (size_splits hs hY hu) (dense_splits hs hY hu) hc)

/-- The compactification can be CDH and nonmetrizable (TBE-OP-1792). -/
theorem disproved1792 : ¬ChatyrkoKarassevOnlyCantorCdhHattoriCompactification := by
  intro h
  obtain ⟨Y, hs, hY, hL, hu⟩ := exists_good_set
  exact not_cantor hY hu (h (ordinary Y) (compact_cdh hs hY hL))

private theorem empty_line :
    IsHomeoWith (hattoriTop ∅) (inferInstance : TopologicalSpace SorgenfreyLine) := by
  refine ⟨SorgenfreyLine.toReal.symm.toEquiv, ?_, ?_⟩
  · let := hattoriTop ∅
    apply continuous_generateFrom_iff.mpr
    rintro _ ⟨a, b, rfl⟩
    change IsOpen (Ico (SorgenfreyLine.toReal a) (SorgenfreyLine.toReal b))
    by_cases h : SorgenfreyLine.toReal a < SorgenfreyLine.toReal b
    · exact isOpen_generateFrom_of_mem (Or.inr ⟨_, by simp only [compl_empty, mem_univ], _, h, rfl⟩)
    · rw [Ico_eq_empty_of_le (le_of_not_gt h)]
      exact isOpen_empty
  · apply continuous_generateFrom_iff.mpr
    rintro s (hs | ⟨a, -, b, -, rfl⟩)
    · exact IsOpen.preimage SorgenfreyLine.continuous_toReal hs
    · exact SorgenfreyLine.isOpen_Ico (SorgenfreyLine.toReal.symm a)
        (SorgenfreyLine.toReal.symm b)

/-- The empty ordinary set gives the Sorgenfrey case of Question 4.13 (TBE-OP-3803). -/
theorem disproved3803 : ¬ChatyrkoKarassevSmallOrBernsteinHattoriPowersCdh := by
  intro h
  apply TbeOp0412.disproved
  intro ι h₂ hc hω
  refine h ∅ ι SorgenfreyLine empty_line (Or.inl ?_) h₂ hc hω
  exact lt_trans (by simpa using Cardinal.aleph0_pos) Cardinal.aleph0_lt_continuum

end TopologyByExample.OpenProblems.Solutions.TbeOp0607

end
end _Consolidated_014
