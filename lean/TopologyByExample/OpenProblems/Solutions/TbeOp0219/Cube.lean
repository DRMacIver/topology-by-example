/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0219.Basic
public import TopologyByExample.Spaces.SorgenfreyLine
public import Mathlib.Topology.Algebra.Monoid

/-!
# Cubes, crowns, edges and bottoms in the countable power of the Sorgenfrey line

Working material for Patrakeev's proof that `ℕ → ℝₗ` is a D-space. We work directly in
`ℕ → ℝₗ` (rather than in the power of `[0, 1)` as the paper does). For a finite set `A` of
coordinates we use the coordinatewise relations on `A`:

* `Le A x y`: `x i ≤ y i` for `i ∈ A`; `Lt A x y`: `x i < y i` for `i ∈ A`;
* `Rel A B x y` (the paper's `x ⊑_B y`): equality on `A ∩ B`, strict inequality on `A \ B`.

A *cube* is given by `A`, an exponent `m` and a corner `f`; its points are those `p` with
`f i ≤ p i < f i + 2⁻ᵐ` for `i ∈ A`. Every set below is a set of points of `ℕ → ℝₗ` that depends
only on the coordinates in `A`, which replaces the paper's passage between `Z` and its preimage.
For `T` contained in the cube, `crown T` is the set of points of the cube strictly above (on `A`)
some point of `T`, `edge T` is the closure of the crown minus the crown, and `bottom T` is the set
of `Le A`-minimal points of the edge.

The *boxes* `box q M` (`q i ≤ y i < q i + 2⁻ᴹ` for `i < M`) form a neighbourhood basis
(`exists_box_subset`); the condition `box q m ⊆ N q` replaces "`rank(q, N) ≤ m`".

Accumulation arguments by subsequences are replaced by *pieces*: near `r`, every point lies in
one of the finitely many sets `{y | Rel A B r y}`, `B ⊆ A` (`exists_good_piece`, `pair_lemma`).

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Notations 3.3, 4.1–4.6,
  Remarks 4.3, 4.5, 4.7, 5.2, 5.3. Read directly. The pieces lemmas are our reformulation of the
  paper's subsequence extractions (Remark 5.3).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine
open TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

/-- The countable power of the Sorgenfrey line. -/
abbrev SPow : Type := ℕ → ℝₗ

/-- The side `2⁻ᵐ` of the cubes and boxes of rank `m`. -/
def side (m : ℕ) : ℝₗ := (2 : ℝₗ)⁻¹ ^ m

theorem side_pos (m : ℕ) : 0 < side m := pow_pos (inv_pos.2 two_pos) m

theorem side_anti {m m' : ℕ} (h : m ≤ m') : side m' ≤ side m :=
  pow_le_pow_of_le_one (inv_nonneg.2 zero_le_two) (inv_le_one_of_one_le₀ one_le_two) h

theorem exists_side_lt {c : ℝₗ} (hc : 0 < c) : ∃ n, side n < c :=
  exists_pow_lt_of_lt_one hc (inv_lt_one_of_one_lt₀ one_lt_two)

theorem isOpen_setOf_forall_finset (A : Finset ℕ) {p : ℕ → ℝₗ → Prop}
    (h : ∀ i, IsOpen {a | p i a}) : IsOpen {y : SPow | ∀ i ∈ A, p i (y i)} := by
  have : {y : SPow | ∀ i ∈ A, p i (y i)} = ⋂ i ∈ A, (fun y : SPow => y i) ⁻¹' {a | p i a} := by
    ext y; simp
  rw [this]
  exact isOpen_biInter_finset fun i _ => (h i).preimage (continuous_apply i)

/-! ### Boxes -/

/-- The box of rank `M` at `q`: `q i ≤ y i < q i + 2⁻ᴹ` for `i < M`. -/
def box (q : SPow) (M : ℕ) : Set SPow := {y | ∀ i < M, q i ≤ y i ∧ y i < q i + side M}

theorem mem_box_self (q : SPow) (M : ℕ) : q ∈ box q M :=
  fun _ _ => ⟨le_rfl, lt_add_of_pos_right _ (side_pos M)⟩

theorem isOpen_box (q : SPow) (M : ℕ) : IsOpen (box q M) := by
  have : box q M = {y : SPow | ∀ i ∈ Finset.range M, y i ∈ Ico (q i) (q i + side M)} := by
    ext y; simp [box]
  rw [this]
  exact isOpen_setOf_forall_finset _ fun i => isOpen_Ico _ _

theorem box_mem_nhds (q : SPow) (M : ℕ) : box q M ∈ 𝓝 q :=
  (isOpen_box q M).mem_nhds (mem_box_self q M)

theorem box_anti (q : SPow) {M M' : ℕ} (h : M ≤ M') : box q M' ⊆ box q M := by
  intro y hy i hi
  obtain ⟨h1, h2⟩ := hy i (lt_of_lt_of_le hi h)
  have := side_anti (m := M) h
  exact ⟨h1, by linarith⟩

/-- Boxes form a neighbourhood basis. -/
theorem exists_box_subset {q : SPow} {s : Set SPow} (hs : s ∈ 𝓝 q) : ∃ M, box q M ⊆ s := by
  rw [nhds_pi, Filter.mem_pi'] at hs
  obtain ⟨I, t, ht, hIt⟩ := hs
  have hb : ∀ i, ∃ b, q i < b ∧ Ico (q i) b ⊆ t i := fun i =>
    (nhds_basis_Ico (q i)).mem_iff.1 (ht i)
  choose b hb hbt using hb
  have hn : ∀ i, ∃ n, side n < b i - q i := fun i => exists_side_lt (sub_pos.2 (hb i))
  choose n hn using hn
  refine ⟨I.sup fun i => max (n i) (i + 1), fun y hy => hIt fun i hi => ?_⟩
  have hle : max (n i) (i + 1) ≤ I.sup fun i => max (n i) (i + 1) :=
    Finset.le_sup (f := fun i => max (n i) (i + 1)) hi
  obtain ⟨h1, h2⟩ := hy i (lt_of_lt_of_le (Nat.lt_succ_self i) ((le_max_right _ _).trans hle))
  apply hbt i
  refine ⟨h1, lt_of_lt_of_le h2 ?_⟩
  have := side_anti ((le_max_left (n i) (i + 1)).trans hle)
  linarith [hn i]

/-! ### Coordinatewise relations on a finite set of coordinates -/

/-- `x ≤ y` on the coordinates in `A`. -/
def Le (A : Finset ℕ) (x y : SPow) : Prop := ∀ i ∈ A, x i ≤ y i

/-- `x < y` on every coordinate in `A`. -/
def Lt (A : Finset ℕ) (x y : SPow) : Prop := ∀ i ∈ A, x i < y i

/-- `x = y` on the coordinates in `A`. -/
def EqOn (A : Finset ℕ) (x y : SPow) : Prop := ∀ i ∈ A, x i = y i

/-- The paper's `x ⊑_B y`: equality on `A ∩ B`, strict inequality on `A \ B`. -/
def Rel (A B : Finset ℕ) (x y : SPow) : Prop :=
  ∀ i ∈ A, (i ∈ B → x i = y i) ∧ (i ∉ B → x i < y i)

variable {A : Finset ℕ}

theorem Lt.le {x y : SPow} (h : Lt A x y) : Le A x y := fun i hi => (h i hi).le

theorem Le.trans {x y z : SPow} (h : Le A x y) (h' : Le A y z) : Le A x z :=
  fun i hi => (h i hi).trans (h' i hi)

theorem Lt.trans_le {x y z : SPow} (h : Lt A x y) (h' : Le A y z) : Lt A x z :=
  fun i hi => lt_of_lt_of_le (h i hi) (h' i hi)

theorem Le.trans_lt {x y z : SPow} (h : Le A x y) (h' : Lt A y z) : Lt A x z :=
  fun i hi => lt_of_le_of_lt (h i hi) (h' i hi)

theorem Lt.trans {x y z : SPow} (h : Lt A x y) (h' : Lt A y z) : Lt A x z :=
  h.trans_le h'.le

theorem EqOn.symm {x y : SPow} (h : EqOn A x y) : EqOn A y x := fun i hi => (h i hi).symm

theorem EqOn.le {x y : SPow} (h : EqOn A x y) : Le A x y := fun i hi => (h i hi).le

theorem Rel.le {B : Finset ℕ} {x y : SPow} (h : Rel A B x y) : Le A x y := by
  intro i hi
  by_cases hiB : i ∈ B
  · exact ((h i hi).1 hiB).le
  · exact ((h i hi).2 hiB).le

theorem Rel.trans {B C : Finset ℕ} {x y z : SPow} (h : Rel A B x y) (h' : Rel A C y z) :
    Rel A (B ∩ C) x z := by
  intro i hi
  constructor
  · intro hiBC
    rw [Finset.mem_inter] at hiBC
    exact ((h i hi).1 hiBC.1).trans ((h' i hi).1 hiBC.2)
  · intro hiBC
    rw [Finset.mem_inter, not_and_or] at hiBC
    rcases hiBC with hB | hC
    · exact lt_of_lt_of_le ((h i hi).2 hB) (h'.le i hi)
    · exact lt_of_le_of_lt (h.le i hi) ((h' i hi).2 hC)

theorem rel_empty_iff {x y : SPow} : Rel A ∅ x y ↔ Lt A x y := by
  simp [Rel, Lt]

/-- `Le` refines to `Rel` with `B` the set of coordinates of equality. -/
theorem Le.rel {x y : SPow} (h : Le A x y) :
    Rel A (A.filter fun i => x i = y i) x y := by
  intro i hi
  simp only [Finset.mem_filter, hi, true_and]
  exact ⟨id, fun hne => lt_of_le_of_ne (h i hi) hne⟩

theorem isOpen_lt_left (x : SPow) : IsOpen {y : SPow | Lt A x y} :=
  isOpen_setOf_forall_finset A fun i => isOpen_Ioi (a := x i)

theorem isOpen_lt_right (x : SPow) : IsOpen {y : SPow | Lt A y x} :=
  isOpen_setOf_forall_finset A fun i => isOpen_Iio (a := x i)

/-- The paper's Remark 4.3(d). -/
theorem exists_lt_of_mem_closure {Y : Set SPow} {x y : SPow} (hy : y ∈ closure Y)
    (hyx : Lt A y x) : ∃ z ∈ Y, Lt A z x := by
  obtain ⟨z, hz, hzY⟩ := mem_closure_iff.1 hy _ (isOpen_lt_right x) hyx
  exact ⟨z, hzY, hz⟩

/-! ### Pieces near a point -/

theorem le_mem_nhds (r : SPow) : {y : SPow | ∀ i ∈ A, r i ≤ y i} ∈ 𝓝 r :=
  (isOpen_setOf_forall_finset A fun i => isOpen_Ici (r i)).mem_nhds fun _ _ => le_rfl

theorem below_mem_nhds {B : Finset ℕ} {r p : SPow} (hp : Rel A B r p) :
    {y : SPow | ∀ i ∈ A, i ∉ B → y i < p i} ∈ 𝓝 r := by
  refine (isOpen_setOf_forall_finset A (p := fun i a => i ∉ B → a < p i) fun i => ?_).mem_nhds
    fun i hi hiB => (hp i hi).2 hiB
  by_cases hiB : i ∈ B
  · simp [hiB]
  · have : {a : ℝₗ | i ∉ B → a < p i} = Iio (p i) := by ext a; simp [hiB]
    rw [this]; exact isOpen_Iio

/-- If `r` is in the closure of every tail `⋃ β > β₀, S β`, then for one `B ⊆ A` it is in the
closure of every tail intersected with the piece `{y | Rel A B r y}`. -/
theorem exists_good_piece (A : Finset ℕ) (r : SPow) {ι : Type*} [LinearOrder ι] [Nonempty ι]
    (S : ι → Set SPow) (h : ∀ β₀, r ∈ closure (⋃ β > β₀, S β)) :
    ∃ B ∈ A.powerset, ∀ β₀, r ∈ closure (⋃ β > β₀, S β ∩ {y | Rel A B r y}) := by
  classical
  by_contra hno
  push Not at hno
  choose! g hg using hno
  obtain ⟨β, hβ⟩ := Finset.exists_le (A.powerset.image g)
  have hloc : ∀ B ∈ A.powerset, ∃ t ∈ 𝓝 r, ∀ y ∈ t, ∀ β' > g B, y ∈ S β' → ¬Rel A B r y := by
    intro B hB
    have := hg B hB
    rw [mem_closure_iff_nhds] at this
    push Not at this
    obtain ⟨t, ht, hte⟩ := this
    refine ⟨t, ht, fun y hyt β' hβ' hyS hyr => ?_⟩
    exact (hte.subset ⟨hyt, mem_iUnion₂.2 ⟨β', hβ', hyS, hyr⟩⟩ :)
  choose! t ht htd using hloc
  have hU : {y : SPow | ∀ i ∈ A, r i ≤ y i} ∩ ⋂ B ∈ A.powerset, t B ∈ 𝓝 r :=
    inter_mem (le_mem_nhds r) ((Filter.biInter_finset_mem _).2 ht)
  obtain ⟨y, ⟨hyle, hyt⟩, hyS⟩ := mem_closure_iff_nhds.1 (h β) _ hU
  obtain ⟨β', hβ', hyS⟩ := mem_iUnion₂.1 hyS
  let B := A.filter fun i => r i = y i
  have hB : B ∈ A.powerset := Finset.mem_powerset.2 (Finset.filter_subset _ _)
  have hrel : Rel A B r y := Le.rel hyle
  refine htd B hB y (mem_iInter₂.1 hyt B hB) β' ?_ hyS hrel
  exact lt_of_le_of_lt (hβ _ (Finset.mem_image_of_mem g hB)) hβ'

/-- Two points of the same piece with increasing indices, the later one below the earlier one:
our replacement for the paper's monotone subsequences (Remark 5.3). -/
theorem pair_of_good_piece {B : Finset ℕ} {r : SPow} {ι : Type*} [LinearOrder ι] [Nonempty ι]
    {S : ι → Set SPow} (hB : ∀ β₀, r ∈ closure (⋃ β > β₀, S β ∩ {y | Rel A B r y})) :
    ∃ β₀ β₁, β₀ < β₁ ∧ ∃ p₀ ∈ S β₀, ∃ p₁ ∈ S β₁,
      Rel A B r p₀ ∧ Rel A B r p₁ ∧ Rel A B p₁ p₀ := by
  obtain ⟨β⟩ := ‹Nonempty ι›
  obtain ⟨p₀, -, hp₀⟩ := mem_closure_iff_nhds.1 (hB β) univ univ_mem
  obtain ⟨β₀, -, hp₀S, hp₀r⟩ := mem_iUnion₂.1 hp₀
  obtain ⟨p₁, hp₁V, hp₁⟩ := mem_closure_iff_nhds.1 (hB β₀) _ (below_mem_nhds hp₀r)
  obtain ⟨β₁, hβ₁, hp₁S, hp₁r⟩ := mem_iUnion₂.1 hp₁
  refine ⟨β₀, β₁, hβ₁, p₀, hp₀S, p₁, hp₁S, hp₀r, hp₁r, fun i hi => ⟨fun hiB => ?_, ?_⟩⟩
  · rw [← (hp₁r i hi).1 hiB, (hp₀r i hi).1 hiB]
  · exact hp₁V i hi

/-- Combination of `exists_good_piece` and `pair_of_good_piece`. -/
theorem pair_lemma (A : Finset ℕ) (r : SPow) {ι : Type*} [LinearOrder ι] [Nonempty ι]
    (S : ι → Set SPow) (h : ∀ β₀, r ∈ closure (⋃ β > β₀, S β)) :
    ∃ B ∈ A.powerset, ∃ β₀ β₁, β₀ < β₁ ∧ ∃ p₀ ∈ S β₀, ∃ p₁ ∈ S β₁,
      Rel A B r p₀ ∧ Rel A B r p₁ ∧ Rel A B p₁ p₀ := by
  obtain ⟨B, hB, hgood⟩ := exists_good_piece A r S h
  exact ⟨B, hB, pair_of_good_piece hgood⟩

/-- Near `r`, a set is closed discrete as soon as each of its pieces is. -/
theorem not_mem_closure_of_pieces {r : SPow} {Y : Set SPow}
    (h : ∀ B ∈ A.powerset, r ∉ closure (Y ∩ {y | Rel A B r y})) : r ∉ closure Y := by
  classical
  intro hr
  have hloc : ∀ B ∈ A.powerset, ∃ t ∈ 𝓝 r, ∀ y ∈ t, y ∈ Y → ¬Rel A B r y := by
    intro B hB
    have := h B hB
    rw [mem_closure_iff_nhds] at this
    push Not at this
    obtain ⟨t, ht, hte⟩ := this
    exact ⟨t, ht, fun y hyt hyY hyr => (hte.subset ⟨hyt, hyY, hyr⟩ :)⟩
  choose! t ht htd using hloc
  have hU : {y : SPow | ∀ i ∈ A, r i ≤ y i} ∩ ⋂ B ∈ A.powerset, t B ∈ 𝓝 r :=
    inter_mem (le_mem_nhds r) ((Filter.biInter_finset_mem _).2 ht)
  obtain ⟨y, ⟨hyle, hyt⟩, hyY⟩ := mem_closure_iff_nhds.1 hr _ hU
  let B := A.filter fun i => r i = y i
  have hB : B ∈ A.powerset := Finset.mem_powerset.2 (Finset.filter_subset _ _)
  exact htd B hB y (mem_iInter₂.1 hyt B hB) hyY (Le.rel hyle)

/-! ### The sum metric on the coordinates in `A` -/

/-- The paper's `ρ_Σ`: the `ℓ¹` distance of the coordinates in `A`, computed in `ℝ`. -/
def rho (A : Finset ℕ) (x y : SPow) : ℝ := ∑ i ∈ A, |toReal (x i) - toReal (y i)|

theorem rho_comm (x y : SPow) : rho A x y = rho A y x := by
  simp only [rho]; exact Finset.sum_congr rfl fun i _ => abs_sub_comm _ _

theorem rho_triangle (x y z : SPow) : rho A x z ≤ rho A x y + rho A y z := by
  simp only [rho, ← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun i _ => abs_sub_le _ _ _

theorem rho_nonneg (x y : SPow) : 0 ≤ rho A x y :=
  Finset.sum_nonneg fun _ _ => abs_nonneg _

theorem rho_add {x y z : SPow} (h : Le A x y) (h' : Le A y z) :
    rho A x z = rho A x y + rho A y z := by
  simp only [rho, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i hi => ?_
  have h1 : toReal (x i) ≤ toReal (y i) := toReal_le_toReal.2 (h i hi)
  have h2 : toReal (y i) ≤ toReal (z i) := toReal_le_toReal.2 (h' i hi)
  rw [abs_of_nonpos (by linarith), abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)]
  ring

theorem rho_le_left {x y z : SPow} (h : Le A x y) (h' : Le A y z) : rho A y z ≤ rho A x z := by
  rw [rho_add h h']; linarith [rho_nonneg (A := A) x y]

theorem rho_le_right {x y z : SPow} (h : Le A x y) (h' : Le A y z) : rho A x y ≤ rho A x z := by
  rw [rho_add h h']; linarith [rho_nonneg (A := A) y z]

theorem rho_pos {x y : SPow} (h : ¬EqOn A x y) : 0 < rho A x y := by
  simp only [EqOn, not_forall] at h
  obtain ⟨i, hi, hne⟩ := h
  refine Finset.sum_pos' (fun _ _ => abs_nonneg _) ⟨i, hi, abs_pos.2 (sub_ne_zero.2 ?_)⟩
  exact fun he => hne (toReal.injective he)

theorem rho_pos_of_lt (hA : A.Nonempty) {x y : SPow} (h : Lt A x y) : 0 < rho A x y := by
  refine rho_pos fun he => ?_
  obtain ⟨i, hi⟩ := hA
  exact (h i hi).ne (he i hi)

theorem continuous_rho_right (x : SPow) : Continuous fun y => rho A x y :=
  continuous_finsetSum _ fun i _ =>
    (continuous_const.sub (continuous_toReal.comp (continuous_apply i))).abs

theorem isOpen_rho_lt (x : SPow) (c : ℝ) : IsOpen {y : SPow | rho A x y < c} :=
  isOpen_lt (continuous_rho_right x) continuous_const

/-! ### Cubes -/

/-- A cube: coordinates `A`, rank `m`, corner `f`. Its points satisfy `f i ≤ p i < f i + 2⁻ᵐ`
for `i ∈ A`. -/
structure Cube where
  /-- The coordinates of the cube. -/
  A : Finset ℕ
  /-- The rank (side `2⁻ᵐ`). -/
  m : ℕ
  /-- The corner. -/
  f : SPow

namespace Cube

variable (K : Cube)

/-- The points of the cube (the paper's `Z̆`). -/
def Z : Set SPow := {p | ∀ i ∈ K.A, K.f i ≤ p i ∧ p i < K.f i + side K.m}

theorem isClopen_Z : IsClopen K.Z := by
  have : K.Z = ⋂ i ∈ K.A, (fun y : SPow => y i) ⁻¹' Ico (K.f i) (K.f i + side K.m) := by
    ext y; simp [Z]
  rw [this]
  refine ⟨isClosed_biInter fun i _ => (isClopen_Ico _ _).isClosed.preimage (continuous_apply i),
    isOpen_biInter_finset fun i _ => (isOpen_Ico _ _).preimage (continuous_apply i)⟩

theorem isClosed_Z : IsClosed K.Z := K.isClopen_Z.isClosed

theorem isOpen_Z : IsOpen K.Z := K.isClopen_Z.isOpen

/-- The crown of `T`: points of the cube strictly above (on `A`) some point of `T`. -/
def crown (T : Set SPow) : Set SPow := {y | y ∈ K.Z ∧ ∃ t ∈ T, Lt K.A t y}

/-- The edge of `T`: the boundary of its crown. -/
def edge (T : Set SPow) : Set SPow := closure (K.crown T) \ K.crown T

/-- The bottom of `T`: the `Le`-minimal points of its edge. -/
def bottom (T : Set SPow) : Set SPow :=
  {x | x ∈ K.edge T ∧ ∀ y ∈ K.edge T, Le K.A y x → EqOn K.A y x}

variable {K}

theorem isOpen_crown (T : Set SPow) : IsOpen (K.crown T) := by
  have : K.crown T = K.Z ∩ ⋃ t ∈ T, {y | Lt K.A t y} := by
    ext y; simp [crown]
  rw [this]
  exact K.isOpen_Z.inter (isOpen_biUnion fun t _ => isOpen_lt_left t)

theorem crown_subset_Z (T : Set SPow) : K.crown T ⊆ K.Z := fun _ h => h.1

theorem closure_crown_subset_Z (T : Set SPow) : closure (K.crown T) ⊆ K.Z :=
  closure_minimal (crown_subset_Z T) K.isClosed_Z

theorem edge_subset_closure (T : Set SPow) : K.edge T ⊆ closure (K.crown T) := fun _ h => h.1

theorem edge_subset_Z (T : Set SPow) : K.edge T ⊆ K.Z :=
  (edge_subset_closure T).trans (closure_crown_subset_Z T)

theorem bottom_subset_edge (T : Set SPow) : K.bottom T ⊆ K.edge T := fun _ h => h.1

theorem crown_mono {T T' : Set SPow} (h : T ⊆ T') : K.crown T ⊆ K.crown T' := by
  rintro y ⟨hy, t, ht, hty⟩; exact ⟨hy, t, h ht, hty⟩

/-- The paper's Remark 4.7(b). -/
theorem mem_crown_of_le {T : Set SPow} {x y : SPow} (hy : y ∈ K.crown T) (hyx : Le K.A y x)
    (hx : x ∈ K.Z) : x ∈ K.crown T := by
  obtain ⟨-, t, ht, hty⟩ := hy
  exact ⟨hx, t, ht, hty.trans_le hyx⟩

/-- The paper's Remark 4.7(e). -/
theorem subset_closure_crown {T : Set SPow} (hT : T ⊆ K.Z) : T ⊆ closure (K.crown T) := by
  intro q hq
  rw [mem_closure_iff_nhds]
  intro s hs
  have hV : {y : SPow | ∀ i ∈ K.A, y i < K.f i + side K.m} ∈ 𝓝 q :=
    (isOpen_setOf_forall_finset K.A fun i => isOpen_Iio).mem_nhds fun i hi => (hT hq i hi).2
  obtain ⟨M, hM⟩ := exists_box_subset (inter_mem hs hV)
  have hpos : 0 < side M / 2 := half_pos (side_pos M)
  have hlt : side M / 2 < side M := half_lt_self (side_pos M)
  let y : SPow := fun i => q i + side M / 2
  have hy : y ∈ box q M := fun i _ => ⟨by simp only [y]; linarith, by simp only [y]; linarith⟩
  obtain ⟨hys, hyV⟩ := hM hy
  refine ⟨y, hys, fun i hi => ⟨?_, hyV i hi⟩, q, hq, fun i _ => ?_⟩
  · have := (hT hq i hi).1; simp only [y]; linarith
  · simp only [y]; linarith

/-- The paper's Remark 4.7(h). -/
theorem closure_subset_closure_crown {T : Set SPow} (hT : T ⊆ K.Z) :
    closure T ⊆ closure (K.crown T) :=
  closure_minimal (subset_closure_crown hT) isClosed_closure

/-- The paper's Remark 4.7(f). -/
theorem subset_crown_of_inter_edge {T : Set SPow} (hT : T ⊆ K.Z) (h : T ∩ K.edge T = ∅) :
    T ⊆ K.crown T := by
  intro q hq
  by_contra hc
  exact (h.subset ⟨hq, subset_closure_crown hT hq, hc⟩ :)

/-- The paper's Remark 4.7(g). -/
theorem mem_edge_of_le {T : Set SPow} (hT : T ⊆ K.Z) {q y : SPow} (hq : q ∈ T)
    (hqy : Le K.A q y) (hy : y ∈ K.edge T) : q ∈ K.edge T :=
  ⟨subset_closure_crown hT hq, fun hc => hy.2 (mem_crown_of_le hc hqy (edge_subset_Z T hy))⟩

/-- The paper's Remark 4.7(i). -/
theorem not_mem_closure_of_bottom {T : Set SPow} (hT : T ⊆ K.Z) {p y : SPow}
    (hy : y ∈ K.bottom T) (hpy : Le K.A p y) (hne : ¬EqOn K.A p y) : p ∉ closure T := by
  intro hp
  have hpc := closure_subset_closure_crown hT hp
  have hpe : p ∈ K.edge T :=
    ⟨hpc, fun hc => hy.1.2 (mem_crown_of_le hc hpy (edge_subset_Z T hy.1))⟩
  exact hne (hy.2 p hpe hpy)

/-- The paper's Remark 4.7(j), with "`rank(q, N) = m`" weakened to `box q m ⊆ N q`. -/
theorem mem_of_lt_of_box {N : SPow → Set SPow} {Q : Set SPow}
    (hQZ : Q ⊆ K.Z) (hQb : IsBroom {i | i < K.m ∧ i ∉ K.A} Q) {q s : SPow} (hq : q ∈ Q)
    (hqN : box q K.m ⊆ N q) (hs : s ∈ Q) (hqs : Lt K.A q s) : s ∈ N q := by
  apply hqN
  intro i hi
  by_cases hiA : i ∈ K.A
  · refine ⟨(hqs i hiA).le, ?_⟩
    have h1 := (hQZ hs i hiA).2
    have h2 := (hQZ hq i hiA).1
    linarith
  · rw [hQb s hs q hq i ⟨hi, hiA⟩]
    exact ⟨le_rfl, lt_add_of_pos_right _ (side_pos _)⟩

/-! ### Dependence on the coordinates in `A` only -/

/-- A set depends only on the coordinates in `K.A`. -/
def Sat (K : Cube) (C : Set SPow) : Prop := ∀ y ∈ C, ∀ y', EqOn K.A y y' → y' ∈ C

theorem sat_Z : K.Sat K.Z := by
  intro y hy y' he i hi
  rw [← he i hi]; exact hy i hi

theorem sat_crown (T : Set SPow) : K.Sat (K.crown T) := by
  rintro y ⟨hy, t, ht, hty⟩ y' he
  refine ⟨sat_Z y hy y' he, t, ht, fun i hi => ?_⟩
  rw [← he i hi]; exact hty i hi

theorem Sat.closure {C : Set SPow} (hC : K.Sat C) : K.Sat (closure C) := by
  classical
  intro y hy y' he
  rw [mem_closure_iff_nhds] at hy ⊢
  intro s hs
  obtain ⟨M, hM⟩ := exists_box_subset hs
  obtain ⟨c, hcb, hcC⟩ := hy _ (box_mem_nhds y M)
  let c' : SPow := fun i => if i ∈ K.A then c i else y' i
  have hc' : c' ∈ C := hC c hcC c' fun i hi => by simp [c', hi]
  refine ⟨c', hM fun i hi => ?_, hc'⟩
  by_cases hiA : i ∈ K.A
  · simp only [c', hiA, ite_true]; rw [← he i hiA]; exact hcb i hi
  · simp only [c', hiA, ite_false]; exact ⟨le_rfl, lt_add_of_pos_right _ (side_pos _)⟩

theorem Sat.diff {C C' : Set SPow} (hC : K.Sat C) (hC' : K.Sat C') : K.Sat (C \ C') :=
  fun y hy y' he => ⟨hC y hy.1 y' he, fun h => hy.2 (hC' y' h y he.symm)⟩

theorem sat_edge (T : Set SPow) : K.Sat (K.edge T) :=
  (sat_crown T).closure.diff (sat_crown T)

theorem sat_bottom (T : Set SPow) : K.Sat (K.bottom T) := by
  intro x hx x' he
  refine ⟨sat_edge T x hx.1 x' he, fun y hy hyx => ?_⟩
  have h1 : Le K.A y x := fun i hi => (hyx i hi).trans_eq (he i hi).symm
  have := hx.2 y hy h1
  exact fun i hi => (this i hi).trans (he i hi)

end Cube

end TopologyByExample.Patrakeev
