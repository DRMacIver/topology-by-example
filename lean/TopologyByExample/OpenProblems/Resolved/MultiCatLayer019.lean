/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.Sets.VietorisTopology
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.CompactOpen
import Mathlib.Topology.Instances.AddCircle.Defs
import TopologyByExample.OpenProblems.Resolved.Helpers.IllanesContinuum
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer018
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part03

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer019`

DAG-level domain-clustered bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0928/Interval.lean
section _Consolidated_001

/-!
# Subcontinua meeting the ray

A connected height projection is an interval. Whenever its lowest
height is positive the whole subcontinuum is a graph interval.
Three sufficiently large tip coordinates force that interval to
contain an integer.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

theorem los_nn (a : A) (i : L) : 0 ≤ loss a i := by
  obtain ⟨x, _, hx⟩ := (tip_max a i).1
  apply sub_nonneg.mpr
  rw [← hx]
  obtain ⟨j, t, ht, he⟩ := mem_iUnion.mp x.property.1.2
  change pos x i ≤ 1
  rw [show pos x = arm j t from he.symm, arm, Pi.single_apply]
  split
  · exact ht.2
  · norm_num

theorem hi_nn (a : A) : 0 ≤ hi a := by
  obtain ⟨x, _, hx⟩ := (hi_max a).1
  rw [← hx]
  exact x.property.1.1.1

theorem lo_nn (a : A) : 0 ≤ lo a := by
  obtain ⟨x, _, hx⟩ := (lo_min a).1
  rw [← hx]
  exact x.property.1.1.1

theorem lo_hi (a : A) : lo a ≤ hi a := (lo_min a).2 (hi_max a).1

theorem run_mem {a : A} {t : ℝ} (ht : 0 ≤ t)
    (hl : lo a ≤ z t) (hu : z t ≤ hi a) : run t ∈ pts a := by
  have hm := (a.property.image TbeOp0928.ht ht_c.continuousOn).isPreconnected.ordConnected
  obtain ⟨x, hx, he⟩ := hm.out (lo_min a).1 (hi_max a).1 ⟨hl, hu⟩
  rcases cases_X x with h | ⟨s, hs, rfl⟩
  · exact ((z_pos ht).ne' (he.symm.trans h)).elim
  · rw [run_ht hs] at he
    rwa [← z_anti.injOn hs ht he]

theorem tip_hit {a : A} {n : ℕ} (h : run n ∈ pts a) : loss a n = 0 := by
  have he := (tip_max a n).2 ⟨_, h, rfl⟩
  change pos (run n) n ≤ tip a n at he
  rw [run_pos (by positivity), walk_nat, arm, Pi.single_eq_same] at he
  exact le_antisymm (sub_nonpos.mpr he) (los_nn ..)

theorem lo_pos {a : A} (ha : 0 < hi a) (hn : ∃ i, 0 < loss a i) : 0 < lo a := by
  obtain ⟨i, h⟩ := hn
  obtain ⟨k, hk⟩ := exists_nat_gt (hi a)⁻¹
  let n := 3 * k + i.val
  have he : (n : L) = i := by
    apply Fin.ext
    rw [Fin.val_natCast]
    unfold n
    omega
  by_contra! hh
  have hp : z n ≤ hi a := (inv_le_comm₀ (by positivity) ha).mpr (by unfold n; push_cast; linarith)
  exact h.ne' (he ▸ tip_hit (run_mem (by positivity) (hh.trans (z_pos (by positivity)).le) hp))

/-- An interval specified by its two extremal heights. -/
structure Segment (a : A) (s t : ℝ) : Prop where
  start : 0 ≤ s
  order : s ≤ t
  first : hi a = z s
  last : lo a = z t

theorem segment_exists {a : A} (h : 0 < lo a) : ∃ s t, Segment a s t := by
  obtain ⟨x, _, hx⟩ := (hi_max a).1
  obtain ⟨y, _, hy⟩ := (lo_min a).1
  rcases cases_X x with e | ⟨s, hs, rfl⟩
  · linarith [lo_hi a]
  rcases cases_X y with e | ⟨t, ht, rfl⟩
  · linarith
  rw [run_ht hs] at hx
  rw [run_ht ht] at hy
  refine ⟨s, t, hs, ?_, hx.symm, hy.symm⟩
  by_contra! hh
  linarith [z_anti ht hs hh, lo_hi a]

theorem Segment.mem {a : A} {s t y : ℝ} (h : Segment a s t) (hy : y ∈ Icc s t) :
    run y ∈ pts a := by
  have hn := h.start.trans hy.1
  apply run_mem hn
  · rw [h.last]
    exact z_anti.antitoneOn hn (h.start.trans h.order) hy.2
  · rw [h.first]
    exact z_anti.antitoneOn h.start hn hy.1

theorem Segment.eq_image {a : A} {s t : ℝ} (h : Segment a s t) :
    pts a = run '' Icc s t := by
  refine Subset.antisymm ?_ (image_subset_iff.mpr fun _ => h.mem)
  intro x hx
  have hl := (lo_min a).2 ⟨x, hx, rfl⟩
  have hu := (hi_max a).2 ⟨x, hx, rfl⟩
  rw [h.first] at hu
  rw [h.last] at hl
  have ht := h.start.trans h.order
  rcases cases_X x with he | ⟨u, hu', rfl⟩
  · linarith [z_pos ht]
  rw [run_ht hu'] at hl hu
  refine ⟨u, ⟨?_, ?_⟩, rfl⟩
  · by_contra! he
    exact (z_anti hu' h.start he).not_ge hu
  · by_contra! he
    exact (z_anti ht hu' he).not_ge hl

theorem segment_of_bounds {s t : ℝ} (hs : 0 ≤ s) (hst : s ≤ t) :
    ∃ a, Segment a s t := by
  have hc := (isConnected_Icc hst).image run run_c.continuousOn
  let a : A := ⟨⟨⟨_, isCompact_Icc.image run_c⟩, hc.1⟩, hc⟩
  have ht := hs.trans hst
  refine ⟨a, hs, hst, ?_, ?_⟩
  · refine le_antisymm ?_ ((hi_max a).2 ⟨_, ⟨s, left_mem_Icc.mpr hst, rfl⟩, run_ht hs⟩)
    obtain ⟨x, hx, he⟩ := (hi_max a).1
    obtain ⟨u, hu, rfl⟩ := (show x ∈ run '' Icc s t from hx)
    rw [← he, run_ht (hs.trans hu.1)]
    exact z_anti.antitoneOn hs (hs.trans hu.1) hu.1
  · refine le_antisymm ((lo_min a).2 ⟨_, ⟨t, right_mem_Icc.mpr hst, rfl⟩, run_ht ht⟩) ?_
    obtain ⟨x, hx, he⟩ := (lo_min a).1
    obtain ⟨u, hu, rfl⟩ := (show x ∈ run '' Icc s t from hx)
    rw [← he, run_ht (hs.trans hu.1)]
    exact z_anti.antitoneOn (hs.trans hu.1) ht hu.2

theorem near_tip {a : A} {s t : ℝ} (h : Segment a s t) {i : L} (hp : loss a i < 1) :
    ∃ (y : ℝ) (n : ℕ), y ∈ Icc s t ∧ (n : L) = i ∧ loss a i = 2 * |y - n| := by
  obtain ⟨x, hx, he⟩ := (tip_max a i).1
  rw [h.eq_image] at hx
  obtain ⟨y, hy, rfl⟩ := hx
  change pos (run y) i = tip a i at he
  rw [run_pos (h.start.trans hy.1), walk, arm, Pi.single_apply] at he
  unfold loss at hp
  split at he
  · next hh =>
      refine ⟨y, ⌊y + 1 / 2⌋₊, hy, hh.symm, ?_⟩
      unfold loss
      linarith
  · linarith

theorem len {a : A} {s t : ℝ} (h : Segment a s t)
    (hp : ∀ i, loss a i < 1 / 2) : 1 ≤ t - s := by
  have hl (i : L) : ∃ n : ℕ, (n : L) = i ∧ s - 1 / 4 < n ∧ n < t + 1 / 4 := by
    obtain ⟨y, n, hy, hn, he⟩ := near_tip h (show loss a i < 1 by linarith [hp i])
    exact ⟨n, hn, by linarith [hy.1, hp i, le_abs_self (y - n)],
      by linarith [hy.2, hp i, neg_le_abs (y - n)]⟩
  obtain ⟨n, hn, n₁, n₂⟩ := hl 0
  obtain ⟨m, hm, m₁, m₂⟩ := hl 1
  obtain ⟨k, hk, k₁, k₂⟩ := hl 2
  by_contra! he
  have hd {u v : ℕ} (hu : (u : ℝ) < t + 1 / 4) (hv : s - 1 / 4 < v) : u < v + 2 := by
    exact_mod_cast (by linarith : (u : ℝ) < v + 2)
  have hn' := congrArg Fin.val hn
  have hm' := congrArg Fin.val hm
  have hk' := congrArg Fin.val hk
  simp only [Fin.val_natCast] at hn' hm' hk'
  have := hd n₂ m₁
  have := hd m₂ n₁
  have := hd k₂ m₁
  have := hd m₂ k₁
  have := hd k₂ n₁
  have := hd n₂ k₁
  omega

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_001

-- Source: TbeOp0928/Phase.lean
section _Consolidated_002

/-!
# Phase coordinates on the boundary triangle

Identify the three successive unit edges with equal arcs of the circle.
The equivalence of the phase and the weight coordinates covers shared
vertices, including the seam between the third and the first edges.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

open Knaster54.Winding hiding L

/-- Radians per unit of the ray parameter. -/
def step : ℝ := 2 * Real.pi / 3

theorem step_pos : 0 < step := by unfold step; positivity

theorem step_three : step * 3 = 2 * Real.pi := by unfold step; ring

/-- Angular coordinate of a point on an edge of the triangle. -/
def phase (i : L) (u : unitInterval) : Phase := ((step * (i.val + u) : ℝ) : Phase)

theorem phase_nat (k : ℕ) (u : unitInterval) :
    phase (k : L) u = ((step * (k + u) : ℝ) : Phase) := by
  have he : ((k % 3 : ℕ) : ℝ) + 3 * ((k / 3 : ℕ) : ℝ) = k := by
    exact_mod_cast Nat.mod_add_div k 3
  have h : step * ((k : ℝ) + u) =
      step * (((k % 3 : ℕ) : ℝ) + u) + (k / 3 : ℕ) • (2 * Real.pi) := by
    conv_lhs => rw [← he]
    rw [nsmul_eq_mul, ← step_three]
    ring
  unfold phase L
  rw [Fin.val_natCast, h, AddCircle.coe_add, AddCircle.coe_nsmul, AddCircle.coe_period,
    smul_zero, add_zero]

private theorem phase_inj {s t : ℝ} (hs : s ∈ Ico (0 : ℝ) 3) (ht : t ∈ Ico (0 : ℝ) 3)
    (h : ((step * s : ℝ) : Phase) = ((step * t : ℝ) : Phase)) : s = t := by
  have : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
  have hm (w : ℝ) (hw : w ∈ Ico (0 : ℝ) 3) : step * w ∈ Ico 0 (0 + 2 * Real.pi) := by
    rw [zero_add, ← step_three]
    exact ⟨mul_nonneg step_pos.le hw.1, mul_lt_mul_of_pos_left hw.2 step_pos⟩
  exact mul_left_cancel₀ step_pos.ne'
    ((AddCircle.coe_eq_coe_iff_of_mem_Ico (hm s hs) (hm t ht)).mp h)

private theorem phase_interval {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 3) (ht : t ∈ Icc (0 : ℝ) 3) :
    ((step * s : ℝ) : Phase) = ((step * t : ℝ) : Phase) ↔
      s = t ∨ (s = 0 ∧ t = 3) ∨ (s = 3 ∧ t = 0) := by
  have he : ((step * 3 : ℝ) : Phase) = ((step * 0 : ℝ) : Phase) := by
    rw [step_three, AddCircle.coe_period, mul_zero, AddCircle.coe_zero]
  have h0 : (0 : ℝ) ∈ Ico (0 : ℝ) 3 := by norm_num
  constructor
  · intro h
    rcases hs.2.eq_or_lt with h' | h' <;> rcases ht.2.eq_or_lt with k | k
    · exact Or.inl (h'.trans k.symm)
    · exact Or.inr (Or.inr ⟨h', phase_inj ⟨ht.1, k⟩ h0 (h.symm.trans (h' ▸ he))⟩)
    · exact Or.inr (Or.inl ⟨phase_inj ⟨hs.1, h'⟩ h0 (h.trans (k ▸ he)), k⟩)
    · exact Or.inl (phase_inj ⟨hs.1, h'⟩ ⟨ht.1, k⟩ h)
  · rintro (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · exact he.symm
    · exact he

private theorem weights_iff (i j : L) (u v : unitInterval) :
    weights i u = weights j v ↔
      (i.val : ℝ) + u = j.val + (v : ℝ) ∨
        ((i.val : ℝ) + u = 0 ∧ (j.val : ℝ) + v = 3) ∨
        ((i.val : ℝ) + u = 3 ∧ (j.val : ℝ) + v = 0) := by
  have h0 := u.property.1
  have h1 := u.property.2
  have k0 := v.property.1
  have k1 := v.property.2
  have hu : u = 0 ↔ (u : ℝ) = 0 := Subtype.ext_iff
  have hv : v = 0 ↔ (v : ℝ) = 0 := Subtype.ext_iff
  fin_cases i <;> fin_cases j <;>
    norm_num [weights, arm, funext_iff, L, Fin.forall_fin_succ, Pi.single_apply] <;>
    grind

theorem phase_eq_iff (i j : L) (u v : unitInterval) :
    phase i u = phase j v ↔ weights i u = weights j v := by
  have hr (l : L) (x : unitInterval) : (l.val : ℝ) + x ∈ Icc (0 : ℝ) 3 := by
    have hl : (l.val : ℝ) ≤ 2 := by exact_mod_cast Nat.le_of_lt_succ l.isLt
    exact ⟨add_nonneg (Nat.cast_nonneg _) x.property.1, by linarith [x.property.2]⟩
  exact (phase_interval (hr i u) (hr j v)).trans (weights_iff i j u v).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_002

-- Source: TbeOp0928/Transfer.lean
section _Consolidated_003

/-!
# Passing to the two presentations of the hyperspace of subcontinua

The Vietoris topologies agree under the identity on underlying sets. For a compact
Hausdorff space the closed subsets are compact, so both conventions give the same
space of subcontinua.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

private def asClosed (a : A) : VietorisHyperspace X :=
  ⟨a.val, a.val.isCompact.isClosed, a.val.nonempty⟩

private theorem asClosed_cont : Continuous asClosed := by
  apply continuous_generateFrom_iff.2
  rintro _ (⟨U, ho, rfl⟩ | ⟨U, ho, rfl⟩)
  · exact (NonemptyCompacts.isOpen_subsets_of_isOpen ho).preimage continuous_subtypeVal
  · exact (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen ho).preimage continuous_subtypeVal

private def firstView : A ≃ₜ SubcontinuaHyperspace X where
  toFun a := ⟨asClosed a, a.val.isCompact, a.property⟩
  invFun a := ⟨IllanesContinuum.toNC ⟨a.val, a.property.2⟩, a.property.2⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := asClosed_cont.subtype_mk _
  continuous_invFun := by
    have hc : Continuous (fun a : SubcontinuaHyperspace X ↦
        (⟨a.val, a.property.2⟩ : SubcontinuumHyperspace X)) :=
      continuous_subtypeVal.subtype_mk _
    exact (IllanesContinuum.continuous_toNC.comp hc).subtype_mk _

private def secondView : A ≃ₜ SubcontinuumHyperspace X where
  toFun a := ⟨asClosed a, a.property⟩
  invFun a := ⟨IllanesContinuum.toNC a, a.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := asClosed_cont.subtype_mk _
  continuous_invFun := IllanesContinuum.continuous_toNC.subtype_mk _

private theorem fixed_point_pullback {Y : Type} [TopologicalSpace Y] (e : A ≃ₜ Y)
    (h : HasFixedPointProperty Y) : HasFixedPointProperty A := by
  intro f hf
  obtain ⟨y, hy⟩ := h (e ∘ f ∘ e.symm) (e.continuous.comp (hf.comp e.symm.continuous))
  exact ⟨e.symm y, e.injective (hy.trans (e.apply_symm_apply y).symm)⟩

/-- The ray and a fixed-point-free map on its connected hyperspace refute Rogers's assertion. -/
theorem disproved0928_of_not_fixed_point (h : ¬ HasFixedPointProperty A) :
    ¬ Opit1GeneralContinuaAlgCp.RogersTreeLikeSubcontinuaHyperspaceFPP :=
  fun hp ↦ h (fixed_point_pullback firstView (hp X tree_like))

/-- The same example refutes the second formulation with the compactness proof implicit. -/
theorem disproved1655_of_not_fixed_point (h : ¬ HasFixedPointProperty A) :
    ¬ PearlTopologyProceedings2.Lewis109RogersTreeLikeSubcontinuaHyperspaceFpp :=
  fun hp ↦ h (fixed_point_pullback secondView (hp X tree_like))

end TopologyByExample.OpenProblems.Solutions.TbeOp0928

end

end _Consolidated_003

-- Source: TbeOp2656/CompactOpen.lean
section _Consolidated_004

/-!
# Compact-open continuity for the orbit and its labelled subgroups

Each self-homeomorphism acts on every complex coordinate by a fractional linear
transformation. The three-point formulas give joint continuity of evaluation and
inverse evaluation, which suffices for the compact-open group operations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open RecentProgress3Part1

attribute [local instance] orbitTopology

theorem orbit_embedding : IsEmbedding fun a : orbitGroup ↦ pt a :=
  .induced orbit_valid.1.injective

theorem orbit_strong : Strong label := strong_label orbit_embedding

theorem coord_injective (j : Bool) : Function.Injective fun a : orbitGroup ↦ pt a j :=
  fun a b he ↦ Subtype.ext
    ((orbit_valid.1.freeAt_zero j).eq_of_frac_eq a.property b.property he)

variable {I X : Type} [Group X] [TopologicalSpace X]

/-- A uniquely homogeneous group whose topology and multiplication are given
coordinatewise by the orbit construction. -/
structure System (p : I → X →* orbitGroup) : Prop where
  left : IsLeftTopologicalGroup X
  unique : IsUniquelyHomogeneous X
  inducing : IsInducing (fun x i ↦ p i x)
  contains : ∀ (i : I) (a : label.ker), ∃ x, p i x = a.val

variable {p : I → X →* orbitGroup}

theorem System.continuous (h : System p) (i : I) : Continuous (p i) :=
  (continuous_apply i).comp h.inducing.continuous

theorem System.coord_continuous (h : System p) (i : I) (j : Bool) :
    Continuous (fun x ↦ pt (p i x) j) :=
  (continuous_apply j).comp (orbit_embedding.continuous.comp (h.continuous i))

theorem System.translate (h : System p) (f : X ≃ₜ X) (x : X) : f x = f 1 * x := by
  have he : f = leftShift h.left (f 1) :=
    (h.unique 1 (f 1)).unique rfl (mul_one _)
  exact Homeomorph.ext_iff.mp he x

theorem System.coord_frac (h : System p) (i : I) (j : Bool) (f : X ≃ₜ X) (x : X) :
    pt (p i (f x)) j = frac (p i (f 1)) j (pt (p i x) j) := by
  rw [h.translate f x, map_mul, Subgroup.coe_mul, orbit_valid.1.pt_mul (p i x).property]
  rfl

theorem System.references (h : System p) (i : I) (j : Bool) :
    ∃ a b c : X, ∀ f : X ≃ₜ X,
      Triple (pt (p i (f a)) j) (pt (p i (f b)) j) (pt (p i (f c)) j) := by
  obtain ⟨u, v, huv⟩ := label_noncomm
  have hn : u.val * v.val ≠ v.val * u.val := fun he ↦ huv (Subtype.ext he)
  obtain ⟨a, ha⟩ := h.contains i u
  obtain ⟨b, hb⟩ := h.contains i v
  refine ⟨a, b, 1, ?_⟩
  intro f
  have hi : Function.Injective (fun x : orbitGroup ↦ pt (p i (f 1) * x) j) :=
    (coord_injective j).comp (show Function.Injective (fun x ↦ p i (f 1) * x) from
      fun _ _ he ↦ mul_left_cancel he)
  have he (x : X) : p i (f x) = p i (f 1) * p i x :=
    (congrArg (p i) (h.translate f x)).trans (map_mul _ _ _)
  rw [he 1, he a, he b, ha, hb, map_one (p i)]
  have huv : u.val ≠ v.val := fun e ↦ hn (by rw [e])
  have hu : u.val ≠ 1 := fun e ↦ hn (by rw [e, one_mul, mul_one])
  have hv : v.val ≠ 1 := fun e ↦ hn (by rw [e, one_mul, mul_one])
  exact ⟨hi.ne huv, hi.ne hu, hi.ne hv⟩

variable {Z : Type} [TopologicalSpace Z]

theorem System.fourth (h : System p) (i : I) (j : Bool)
    {F : Z → (X ≃ₜ X)} (hf : ∀ x, Continuous fun z ↦ F z x)
    {x : Z → X} (hx : Continuous x) :
    Continuous (fun z ↦ pt (p i (F z (x z))) j) ∧
      Continuous (fun z ↦ pt (p i ((F z).symm (x z))) j) := by
  obtain ⟨a, b, c, ht⟩ := h.references i j
  let u := fun x ↦ pt (p i x) j
  have hu : Continuous u := h.coord_continuous i j
  have ht₀ : Triple (u a) (u b) (u c) := ht (Homeomorph.refl X)
  have he (f : X ≃ₜ X) (x : X) :
      Balanced (u a) (u b) (u c) (u x) (u (f a)) (u (f b)) (u (f c)) (u (f x)) := by
    have hd (y : X) : den (p i (f 1)) j (u y) ≠ 0 :=
      orbit_valid.1.den_pt (p i (f 1)).property (p i y).property j
    unfold u
    rw [h.coord_frac i j f a, h.coord_frac i j f b, h.coord_frac i j f c, h.coord_frac i j f x]
    exact balanced_frac (hd a) (hd b) (hd c) (hd x)
  constructor
  · exact continuous_fourth continuous_const continuous_const continuous_const
      (hu.comp hx) (hu.comp (hf a)) (hu.comp (hf b)) (hu.comp (hf c))
      (fun _ ↦ ht₀) (fun z ↦ ht (F z)) (fun z ↦ he (F z) (x z))
  · apply continuous_fourth (hu.comp (hf a)) (hu.comp (hf b)) (hu.comp (hf c)) (hu.comp hx)
      continuous_const continuous_const continuous_const
      (fun z ↦ ht (F z)) (fun _ ↦ ht₀)
    intro z
    simpa only [Homeomorph.apply_symm_apply, Function.comp_apply] using
      (he (F z) ((F z).symm (x z))).symm

theorem System.evaluate (h : System p) {F : Z → (X ≃ₜ X)}
    (hf : ∀ x, Continuous fun z ↦ F z x) {x : Z → X} (hx : Continuous x) :
    Continuous (fun z ↦ F z (x z)) ∧ Continuous (fun z ↦ (F z).symm (x z)) := by
  constructor
  · apply h.inducing.continuous_iff.mpr
    apply continuous_pi
    intro i
    exact orbit_embedding.toIsInducing.continuous_iff.mpr
      (continuous_pi fun j ↦ (h.fourth i j hf hx).1)
  · apply h.inducing.continuous_iff.mpr
    apply continuous_pi
    intro i
    exact orbit_embedding.toIsInducing.continuous_iff.mpr
      (continuous_pi fun j ↦ (h.fourth i j hf hx).2)

theorem System.compactOpen (h : System p) : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have he : IsInducing (Homeomorph.toContinuousMap (α := X) (β := X)) := .induced _
  have hf (x : X) : Continuous fun f : X ≃ₜ X ↦ f x := he.continuous.eval_const x
  constructor
  · apply he.continuous_iff.mpr
    apply ContinuousMap.continuous_of_continuous_uncurry
    let A := ((X ≃ₜ X) × (X ≃ₜ X)) × X
    have h₁ (x : X) : Continuous fun t : A ↦ t.1.1 x :=
      (hf x).comp (continuous_fst.comp continuous_fst)
    have h₂ (x : X) : Continuous fun t : A ↦ t.1.2 x :=
      (hf x).comp (continuous_snd.comp continuous_fst)
    exact (h.evaluate (F := fun t : A ↦ t.1.2) h₂
      (h.evaluate (F := fun t : A ↦ t.1.1) h₁ continuous_snd).1).1
  · apply he.continuous_iff.mpr
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact (h.evaluate (F := fun t : (X ≃ₜ X) × X ↦ t.1)
      (fun x ↦ (hf x).comp continuous_fst) continuous_snd).2

end TopologyByExample.OpenProblems.Solutions.TbeOp2656

end

end _Consolidated_004
