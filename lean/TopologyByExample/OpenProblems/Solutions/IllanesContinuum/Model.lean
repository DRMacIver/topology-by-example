/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.IllanesContinuum.Defs

/-!
# Illanes's continuum: the model

This file establishes the basic properties of the explicit model `X` of `Defs.lean` used for
the continuum of A. Illanes, *A continuum whose hyperspace of subcontinua is not its continuous
image*, Proc. Amer. Math. Soc. 135 (2007), no. 12, 4019–4022. The published version was not read;
the argument follows the author's 2005 preprint of the same title (numbering as in the preprint).
The preprint works with any sequence of "packman" continua with its properties (a)–(e); the
explicit model and all the proofs in this file are our own elementary verifications for that
model, and nothing here is claimed as new.

* The triangle wave `tri`, the heights `hgt` and the peaks `z`: elementary facts.
* `X` is a closed, bounded, hence compact subset of `E`; it is a metric continuum
  (`isMetricContinuum`): the circle `S` is connected, and each ray `R_n` is connected with
  every tail of `R_n` accumulating on all of `S` (`SX_subset_closure_tail`), so `X` is a union
  of connected sets `R_n ∪ S` sharing `S`.
* The rays are pairwise disjoint, open in `X`, miss `S`, and the closure of `R_n` adds only
  points of `S` (`closure_RX_subset`); each ray is parametrized injectively by `[0, ∞)`, with a
  continuous inverse `sOf n` read off from the height.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.IllanesContinuum

