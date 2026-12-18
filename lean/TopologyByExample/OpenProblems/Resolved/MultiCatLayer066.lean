/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster, Evgenii Pavlov
-/
module

import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Order.Disjointed
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.EMetricSpace.Lipschitz
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.UnitInterval
import Mathlib.Algebra.EuclideanDomain.Basic
import Mathlib.Algebra.EuclideanDomain.Field
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Tactic.LinearCombination.Lemmas
import Mathlib.Topology.AlexandrovDiscrete
import Mathlib.Topology.Algebra.Group.Torsor
import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Path
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2Part02
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer030
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer049
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer060
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer063
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer064
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37Part02
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ2Part05
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1
public import TopologyByExample.OpenProblems.Resolved.TkachukCpVol4

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer066`

DAG-level domain-clustered bundle of 17 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0122.lean
section _Consolidated_001

/-!
# TBE-OP-0122: not every self-map of a tree-like continuum has a periodic point

We disprove `Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint`, Problem 2 of
H. Cook, W. T. Ingram and A. Lelek, *Eleven annotated problems about continua* (Open Problems in
Topology, 1990): does every continuous self-map of a tree-like continuum have a periodic point?

The witness is the tree-like continuum `TreeLike.PeriodicPointFree.Xm` with its continuous
self-map `TreeLike.PeriodicPointFree.fm`, which has no periodic points. The question was answered
negatively by P. Minc, *A periodic point free homeomorphism of a tree-like continuum*, Trans.
Amer. Math. Soc. 348 (1996), 1487-1519, Theorem 5.32 (read in part), whose construction is not the
one formalized here. The proof here follows the plan of P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), 1109-1121 (read
in full), whose maps have no periodic points of period at most a given `j`; the ingredients that
remove all periods (bonds of varying degree, the fibre with its itinerary map, the parametrisation
of the space and the simplified tree maps) are the agents' own, not claimed as new and not checked
by a human. See `TreeLike.PeriodicPointFree.Main` for details and the sources not obtained.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0122

open TopologyByExample.OpenProblems

/-- **TBE-OP-0122** fails: some continuous self-map of a tree-like continuum has no periodic
point. -/
theorem disproved : ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  TreeLike.PeriodicPointFree.not_cookIngramLelekTreeLikePeriodicPoint

end TopologyByExample.OpenProblems.Solutions.TbeOp0122

end

end _Consolidated_001

-- Source: TbeOp0316.lean
section _Consolidated_002

/-!
# Classical dimensions of σ-compact and Lindelöf p-groups

The σ-compact and kω cases are proved in the assembly module. Here we specialize
the perfect-map argument to Lindelöf p-groups and Čech-complete Lindelöf groups.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

/-- The three dimension bounds agree on a Lindelöf group admitting a perfect
surjection to a metrizable space. -/
theorem lindelof_p : QagtPartQ2.ArhangelskiiLindelofPGroupDimEqIndEqLargeInd := by
  intro G _ _ n _ _ _ hG
  obtain ⟨p, hp, hc, hk, _⟩ := map_of_pspace hG
  exact coincide fun h ↦ large_of_perfect_map h p hp hc hk

/-- The three dimension bounds agree on a Čech-complete Lindelöf group. -/
theorem cech_complete : QagtPartQ2.ArhangelskiiCechCompleteLindelofGroupDimEqIndEqLargeInd := by
  intro G _ _ n _ _ _ hG
  obtain ⟨p, hp, hc, hk, _⟩ := map_of_cech hG
  exact coincide fun h ↦ large_of_perfect_map h p hp hc hk

end TopologyByExample.OpenProblems.Solutions.TbeOp0316

end

end _Consolidated_002

-- Source: TbeOp0336/Separate.lean
section _Consolidated_003

/-!
# Uniform separation over the minimal image

Lift a component outside the Baire patch through both points of a fiber.
The two lifts reach separated points over the patch, so they cannot both
meet a clopen neighborhood avoiding such pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua

variable {X Y : Type} [MetricSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] {f : X → Y} {K : Set Y}

private theorem good_cell (hf : Continuous f) (hk : Reduced f K)
    {L : Set Y} (hl : IsClosed L) (hs : L ⊆ K) (hne : L ≠ K)
    (ε : ℝ) (he : 0 < ε) (a : f ⁻¹' L) :
    ∃ U : Set (f ⁻¹' L), IsClopen U ∧ a ∈ U ∧
      ∀ x ∈ U, ∀ y ∈ U, f x.val = f y.val → dist x.val y.val < ε := by
  let E := f ⁻¹' L
  let := isCompact_iff_compactSpace.mp (hl.preimage hf).isCompact
  let R : Set (E × E) := {w | f w.1.val = f w.2.val} ∩ {w | ε ≤ dist w.1.val w.2.val}
  have hc : Continuous (fun x : E => f x.val) := hf.comp continuous_subtypeVal
  have hr : IsClosed R := (isClosed_eq (hc.comp continuous_fst) (hc.comp continuous_snd)).inter
    (isClosed_le continuous_const continuous_dist)
  have aux (x : E) (hx : x ∈ connectedComponent a) (y : E)
      (hy : y ∈ connectedComponent a) : (x, y) ∉ R := by
    rintro ⟨hxy, hdist⟩
    let H := Subtype.val '' connectedComponent a
    have hsub : f '' H ⊆ L := by
      rintro _ ⟨_, ⟨z, _, rfl⟩, rfl⟩
      exact z.property
    have hi := hk.inj H (isClosed_connectedComponent.isCompact.image continuous_subtypeVal)
      (isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn)
      (hsub.trans hs) (fun e => hne (Subset.antisymm hs (e ▸ hsub)))
    exact (dist_pos.mp (he.trans_le hdist))
      (hi (mem_image_of_mem _ hx) (mem_image_of_mem _ hy) hxy)
  obtain ⟨U, hu, hau, hU⟩ := clopen_square hr a aux
  exact ⟨U, hu, hau, fun x hx y hy hxy =>
    lt_of_not_ge fun hd => hU x hx y hy ⟨hxy, hd⟩⟩

private theorem lift_in_cell [CompactSpace Y] (hn : HasNestedSubcontinua Y)
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K)
    {L : Set Y} (hl : IsClosed L) (hs : L ⊆ K) {U : Set (f ⁻¹' L)} (hu : IsClopen U)
    {a : f ⁻¹' L} (ha : a ∈ U) {z : Y} (hz : z ∈ connectedComponentIn L (f a.val)) :
    ∃ x ∈ U, f x.val = z ∧ x.val ∈ connectedComponentIn (f ⁻¹' L) a.val := by
  have hp : f a.val ∈ L := a.property
  have hcc : IsCompact (connectedComponentIn L (f a.val)) := by
    rw [connectedComponentIn_eq_image hp]
    let := isCompact_iff_compactSpace.mp hl.isCompact
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hsub := connectedComponentIn_subset L (f a.val)
  have honto : connectedComponentIn L (f a.val) ⊆ f '' univ := by
    intro y _
    obtain ⟨x, _, _, hx, _⟩ := pair h y
    exact ⟨x, mem_univ _, hx⟩
  obtain ⟨H, _, _, hch, hah, he⟩ := TierS.Op0088.lift_through hn hf
    (hk.closed.preimage hf) hk.pre.2 (show connectedComponentIn L (f a.val) ⊆ f '' (f ⁻¹' K)
      from fun y hy => by
        obtain ⟨x, _, hxy⟩ := honto hy
        exact ⟨x, show f x ∈ K from hxy.symm ▸ hs (hsub hy), hxy⟩)
    hcc isPreconnected_connectedComponentIn (hs hp) (mem_connectedComponentIn hp)
  have hH : H ⊆ f ⁻¹' L := image_subset_iff.mp (he.subset.trans hsub)
  obtain ⟨x, hx, ex⟩ := (show z ∈ f '' H from he.symm ▸ hz)
  have hx' := hch.subset_connectedComponentIn hah hH hx
  refine ⟨⟨x, hH hx⟩, ?_, ex, hx'⟩
  rw [connectedComponentIn_eq_image (show a.val ∈ f ⁻¹' L from a.property)] at hx'
  obtain ⟨u, hum, rfl⟩ := hx'
  exact isPreconnected_connectedComponent.subset_isClopen hu
    ⟨a, mem_connectedComponent, ha⟩ hum

private theorem inj_cell [CompactSpace Y] (hn : HasNestedSubcontinua Y) (hf : Continuous f)
    (h : IsExactlyKToOne 2 f) (hk : Reduced f K) {W : Set Y} (hw : IsOpen W)
    (hwk : (K ∩ W).Nonempty) {ε : ℝ} (hg : ∀ z ∈ K ∩ closure W, Gap f ε z)
    {U : Set (f ⁻¹' (K \ W))} (hu : IsClopen U)
    (hU : ∀ x ∈ U, ∀ y ∈ U, f x.val = f y.val → dist x.val y.val < ε) :
    InjOn (fun a => f a.val) U := by
  intro a ha b hb he
  change f a.val = f b.val at he
  have hl := hk.closed.sdiff hw
  have hs : K \ W ⊆ K := sdiff_subset
  have hne : K \ W ≠ K := by
    obtain ⟨w, hkw, hww⟩ := hwk
    exact fun e => (show w ∈ K \ W from e.symm ▸ hkw).2 hww
  obtain ⟨z, hz, hz'⟩ := connectedComponentIn_diff_inter_closure_nonempty hk.conn.2
    hk.closed.isCompact hw hwk (show f a.val ∈ K \ W from a.property)
  have hzk := hs (connectedComponentIn_subset _ _ hz)
  obtain ⟨x, hx, ex, hxa⟩ := lift_in_cell hn hf h hk hl hs hu ha hz
  obtain ⟨y, hy, ey, hyb⟩ := lift_in_cell hn hf h hk hl hs hu hb (he ▸ hz)
  have hxy : x.val = y.val := by
    by_contra hne'
    exact (hU x hx y hy (ex.trans ey.symm)).not_ge (hg z ⟨hzk, hz'⟩ _ _ ex ey hne')
  let H := connectedComponentIn (f ⁻¹' (K \ W)) a.val
  have hsub : f '' H ⊆ K \ W := image_subset_iff.mpr (connectedComponentIn_subset _ _)
  have hc : IsCompact H := by
    unfold H
    rw [connectedComponentIn_eq_image a.property]
    let := isCompact_iff_compactSpace.mp (hl.preimage hf).isCompact
    exact isClosed_connectedComponent.isCompact.image continuous_subtypeVal
  have hb' : b.val ∈ H := by
    have hh : x.val ∈ connectedComponentIn (f ⁻¹' (K \ W)) b.val := hxy.symm ▸ hyb
    rw [show H = connectedComponentIn (f ⁻¹' (K \ W)) x.val from
      connectedComponentIn_eq hxa]
    rw [← connectedComponentIn_eq hh]
    exact mem_connectedComponentIn b.property
  exact Subtype.ext (hk.inj H hc isPreconnected_connectedComponentIn
    (hsub.trans hs) (fun e => hne (Subset.antisymm hs (e ▸ hsub)))
    (mem_connectedComponentIn a.property) hb' he)

/-- Distinct members of each fiber over the minimal image have a common
positive lower bound on their distance. -/
theorem separated [CompactSpace Y] (hn : HasNestedSubcontinua Y)
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K) :
    ∃ ρ : ℝ, 0 < ρ ∧ ∀ z ∈ K, Gap f ρ z := by
  obtain ⟨ε, V, W, he, hv, hw, hkw, hs, hg⟩ := patch hf h hk
  have hg' : ∀ z ∈ K ∩ closure W, Gap f ε z :=
    fun z hz => hg z ⟨hz.1, hs hz.2⟩
  have hne : K \ W ≠ K := by
    obtain ⟨w, hkw', hww⟩ := hkw
    exact fun e => (show w ∈ K \ W from e.symm ▸ hkw').2 hww
  have aux (a : f ⁻¹' K) : ∃ U : Set X, IsOpen U ∧ a.val ∈ U ∧ InjOn f (U ∩ f ⁻¹' K) := by
    by_cases hV : f a.val ∈ V
    · refine ⟨ball a.val (ε / 2) ∩ f ⁻¹' V, isOpen_ball.inter (hv.preimage hf),
        ⟨mem_ball_self (by positivity), hV⟩, ?_⟩
      intro x hx y hy hxy
      by_contra heq
      have hd := hg (f x) ⟨hx.2, hx.1.2⟩ x y rfl hxy.symm heq
      linarith [dist_triangle_right x y a.val, mem_ball.mp hx.1.1, mem_ball.mp hy.1.1]
    have hcl : f a.val ∉ closure W := fun ht => hV (hs ht)
    let b : f ⁻¹' (K \ W) := ⟨a.val, a.property, fun ht => hcl (subset_closure ht)⟩
    obtain ⟨U, hu, hb, hU⟩ := good_cell hf hk (hk.closed.sdiff hw) sdiff_subset hne ε he b
    have hi := inj_cell hn hf h hk hw hkw hg' hu hU
    obtain ⟨O, ho, hO⟩ := isOpen_induced_iff.mp hu.2
    rw [← hO] at hi hb
    refine ⟨O ∩ f ⁻¹' (closure W)ᶜ, ho.inter (isClosed_closure.isOpen_compl.preimage hf),
      ⟨hb, hcl⟩, ?_⟩
    intro x hx y hy hxy
    let u : f ⁻¹' (K \ W) := ⟨x, hx.2, fun ht => hx.1.2 (subset_closure ht)⟩
    let v : f ⁻¹' (K \ W) := ⟨y, hy.2, fun ht => hy.1.2 (subset_closure ht)⟩
    exact congrArg Subtype.val (hi (x₁ := u) (x₂ := v) hx.1.1 hy.1.1 hxy)
  choose U hu ha hi using aux
  have cov : f ⁻¹' K ⊆ ⋃ a, U a := fun x hx => mem_iUnion.mpr ⟨⟨x, hx⟩, ha _⟩
  obtain ⟨ρ, hr, hρ⟩ := lebesgue_number_lemma_of_metric
    (hk.closed.preimage hf).isCompact hu cov
  refine ⟨ρ, hr, ?_⟩
  intro z hz x y hx hy hne'
  subst z
  obtain ⟨a, hsub⟩ := hρ x hz
  by_contra! hlt
  exact hne' (hi a ⟨hsub (mem_ball_self hr), hz⟩
    ⟨hsub (mem_ball.mpr (by rwa [dist_comm])), show f y ∈ K from hy.symm ▸ hz⟩ hy.symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end

end _Consolidated_003

-- Source: TbeOp0502/Laps.lean
section _Consolidated_004

/-!
# Scaled projections of the varying-degree inverse limit

We use the base of L. Wiman's periodic-point-free example. Multiplying coordinate
`i` by the degree `N i` makes a lap have length one at every level. The scalar
perturbations respect the corresponding folding relations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- The size of a scaled coordinate. -/
def width (i : ℕ) : ℝ := N i

theorem width_zero : width 0 = 1 := by simp only [width, N, Nat.cast_one]

theorem width_one (i : ℕ) : 1 ≤ width i := by
  unfold width
  exact_mod_cast N_pos i

theorem width_pos (i : ℕ) : 0 < width i := zero_lt_one.trans_le (width_one i)

theorem width_succ (i : ℕ) : width (i + 1) = width i * deg i := by
  simp only [width, N, Nat.cast_mul]

theorem six_dvd_deg (i : ℕ) : 6 ∣ deg i :=
  (show Nat.Coprime 2 3 by decide).mul_dvd_of_dvd_of_dvd
    (two_dvd_deg i) (prime_dvd_deg Nat.prime_three (by omega))

theorem width_growth (i : ℕ) : 6 * width i ≤ width (i + 1) := by
  have : (6 : ℝ) ≤ deg i := by exact_mod_cast Nat.le_of_dvd (deg_pos i) (six_dvd_deg i)
  rw [width_succ, mul_comm]
  exact mul_le_mul_of_nonneg_left this (width_pos _).le

theorem exists_width_gt (x : ℝ) : ∃ i, x < width i := by
  obtain ⟨i, hi⟩ := exists_nat_gt x
  refine ⟨i, hi.trans_le ?_⟩
  clear hi
  induction i with
  | zero => exact (Nat.cast_zero (R := ℝ)) ▸ (width_pos _).le
  | succ i ih =>
    push_cast
    linarith [width_growth i, width_one i]

/-- A projection with the length scale of the principal ray. -/
def coord (i : ℕ) : C(Base, ℝ) where
  toFun x := width i * x.val i
  continuous_toFun := continuous_const.mul
    (continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal))

theorem coord_mem (i : ℕ) (x : Base) : coord i x ∈ Icc 0 (width i) :=
  ⟨mul_nonneg (width_pos i).le (x.val i).property.1,
    mul_le_of_le_one_right (width_pos i).le (x.val i).property.2⟩

theorem coord_zero (x : Base) : coord 0 x = (x.val 0 : ℝ) := by
  change width 0 * _ = _
  simp only [width, N, Nat.cast_one, one_mul]

theorem coord_ext {x y : Base} (h : ∀ i, coord i x = coord i y) : x = y := by
  exact Subtype.ext (funext fun i => Subtype.ext (mul_left_cancel₀ (width_pos i).ne' (h i)))

/-- Folding the real line onto the full range of the scaled projection. -/
def saw (i : ℕ) (t : ℝ) : ℝ := width i * fold (t / width i)

theorem continuous_saw (i : ℕ) : Continuous (saw i) :=
  continuous_const.mul (continuous_fold.comp (continuous_id.div_const _))

theorem saw_eq_iff {i : ℕ} {t s : ℝ} (hs : s ∈ Icc 0 (width i)) :
    saw i t = s ↔ ∃ k : ℤ, t = 2 * width i * k + s ∨ t = 2 * width i * k - s := by
  have h := width_pos i
  have hv : s / width i ∈ unitInterval :=
    ⟨div_nonneg hs.1 h.le, (div_le_one h).mpr hs.2⟩
  rw [saw, mul_comm, ← eq_div_iff h.ne', fold_eq_iff hv]
  refine exists_congr fun k => or_congr ?_ ?_
  · field_simp
  · field_simp

theorem saw_mem (i : ℕ) (t : ℝ) : saw i t ∈ Icc 0 (width i) :=
  ⟨mul_nonneg (width_pos i).le (fold_mem_unitInterval _).1,
    mul_le_of_le_one_right (width_pos i).le (fold_mem_unitInterval _).2⟩

theorem saw_eq_self {i : ℕ} {s : ℝ} (hs : s ∈ Icc 0 (width i)) : saw i s = s :=
  (saw_eq_iff hs).mpr ⟨0, Or.inl (by simp only [Int.cast_zero, mul_zero, zero_add])⟩

theorem saw_eq_abs {i : ℕ} {t : ℝ} (ht : |t| ≤ width i) : saw i t = |t| := by
  apply (saw_eq_iff ⟨abs_nonneg t, ht⟩).mpr
  refine ⟨0, ?_⟩
  rcases le_total 0 t with h | h
  · exact Or.inl (by simp only [Int.cast_zero, mul_zero, abs_of_nonneg h, zero_add])
  · exact Or.inr (by simp only [Int.cast_zero, mul_zero, abs_of_nonpos h, sub_neg_eq_add, zero_add])

theorem saw_period (i : ℕ) (k : ℤ) (t : ℝ) : saw i (2 * width i * k + t) = saw i t := by
  rw [saw_eq_iff (saw_mem i t)]
  obtain ⟨j, h | h⟩ := (saw_eq_iff (saw_mem i t)).mp rfl
  · exact ⟨k + j, Or.inl (by push_cast; linear_combination h)⟩
  · exact ⟨k + j, Or.inr (by push_cast; linear_combination h)⟩

theorem saw_neg (i : ℕ) (t : ℝ) : saw i (-t) = saw i t := by
  rw [saw, neg_div, fold_neg, saw]

theorem saw_le_abs (i : ℕ) (t : ℝ) : saw i t ≤ |t| := by
  rcases le_total |t| (width i) with h | h
  · exact (saw_eq_abs h).le
  · exact (saw_mem i t).2.trans h

private theorem saw_le_add (i : ℕ) (x y : ℝ) : saw i x ≤ saw i y + |x - y| := by
  obtain ⟨k, h | h⟩ := (saw_eq_iff (saw_mem i y)).mp rfl
  · have H := (saw_le_abs i _).trans (abs_add_le (saw i y) (x - y))
    rw [abs_of_nonneg (saw_mem i y).1, ← saw_period i k,
      show 2 * width i * k + (saw i y + (x - y)) = x by linarith] at H
    exact H
  · have H := (saw_le_abs i _).trans (abs_add_le (-saw i y) (x - y))
    rw [abs_neg, abs_of_nonneg (saw_mem i y).1, ← saw_period i k,
      show 2 * width i * k + (-saw i y + (x - y)) = x by linarith] at H
    exact H

theorem saw_lipschitz (i : ℕ) (x y : ℝ) : |saw i x - saw i y| ≤ |x - y| := by
  have h := saw_le_add i y x
  rw [abs_sub_comm y x] at h
  exact abs_le.mpr ⟨by linarith, by linarith [saw_le_add i x y]⟩

theorem coord_le {i j : ℕ} (h : i ≤ j) (x : Base) : coord i x = saw i (coord j x) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  change width i * (x.val i : ℝ) =
    width i * fold (width (i + d) * (x.val (i + d) : ℝ) / width i)
  have hw : width (i + d) = width i * Nrel i d := by simp only [width, N_add i d, Nat.cast_mul]
  rw [coord_eq_gfold_Nrel x i d, coe_gfold, hw, mul_assoc,
    mul_div_cancel_left₀ _ (width_pos i).ne']

theorem Scalar.saw_apply (v : Scalar) (i : ℕ) (t : ℝ) :
    saw i (v.u (saw i t)) = saw i (v.u t) := by
  have h (k : ℤ) (s : ℝ) :
      saw i (v.u (2 * width i * k + s)) = saw i (v.u s) := by
    rw [show 2 * width i * k = 2 * (((N i : ℤ) * k : ℤ) : ℝ) by
          unfold width; push_cast; ring, v.period,
      show 4 * (((N i : ℤ) * k : ℤ) : ℝ) = 2 * width i * ((2 * k : ℤ) : ℝ) by
          unfold width; push_cast; ring, saw_period]
  obtain ⟨k, hk | hk⟩ := (saw_eq_iff (saw_mem i t)).mp rfl
  · exact (h k (saw i t)).symm.trans (congrArg (fun x => saw i (v.u x)) hk.symm)
  · rw [sub_eq_add_neg] at hk
    have H := h k (-saw i t)
    rw [← hk, v.odd, saw_neg] at H
    exact H.symm

/-- An interval missing a prescribed value after folding has bounded diameter. -/
theorem diam_le_of_saw_omits {i : ℕ} {I : Set ℝ} (hc : IsConnected I) {s : ℝ}
    (hs : s ∈ Icc 0 (width i)) (hm : s ∉ saw i '' I) : Metric.diam I ≤ 2 * width i := by
  have hw := width_pos i
  have aux (x y : ℝ) (hx : x ∈ I) (hy : y ∈ I) : y - x ≤ 2 * width i := by
    by_contra! h
    let k := ⌊(x - s) / (2 * width i)⌋ + 1
    have hk : (k : ℝ) = ↑⌊(x - s) / (2 * width i)⌋ + (1 : ℝ) := by simp only [Int.cast_add,
        Int.cast_one, k]
    have ha := (div_lt_iff₀ (by positivity : 0 < 2 * width i)).mp
      (Int.lt_floor_add_one ((x - s) / (2 * width i)))
    have hb := (le_div_iff₀ (by positivity : 0 < 2 * width i)).mp
      (Int.floor_le ((x - s) / (2 * width i)))
    refine hm ⟨2 * width i * k + s, hc.isPreconnected.ordConnected.out hx hy ?_,
      (saw_eq_iff hs).mpr ⟨k, Or.inl rfl⟩⟩
    rw [hk]
    constructor <;> linarith
  refine Metric.diam_le_of_forall_dist_le (by positivity) fun x hx y hy => ?_
  rw [Real.dist_eq, abs_le]
  exact ⟨by linarith [aux x y hx hy], aux y x hy hx⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end

end _Consolidated_004

-- Source: TbeOp0502/Tuning.lean
section _Consolidated_005

/-!
# A single adjustment of an expanding map

In the perturbation argument of Minc, §2, a Lipschitz map is adjusted to obtain
crookedness at one prescribed scale. We work with lifts on the real line.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- The symmetry, expansion and regularity maintained at each finite stage. -/
structure Stage (f : ℝ → ℝ) : Prop where
  /-- A finite global Lipschitz bound. -/
  lip : ∃ s, LipschitzWith s f
  /-- Point symmetry about zero. -/
  odd : ∀ x, f (-x) = -f x
  /-- Translation rule for a degree-two lift. -/
  period : ∀ (k : ℤ) (x : ℝ), f (2 * k + x) = 4 * k + f x
  /-- Uniform stretching of intervals. -/
  expands : ∀ I : Set ℝ, IsCompact I → IsConnected I → (3 / 2) * diam I ≤ diam (f '' I)

/-- Crookedness in terms of approximate nesting. -/
def Bends (f : ℝ → ℝ) (μ δ : ℝ) : Prop :=
  ∀ I J : Set ℝ, IsCompact I → IsConnected I → IsCompact J → IsConnected J →
    (I ∩ J).Nonempty → diam (f '' (I ∪ J)) ≤ μ →
      (∀ x ∈ f '' I, ∃ y ∈ f '' J, |x - y| ≤ δ) ∨
        (∀ x ∈ f '' J, ∃ y ∈ f '' I, |x - y| ≤ δ)

/-- The single-scale approximation theorem for expanding lifts. -/
def Adjustment : Prop :=
  ∀ (f : ℝ → ℝ), Stage f → ∀ μ δ η : ℝ, 0 < μ → 0 < δ → 0 < η →
    ∃ (g : ℝ → ℝ) (n : ℕ), Stage g ∧ (∀ x, |g x - f x| ≤ η) ∧ Bends (g^[n]) μ δ

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end

end _Consolidated_005

-- Source: TbeOp0502/Zigzag.lean
section _Consolidated_006

/-!
# Symmetric crooked traversals

The three-piece crooked walks used to construct the pseudo-arc have no stationary
steps and are point-symmetric. Their Lipschitz realizations therefore have unit
speed on each elementary interval and inherit the symmetry. We also express
crookedness as approximate inclusion between images of intersecting intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Metric TopologyByExample.PseudoArcChains

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bend

/-- Unit steps and symmetry about the midpoint of the traversal. -/
structure Regular {n : ℕ} (w : CrookedWalk n) : Prop where
  /-- Each step traverses a full edge. -/
  edge : ∀ i < w.length, |w.value (i + 1) - w.value i| = 1
  /-- Opposite vertices have complementary heights. -/
  rev : ∀ i ≤ w.length, w.value (w.length - i) + w.value i = n

private theorem regNext (n : ℕ) (u : CrookedWalk (n + 2)) (v : CrookedWalk (n + 1))
    (hu : Regular u) (hv : Regular v) : Regular (CrookedWalk.next n u v) := by
  let w := CrookedWalk.next n u v
  let a := u.length
  let b := v.length
  have hw : w.length = a + b + a := rfl
  have left (i : ℕ) (h : i ≤ a) : w.value i = u.value i := by
    simp only [w, CrookedWalk.next, LatticeWalk.append, LatticeWalk.reflect,
      ite_eq_left (show i ≤ u.length from h),
      ite_eq_left (show i ≤ u.length + v.length by change i ≤ a + b; omega)]
  have middle (i : ℕ) (h : a ≤ i) (k : i ≤ a + b) :
      w.value i = (n + 2 : ℤ) - v.value (i - a) := by
    by_cases e : i = a
    · subst i
      rw [left _ le_rfl, Nat.sub_self, v.start, show u.value a = _ from u.finish]
      push_cast
      ring
    simp only [w, CrookedWalk.next, LatticeWalk.append,
      ite_eq_left (show i ≤ u.length + v.length from k),
      ite_eq_right (show ¬i ≤ u.length by change ¬i ≤ a; omega), LatticeWalk.reflect, a]
  have right (i : ℕ) (h : a + b ≤ i) : w.value i = 1 + u.value (i - (a + b)) := by
    by_cases e : i = a + b
    · subst i
      rw [middle _ (by omega) le_rfl, Nat.sub_self, u.start, Nat.add_sub_cancel_left,
        show v.value b = _ from v.finish]
      push_cast
      ring
    unfold w CrookedWalk.next
    rw [LatticeWalk.append_at_right _ _ _ _ h]
    rfl
  change Regular w
  constructor
  · intro i hi
    by_cases h : i < a
    · rw [left _ h, left _ h.le]
      exact hu.edge i h
    by_cases k : i < a + b
    · rw [middle _ (by omega) k, middle _ (by omega) k.le,
        show i + 1 - a = i - a + 1 by omega]
      have := hv.edge (i - a) (show i - a < b by omega)
      rw [sub_sub_sub_cancel_left, abs_sub_comm, this]
    rw [right _ (by omega), right _ (by omega), show i + 1 - (a + b) = i - (a + b) + 1 by omega]
    have := hu.edge (i - (a + b)) (show i - (a + b) < a by omega)
    rw [add_sub_add_left_eq_sub, this]
  · intro i hi
    by_cases h : i ≤ a
    · rw [left i h, right _ (by omega), show w.length - i - (a + b) = u.length - i by
        change _ = a - i; omega]
      have := hu.rev i h
      omega
    by_cases k : i ≤ a + b
    · rw [middle i (by omega) k, middle _ (by omega) (by omega),
        show w.length - i - a = v.length - (i - a) by change _ = b - (i - a); omega]
      have := hv.rev (i - a) (show i - a ≤ b by omega)
      omega
    rw [right i (by omega), left _ (by omega),
      show w.length - i = u.length - (i - (a + b)) by change _ = a - _; omega]
    have := hu.rev (i - (a + b)) (show i - (a + b) ≤ a by omega)
    omega

/-- Every standard crooked walk has unit steps and reflection symmetry. -/
theorem reg : ∀ n, Regular (crookedWalk n)
  | 0 => by constructor <;> simp [crookedWalk, CrookedWalk.small]
  | 1 => by constructor <;> simp [crookedWalk, CrookedWalk.small]; omega
  | 2 => by constructor <;> simp [crookedWalk, CrookedWalk.small]; omega
  | n + 3 => regNext n _ _ (reg (n + 2)) (reg (n + 1))

variable {n : ℕ} {w : CrookedWalk n}

theorem speed (h : Regular w) (i : ℕ) (hi : i < w.length)
    {x y : ℝ} (hx : x ∈ Icc (i : ℝ) (i + 1)) (hy : y ∈ Icc (i : ℝ) (i + 1)) :
    |w.realization x - w.realization y| = |x - y| := by
  have he : dist (w.realization (↑(i + 1 : ℕ))) (w.realization i) = 1 := by
    rw [w.realization_vertex _ hi, w.realization_vertex i hi.le, Real.dist_eq]
    exact_mod_cast h.edge i hi
  push_cast at he
  have lip (a b : ℝ) : dist (w.realization a) (w.realization b) ≤ dist a b := by
    simpa only [NNReal.coe_one, one_mul] using w.lipschitz_realization.dist_le_mul a b
  suffices ∀ a b : ℝ, (i : ℝ) ≤ a → a ≤ b → b ≤ i + 1 →
      dist (w.realization a) (w.realization b) = dist a b by
    rw [← Real.dist_eq, ← Real.dist_eq]
    rcases le_total x y with hxy | hxy
    · exact this x y hx.1 hxy hy.2
    rw [dist_comm, this y x hy.1 hxy hx.2, dist_comm]
  intro a b ha hab hb
  refine le_antisymm (lip a b) ?_
  have h₁ := lip (i + 1) b
  have h₂ := lip a i
  rw [Real.dist_eq (i + 1), abs_of_nonneg (by linarith)] at h₁
  rw [Real.dist_eq a, abs_of_nonneg (by linarith)] at h₂
  rw [Real.dist_eq a, abs_of_nonpos (by linarith), dist_comm]
  linarith [dist_triangle4 (w.realization (i + 1)) (w.realization b)
    (w.realization a) (w.realization i)]

theorem cell {x : ℝ} {N : ℕ} (hn : 0 < N) (hx : x ∈ Icc (0 : ℝ) N) :
    ∃ i : ℕ, i < N ∧ x ∈ Icc (i : ℝ) (i + 1) := by
  by_cases he : x = N
  · refine ⟨N - 1, by omega, ?_⟩
    rw [he, Nat.cast_sub hn, Nat.cast_one]
    constructor <;> linarith
  have h := lt_of_le_of_ne hx.2 he
  exact ⟨⌊x⌋₊, (Nat.floor_lt hx.1).mpr h, Nat.floor_le hx.1, (Nat.lt_floor_add_one x).le⟩

theorem symmetry (h : Regular w) (hn : 0 < n)
    {x : ℝ} (hx : x ∈ Icc (0 : ℝ) w.length) :
    w.realization (w.length - x) + w.realization x = n := by
  obtain ⟨i, hi, hxi⟩ := cell (w.length_pos hn) hx
  let j := w.length - (i + 1)
  have hj : j < w.length := by dsimp only [j]; omega
  have he : (j : ℝ) + 1 + i = w.length := by exact_mod_cast (show j + 1 + i = _ by
    dsimp only [j]; omega : j + 1 + i = w.length)
  have hk : (w.length : ℝ) - x ∈ Icc (j : ℝ) (j + 1) := by constructor <;> linarith [hxi.1,hxi.2]
  have reflect (k : ℕ) (hk : k ≤ w.length) :
      w.realization ((w.length : ℝ) - k) + w.realization k = n := by
    rw [← Nat.cast_sub hk, w.realization_vertex _ (by omega), w.realization_vertex _ hk]
    exact_mod_cast h.rev k hk
  have s := reflect (i+1) hi
  have t := reflect i hi.le
  push_cast at s
  rw [show (w.length : ℝ) - (i + 1) = j by linarith] at s
  rw [show (w.length : ℝ) - i = j + 1 by linarith] at t
  have a := speed h i hi hxi (left_mem_Icc.mpr (by linarith))
  have b := speed h i hi hxi (right_mem_Icc.mpr (by linarith))
  have c := speed h j hj hk (left_mem_Icc.mpr (by linarith))
  have d := speed h j hj hk (right_mem_Icc.mpr (by linarith))
  have e := speed h i hi (left_mem_Icc.mpr (by linarith)) (right_mem_Icc.mpr (by linarith))
  rw [abs_of_nonneg (sub_nonneg.mpr hxi.1)] at a
  rw [abs_of_nonpos (sub_nonpos.mpr hxi.2)] at b
  rw [abs_of_nonneg (sub_nonneg.mpr hk.1)] at c
  rw [abs_of_nonpos (sub_nonpos.mpr hk.2)] at d
  rw [abs_of_nonpos (show (i : ℝ) - (i + 1) ≤ 0 by linarith)] at e
  rcases abs_cases (w.realization i - w.realization (i + 1)) with hh | hh <;>
    linarith [(abs_le.mp a.le).1, (abs_le.mp a.le).2, (abs_le.mp b.le).1, (abs_le.mp b.le).2,
      (abs_le.mp c.le).1, (abs_le.mp c.le).2, (abs_le.mp d.le).1, (abs_le.mp d.le).2]

/-- Return close to the second value and then to the first along any subinterval. -/
theorem turn {x y : ℝ} (hx : 0 ≤ x) (hy : y ≤ w.length) (hxy : x ≤ y) :
    ∃ a b, x ≤ a ∧ a ≤ b ∧ b ≤ y ∧
      |w.realization a - w.realization y| ≤ 3 ∧ |w.realization b - w.realization x| ≤ 3 := by
  let i := ⌈x⌉₊
  let j := ⌊y⌋₊
  have hi : x ≤ (i : ℝ) := Nat.le_ceil _
  have hj : (j : ℝ) ≤ y := Nat.floor_le (hx.trans hxy)
  have hi' : (i : ℝ) < x + 1 := Nat.ceil_lt_add_one hx
  have hj' : y < (j : ℝ) + 1 := Nat.lt_floor_add_one _
  have lip (a b : ℝ) : |w.realization a - w.realization b| ≤ |a - b| := by
    simpa only [Real.dist_eq, NNReal.coe_one, one_mul] using
      w.lipschitz_realization.dist_le_mul a b
  by_cases hij : i ≤ j
  swap
  · have h : (j : ℝ) < i := by exact_mod_cast not_le.mp hij
    refine ⟨x, x, le_rfl, le_rfl, hxy, (lip x y).trans ?_, by simp⟩
    rw [abs_of_nonpos (sub_nonpos.mpr hxy)]
    linarith
  have hjl : j ≤ w.length := by exact_mod_cast hj.trans hy
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := w.return_levels hij hjl
  refine ⟨k, l, hi.trans (by exact_mod_cast hik), by exact_mod_cast hkl,
    le_trans (by exact_mod_cast hlj) hj, ?_, ?_⟩
  · have h : |w.realization k - w.realization j| ≤ 2 := by
      rw [w.realization_vertex _ (by omega), w.realization_vertex _ hjl]
      exact_mod_cast hk
    have h' := lip j y
    rw [abs_of_nonpos (sub_nonpos.mpr hj)] at h'
    linarith [abs_sub_le (w.realization k) (w.realization j) (w.realization y)]
  · have h : |w.realization l - w.realization i| ≤ 2 := by
      rw [w.realization_vertex _ (by omega), w.realization_vertex _ (by omega)]
      exact_mod_cast hl
    have h' := lip i x
    rw [abs_of_nonneg (sub_nonneg.mpr hi)] at h'
    linarith [abs_sub_le (w.realization l) (w.realization i) (w.realization x)]

/-- Every point of the left set is within the given tolerance of the right set. -/
def Inside (r : ℝ) (I J : Set ℝ) : Prop :=
  ∀ x ∈ I, ∃ y ∈ J, |x - y| ≤ r

/-- Approximate comparability by inclusion. -/
def Comparable (r : ℝ) (I J : Set ℝ) : Prop := Inside r I J ∨ Inside r J I

private theorem turn_overlap {I J : Set ℝ} (hi : IsConnected I) (hj : IsConnected J)
    (si : I ⊆ Icc (0 : ℝ) w.length) (sj : J ⊆ Icc (0 : ℝ) w.length)
    {z x y : ℝ} (hz : z ∈ I ∩ J) (hx : x ∈ I) (hy : y ∈ J) (hxy : x ≤ y) :
    (∃ t ∈ J, |w.realization t - w.realization x| ≤ 3) ∨
    (∃ t ∈ I, |w.realization t - w.realization y| ≤ 3) := by
  obtain ⟨a,b,ha,hab,hb,ha',hb'⟩ := turn (w := w) (si hx).1 (sj hy).2 hxy
  rcases le_total z b with h | h
  · exact .inl ⟨b, hj.isPreconnected.ordConnected.out hz.2 hy ⟨h,hb⟩, hb'⟩
  · exact .inr ⟨a, hi.isPreconnected.ordConnected.out hx hz.1 ⟨ha,hab.trans h⟩, ha'⟩

theorem nested {I J : Set ℝ} (hi : IsConnected I) (hj : IsConnected J)
    (si : I ⊆ Icc (0 : ℝ) w.length) (sj : J ⊆ Icc (0 : ℝ) w.length)
    (hz : (I ∩ J).Nonempty) :
    Comparable 3 (w.realization '' I) (w.realization '' J) := by
  obtain ⟨z,hz⟩ := hz
  by_contra h
  obtain ⟨h₁,h₂⟩ := not_or.mp h
  unfold Inside at h₁ h₂
  push Not at h₁
  push Not at h₂
  obtain ⟨_,⟨x,hx,rfl⟩,h₁⟩ := h₁
  obtain ⟨_,⟨y,hy,rfl⟩,h₂⟩ := h₂
  have aux : (∃ t ∈ J, |w.realization t - w.realization x| ≤ 3) ∨
      (∃ t ∈ I, |w.realization t - w.realization y| ≤ 3) := by
    rcases le_total x y with h | h
    · exact turn_overlap hi hj si sj hz hx hy h
    · exact (turn_overlap hj hi sj si (show z ∈ J ∩ I from ⟨hz.2,hz.1⟩) hy hx h).symm
  rcases aux with ⟨t,ht,e⟩ | ⟨t,ht,e⟩
  · rw [abs_sub_comm] at e
    exact (h₁ _ (mem_image_of_mem _ ht)).not_ge e
  · rw [abs_sub_comm] at e
    exact (h₂ _ (mem_image_of_mem _ ht)).not_ge e

end TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bend

end
end

end _Consolidated_006

-- Source: TbeOp0532.lean
section _Consolidated_007

/-!
# Nyikos’s questions about strong ω-boundedness

The dense union of the compact graph slices has noncompact closure. Finitely many false-bit
charts cannot cover it because sufficiently late rows for a finite set of ordinals have a common
extension.

L. F. Aurichi, “Examples from trees, related to discrete subsets, pseudo-radiality and
ω-boundedness”, Topology Appl. 156 (2009), 775–782, doi:10.1016/j.topol.2008.09.015, answered
this question using an Aronszajn tree. We checked the abstract for this attribution. I. Juhász,
J. van Mill and W. Weiss, “Variations on ω-boundedness”, Israel J. Math. 194 (2013), 745–766,
doi:10.1007/s11856-012-0062-8, Theorems 3.4 and 4.1–4.3, give a compactification construction
and stronger properties. The proof here uses their strategy of compactifying countably many
compact slices and retaining bounded points of the remainder. The finite words, graph closure,
and compact-chart arguments are our direct construction.

For #1695 the counterexample exists in ZFC itself. Countable compactness follows from
ω-boundedness, so the same space refutes the proposed universal assertion in every model of ZFC.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample
open scoped Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
variable {D : Type} [TopologicalSpace D] [CompactSpace D] [T2Space D]
variable (m : OmegaOne → D) (hi : Injective m) (hm : ∀ a, IsClopen ({m a} : Set D))

/-- The finite-time graph as a map into the example. -/
noncomputable def liftGraph (n : ℕ) (z : Seq D) : X m :=
  ⟨⟨graph m n z, subset_closure (mem_iUnion.mpr ⟨n,mem_range_self _⟩)⟩, graph_mem m hi n z⟩

include hm in
omit [T2Space D] in
/-- Each finite-time slice is compact. -/
theorem compact_slice (n : ℕ) : IsCompact (range (liftGraph m hi n)) :=
  isCompact_range (((cont_graph m hm n).subtype_mk _).subtype_mk _)

omit [CompactSpace D] [T2Space D] in
/-- The union of the finite-time slices remains dense after deleting the full cuts. -/
theorem dense_slices : Dense (⋃ n, range (liftGraph m hi n)) := by
  intro x
  rw [closure_subtype,closure_subtype]
  apply closure_mono _ x.val.property
  intro p h
  obtain ⟨n,z,rfl⟩ := mem_iUnion.mp h
  exact ⟨(liftGraph m hi n z).val,⟨liftGraph m hi n z,mem_iUnion.mpr ⟨n,mem_range_self _⟩,rfl⟩,rfl⟩

include hi in
omit [CompactSpace D] [T2Space D] in
/-- No finite family of the false-bit charts covers the example. -/
theorem not_compact : ¬CompactSpace (X m) := by
  classical
  intro h
  have open' (a : OmegaOne) : IsOpen (inChart m a) :=
    (clopen_chart m a).isOpen.preimage continuous_subtypeVal
  have cover : (univ : Set (X m)) ⊆ ⋃ a, inChart m a := by
    rintro x _
    obtain ⟨a,ha⟩ := x.property
    exact mem_iUnion.mpr ⟨a,ha⟩
  obtain ⟨t,ht⟩ := isCompact_univ.elim_finite_subcover _ open' cover
  let b := t.sup id
  have incl (a : t) : ∀ᶠ n in atTop, Tower.row a n <+: Tower.row b n := by
    have hab : a.val ≤ b := Finset.le_sup (f := id) a.property
    rcases hab.lt_or_eq with h|h
    · exact Tower.eventually_prefix _ _ h
    · exact Filter.Eventually.of_forall fun _ ↦ by simp only [h, List.prefix_rfl]
  obtain ⟨n,hn⟩ := ((Filter.eventually_all).mpr incl).exists
  obtain ⟨z,hz⟩ := cyl_nonempty m (Tower.row b n)
  let x := liftGraph m hi n z
  obtain ⟨a,ha,hx⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  have pos : code m n z a = true := (Set.mem_iff_boolIndicator _ _).mp
    (cyl_mono m (hn ⟨a,ha⟩) hz)
  change code m n z a = false at hx
  exact nomatch (pos.symm.trans hx : true = false)

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532
open OpenProblems.Opit2Ch18To37 OpenProblems.Opit1SetTheoretic

/-- Nyikos’s first-countable ω-bounded example is not strongly ω-bounded (#0532). -/
theorem example_exists : NyikosFirstCountableOmegaBoundedNotStronglyOmegaBounded := by
  obtain ⟨D,t,c,h,f,m,hi,hm⟩ := Markers.exists_markers
  refine ⟨Graph.X m,inferInstance,inferInstance,Graph.space_fc m hm,
    Graph.omega_bounded m hm hi,?_⟩
  intro contra
  have comp := contra (fun n ↦ range (Graph.liftGraph m hi n))
    (Graph.compact_slice m hi hm)
  rw [(Graph.dense_slices m hi).closure_eq] at comp
  exact Graph.not_compact m hi (isCompact_univ_iff.mp comp)

/-- Strong ω-boundedness need not follow from first countability and ω-boundedness (#2963). -/
theorem not_universal : ¬NyikosOmegaBoundedFirstCountableStronglyOmegaBounded := by
  rintro all
  obtain ⟨X,t,h,f,o,s⟩ := example_exists
  exact s fun K hK ↦ all X h f o _ ⟨K,hK,rfl⟩

/-- Even countable compactness with first countability does not suffice (#1695). -/
theorem not_countably_compact_universal :
    ¬NyikosFirstCountableCountablyCompactStronglyOmegaBounded := by
  rintro all
  obtain ⟨X,t,h,f,o,s⟩ := example_exists
  exact s fun K hK ↦ all X h f (countablyCompactSpace_of_omegaBounded o) _ ⟨K,hK,rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0532

end

end _Consolidated_007

-- Source: TbeOp0677.lean
section _Consolidated_008

/-!
# Tightness can increase on squaring an ω-bounded group

We answer the general tightness questions of Shakhmatov (L8) and Arhangel'skii
(Problem 24) in Pearl, ed., *Problems from Topology Proceedings* (2003).
We do not answer the separate question in L8 about countable tightness.

Put `M = 𝔠⁺⁺`. The matrix theorem of `TbeOp0838` gives a Boolean group in which
every subset has a relatively dense subset of size at most `M`. Otherwise a
recursion of length `M⁺` would contradict `match_points`. The family of row
pairs witnesses the lower bound `M⁺` for tightness in the square. The number of
finite tests gives the same upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

variable {c : Index → Index → unitInterval}

/-- Every subset admits a dense subset of size at most the second successor
of the continuum. -/
public theorem small_dense_set (hc : Patterns c) (A : Set (G c)) :
    ∃ B ⊆ A, #B ≤ M ∧ A ⊆ closure B := by
  by_contra h
  have step (i : Index) (g : Iio i → A) :
      ∃ x : A, x.val ∉ closure (range fun j ↦ (g j).val) := by
    by_contra! hall
    refine h ⟨_, ?_, mk_range_le.trans (mk_Iio_succ_le i), fun a ha ↦ hall ⟨a, ha⟩⟩
    rintro _ ⟨j, rfl⟩
    exact (g j).property
  let next (i : Index) (g : ∀ j : Index, j < i → A) :=
    (step i fun j ↦ g j.val j.property).choose
  let x : Index → A := wellFounded_lt.fix next
  have sep (i : Index) : (x i).val ∉ closure (range fun j : Iio i ↦ (x j).val) := by
    have hx : x i = next i (fun j _ ↦ x j) := wellFounded_lt.fix_eq next i
    rw [hx]
    exact (step i (fun j ↦ x j)).choose_spec
  choose F hF using fun i ↦
    finite_test c isClosed_closure.isOpen_compl (show (x i).val ∈ _ from sep i)
  obtain ⟨i, j, hij, he⟩ := match_points hc (fun i ↦ (x i).val) (fun i ↦ F i)
    (fun i ↦ (F i).countable_toSet)
  exact hF j _ he (subset_closure (mem_range_self (⟨i, hij⟩ : Iio j)))

/-- A relatively dense subset of the given set suffices to test closure. -/
public theorem tightness_le (hc : Patterns c) : topTightness (G c) ≤ M := by
  refine TbeOp0434.topTightness_le_iff.mpr fun A x hx ↦ ?_
  obtain ⟨B, hB, hb, ha⟩ := small_dense_set hc A
  exact ⟨B, hB, hb, closure_minimal ha isClosed_closure hx⟩

/-- TBE-OP-0677. Tightness need not be preserved by squaring a countably compact
Hausdorff topological group. -/
public theorem not_group_tightness_square :
    ¬ PearlTopologyProceedings1.PearlL08CountablyCompactGroupTightnessSquare := by
  obtain ⟨c, hc⟩ := exists_patterns
  intro h
  have he : topTightness (G c × G c) = topTightness (G c) :=
    h (Multiplicative (G c)) inferInstance inferInstance (countablyCompact c)
  exact (square_large c).not_ge (he.trans_le (tightness_le hc))

/-- TBE-OP-2104. The same counterexample is a countably compact Tychonoff space. -/
public theorem not_tychonoff_tightness_square :
    ¬ PearlTopologyProceedings2.ArhangelskiiP24CountablyCompactSquareTightnessEqual := by
  obtain ⟨c, hc⟩ := exists_patterns
  intro h
  have he := h (G c) inferInstance (countablyCompact c)
  exact (square_large c).not_ge (he.trans_le (tightness_le hc))

end TopologyByExample.OpenProblems.Solutions.TbeOp0677

end _Consolidated_008

-- Source: TbeOp0718/Trees.lean
section _Consolidated_009

/-!
# Small retractions onto finite arc hulls through prescribed points

We adapt the Hull and Cover arguments of TBE-OP-0058, based on the method
of Cauty. Starting with a list of prescribed points, add one representative
of each connected core and take arcs to them from a common point. This hull
is already a tree, as any subtree through its generators contains every arc.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems.PearlTopologyProceedings2
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X : Type} [MetricSpace X]

/-- A retraction onto a finite tree with an explicit cover by rooted arcs.
Degenerate arcs are allowed. -/
structure TreeMap (X : Type) [MetricSpace X] where
  /-- The image tree. -/
  carrier : Set X
  /-- The image has only finitely many endpoints. -/
  tree : IsFiniteTree ↥carrier
  /-- The retraction as a self-map. -/
  map : C(X, X)
  /-- The map takes values in the tree. -/
  mem : ∀ x, map x ∈ carrier
  /-- The map fixes the tree. -/
  fixes : EqOn map id carrier
  /-- The common starting point. -/
  root : X
  /-- Indices of the arcs. -/
  index : Type
  /-- The arcs form a finite family. -/
  finite : Finite index
  /-- Parametrizations from the root. -/
  path : index → I → X
  /-- Each path is continuous. -/
  cont : ∀ i, Continuous (path i)
  /-- Each path starts at the root. -/
  source : ∀ i, path i 0 = root
  /-- Every path is an arc or constant. -/
  simple : ∀ i, IsEmbedding (path i) ∨ ∀ t, path i t = path i 0
  /-- The paths cover exactly the tree. -/
  cover : carrier = ⋃ i, range (path i)

/-- A continuum containing every endpoint of each of the given arcs
contains their entire union. -/
private theorem contains_arcs (hX : IsDendroid X) {ι : Type} (p : ι → I → X)
    (he : ∀ i, IsEmbedding (p i) ∨ ∀ t, p i t = p i 0)
    {D : Set X} (hD : IsCompact D) (hc : IsConnected D)
    (h₀ : ∀ i, p i 0 ∈ D) (h₁ : ∀ i, p i 1 ∈ D) : (⋃ i, range (p i)) ⊆ D := by
  refine iUnion_subset fun i ↦ ?_
  rcases he i with hi | hi
  · exact arc_subset (hereditary hX) hD hc hi (h₀ i) (h₁ i)
  rintro _ ⟨t, rfl⟩
  rw [hi t]
  exact h₀ i

/-- Any subcontinuum through a suitable finite set contains the whole tree. -/
theorem TreeMap.generators (T : TreeMap X) (hX : IsDendroid X) :
    ∃ A : Set X, A.Finite ∧ ∀ D : Set X, IsCompact D → IsConnected D → A ⊆ D →
      T.carrier ⊆ D := by
  let : Finite T.index := T.finite
  refine ⟨insert T.root (range fun i ↦ T.path i 1), (finite_range _).insert _, ?_⟩
  intro D hD hc ha
  rw [T.cover]
  exact contains_arcs hX T.path T.simple hD hc
    (fun i ↦ by rw [T.source i]; exact ha (.inl rfl)) (fun i ↦ ha (.inr ⟨i, rfl⟩))

/-- A finite union of arcs with a common initial point is its own finite hull. -/
private theorem hull_properties (hX : IsDendroid X) {ι : Type} [Finite ι] [Nonempty ι]
    (p : ι → I → X) (hp : ∀ i, Continuous (p i)) (a : X) (hp0 : ∀ i, p i 0 = a)
    (he : ∀ i, IsEmbedding (p i) ∨ ∀ t, p i t = p i 0) :
    IsCompact (⋃ i, range (p i)) ∧ IsFiniteTree ↥(⋃ i, range (p i)) ∧
      SubtreeExtension (⋃ i, range (p i)) := by
  let T := ⋃ i, range (p i)
  obtain ⟨i⟩ := ‹Nonempty ι›
  have ha : a ∈ T := mem_iUnion.mpr ⟨i, 0, hp0 i⟩
  have hconn : IsConnected T :=
    ⟨⟨a, ha⟩, isPreconnected_iUnion ⟨a, mem_iInter.mpr fun j ↦ ⟨0, hp0 j⟩⟩
      (fun j ↦ isPreconnected_range (hp j))⟩
  let b : Option ι → X := fun j ↦ j.elim a fun k ↦ p k 1
  have hb : ∀ j, b j ∈ T := by
    rintro (_ | j)
    · exact ha
    · exact mem_iUnion.mpr ⟨j, 1, rfl⟩
  obtain ⟨D, hd, hD, ht, hext, hmem⟩ :=
    finite_hull hX (isCompact_iUnion fun j ↦ isCompact_range (hp j)) hconn b hb
  have hc : IsConnected D := isConnected_iff_connectedSpace.mpr ht.1.2.2.1
  have hTD : T = D := Subset.antisymm
    (contains_arcs hX p he hD hc (fun j ↦ by rw [hp0 j]; exact hmem none)
      (fun j ↦ hmem (some j))) hd
  rw [← hTD] at hD ht hext
  exact ⟨hD, ht, hext⟩

/-- A dendroid admits arbitrarily small retractions onto finite arc hulls
through any prescribed finite subset. -/
theorem exists_tree (hX : IsDendroid X) {A : Set X} (ha : A.Finite)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ T : TreeMap X, A ⊆ T.carrier ∧ ∀ x, dist x (T.map x) < ε := by
  classical
  let : CompactSpace X := hX.1.1.2.1
  let : ConnectedSpace X := hX.1.1.2.2.1
  obtain ⟨ι, hι, P, D, c, hA⟩ := prescribed_cores hX ha (show 0 < ε / 2 by positivity)
  let : Nonempty ι := (c.cover (Classical.arbitrary X)).nonempty
  let : Fintype ι := Fintype.ofFinite ι
  choose b hb using fun i ↦ (c.connected i).nonempty
  let F := A ∪ range b
  let : Finite F := ha.union (finite_range b)
  let : Nonempty F := ⟨⟨b (Classical.arbitrary ι), .inr (mem_range_self _)⟩⟩
  have hf : F ⊆ ⋃ i, D i := union_subset hA (range_subset_iff.mpr fun i ↦
    mem_iUnion.mpr ⟨i, hb i⟩)
  have hD := isCompact_iUnion c.compact
  have hc := c.connected_union
  obtain ⟨a, ha'⟩ := hc.nonempty
  have paths : ∀ i : F, ∃ p : I → X, Continuous p ∧ p 0 = a ∧ p 1 = i.val ∧
      (IsEmbedding p ∨ ∀ t, p t = p 0) ∧ range p ⊆ ⋃ j, D j := by
    intro i
    by_cases h : a = i.val
    · exact ⟨fun _ ↦ a, continuous_const, rfl, h, .inr (fun _ ↦ rfl), by simpa using ha'⟩
    obtain ⟨p, he⟩ := hX.2.1.exists_arc a i.val h
    exact ⟨p, p.continuous, p.source, p.target, .inl he, arc_subset (hereditary hX) hD hc he
      (p.source.symm ▸ ha') (p.target.symm ▸ hf i.property)⟩
  choose p hp hp0 hp1 he hsub using paths
  let T := ⋃ i, range (p i)
  have hFT : F ⊆ T := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, 1, hp1 _⟩
  obtain ⟨hT, ht, hext⟩ := hull_properties hX p hp a hp0 he
  have htc : IsConnected T := isConnected_iff_connectedSpace.mpr ht.1.2.2.1
  let K := CoreCover.star P D
  have hfk : ∀ i ∈ (Finset.univ : Finset ι), MapsTo id (T ∩ P i) (K i) := by
    intro i _ x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (iUnion_subset hsub hx.1)
    exact mem_iUnion₂.mpr ⟨j, ⟨x, hx.2, c.sub j hj⟩, hj⟩
  have hposs : ∀ x ∈ (univ : Set X), ∃ y ∈ T, ∀ i ∈ (Finset.univ : Finset ι),
      x ∈ P i → y ∈ K i := by
    intro x _
    obtain ⟨j, hj⟩ := c.cover x
    exact ⟨b j, hFT (.inr (mem_range_self j)), fun i _ hi ↦
      mem_iUnion₂.mpr ⟨j, ⟨x, hi, hj⟩, hb j⟩⟩
  obtain ⟨g, hg, hgt, hgf, hgk⟩ :=
    hext.constrained (hereditary hX) P K c.closed (fun i ↦ (c.star_continuum i).1)
      (fun i ↦ (c.star_continuum i).2) Finset.univ isClosed_univ (Subset.refl T)
      hT htc.isPreconnected hT.isClosed (subset_univ T) id continuous_id.continuousOn
      (mapsTo_id T) hfk hposs
  refine ⟨⟨T, ht, ⟨g, continuousOn_univ.mp hg⟩, fun x ↦ hgt (mem_univ x), hgf, a, F,
      inferInstance, p, hp, hp0, he, rfl⟩, fun _ hx ↦ hFT (.inl hx), ?_⟩
  intro x
  obtain ⟨i, hi⟩ := c.cover x
  exact (c.dist_star hi (hgk i (Finset.mem_univ i) ⟨mem_univ _, hi⟩)).trans_eq
    (mul_div_cancel₀ ε two_ne_zero)

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end

end _Consolidated_009

-- Source: TbeOp1157.lean
section _Consolidated_010

/-!
# A Lindelöf group times a precompact group need not be `ℝ`-factorizable (Pearl L30)

M. G. Tkachenko (Pearl, *Problems from Topology Proceedings*, 2003, Contributed Problems L30)
asks whether the product of a Lindelöf Hausdorff topological group with a precompact Hausdorff
topological group must be `ℝ`-factorizable. O. Sipacheva's groups answer this negatively: her
`G₁ = B^lin(C₁)` is Lindelöf, and her second factor, the subgroup of `B^τ(C)` generated by `S₂`,
has a neighbourhood base at the identity of subgroups of finite index, hence is precompact; the
product is not `ℝ`-factorizable. We disprove
`PearlTopologyProceedings1.PearlL30LindelofTimesPrecompactGroupRFact`.

**The answer is not stated in the literature in this form.** Sipacheva states that her second
group is second countable, not that it is precompact, and lists the problems her example answers
(Arhangel'skii–Tkachenko 2008, Open Problems 8.5.2, 8.5.4, 8.5.6 and half of 8.5.5) without this
one; no published reference was found that records the answer. The precompactness is a short
argument from her Lemma 5: her base at the identity consists of the subgroups `H_γ`, `γ` a finite
disjoint clopen cover, each of index `2^|γ|` (`Dimension/Precompact.lean`). Tkachenko remarked
when posing the problem (1991, Problem 4.19) that the precompact factor may be assumed second
countable. The spaces `C₁` and `S₂` are the library's Wage spaces instead of those of
Charalambous's book used by Sipacheva, and the non-`ℝ`-factorizability is proved through strong
zero-dimensionality of retracts instead of Sipacheva's z-embedding argument; see the module
docstring of `TbeOp2815` for these departures.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025), Lemma 5 and the main theorem.
* M. G. Tkachenko, *Subgroups, quotient groups and products of R-factorizable groups*, Topology
  Proc. 16 (1991), 201–231, Problem 4.19.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1157

/-- The product of a Lindelöf Hausdorff group with a precompact Hausdorff group need not be
`ℝ`-factorizable. -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlL30LindelofTimesPrecompactGroupRFact := by
  intro h
  obtain ⟨G, H, _, _, _, _, hG, hG2, hGL, hH, hH2, hGH⟩ :=
    Dimension.SipachevaReduction.exists_lindelof_precompact_not_isRFactorizableGroup
  exact hGH (h G H hG hG2 hGL hH hH2)

end TopologyByExample.OpenProblems.Solutions.TbeOp1157

end

end _Consolidated_010

-- Source: TbeOp1158.lean
section _Consolidated_011

/-!
# Two star-Lindelöf groups whose product is not star-Lindelöf, in ZFC (Pearl P41)

M. Bonanzinga (Pearl, *Problems from Topology Proceedings*, 2003, Contributed Problems P41, citing
Bonanzinga and Matveev 1996) asks whether there is, in ZFC, a pair of star-Lindelöf topological
groups whose product is not star-Lindelöf; there a space is star-Lindelöf if every open cover `𝒰`
has a countable set `F` with `St(F, 𝒰)` the whole space. We prove
`PearlTopologyProceedings1.PearlP41ProductTwoStarLindelofGroupsNotStarLin` (with both groups
Hausdorff) with E. Reznichenko's Lindelöf groups `G₁ = B(L[A])` and `H₁ = B(R[B])`
(arXiv:2303.06369, Theorem 5(1)), whose product has a discrete family of `2^ω` nonempty open sets.

**The deduction is not stated in the literature.** Reznichenko does not discuss star-Lindelöf
spaces or this problem, and no published reference was found that records the answer. The
remaining step is elementary: a Lindelöf space is star-Lindelöf, and a space with an uncountable
locally finite family of pairwise disjoint nonempty clopen sets is not (`StarLindelof.lean`); in
the product the family consists of the preimages of the diagonal singletons under the product of
the retractions. The argument also works for the variant of star-Lindelöfness with countable
subfamilies of the cover in place of countable sets of points. See `ReznichenkoStarLindelof.lean`
for how the groups and retractions are formalized.

## References

* E. Pearl (ed.), *Problems from Topology Proceedings* (2003), Contributed Problems P41
  (M. Bonanzinga).
* E. Reznichenko, *The product of Lindelöf groups and R-factorizability*, arXiv:2303.06369 (v4,
  2023, preprint), Proposition 2(1) and Theorem 5(1).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open TopologyByExample.FreeBoolean TopologyByExample.OpenProblems
  TopologyByExample.Dimension.ReznichenkoIso

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1158

/-- There are two star-Lindelöf Hausdorff groups whose product is not star-Lindelöf. -/
theorem proved : PearlTopologyProceedings1.PearlP41ProductTwoStarLindelofGroupsNotStarLin := by
  obtain ⟨A, B, hAB, hA, hB, -, hC⟩ := exists_okunevTamano_partition
  obtain ⟨hT₁, hL₁, hT₂, hL₂, hprod⟩ := lindelof_and_not_starLindelofSpace_prod hAB hA hB hC
  exact ⟨FreeBoolean (IsoSpace A B), FreeBoolean (IsoSpace B A), inferInstance,
    inferInstance, inferInstance, inferInstance, inferInstance, hT₁,
    StarLindelof.starLindelofSpace_of_lindelofSpace, inferInstance, hT₂,
    StarLindelof.starLindelofSpace_of_lindelofSpace, hprod⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1158

end

end _Consolidated_011

-- Source: TbeOp1477.lean
section _Consolidated_012

/-!
# Negative answers to the continuous-surjection part of Okunev's Problem 3.1

Take X to be a countable topological sum of double arrows and Y to be the one-point
compactification of a discrete space of cardinality continuum. There is a continuous
surjection from Cₚ(X) onto Cₚ(Y), although spread, hereditary density and hereditary
Lindelöf degree all increase. The separate question about open surjections is not addressed.

Source: Oleg Okunev, *Homeomorphisms of function spaces and hereditary cardinal invariants*,
Problem 3.1, Topology and its Applications 80 (1997), 177–188.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- A surjection of the function spaces can increase hereditary density of the base spaces. -/
theorem TbeOp1477.disproved : ¬ TkachukCpVol4.CpSurjectionMonotoneHereditaryDensity := by
  intro h
  exact OkunevInvariants.not_mono_hd
    (h _ _ inferInstance inferInstance OkunevSeries.cp_surjection)

/-- A function-space surjection can increase the hereditary Lindelöf degree of the base. -/
theorem TbeOp1478.disproved : ¬ TkachukCpVol4.CpSurjectionMonotoneHereditaryLindelof := by
  intro h
  exact OkunevInvariants.not_mono_hl
    (h _ _ inferInstance inferInstance OkunevSeries.cp_surjection)

/-- A surjection of the function spaces can increase spread of the base spaces. -/
theorem TbeOp1479.disproved : ¬ TkachukCpVol4.CpSurjectionMonotoneSpread := by
  intro h
  exact OkunevInvariants.not_mono_spread
    (h _ _ inferInstance inferInstance OkunevSeries.cp_surjection)

end TopologyByExample.OpenProblems.Solutions

end

end _Consolidated_012

-- Source: TbeOp2075.lean
section _Consolidated_013

/-!
# TBE-OP-2075: not every self-map of a tree-like continuum has a periodic point

We disprove `PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint`, the first
part of Edwards's question in W. Lewis's list of continuum theory problems (Problem 35): does
every continuous self-map of a tree-like continuum have a periodic point?

The witness is the tree-like continuum `TreeLike.PeriodicPointFree.Xm` with its continuous
self-map `TreeLike.PeriodicPointFree.fm`, which has no periodic points. The question was answered
negatively by P. Minc, *A periodic point free homeomorphism of a tree-like continuum*, Trans.
Amer. Math. Soc. 348 (1996), 1487-1519, Theorem 5.32 (read in part), whose construction is not the
one formalized here. The proof here follows the plan of P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), 1109-1121 (read
in full), whose maps have no periodic points of period at most a given `j`; the ingredients that
remove all periods (bonds of varying degree, the fibre with its itinerary map, the parametrisation
of the space and the simplified tree maps) are the agents' own, not claimed as new and not checked
by a human. See `TreeLike.PeriodicPointFree.Main` for details and the sources not obtained.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2075

open TopologyByExample.OpenProblems

/-- **TBE-OP-2075** fails: some continuous self-map of a tree-like continuum has no periodic
point. -/
theorem disproved : ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :=
  TreeLike.PeriodicPointFree.not_lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint

end TopologyByExample.OpenProblems.Solutions.TbeOp2075

end

end _Consolidated_013

-- Source: TbeOp2518.lean
section _Consolidated_014

/-!
# TBE-OP-2518: not every homeomorphism of a tree-like continuum has a periodic point

We disprove `PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint`, the second
part of Edwards's question in W. Lewis's list of continuum theory problems (Problem 35): does
every self-homeomorphism of a tree-like continuum have a periodic point?

The witness is the tree-like continuum `TreeLike.PeriodicPointFree.Xm` with its continuous
self-map `TreeLike.PeriodicPointFree.fm`, which has no periodic points. The question was answered
negatively by P. Minc, *A periodic point free homeomorphism of a tree-like continuum*, Trans.
Amer. Math. Soc. 348 (1996), 1487-1519, Theorem 5.32 (read in part), whose construction is not the
one formalized here. The proof here follows the plan of P. Minc, *A weakly chainable tree-like
continuum without the fixed point property*, Trans. Amer. Math. Soc. 351 (1999), 1109-1121 (read
in full), whose maps have no periodic points of period at most a given `j`; the ingredients that
remove all periods (bonds of varying degree, the fibre with its itinerary map, the parametrisation
of the space and the simplified tree maps) are the agents' own, not claimed as new and not checked
by a human. See `TreeLike.PeriodicPointFree.Main` for details and the sources not obtained.

The homeomorphism is the shift of the natural extension of `fm` restricted to the intersection of
the ranges of its iterates, a tree-like continuum on which `fm` is surjective
(`TreeLike.PeriodicPointFree.not_all_three_of_ppf`,
`TreeLike.PeriodicPoint.not_all_three_of_surjective_ppf`); Minc's 1996 paper uses the same shift
device, which it credits to J. B. Fugate and L. Mohler.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2518

open TopologyByExample.OpenProblems

/-- **TBE-OP-2518** fails: some self-homeomorphism of a tree-like continuum has no periodic
point. -/
theorem disproved :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint :=
  TreeLike.PeriodicPointFree.not_lewis35EdwardsTreeLikeHomeoHasPeriodicPoint

end TopologyByExample.OpenProblems.Solutions.TbeOp2518

end

end _Consolidated_014

-- Source: Tomita.lean
section _Consolidated_015

/-!
# A free ultrafilter guaranteeing convergent sequences in infinite p-compact groups

We answer Tomita's Problem S24, Pearl (ed.), *Problems from Topology Proceedings*
(2003), p. 56.

Suppose each free ultrafilter p has an infinite p-compact group Gₚ with no
nontrivial convergent sequence. In the product of their compact completions
choose a countable sequence injective in every coordinate. Closing the subgroup
it generates gives a separable compact group B. This group is dyadic.

Inside B choose a dense set D of size at most continuum such that each sequence
in D has a convergent subsequence in B. For this take images of finite-support
points of a Cantor cube, as in the dyadic sequence proof in the project's
CompactHausdorffTransfers. Adjoin one such subsequential limit per sequence.

The Hewitt–Marczewski–Pondiczery theorem gives one free ultrafilter p such
that all the chosen points and limits are p-limits of words in our generators.
Consequently their projections to the compact completion of Gₚ lie in Gₚ.
The projection of D is infinite by density, giving the desired contradiction.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
open Set Filter Cardinal Topology TopologicalSpace Function
namespace TopologyByExample.OpenProblems.Solutions.Tomita
open TopologyByExample.SetTheory PearlTopologyProceedings1

section Cube

/-- Points supported on finite sets suffice to meet every open set. -/
private theorem finite_point {ι : Type} {U : Set (ι → Bool)} (ho : IsOpen U) (h : U.Nonempty) :
    ∃ z ∈ U, {i | z i = true}.Finite := by
  classical
  obtain ⟨x, hx⟩ := h
  obtain ⟨S, V, hV, hS⟩ := isOpen_pi_iff.mp ho x hx
  let z (i : ι) := if i ∈ S then x i else false
  refine ⟨z, hS ?_, S.finite_toSet.subset ?_⟩
  · intro i hi
    simpa only [z, Finset.mem_coe.mp hi, ite_true] using (hV i hi).2
  · intro i hi
    by_contra hn
    change i ∉ S at hn
    exact Bool.false_ne_true (by simpa only [z, hn, ite_false, mem_ofPred_eq] using hi)

/-- The supports of a sequence together use only countably many coordinates. -/
private theorem finite_subseq {ι : Type} (d : ℕ → ι → Bool)
    (hd : ∀ n, {i | d n i = true}.Finite) :
    ∃ z : ι → Bool, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (d ∘ φ) atTop (𝓝 z) := by
  classical
  let J := ⋃ n, {i | d n i = true}
  have : Countable J := (countable_iUnion fun n ↦ (hd n).countable).to_subtype
  let g : ℕ → J → Bool := fun n i ↦ d n i.val
  obtain ⟨z, _, φ, hφ, ht⟩ := isSeqCompact_univ (x := g) fun _ ↦ trivial
  refine ⟨fun i ↦ if hi : i ∈ J then z ⟨i, hi⟩ else false, φ, hφ, tendsto_pi_nhds.mpr ?_⟩
  intro i
  by_cases hi : i ∈ J
  · rw [dite_eq_left hi]
    exact tendsto_pi_nhds.mp ht ⟨i, hi⟩
  · rw [dite_eq_right hi]
    have hz (n : ℕ) : d n i = false := Bool.eq_false_iff.mpr fun h ↦
      hi (mem_iUnion.mpr ⟨n, h⟩)
    simp only [comp_apply, hz]
    exact tendsto_const_nhds

/-- The interiors of closures of subsets of the dense sequence form a base.
Choose a finite-support representative over each nonempty basic open set. -/
private theorem dense_points {B : Type} [TopologicalSpace B] [RegularSpace B]
    (d : ℕ → B) (hd : DenseRange d) {ι : Type} (f : (ι → Bool) → B)
    (hf : Continuous f) (hs : Surjective f) :
    ∃ a : Set ℕ → B, DenseRange a ∧ ∀ s : ℕ → Set ℕ, ∃ z : B, ∃ φ : ℕ → ℕ,
      StrictMono φ ∧ Tendsto (fun n ↦ a (s (φ n))) atTop (𝓝 z) := by
  classical
  let U (A : Set ℕ) := interior (closure (d '' A))
  have aux (A : Set ℕ) : ∃ z : ι → Bool, {i | z i = true}.Finite ∧
      ((U A).Nonempty → f z ∈ U A) := by
    by_cases h : (U A).Nonempty
    · obtain ⟨z, hz, hfin⟩ := finite_point (isOpen_interior.preimage hf)
        (h.preimage' (fun y _ ↦ hs y))
      exact ⟨z, hfin, fun _ ↦ hz⟩
    · exact ⟨fun _ ↦ false, by simp, fun ha ↦ (h ha).elim⟩
  choose w hw hmem using aux
  refine ⟨f ∘ w, ?_, ?_⟩
  · intro b
    apply mem_closure_iff.mpr
    intro V hV hb
    obtain ⟨F, hbF, hF, hfV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hb)
    obtain ⟨W, hWF, hW, hbW⟩ := mem_nhds_iff.mp hbF
    have hwV := (closure_minimal hWF hF).trans hfV
    let A := d ⁻¹' W
    have hW' : W ⊆ U A := by
      apply interior_maximal _ hW
      unfold A
      rw [image_preimage_eq_inter_range]
      exact fun y hy ↦ hW.inter_closure ⟨hy, hd y⟩
    exact ⟨_, hwV (closure_mono (image_preimage_subset d W)
      (interior_subset (hmem A ⟨b, hW' hbW⟩))), mem_range_self A⟩
  · intro s
    obtain ⟨z, φ, hφ, ht⟩ := finite_subseq (w ∘ s) fun n ↦ hw _
    exact ⟨f z, φ, hφ, (hf.tendsto z).comp ht⟩

end Cube

/-- A single free ultrafilter suffices for the prescribed continuum many limits. -/
private theorem common_filter {B : Type} [TopologicalSpace B] (d : ℕ → B) (hd : DenseRange d)
    (L : (ℕ → Set ℕ) → B) :
    ∃ p : BetaNatRemainder, ∀ i, ∃ t : ℕ → ℕ, Tendsto (d ∘ t) (p.val : Filter ℕ) (𝓝 (L i)) := by
  classical
  let I := ℕ → Set ℕ
  have hI : #I ≤ #(ℕ → Bool) := by
    unfold I
    rw [mk_arrow, mk_arrow, mk_set, mk_bool, mk_nat, lift_id, lift_id, lift_id,
      ← power_mul, aleph0_mul_aleph0]
  obtain ⟨e⟩ := hI
  have : SeparableSpace (I → ℕ) := CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨g, hg⟩ := exists_dense_seq (I → ℕ)
  let a := fun n : ℕ ↦ Pi.map (fun _ : I ↦ d) (g n)
  have ha : DenseRange a :=
    (DenseRange.piMap (f := fun _ : I ↦ d) (fun _ ↦ hd)).comp hg
      (continuous_pi fun i ↦ continuous_of_discreteTopology.comp (continuous_apply i))
  let b (n : ℕ) := a (Nat.unpair n).1
  have hlim : MapClusterPt L cofinite b := by
    apply mapClusterPt_iff_frequently.mpr
    intro U hU
    obtain ⟨V, hVU, hV, hv⟩ := mem_nhds_iff.mp hU
    obtain ⟨m, hm⟩ := ha.exists_mem_open hV ⟨L, hv⟩
    apply frequently_cofinite_iff_infinite.mpr
    have hi : Injective (Nat.pair m) := by
      intro i j h
      simpa using congrArg (fun t ↦ (Nat.unpair t).2) h
    apply (infinite_range_of_injective hi).mono
    rintro _ ⟨n, rfl⟩
    simpa [b] using hVU hm
  obtain ⟨p, hp, ht⟩ := mapClusterPt_iff_ultrafilter.mp hlim
  exact ⟨⟨p, hp⟩, fun i ↦ ⟨fun n ↦ g (Nat.unpair n).1 i, tendsto_pi_nhds.mp ht i⟩⟩

private def Reach {B : Type} [TopologicalSpace B] (p : BetaNatRemainder)
    (d : FreeGroup ℕ → B) (x : B) : Prop :=
  ∃ t : ℕ → FreeGroup ℕ, Tendsto (d ∘ t) (p.val : Filter ℕ) (𝓝 x)

/-- The image of the free group gives a dense sequence. The same ultrafilter
reaches every selected point and every selected subsequential limit. -/
private theorem rich_filter {B : Type} [Group B] [TopologicalSpace B] [IsTopologicalGroup B]
    [CompactSpace B] [T2Space B] (d : FreeGroup ℕ → B) (hd : DenseRange d) :
    ∃ (p : BetaNatRemainder) (a : Set ℕ → B), DenseRange a ∧ (∀ i, Reach p d (a i)) ∧
      ∀ s : ℕ → Set ℕ, ∃ z : B, Reach p d z ∧
        ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (fun n ↦ a (s (φ n))) atTop (𝓝 z) := by
  have : Countable (FreeGroup ℕ) := FreeGroup.toWord_injective.countable
  obtain ⟨w, hw⟩ := exists_surjective_nat (FreeGroup ℕ)
  have hd' : DenseRange (d ∘ w) := by
    unfold DenseRange
    rw [range_comp, hw.range_eq, image_univ]
    exact hd
  have hdy := TbeOp3236.proved B univ continuous_mul inferInstance
    isCompact_univ univ_nonempty isOpen_univ.isGδ
  obtain ⟨ι, g, hg, hgs⟩ := hdy.out.2.2.resolve_left (fun h ↦ h.false ⟨1, mem_univ _⟩)
  obtain ⟨a, ha, hs⟩ := dense_points (d ∘ w) hd' (Subtype.val ∘ g)
    (continuous_subtypeVal.comp hg) (fun y ↦ by
      obtain ⟨x, hx⟩ := hgs ⟨y, mem_univ _⟩
      exact ⟨x, congrArg Subtype.val hx⟩)
  choose L φ hφ ht using hs
  obtain ⟨p, hp⟩ := common_filter (d ∘ w) hd' L
  have hL (s) : Reach p d (L s) := by
    obtain ⟨t, ht⟩ := hp s
    exact ⟨w ∘ t, ht⟩
  refine ⟨p, a, ha, fun i ↦ ?_, fun s ↦ ⟨_, hL s, _, hφ s, ht s⟩⟩
  have he : a i = L (fun _ ↦ i) := tendsto_nhds_unique tendsto_const_nhds (ht (fun _ ↦ i))
  exact he.symm ▸ hL (fun _ ↦ i)

/-- A counterexample group embeds in a compact group. All p-limits of sequences
of words still belong to the embedded copy of the original group. -/
private theorem counterexample (H : PearlS24EveryUltrafilterPCompactGroupNoConvSeq)
    (p : BetaNatRemainder) :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (f : FreeGroup ℕ →* K),
      Injective (f ∘ FreeGroup.of) ∧
        ∀ (u : ℕ → K) (z : K), (∀ n, Reach p f (u n)) → Reach p f z →
          Tendsto u atTop (𝓝 z) → ¬ Injective u := by
  obtain ⟨G, _, _, _, _, _, hp, hn⟩ := H p.val p.property
  have hc : CountablyCompactSpace G := by
    refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
    obtain ⟨z, hz⟩ := hp u
    exact ⟨z, mem_univ _, mapClusterPt_iff_ultrafilter.mpr
      ⟨p.val, Nat.cofinite_eq_atTop ▸ p.property, hz⟩⟩
  obtain ⟨K, _, _, _, _, _, i, hi, _⟩ := TbeOp0898.exists_compact_completion G
  let g := Infinite.natEmbedding G
  let F : FreeGroup ℕ →* G := FreeGroup.lift g
  let f := i.comp F
  have hmem (x : K) (hx : Reach p f x) : ∃ y, i y = x := by
    obtain ⟨t, ht⟩ := hx
    obtain ⟨y, hy⟩ := hp (F ∘ t)
    exact ⟨y, tendsto_nhds_unique ((hi.continuous.tendsto y).comp hy) ht⟩
  refine ⟨K, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, f,
    ?_, fun u z hu hz ht hinj ↦ ?_⟩
  · intro n m he
    apply g.injective
    apply hi.injective
    simpa only [f, F, comp_apply, MonoidHom.comp_apply, FreeGroup.lift_apply_of] using he
  · choose v hv using fun n ↦ hmem _ (hu n)
    obtain ⟨y, rfl⟩ := hmem _ hz
    have he : i ∘ v = u := funext hv
    rw [← he] at ht hinj
    exact hn ⟨⟨v, y, Injective.of_comp hinj, hi.tendsto_nhds_iff.mpr ht⟩⟩

/-- A continuous map with infinite image takes infinitely many distinct values
on every dense set, provided the target is Hausdorff. -/
private theorem choose_distinct {B K : Type} [TopologicalSpace B] [TopologicalSpace K] [T2Space K]
    (a : Set ℕ → B) (ha : DenseRange a) (π : B → K) (hπ : Continuous π)
    (h : (range π).Infinite) :
    ∃ s : ℕ → Set ℕ, Injective (fun n ↦ π (a (s n))) := by
  have hinf : (range (π ∘ a)).Infinite := by
    intro hfin
    apply h
    refine hfin.subset ?_
    rw [← hfin.isClosed.closure_eq, range_comp]
    rintro _ ⟨b, rfl⟩
    exact image_closure_subset_closure_image hπ ⟨b, ha b, rfl⟩
  let e := hinf.natEmbedding
  choose s hs using fun n ↦ (e n).property
  exact ⟨s, fun i j hij ↦ e.injective (Subtype.ext ((hs i).symm.trans (hij.trans (hs j))))⟩

/-- TBE-OP-1159. Some free ultrafilter p forces a nontrivial convergent
sequence in every infinite Hausdorff p-compact group. -/
theorem op1159 : ¬ PearlS24EveryUltrafilterPCompactGroupNoConvSeq := by
  classical
  intro H
  choose K gK tK hK cK sK f hf using counterexample H
  let F : FreeGroup ℕ →* ∀ p, K p := MonoidHom.pi f
  let B := F.range.topologicalClosure
  have : CompactSpace B :=
    isCompact_iff_compactSpace.mp F.range.isClosed_topologicalClosure.isCompact
  let d : FreeGroup ℕ → B := inclusion subset_closure ∘ rangeFactorization F
  have hd : DenseRange d :=
    ((denseRange_inclusion_iff subset_closure).2 subset_rfl).comp
      rangeFactorization_surjective.denseRange (continuous_inclusion subset_closure)
  obtain ⟨p, a, ha, hra, hs⟩ := rich_filter d hd
  let π : B → K p := fun b ↦ b.val p
  have hπ : Continuous π := (continuous_apply p).comp continuous_subtypeVal
  have hinf : (range π).Infinite :=
    (infinite_range_of_injective (hf p).1).mono (by
      rintro _ ⟨n, rfl⟩
      exact ⟨d (FreeGroup.of n), rfl⟩)
  obtain ⟨s, hinj⟩ := choose_distinct a ha π hπ hinf
  obtain ⟨z, hz, φ, hφ, ht⟩ := hs s
  have hr (x : B) (hx : Reach p d x) : Reach p (f p) (π x) := by
    obtain ⟨t, ht⟩ := hx
    exact ⟨t, (hπ.tendsto x).comp ht⟩
  exact (hf p).2 (fun n ↦ π (a (s (φ n)))) (π z) (fun _ ↦ hr _ (hra _)) (hr z hz)
    ((hπ.tendsto z).comp ht) (hinj.comp hφ.injective)

end TopologyByExample.OpenProblems.Solutions.Tomita

end

end _Consolidated_015

-- Source: TreeLike/SmallDisplacement/Factor.lean
section _Consolidated_016

/-!
# The factor space of the small-displacement example

The space and maps of the proof of Theorem 4.2 of P. Minc, *A tree-like continuum admitting
fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46 (1992), 99-106, are
built from a tree-like continuum with a fixed-point-free self-map and a closed nonempty set mapped
into itself by that map (`Product`). The paper uses for this its variants `B_j` of Bellamy's
continuum with the sets `Z_j`. Here the factor is instead the continuum `Xm` with the self-map
`fm` without periodic points formalized for TBE-OP-0122, TBE-OP-2075 and TBE-OP-2518
(`PeriodicPointFree`, whose key ingredients are the agents' own), and the set is `Zm`, the fibre
over the base point, on which `fm` acts by the shift `rm`. This choice of factor is the agents'
own.

The facts recorded for the product construction:
* `fm_ne`: `fm` has no fixed point;
* `isClosed_Zm`, `mapsTo_fm_Zm`, `ζm_mem`: `Zm` is closed, mapped into itself, and contains `ζm`;
* `σX_surjective`, `σX_mono`, `σX_sep`: the tree maps `σX k` are surjective, each determines the
  previous one, and together they separate points (the three facts behind `hasTreeCovers_Xm`);
* `finite_image_σX_Zm`: each `σX k` takes finitely many values on `Zm`, namely base vertices of
  the legs of the first lap, one for each cell.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.TreeLike.SmallDisplacement

open TopologyByExample.TreeLike.PeriodicPointFree

/-- The fibre of `Xm` over the base point: the points with parameters `(z, 0, a0)`. -/
def Zm : Set Xm := Set.range fun z : Hm ↦ Φx wm (z, 0, a0)

/-- A chosen point of `Zm`. -/
def ζm : Xm := Φx wm (Classical.arbitrary Hm, 0, a0)

/-- `ζm` lies in `Zm`. -/
theorem ζm_mem : ζm ∈ Zm := ⟨_, rfl⟩

/-- `Zm` is closed. -/
theorem isClosed_Zm : IsClosed Zm :=
  (isCompact_range ((Φx wm).continuous.comp (continuous_id.prodMk continuous_const))).isClosed

/-- `fm` maps `Zm` into itself. -/
theorem mapsTo_fm_Zm : Set.MapsTo fm Zm Zm := by
  rintro _ ⟨z, rfl⟩
  exact ⟨rm z, (fbar_iterate_a0 rm wm rm_wm 1 z).symm⟩

/-- `fm` has no fixed point. -/
theorem fm_ne (x : Xm) : fm x ≠ x := fm_no_periodic 1 one_pos x

/-- The tree maps on `Xm` are surjective. -/
theorem σX_surjective (k : ℕ) : Function.Surjective (σX k) := by
  intro y
  obtain ⟨p, rfl⟩ := σt_surjective k y
  exact ⟨Φx wm p, σX_Φx k p⟩

/-- Each tree map on `Xm` determines the previous one. -/
theorem σX_mono (k : ℕ) (x x' : Xm) (h : σX (k + 1) x = σX (k + 1) x') : σX k x = σX k x' := by
  obtain ⟨p, rfl⟩ := Φx_surjective wm x
  obtain ⟨p', rfl⟩ := Φx_surjective wm x'
  rw [σX_Φx, σX_Φx] at h ⊢
  exact σt_mono h

/-- The tree maps on `Xm` separate points. -/
theorem σX_sep (x x' : Xm) (hne : x ≠ x') : ∃ k, σX k x ≠ σX k x' := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  obtain ⟨⟨z', s', a'⟩, rfl⟩ := Φx_surjective wm x'
  by_contra hall
  push Not at hall
  refine hne ((Φx_eq_iff wm).mpr ((Φ_eq_iff wm).mpr (σt_sep fun k ↦ ?_)))
  exact (σX_Φx k _).symm.trans ((hall k).trans (σX_Φx k _))

/-- Each tree map takes finitely many values on `Zm`: the value at `(z, 0, a0)` depends only on the
cell of `z`. -/
theorem finite_image_σX_Zm (k : ℕ) : (σX k '' Zm).Finite := by
  refine (Set.finite_range fun c : tmC k ↦ (⟨(tmD k).tmLegPt (tmLap k a0) c
    ((0 : unitInterval) : ℝ), StarChainData.tmLegPt_mem _ _ (0 : unitInterval).property⟩ :
      tmT k)).subset ?_
  rintro _ ⟨_, ⟨z, rfl⟩, rfl⟩
  exact ⟨tmCellOf k z, (σX_Φx k (z, 0, a0)).symm⟩

end TopologyByExample.TreeLike.SmallDisplacement

end
end

end _Consolidated_016

-- Source: WeakDimension/Countable.lean
section _Consolidated_017

/-!
# Property C of countable-dimensional metrizable spaces

A clopen subcover of a Lindelöf zero-dimensional space can be indexed by the natural
numbers. Removing the earlier members from each clopen set gives a disjoint open
refinement. For a countable-dimensional space, use one such refinement on each
zero-dimensional subspace and extend it to the corresponding open cover.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

universe u v

variable {X : Type u} [TopologicalSpace X]

/-- A zero-dimensional Lindelöf space admits a disjoint open refinement of any open cover,
indexed by the original cover members. -/
theorem disjoint_open_refinement_of_zeroDimensional [ZeroDimensionalSpace X] [LindelofSpace X]
    {I : Type v} (U : I → Set X) (hu : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) :
    ∃ V : I → Set X, (∀ i, IsOpen (V i) ∧ V i ⊆ U i) ∧
      (Pairwise fun i j ↦ Disjoint (V i) (V j)) ∧ ∀ x, ∃ i, x ∈ V i := by
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨fun _ ↦ ∅, fun _ ↦ ⟨isOpen_empty, empty_subset _⟩,
      fun _ _ _ ↦ by simp only [disjoint_of_subsingleton], isEmptyElim⟩
  · have hlocal (x : X) : ∃ i B, IsClopen B ∧ x ∈ B ∧ B ⊆ U i := by
      obtain ⟨i, hi⟩ := hc x
      obtain ⟨B, hB, hx, hs⟩ := exists_isClopen_mem_of_isOpen (hu i) hi
      exact ⟨i, B, hB, hx, hs⟩
    choose label B hB hxB hBU using hlocal
    obtain ⟨e, he⟩ := isLindelof_univ.indexed_countable_subcover B
      (fun x ↦ (hB x).isOpen) (fun x _ ↦ mem_iUnion.mpr ⟨x, hxB x⟩)
    let C (n : ℕ) := B (e n)
    let D := disjointed C
    have hopen (n : ℕ) : IsOpen (D n) := by
      rw [show D n = C n \ (Finset.Iio n).sup C from rfl, Finset.sup_set_eq_biUnion]
      exact (hB (e n)).isOpen.sdiff (isClosed_biUnion_finset fun j _ ↦ (hB (e j)).isClosed)
    have hD (x : X) : x ∈ ⋃ n, D n := by
      rw [show (⋃ n, D n) = ⋃ n, C n from iUnion_disjointed]
      exact he (mem_univ x)
    let V (i : I) := ⋃ n, ⋃ _ : label (e n) = i, D n
    refine ⟨V, fun i ↦ ⟨isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ hopen n, ?_⟩,
      ?_, fun x ↦ ?_⟩
    · refine iUnion₂_subset fun n h ↦ ?_
      exact (disjointed_subset C n).trans (h ▸ hBU (e n))
    · intro i j hij
      refine disjoint_left.mpr fun x hxi hxj ↦ ?_
      obtain ⟨a, rfl, hxa⟩ := mem_iUnion₂.mp hxi
      obtain ⟨b, rfl, hxb⟩ := mem_iUnion₂.mp hxj
      exact disjoint_left.mp (disjoint_disjointed C
        (fun h ↦ hij (congrArg (fun n ↦ label (e n)) h))) hxa hxb
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (hD x)
      exact ⟨label (e n), mem_iUnion₂.mpr ⟨n, rfl, hn⟩⟩

/-- Second-countable metrizable countable-dimensional spaces have property C. -/
theorem propertyC_of_countableDimensional [SecondCountableTopology X] [MetrizableSpace X]
    [CountableDimensionalSpace X] : RecentProgress3Part1.IsCSpace X := by
  obtain ⟨S, hS, hdim⟩ := CountableDimensionalSpace.out (X := X)
  refine propertyC_of_screens fun {κ} U hu ↦ ?_
  have hrow (n : ℕ) : ∃ V : κ n → Set X, (∀ i, IsOpen (V i) ∧ V i ⊆ U n i) ∧
      (Pairwise fun i j ↦ Disjoint (V i) (V j)) ∧ ∀ x ∈ S n, ∃ i, x ∈ V i := by
    have : ZeroDimensionalSpace ↥(S n) := hdim n
    obtain ⟨W, hw, hd, hc⟩ := disjoint_open_refinement_of_zeroDimensional
      (fun i ↦ (Subtype.val : S n → X) ⁻¹' U n i)
      (fun i ↦ ((hu n).1 i).preimage continuous_subtypeVal) (fun x ↦ (hu n).2 x.val)
    obtain ⟨V, hv, hd'⟩ := extend_row (hu n).1 W hw hd
    refine ⟨V, fun i ↦ ⟨(hv i).1, (hv i).2.1⟩, hd', fun x hx ↦ ?_⟩
    obtain ⟨i, hi⟩ := hc ⟨x, hx⟩
    exact ⟨i, (hv i).2.2 hi⟩
  choose V hv hd hc using hrow
  refine ⟨V, hv, hd, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hS.symm ▸ mem_univ x : x ∈ ⋃ n, S n)
  obtain ⟨i, hi⟩ := hc n x hn
  exact ⟨n, i, hi⟩

/-- Compact metrizable spaces of finite covering dimension have property C. -/
theorem propertyC_of_coveringDimLe {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] {d : ℕ} (h : CoveringDimLe d X) : RecentProgress3Part1.IsCSpace X := by
  have : FiniteDimensionalSpace X :=
    ⟨d, Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe h⟩
  have : CountableDimensionalSpace X :=
    PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  exact propertyC_of_countableDimensional

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_017
