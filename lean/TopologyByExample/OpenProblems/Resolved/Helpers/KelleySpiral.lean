/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import TopologyByExample.OpenProblems.Resolved.Helpers.WijsmanBaire
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.KelleySpiral`

Consolidated from 8 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: KelleySpiral/Defs.lean
section _Consolidated_001

/-!
# The doubled Charatonik spiral continuum: definitions

This file fixes the continuum used to answer the questions whether `X × [0, 1]` has the property
of Kelley, or is semi-Kelley, for every continuum `X` with the property of Kelley. The example is
that of E. Castañeda-Alvarado and I. Vidal-Escobar, *Property of being semi-Kelley for the
cartesian products and hyperspaces*, Comment. Math. Univ. Carolin. 58 (2017) 359–369, Example 2.1,
which doubles the continuum of J. J. Charatonik and W. J. Charatonik, *Property of Kelley for the
Cartesian products and hyperspaces*, Proc. Amer. Math. Soc. 136 (2008) 341–346, Theorem 1.

We work in the cylinder `E = 𝕋 × ℝ`, `𝕋 = ℝ/ℤ` (angles measured in turns), with points `(θ, s)`.
The first copy `Y` consists of
* the circle `R = {s = 0}` and the circles `R_n = {s = 1/n}`, `n ≥ 1`;
* the outer spiral `{(φ, 1/φ) : φ ≥ 1}` and the inner spiral `{(φ, -1/φ) : φ ≥ 1}`.
The outer spiral meets `R_n` in `q_n = (0, 1/n)`. The second copy is the mirror image of `Y` under
the isometric involution `τ (θ, s) = (θ, 4 - s)`, and the segment `Λ = {0} × [1, 3]` joins `q_1` to
`τ q_1`. The space `X` is `Y ∪ Λ ∪ τ Y`. Up to the map `(θ, s) ↦ (1 + s/2π) e^{2πiθ}` on the first
copy, this is the construction of the cited Example 2.1, with the joining arc taken straight.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

/-- The ambient cylinder `ℝ/ℤ × ℝ`. -/
abbrev E : Type := UnitAddCircle × ℝ

/-- Membership in the first copy `Y` (circles `s = 0`, `s = 1/n`, and the two spirals). -/
def InY (p : E) : Prop :=
  p.2 = 0 ∨
    (0 < p.2 ∧ p.2 ≤ 1 ∧ (p.1 = ((1 / p.2 : ℝ) : UnitAddCircle) ∨ ∃ n : ℕ, 1 / p.2 = n)) ∨
    (-1 ≤ p.2 ∧ p.2 < 0 ∧ p.1 = ((-1 / p.2 : ℝ) : UnitAddCircle))

/-- The isometric involution `τ (θ, s) = (θ, 4 - s)` of the cylinder. -/
def tau (p : E) : E := (p.1, 4 - p.2)

/-- Membership in the joining segment `Λ = {0} × [1, 3]`. -/
def InLam (p : E) : Prop := p.1 = 0 ∧ 1 ≤ p.2 ∧ p.2 ≤ 3

/-- The doubled spiral continuum as a subset of the cylinder. -/
def XSet : Set E := {p | InY p ∨ InLam p ∨ InY (tau p)}

/-- The doubled spiral continuum. -/
abbrev X : Type := XSet

/-- The radial coordinate `s` of a point of `X`. -/
def sc (p : X) : ℝ := p.val.2

/-- The angular coordinate `θ` of a point of `X`. -/
def ang (p : X) : UnitAddCircle := p.val.1

/-- The outer spiral, parametrized: `φ ↦ (φ, 1/φ)`. -/
def outer (φ : ℝ) : E := ((φ : UnitAddCircle), 1 / φ)

/-- The inner spiral, parametrized: `φ ↦ (φ, -1/φ)`. -/
def inner (φ : ℝ) : E := ((φ : UnitAddCircle), -1 / φ)

/-- The circle at height `c`, parametrized: `φ ↦ (φ, c)`. -/
def circ (c φ : ℝ) : E := ((φ : UnitAddCircle), c)

/-- The metric form of Kelley's condition at a point `x` of a subcontinuum `K`: points `y` near
`x` lie in closed connected sets `ε`-close to `K`. -/
def MetricKelleyAt {α : Type*} [PseudoMetricSpace α] (x : α) (K : Set α) : Prop :=
  ∀ ε > 0, ∃ δ > 0, ∀ y : α, dist x y < δ →
    ∃ L : Set α, IsClosed L ∧ IsConnected L ∧ y ∈ L ∧ CloseTo ε L K

end TopologyByExample.OpenProblems.Solutions.KelleySpiral

end
end _Consolidated_001

-- Source: KelleySpiral/Basic.lean
section _Consolidated_002

/-!
# The doubled Charatonik spiral continuum: basic facts

We show that the space `X` of `KelleySpiral.Defs` is a metric continuum and record the elementary
facts about it used later: which parametrized curves lie in `X`, the isometric involution `τ` of `X`
exchanging the two copies, and a description of the points of `X` near the circle `R` and in the
lower half of `X`.

* Closedness: the first copy `Y` is the band `|s| ≤ 1` minus an open set (for `s > 0` the points
  with `θ ≠ 1/s` and `1/s` not a natural number, for `s < 0` the points with `θ ≠ -1/s`); `Λ` is
  closed and the second copy is the preimage of `Y` under the continuous map `τ`. Being closed
  and bounded in `𝕋 × ℝ`, `X` is compact.
* Connectedness: each spiral is connected and has the circle `R` in its closure (the points at
  parameter `t + m`, `m → ∞`, tend to the point of `R` at angle `t`); the circle `R_n` meets the
  outer spiral at `q_n`, `Λ` meets it at `q_1`, and the second copy is the image of the first
  under `τ`.

This is the routine verification, stated in passing in the papers cited in `KelleySpiral.Defs`,
that the example is a continuum; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace Basic

/-- A natural number is zero on the unit circle `ℝ/ℤ`. -/
theorem natCast_coe (n : ℕ) : ((n : ℝ) : UnitAddCircle) = 0 := by
  have : ((n : ℝ) : UnitAddCircle) = ((n • (1 : ℝ) : ℝ) : UnitAddCircle) := by simp only [
      nsmul_eq_mul, mul_one]
  rw [this, AddCircle.coe_nsmul, AddCircle.coe_period, smul_zero]

/-- The real number `1` is zero on the unit circle `ℝ/ℤ`. -/
theorem one_coe : ((1 : ℝ) : UnitAddCircle) = 0 := AddCircle.coe_period 1

end Basic

open Basic

/-- The outer spiral lies in `X`. -/
theorem outer_mem {φ : ℝ} (h : 1 ≤ φ) : outer φ ∈ XSet := by
  have hφ : 0 < φ := by linarith
  refine Or.inl (Or.inr (Or.inl ⟨show 0 < 1 / φ by positivity, ?_, Or.inl ?_⟩))
  · simp only [outer]; exact (div_le_one hφ).2 h
  · simp only [outer, one_div, div_inv_eq_mul, one_mul]

/-- The inner spiral lies in `X`. -/
theorem inner_mem {φ : ℝ} (h : 1 ≤ φ) : inner φ ∈ XSet := by
  have hφ : 0 < φ := by linarith
  refine Or.inl (Or.inr (Or.inr ⟨?_, ?_, ?_⟩))
  · simp only [inner, neg_div]
    exact neg_le_neg ((div_le_one hφ).2 h)
  · change -1 / φ < 0
    rw [neg_div, neg_neg_iff_pos]; positivity
  · simp only [inner, neg_div, one_div, inv_neg, inv_inv, neg_neg]

/-- The limit circle `R = {s = 0}` lies in `X`. -/
theorem circ_zero_mem (φ : ℝ) : circ 0 φ ∈ XSet := Or.inl (Or.inl rfl)

/-- The circles `R_n = {s = 1/n}` lie in `X`. -/
theorem circ_inv_nat_mem {n : ℕ} (hn : 1 ≤ n) (φ : ℝ) : circ (1 / n) φ ∈ XSet := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have h0 : (0 : ℝ) < n := by linarith
  refine Or.inl (Or.inr (Or.inl ⟨show (0 : ℝ) < 1 / n by positivity, ?_,
    Or.inr ⟨n, by simp only [circ, one_div, div_inv_eq_mul, one_mul]⟩⟩))
  simp only [circ]; exact (div_le_one h0).2 hn'

/-- The joining segment `Λ` lies in `X`. -/
theorem lam_mem {s : ℝ} (h1 : 1 ≤ s) (h3 : s ≤ 3) : ((0 : UnitAddCircle), s) ∈ XSet :=
  Or.inr (Or.inl ⟨rfl, h1, h3⟩)

/-- `τ` is an involution. -/
theorem tau_tau (p : E) : tau (tau p) = p := by simp only [tau, sub_sub_cancel, Prod.mk.eta]

/-- `τ` maps `X` into itself. -/
theorem tau_mem {p : E} (hp : p ∈ XSet) : tau p ∈ XSet := by
  rcases hp with h | ⟨h1, h2, h3⟩ | h
  · exact Or.inr (Or.inr (by rwa [tau_tau]))
  · exact Or.inr (Or.inl ⟨h1, by simp [tau]; linarith, by simp [tau]; linarith⟩)
  · exact Or.inl h

/-- `τ` is an isometry of the cylinder. -/
theorem isometry_tau : Isometry tau := by
  refine Isometry.of_dist_eq fun p q => ?_
  simp only [tau, Prod.dist_eq, Real.dist_eq]
  congr 1
  rw [← abs_neg]; ring_nf

/-- τ restricted to X, an isometric involution. -/
def tauX : X ≃ᵢ X where
  toFun p := ⟨tau p.val, tau_mem p.property⟩
  invFun p := ⟨tau p.val, tau_mem p.property⟩
  left_inv p := Subtype.ext (tau_tau p.val)
  right_inv p := Subtype.ext (tau_tau p.val)
  isometry_toFun := fun p q => by
    simp only [Subtype.edist_mk_mk]; exact isometry_tau.edist_eq _ _

/-- The underlying point of `τ p`. -/
@[simp] theorem tauX_val (p : X) : (tauX p).val = tau p.val := rfl

/-- `τ` reflects the radial coordinate in `s = 2`. -/
@[simp] theorem sc_tauX (p : X) : sc (tauX p) = 4 - sc p := rfl

/-- `τ` preserves the angular coordinate. -/
@[simp] theorem ang_tauX (p : X) : ang (tauX p) = ang p := rfl

/-- The first copy lies in the band `|s| ≤ 1`. -/
theorem abs_sc_le_of_inY {p : E} (h : InY p) : |p.2| ≤ 1 := by
  rcases h with h | ⟨h0, h1, -⟩ | ⟨h0, h1, -⟩
  · simp only [h, abs_zero, zero_le_one]
  · rw [abs_of_pos h0]; exact h1
  · rw [abs_of_neg h1]; linarith

namespace Basic

/-- The open set removed from the band `|s| ≤ 1` to obtain the first copy. -/
def YGap : Set E :=
  {p | 0 < p.2 ∧ p.1 ≠ ((1 / p.2 : ℝ) : UnitAddCircle) ∧ 1 / p.2 ∉ range ((↑) : ℕ → ℝ)} ∪
    {p | p.2 < 0 ∧ p.1 ≠ ((-1 / p.2 : ℝ) : UnitAddCircle)}

/-- The removed set is open. -/
theorem isOpen_YGap : IsOpen YGap := by
  have hdiag : IsOpen {q : UnitAddCircle × UnitAddCircle | q.1 ≠ q.2} :=
    isClosed_diagonal.isOpen_compl
  have hpos : IsOpen {p : E | 0 < p.2} := isOpen_lt continuous_const continuous_snd
  have hneg : IsOpen {p : E | p.2 < 0} := isOpen_lt continuous_snd continuous_const
  have hinv : ContinuousOn (fun p : E => 1 / p.2) {p : E | 0 < p.2} :=
    continuousOn_const.div continuous_snd.continuousOn fun p hp => (ne_of_gt hp)
  have hinv' : ContinuousOn (fun p : E => -1 / p.2) {p : E | p.2 < 0} :=
    continuousOn_const.div continuous_snd.continuousOn fun p hp => (ne_of_lt hp)
  have h1 := ContinuousOn.isOpen_inter_preimage
    (continuous_fst.continuousOn.prodMk ((AddCircle.continuous_mk' 1).comp_continuousOn hinv))
    hpos hdiag
  have h2 := ContinuousOn.isOpen_inter_preimage hinv hpos
    Nat.isClosedEmbedding_coe_real.isClosed_range.isOpen_compl
  have h3 := ContinuousOn.isOpen_inter_preimage
    (continuous_fst.continuousOn.prodMk ((AddCircle.continuous_mk' 1).comp_continuousOn hinv'))
    hneg hdiag
  convert (h1.inter h2).union h3 using 1
  ext p
  simp only [YGap, mem_union, mem_inter_iff, mem_preimage, mem_compl_iff, mem_ofPred_eq]
  tauto

/-- The first copy is the band `|s| ≤ 1` minus the open set `YGap`. -/
theorem setOf_inY_eq : {p : E | InY p} = {p : E | |p.2| ≤ 1} \ YGap := by
  ext ⟨θ, s⟩
  change InY (θ, s) ↔ |s| ≤ 1 ∧ ¬ ((0 < s ∧ θ ≠ ((1 / s : ℝ) : UnitAddCircle) ∧
    1 / s ∉ range ((↑) : ℕ → ℝ)) ∨ (s < 0 ∧ θ ≠ ((-1 / s : ℝ) : UnitAddCircle)))
  unfold InY
  dsimp only
  rcases lt_trichotomy s 0 with hs | rfl | hs
  · rw [abs_of_neg hs]
    constructor
    · rintro (h | ⟨h, -⟩ | ⟨h1, -, h2⟩)
      · exact absurd h hs.ne
      · linarith
      · refine ⟨by linarith, ?_⟩
        rintro (⟨h, -⟩ | ⟨-, h⟩)
        · linarith
        · exact h h2
    · rintro ⟨h1, h2⟩
      refine Or.inr (Or.inr ⟨by linarith, hs, ?_⟩)
      by_contra h
      exact h2 (Or.inr ⟨hs, h⟩)
  · simp only [lt_self_iff_false, zero_le_one, div_zero, QuotientAddGroup.mk_zero, true_and,
      false_and, Left.neg_nonpos_iff, and_false, or_self, or_false, abs_zero, ne_eq, mem_range,
      Nat.cast_eq_zero, exists_eq, not_true_eq_false, and_self, not_false_eq_true]
  · rw [abs_of_pos hs]
    constructor
    · rintro (h | ⟨-, h1, h2⟩ | ⟨-, h, -⟩)
      · exact absurd h hs.ne'
      · refine ⟨h1, ?_⟩
        rintro (⟨-, h3, h4⟩ | ⟨h, -⟩)
        · rcases h2 with h2 | ⟨n, hn⟩
          · exact h3 h2
          · exact h4 ⟨n, hn.symm⟩
        · linarith
      · linarith
    · rintro ⟨h1, h2⟩
      refine Or.inr (Or.inl ⟨hs, h1, ?_⟩)
      by_contra h
      push Not at h
      exact h2 (Or.inl ⟨hs, h.1, fun ⟨n, hn⟩ => h.2 n hn.symm⟩)

/-- The first copy is closed in the cylinder. -/
theorem isClosed_setOf_inY : IsClosed {p : E | InY p} := by
  rw [setOf_inY_eq]
  exact (isClosed_le (continuous_abs.comp continuous_snd) continuous_const).sdiff isOpen_YGap

/-- `τ` is continuous. -/
theorem continuous_tau : Continuous tau := isometry_tau.continuous

end Basic

/-- `X` is closed in the cylinder. -/
theorem isClosed_XSet : IsClosed XSet := by
  change IsClosed ({p : E | InY p} ∪ ({p | InLam p} ∪ tau ⁻¹' {p | InY p}))
  refine isClosed_setOf_inY.union (IsClosed.union ?_ (isClosed_setOf_inY.preimage continuous_tau))
  have : {p : E | InLam p} = Prod.fst ⁻¹' {0} ∩ {p : E | 1 ≤ p.2} ∩ {p : E | p.2 ≤ 3} := by
    ext p
    simp only [InLam, mem_inter_iff, mem_preimage, mem_singleton_iff, mem_ofPred_eq, and_assoc]
  rw [this]
  exact ((isClosed_singleton.preimage continuous_fst).inter
    (isClosed_le continuous_const continuous_snd)).inter
    (isClosed_le continuous_snd continuous_const)

namespace Basic

/-- `X` lies in the band `-1 ≤ s ≤ 5`. -/
theorem XSet_subset : XSet ⊆ univ ×ˢ Icc (-1 : ℝ) 5 := by
  rintro p (h | ⟨-, h1, h3⟩ | h)
  · have := abs_le.1 (abs_sc_le_of_inY h)
    exact ⟨trivial, by linarith, by linarith⟩
  · exact ⟨trivial, by linarith, by linarith⟩
  · have := abs_le.1 (abs_sc_le_of_inY h)
    simp only [tau] at this
    exact ⟨trivial, by linarith, by linarith⟩

end Basic

/-- `X` is compact. -/
theorem isCompact_XSet : IsCompact XSet :=
  (isCompact_univ.prod isCompact_Icc).of_isClosed_subset isClosed_XSet XSet_subset

instance : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_XSet

namespace Basic

/-- Shifting the outer spiral parameter by a whole number of turns. -/
theorem outer_eq_add_nat (t : ℝ) (m : ℕ) : outer (t + m) = ((t : UnitAddCircle), 1 / (t + m)) := by
  simp only [outer, QuotientAddGroup.mk_add, natCast_coe, add_zero, one_div]

/-- Shifting the inner spiral parameter by a whole number of turns. -/
theorem inner_eq_add_nat (t : ℝ) (m : ℕ) :
    inner (t + m) = ((t : UnitAddCircle), -(1 / (t + m))) := by
  simp only [inner, QuotientAddGroup.mk_add, natCast_coe, add_zero, neg_div, one_div]

/-- `t + m → ∞` as `m → ∞`. -/
theorem tendsto_add_nat (t : ℝ) : Tendsto (fun m : ℕ => t + (m : ℝ)) atTop atTop :=
  tendsto_atTop_add_const_left _ _ tendsto_natCast_atTop_atTop

/-- `1 / (t + m) → 0` as `m → ∞`. -/
theorem tendsto_inv_add_nat (t : ℝ) : Tendsto (fun m : ℕ => 1 / (t + (m : ℝ))) atTop (𝓝 0) := by
  simp only [one_div]; exact tendsto_inv_atTop_zero.comp (tendsto_add_nat t)

/-- `φ ↦ 1 / φ` is continuous on `[1, ∞)`. -/
theorem continuousOn_coe_div : ContinuousOn (fun φ : ℝ => 1 / φ) (Ici 1) :=
  continuousOn_const.div continuousOn_id fun x hx => by
    simp only [mem_Ici] at hx; linarith

/-- The parametrization of the outer spiral is continuous. -/
theorem continuousOn_outer : ContinuousOn outer (Ici 1) :=
  (AddCircle.continuous_mk' 1).continuousOn.prodMk continuousOn_coe_div

/-- The parametrization of the inner spiral is continuous. -/
theorem continuousOn_inner : ContinuousOn inner (Ici 1) := by
  have : inner = fun φ : ℝ => ((φ : UnitAddCircle), -(1 / φ)) := by
    ext φ <;> simp [inner, neg_div]
  rw [this]
  exact (AddCircle.continuous_mk' 1).continuousOn.prodMk continuousOn_coe_div.neg

/-- The circle `R` lies in the closure of the outer spiral. -/
theorem range_circ_zero_subset_closure_outer : range (circ 0) ⊆ closure (outer '' Ici 1) := by
  rintro _ ⟨t, rfl⟩
  have ht : Tendsto (fun m : ℕ => outer (t + m)) atTop (𝓝 (circ 0 t)) := by
    simp only [outer_eq_add_nat]
    exact tendsto_const_nhds.prodMk_nhds (tendsto_inv_add_nat t)
  refine mem_closure_of_tendsto ht ?_
  · filter_upwards [(tendsto_add_nat t).eventually (eventually_ge_atTop 1)] with m hm
    exact mem_image_of_mem _ hm

/-- The circle `R` lies in the closure of the inner spiral. -/
theorem range_circ_zero_subset_closure_inner : range (circ 0) ⊆ closure (inner '' Ici 1) := by
  rintro _ ⟨t, rfl⟩
  have ht : Tendsto (fun m : ℕ => inner (t + m)) atTop (𝓝 (circ 0 t)) := by
    simp only [inner_eq_add_nat]
    have := (tendsto_inv_add_nat t).neg
    rw [neg_zero] at this
    exact tendsto_const_nhds.prodMk_nhds this
  refine mem_closure_of_tendsto ht ?_
  · filter_upwards [(tendsto_add_nat t).eventually (eventually_ge_atTop 1)] with m hm
    exact mem_image_of_mem _ hm

/-- The joining segment as a set. -/
def lamSet : Set E := (fun s : ℝ => ((0 : UnitAddCircle), s)) '' Icc 1 3

/-- The two spirals, the circle `R` and the segment `Λ`. -/
def coreSet : Set E := (outer '' Ici 1 ∪ range (circ 0)) ∪ (inner '' Ici 1 ∪ range (circ 0)) ∪
  lamSet

/-- The first copy together with `Λ`. -/
def halfSet : Set E := ⋃ m : ℕ, coreSet ∪ range (circ (1 / ((m : ℝ) + 1)))

/-- The outer spiral starts at `q_1 = (0, 1)`. -/
theorem outer_one : outer 1 = ((0 : UnitAddCircle), 1) := by simp only [outer, one_coe, ne_eq,
    one_ne_zero, not_false_eq_true, div_self]

/-- The spirals, `R` and `Λ` form a connected set. -/
theorem isPreconnected_coreSet : IsPreconnected coreSet := by
  have ho : IsPreconnected (outer '' Ici 1 ∪ range (circ 0)) :=
    (isPreconnected_Ici.image _ continuousOn_outer).subset_closure subset_union_left
      (union_subset subset_closure range_circ_zero_subset_closure_outer)
  have hi : IsPreconnected (inner '' Ici 1 ∪ range (circ 0)) :=
    (isPreconnected_Ici.image _ continuousOn_inner).subset_closure subset_union_left
      (union_subset subset_closure range_circ_zero_subset_closure_inner)
  have hl : IsPreconnected lamSet :=
    isPreconnected_Icc.image _ (continuous_const.prodMk continuous_id).continuousOn
  have hoi := ho.union (circ 0 0) (Or.inr ⟨0, rfl⟩) (Or.inr ⟨0, rfl⟩) hi
  refine hoi.union ((0 : UnitAddCircle), 1) ?_
    (show ((0 : UnitAddCircle), (1 : ℝ)) ∈ lamSet from ⟨1, ⟨le_rfl, by norm_num⟩, rfl⟩) hl
  exact Or.inl (Or.inl ⟨1, (mem_Ici.2 le_rfl), outer_one⟩)

/-- `q_1 = (0, 1)` lies in the core set. -/
theorem mem_coreSet_one : ((0 : UnitAddCircle), (1 : ℝ)) ∈ coreSet :=
  Or.inl (Or.inl (Or.inl ⟨1, (mem_Ici.2 le_rfl), outer_one⟩))

/-- The core set lies in the first copy with `Λ`. -/
theorem coreSet_subset_halfSet : coreSet ⊆ halfSet := fun _ hp =>
  mem_iUnion.2 ⟨0, Or.inl hp⟩

/-- The first copy together with `Λ` is connected. -/
theorem isPreconnected_halfSet : IsPreconnected halfSet := by
  refine isPreconnected_iUnion ⟨((0 : UnitAddCircle), (1 : ℝ)),
    mem_iInter.2 fun m => Or.inl mem_coreSet_one⟩ fun m => ?_
  refine isPreconnected_coreSet.union (outer ((m : ℝ) + 1)) ?_ ⟨(m : ℝ) + 1, ?_⟩
    (isPreconnected_range ((AddCircle.continuous_mk' 1).prodMk continuous_const))
  · exact Or.inl (Or.inl (Or.inl ⟨(m : ℝ) + 1, by simp, rfl⟩))
  · simp only [circ, AddSubgroup.mem_zmultiples, QuotientAddGroup.mk_add_of_mem, one_div, outer]

/-- `τ q_1 = (0, 3)`. -/
theorem tau_one : tau ((0 : UnitAddCircle), 1) = ((0 : UnitAddCircle), 3) := by
  simp only [tau, Prod.mk.injEq, true_and]; norm_num

/-- The first copy with `Λ`, together with its mirror image, is connected. -/
theorem isPreconnected_halfSet_union : IsPreconnected (halfSet ∪ tau '' halfSet) := by
  refine isPreconnected_halfSet.union ((0 : UnitAddCircle), 3) ?_ ?_
    (isPreconnected_halfSet.image _ continuous_tau.continuousOn)
  · exact coreSet_subset_halfSet (Or.inr ⟨3, ⟨by norm_num, le_rfl⟩, rfl⟩)
  · exact ⟨_, coreSet_subset_halfSet mem_coreSet_one, tau_one⟩

/-- The first copy with `Λ` lies in `X`. -/
theorem halfSet_subset_XSet : halfSet ⊆ XSet := by
  intro p hp
  obtain ⟨m, hm⟩ := mem_iUnion.1 hp
  rcases hm with (((⟨φ, hφ, rfl⟩ | ⟨φ, rfl⟩) | (⟨φ, hφ, rfl⟩ | ⟨φ, rfl⟩)) | ⟨s, ⟨h1, h3⟩, rfl⟩) |
    ⟨φ, rfl⟩
  · exact outer_mem hφ
  · exact circ_zero_mem φ
  · exact inner_mem hφ
  · exact circ_zero_mem φ
  · exact lam_mem h1 h3
  · have := circ_inv_nat_mem (n := m + 1) (by omega) φ
    simpa only [one_div, Nat.cast_add, Nat.cast_one] using this

/-- Every point of the first copy lies in `halfSet`. -/
theorem mem_halfSet_of_inY {p : E} (h : InY p) : p ∈ halfSet := by
  obtain ⟨θ, s⟩ := p
  obtain ⟨φ, rfl⟩ := QuotientAddGroup.mk_surjective θ
  rcases h with h | ⟨hs, h1, h | ⟨n, hn⟩⟩ | ⟨h1, hs, h⟩
  · dsimp only at h; subst h
    exact coreSet_subset_halfSet (Or.inl (Or.inl (Or.inr ⟨φ, rfl⟩)))
  · dsimp only at hs h1 h
    refine coreSet_subset_halfSet (Or.inl (Or.inl (Or.inl ⟨1 / s, ?_, ?_⟩)))
    · exact one_le_one_div hs h1
    · simp only [outer, one_div_one_div]; rw [h]
  · dsimp only at hs h1 hn
    have hn1 : 1 ≤ (n : ℝ) := by rw [← hn]; exact one_le_one_div hs h1
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := Nat.exists_eq_succ_of_ne_zero (by
      rintro rfl; norm_num at hn1)
    refine mem_iUnion.2 ⟨k, Or.inr ⟨φ, ?_⟩⟩
    have : s = 1 / ((k : ℝ) + 1) := by rw [← Nat.cast_succ, ← hn, one_div_one_div]
    simp only [circ, one_div, this]
  · dsimp only at hs h1 h
    refine coreSet_subset_halfSet (Or.inl (Or.inr (Or.inl ⟨-1 / s, ?_, ?_⟩)))
    · rw [mem_Ici, le_div_iff_of_neg hs]; linarith
    · simp only [inner]; rw [h]; congr 1; field_simp

/-- `X` is the first copy with `Λ` together with its mirror image. -/
theorem XSet_eq : XSet = halfSet ∪ tau '' halfSet := by
  refine Subset.antisymm ?_ (union_subset halfSet_subset_XSet ?_)
  · rintro p (h | ⟨h0, h1, h3⟩ | h)
    · exact Or.inl (mem_halfSet_of_inY h)
    · obtain ⟨θ, s⟩ := p
      dsimp only at h0 h1 h3; subst h0
      exact Or.inl (coreSet_subset_halfSet (Or.inr ⟨s, ⟨h1, h3⟩, rfl⟩))
    · exact Or.inr ⟨tau p, mem_halfSet_of_inY h, tau_tau p⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact tau_mem (halfSet_subset_XSet hp)

/-- `X` is connected. -/
theorem isConnected_XSet : IsConnected XSet := by
  rw [XSet_eq]
  exact ⟨⟨_, Or.inl (coreSet_subset_halfSet mem_coreSet_one)⟩, isPreconnected_halfSet_union⟩

end Basic

instance : ConnectedSpace X := isConnected_iff_connectedSpace.1 isConnected_XSet

instance : Nontrivial X :=
  ⟨⟨⟨_, circ_zero_mem 0⟩, ⟨_, lam_mem (le_refl 1) (by norm_num)⟩, by
    intro h; have := congrArg (fun p : X => p.val.2) h; simp [circ] at this⟩⟩

/-- `X` is a metric continuum. -/
theorem isMetricContinuum_X : TopologyByExample.OpenProblems.IsMetricContinuum X :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-- Points of X with |s| < 1 lie on R, a circle R_n, or one of the spirals. -/
theorem cases_of_abs_sc_lt_one (p : X) (h : |sc p| < 1) :
    sc p = 0 ∨ (∃ n : ℕ, 2 ≤ n ∧ sc p = 1 / n) ∨ (∃ φ : ℝ, 1 < φ ∧ p.val = outer φ) ∨
      (∃ φ : ℝ, 1 < φ ∧ p.val = inner φ) := by
  obtain ⟨⟨θ, s⟩, hp⟩ := p
  simp only [sc] at h ⊢
  have hlt := abs_lt.1 h
  rcases hp with hY | ⟨-, h1, -⟩ | hY
  · rcases hY with h0 | ⟨hs, -, hθ | ⟨n, hn⟩⟩ | ⟨-, hs, hθ⟩
    · exact Or.inl h0
    · refine Or.inr (Or.inr (Or.inl ⟨1 / s, ?_, ?_⟩))
      · dsimp only at hs ⊢; rw [lt_div_iff₀ hs]; linarith
      · dsimp only at hθ; simp only [outer, one_div_one_div]; rw [hθ]
    · dsimp only at hs hn ⊢
      have h1n : (1 : ℝ) < n := by rw [← hn, lt_div_iff₀ hs]; linarith
      refine Or.inr (Or.inl ⟨n, by exact_mod_cast h1n, ?_⟩)
      rw [← hn, one_div_one_div]
    · refine Or.inr (Or.inr (Or.inr ⟨-1 / s, ?_, ?_⟩))
      · dsimp only at hs ⊢; rw [lt_div_iff_of_neg hs]; linarith
      · dsimp only at hθ hs; simp only [inner]; rw [hθ]; congr 1; field_simp
  · dsimp only at h1; linarith
  · have := abs_le.1 (abs_sc_le_of_inY hY); simp only [tau] at this; linarith

/-- Points of X with s ≤ 2 lie in the first copy or on the lower half of Λ. -/
theorem inY_or_lam_of_sc_le_two (p : X) (h : sc p ≤ 2) :
    InY p.val ∨ (InLam p.val ∧ sc p ≤ 2) := by
  rcases p.property with hY | hL | hY
  · exact Or.inl hY
  · exact Or.inr ⟨hL, h⟩
  · have := abs_le.1 (abs_sc_le_of_inY hY); simp only [tau, sc] at this h; linarith

end TopologyByExample.OpenProblems.Solutions.KelleySpiral

end
end _Consolidated_002

-- Source: KelleySpiral/Cut.lean
section _Consolidated_003

/-!
# The cut lemma for the circle `R`

A closed preconnected subset `K` of the doubled spiral continuum `X` that meets the circle
`R = {s = 0}` but does not contain all of it lies inside `R`. The proofs of the property of
Kelley in the cited papers (Charatonik and Charatonik 2008; Castañeda-Alvarado and Vidal-Escobar
2017) treat points of `R` in the two cases `R ⊆ K` and `K ⊊ R`; this lemma is what reduces our
proof to the same two cases. The argument here is our own, and is not claimed as new.

The argument: pick a point `p ∈ R ∖ K` and a ball of radius `r` around it missing `K`, and an angle
`w` close to the angle of `p` whose lifts are not integers. For each large integer `k` with
`c = 1/(w + k)` small, the only points of `X` at height `s = c` or `s = -c` lie on the two spirals
at the angle `w` (the circles `R_n` sit at heights `1/n`, which `c` is not), so they lie in the
ball, hence outside `K`. The set `s(K)` of heights is a preconnected subset of `ℝ` containing `0`
and missing `±c` for arbitrarily small `c`, so it is `{0}`.

This file also collects small facts about the circle `ℝ/ℤ` and the classification of the points of
`X` with `|s| < 1` used in the companion file on Kelley's condition at points of `R`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace Cut

/-- The height coordinate is continuous. -/
lemma continuous_sc : Continuous sc := continuous_snd.comp continuous_subtypeVal

/-- The angle coordinate is continuous. -/
lemma continuous_ang : Continuous ang := continuous_fst.comp continuous_subtypeVal

/-- Adding an integer does not change a point of the circle. -/
lemma coe_add_int (t : ℝ) (k : ℤ) : ((t + k : ℝ) : UnitAddCircle) = t := by
  simp only [AddSubgroup.intCast_mem_zmultiples_one, QuotientAddGroup.mk_add_of_mem]

/-- The distance on the circle is at most the distance of any lifts. -/
lemma dist_coe_le (a b : ℝ) : dist (a : UnitAddCircle) (b : UnitAddCircle) ≤ |a - b| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq]
  simpa only [Int.cast_zero, sub_zero] using round_le (a - b) 0

/-- Two points of the circle at distance `< δ` have lifts differing by an integer up to `δ`. -/
lemma exists_int_of_dist_lt {a b δ : ℝ} (h : dist (a : UnitAddCircle) (b : UnitAddCircle) < δ) :
    ∃ k : ℤ, |a - k - b| < δ := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq] at h
  exact ⟨round (a - b), by rwa [sub_right_comm]⟩

/-- Distance in `X` in coordinates. -/
lemma dist_X_eq (p q : X) :
    dist p q = max (dist p.val.1 q.val.1) (dist p.val.2 q.val.2) := by
  rw [Subtype.dist_eq, Prod.dist_eq]

/-- The heights of two points of `X` differ by at most their distance. -/
lemma abs_sc_sub_le_dist (p q : X) : |sc p - sc q| ≤ dist p q := by
  rw [dist_X_eq, ← Real.dist_eq]
  exact le_max_right _ _

/-- A point of `X` with `|s| < 1` lies in the first copy `Y`. -/
lemma inY_of_abs_lt {p : X} (h : |sc p| < 1) : InY p.val := by
  have hs := abs_lt.mp h
  simp only [sc] at hs
  rcases (p.property : InY p.val ∨ InLam p.val ∨ InY (tau p.val)) with hY | hL | hT
  · exact hY
  · exact absurd hL.2.1 (by linarith)
  · exfalso
    simp only [InY, tau] at hT
    rcases hT with h0 | ⟨_, h1, _⟩ | ⟨_, h2, _⟩ <;> linarith

/-- Points of `X` at height `±1/(w + k)`, with `w` not an integer, lie at the angle `w`. -/
lemma ang_eq_of_abs_sc {w : ℝ} (hw : ∀ n : ℤ, w ≠ n) {k : ℤ} (hk : 1 < w + k) {z : X}
    (hz : |sc z| = 1 / (w + k)) : ang z = (w : UnitAddCircle) := by
  have hpos : 0 < w + k := by linarith
  have hc1 : 1 / (w + k) < 1 := by rw [div_lt_one hpos]; exact hk
  have hc0 : 0 < 1 / (w + k) := by positivity
  have hY := inY_of_abs_lt (p := z) (by rw [hz]; exact hc1)
  simp only [sc] at hz
  rcases hY with h0 | ⟨hs0, _, hθ | ⟨n, hn⟩⟩ | ⟨_, hs0, hθ⟩
  · rw [h0, abs_zero] at hz; linarith
  · rw [abs_of_pos hs0] at hz
    have : 1 / z.val.2 = w + k := by rw [hz]; field_simp
    simp only [ang, hθ, this, coe_add_int]
  · exfalso
    rw [abs_of_pos hs0] at hz
    have : 1 / z.val.2 = w + k := by rw [hz]; field_simp
    rw [this] at hn
    exact hw (n - k) (by push_cast; linarith)
  · rw [abs_of_neg hs0] at hz
    have : -1 / z.val.2 = w + k := by
      rw [div_eq_iff hs0.ne, ← neg_eq_iff_eq_neg.mpr hz.symm]; field_simp
    simp only [ang, hθ, this, coe_add_int]

/-- Near any real number there is a real number that is not an integer. -/
lemma exists_not_int_near (t : ℝ) {r : ℝ} (hr : 0 < r) :
    ∃ w : ℝ, (∀ n : ℤ, w ≠ n) ∧ |w - t| < r := by
  by_cases ht : ∃ m : ℤ, t = m
  · obtain ⟨m, rfl⟩ := ht
    set d := min r 1 / 2 with hd
    have hd0 : 0 < d := by positivity
    have hd1 : d < 1 := by
      have : min r 1 ≤ 1 := min_le_right _ _
      linarith
    have hdr : d < r := by
      have : min r 1 ≤ r := min_le_left _ _
      linarith
    refine ⟨m + d, fun n hn => ?_, by rw [add_sub_cancel_left, abs_of_pos hd0]; exact hdr⟩
    have h1 : ((0 : ℤ) : ℝ) < ((n - m : ℤ) : ℝ) := by push_cast; linarith
    have h2 : ((n - m : ℤ) : ℝ) < ((1 : ℤ) : ℝ) := by push_cast; linarith
    have h1' := Int.cast_lt.mp h1
    have h2' := Int.cast_lt.mp h2
    omega
  · push Not at ht
    exact ⟨t, ht, by rw [sub_self, abs_zero]; exact hr⟩

/-- For `w` and positive `r`, `u`, there is an integer `k` with `1 < w + k` and
`1/(w + k) < min r u`. -/
lemma exists_int_small (w : ℝ) {r u : ℝ} (hr : 0 < r) (hu : 0 < u) :
    ∃ k : ℤ, 1 < w + k ∧ 1 / (w + k) < r ∧ 1 / (w + k) < u := by
  obtain ⟨k, hk⟩ := exists_int_gt (1 / r + 1 / u + 1 + |w|)
  have hw := neg_abs_le w
  have h1r : 0 < 1 / r := by positivity
  have h1u : 0 < 1 / u := by positivity
  have hpos : 0 < w + k := by linarith
  refine ⟨k, by linarith, ?_, ?_⟩
  · rw [div_lt_iff₀ hpos]
    calc (1 : ℝ) = r * (1 / r) := by field_simp
      _ < r * (w + k) := by gcongr; linarith
  · rw [div_lt_iff₀ hpos]
    calc (1 : ℝ) = u * (1 / u) := by field_simp
      _ < u * (w + k) := by gcongr; linarith

end Cut

open Cut in
/-- Lemma C (the cut lemma): a closed preconnected subset of `X` meeting the circle `R` and not
containing all of it lies inside `R`. -/
theorem subset_R_of_not_R_subset {K : Set X} (hKc : IsClosed K) (hK : IsPreconnected K)
    {x : X} (hx : x ∈ K) (hx0 : sc x = 0) (hR : ¬ {p : X | sc p = 0} ⊆ K) :
    K ⊆ {p : X | sc p = 0} := by
  obtain ⟨p, hp0, hpK⟩ := Set.not_subset.mp hR
  have hp0 : sc p = 0 := hp0
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hKc.isOpen_compl p hpK
  obtain ⟨t₀, ht₀⟩ := QuotientAddGroup.mk_surjective (ang p)
  obtain ⟨w, hw, hwt⟩ := exists_not_int_near t₀ hr
  -- points of `X` at height `±1/(w + k)` with `1/(w + k) < r` are in the ball, so not in `K`
  have key : ∀ z : X, ∀ k : ℤ, 1 < w + k → 1 / (w + k) < r → |sc z| = 1 / (w + k) →
      z ∉ K := by
    intro z k hk hkr hz hzK
    apply hball _ hzK
    rw [mem_ball, dist_X_eq]
    have hang := ang_eq_of_abs_sc hw hk hz
    simp only [ang] at hang
    rw [hang, show p.val.1 = ang p from rfl, ← ht₀]
    refine max_lt (lt_of_le_of_lt (dist_coe_le _ _) hwt) ?_
    rw [Real.dist_eq, show p.val.2 = sc p from rfl, hp0, sub_zero]
    exact hz ▸ hkr
  have hpc : IsPreconnected (sc '' K) := hK.image _ continuous_sc.continuousOn
  intro z hz
  change sc z = 0
  by_contra hne
  have habs : 0 < |sc z| := abs_pos.mpr hne
  obtain ⟨k, hk1, hkr, hku⟩ := exists_int_small w hr habs
  have hc0 : 0 < 1 / (w + k) := by
    have : 0 < w + k := by linarith
    positivity
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · rw [abs_of_neg hneg] at hku
    obtain ⟨z', hz'K, hz'⟩ : -(1 / (w + k)) ∈ sc '' K :=
      hpc.Icc_subset (mem_image_of_mem sc hz) (mem_image_of_mem sc hx)
        ⟨by linarith, by rw [hx0]; linarith⟩
    exact key z' k hk1 hkr (by rw [hz', abs_neg, abs_of_pos hc0]) hz'K
  · rw [abs_of_pos hpos] at hku
    obtain ⟨z', hz'K, hz'⟩ : 1 / (w + k) ∈ sc '' K :=
      hpc.Icc_subset (mem_image_of_mem sc hx) (mem_image_of_mem sc hz)
        ⟨by rw [hx0]; linarith, by linarith⟩
    exact key z' k hk1 hkr (by rw [hz', abs_of_pos hc0]) hz'K

end TopologyByExample.OpenProblems.Solutions.KelleySpiral

end
end _Consolidated_003

-- Source: KelleySpiral/Hyper.lean
section _Consolidated_004

/-!
# A metric criterion for the property of Kelley

`hasPropertyOfKelley_of_metricKelleyAt`: for a compact metric continuum, the metric form
`MetricKelleyAt` of Kelley's condition at every point of every subcontinuum (points near `x` lie
in subcontinua `ε`-close to `K`) gives `HasPropertyOfKelley`, which is stated with Vietoris
neighbourhoods. This is the direction of the standard comparison that is needed to show that a
continuum has the property; it follows from `exists_closeTo_mem`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

variable {α : Type*} [MetricSpace α]

/-- The metric form of Kelley's condition at every point of every subcontinuum gives the
property of Kelley. -/
theorem hasPropertyOfKelley_of_metricKelleyAt [CompactSpace α] (hX : IsContinuum α)
    (h : ∀ (x : α) (K : Set α), IsClosed K → IsConnected K → x ∈ K → MetricKelleyAt x K) :
    HasPropertyOfKelley α := by
  refine ⟨hX, fun x K hxK 𝒰 h𝒰 hK𝒰 => ?_⟩
  obtain ⟨𝒰', h𝒰', rfl⟩ := isOpen_induced_iff.1 h𝒰
  obtain ⟨ε, hε, hε𝒰⟩ := exists_closeTo_mem h𝒰' K.val.property.1.isCompact hK𝒰
  obtain ⟨δ, hδ, hδL⟩ := h x K.val.val K.val.property.1 K.property hxK ε hε
  refine ⟨ball x δ, isOpen_ball, mem_ball_self hδ, fun y hy => ?_⟩
  obtain ⟨L, hLc, hLconn, hyL, hLK⟩ := hδL y (by rw [dist_comm]; exact hy)
  exact ⟨⟨⟨L, hLc, hLconn.nonempty⟩, hLconn⟩, hε𝒰 _ hLK, hyL⟩

end TopologyByExample.OpenProblems.Solutions.KelleySpiral

end
end _Consolidated_004

-- Source: KelleySpiral/LocConn.lean
section _Consolidated_005

/-!
# The doubled spiral continuum is connected im kleinen off the limit circles

Let `x` be a point of the continuum `X` of `KelleySpiral.Defs` whose radial coordinate `s` satisfies
`s ≠ 0` and `s ≤ 2`, so that `x` lies in the first copy off the limit circle `R`, or on the lower
half of the joining segment `Λ`. We show that `X` is connected im kleinen at `x`: every point `y`
close enough to `x` lies, together with `x`, in a compact connected subset of `X` contained in a
prescribed ball about `x`. As a consequence, the metric form of Kelley's condition holds at `x`
for every subcontinuum `K ∋ x`, with the witness `K ∪ C`.

This is the easy case of the proof that `X` has the property of Kelley, in the papers of
J. J. Charatonik and W. J. Charatonik, *Property of Kelley for the Cartesian products and
hyperspaces*, Proc. Amer. Math. Soc. 136 (2008) 341–346, Theorem 1, and of E. Castañeda-Alvarado
and I. Vidal-Escobar, *Property of being semi-Kelley for the cartesian products and hyperspaces*,
Comment. Math. Univ. Carolin. 58 (2017) 359–369, Theorem 2.2 (1), where it is handled by local
connectedness of `X` at such points. The argument written out here is ours and is not claimed as
new.

Near `x`, the space `X` is covered by at most three pieces through `x`, each the image of an
interval under a parametrization: the inner spiral (parameter `-1/s`), the outer spiral
(parameter `1/s`), a circle `R_n` (parameter a lift of the angle) and the segment `Λ` (parameter
`s`). A point `y` of `X` near `x` lies on one of these pieces with parameter near that of `x`, and
the image of the parameter interval between them is the required small continuum. Points of `X`
of other kinds are excluded near `x`: the outer spiral approaches `R_n` only near its junction
point `q_n`, the circles `R_m` have isolated radii, and `Λ` lies on the angle `0`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace LocConn

/-- `x` and `y` lie in a compact connected subset of `X` inside the ball of radius `ε` about
`x`. -/
def SmallConn (x y : X) (ε : ℝ) : Prop :=
  ∃ C : Set X, IsCompact C ∧ IsConnected C ∧ x ∈ C ∧ y ∈ C ∧ C ⊆ ball x ε

/-- The distance in `X` controls the distances of the two coordinates. -/
theorem dist_lt {x y : X} {δ : ℝ} (h : dist x y < δ) :
    dist (ang x) (ang y) < δ ∧ |sc x - sc y| < δ := by
  have e : dist x y = max (dist (ang x) (ang y)) (dist (sc x) (sc y)) := by
    rw [Subtype.dist_eq, Prod.dist_eq]; rfl
  rw [e, max_lt_iff, Real.dist_eq] at h
  exact h

/-- Points of the second copy have radial coordinate at least `3`. -/
theorem three_le_of_inY_tau {p : E} (h : InY (tau p)) : 3 ≤ p.2 := by
  unfold InY tau at h
  rcases h with h | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩ <;> dsimp only at * <;> linarith

/-- Points of the first copy have radial coordinate at most `1`. -/
theorem le_one_of_inY {p : E} (h : InY p) : p.2 ≤ 1 := by
  rcases h with h | ⟨-, h, -⟩ | ⟨-, h, -⟩ <;> linarith

/-- On the unit circle, the distance of two angles is at most the distance of their lifts. -/
theorem dist_coe_le (a b : ℝ) : dist (a : UnitAddCircle) (b : UnitAddCircle) ≤ |a - b| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq]
  simpa only [Int.cast_zero, sub_zero] using round_le (a - b) 0

/-- Every angle has a lift whose distance from a given real number is the distance of the
angles. -/
theorem exists_lift (θ : UnitAddCircle) (a : ℝ) :
    ∃ t : ℝ, (t : UnitAddCircle) = θ ∧ |t - a| = dist θ (a : UnitAddCircle) := by
  obtain ⟨u, hu⟩ := QuotientAddGroup.mk_surjective (θ - (a : UnitAddCircle))
  have hu' : (u : UnitAddCircle) = θ - (a : UnitAddCircle) := hu
  have h0 : (((round u : ℤ) : ℝ) : UnitAddCircle) = 0 :=
    (AddCircle.coe_eq_zero_iff 1).2 ⟨round u, by simp only [zsmul_eq_mul, mul_one]⟩
  refine ⟨a + (u - round u), ?_, ?_⟩
  · rw [AddCircle.coe_add, AddCircle.coe_sub, h0, sub_zero, hu', add_sub_cancel]
  · rw [dist_eq_norm, ← hu', UnitAddCircle.norm_eq, add_sub_cancel_left]

/-- An image of an interval lying in `X` yields small connected sets: if `x = γ tₓ`, then for
`t` near `tₓ` the point `γ t` lies with `x` in a small compact connected subset of `X`. -/
theorem piece {γ : ℝ → E} {J : Set ℝ} (hγ : ContinuousOn γ J) (hJ : J.OrdConnected)
    (hX : ∀ t ∈ J, γ t ∈ XSet) {x : X} {tx : ℝ} (htx : tx ∈ J) (hx : x.val = γ tx)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ η > 0, ∀ t ∈ J, |t - tx| < η → ∀ y : X, y.val = γ t → SmallConn x y ε := by
  obtain ⟨η, hη, h⟩ := Metric.continuousWithinAt_iff.mp (hγ tx htx) ε hε
  refine ⟨η, hη, fun t ht hlt y hy => ?_⟩
  have hsJ : uIcc tx t ⊆ J := hJ.uIcc_subset htx ht
  have himg : Subtype.val '' (Subtype.val ⁻¹' (γ '' uIcc tx t) : Set X) = γ '' uIcc tx t := by
    rw [Subtype.image_preimage_coe]
    refine inter_eq_right.mpr ?_
    rintro _ ⟨u, hu, rfl⟩
    exact hX u (hsJ hu)
  have hcont : ContinuousOn γ (uIcc tx t) := hγ.mono hsJ
  have hxC : x ∈ (Subtype.val ⁻¹' (γ '' uIcc tx t) : Set X) := ⟨tx, left_mem_uIcc, hx.symm⟩
  refine ⟨Subtype.val ⁻¹' (γ '' uIcc tx t), ?_, ⟨⟨x, hxC⟩, ?_⟩, hxC,
    ⟨t, right_mem_uIcc, hy.symm⟩, ?_⟩
  · rw [Topology.IsInducing.subtypeVal.isCompact_iff, himg]
    exact isCompact_uIcc.image_of_continuousOn hcont
  · rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, himg]
    exact isPreconnected_uIcc.image _ hcont
  · rintro z ⟨u, hu, hz⟩
    rw [mem_ball, Subtype.dist_eq, ← hz, hx]
    exact h (hsJ hu) (by rw [Real.dist_eq]; exact (abs_sub_left_of_mem_uIcc hu).trans_lt hlt)

/-- Points of the outer spiral lie in `X`. -/
theorem outer_mem {φ : ℝ} (h : φ ∈ Ici (1 : ℝ)) : outer φ ∈ XSet := by
  have h1 : (1 : ℝ) ≤ φ := h
  refine Or.inl (Or.inr (Or.inl ⟨by simp only [outer]; positivity, ?_, Or.inl ?_⟩))
  · simp only [outer]
    rw [div_le_one (by linarith)]
    exact h1
  · simp only [outer, one_div, div_inv_eq_mul, one_mul]

/-- Points of the inner spiral lie in `X`. -/
theorem inner_mem {φ : ℝ} (h : φ ∈ Ici (1 : ℝ)) : inner φ ∈ XSet := by
  have h1 : (1 : ℝ) ≤ φ := h
  have hφ : φ ≠ 0 := by positivity
  refine Or.inl (Or.inr (Or.inr ⟨?_, ?_, ?_⟩)) <;> simp only [inner]
  · rw [le_div_iff₀ (by linarith)]; linarith
  · exact div_neg_of_neg_of_pos (by norm_num) (by linarith)
  · congr 1; field_simp

/-- The circles `R_n` lie in `X`. -/
theorem circ_mem {c : ℝ} (h0 : 0 < c) (h1 : c ≤ 1) (hn : ∃ n : ℕ, 1 / c = n) (t : ℝ) :
    circ c t ∈ XSet :=
  Or.inl (Or.inr (Or.inl ⟨h0, h1, Or.inr hn⟩))

/-- The segment `Λ` lies in `X`. -/
theorem lam_mem {t : ℝ} (h : t ∈ Icc (1 : ℝ) 3) : ((0 : UnitAddCircle), t) ∈ XSet :=
  Or.inr (Or.inl ⟨rfl, h.1, h.2⟩)

/-- The outer spiral is continuous on `[1, ∞)`. -/
theorem continuousOn_outer : ContinuousOn outer (Ici 1) :=
  (AddCircle.continuous_mk' (1 : ℝ)).continuousOn.prodMk
    (continuousOn_const.div continuousOn_id fun φ (hφ : (1 : ℝ) ≤ φ) => by positivity)

/-- The inner spiral is continuous on `[1, ∞)`. -/
theorem continuousOn_inner : ContinuousOn inner (Ici 1) :=
  (AddCircle.continuous_mk' (1 : ℝ)).continuousOn.prodMk
    (continuousOn_const.div continuousOn_id fun φ (hφ : (1 : ℝ) ≤ φ) => by positivity)

/-- A point with angle `1/s` is the point of the outer spiral with parameter `1/s`. -/
theorem val_eq_outer {p : X} (hθ : ang p = ((1 / sc p : ℝ) : UnitAddCircle)) :
    p.val = outer (1 / sc p) :=
  Prod.ext hθ (by simp only [outer, one_div_one_div]; rfl)

/-- A point with angle `-1/s` is the point of the inner spiral with parameter `-1/s`. -/
theorem val_eq_inner {p : X} (hθ : ang p = ((-1 / sc p : ℝ) : UnitAddCircle)) :
    p.val = inner (-1 / sc p) :=
  Prod.ext hθ (by simp only [inner]; field_simp; rfl)

/-- A point with negative radial coordinate lies on the inner spiral. -/
theorem of_sc_neg {p : X} (h : sc p < 0) :
    -1 ≤ sc p ∧ ang p = ((-1 / sc p : ℝ) : UnitAddCircle) := by
  have hs : p.val.2 < 0 := h
  rcases p.property with hY | hL | hT
  · rcases hY with h' | ⟨h', -⟩ | ⟨h1, -, h3⟩
    · exact absurd h' hs.ne
    · exact absurd h' (not_lt.2 hs.le)
    · exact ⟨h1, h3⟩
  · exact absurd hL.2.1 (by linarith)
  · exact absurd (three_le_of_inY_tau hT) (by linarith)

/-- `-1/s ≥ 1` for `-1 ≤ s < 0`. -/
theorem one_le_neg_one_div {s : ℝ} (h1 : -1 ≤ s) (h0 : s < 0) : -1 / s ∈ Ici (1 : ℝ) := by
  rw [mem_Ici, le_div_iff_of_neg h0]; linarith

/-- `1/s ≥ 1` for `0 < s ≤ 1`. -/
theorem one_le_one_div {s : ℝ} (h0 : 0 < s) (h1 : s ≤ 1) : 1 / s ∈ Ici (1 : ℝ) := by
  rw [mem_Ici, le_div_iff₀ h0]; linarith

/-- Two natural numbers at distance less than `1` are equal. -/
theorem nat_eq_of_abs_lt {m n : ℕ} (h : |(m : ℝ) - n| < 1) : m = n := by
  rw [abs_sub_lt_iff] at h
  rcases lt_trichotomy m n with hmn | rfl | hmn
  · have : (m : ℝ) + 1 ≤ n := by exact_mod_cast hmn
    linarith
  · rfl
  · have : (n : ℝ) + 1 ≤ m := by exact_mod_cast hmn
    linarith

/-- A nonnegative real number which is not a natural number is at positive distance from all
natural numbers. -/
theorem exists_gap {v : ℝ} (hv : 0 ≤ v) (hn : ¬ ∃ n : ℕ, v = n) :
    ∃ r > 0, ∀ m : ℕ, r ≤ |(m : ℝ) - v| := by
  have hle : (⌊v⌋₊ : ℝ) ≤ v := Nat.floor_le hv
  have hlt : v < ⌊v⌋₊ + 1 := Nat.lt_floor_add_one v
  have hne : (⌊v⌋₊ : ℝ) < v := lt_of_le_of_ne hle fun h => hn ⟨_, h.symm⟩
  refine ⟨min (v - ⌊v⌋₊) (⌊v⌋₊ + 1 - v), lt_min (by linarith) (by linarith), fun m => ?_⟩
  rcases le_or_gt m ⌊v⌋₊ with hm | hm
  · have : (m : ℝ) ≤ ⌊v⌋₊ := by exact_mod_cast hm
    have := neg_abs_le ((m : ℝ) - v)
    exact (min_le_left _ _).trans (by linarith)
  · have : (⌊v⌋₊ : ℝ) + 1 ≤ m := by exact_mod_cast hm
    have := le_abs_self ((m : ℝ) - v)
    exact (min_le_right _ _).trans (by linarith)

/-- The map `s ↦ 1/s` is continuous at `s₀ ≠ 0`, in the metric form. -/
theorem one_div_close {s₀ : ℝ} (h : s₀ ≠ 0) {η : ℝ} (hη : 0 < η) :
    ∃ δ > 0, ∀ s : ℝ, |s₀ - s| < δ → |1 / s - 1 / s₀| < η := by
  obtain ⟨δ, hδ, hd⟩ := Metric.continuousAt_iff.mp
    (continuousAt_const.div continuousAt_id h : ContinuousAt (fun s : ℝ => 1 / s) s₀) η hη
  refine ⟨δ, hδ, fun s hs => ?_⟩
  have := hd (x := s) (by rw [Real.dist_eq, abs_sub_comm]; exact hs)
  rwa [Real.dist_eq] at this

/-- Case of the inner spiral: `s < 0`. -/
theorem case_neg {x : X} (h0 : sc x < 0) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → SmallConn x y ε := by
  obtain ⟨hs1, hθ⟩ := of_sc_neg h0
  obtain ⟨η, hη, hP⟩ := piece continuousOn_inner ordConnected_Ici (fun t ht => inner_mem ht)
    (one_le_neg_one_div hs1 h0) (val_eq_inner hθ) hε
  obtain ⟨δ, hδ, hd⟩ := one_div_close h0.ne hη
  refine ⟨min δ (-sc x), lt_min hδ (by linarith), fun y hy => ?_⟩
  have hs := (dist_lt hy).2
  have hs1 : |sc x - sc y| < δ := hs.trans_le (min_le_left _ _)
  have hs2 : |sc x - sc y| < -sc x := hs.trans_le (min_le_right _ _)
  rw [abs_sub_lt_iff] at hs2
  have hy0 : sc y < 0 := by linarith
  obtain ⟨hys1, hyθ⟩ := of_sc_neg hy0
  refine hP _ (one_le_neg_one_div hys1 hy0) ?_ y (val_eq_inner hyθ)
  have := hd _ hs1
  rw [neg_div, neg_div (sc x), neg_sub_neg, abs_sub_comm]
  exact this

/-- Points of `X` near a point with `0 < s ≤ 1` lying on the outer spiral. -/
theorem kind_outer {x : X} (h0 : 0 < sc x) (h1 : sc x ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → 0 < sc y → sc y ≤ 1 →
      ang y = ((1 / sc y : ℝ) : UnitAddCircle) → SmallConn x y ε := by
  by_cases hθ : ang x = ((1 / sc x : ℝ) : UnitAddCircle)
  · obtain ⟨η, hη, hP⟩ := piece continuousOn_outer ordConnected_Ici (fun t ht => outer_mem ht)
      (one_le_one_div h0 h1) (val_eq_outer hθ) hε
    obtain ⟨δ, hδ, hd⟩ := one_div_close h0.ne' hη
    exact ⟨δ, hδ, fun y hy hy0 hy1 hyθ =>
      hP _ (one_le_one_div hy0 hy1) (hd _ (dist_lt hy).2) y (val_eq_outer hyθ)⟩
  · set d := dist (ang x) ((1 / sc x : ℝ) : UnitAddCircle)
    have hd0 : 0 < d := dist_pos.2 hθ
    obtain ⟨δ, hδ, hd⟩ := one_div_close h0.ne' (half_pos hd0)
    refine ⟨min δ (d / 2), lt_min hδ (half_pos hd0), fun y hy _ _ hyθ => absurd ?_ (lt_irrefl d)⟩
    obtain ⟨ha, hs⟩ := dist_lt hy
    have e1 : dist (ang x) (ang y) < d / 2 := ha.trans_le (min_le_right _ _)
    have e2 := hd _ (hs.trans_le (min_le_left _ _))
    calc d ≤ dist (ang x) (ang y) + dist (ang y) ((1 / sc x : ℝ) : UnitAddCircle) :=
          dist_triangle _ _ _
      _ ≤ dist (ang x) (ang y) + |1 / sc y - 1 / sc x| := by
          rw [hyθ]; gcongr; exact dist_coe_le _ _
      _ < d := by linarith

/-- Points of `X` near a point with `0 < s ≤ 1` lying on a circle `R_m`. -/
theorem kind_circ {x : X} (h0 : 0 < sc x) (h1 : sc x ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → (∃ m : ℕ, 1 / sc y = m) → SmallConn x y ε := by
  by_cases hn : ∃ n : ℕ, 1 / sc x = n
  · obtain ⟨tx, htx⟩ := QuotientAddGroup.mk_surjective (ang x)
    have htx' : (tx : UnitAddCircle) = ang x := htx
    obtain ⟨η, hη, hP⟩ := piece (γ := circ (sc x)) (J := univ)
      ((AddCircle.continuous_mk' (1 : ℝ)).prodMk continuous_const).continuousOn
      ordConnected_univ (fun t _ => circ_mem h0 h1 hn t) (mem_univ tx)
      (Prod.ext htx'.symm rfl) hε
    obtain ⟨δ, hδ, hd⟩ := one_div_close h0.ne' (by norm_num : (0 : ℝ) < 1)
    refine ⟨min δ η, lt_min hδ hη, fun y hy ⟨m, hm⟩ => ?_⟩
    obtain ⟨ha, hs⟩ := dist_lt hy
    obtain ⟨n, hn⟩ := hn
    have hmn : m = n := by
      have := hd _ (hs.trans_le (min_le_left _ _))
      rw [hm, hn] at this
      exact nat_eq_of_abs_lt this
    have hsy : sc y = sc x := by
      have h' : 1 / sc y = 1 / sc x := by rw [hm, hn, hmn]
      simpa only [one_div, inv_inj] using h'
    obtain ⟨t, ht, htd⟩ := exists_lift (ang y) tx
    refine hP t (mem_univ _) ?_ y (Prod.ext ht.symm hsy)
    rw [htd, htx', dist_comm]
    exact ha.trans_le (min_le_right _ _)
  · obtain ⟨r, hr, hgap⟩ := exists_gap (by positivity) hn
    obtain ⟨δ, hδ, hd⟩ := one_div_close h0.ne' hr
    refine ⟨δ, hδ, fun y hy ⟨m, hm⟩ => absurd (hgap m) (not_le.2 ?_)⟩
    have := hd _ (dist_lt hy).2
    rwa [hm] at this

/-- Points of `X` near a point with `0 < s ≤ 1` lying on the segment `Λ`. -/
theorem kind_lam {x : X} (h1 : sc x ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → ang y = 0 → 1 ≤ sc y → sc y ≤ 3 →
      SmallConn x y ε := by
  by_cases hx : sc x = 1 ∧ ang x = 0
  · obtain ⟨η, hη, hP⟩ := piece (γ := fun t => ((0 : UnitAddCircle), t)) (J := Icc 1 3)
      (by fun_prop) ordConnected_Icc (fun t ht => lam_mem ht)
      (⟨le_rfl, by norm_num⟩ : (1 : ℝ) ∈ Icc 1 3) (Prod.ext hx.2 hx.1) hε
    refine ⟨η, hη, fun y hy hya hy1 hy3 => hP (sc y) ⟨hy1, hy3⟩ ?_ y (Prod.ext hya rfl)⟩
    rw [← hx.1, abs_sub_comm]
    exact (dist_lt hy).2
  · rcases lt_or_eq_of_le h1 with hlt | heq
    · refine ⟨1 - sc x, by linarith, fun y hy _ hy1 _ => absurd (dist_lt hy).2 ?_⟩
      rw [not_lt, abs_sub_comm]
      exact (le_abs_self _).trans' (by linarith)
    · have hθ : ang x ≠ 0 := fun h => hx ⟨heq, h⟩
      refine ⟨dist (ang x) 0, dist_pos.2 hθ, fun y hy hya _ _ => absurd (dist_lt hy).1 ?_⟩
      rw [hya]
      exact lt_irrefl _

/-- Case of the first copy off the inner spiral: `0 < s ≤ 1`. -/
theorem case_pos {x : X} (h0 : 0 < sc x) (h1 : sc x ≤ 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → SmallConn x y ε := by
  obtain ⟨δ₁, hδ₁, H₁⟩ := kind_outer h0 h1 hε
  obtain ⟨δ₂, hδ₂, H₂⟩ := kind_circ h0 h1 hε
  obtain ⟨δ₃, hδ₃, H₃⟩ := kind_lam h1 hε
  refine ⟨min (min δ₁ δ₂) (min δ₃ (min (sc x) 1)),
    lt_min (lt_min hδ₁ hδ₂) (lt_min hδ₃ (lt_min h0 one_pos)), fun y hy => ?_⟩
  simp only [lt_min_iff] at hy
  obtain ⟨⟨hy₁, hy₂⟩, hy₃, hy₄, hy₅⟩ := hy
  have hs4 := (dist_lt hy₄).2
  have hs5 := (dist_lt hy₅).2
  rw [abs_sub_lt_iff] at hs4 hs5
  have hy0 : 0 < sc y := by linarith
  have hy2 : sc y < 3 := by linarith
  rcases y.property with hY | hL | hT
  · rcases hY with h | ⟨-, hy1, h | h⟩ | ⟨-, h, -⟩
    · exact absurd h hy0.ne'
    · exact H₁ y hy₁ hy0 hy1 h
    · exact H₂ y hy₂ h
    · exact absurd h (not_lt.2 hy0.le)
  · exact H₃ y hy₃ hL.1 hL.2.1 hL.2.2
  · exact absurd (three_le_of_inY_tau hT) (not_le.2 hy2)

/-- A point with `1 < s < 3` lies on the segment `Λ`. -/
theorem inLam_of {p : X} (h1 : 1 < sc p) (h3 : sc p < 3) : InLam p.val := by
  rcases p.property with hY | hL | hT
  · exact absurd (le_one_of_inY hY) (not_le.2 h1)
  · exact hL
  · exact absurd (three_le_of_inY_tau hT) (not_le.2 h3)

/-- Case of the lower half of the segment `Λ`: `1 < s ≤ 2`. -/
theorem case_lam {x : X} (h1 : 1 < sc x) (h2 : sc x ≤ 2) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y : X, dist x y < δ → SmallConn x y ε := by
  have hxL := inLam_of h1 (by linarith)
  obtain ⟨η, hη, hP⟩ := piece (γ := fun t => ((0 : UnitAddCircle), t)) (J := Icc 1 3)
    (by fun_prop) ordConnected_Icc (fun t ht => lam_mem ht)
    (⟨h1.le, by linarith⟩ : sc x ∈ Icc 1 3) (Prod.ext hxL.1 rfl) hε
  refine ⟨min η (min (sc x - 1) 1), lt_min hη (lt_min (by linarith) one_pos), fun y hy => ?_⟩
  simp only [lt_min_iff] at hy
  obtain ⟨hy₁, hy₂, hy₃⟩ := hy
  have hs2 := (dist_lt hy₂).2
  have hs3 := (dist_lt hy₃).2
  rw [abs_sub_lt_iff] at hs2 hs3
  have hyL := inLam_of (p := y) (by linarith) (by linarith)
  refine hP (sc y) ⟨hyL.2.1, hyL.2.2⟩ ?_ y (Prod.ext hyL.1 rfl)
  rw [abs_sub_comm]
  exact (dist_lt hy₁).2

end LocConn

open LocConn in
/-- X is connected im kleinen at every point with `s ≠ 0` and `s ≤ 2` (i.e. off the circle R, in
the first copy or on the lower half of Λ). -/
theorem exists_small_connected {x : X} (h0 : sc x ≠ 0) (h2 : sc x ≤ 2) :
    ∀ ε > 0, ∃ δ > 0, ∀ y : X, dist x y < δ →
      ∃ C : Set X, IsCompact C ∧ IsConnected C ∧ x ∈ C ∧ y ∈ C ∧ C ⊆ ball x ε := by
  intro ε hε
  rcases lt_or_gt_of_ne h0 with hn | hp
  · exact case_neg hn hε
  · rcases le_or_gt (sc x) 1 with h1 | h1
    · exact case_pos hp h1 hε
    · exact case_lam h1 h2 hε

/-- Hence Kelley's condition (metric form) at such points: `L = K ∪ C`. -/
theorem metricKelleyAt_of_sc_ne_zero {K : Set X} (hKc : IsClosed K) (hK : IsConnected K)
    {x : X} (hx : x ∈ K) (h0 : sc x ≠ 0) (h2 : sc x ≤ 2) : MetricKelleyAt x K := by
  intro ε hε
  obtain ⟨δ, hδ, H⟩ := exists_small_connected h0 h2 ε hε
  refine ⟨δ, hδ, fun y hy => ?_⟩
  obtain ⟨C, hCc, hCconn, hxC, hyC, hCb⟩ := H y hy
  refine ⟨K ∪ C, hKc.union hCc.isClosed, IsConnected.union ⟨x, hx, hxC⟩ hK hCconn,
    Or.inr hyC, union_subset (self_subset_thickening hε K)
      (fun z hz => mem_thickening_iff.2 ⟨x, hx, hCb hz⟩), ?_⟩
  exact subset_union_left.trans (self_subset_thickening hε _)

end TopologyByExample.OpenProblems.Solutions.KelleySpiral

end
end _Consolidated_005

-- Source: KelleySpiral/KelleyR.lean
section _Consolidated_006

/-!
# Kelley's condition at points of the circle `R`

Let `K` be a subcontinuum of the doubled spiral continuum `X` and `x ∈ K` a point of the circle
`R = {s = 0}`. We show that points `y` near `x` lie in closed connected sets `L ⊆ X` that are
`ε`-close to `K`, following the proof of the property of Kelley of Charatonik and Charatonik
(*Property of Kelley for the Cartesian products and hyperspaces*, Proc. Amer. Math. Soc. 136
(2008)), as adapted to the doubled continuum by Castañeda-Alvarado and Vidal-Escobar (*Property of
being semi-Kelley for the cartesian products and hyperspaces*, Comment. Math. Univ. Carolin. 58
(2017), Example 2.1). There are two cases.

* `R ⊆ K`. A point `y` with `|s(y)|` small lies on `R`, on a circle `R_n`, or on one of the two
  spirals. Adding to `K` the closure of the spiral tail beyond `y` (together with `R_n` when
  `y ∈ R_n`) gives `L`: every added point is within `|s(y)|` of the point of `R ⊆ K` at the same
  angle.
* `R ⊄ K`. By the cut lemma `K ⊆ R`, and `K` is an arc `{(t, 0) : t ∈ [a, b]}` with `b - a < 1`
  (we lift the angles of `K` to an interval of length one avoiding a point of `R ∖ K`). A point
  `y` near `x` lies on a sheet `φ ↦ (φ, h φ)` (with `h` constant, `h = 1/φ` or `h = -1/φ`), and
  `L` is the image under the sheet of the interval `[a, b]` shifted by an integer and stretched to
  reach `y`.

The description of `K ⊊ R` as an arc and the explicit interval in the second case are our own
(the papers argue with a component of a preimage); none of this is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace KelleyR

open Cut

/-- The projection `ℝ → ℝ/ℤ` is continuous. -/
lemma continuous_coe : Continuous (fun t : ℝ => (t : UnitAddCircle)) := continuous_quotient_mk'

/-- The spiral `φ ↦ (φ, c/φ)`. -/
def spiral (c φ : ℝ) : E := ((φ : UnitAddCircle), c / φ)

/-- The spiral is continuous for positive parameters. -/
lemma continuousOn_spiral (c : ℝ) : ContinuousOn (spiral c) (Ioi 0) :=
  continuous_coe.continuousOn.prodMk
    (continuousOn_const.div continuousOn_id fun _ hφ => ne_of_gt hφ)

/-- The circle `R` lies in the closure of every tail of a spiral. -/
lemma mem_closure_spiral (c φ₀ t : ℝ) :
    ((t : UnitAddCircle), (0 : ℝ)) ∈ closure (spiral c '' Ici φ₀) := by
  have hlim : Tendsto (fun n : ℕ => spiral c (t + n)) atTop
      (𝓝 ((t : UnitAddCircle), (0 : ℝ))) := by
    have h1 : Tendsto (fun n : ℕ => t + (n : ℝ)) atTop atTop :=
      tendsto_atTop_add_const_left _ t tendsto_natCast_atTop_atTop
    refine Tendsto.prodMk_nhds ?_ (tendsto_const_nhds.div_atTop h1)
    have : (fun n : ℕ => ((t + (n : ℝ) : ℝ) : UnitAddCircle)) = fun _ => (t : UnitAddCircle) := by
      funext n
      have := coe_add_int t n
      rwa [Int.cast_natCast] at this
    exact this ▸ tendsto_const_nhds
  refine mem_closure_of_tendsto hlim ?_
  obtain ⟨N, hN⟩ := exists_nat_ge (φ₀ - t)
  filter_upwards [eventually_ge_atTop N] with n hn
  refine mem_image_of_mem _ (show φ₀ ≤ t + n from ?_)
  have : (N : ℝ) ≤ n := by exact_mod_cast hn
  linarith

/-- The set of points whose angle is a continuous function `f` of the height where the height
lies in an open set `U` is closed. -/
lemma isClosed_angle_eq {U : Set ℝ} (hU : IsOpen U) {f : ℝ → ℝ} (hf : ContinuousOn f U) :
    IsClosed {q : E | q.2 ∉ U ∨ q.1 = ((f q.2 : ℝ) : UnitAddCircle)} := by
  have hF : ContinuousOn (fun q : E => (q.1, ((f q.2 : ℝ) : UnitAddCircle)))
      (Prod.snd ⁻¹' U) :=
    continuous_fst.continuousOn.prodMk
      (continuous_coe.comp_continuousOn (hf.comp continuous_snd.continuousOn fun _ hq => hq))
  have ho := hF.isOpen_inter_preimage (hU.preimage continuous_snd) isClosed_diagonal.isOpen_compl
  rw [← isOpen_compl_iff]
  convert ho using 1
  ext q
  simp only [mem_compl_iff, mem_ofPred_eq, not_or, not_not, diagonal, preimage_compl,
      preimage_ofPred_eq, mem_inter_iff, mem_preimage]

/-- The closed tail of the spiral `φ ↦ (φ, c/φ)` from `φ₀`. -/
def tail (c φ₀ : ℝ) : Set E := closure (spiral c '' Ici φ₀)

/-- Tails of a spiral are connected. -/
lemma isConnected_tail (c : ℝ) {φ₀ : ℝ} (h : 0 < φ₀) : IsConnected (tail c φ₀) :=
  ((isConnected_Ici).image _ ((continuousOn_spiral c).mono fun _ hφ =>
    lt_of_lt_of_le h hφ)).closure

/-- Tails of a spiral are closed. -/
lemma isClosed_tail (c φ₀ : ℝ) : IsClosed (tail c φ₀) := isClosed_closure

/-- Points of the tail from `φ₀` have height at most `|c|/φ₀` in absolute value. -/
lemma abs_le_of_mem_tail {c φ₀ : ℝ} (h : 0 < φ₀) {q : E} (hq : q ∈ tail c φ₀) :
    |q.2| ≤ |c| / φ₀ := by
  have hcl : IsClosed {q : E | |q.2| ≤ |c| / φ₀} :=
    isClosed_le (continuous_abs.comp continuous_snd) continuous_const
  refine closure_minimal ?_ hcl hq
  rintro _ ⟨φ, hφ, rfl⟩
  have hφ0 : 0 < φ := lt_of_lt_of_le h hφ
  simp only [spiral, mem_ofPred_eq, abs_div, abs_of_pos hφ0]
  exact div_le_div_of_nonneg_left (abs_nonneg c) h hφ

/-- Tails of the outer spiral from `φ₀ ≥ 1` lie in `X`. -/
lemma tail_one_subset {φ₀ : ℝ} (h : 1 ≤ φ₀) : tail 1 φ₀ ⊆ XSet := by
  have h0 : (0 : ℝ) < φ₀ := by linarith
  have hD : tail 1 φ₀ ⊆ {q : E | q.2 ∉ Ioi 0 ∨ q.1 = (((fun s => 1 / s) q.2 : ℝ) :
      UnitAddCircle)} := by
    refine closure_minimal ?_ (isClosed_angle_eq isOpen_Ioi
      (continuousOn_const.div continuousOn_id fun _ hs => ne_of_gt hs))
    rintro _ ⟨φ, hφ, rfl⟩
    right
    simp only [spiral, one_div, div_inv_eq_mul, one_mul]
  have hS : tail 1 φ₀ ⊆ {q : E | 0 ≤ q.2} := by
    refine closure_minimal ?_ (isClosed_le continuous_const continuous_snd)
    rintro _ ⟨φ, hφ, rfl⟩
    have : 0 < φ := lt_of_lt_of_le h0 hφ
    simp only [spiral, mem_ofPred_eq]
    positivity
  intro q hq
  have hb := abs_le_of_mem_tail h0 hq
  rw [abs_one] at hb
  have hb1 : q.2 ≤ 1 := by
    have : 1 / φ₀ ≤ 1 := by rw [div_le_one h0]; exact h
    linarith [le_abs_self q.2]
  rcases (show 0 ≤ q.2 from hS hq).eq_or_lt with h2 | h2
  · exact Or.inl (Or.inl h2.symm)
  · rcases hD hq with h3 | h3
    · exact absurd h2 h3
    · exact Or.inl (Or.inr (Or.inl ⟨h2, hb1, Or.inl h3⟩))

/-- Tails of the inner spiral from `φ₀ ≥ 1` lie in `X`. -/
lemma tail_neg_one_subset {φ₀ : ℝ} (h : 1 ≤ φ₀) : tail (-1) φ₀ ⊆ XSet := by
  have h0 : (0 : ℝ) < φ₀ := by linarith
  have hD : tail (-1) φ₀ ⊆ {q : E | q.2 ∉ Iio 0 ∨ q.1 = (((fun s => -1 / s) q.2 : ℝ) :
      UnitAddCircle)} := by
    refine closure_minimal ?_ (isClosed_angle_eq isOpen_Iio
      (continuousOn_const.div continuousOn_id fun _ hs => ne_of_lt hs))
    rintro _ ⟨φ, hφ, rfl⟩
    right
    have : φ ≠ 0 := by linarith [mem_Ici.mp hφ]
    simp only [spiral]
    congr 1
    field_simp
  have hS : tail (-1) φ₀ ⊆ {q : E | q.2 ≤ 0} := by
    refine closure_minimal ?_ (isClosed_le continuous_snd continuous_const)
    rintro _ ⟨φ, hφ, rfl⟩
    have : 0 < φ := lt_of_lt_of_le h0 hφ
    simp only [spiral, mem_ofPred_eq]
    rw [div_nonpos_iff]
    right
    exact ⟨by norm_num, this.le⟩
  intro q hq
  have hb := abs_le_of_mem_tail h0 hq
  rw [abs_neg, abs_one] at hb
  have hb1 : -1 ≤ q.2 := by
    have : 1 / φ₀ ≤ 1 := by rw [div_le_one h0]; exact h
    linarith [neg_abs_le q.2]
  rcases (show q.2 ≤ 0 from hS hq).eq_or_lt with h2 | h2
  · exact Or.inl (Or.inl h2)
  · rcases hD hq with h3 | h3
    · exact absurd h2 h3
    · exact Or.inl (Or.inr (Or.inr ⟨hb1, h2, h3⟩))

/-- The horizontal circle at height `c`. -/
def hcirc (c : ℝ) : Set E := {q : E | q.2 = c}

/-- Horizontal circles are closed. -/
lemma isClosed_hcirc (c : ℝ) : IsClosed (hcirc c) := isClosed_eq continuous_snd continuous_const

/-- Horizontal circles are connected. -/
lemma isConnected_hcirc (c : ℝ) : IsConnected (hcirc c) := by
  have : hcirc c = range (circ c) := by
    ext q
    constructor
    · intro hq
      obtain ⟨t, ht⟩ := QuotientAddGroup.mk_surjective q.1
      exact ⟨t, Prod.ext ht (hq : q.2 = c).symm⟩
    · rintro ⟨t, rfl⟩
      rfl
  rw [this]
  exact isConnected_range (continuous_coe.prodMk continuous_const)

/-- A subset of `E` inside `X`, pulled back to `X`, keeps connectedness. -/
lemma isConnected_preimage {T : Set E} (hT : IsConnected T) (hTX : T ⊆ XSet) :
    IsConnected ((Subtype.val : X → E) ⁻¹' T) := by
  have himg : (Subtype.val : X → E) '' ((Subtype.val : X → E) ⁻¹' T) = T := by
    rw [Subtype.image_preimage_coe, inter_eq_right.mpr hTX]
  refine ⟨?_, ?_⟩
  · obtain ⟨q, hq⟩ := hT.nonempty
    exact ⟨⟨q, hTX hq⟩, hq⟩
  · rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, himg]
    exact hT.isPreconnected

/-- The point of `R` at angle `θ`, as a point of `X`. -/
def rpt (θ : UnitAddCircle) : X := ⟨(θ, 0), Or.inl (Or.inl rfl)⟩

/-- Case `R ⊆ K`, reduced to the choice of a set `T` through `x` and `y`. -/
lemma caseB_of_set {K : Set X} (hKc : IsClosed K) (hK : IsConnected K) {x : X} (hx : x ∈ K)
    (hRK : {p : X | sc p = 0} ⊆ K) {ε : ℝ} (y : X) {T : Set E} (hTc : IsClosed T)
    (hTconn : IsConnected T) (hTX : T ⊆ XSet) (hxT : x.val ∈ T) (hyT : y.val ∈ T)
    (hTb : ∀ q ∈ T, |q.2| < ε) :
    ∃ L : Set X, IsClosed L ∧ IsConnected L ∧ y ∈ L ∧ CloseTo ε L K := by
  have hε : 0 < ε := lt_of_le_of_lt (abs_nonneg _) (hTb _ hxT)
  refine ⟨K ∪ Subtype.val ⁻¹' T, hKc.union (hTc.preimage continuous_subtypeVal),
    IsConnected.union ⟨x, hx, hxT⟩ hK (isConnected_preimage hTconn hTX), Or.inr hyT, ?_,
    fun z hz => self_subset_thickening hε _ (Or.inl hz)⟩
  rintro z (hz | hz)
  · exact self_subset_thickening hε _ hz
  · refine mem_thickening_iff.mpr ⟨rpt z.val.1, hRK rfl, ?_⟩
    rw [dist_X_eq]
    simp only [rpt, dist_self, Real.dist_eq, sub_zero]
    exact max_lt hε (hTb _ hz)

/-- Kelley's condition at a point of `R` when `R ⊆ K`. -/
lemma caseB {K : Set X} (hKc : IsClosed K) (hK : IsConnected K) {x : X} (hx : x ∈ K)
    (hx0 : sc x = 0) (hRK : {p : X | sc p = 0} ⊆ K) : MetricKelleyAt x K := by
  intro ε hε
  refine ⟨min ε 1, by positivity, fun y hy => ?_⟩
  have hsy : |sc y| < min ε 1 := by
    have := abs_sc_sub_le_dist x y
    rw [hx0, zero_sub, abs_neg] at this
    linarith
  have hsε : |sc y| < ε := lt_of_lt_of_le hsy (min_le_left _ _)
  have hs1 : |sc y| < 1 := lt_of_lt_of_le hsy (min_le_right _ _)
  have hxR : x.val ∈ hcirc 0 := hx0
  have hxt : ∀ c φ₀, x.val ∈ tail c φ₀ := fun c φ₀ => by
    obtain ⟨t, ht⟩ := QuotientAddGroup.mk_surjective x.val.1
    have : x.val = ((t : UnitAddCircle), (0 : ℝ)) := Prod.ext ht.symm hx0
    rw [this]
    exact mem_closure_spiral c φ₀ t
  replace hsε : |y.val.2| < ε := hsε
  rcases inY_of_abs_lt hs1 with h0 | ⟨hpos, hle, hθ | ⟨n, hn⟩⟩ | ⟨hge, hneg, hθ⟩
  · -- `y ∈ R`
    refine caseB_of_set hKc hK hx hRK y (isClosed_hcirc 0) (isConnected_hcirc 0)
      (fun q hq => Or.inl (Or.inl hq)) hxR h0 fun q hq => ?_
    rw [show q.2 = 0 from hq, abs_zero]
    exact hε
  · -- `y` on the outer spiral
    have hφ : 1 ≤ 1 / y.val.2 := by rw [le_div_iff₀ hpos]; linarith
    have hφ0 : 0 < 1 / y.val.2 := by positivity
    refine caseB_of_set hKc hK hx hRK y (isClosed_tail 1 _) (isConnected_tail 1 hφ0)
      (tail_one_subset hφ) (hxt _ _) (subset_closure ⟨1 / y.val.2, le_refl _, ?_⟩)
      fun q hq => ?_
    · simp only [spiral]
      rw [← hθ]
      ext <;> simp
    · have := abs_le_of_mem_tail hφ0 hq
      rw [abs_one, one_div_one_div] at this
      rw [abs_of_pos hpos] at hsε
      linarith
  · -- `y` on a circle `R_n`
    have hn0 : (0 : ℝ) < n := by rw [← hn]; positivity
    have hn1 : (1 : ℝ) ≤ n := by
      have : (1 : ℕ) ≤ n := by exact_mod_cast hn0
      exact_mod_cast this
    have hyn : y.val.2 = 1 / n := by rw [← hn, one_div_one_div]
    refine caseB_of_set hKc hK hx hRK y ((isClosed_tail 1 n).union (isClosed_hcirc _))
      ((isConnected_tail 1 hn0).union ⟨spiral 1 n, subset_closure ⟨n, le_refl _, rfl⟩, ?_⟩
        (isConnected_hcirc _))
      (union_subset (tail_one_subset hn1) fun q hq => ?_) (Or.inl (hxt _ _))
      (Or.inr rfl) ?_
    · change 1 / (n : ℝ) = y.val.2
      rw [hyn]
    · have hq' : q.2 = y.val.2 := hq
      exact Or.inl (Or.inr (Or.inl ⟨hq' ▸ hpos, hq' ▸ hle, Or.inr ⟨n, hq' ▸ hn⟩⟩))
    · rintro q (hq | hq)
      · have := abs_le_of_mem_tail hn0 hq
        rw [abs_one, ← hyn] at this
        rw [abs_of_pos hpos] at hsε
        linarith
      · rw [show q.2 = y.val.2 from hq]
        exact hsε
  · -- `y` on the inner spiral
    have hφ : 1 ≤ -1 / y.val.2 := by
      rw [le_div_iff_of_neg hneg]; linarith
    have hφ0 : 0 < -1 / y.val.2 := by linarith
    refine caseB_of_set hKc hK hx hRK y (isClosed_tail (-1) _) (isConnected_tail (-1) hφ0)
      (tail_neg_one_subset hφ) (hxt _ _) (subset_closure ⟨-1 / y.val.2, le_refl _, ?_⟩)
      fun q hq => ?_
    · simp only [spiral]
      rw [← hθ]
      ext
      · rfl
      · simp only
        field_simp
    · have := abs_le_of_mem_tail hφ0 hq
      rw [abs_neg, abs_one, one_div_div] at this
      rw [abs_of_neg hneg] at hsε
      have h2 : y.val.2 / -1 = -y.val.2 := by ring
      linarith

/-- A closed connected subset of `R` missing a point of `R` is an arc `{(t, 0) : t ∈ [a, b]}`
with `b - a < 1`. -/
lemma exists_arc {K : Set X} (hKc : IsClosed K) (hK : IsConnected K)
    (hKR : K ⊆ {p : X | sc p = 0}) (hR : ¬ {p : X | sc p = 0} ⊆ K) :
    ∃ a b : ℝ, b - a < 1 ∧
      (∀ t ∈ Icc a b, ∃ z ∈ K, z.val = ((t : UnitAddCircle), (0 : ℝ))) ∧
      (∀ z ∈ K, ∃ t ∈ Icc a b, z.val = ((t : UnitAddCircle), (0 : ℝ))) := by
  obtain ⟨p, hp0, hpK⟩ := Set.not_subset.mp hR
  obtain ⟨t₁, ht₁⟩ := QuotientAddGroup.mk_surjective (ang p)
  obtain ⟨C, hC, hCK⟩ := isClosed_induced_iff.mp hKc
  have hval : ∀ z ∈ K, z.val = (ang z, 0) := fun z hz => Prod.ext rfl (hKR hz)
  have hpt : ∀ z ∈ K, ang z ≠ (t₁ : UnitAddCircle) := by
    intro z hz h
    apply hpK
    have : z = p := Subtype.ext (by
      rw [hval z hz, h, ht₁]
      exact Prod.ext rfl (show (0 : ℝ) = sc p from hp0.symm))
    exact this ▸ hz
  have hKC : ∀ q (hq : q ∈ XSet), (⟨q, hq⟩ : X) ∈ K ↔ q ∈ C := fun q hq => by
    rw [← hCK]
    rfl
  let g : UnitAddCircle → ℝ := fun θ => (AddCircle.equivIco 1 t₁ θ : ℝ)
  have hg : ∀ θ, ((g θ : ℝ) : UnitAddCircle) = θ := fun θ => AddCircle.coe_equivIco
  have hgI : ∀ θ, g θ ∈ Ico t₁ (t₁ + 1) := fun θ => (AddCircle.equivIco 1 t₁ θ).property
  have hgt : ∀ t ∈ Ico t₁ (t₁ + 1), g t = t := fun t ht => by
    simp only [g, AddCircle.equivIco_coe_eq ht]
  have hgc : ContinuousOn g {(t₁ : UnitAddCircle)}ᶜ :=
    continuousOn_of_forall_continuousAt fun θ hθ =>
      continuousAt_subtypeVal.comp (AddCircle.continuousAt_equivIco 1 t₁ hθ)
  set A := g '' (ang '' K) with hA
  have hApc : IsPreconnected A :=
    (hK.isPreconnected.image _ continuous_ang.continuousOn).image g
      (hgc.mono (by rintro _ ⟨z, hz, rfl⟩; exact hpt z hz))
  have hAmem : ∀ t, t ∈ A ↔ t ∈ Icc t₁ (t₁ + 1) ∧ ((t : UnitAddCircle), (0 : ℝ)) ∈ C := by
    intro t
    constructor
    · rintro ⟨_, ⟨z, hz, rfl⟩, rfl⟩
      refine ⟨Ico_subset_Icc_self (hgI _), ?_⟩
      rw [hg, ← hval z hz]
      exact (hKC z.val z.property).mp hz
    · rintro ⟨ht, htC⟩
      have hzK := (hKC _ (rpt (t : UnitAddCircle)).property).mpr htC
      have hne : t ≠ t₁ + 1 := by
        rintro rfl
        exact hpt _ hzK (by simp [rpt, ang])
      have htI : t ∈ Ico t₁ (t₁ + 1) := ⟨ht.1, lt_of_le_of_ne ht.2 hne⟩
      exact ⟨ang (rpt (t : UnitAddCircle)), ⟨_, hzK, rfl⟩, hgt t htI⟩
  have hAeq : A = Icc t₁ (t₁ + 1) ∩
      (fun t : ℝ => ((t : UnitAddCircle), (0 : ℝ))) ⁻¹' C := by
    ext t
    exact hAmem t
  have hAc : IsCompact A := by
    rw [hAeq]
    exact isCompact_Icc.inter_right (hC.preimage (continuous_coe.prodMk continuous_const))
  have hAne : A.Nonempty := (hK.nonempty.image ang).image g
  have haA := hAc.sInf_mem hAne
  have hbA := hAc.sSup_mem hAne
  have hAI : A = Icc (sInf A) (sSup A) := by
    apply Subset.antisymm
    · intro t ht
      exact ⟨csInf_le hAc.bddBelow ht, le_csSup hAc.bddAbove ht⟩
    · exact hApc.Icc_subset haA hbA
  have hAsub : A ⊆ Ico t₁ (t₁ + 1) := by
    rintro _ ⟨θ, _, rfl⟩
    exact hgI θ
  refine ⟨sInf A, sSup A, ?_, fun t ht => ?_, fun z hz => ?_⟩
  · have h1 := hAsub haA
    have h2 := hAsub hbA
    linarith [h1.1, h2.2]
  · rw [← hAI] at ht
    have htC := ((hAmem t).mp ht).2
    exact ⟨rpt (t : UnitAddCircle), (hKC _ (rpt (t : UnitAddCircle)).property).mpr htC, rfl⟩
  · refine ⟨g (ang z), hAI ▸ ⟨ang z, ⟨z, hz, rfl⟩, rfl⟩, ?_⟩
    rw [hg]
    exact hval z hz

/-- The sheet step of the case `K ⊊ R`: a point `y = (φ_y, h φ_y)` on a sheet over an arc
`K = {(t, 0) : t ∈ [a, b]}`, with `φ_y` within `δ` of `t₀ + k` for some `t₀ ∈ [a, b]` and an
integer `k`, lies in the image of a shifted interval under the sheet, which is `ε`-close to `K`. -/
lemma sheet_step {K : Set X} {a b : ℝ}
    (F1 : ∀ t ∈ Icc a b, ∃ z ∈ K, z.val = ((t : UnitAddCircle), (0 : ℝ)))
    (F2 : ∀ z ∈ K, ∃ t ∈ Icc a b, z.val = ((t : UnitAddCircle), (0 : ℝ)))
    {t₀ : ℝ} (ht₀ : t₀ ∈ Icc a b) {ε δ μ : ℝ} (hδ : δ < ε) (hμ : μ < ε)
    {h : ℝ → ℝ} {φy : ℝ} {k : ℤ} (hk : |φy - k - t₀| < δ)
    (hcont : ContinuousOn h (Icc (min a (φy - k) + k) (max b (φy - k) + k)))
    (hmem : ∀ φ ∈ Icc (min a (φy - k) + k) (max b (φy - k) + k),
      ((φ : UnitAddCircle), h φ) ∈ XSet)
    (hbd : ∀ φ ∈ Icc (min a (φy - k) + k) (max b (φy - k) + k), |h φ| ≤ μ)
    (y : X) (hy : y.val = ((φy : UnitAddCircle), h φy)) :
    ∃ L : Set X, IsClosed L ∧ IsConnected L ∧ y ∈ L ∧ CloseTo ε L K := by
  set I := Icc (min a (φy - k) + k) (max b (φy - k) + k) with hI
  have hab : a ≤ b := ht₀.1.trans ht₀.2
  have hyI : φy ∈ I :=
    ⟨by linarith [min_le_right a (φy - k)], by linarith [le_max_right b (φy - k)]⟩
  have hγc : ContinuousOn (fun φ : ℝ => ((φ : UnitAddCircle), h φ)) I :=
    continuous_coe.continuousOn.prodMk hcont
  set T := (fun φ : ℝ => ((φ : UnitAddCircle), h φ)) '' I with hT
  have hTc : IsClosed T := (isCompact_Icc.image_of_continuousOn hγc).isClosed
  have hTconn : IsConnected T := (isConnected_Icc (hyI.1.trans hyI.2)).image _ hγc
  have hTX : T ⊆ XSet := by
    rintro _ ⟨φ, hφ, rfl⟩
    exact hmem φ hφ
  have hε : 0 < ε := lt_of_le_of_lt ((abs_nonneg _).trans (hbd φy hyI)) hμ
  refine ⟨Subtype.val ⁻¹' T, hTc.preimage continuous_subtypeVal,
    isConnected_preimage hTconn hTX, ⟨φy, hyI, hy.symm⟩, ?_, ?_⟩
  · rintro z ⟨φ, hφ, hz⟩
    set t := max a (min b (φ - k)) with ht
    have htab : t ∈ Icc a b := ⟨le_max_left _ _, max_le hab (min_le_left _ _)⟩
    have hclose : |φ - k - t| < δ := by
      obtain ⟨h1, h2⟩ := hφ
      have hk' := abs_lt.mp hk
      rw [abs_lt]
      rw [min_def] at h1
      rw [max_def] at h2
      rw [ht, max_def, min_def]
      obtain ⟨ht1, ht2⟩ := ht₀
      split_ifs at h1 h2 ⊢ <;> constructor <;> linarith
    obtain ⟨z', hz'K, hz'⟩ := F1 t htab
    refine mem_thickening_iff.mpr ⟨z', hz'K, ?_⟩
    rw [dist_X_eq, hz', ← hz]
    have hφk : ((φ : ℝ) : UnitAddCircle) = ((φ - k : ℝ) : UnitAddCircle) := by
      rw [← coe_add_int (φ - k) k, sub_add_cancel]
    simp only
    rw [hφk, Real.dist_eq, sub_zero]
    exact max_lt (lt_of_le_of_lt (dist_coe_le _ _) (hclose.trans hδ))
      (lt_of_le_of_lt (hbd φ hφ) hμ)
  · intro z hz
    obtain ⟨t, htab, hzt⟩ := F2 z hz
    have hφI : t + k ∈ I :=
      ⟨by linarith [min_le_left a (φy - k), htab.1], by linarith [le_max_left b (φy - k), htab.2]⟩
    refine mem_thickening_iff.mpr ⟨⟨_, hmem _ hφI⟩, ⟨t + k, hφI, rfl⟩, ?_⟩
    rw [dist_X_eq, hzt]
    simp only
    rw [coe_add_int, dist_self, Real.dist_eq, zero_sub, abs_neg]
    exact max_lt hε (lt_of_le_of_lt (hbd _ hφI) hμ)

/-- Kelley's condition at a point of an arc `K = {(t, 0) : t ∈ [a, b]}` of `R`, `b - a < 1`. -/
lemma caseC {K : Set X} {a b : ℝ} (hba : b - a < 1)
    (F1 : ∀ t ∈ Icc a b, ∃ z ∈ K, z.val = ((t : UnitAddCircle), (0 : ℝ)))
    (F2 : ∀ z ∈ K, ∃ t ∈ Icc a b, z.val = ((t : UnitAddCircle), (0 : ℝ)))
    {x : X} {t₀ : ℝ} (ht₀ : t₀ ∈ Icc a b) (hxt : x.val = ((t₀ : UnitAddCircle), (0 : ℝ))) :
    MetricKelleyAt x K := by
  intro ε hε
  set δ := min (1 / 4) (ε / 4) with hδdef
  have hδ0 : 0 < δ := by positivity
  have hδ4 : δ ≤ 1 / 4 := min_le_left _ _
  have hδε' : δ ≤ ε / 4 := min_le_right _ _
  have hδε : δ < ε := by linarith
  refine ⟨δ, hδ0, fun y hy => ?_⟩
  have hsy : |y.val.2| < δ := by
    have h1 := abs_sc_sub_le_dist x y
    have h2 : sc x = 0 := by simp only [sc, hxt]
    rw [h2, zero_sub, abs_neg] at h1
    exact lt_of_le_of_lt h1 hy
  have hang : dist y.val.1 (t₀ : UnitAddCircle) < δ := by
    have h1 : dist x.val.1 y.val.1 < δ :=
      lt_of_le_of_lt (le_max_left _ _) ((dist_X_eq x y).symm ▸ hy)
    rw [hxt, dist_comm] at h1
    exact h1
  have hs1 : |sc y| < 1 := lt_of_lt_of_le hsy (by linarith)
  -- the circle cases
  have hcircle : (∀ θ : UnitAddCircle, (θ, y.val.2) ∈ XSet) →
      ∃ L : Set X, IsClosed L ∧ IsConnected L ∧ y ∈ L ∧ CloseTo ε L K := by
    intro hc
    obtain ⟨φy, hφy⟩ := QuotientAddGroup.mk_surjective y.val.1
    have hang' : dist (φy : UnitAddCircle) (t₀ : UnitAddCircle) < δ := by
      rw [show ((φy : ℝ) : UnitAddCircle) = y.val.1 from hφy]
      exact hang
    obtain ⟨k, hk⟩ := exists_int_of_dist_lt hang'
    exact sheet_step (h := fun _ => y.val.2) (μ := |y.val.2|) F1 F2 ht₀ hδε
      (lt_trans hsy hδε) (k := k) hk
      continuousOn_const (fun φ _ => hc _) (fun _ _ => le_refl _) y
      (Prod.ext hφy.symm rfl)
  -- the spiral cases: all parameters used are at least `1/(2δ) ≥ 2`
  have hbig : ∀ φy : ℝ, 1 / δ < φy → ∀ k : ℤ, |φy - k - t₀| < δ →
      ∀ φ ∈ Icc (min a (φy - k) + k) (max b (φy - k) + k), 1 / (2 * δ) ≤ φ := by
    intro φy hφy k hk φ hφ
    have h2 : 2 ≤ 1 / (2 * δ) := by rw [le_div_iff₀ (by positivity)]; linarith
    have h3 : 1 / δ = 2 * (1 / (2 * δ)) := by field_simp
    have hk' := (abs_lt.mp hk).2
    refine le_trans ?_ hφ.1
    rw [min_def]
    split_ifs <;> nlinarith [ht₀.1, ht₀.2]
  have hbig2 : (2 : ℝ) ≤ 1 / (2 * δ) := by rw [le_div_iff₀ (by positivity)]; linarith
  have hsmall : ∀ φ : ℝ, 1 / (2 * δ) ≤ φ → 1 / φ ≤ 2 * δ := by
    intro φ hφ
    have h0 : 0 < φ := by linarith
    rw [div_le_iff₀ h0]
    rw [div_le_iff₀ (by positivity)] at hφ
    linarith
  rcases inY_of_abs_lt hs1 with h0 | ⟨hpos, hle, hθ | ⟨n, hn⟩⟩ | ⟨hge, hneg, hθ⟩
  · exact hcircle fun θ => Or.inl (Or.inl h0)
  · -- outer spiral
    rw [abs_of_pos hpos] at hsy
    have hφy : 1 / δ < 1 / y.val.2 := one_div_lt_one_div_of_lt hpos hsy
    obtain ⟨k, hk⟩ := exists_int_of_dist_lt (hθ ▸ hang)
    have hB := hbig _ hφy k hk
    refine sheet_step (h := fun φ => 1 / φ) (μ := 2 * δ) F1 F2 ht₀ hδε (by linarith) hk
      (continuousOn_const.div continuousOn_id fun φ hφ => ?_) (fun φ hφ => ?_)
      (fun φ hφ => ?_) y (Prod.ext hθ (one_div_one_div _).symm)
    · have := hB φ hφ
      exact ne_of_gt (by linarith)
    · have h1 := hB φ hφ
      have h0 : 0 < φ := by linarith
      refine Or.inl (Or.inr (Or.inl ⟨by positivity, ?_, Or.inl ?_⟩))
      · rw [div_le_one h0]; linarith
      · simp only [one_div_one_div]
    · have h1 := hB φ hφ
      have h0 : 0 < φ := by linarith
      rw [abs_of_pos (by positivity)]
      exact hsmall φ h1
  · exact hcircle fun θ => Or.inl (Or.inr (Or.inl ⟨hpos, hle, Or.inr ⟨n, hn⟩⟩))
  · -- inner spiral
    rw [abs_of_neg hneg] at hsy
    have hφy : 1 / δ < -1 / y.val.2 := by
      rw [neg_div, ← div_neg]
      exact one_div_lt_one_div_of_lt (by linarith) hsy
    obtain ⟨k, hk⟩ := exists_int_of_dist_lt (hθ ▸ hang)
    have hB := hbig _ hφy k hk
    refine sheet_step (h := fun φ => -1 / φ) (μ := 2 * δ) F1 F2 ht₀ hδε (by linarith) hk
      (continuousOn_const.div continuousOn_id fun φ hφ => ?_) (fun φ hφ => ?_)
      (fun φ hφ => ?_) y (Prod.ext hθ ?_)
    · have := hB φ hφ
      exact ne_of_gt (by linarith)
    · have h1 := hB φ hφ
      have h0 : 0 < φ := by linarith
      have h2 := hsmall φ h1
      refine Or.inl (Or.inr (Or.inr ⟨?_, ?_, ?_⟩))
      · rw [neg_div]
        have : 1 / φ ≤ 1 := by rw [div_le_one h0]; linarith
        linarith
      · rw [neg_div, neg_lt_zero]; positivity
      · simp only
        congr 1
        field_simp
    · have h1 := hB φ hφ
      have h0 : 0 < φ := by linarith
      rw [neg_div, abs_neg, abs_of_pos (by positivity)]
      exact hsmall φ h1
    · simp only
      field_simp

end KelleyR

open KelleyR in
/-- Kelley's condition (metric form) at a point of the circle `R`. -/
theorem metricKelleyAt_of_sc_eq_zero {K : Set X} (hKc : IsClosed K) (hK : IsConnected K)
    {x : X} (hx : x ∈ K) (hx0 : sc x = 0) : MetricKelleyAt x K := by
  by_cases hR : {p : X | sc p = 0} ⊆ K
  · exact caseB hKc hK hx hx0 hR
  · have hKR := subset_R_of_not_R_subset hKc hK.isPreconnected hx hx0 hR
    obtain ⟨a, b, hba, F1, F2⟩ := exists_arc hKc hK hKR hR
    obtain ⟨t₀, ht₀, hxt⟩ := F2 x hx
    exact caseC hba F1 F2 ht₀ hxt

end TopologyByExample.OpenProblems.Solutions.KelleySpiral

end
end _Consolidated_006

-- Source: KelleySpiral/ProductK.lean
section _Consolidated_007

/-!
# The doubled spiral continuum times an interval: the subcontinuum `K`

In `X × [0, 1]`, with points `((θ, s), t)`, we build the subcontinuum `K` used to show that
`X × [0, 1]` is neither Kelley nor semi-Kelley. Following E. Castañeda-Alvarado and
I. Vidal-Escobar, *Property of being semi-Kelley for the cartesian products and hyperspaces*,
Comment. Math. Univ. Carolin. 58 (2017) 359–369, Example 2.1 and Theorem 2.2 (2) (which builds
on J. J. Charatonik and W. J. Charatonik, *Property of Kelley for the Cartesian products and
hyperspaces*, Proc. Amer. Math. Soc. 136 (2008) 341–346, Theorem 1):

* the helix `M = {((t, 0), t)}` over the circle `s = 0`;
* the arcs `A_n = {((n + t, 1/(n + t)), t)}` on the outer spiral and `B_n = {((t, 1/n), t)}` on the
  circle `s = 1/n` (`n ≥ 1`), which form a chain accumulating on `M`;
* the segment `Λ × {0}` and the mirror image of the chain under `τ × id`.

Here `K` is the closure of the union of the chain, the segment and the mirrored chain. Rather
than describing `K` explicitly, we record the one property of it that the strip argument needs:
every point of `K` has `s ≥ 0`, and every point of `K` with `s < 1/2` has angle `t` (it lies on
the helix over its own `t`-coordinate). This is closed, hence passes to the closure. It also gives
`K ∩ {s = 0} = M`. Taking the closure (instead of a closed formula for `K`) is our own shortcut.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

namespace Product

/-- The product `X × [0, 1]`. -/
abbrev P : Type := X × unitInterval

/-- The coordinate `s` of a point of `X × [0, 1]`. -/
def sP (p : P) : ℝ := p.1.val.2

/-- The angle `θ` of a point of `X × [0, 1]`. -/
def aP (p : P) : UnitAddCircle := p.1.val.1

/-- The interval coordinate `t` of a point of `X × [0, 1]`. -/
def tP (p : P) : ℝ := (p.2 : ℝ)

/-- The coordinate `s` is continuous. -/
theorem continuous_sP : Continuous sP :=
  continuous_snd.comp (continuous_subtypeVal.comp continuous_fst)

/-- The angle is continuous. -/
theorem continuous_aP : Continuous aP :=
  continuous_fst.comp (continuous_subtypeVal.comp continuous_fst)

/-- The coordinate `t` is continuous. -/
theorem continuous_tP : Continuous tP :=
  continuous_subtypeVal.comp continuous_snd

/-- Bounds on the coordinates from a bound on the distance. -/
theorem coord_lt_of_dist_lt {p q : P} {r : ℝ} (h : dist p q < r) :
    dist (aP p) (aP q) < r ∧ |sP p - sP q| < r ∧ |tP p - tP q| < r := by
  rw [Prod.dist_eq, Subtype.dist_eq, Prod.dist_eq, Subtype.dist_eq] at h
  simp only [max_lt_iff] at h
  exact ⟨h.1.1, by rw [← Real.dist_eq]; exact h.1.2, by rw [← Real.dist_eq]; exact h.2⟩

/-- A bound on the distance from bounds on the coordinates. -/
theorem dist_le_of_coord_le {p q : P} {r : ℝ} (ha : dist (aP p) (aP q) ≤ r)
    (hs : |sP p - sP q| ≤ r) (ht : |tP p - tP q| ≤ r) : dist p q ≤ r := by
  rw [Prod.dist_eq, Subtype.dist_eq, Prod.dist_eq, Subtype.dist_eq]
  simp only [max_le_iff]
  exact ⟨⟨ha, by rw [Real.dist_eq]; exact hs⟩, by rw [Real.dist_eq]; exact ht⟩

/-- Adding a natural number does not change a point of the circle. -/
theorem coe_add_nat (x : ℝ) (n : ℕ) : ((x + n : ℝ) : UnitAddCircle) = x := by
  rw [AddCircle.coe_add]
  simp only [add_eq_left]
  rw [AddCircle.coe_eq_zero_iff]
  exact ⟨n, by simp only [zsmul_eq_mul, Int.cast_natCast, mul_one]⟩

/-- The circle distance is at most the real distance. -/
theorem dist_coe_le (x y : ℝ) : dist (x : UnitAddCircle) (y : UnitAddCircle) ≤ |x - y| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq]
  simpa only [Int.cast_zero, sub_zero] using round_le (x - y) 0

/-! ### Points of `X` with `s < 0` -/

/-- A point of `X` with `s < 0` lies on the inner spiral: its angle is `-1/s`. -/
theorem ang_eq_of_sc_neg {p : X} (hp : p.val.2 < 0) :
    p.val.1 = ((-1 / p.val.2 : ℝ) : UnitAddCircle) := by
  rcases p.property with h | h | h
  · rcases h with h | h | h
    · exact absurd h hp.ne
    · exact absurd h.1 (not_lt.2 hp.le)
    · exact h.2.2
  · exact absurd h.2.1 (by linarith)
  · simp only [InY, tau] at h
    rcases h with h | h | h
    · linarith
    · linarith [h.2.1]
    · linarith [h.2.1]

/-! ### The involution `τ × id` -/

/-- `τ` is an involution. -/
theorem tau_tau (p : E) : tau (tau p) = p := by
  simp only [tau, sub_sub_cancel, Prod.mk.eta]

/-- `τ` maps `X` to itself. -/
theorem tau_mem {p : E} (hp : p ∈ XSet) : tau p ∈ XSet := by
  rcases hp with h | h | h
  · right; right; rw [tau_tau]; exact h
  · right; left
    simp only [InLam, tau] at h ⊢
    exact ⟨h.1, by linarith, by linarith⟩
  · left; exact h

/-- `τ` is continuous. -/
theorem continuous_tau : Continuous tau :=
  continuous_fst.prodMk (continuous_const.sub continuous_snd)

/-- `τ` as a map of `X`. -/
def tauXf (p : X) : X := ⟨tau p.val, tau_mem p.property⟩

/-- `τ` is continuous on `X`. -/
theorem continuous_tauXf : Continuous tauXf :=
  (continuous_tau.comp continuous_subtypeVal).subtype_mk _

/-- `τ` is an involution of `X`. -/
theorem tauXf_tauXf (p : X) : tauXf (tauXf p) = p := Subtype.ext (tau_tau p.val)

/-- `τ` as a homeomorphism of `X`. -/
def tauXh : X ≃ₜ X where
  toFun := tauXf
  invFun := tauXf
  left_inv := tauXf_tauXf
  right_inv := tauXf_tauXf
  continuous_toFun := continuous_tauXf
  continuous_invFun := continuous_tauXf

/-- `τ × id` as a homeomorphism of `X × [0, 1]`. -/
def tauP : P ≃ₜ P := tauXh.prodCongr (Homeomorph.refl _)

/-- `τ × id` acts on the first coordinate. -/
@[simp] theorem tauP_apply (p : P) : tauP p = (tauXf p.1, p.2) := rfl

/-- The inverse of `τ × id` is `τ × id`. -/
@[simp] theorem tauP_symm_apply (p : P) : tauP.symm p = (tauXf p.1, p.2) := rfl

/-- `τ × id` sends `s` to `4 - s`. -/
theorem sP_tauP (p : P) : sP (tauP p) = 4 - sP p := rfl

/-! ### The pieces of `K` -/

/-- The circle `s = 0` lies in `X`. -/
theorem mem_zero (t : ℝ) : ((t : UnitAddCircle), (0 : ℝ)) ∈ XSet := Or.inl (Or.inl rfl)

/-- The helix point `((t, 0), t)`. -/
def mPt (t : unitInterval) : P := (⟨(((t : ℝ) : UnitAddCircle), 0), mem_zero t⟩, t)

/-- The outer spiral (from `φ = 1` on) lies in `X`. -/
theorem outer_mem' {φ : ℝ} (hφ : 1 ≤ φ) : outer φ ∈ XSet := by
  left; right; left
  have h0 : 0 < φ := by linarith
  refine ⟨by simp only [outer]; positivity, ?_, Or.inl ?_⟩
  · simp only [outer]
    rw [div_le_one h0]; exact hφ
  · simp only [outer, one_div, div_inv_eq_mul, one_mul]

/-- The inner spiral (from `φ = 1` on) lies in `X`. -/
theorem inner_mem' {φ : ℝ} (hφ : 1 ≤ φ) : inner φ ∈ XSet := by
  left; right; right
  have h0 : 0 < φ := by linarith
  simp only [inner]
  refine ⟨?_, ?_, ?_⟩
  · rw [le_div_iff₀ h0]; linarith
  · exact div_neg_of_neg_of_pos (by norm_num) h0
  · congr 1; field_simp

/-- The circle `s = 1/(n + 1)` lies in `X`. -/
theorem circ_mem' (n : ℕ) (t : ℝ) : circ (1 / ((n : ℝ) + 1)) t ∈ XSet := by
  left; right; left
  have h0 : (0 : ℝ) < n + 1 := by positivity
  simp only [circ]
  refine ⟨by positivity, ?_, Or.inr ⟨n + 1, by push_cast; field_simp⟩⟩
  rw [div_le_one h0]; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]

/-- The spiral parameter `n + 1 + t` is at least `1`. -/
theorem one_le_add (n : ℕ) (t : unitInterval) : 1 ≤ (n : ℝ) + 1 + t := by
  have := t.property.1
  have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  linarith

/-- The point `((n + 1 + t, 1/(n + 1 + t)), t)` of `A_{n+1}`. -/
def aPt (n : ℕ) (t : unitInterval) : P := (⟨outer (n + 1 + t), outer_mem' (one_le_add n t)⟩, t)

/-- The point `((t, 1/(n + 1)), t)` of `B_{n+1}`. -/
def bPt (n : ℕ) (t : unitInterval) : P := (⟨circ (1 / ((n : ℝ) + 1)) t, circ_mem' n t⟩, t)

/-- The point `((n + 1 + t, -1/(n + 1 + t)), t)` of the inner-spiral copy `M_{n+1}` of `M`. -/
def mnPt (n : ℕ) (t : unitInterval) : P := (⟨inner (n + 1 + t), inner_mem' (one_le_add n t)⟩, t)

/-- The segment `Λ` lies in `X`. -/
theorem lam_mem' (u : Icc (1 : ℝ) 3) : ((0 : UnitAddCircle), (u : ℝ)) ∈ XSet :=
  Or.inr (Or.inl ⟨rfl, u.property.1, u.property.2⟩)

/-- The point `((0, u), 0)` of `Λ × {0}`, with `u` clamped to `[1, 3]`. -/
def lPt (u : ℝ) : P :=
  (⟨(0, (projIcc (1 : ℝ) 3 (by norm_num) u : ℝ)), lam_mem' _⟩, 0)

/-- The helix parametrization is continuous. -/
theorem continuous_mPt : Continuous mPt := by
  refine Continuous.prodMk (Continuous.subtype_mk ?_ _) continuous_id
  exact (continuous_quotient_mk'.comp continuous_subtypeVal).prodMk continuous_const

/-- The parametrization of `A_{n+1}` is continuous. -/
theorem continuous_aPt (n : ℕ) : Continuous (aPt n) := by
  refine Continuous.prodMk (Continuous.subtype_mk ?_ _) continuous_id
  have h1 : Continuous fun t : unitInterval => (n : ℝ) + 1 + t :=
    continuous_const.add continuous_subtypeVal
  refine (continuous_quotient_mk'.comp h1).prodMk ?_
  exact continuous_const.div h1 fun t => (by linarith [one_le_add n t])

/-- The parametrization of `M_{n+1}` is continuous. -/
theorem continuous_mnPt (n : ℕ) : Continuous (mnPt n) := by
  refine Continuous.prodMk (Continuous.subtype_mk ?_ _) continuous_id
  have h1 : Continuous fun t : unitInterval => (n : ℝ) + 1 + t :=
    continuous_const.add continuous_subtypeVal
  refine (continuous_quotient_mk'.comp h1).prodMk ?_
  exact continuous_const.div h1 fun t => (by linarith [one_le_add n t])

/-- The parametrization of `B_{n+1}` is continuous. -/
theorem continuous_bPt (n : ℕ) : Continuous (bPt n) := by
  refine Continuous.prodMk (Continuous.subtype_mk ?_ _) continuous_id
  exact (continuous_quotient_mk'.comp continuous_subtypeVal).prodMk continuous_const

/-- The parametrization of `Λ × {0}` is continuous. -/
theorem continuous_lPt : Continuous lPt := by
  refine Continuous.prodMk (Continuous.subtype_mk ?_ _) continuous_const
  exact continuous_const.prodMk (continuous_subtypeVal.comp continuous_projIcc)

/-- The helix `M`. -/
def Mset : Set P := range mPt

/-- The arcs `A_{n+1} ∪ B_{n+1}`. -/
def ABset (n : ℕ) : Set P := range (aPt n) ∪ range (bPt n)

/-- The chain `⋃ (A_n ∪ B_n)`. -/
def chain : Set P := ⋃ n, ABset n

/-- The segment `Λ × {0}`. -/
def Lam0 : Set P := range lPt

/-- The union of the chain, the segment and the mirrored chain. -/
def Gset : Set P := chain ∪ Lam0 ∪ tauP '' chain

/-- The subcontinuum `K` of `X × [0, 1]`. -/
def Kset : Set P := closure Gset

/-! ### Connectedness -/

/-- `A_{n+1}` and `B_{n+1}` meet at `t = 0`. -/
theorem aPt_zero (n : ℕ) : aPt n 0 = bPt n 0 := by
  refine Prod.ext (Subtype.ext (Prod.ext ?_ ?_)) rfl
  · simp only [aPt, bPt, outer, circ, Set.Icc.coe_zero, add_zero]
    have := coe_add_nat 0 (n + 1)
    push_cast at this
    simpa only [AddSubgroup.mem_zmultiples, QuotientAddGroup.mk_add_of_mem,
        QuotientAddGroup.mk_zero, QuotientAddGroup.eq_zero_iff, zero_add] using this
  · simp only [aPt, outer, Icc.coe_zero, add_zero, AddSubgroup.mem_zmultiples,
      QuotientAddGroup.mk_add_of_mem, one_div, bPt, circ, QuotientAddGroup.mk_zero]

/-- `A_{n+1}` and `B_{n+2}` meet at `t = 1`. -/
theorem aPt_one (n : ℕ) : aPt n 1 = bPt (n + 1) 1 := by
  refine Prod.ext (Subtype.ext (Prod.ext ?_ ?_)) rfl
  · simp only [aPt, bPt, outer, circ, Set.Icc.coe_one]
    have := coe_add_nat 1 (n + 1)
    push_cast at this
    rw [← this]; congr 1; ring
  · simp only [aPt, bPt, outer, circ, Set.Icc.coe_one]
    push_cast; ring

/-- `A_{n+1} ∪ B_{n+1}` is preconnected. -/
theorem isPreconnected_ABset (n : ℕ) : IsPreconnected (ABset n) :=
  (isPreconnected_range (continuous_aPt n)).union (aPt n 0) (mem_range_self _)
    (by rw [aPt_zero]; exact mem_range_self _) (isPreconnected_range (continuous_bPt n))

/-- The chain `⋃ (A_n ∪ B_n)` is connected. -/
theorem isConnected_chain : IsConnected chain := by
  refine ⟨⟨aPt 0 0, mem_iUnion.2 ⟨0, Or.inl (mem_range_self _)⟩⟩, ?_⟩
  refine IsPreconnected.iUnion_of_chain isPreconnected_ABset fun n => ?_
  exact ⟨aPt n 1, Or.inl (mem_range_self _), Or.inr ⟨1, (aPt_one n).symm⟩⟩

/-- The chain meets `Λ × {0}` at `(q_1, 0)`. -/
theorem bPt_zero_zero : bPt 0 0 = lPt 1 := by
  refine Prod.ext (Subtype.ext (Prod.ext ?_ ?_)) rfl
  · simp only [bPt, circ, Icc.coe_zero, QuotientAddGroup.mk_zero, CharP.cast_eq_zero, zero_add,
      ne_eq, one_ne_zero, not_false_eq_true, div_self, lPt, projIcc_left]
  · simp only [bPt, circ, Icc.coe_zero, QuotientAddGroup.mk_zero, CharP.cast_eq_zero, zero_add,
      ne_eq, one_ne_zero, not_false_eq_true, div_self, lPt, projIcc, Nat.one_le_ofNat,
      inf_of_le_right, max_self]

/-- The union of the chain, the segment and the mirrored chain is connected. -/
theorem isConnected_Gset : IsConnected Gset := by
  have h1 : IsConnected (chain ∪ Lam0) := by
    refine isConnected_chain.union ⟨bPt 0 0, mem_iUnion.2 ⟨0, Or.inr (mem_range_self _)⟩,
      ⟨1, bPt_zero_zero.symm⟩⟩ (isConnected_range continuous_lPt)
  refine h1.union ⟨tauP (bPt 0 0), ?_, ?_⟩
    (isConnected_chain.image _ tauP.continuous.continuousOn)
  · right
    refine ⟨3, ?_⟩
    refine Prod.ext (Subtype.ext (Prod.ext ?_ ?_)) rfl
    · simp only [lPt, projIcc_right, bPt, circ, Icc.coe_zero, QuotientAddGroup.mk_zero,
        CharP.cast_eq_zero, zero_add, ne_eq, one_ne_zero, not_false_eq_true, div_self, tauP_apply,
        tauXf, tau]
    · simp [bPt, lPt, circ, tauXf, tau, projIcc]; norm_num
  · exact mem_image_of_mem _ (mem_iUnion.2 ⟨0, Or.inr (mem_range_self _)⟩)

/-- `K` is connected. -/
theorem isConnected_Kset : IsConnected Kset := isConnected_Gset.closure

/-- `K` is closed. -/
theorem isClosed_Kset : IsClosed Kset := isClosed_closure

/-! ### The helix lies in `K` -/

/-- Each point of `A_{n+1}` is within `1/(n + 1)` of the helix point with the same `t`. -/
theorem dist_aPt_mPt (n : ℕ) (t : unitInterval) :
    dist (aPt n t) (mPt t) ≤ 1 / ((n : ℝ) + 1) := by
  have h0 : (0 : ℝ) < n + 1 := by positivity
  have h1 := one_le_add n t
  apply dist_le_of_coord_le
  · simp only [aP, aPt, mPt, outer]
    have := coe_add_nat (t : ℝ) (n + 1)
    push_cast at this
    rw [show (n : ℝ) + 1 + t = t + (n + 1) by ring, this, dist_self]; positivity
  · simp only [sP, aPt, mPt, outer, sub_zero]
    rw [abs_of_pos (by positivity)]
    apply one_div_le_one_div_of_le h0
    linarith [t.property.1]
  · simp only [tP, aPt, mPt, sub_self, abs_zero]; positivity

/-- Each point of `M_{n+1}` is within `1/(n + 1)` of the helix point with the same `t`. -/
theorem dist_mnPt_mPt (n : ℕ) (t : unitInterval) :
    dist (mnPt n t) (mPt t) ≤ 1 / ((n : ℝ) + 1) := by
  have h0 : (0 : ℝ) < n + 1 := by positivity
  have h1 := one_le_add n t
  apply dist_le_of_coord_le
  · simp only [aP, mnPt, mPt, inner]
    have := coe_add_nat (t : ℝ) (n + 1)
    push_cast at this
    rw [show (n : ℝ) + 1 + t = t + (n + 1) by ring, this, dist_self]; positivity
  · simp only [sP, mnPt, mPt, inner, sub_zero]
    rw [abs_div, abs_neg, abs_one, abs_of_pos (by positivity : (0 : ℝ) < n + 1 + t)]
    apply one_div_le_one_div_of_le h0
    linarith [t.property.1]
  · simp only [tP, mnPt, mPt, sub_self, abs_zero]; positivity

/-- Some `1/(N + 1)` is below a given positive number. -/
theorem exists_nat_one_div_lt' {ε : ℝ} (hε : 0 < ε) : ∃ N : ℕ, 1 / ((N : ℝ) + 1) < ε :=
  exists_nat_one_div_lt hε

/-- The helix lies in the closure of the chain. -/
theorem Mset_subset_closure_chain : Mset ⊆ closure chain := by
  rintro _ ⟨t, rfl⟩
  refine Metric.mem_closure_iff.2 fun ε hε => ?_
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt' hε
  refine ⟨aPt N t, mem_iUnion.2 ⟨N, Or.inl (mem_range_self _)⟩, ?_⟩
  rw [dist_comm]
  exact (dist_aPt_mPt N t).trans_lt hN

/-- The helix lies in `K`. -/
theorem Mset_subset_Kset : Mset ⊆ Kset :=
  Mset_subset_closure_chain.trans (closure_mono (subset_union_left.trans subset_union_left))

/-- The helix is compact. -/
theorem isCompact_Mset : IsCompact Mset := isCompact_range continuous_mPt

/-- The helix is connected. -/
theorem isConnected_Mset : IsConnected Mset := isConnected_range continuous_mPt

/-! ### The key property of `K` -/

/-- The closed set of points with `s ≥ 0` that lie on the helix over their `t`-coordinate when
`s < 1/2`. -/
def Sgood : Set P := {p | 0 ≤ sP p} ∩ ({p | 1 / 2 ≤ sP p} ∪ {p | aP p = (tP p : UnitAddCircle)})

/-- The set `Sgood` is closed. -/
theorem isClosed_Sgood : IsClosed Sgood := by
  refine (isClosed_le continuous_const continuous_sP).inter
    ((isClosed_le continuous_const continuous_sP).union ?_)
  exact isClosed_eq continuous_aP (continuous_quotient_mk'.comp continuous_tP)

/-- The chain lies in `Sgood`. -/
theorem chain_subset_Sgood : chain ⊆ Sgood := by
  intro p hp
  obtain ⟨n, hn⟩ := mem_iUnion.1 hp
  rcases hn with ⟨t, rfl⟩ | ⟨t, rfl⟩
  · refine ⟨?_, Or.inr ?_⟩
    · simp only [mem_ofPred_eq, sP, aPt, outer]
      have := one_le_add n t; positivity
    · change (((n : ℝ) + 1 + t : ℝ) : UnitAddCircle) = ((t : ℝ) : UnitAddCircle)
      have := coe_add_nat (t : ℝ) (n + 1)
      push_cast at this
      rw [show (n : ℝ) + 1 + t = t + (n + 1) by ring, this]
  · exact ⟨by simp only [mem_ofPred_eq, sP, bPt, circ]; positivity, Or.inr rfl⟩

/-- The generating set of `K` lies in `Sgood`. -/
theorem Gset_subset_Sgood : Gset ⊆ Sgood := by
  rintro p ((hp | ⟨u, rfl⟩) | ⟨q, hq, rfl⟩)
  · exact chain_subset_Sgood hp
  · have := (projIcc (1 : ℝ) 3 (by norm_num) u).property
    refine ⟨?_, Or.inl ?_⟩ <;> simp only [mem_ofPred_eq, sP, lPt] <;> linarith [this.1]
  · have hq' := chain_subset_Sgood hq
    have : sP q ≤ 1 := by
      obtain ⟨n, hn⟩ := mem_iUnion.1 hq
      have h0 : (1 : ℝ) ≤ n + 1 := by linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
      rcases hn with ⟨t, rfl⟩ | ⟨t, rfl⟩
      · simp only [sP, aPt, outer]
        rw [div_le_one (by linarith [one_le_add n t])]; exact one_le_add n t
      · simp only [sP, bPt, circ]
        rw [div_le_one (by linarith)]; exact h0
    refine ⟨?_, Or.inl ?_⟩ <;> simp only [mem_ofPred_eq, sP_tauP] <;> linarith

/-- `K` lies in `Sgood`. -/
theorem Kset_subset_Sgood : Kset ⊆ Sgood :=
  closure_minimal Gset_subset_Sgood isClosed_Sgood

/-- Points of `K` have `s ≥ 0`. -/
theorem sP_nonneg_of_mem {k : P} (hk : k ∈ Kset) : 0 ≤ sP k := (Kset_subset_Sgood hk).1

/-- Points of `K` with `s < 1/2` have angle `t`. -/
theorem aP_eq_of_mem {k : P} (hk : k ∈ Kset) (hs : sP k < 1 / 2) :
    aP k = (tP k : UnitAddCircle) :=
  ((Kset_subset_Sgood hk).2.resolve_left (not_le.2 hs))

/-- `K ∩ {s = 0} ⊆ M`. -/
theorem mem_Mset_of_mem {k : P} (hk : k ∈ Kset) (hs : sP k = 0) : k ∈ Mset := by
  refine ⟨k.2, Prod.ext (Subtype.ext (Prod.ext ?_ ?_)) ?_⟩
  · exact (aP_eq_of_mem hk (by rw [hs]; norm_num)).symm
  · exact hs.symm
  · rfl

/-! ### Symmetry -/

/-- `τ × id` is an involution. -/
theorem tauP_tauP (p : P) : tauP (tauP p) = p := Prod.ext (tauXf_tauXf p.1) rfl

/-- `τ × id` maps `Λ × {0}` into itself. -/
theorem tauP_image_Lam0 : tauP '' Lam0 ⊆ Lam0 := by
  rintro _ ⟨_, ⟨u, rfl⟩, rfl⟩
  set c := projIcc (1 : ℝ) 3 (by norm_num) u
  have hc : 4 - (c : ℝ) ∈ Icc (1 : ℝ) 3 := ⟨by linarith [c.property.2], by linarith [c.property.1]⟩
  refine ⟨4 - c, Prod.ext (Subtype.ext (Prod.ext rfl ?_)) rfl⟩
  simp only [lPt, tauP_apply, tauXf, tau, projIcc_of_mem _ hc, c]

/-- `τ × id` maps the generating set of `K` into itself. -/
theorem tauP_image_Gset : tauP '' Gset ⊆ Gset := by
  rintro _ ⟨p, (hp | hp) | ⟨q, hq, rfl⟩, rfl⟩
  · exact Or.inr (mem_image_of_mem _ hp)
  · exact Or.inl (Or.inr (tauP_image_Lam0 (mem_image_of_mem _ hp)))
  · rw [tauP_tauP]; exact Or.inl (Or.inl hq)

/-- `τ × id` maps `K` into itself. -/
theorem tauP_image_Kset : tauP '' Kset ⊆ Kset := by
  rw [Kset, tauP.image_closure]
  exact closure_mono tauP_image_Gset

/-- The inverse of `τ × id` maps `K` into itself. -/
theorem tauP_symm_image_Kset : tauP.symm '' Kset ⊆ Kset := tauP_image_Kset

end Product

end TopologyByExample.OpenProblems.Solutions.KelleySpiral

end
end _Consolidated_007

-- Source: KelleySpiral/Kelley.lean
section _Consolidated_008

/-!
# The doubled spiral continuum has the property of Kelley

This is part (1) of Theorem 2.2 of E. Castañeda-Alvarado and I. Vidal-Escobar, *Property of being
semi-Kelley for the cartesian products and hyperspaces*, Comment. Math. Univ. Carolin. 58 (2017)
359–369 (for the first copy alone, part (1.1) of Theorem 1 of J. J. Charatonik and
W. J. Charatonik, *Property of Kelley for the Cartesian products and hyperspaces*, Proc. Amer.
Math. Soc. 136 (2008) 341–346). The metric form of Kelley's condition holds at points of the
limit circle `R` (`metricKelleyAt_of_sc_eq_zero`) and at points off it with `s ≤ 2`
(`metricKelleyAt_of_sc_ne_zero`); the remaining points are carried there by the isometric
involution `τ`, and `hasPropertyOfKelley_of_metricKelleyAt` turns the metric form into the
Vietoris-neighbourhood form used by `HasPropertyOfKelley`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Metric
open TopologyByExample.OpenProblems.Solutions.WijsmanBaire
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.KelleySpiral

/-- Kelley's condition (metric form) is carried back along an isometric bijection. -/
theorem metricKelleyAt_of_isometryEquiv {α : Type*} [MetricSpace α] (e : α ≃ᵢ α) {x : α}
    {K : Set α} (h : MetricKelleyAt (e x) (e '' K)) : MetricKelleyAt x K := by
  intro ε hε
  obtain ⟨δ, hδ, hL⟩ := h ε hε
  refine ⟨δ, hδ, fun y hy => ?_⟩
  obtain ⟨L, hLc, hLconn, hyL, hLK⟩ := hL (e y) (by rwa [e.dist_eq])
  refine ⟨e.symm '' L, (e.symm.toHomeomorph.isClosed_image).2 hLc,
    hLconn.image _ e.symm.continuous.continuousOn, ⟨e y, hyL, by simp⟩, ?_, ?_⟩
  · rintro _ ⟨l, hl, rfl⟩
    obtain ⟨_, ⟨k, hk, rfl⟩, hd⟩ := mem_thickening_iff.1 (hLK.1 hl)
    exact mem_thickening_iff.2 ⟨k, hk, by rw [← e.dist_eq]; simpa using hd⟩
  · intro k hk
    obtain ⟨l, hl, hd⟩ := mem_thickening_iff.1 (hLK.2 ⟨k, hk, rfl⟩)
    exact mem_thickening_iff.2 ⟨e.symm l, ⟨l, hl, rfl⟩, by
      rw [← e.dist_eq]; simpa only [IsometryEquiv.apply_symm_apply] using hd⟩

/-- Kelley's condition (metric form) at points with `s ≤ 2`. -/
theorem metricKelleyAt_of_sc_le_two {K : Set X} (hKc : IsClosed K) (hK : IsConnected K)
    {x : X} (hx : x ∈ K) (h2 : sc x ≤ 2) : MetricKelleyAt x K := by
  by_cases h0 : sc x = 0
  · exact metricKelleyAt_of_sc_eq_zero hKc hK hx h0
  · exact metricKelleyAt_of_sc_ne_zero hKc hK hx h0 h2

/-- Kelley's condition (metric form) at every point of every subcontinuum of `X`. -/
theorem metricKelleyAt_X {K : Set X} (hKc : IsClosed K) (hK : IsConnected K) {x : X}
    (hx : x ∈ K) : MetricKelleyAt x K := by
  by_cases h2 : sc x ≤ 2
  · exact metricKelleyAt_of_sc_le_two hKc hK hx h2
  · apply metricKelleyAt_of_isometryEquiv tauX
    refine metricKelleyAt_of_sc_le_two ((tauX.toHomeomorph.isClosed_image).2 hKc)
      (hK.image _ tauX.continuous.continuousOn) ⟨x, hx, rfl⟩ ?_
    rw [sc_tauX]
    linarith

/-- **The doubled spiral continuum has the property of Kelley.** -/
theorem hasPropertyOfKelley_X : HasPropertyOfKelley X :=
  hasPropertyOfKelley_of_metricKelleyAt isMetricContinuum_X.1
    fun _ _ hKc hK hx => metricKelleyAt_X hKc hK hx

end TopologyByExample.OpenProblems.Solutions.KelleySpiral

end
end _Consolidated_008
