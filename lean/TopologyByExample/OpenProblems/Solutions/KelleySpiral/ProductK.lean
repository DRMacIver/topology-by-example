/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Defs
public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Hyper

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
  exact ⟨n, by simp⟩

/-- The circle distance is at most the real distance. -/
theorem dist_coe_le (x y : ℝ) : dist (x : UnitAddCircle) (y : UnitAddCircle) ≤ |x - y| := by
  rw [dist_eq_norm, ← AddCircle.coe_sub, UnitAddCircle.norm_eq]
  simpa using round_le (x - y) 0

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
  simp [tau]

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
  · simp [outer]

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
    simpa using this
  · simp [aPt, bPt, outer, circ]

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
  · simp [bPt, lPt, circ]
  · simp [bPt, lPt, circ, projIcc]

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
    · simp [bPt, lPt, circ, tauXf, tau]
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