/-- The triangle wave is continuous. -/
theorem continuous_tri : Continuous tri :=
  continuous_const.mul (continuous_norm.comp
    ((AddCircle.continuous_mk' (1 : ℝ)).comp (continuous_id.div_const 2)))

/-- The triangle wave is nonnegative. -/
theorem tri_nonneg (s : ℝ) : 0 ≤ tri s := by
  unfold tri; positivity

/-- The triangle wave is at most one. -/
theorem tri_le_one (s : ℝ) : tri s ≤ 1 := by
  unfold tri
  have := AddCircle.norm_le_half_period (1 : ℝ) (x := ((s / 2 : ℝ) : Circ)) one_ne_zero
  simp at this; linarith

theorem tri_even (k : ℤ) {y : ℝ} (h₀ : 0 ≤ y) (h₁ : y ≤ 1) : tri (2 * k + y) = y := by
  unfold tri
  have : ((((2 * k + y) / 2 : ℝ)) : Circ) = ((y / 2 : ℝ) : Circ) := by
    rw [show (2 * (k : ℝ) + y) / 2 = y / 2 + (k : ℝ) by ring]
    simp
  rw [this, (AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by
    rw [abs_of_nonneg (by linarith)]; norm_num; linarith), abs_of_nonneg (by linarith)]
  ring

theorem tri_odd (k : ℤ) {y : ℝ} (h₀ : 0 ≤ y) (h₁ : y ≤ 1) :
    tri (2 * k + 1 + y) = 1 - y := by
  unfold tri
  have : ((((2 * k + 1 + y) / 2 : ℝ)) : Circ) = (((y - 1) / 2 : ℝ) : Circ) := by
    rw [show (2 * (k : ℝ) + 1 + y) / 2 = (y - 1) / 2 + ((k + 1 : ℤ) : ℝ) by
      push_cast; ring]
    simp
  rw [this, (AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by
    rw [abs_of_nonpos (by linarith)]; norm_num; linarith), abs_of_nonpos (by linarith)]
  ring

/-- The heights of the rays are positive. -/
theorem hgt_pos (n : ℕ) {s : ℝ} (hs : 0 ≤ s) : 0 < hgt n s := by
  unfold hgt; positivity

/-- The height of every ray at parameter `s` is at most `1/(1+s)`. -/
theorem hgt_le (n : ℕ) {s : ℝ} (hs : 0 ≤ s) : hgt n s ≤ 1 / (1 + s) := by
  unfold hgt
  apply one_div_le_one_div_of_le (by positivity)
  nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

/-- The height decreases along each ray. -/
theorem hgt_antitoneOn (n : ℕ) : AntitoneOn (hgt n) (Ici 0) := by
  intro a ha b hb hab
  simp only [mem_Ici] at ha hb
  unfold hgt
  apply one_div_le_one_div_of_le (by positivity)
  have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  nlinarith

/-- The peaks are pairwise distinct. -/
theorem z_injective : Function.Injective z := by
  intro m n h
  unfold z at h
  have hm : (1 / ((m : ℝ) + 2)) ∈ Ico (0 : ℝ) (0 + 1) := by
    constructor
    · positivity
    · rw [div_lt_iff₀ (by positivity)]; linarith [(Nat.cast_nonneg m : (0 : ℝ) ≤ m)]
  have hn : (1 / ((n : ℝ) + 2)) ∈ Ico (0 : ℝ) (0 + 1) := by
    constructor
    · positivity
    · rw [div_lt_iff₀ (by positivity)]; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico hm hn).1 h
  rw [div_eq_div_iff (by positivity) (by positivity)] at this
  exact_mod_cast (by linarith : (m : ℝ) = n)

/-- No peak is the point `0` of the circle. -/
theorem z_ne_zero (n : ℕ) : z n ≠ 0 := by
  intro h
  unfold z at h
  have hn : (1 / ((n : ℝ) + 2)) ∈ Ico (0 : ℝ) (0 + 1) := by
    constructor
    · positivity
    · rw [div_lt_iff₀ (by positivity)]; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  have h0 : (0 : ℝ) ∈ Ico (0 : ℝ) (0 + 1) := by norm_num
  rw [← AddCircle.coe_zero] at h
  have := (AddCircle.coe_eq_coe_iff_of_mem_Ico hn h0).1 h
  have : 0 < 1 / ((n : ℝ) + 2) := by positivity
  linarith

/-- The peaks converge to `0`. -/
theorem tendsto_z : Tendsto z atTop (𝓝 0) := by
  have h : Tendsto (fun n : ℕ => (1 / ((n : ℝ) + 2))) atTop (𝓝 0) := by
    have := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
    have h2 : Tendsto (fun n : ℕ => 1 / ((n : ℝ) + 1 + 1)) atTop (𝓝 0) :=
      this.comp (tendsto_add_atTop_nat 1) |>.congr (fun n => by simp)
    exact h2.congr (fun n => by ring_nf)
  have := ((AddCircle.continuous_mk' (1 : ℝ)).tendsto 0).comp h
  exact this


/-! ### The space -/

/-- The parametrization of the `n`-th ray, clamped to `s ≥ 0`, as a map into `E`. -/
theorem continuous_P_max (n : ℕ) : Continuous fun s : ℝ => P n (max s 0) := by
  have hh : Continuous fun s : ℝ => hgt n (max s 0) := by
    unfold hgt
    refine continuous_const.div (continuous_const.mul
      (continuous_const.add (continuous_id.max continuous_const))) fun s => ?_
    have : 0 ≤ max s 0 := le_max_right _ _
    positivity
  refine (continuous_const.add ((AddCircle.continuous_mk' (1 : ℝ)).comp
    (continuous_tri.comp (continuous_id.max continuous_const)))).prodMk
    (hh.prodMk (hh.div_const _))

/-- A point of `X` lies on the circle or on a ray. -/
theorem X_cases (x : X) : (∃ θ, x.val = σE θ) ∨ ∃ n s, 0 ≤ s ∧ x.val = P n s := by
  rcases x.property with ⟨θ, h⟩ | h
  · exact Or.inl ⟨θ, h.symm⟩
  · obtain ⟨n, s, hs, h⟩ := mem_iUnion.1 h
    exact Or.inr ⟨n, s, hs, h.symm⟩

/-- For `s ≥ 0`, `PX n s` is the point `P n s` of `E`. -/
theorem PX_val (n : ℕ) {s : ℝ} (hs : 0 ≤ s) : (PX n s).val = P n s := by
  simp [PX, max_eq_left hs]

/-- Membership in the `n`-th ray, in terms of the parametrization in `E`. -/
theorem mem_RX_iff {n : ℕ} {x : X} : x ∈ RX n ↔ ∃ s, 0 ≤ s ∧ x.val = P n s := by
  constructor
  · rintro ⟨s, hs, rfl⟩
    exact ⟨s, hs, PX_val n hs⟩
  · rintro ⟨s, hs, h⟩
    exact ⟨s, hs, Subtype.ext ((PX_val n hs).trans h.symm)⟩

/-- Every point of `XSet` has nonnegative height, and third coordinate at most its height. -/
theorem XSet_subset : XSet ⊆ {q : E | 0 ≤ q.2.1 ∧ |q.2.2| ≤ q.2.1} := by
  rintro q (⟨θ, rfl⟩ | hq)
  · simp [σE]
  · obtain ⟨n, s, hs, rfl⟩ := mem_iUnion.1 hq
    have h := hgt_pos n (s := s) hs
    simp only [P, mem_ofPred_eq]
    refine ⟨h.le, ?_⟩
    rw [abs_of_nonneg (by positivity), div_le_iff₀ (by positivity)]
    nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

/-- `X` is closed in `E`: near a point of positive height only finitely many
rays, each along a compact piece, come close; a limit of points of height tending to zero
lies on the circle. -/
theorem isClosed_XSet : IsClosed XSet := by
  refine isClosed_of_closure_subset fun p hp => ?_
  have hcl : IsClosed {q : E | 0 ≤ q.2.1 ∧ |q.2.2| ≤ q.2.1} :=
    (isClosed_le continuous_const (continuous_fst.comp continuous_snd)).inter
      (isClosed_le (continuous_abs.comp (continuous_snd.comp continuous_snd))
        (continuous_fst.comp continuous_snd))
  obtain ⟨h0, h1⟩ := closure_minimal XSet_subset hcl hp
  rcases h0.eq_or_lt with h | h
  · refine Or.inl ⟨p.1, ?_⟩
    have h2 : p.2.2 = 0 := abs_nonpos_iff.1 (h ▸ h1)
    ext <;> simp [σE, h2, ← h]
  · set c := p.2.1 / 2 with hc
    have hc0 : 0 < c := by positivity
    let F : Set E := ⋃ n ∈ Finset.range ⌈1 / c⌉₊, (fun s : ℝ => P n (max s 0)) '' Icc 0 (1 / c)
    have hF : IsClosed F :=
      ((Finset.range _).isCompact_biUnion fun n _ =>
        isCompact_Icc.image (continuous_P_max n)).isClosed
    have hFX : F ⊆ XSet := by
      intro q hq
      obtain ⟨n, -, s, -, rfl⟩ := mem_iUnion₂.1 hq
      exact mem_union_right _ (mem_iUnion.2 ⟨n, max s 0, le_max_right _ _, rfl⟩)
    have hU : IsOpen {q : E | c < q.2.1} :=
      isOpen_lt continuous_const (continuous_fst.comp continuous_snd)
    have hpc : p ∈ closure ({q : E | c < q.2.1} ∩ XSet) :=
      hU.inter_closure ⟨by simp only [mem_ofPred_eq]; linarith, hp⟩
    refine hFX (closure_minimal ?_ hF hpc)
    rintro q ⟨hq, (⟨θ, rfl⟩ | hq')⟩
    · simp [σE] at hq; linarith
    · obtain ⟨n, s, hs, rfl⟩ := mem_iUnion.1 hq'
      have hs : 0 ≤ s := hs
      simp only [mem_ofPred_eq, P, hgt] at hq
      have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      have hlt : ((n : ℝ) + 1) * (1 + s) < 1 / c := by
        rw [lt_div_iff₀ hc0]
        rw [lt_div_iff₀ (by positivity)] at hq
        linarith
      refine mem_iUnion₂.2 ⟨n, Finset.mem_range.2 ?_, s, ⟨hs, ?_⟩, by simp [max_eq_left hs]⟩
      · have : (n : ℝ) < ⌈1 / c⌉₊ := by
          have := Nat.le_ceil (1 / c)
          nlinarith
        exact_mod_cast this
      · nlinarith

/-- `X` is a compact subset of `E`. -/
theorem isCompact_XSet : IsCompact XSet :=
  (isCompact_univ.prod ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).prod
    (isCompact_Icc (a := (-1 : ℝ)) (b := 1)))).of_isClosed_subset isClosed_XSet (by
    intro q hq
    obtain ⟨h0, h1⟩ := XSet_subset hq
    have h2 : q.2.1 ≤ 1 := by
      rcases hq with ⟨θ, rfl⟩ | hq
      · simp [σE]
      · obtain ⟨n, s, hs, rfl⟩ := mem_iUnion.1 hq
        have hs : 0 ≤ s := hs
        exact (hgt_le n hs).trans (by
          rw [div_le_one (by linarith)]; linarith)
    refine ⟨mem_univ _, ⟨h0, h2⟩, ?_, ?_⟩
    · linarith [neg_abs_le q.2.2]
    · linarith [le_abs_self q.2.2])

/-- `X` is compact. -/
instance : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_XSet


/-- The embedding of the circle is continuous. -/
theorem continuous_σ : Continuous σ :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The angle is continuous on `X`. -/
theorem continuous_θX : Continuous θX := continuous_fst.comp continuous_subtypeVal

/-- The angle of the point of `S` at angle `θ` is `θ`. -/
@[simp] theorem θX_σ (θ : Circ) : θX (σ θ) = θ := rfl

/-- The distance between two points of `S` is their angular distance. -/
theorem dist_σ (a b : Circ) : dist (σ a) (σ b) = ‖a - b‖ := by
  simp [σ, σE, Subtype.dist_eq, dist_eq_norm]

/-- The distance from a point of the circle to any point is at least the angular distance. -/
theorem norm_sub_θX_le_dist (a : Circ) (x : X) : ‖a - θX x‖ ≤ dist (σ a) x := by
  rw [Subtype.dist_eq, Prod.dist_eq, ← dist_eq_norm]
  exact le_max_left _ _

/-- A point of `X` lies on the circle if and only if its last two coordinates vanish. -/
theorem mem_SX_iff (x : X) : x ∈ SX ↔ x.val.2 = 0 := by
  constructor
  · rintro ⟨θ, rfl⟩; rfl
  · intro h
    rcases X_cases x with ⟨θ, hθ⟩ | ⟨n, s, hs, hx⟩
    · exact ⟨θ, Subtype.ext hθ.symm⟩
    · have := congrArg (fun q : ℝ × ℝ => q.1) h
      simp only [hx, P, Prod.fst_zero] at this
      exact absurd this (hgt_pos n hs).ne'

/-- A point of the circle is determined by its angle. -/
theorem σ_θX {x : X} (hx : x ∈ SX) : σ (θX x) = x := by
  obtain ⟨θ, rfl⟩ := hx; rfl

/-- The circle is closed in `X`. -/
theorem isClosed_SX : IsClosed SX := by
  have : SX = {x : X | x.val.2 = 0} := Set.ext mem_SX_iff
  rw [this]
  exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const

/-- The circle is compact. -/
theorem isCompact_SX : IsCompact SX := isCompact_range continuous_σ

/-- The circle, as a nonempty compact subset of `X`. -/
def Snc : NonemptyCompacts X := ⟨⟨SX, isCompact_SX⟩, ⟨σ 0, 0, rfl⟩⟩

/-- The underlying set of `Snc` is the circle. -/
@[simp] theorem coe_Snc : (Snc : Set X) = SX := rfl

/-! ### The rays -/

/-- The parametrization of each ray is continuous. -/
theorem continuous_PX (n : ℕ) : Continuous (PX n) := (continuous_P_max n).subtype_mk _

/-- The angle of the point of the `n`-th ray at parameter `s`. -/
theorem θX_PX (n : ℕ) {s : ℝ} (hs : 0 ≤ s) : θX (PX n s) = z n + ((tri s : ℝ) : Circ) := by
  simp [θX, PX_val n hs, P]

/-- The distance from a point of a ray to a point of the circle. -/
theorem dist_PX_σ (n : ℕ) {s : ℝ} (hs : 0 ≤ s) (θ : Circ) :
    dist (PX n s) (σ θ) = max ‖z n + ((tri s : ℝ) : Circ) - θ‖ (hgt n s) := by
  rw [Subtype.dist_eq, PX_val n hs, Prod.dist_eq, Prod.dist_eq, dist_eq_norm]
  have h := hgt_pos n hs
  have h2 : hgt n s / ((n : ℝ) + 1) ≤ hgt n s := by
    rw [div_le_iff₀ (by positivity)]; nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  simp only [P, σ, σE, Real.dist_eq, sub_zero]
  rw [abs_of_pos h, abs_of_pos (by positivity), max_eq_left h2]

/-- The height of a point of a ray is at most its distance to any point of the circle. -/
theorem hgt_le_dist (n : ℕ) {s : ℝ} (hs : 0 ≤ s) {y : X} (hy : y ∈ SX) :
    hgt n s ≤ dist (PX n s) y := by
  obtain ⟨θ, rfl⟩ := hy
  rw [dist_PX_σ n hs]
  exact le_max_right _ _

/-- The parameter of a point of the `n`-th ray (read off from its height). -/
def sOf (n : ℕ) (x : X) : ℝ := 1 / (((n : ℝ) + 1) * x.val.2.1) - 1

/-- `sOf n` recovers the parameter of a point of the `n`-th ray. -/
theorem sOf_PX (n : ℕ) {s : ℝ} (hs : 0 ≤ s) : sOf n (PX n s) = s := by
  simp only [sOf, PX_val n hs, P, hgt]
  have : (0 : ℝ) < ((n : ℝ) + 1) := by positivity
  have : (0 : ℝ) < 1 + s := by linarith
  field_simp
  ring

/-- Each ray is injectively parametrized by `[0, ∞)`. -/
theorem PX_injOn (n : ℕ) : InjOn (PX n) (Ici 0) := by
  intro a ha b hb h
  rw [← sOf_PX n ha, ← sOf_PX n hb, h]

/-- The parameter is continuous on the `n`-th ray. -/
theorem continuousOn_sOf (n : ℕ) : ContinuousOn (sOf n) (RX n) := by
  refine (continuousOn_const.div (continuous_const.mul
    ((continuous_fst.comp continuous_snd).comp continuous_subtypeVal)).continuousOn
    ?_).sub continuousOn_const
  rintro x ⟨s, hs, rfl⟩
  change ((n : ℝ) + 1) * (PX n s).val.2.1 ≠ 0
  rw [PX_val n hs]
  exact mul_ne_zero (by positivity) (hgt_pos n hs).ne'

/-- The parameter of a point of the `n`-th ray is nonnegative. -/
theorem sOf_nonneg (n : ℕ) {x : X} (hx : x ∈ RX n) : 0 ≤ sOf n x := by
  obtain ⟨s, hs, rfl⟩ := hx
  rw [sOf_PX n hs]; exact hs

/-- Every point of the `n`-th ray is the point at its parameter. -/
theorem PX_sOf (n : ℕ) {x : X} (hx : x ∈ RX n) : PX n (sOf n x) = x := by
  obtain ⟨s, hs, rfl⟩ := hx
  rw [sOf_PX n hs]

/-- Distinct ray indices give slopes `1/(m+1)`, `1/(n+1)` at distance more than
`1/(2(n+1)(n+2))`. -/
theorem slope_sep {m n : ℕ} (h : m ≠ n) :
    1 / (2 * ((n : ℝ) + 1) * ((n : ℝ) + 2)) < |1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1)| := by
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  rw [div_sub_div _ _ (by positivity) (by positivity), abs_div,
    abs_of_pos (by positivity : (0 : ℝ) < ((m : ℝ) + 1) * ((n : ℝ) + 1)),
    div_lt_div_iff₀ (by positivity) (by positivity)]
  rcases lt_or_gt_of_ne h with h | h
  · have h' : (m : ℝ) + 1 ≤ n := by exact_mod_cast h
    rw [abs_of_pos (by linarith)]
    have h1 : (1 : ℝ) ≤ 1 * ((n : ℝ) + 1) - ((m : ℝ) + 1) * 1 := by linarith
    have h2 : (0 : ℝ) ≤ 2 * ((n : ℝ) + 1) * ((n : ℝ) + 2) := by positivity
    nlinarith [mul_le_mul_of_nonneg_right h1 h2, mul_nonneg hm0 hn0]
  · have h' : (n : ℝ) + 1 ≤ m := by exact_mod_cast h
    rw [abs_of_neg (by linarith)]
    nlinarith [mul_nonneg hm0 hn0, mul_nonneg (sub_nonneg.2 h') hn0]

/-- The `n`-th ray, described by an open condition. -/
theorem RX_eq (n : ℕ) : RX n = {x : X | |x.val.2.2 - x.val.2.1 / ((n : ℝ) + 1)| <
    x.val.2.1 * (1 / (2 * ((n : ℝ) + 1) * ((n : ℝ) + 2)))} := by
  ext x
  simp only [mem_ofPred_eq]
  constructor
  · rintro ⟨s, hs, rfl⟩
    simp only [PX_val n hs, P, sub_self, abs_zero]
    have := hgt_pos n hs
    positivity
  · intro hx
    rcases X_cases x with ⟨θ, hθ⟩ | ⟨m, s, hs, hx'⟩
    · simp [hθ, σE] at hx
    · rcases eq_or_ne m n with rfl | hmn
      · exact mem_RX_iff.2 ⟨s, hs, hx'⟩
      · exfalso
        simp only [hx', P] at hx
        have hh := hgt_pos m hs
        have := slope_sep hmn
        rw [show hgt m s / ((m : ℝ) + 1) - hgt m s / ((n : ℝ) + 1) =
          hgt m s * (1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1)) by ring, abs_mul,
          abs_of_pos hh] at hx
        have := lt_of_mul_lt_mul_left hx hh.le
        linarith

/-- Each ray is open in `X`. -/
theorem isOpen_RX (n : ℕ) : IsOpen (RX n) := by
  rw [RX_eq]
  have h1 : Continuous fun x : X => x.val.2.1 :=
    (continuous_fst.comp continuous_snd).comp continuous_subtypeVal
  have h2 : Continuous fun x : X => x.val.2.2 :=
    (continuous_snd.comp continuous_snd).comp continuous_subtypeVal
  exact isOpen_lt ((h2.sub (h1.div_const _)).abs) (h1.mul continuous_const)

/-- The rays miss the circle. -/
theorem disjoint_RX_SX (n : ℕ) : Disjoint (RX n) SX := by
  rw [Set.disjoint_left]
  rintro x ⟨s, hs, rfl⟩ hx
  have := congrArg Prod.fst ((mem_SX_iff _).1 hx)
  simp only [PX_val n hs, P, Prod.fst_zero] at this
  exact (hgt_pos n hs).ne' this

/-- Distinct rays are disjoint. -/
theorem disjoint_RX {m n : ℕ} (h : m ≠ n) : Disjoint (RX m) (RX n) := by
  rw [Set.disjoint_left]
  intro x hm hn
  rw [RX_eq] at hn
  obtain ⟨s, hs, rfl⟩ := hm
  simp only [mem_ofPred_eq, PX_val m hs, P] at hn
  have hh := hgt_pos m hs
  have := slope_sep h
  rw [show hgt m s / ((m : ℝ) + 1) - hgt m s / ((n : ℝ) + 1) =
    hgt m s * (1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1)) by ring, abs_mul,
    abs_of_pos hh] at hn
  have := lt_of_mul_lt_mul_left hn hh.le
  linarith

/-- Every point of `X` lies on the circle or on a ray. -/
theorem mem_SX_or_RX (x : X) : x ∈ SX ∨ ∃ n, x ∈ RX n := by
  rcases X_cases x with ⟨θ, hθ⟩ | ⟨n, s, hs, hx⟩
  · exact Or.inl ⟨θ, Subtype.ext hθ.symm⟩
  · exact Or.inr ⟨n, mem_RX_iff.2 ⟨s, hs, hx⟩⟩

/-- The closure of a ray adds only points of the circle. -/
theorem closure_RX_subset (n : ℕ) : closure (RX n) ⊆ RX n ∪ SX := by
  intro x hx
  have h0 : 0 ≤ x.val.2.1 := (XSet_subset x.property).1
  rcases h0.eq_or_lt with h | h
  · right
    have h1 := (XSet_subset x.property).2
    rw [← h] at h1
    rw [mem_SX_iff]
    exact Prod.ext h.symm (abs_nonpos_iff.1 h1)
  · left
    set c := x.val.2.1 / 2 with hc
    have hc0 : 0 < c := by positivity
    have hU : IsOpen {y : X | c < y.val.2.1} :=
      isOpen_lt continuous_const
        ((continuous_fst.comp continuous_snd).comp continuous_subtypeVal)
    have hxc : x ∈ closure ({y : X | c < y.val.2.1} ∩ RX n) :=
      hU.inter_closure ⟨by simp only [mem_ofPred_eq]; linarith, hx⟩
    have hK : IsClosed (PX n '' Icc 0 (1 / c)) :=
      (isCompact_Icc.image (continuous_PX n)).isClosed
    have hsub : {y : X | c < y.val.2.1} ∩ RX n ⊆ PX n '' Icc 0 (1 / c) := by
      rintro y ⟨hy, s, hs, rfl⟩
      have hs : 0 ≤ s := hs
      simp only [mem_ofPred_eq, PX_val n hs, P, hgt] at hy
      refine ⟨s, ⟨hs, ?_⟩, rfl⟩
      have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      rw [lt_div_iff₀ (by positivity)] at hy
      rw [le_div_iff₀ hc0]
      nlinarith
    obtain ⟨s, hs, rfl⟩ := closure_minimal hsub hK hxc
    exact ⟨s, hs.1, rfl⟩

/-- Every tail of a ray accumulates on the whole circle. -/
theorem SX_subset_closure_tail (n : ℕ) (s₀ : ℝ) : SX ⊆ closure (PX n '' Ici s₀) := by
  rintro _ ⟨θ, rfl⟩
  obtain ⟨x, hx⟩ := QuotientAddGroup.mk_surjective (θ - z n)
  set y := Int.fract x
  have hy0 : 0 ≤ y := Int.fract_nonneg x
  have hy1 : y ≤ 1 := (Int.fract_lt_one x).le
  have hθ : z n + ((y : ℝ) : Circ) = θ := by
    simp only [y, AddCircle.coe_fract]
    change z n + ((x : ℝ) : Circ) = θ
    rw [show ((x : ℝ) : Circ) = θ - z n from hx]
    abel
  rw [Metric.mem_closure_iff]
  intro ε hε
  set k : ℕ := ⌈max s₀ (1 / ε)⌉₊
  have hk : max s₀ (1 / ε) ≤ k := Nat.le_ceil _
  have hk1 : s₀ ≤ k := (le_max_left _ _).trans hk
  have hk2 : 1 / ε ≤ k := (le_max_right _ _).trans hk
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  have hs : 0 ≤ 2 * ((k : ℤ) : ℝ) + y := by push_cast; linarith
  refine ⟨PX n (2 * ((k : ℤ) : ℝ) + y), ⟨_, by rw [mem_Ici]; push_cast; linarith, rfl⟩, ?_⟩
  rw [dist_comm, dist_PX_σ n hs, tri_even k hy0 hy1, hθ, sub_self, norm_zero,
    max_eq_right (hgt_pos n hs).le]
  refine (hgt_le n hs).trans_lt ?_
  rw [div_lt_iff₀ (by linarith)]
  rw [div_le_iff₀ hε] at hk2
  push_cast
  nlinarith


/-! ### `X` is a metric continuum -/

/-- The circle is connected. -/
theorem isConnected_SX : IsConnected SX := by
  have : SX = range (σ ∘ ((↑) : ℝ → Circ)) := by
    rw [Set.range_comp, QuotientAddGroup.mk_surjective.range_eq, image_univ]; rfl
  rw [this]
  exact isConnected_range (continuous_σ.comp (AddCircle.continuous_mk' (1 : ℝ)))

/-- Each ray together with the circle is connected. -/
theorem isConnected_RX_union_SX (n : ℕ) : IsConnected (RX n ∪ SX) := by
  have hR : IsConnected (RX n) := isConnected_Ici.image _ (continuous_PX n).continuousOn
  exact hR.subset_closure subset_union_left
    (union_subset subset_closure (SX_subset_closure_tail n 0))

/-- `X` is a metric continuum. -/
theorem isMetricContinuum : IsMetricContinuum X := by
  refine ⟨⟨?_, inferInstance, ?_, inferInstance⟩, inferInstance⟩
  · refine nontrivial_of_ne (σ 0) (σ ((1 / 2 : ℝ) : Circ)) fun h => ?_
    have := congrArg (fun x => ‖θX x‖) h
    simp only [θX_σ, norm_zero] at this
    rw [(AddCircle.norm_coe_eq_abs_iff (1 : ℝ) one_ne_zero).2 (by norm_num)] at this
    norm_num at this
  · rw [connectedSpace_iff_univ]
    have : (univ : Set X) = ⋃ n, (RX n ∪ SX) := by
      refine (eq_univ_of_forall fun x => ?_).symm
      rcases mem_SX_or_RX x with h | ⟨n, h⟩
      · exact mem_iUnion.2 ⟨0, Or.inr h⟩
      · exact mem_iUnion.2 ⟨n, Or.inl h⟩
    rw [this]
    refine ⟨⟨σ 0, mem_iUnion.2 ⟨0, Or.inr ⟨0, rfl⟩⟩⟩, isPreconnected_iUnion
      ⟨σ 0, mem_iInter.2 fun n => Or.inr ⟨0, rfl⟩⟩ fun n => (isConnected_RX_union_SX n).2⟩

end TopologyByExample.OpenProblems.Solutions.IllanesContinuum
