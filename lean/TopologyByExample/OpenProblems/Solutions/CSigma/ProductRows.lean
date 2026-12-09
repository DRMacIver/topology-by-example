/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CSigma.Factors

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
  refine ⟨Nat.pair k (F.sup id + 1), fun hmem ↦ ?_, by simp [θ, Nat.unpair_pair]⟩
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
    exact hi (by simp [zProf, hik])⟩

theorem zK_self (k n : ℕ) : (zK k n).val k = n := by simp [zK, zProf]

theorem zK_ne {k n i : ℕ} (h : i ≠ k) : (zK k n).val i = ⊤ := by simp [zK, zProf, h]

/-- The profile `a` with its value at `i` replaced by `n`. -/
noncomputable def upd (a : KDcpo) (i n : ℕ) : KDcpo :=
  ⟨Function.update a.val i n, (a.supp_finite.insert i).subset fun j hj ↦ by
    by_cases hji : j = i
    · exact Or.inl hji
    · refine Or.inr ?_
      exact (by simpa [Function.update, hji] using hj : a.val j ≠ ⊤)⟩

theorem upd_self (a : KDcpo) (i n : ℕ) : (upd a i n).val i = n := by simp [upd]

theorem upd_ne {a : KDcpo} {i j : ℕ} (n : ℕ) (h : j ≠ i) : (upd a i n).val j = a.val j := by
  simp [upd, h]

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
    have hu : uProf τ.a τ.H n i = ⊤ := by simp [uProf, show i ∉ τ.H from hH]
    have hz : zProf (priv τ) n i = ⊤ := by simp [zProf, show i ≠ priv τ from hk]
    simp [hb', hu, hz]⟩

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
  simp [rowK, uProf, zProf, b_priv, priv_notMem_H]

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
      simp [rowH]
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
  simp [KDcpo.supp, hn]

theorem RowAt.mem_supp {x : X} {k : ℕ} (h : RowAt x k) : k ∈ x.1.supp := by
  obtain ⟨τ, n, rfl, -, -, rfl⟩ := h
  change (rowK τ n).val (priv τ) ≠ ⊤
  rw [rowK_priv]
  exact ENat.natCast_ne_top n

end Product

end TopologyByExample.OpenProblems.Solutions.CSigma
