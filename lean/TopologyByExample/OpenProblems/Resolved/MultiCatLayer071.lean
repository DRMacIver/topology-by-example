/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Algebra.Field.ZMod
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.Algebra.FilterBasis
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.MetricSpace.Closeds
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.UniformSpace.Uniformizable
import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer014
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0696
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer069
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer070
import TopologyByExample.OpenProblems.Resolved.RecentProgress2Part02
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part02

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer071`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0336/Circle.lean
section _Consolidated_001

/-!
# An even-degree bonding map and its natural extension

For Heath's example we use the real scalar perturbation from TbeOp0502 before
folding. On a circle of length two it has degree two. On the same domain it
also gives a lift to the double cover of that circle.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open TreeLike SequentialInverseLimit TbeOp0502

scoped instance twoPos : Fact (0 < (2 : ℝ)) := ⟨by norm_num⟩
scoped instance fourPos : Fact (0 < (4 : ℝ)) := ⟨by norm_num⟩

/-- Circle of length two. -/
abbrev Circ := AddCircle (2 : ℝ)

/-- Its double cover. -/
abbrev Doub := AddCircle (4 : ℝ)

/-- Quotient modulo two. -/
abbrev p (t : ℝ) : Circ := t

/-- Quotient modulo four. -/
abbrev q (t : ℝ) : Doub := t

theorem cp : Continuous p := AddCircle.continuous_mk' _
theorem cq : Continuous q := AddCircle.continuous_mk' _

theorem addTwo (t : ℝ) : p (t + 2) = p t := AddCircle.coe_add_period _ _
theorem addFour (t : ℝ) : q (t + 4) = q t := AddCircle.coe_add_period _ _

theorem two_gap {a b : ℝ} (he : p a = p b) (h : |a - b| < 2) : a = b := by
  have hh : p (a - b) = 0 := by rw [p, AddCircle.coe_sub, sub_eq_zero]; exact he
  obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff _).mp hh
  rw [zsmul_eq_mul] at hn
  rw [← hn, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at h
  have lt : |(n : ℝ)| < 1 := by linarith
  have z : n = 0 := by
    have : |n| < 1 := by exact_mod_cast lt
    rw [abs_lt] at this
    omega
  rw [z] at hn
  simpa only [Int.cast_zero, zero_mul, eq_comm, sub_eq_zero] using hn

variable (v : Scalar)

theorem step (t : ℝ) : v.u (t + 2) = v.u t + 4 := by
  have h := v.period 1 t
  norm_num at h
  rwa [add_comm, add_comm (v.u t)]

theorem per : Periodic (p ∘ v.u) 2 := fun t => by
  simp only [comp_apply, step, show v.u t + 4 = v.u t + 2 + 2 by ring, addTwo]

theorem per4 : Periodic (q ∘ v.u) 2 := fun t => by
  simp only [comp_apply, step, addFour]

/-- The degree-two circle map. -/
def bond : C(Circ, Circ) :=
  ⟨(per v).lift, (QuotientAddGroup.isQuotientMap_mk _).continuous_iff.mpr (cp.comp v.cont)⟩

/-- The map into the double cover induced by the same real lift. -/
def up : C(Circ, Doub) :=
  ⟨(per4 v).lift, (QuotientAddGroup.isQuotientMap_mk _).continuous_iff.mpr (cq.comp v.cont)⟩

theorem bond_p (x : ℝ) : bond v (p x) = p (v.u x) := rfl
theorem up_p (x : ℝ) : up v (p x) = q (v.u x) := rfl

theorem bond_onto : Surjective (bond v) := by
  intro x
  obtain ⟨a, ha, rfl⟩ := AddCircle.eq_coe_Ico x
  have hu : v.u 0 = 0 := by
    have ho := v.odd 0
    simp only [neg_zero] at ho
    linarith
  have hb := step v 0
  rw [zero_add, hu] at hb
  obtain ⟨t, _, ht⟩ := intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 2)
    v.cont.continuousOn (show a ∈ Icc (v.u 0) (v.u 2) from
      ⟨hu.symm ▸ ha.1, by linarith [ha.2]⟩)
  exact ⟨p t, by rw [bond_p, ht]⟩

/-- Natural extension of the circle map. -/
abbrev Sol := natExt (bond v)

/-- Its coordinate projections. -/
abbrev coord (n : ℕ) := proj (bond v) n

theorem onto (n : ℕ) : Surjective (coord v n) :=
  surjective_projection (X := fun _ => Circ) (constSys (bond v)) (fun _ => bond_onto v) n

theorem metric : IsMetricContinuum (Sol v) :=
  ⟨⟨(onto v 0).nontrivial, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

theorem projection_cover {ι : Type} (W : ι → Set (Sol v)) (ho : ∀ i, IsOpen (W i))
    (hc : ⋃ i, W i = univ) :
    ∃ (n : ℕ) (V : ι → Set Circ), (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      ∀ i, coord v n ⁻¹' V i ⊆ W i :=
  exists_projection_refinement (X := fun _ => Circ) (constSys (bond v))
    (fun _ => bond_onto v) W ho hc

theorem iter_coe (t : ℝ) (n : ℕ) :
    (bond v : Circ → Circ)^[n] (p t) = p (v.u^[n] t) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, bond_p, iterate_succ_apply']

theorem iter_coord (m n : ℕ) (x : Sol v) :
    (bond v : Circ → Circ)^[n] (coord v (m + n) x) = coord v m x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [iterate_succ_apply, Nat.add_succ, coord, proj_succ]
    exact ih

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end

end _Consolidated_001

-- Source: TbeOp0473.lean
section _Consolidated_002

/-!
# A Fréchet–Urysohn α₁ group whose square has uncountable o-tightness

The group is a direct sum of binary planes indexed by the countable ordinals.
A column of Moore's oscillation coloring now gives a separate linear test at each
earlier ordinal. The resulting neighborhoods are strong enough to exclude countable
families of open rectangles in the square. Prescribing just one color per row in
finite blocks suffices for countable tightness. This allows the test columns to have
only countably many restrictions to each countable initial segment, so closure
witnesses in the group can be chosen to be sequences.

The construction answers Shakhmatov's questions 6.7(ii) and 6.14 from *Recent Progress
in General Topology II* as well as the product questions of Arhangel'skii and Tkachenko.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open TbeOp0326 ArhangelskiiTkachenkoGroups1 RecentProgress2

/-- One group witnesses all the failures of productivity below. -/
public theorem example_group :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ FrechetUrysohnSpace G ∧ IsAlpha1Space G ∧
    ¬ IsCountablyOTight (G × G) := by
  obtain ⟨d, c, hp, hc⟩ := exists_coloring
  let := (kernelBasis d c).topology
  have : IsTopologicalAddGroup Rows := (kernelBasis d c).isTopologicalAddGroup
  exact ⟨Multiplicative Rows, inferInstance, inferInstance, inferInstance, kernelBasis_t2 d c,
    frechet_kernel hp hc, alpha1_of_countable_neighborhoods (countable_neighborhoods d hc),
    not_o_tight_square hp⟩

/-- Shakhmatov's Question 6.7(ii), TBE-OP-0473. -/
public theorem square_uncountable_tightness :
    ShakhmatovZfcFrechetGroupSquareUncountableTightness := by
  obtain ⟨G, g, t, hG, hT, hf, -, hn⟩ := example_group
  exact ⟨G, g, t, hG, hT, hf, fun ht ↦ hn (o_tight_of_tight ht)⟩

/-- Shakhmatov's Question 6.14, TBE-OP-0893. -/
public theorem alpha1_nonfrechet_square :
    ShakhmatovZfcFrechetAlpha1GroupNonFrechetSquare := by
  obtain ⟨G, g, t, hG, hT, hf, ha, hn⟩ := example_group
  exact ⟨G, g, t, hG, hT, hf, ha, fun h ↦ hn (o_tight_of_tight (tight_of_frechet h))⟩

/-- Arhangel'skii's question, TBE-OP-0240. -/
public theorem nonfrechet_square :
    TopologicalGroups.ArhangelskiiFrechetGroupNonFrechetSquareZFC := by
  obtain ⟨G, g, t, hG, hT, hf, -, hn⟩ := alpha1_nonfrechet_square
  exact ⟨G, g, t, hG, hT, hf, hn⟩

/-- Arhangel'skii and Tkachenko, Problem 6.4.2, first part, TBE-OP-2799. -/
public theorem not_countably_tight_group_square :
    ¬ ArhangelskiiTkachenkoGroups2.CountablyTightGroupSquareCountableOTightness := by
  intro h
  obtain ⟨G, _, _, hG, hT, hf, -, hn⟩ := example_group
  exact hn (h G hG hT (tight_of_frechet hf))

/-- Arhangel'skii, Problem 10.6(b), TBE-OP-4188. -/
public theorem not_product_countably_tight_groups :
    ¬ ArhangelskiiProductCountablyTightGroupsCountableOTightness := by
  intro h
  obtain ⟨G, _, _, hG, hT, hf, -, hn⟩ := example_group
  have hp := h (Fin 2) (fun _ ↦ G) (fun _ ↦ ⟨hG, hT, tight_of_frechet hf⟩)
  exact hn (o_tight_image Homeomorph.finTwoArrow fun U x hu hx ↦ hp U hu x hx)

/-- Arhangel'skii and Tkachenko, Problem 5.5.3, TBE-OP-3234. -/
public theorem not_product_with_k_group : ¬ At553ProductOTightAndKGroupOTight := by
  intro h
  obtain ⟨G, _, _, hG, hT, hf, -, hn⟩ := example_group
  exact hn (h G G hG hT (o_tight_of_tight (tight_of_frechet hf)) hG hT (kSpace_of_frechet hf))

/-- Arhangel'skii and Tkachenko, Problem 5.5.4, TBE-OP-2792. -/
public theorem not_product_k_groups : ¬ At554ArbitraryProductKGroupsOTight := by
  intro h
  obtain ⟨G, _, _, hG, hT, hf, -, hn⟩ := example_group
  have hp := h (Fin 2) (fun _ ↦ G) (fun _ ↦ ⟨hG, hT, kSpace_of_frechet hf⟩)
  exact hn (o_tight_image Homeomorph.finTwoArrow hp)

/-- Arhangel'skii and Tkachenko, Problem 5.5.5, TBE-OP-1507. -/
public theorem not_o_tightness_formula : ¬ At555ProductOTightnessFormulaGroups := by
  intro h
  obtain ⟨G, _, _, hG, hT, hf, -, hn⟩ := example_group
  have he := ot_eq_aleph0_iff.mpr (o_tight_of_tight (tight_of_frechet hf))
  apply hn
  rw [← ot_eq_aleph0_iff, h G G hG hT hG hT, he, Cardinal.aleph0_mul_aleph0]

end TopologyByExample.OpenProblems.Solutions.TbeOp0473

end _Consolidated_002

-- Source: TbeOp0502/Nesting.lean
section _Consolidated_003

/-!
# Nesting over the scaled interval projections

If a compact interval maps to a proper part of one coordinate under an iterate,
its unfolded image has length at most twice the width of that coordinate. For
two intersecting continua with incomparable projected images, the bound applies
to both intervals at a common coordinate. The crookedness condition then rules
out lifting the pair through every iterate, as in the projection argument of
P. Minc, *A hereditarily indecomposable tree-like continuum without the fixed
point property*, Proposition 2.9.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

variable (v : Scalar)

theorem atLevel_image (n i : ℕ) (C : Set core) :
    atLevel i '' ((perturb v)^[n] '' C) = saw i '' (v.u^[n] '' (atLevel i '' C)) := by
  simp only [image_image, atLevel_iterate]

theorem diam_unfolded {n i : ℕ} {C : Set core} (hc : IsConnected C)
    {t : ℝ} (ht : t ∈ Icc 0 (width i))
    (hm : t ∉ atLevel i '' ((perturb v)^[n] '' C)) :
    Metric.diam (v.u^[n] '' (atLevel i '' C)) ≤ 2 * width i := by
  rw [atLevel_image] at hm
  exact diam_le_of_saw_omits
    ((hc.image _ (atLevel i).continuous.continuousOn).image _
      (v.cont.iterate n).continuousOn) ht hm

theorem expand_iterate {I : Set ℝ} (hi : IsCompact I) (hc : IsConnected I) (n : ℕ) :
    (3 / 2) ^ n * Metric.diam I ≤ Metric.diam (v.u^[n] '' I) := by
  induction n with
  | zero => simp only [pow_zero, one_mul, iterate_zero, id_eq, image_id_eq, Std.le_refl]
  | succ n ih =>
    rw [pow_succ', mul_assoc, iterate_succ', image_comp]
    exact (mul_le_mul_of_nonneg_left ih (by norm_num : (0 : ℝ) ≤ 3 / 2)).trans
      (v.expands _ (hi.image (v.cont.iterate n))
        (hc.image _ (v.cont.iterate n).continuousOn))

/-- A point of the base outside a projected compact set stays outside at all late levels. -/
theorem separate_levels {C : Set core} (hc : IsCompact C) {x : core} (h : base x ∉ base '' C) :
    ∃ k, ∀ i ≥ k, atLevel i x ∉ atLevel i '' C := by
  have hex : ∃ k, atLevel k x ∉ atLevel k '' C := by
    by_contra! hn
    exact h (exists_matching hc hn)
  obtain ⟨k, hk⟩ := hex
  refine ⟨k, fun i hi => ?_⟩
  rintro ⟨y, hy, he⟩
  exact hk ⟨y, hy, by rw [atLevel_le hi y, atLevel_le hi x, he]⟩

private theorem disallow_approx {i : ℕ} {V : Set core} {x : core}
    (hc : IsCompact V) (hx : atLevel i x ∉ atLevel i '' V) :
    ∃ ε > 0, ∀ I J : Set ℝ, ∀ δ : ℝ, δ < ε →
      atLevel i x ∈ saw i '' I → atLevel i '' V = saw i '' J →
      ¬ (∀ a ∈ I, ∃ b ∈ J, |a - b| ≤ δ) := by
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp
    (hc.image (atLevel i).continuous).isClosed.isOpen_compl _ hx
  refine ⟨ε, hε, ?_⟩
  rintro I J δ hd ⟨a, ha, he⟩ hJ h
  obtain ⟨b, hb', hab⟩ := h a ha
  have hm : saw i b ∈ atLevel i '' V := hJ.symm ▸ mem_image_of_mem _ hb'
  apply hb _ hm
  rw [Metric.mem_ball, ← he, Real.dist_eq, abs_sub_comm]
  exact (saw_lipschitz i a b).trans_lt (hab.trans_lt hd)

/-- A pair admitting lifts through every iterate must have nested base images. -/
theorem nested_base_images {U V : Set core} (hu : IsCompact U) (hv : IsCompact V)
    (hl : CanLift (perturb v) U V) :
    base '' U ⊆ base '' V ∨ base '' V ⊆ base '' U := by
  by_contra! hn
  obtain ⟨_, ⟨x, hx, rfl⟩, hx'⟩ := not_subset.mp hn.1
  obtain ⟨_, ⟨y, hy, rfl⟩, hy'⟩ := not_subset.mp hn.2
  obtain ⟨k, hk⟩ := separate_levels hv hx'
  obtain ⟨l, hl'⟩ := separate_levels hu hy'
  let i := max k l
  have Hx := hk i (le_max_left _ _)
  have Hy := hl' i (le_max_right _ _)
  obtain ⟨ε, hε, h1⟩ := disallow_approx hv Hx
  obtain ⟨η, hη, h2⟩ := disallow_approx hu Hy
  let δ := min ε η / 2
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨n, hb⟩ := v.bends (4 * width i) δ (by linarith [width_pos i]) hδ
  obtain ⟨C, D, c, hc, d, hd, ⟨z, hz, hz'⟩, rfl, rfl⟩ := hl n
  let I := v.u^[n] '' (atLevel i '' C)
  let J := v.u^[n] '' (atLevel i '' D)
  have hIC : Metric.diam I ≤ 2 * width i := diam_unfolded v hc (atLevel_mem i y) Hy
  have hJD : Metric.diam J ≤ 2 * width i := diam_unfolded v hd (atLevel_mem i x) Hx
  have hm : Metric.diam (v.u^[n] '' (atLevel i '' C ∪ atLevel i '' D)) ≤ 4 * width i := by
    rw [image_union]
    have hs := Metric.diam_union
      (show v.u^[n] (atLevel i z) ∈ I from mem_image_of_mem _ (mem_image_of_mem _ hz))
      (show v.u^[n] (atLevel i z) ∈ J from mem_image_of_mem _ (mem_image_of_mem _ hz'))
    rw [dist_self] at hs
    exact hs.trans (by linarith)
  have hf := (atLevel i).continuous
  have hI : atLevel i x ∈ saw i '' I := by
    rw [show saw i '' I = _ from (atLevel_image v n i C).symm]
    exact mem_image_of_mem _ hx
  have hJ : atLevel i y ∈ saw i '' J := by
    rw [show saw i '' J = _ from (atLevel_image v n i D).symm]
    exact mem_image_of_mem _ hy
  rcases hb _ _ (c.image hf) (hc.image _ hf.continuousOn) (d.image hf)
    (hd.image _ hf.continuousOn)
    ⟨_, mem_image_of_mem _ hz, mem_image_of_mem _ hz'⟩ hm with h | h
  · exact h1 I J δ (by unfold δ; linarith [min_le_left ε η]) hI (atLevel_image v n i D) h
  · exact h2 J I δ (by unfold δ; linarith [min_le_right ε η]) hJ (atLevel_image v n i C) h

/-- The height span of all sufficiently late lifts of any proper subcontinuum is small. -/
theorem late_small {U : Set core} (hu : IsCompact U) (hne : U ≠ univ) :
    ∃ m : ℕ, ∀ n ≥ m, ∀ C : Set core, IsCompact C → IsConnected C →
      (perturb v)^[n] '' C = U → ∀ x ∈ C, ∀ y ∈ C, |height x.val - height y.val| < 1 / 8 := by
  have h : ¬ ∀ i, Icc 0 (width i) ⊆ atLevel i '' U := fun h =>
    hne (eq_univ_of_full hu h)
  push Not at h
  obtain ⟨i, hi⟩ := h
  obtain ⟨s, hs, hmiss⟩ := not_subset.mp hi
  obtain ⟨m, hm⟩ := pow_unbounded_of_one_lt (16 * width i) (by norm_num : (1 : ℝ) < 3 / 2)
  refine ⟨m, fun n hn C hc cc he x hx y hy => ?_⟩
  rw [← he] at hmiss
  have hi := (expand_iterate v (hc.image (atLevel i).continuous)
    (cc.image _ (atLevel i).continuous.continuousOn) n).trans (diam_unfolded v cc hs hmiss)
  have hd : Metric.diam (atLevel i '' C) < 1 / 8 := by
    have hp := hm.trans_le (pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 3 / 2) hn)
    by_contra! hd
    nlinarith [width_pos i]
  rw [height_core, height_core, atLevel_le (Nat.zero_le i) x, atLevel_le (Nat.zero_le i) y]
  apply (saw_lipschitz _ _ _).trans_lt
  rw [← Real.dist_eq]
  exact (Metric.dist_le_diam_of_mem (hc.image (atLevel i).continuous).isBounded
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)).trans_lt hd

/-- Below height one the label varies continuously, so it is constant on
each connected set avoiding that height. -/
theorem same_tag {C : Set core} (hc : IsConnected C)
    (h : ∀ x ∈ C, height x.val < 1) {x y : core} (hx : x ∈ C) (hy : y ∈ C) :
    ∃ z, Tagged x.val z ∧ Tagged y.val z := by
  let tag : C → Hm := fun t => (exists_tag t.val.val).choose
  have tag_spec (t : C) : Tagged t.val.val (tag t) := (exists_tag _).choose_spec
  have cont : Continuous tag := by
    apply continuous_of_isClosed_graph
    let p : C × Hm → Xm × Hm := fun a => (a.1.val.val, a.2)
    have eq : graph tag = p ⁻¹' {a | Tagged a.1 a.2} := by
      ext ⟨t, z⟩
      change tag t = z ↔ Tagged t.val.val z
      exact ⟨fun he => he ▸ tag_spec t, fun hz => (tag_spec t).unique hz (h _ t.property)⟩
    rw [eq]
    exact closed_tagged.preimage
      ((continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_fst)).prodMk
        continuous_snd)
  have : ConnectedSpace C := isConnected_iff_connectedSpace.mp hc
  have he : tag ⟨x, hx⟩ = tag ⟨y, hy⟩ := by
    apply eq_of_forall_cell_eq
    intro k
    have H := (isConnected_range ((continuous_cell k).comp cont)).isPreconnected.subsingleton
    exact H (mem_range_self (⟨x, hx⟩ : C)) (mem_range_self (⟨y, hy⟩ : C))
  exact ⟨_, tag_spec ⟨x, hx⟩, he.symm ▸ tag_spec ⟨y, hy⟩⟩

/-- On a connected set of small height span, equality in the base determines
the next image, even when two labels above the same base point are possible. -/
theorem perturb_eq_of_small {C : Set core} (hc : IsConnected C)
    (hs : ∀ x ∈ C, ∀ y ∈ C, |height x.val - height y.val| < 1 / 4)
    {x y : core} (hx : x ∈ C) (hy : y ∈ C) (he : base x = base y) :
    perturb v x = perturb v y := by
  by_contra hn
  have ha := image_ambiguous v he (related_perturb v x) (related_perturb v y) hn
  have hu (w : core) (hw : w ∈ C) : height w.val < 1 := by
    linarith [abs_lt.mp ha, abs_le.mp (v.near (height x.val)), abs_lt.mp (hs w hw x hx)]
  obtain ⟨z, hz, hz'⟩ := same_tag hc hu hx hy
  exact hn (congrArg (perturb v) (Subtype.ext
    (central_ext (core_central x) (core_central y) he hz hz')))

theorem nested_perturb : NestedImages (perturb v) := by
  intro U V hu hv hl
  by_contra! hn
  obtain ⟨m, hm⟩ := late_small v hu (fun e => hn.2 (e.symm ▸ subset_univ _))
  obtain ⟨n, hn'⟩ := late_small v hv (fun e => hn.1 (e.symm ▸ subset_univ _))
  let k := max m n
  obtain ⟨C, D, c, hc, d, hd, ⟨z, hz, hz'⟩, can, hC, hD⟩ := hl (k + 1)
  have hcs := hm (k + 1) (by unfold k; omega) C c hc hC
  have hds := hn' (k + 1) (by unfold k; omega) D d hd hD
  have hb (x : core) (hx : x ∈ C ∪ D) : |height x.val - height z.val| < 1 / 8 := by
    rcases hx with hx | hx
    · exact hcs x hx z hz
    · exact hds x hx z hz'
  have hsmall (x : core) (hx : x ∈ C ∪ D) (y : core) (hy : y ∈ C ∪ D) :
      |height x.val - height y.val| < 1 / 4 := by
    rw [abs_lt]
    constructor <;> linarith [abs_lt.mp (hb x hx), abs_lt.mp (hb y hy)]
  have aux (x y : core) (hx : x ∈ C ∪ D) (hy : y ∈ C ∪ D) (he : base x = base y) :
      (perturb v)^[k + 1] x = (perturb v)^[k + 1] y := by
    rw [iterate_succ_apply, iterate_succ_apply,
      perturb_eq_of_small v (hc.union ⟨z, hz, hz'⟩ hd) hsmall hx hy he]
  rw [← hC, ← hD] at hn
  rcases nested_base_images v c d can with H | H
  · apply hn.1
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, he⟩ := H (mem_image_of_mem _ hx)
    exact ⟨y, hy, aux y x (.inr hy) (.inl hx) he⟩
  · apply hn.2
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨y, hy, he⟩ := H (mem_image_of_mem _ hx)
    exact ⟨y, hy, aux y x (.inl hy) (.inr hx) he⟩

theorem hereditary_perturb :
    IsHereditarilyIndecomposable (natExt (perturb v)) :=
  hereditary_natExt _ (treeLike_natExt _ core_treeLike (perturb_surjective v)).1.1
    (nested_perturb v)

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end

end _Consolidated_003

-- Source: TbeOp0696/Cover.lean
section _Consolidated_004

/-!
# Fixed points on the hyperspaces of a finite arc hull

Use a finite cover by small metric balls. Small paths suffice to fill every
one-dimensional face with prescribed control. The union construction fills all
higher-dimensional faces without further increasing the error.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0508 TbeOp0718

variable {X ι : Type} [MetricSpace X] {P : Prop}

private theorem edge {s : Finset ι} (hs : s.card = 2) :
    ∃ (i : ι) (a b : ι → I), a ∈ rim s ∧ b ∈ rim s ∧ a i = 0 ∧ b i = 1 ∧
      ∀ x ∈ rim s, x = a ∨ x = b := by
  classical
  obtain ⟨i, j, hij, rfl⟩ := Finset.card_eq_two.mp hs
  let v (k l : ι) : I := if k = l then 1 else 0
  have hi : i ∈ ({i, j} : Finset ι) := by simp only [Finset.mem_insert, Finset.mem_singleton,
      true_or]
  have hj : j ∈ ({i, j} : Finset ι) := by simp only [Finset.mem_insert, Finset.mem_singleton,
      or_true]
  have ho (k) (hk : k ∈ ({i, j} : Finset ι)) (l) (hl : l ∉ ({i, j} : Finset ι)) :
      v k l = 0 := ite_eq_right (fun h : k = l ↦ hl (h ▸ hk))
  refine ⟨i, v j, v i, ⟨⟨ho _ hj, j, hj, ite_eq_left rfl⟩, i, hi, ite_eq_right hij.symm⟩,
    ⟨⟨ho _ hi, i, hi, ite_eq_left rfl⟩, j, hj, ite_eq_right hij⟩, ite_eq_right hij.symm,
    ite_eq_left rfl, ?_⟩
  rintro x ⟨⟨hx, k, hk, hk1⟩, l, hl, hl0⟩
  have hkl : k ≠ l := fun h ↦ zero_ne_one (hl0.symm.trans (h ▸ hk1))
  have he : x = v k := by
    funext m
    by_cases h : k = m
    · exact (h ▸ hk1).trans (ite_eq_left h).symm
    rw [show v k m = 0 from ite_eq_right h]
    by_cases hm : m ∈ ({i, j} : Finset ι)
    · have hml : m = l := by
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk hl hm
        grind
      exact hml.symm ▸ hl0
    exact hx m hm
  rcases (Finset.mem_insert.mp hk).imp_right Finset.mem_singleton.mp with h | h
  · exact Or.inr (h ▸ he)
  · exact Or.inl (h ▸ he)

private theorem controlled (U : ι → Set (Family X P)) {δ η ε : ℝ}
    (hη : η ≤ ε / 2) (hδ : 2 * η < δ)
    (hpath : ∀ A B : Family X P, ∃ p : Path A B, dist A B < δ → ∀ t, dist (p t) A ≤ ε / 2) :
    Fill U (fun k ↦ if k ≤ 1 then η else ε) := by
  intro s hs f hf hd
  simp only [ite_eq_right (show ¬s.card ≤ 1 by omega)]
  by_cases h2 : s.card = 2
  · obtain ⟨i, a, b, ha, hb, ha0, hb1, hall⟩ := edge h2
    obtain ⟨p, hp⟩ := hpath (f a) (f b)
    refine ⟨fun x ↦ p (x i), (p.continuous.comp (continuous_apply i)).continuousOn, ?_, ?_⟩
    · intro x hx
      rcases hall x hx with rfl | rfl
      · exact (congrArg p ha0).trans p.source
      · exact (congrArg p hb1).trans p.target
    · intro x _ z hz
      simp only [h2, Nat.reduceSub, le_refl, ite_true] at hd
      have hza := hd a ha z hz
      have hzb := hd b hb z hz
      have hab : dist (f a) (f b) < δ :=
        (dist_triangle_right _ _ z).trans_lt (by linarith)
      exact (dist_triangle _ (f a) _).trans
        ((add_le_add (hp hab _) (hza.trans hη)).trans_eq (add_halves ε))
  · obtain ⟨g, hg, he, hbound⟩ := fill (s := s) (by omega) hf
    simp only [ite_eq_right (show ¬s.card - 1 ≤ 1 by omega)] at hd
    exact ⟨g, hg, he, fun x hx z hz ↦ hbound x hx z _ fun y hy ↦ hd y hy z hz⟩

/-- The hyperspaces of every approximating tree have the fixed-point property. -/
theorem tree (hX : IsDendroid X) (T : TreeMap X) : HasFixedPointProperty (Family T.carrier P) := by
  have : CompactSpace T.carrier := T.tree.1.1
  have : Nonempty T.carrier := ⟨⟨_, T.mem T.root⟩⟩
  have : CompactSpace (Family T.carrier P) := Family.compact
  have : Nonempty (Family T.carrier P) := Family.inhabited
  apply fixedPoint_of_faces
  intro ε hε
  obtain ⟨δ, hδ, hp⟩ := small_paths (P := P) hX T (half_pos hε)
  let η := min (ε / 2) (δ / 3)
  have hpη : 0 < η := lt_min (half_pos hε) (by positivity)
  have hη : η ≤ ε / 2 := min_le_left _ _
  have hd : 2 * η < δ := by linarith [show η ≤ δ / 3 from min_le_right _ _]
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun y : Family T.carrier P ↦ ball y η) (fun _ ↦ isOpen_ball)
    (fun y _ ↦ mem_iUnion.mpr ⟨y, mem_ball_self hpη⟩)
  refine ⟨↥s, inferInstance, fun i ↦ ball i.val η, fun k ↦ if k ≤ 1 then η else ε,
    fun _ ↦ isOpen_ball, ?_, ?_, ?_, controlled _ hη hd hp⟩
  · intro y
    obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    exact ⟨⟨i, hi⟩, hy⟩
  · intro k
    dsimp only
    split
    · exact hη.trans (half_lt_self hε).le
    · exact le_rfl
  · intro i
    refine ⟨i.val, fun z hz ↦ ?_⟩
    rw [dist_comm]
    exact (mem_ball.mp hz).le

end TopologyByExample.OpenProblems.Solutions.TbeOp0696

end

end _Consolidated_004

-- Source: TbeOp0903.lean
section _Consolidated_005

/-!
# Fixed points on cones over dendroids

R. Mańka, *Results and Problems in Fixed Point Theory for Tree-Like Continua*,
Topology Proceedings 39 (2012), pp. 119–120, deduces the cone result (Corollary 3.5)
from a theorem of A. Tominaga (Theorem 3.4 there). Mańka cites Tominaga,
*A note on a fixed point theorem of Okhezin*, Proc. Amer. Math. Soc. 114 (1992),
1139–1143. He also observes after Theorem 3.6 that small tree retractions suffice.

Here we use the approximative absolute retract property obtained from small tree
retractions in `TbeOp0718.aar`. For a fixed-point-free map of a cone, all pairs of
points related by the map at the same height stay uniformly away from the vertex
and have uniformly separated base coordinates. Approximating the base through the
Hilbert cube and applying the cube fixed-point theorem contradicts this separation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped OnePoint unitInterval
open TopologyByExample.OpenProblems.PearlTopologyProceedings2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0903

variable {X : Type}

/-- Include the half-open cylinder in the closed cylinder. -/
private def incl : X × ↥(Ico (0 : ℝ) 1) → X × I :=
  Prod.map id (inclusion Ico_subset_Icc_self)

/-- Collapse the upper face to the point at infinity. -/
private noncomputable def collapse (z : X × I) : ConeSpace X :=
  if h : (z.2 : ℝ) < 1 then ↑(z.1, (⟨z.2, z.2.property.1, h⟩ : Ico (0 : ℝ) 1))
  else ∞

/-- Finite points of the cone have their original cylinder coordinates. -/
private theorem collapse_incl (z : X × ↥(Ico (0 : ℝ) 1)) : collapse (incl z) = ↑z :=
  dite_eq_left z.2.property.2

/-- The upper face is sent to the vertex. -/
private theorem collapse_top (x : X) : collapse (x, 1) = ∞ :=
  dite_eq_right (lt_irrefl (1 : ℝ))

/-- Away from the vertex the preimage is the inclusion of the finite part. -/
private theorem preimage_collapse {s : Set (ConeSpace X)} (hs : ∞ ∉ s) :
    collapse ⁻¹' s = incl '' ((↑) ⁻¹' s : Set (X × ↥(Ico (0 : ℝ) 1))) := by
  ext ⟨x, t⟩
  constructor
  · intro h
    change collapse (x, t) ∈ s at h
    by_cases ht : (t : ℝ) < 1
    · rw [collapse, dite_eq_left ht] at h
      exact ⟨(x, ⟨t, t.property.1, ht⟩), h, rfl⟩
    · rw [collapse, dite_eq_right ht] at h
      exact (hs h).elim
  · rintro ⟨z, hz, he⟩
    rw [mem_preimage, ← he, collapse_incl]
    exact hz

section Cylinder

variable [TopologicalSpace X] [T2Space X]

/-- Open sets at the vertex pull back to complements of compact sets. -/
private theorem continuous_collapse : Continuous (collapse (X := X)) := by
  have hi : IsOpenEmbedding (incl (X := X)) := by
    refine IsOpenEmbedding.id.prodMap (.inclusion _ ?_)
    rw [show (Subtype.val ⁻¹' Ico (0 : ℝ) 1 : Set I) = {t : I | (t : ℝ) < 1} from
      Set.ext fun t ↦ and_iff_right t.property.1]
    exact isOpen_lt continuous_subtypeVal continuous_const
  refine continuous_def.mpr fun s hs ↦ ?_
  by_cases h : ∞ ∈ s
  · rw [← isClosed_compl_iff, ← preimage_compl, preimage_collapse (notMem_compl_iff.mpr h)]
    exact (((OnePoint.isOpen_def.mp hs).1 h).image hi.continuous).isClosed
  · rw [preimage_collapse h]
    exact hi.isOpenMap _ ((OnePoint.isOpen_def.mp hs).2)

variable [CompactSpace X] [Nonempty X]

/-- Identify the one-point compactification with the quotient by the upper face. -/
private theorem quotient_collapse : IsQuotientMap (collapse (X := X)) := by
  have : LocallyCompactSpace (Ico (0 : ℝ) 1) := HalfOpenInterval.locallyCompactSpace
  refine continuous_collapse.isClosedMap.isQuotientMap continuous_collapse ?_
  intro z
  induction z using OnePoint.rec with
  | infty => exact ⟨(Classical.arbitrary X, 1), collapse_top _⟩
  | coe z => exact ⟨incl z, collapse_incl z⟩

/-- A continuous map constant on the upper face descends to the cone. -/
private theorem descend {Y : Type} [TopologicalSpace Y] {g : X × I → Y} {y : Y}
    (hg : Continuous g) (htop : ∀ x, g (x, 1) = y) :
    ∃ a : ConeSpace X → Y, Continuous a ∧ ∀ z, a (collapse z) = g z := by
  let a : ConeSpace X → Y := fun z ↦ z.elim y (g ∘ incl)
  have ha (z : X × I) : a (collapse z) = g z := by
    obtain ⟨x, t⟩ := z
    rcases t.property.2.eq_or_lt with ht | ht
    · have h : t = 1 := Subtype.ext ht
      rw [h, collapse_top, htop]
      rfl
    · rw [collapse, dite_eq_left ht]
      rfl
  refine ⟨a, quotient_collapse.continuous_iff.mpr ?_, ha⟩
  rwa [show a ∘ collapse = g from funext ha]

end Cylinder

/-- The separation of same-height pairs related by a fixed-point-free map. -/
private theorem separation [MetricSpace X] [CompactSpace X] {f : ConeSpace X → ConeSpace X}
    (hf : Continuous f) (hn : ∀ z, f z ≠ z) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ x y : X, ∀ t : I, f (collapse (x, t)) = collapse (y, t) →
      ε ≤ 1 - (t : ℝ) ∧ ε ≤ dist y x := by
  have : LocallyCompactSpace (Ico (0 : ℝ) 1) := HalfOpenInterval.locallyCompactSpace
  let S : Set (X × X × I) :=
    {z | f (collapse (z.1, z.2.2)) = collapse (z.2.1, z.2.2)}
  have hS : IsClosed S := isClosed_eq
    (hf.comp (continuous_collapse.comp (continuous_fst.prodMk continuous_snd.snd)))
    (continuous_collapse.comp (continuous_snd.fst.prodMk continuous_snd.snd))
  let d : X × X × I → ℝ := fun z ↦ min (1 - (z.2.2 : ℝ)) (dist z.2.1 z.1)
  have hd : Continuous d := by unfold d; fun_prop
  have hpos : ∀ z ∈ S, 0 < d z := by
    rintro ⟨x, y, t⟩ h
    change f (collapse (x, t)) = collapse (y, t) at h
    refine lt_min (sub_pos.mpr (lt_of_le_of_ne t.property.2 ?_)) (dist_pos.mpr ?_)
    · intro he
      have ht : t = 1 := Subtype.ext he
      rw [ht, collapse_top, collapse_top] at h
      exact hn _ h
    · change y ≠ x
      rintro rfl
      exact hn _ h
  obtain ⟨ε, hε, he⟩ := hS.isCompact.exists_forall_le' hd.continuousOn hpos
  exact ⟨ε, hε, fun x y t h ↦ le_min_iff.mp (he (x, y, t) h)⟩

/-- Use the extra coordinate for height. Taper the remaining coordinates to zero
at the vertex, preserving the base map below the top strip of width ε. -/
private theorem encode [TopologicalSpace X] [T2Space X] [CompactSpace X] [Nonempty X]
    {i : X → ℕ → I} (hi : Continuous i) {ε : ℝ} (hε : 0 < ε) :
    ∃ a : ConeSpace X → Option ℕ → I, Continuous a ∧
      (∀ x t, a (collapse (x, t)) none = t) ∧
      ∀ x (t : I), ε ≤ 1 - (t : ℝ) → (fun n ↦ a (collapse (x, t)) (some n)) = i x := by
  let scale : I → I := fun t ↦
    ⟨min 1 ((1 - (t : ℝ)) / ε),
      le_min zero_le_one (div_nonneg (sub_nonneg.mpr t.property.2) hε.le), min_le_left _ _⟩
  have hc : Continuous scale := by unfold scale; fun_prop
  have h1 : scale 1 = 0 := by ext; simp only [Icc.coe_one, sub_self, zero_div, zero_le_one,
      inf_of_le_right, Icc.coe_zero, scale]
  let g : X × I → Option ℕ → I := fun z j ↦ j.elim z.2 (fun n ↦ scale z.2 * i z.1 n)
  have hg : Continuous g := by
    refine continuous_pi fun j ↦ ?_
    cases j with
    | none => exact continuous_snd
    | some n =>
      exact (hc.comp continuous_snd).mul ((continuous_apply n).comp (hi.comp continuous_fst))
  have htop (x : X) : g (x, 1) = fun j ↦ j.elim 1 (fun _ ↦ 0) := by
    funext j
    cases j <;> simp [g, h1]
  obtain ⟨a, ha, he⟩ := descend hg htop
  refine ⟨a, ha, fun x t ↦ congrFun (he (x, t)) none, ?_⟩
  intro x t ht
  have hs : scale t = 1 := Subtype.ext (min_eq_left ((one_le_div hε).mpr ht))
  funext n
  rw [he]
  exact (congrArg (· * i x n) hs).trans (one_mul _)

/-- The cone over a compact metric approximative absolute retract has the fixed-point property. -/
theorem coneFPP_of_aar [MetricSpace X] (hX : IsApproxAbsoluteRetract X) :
    HasFixedPointProperty (ConeSpace X) := by
  have : CompactSpace X := hX.1
  have : Nonempty X := hX.2.1
  intro f hf
  by_contra! hn
  obtain ⟨ε, hε, hsep⟩ := separation hf hn
  obtain ⟨i, hi⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := X)
  let : MetricSpace (ℕ → I) := metrizableSpaceMetric _
  obtain ⟨p, hp, happ⟩ := hX.2.2 _ i hi ε hε
  obtain ⟨a, ha, hheight, hbase⟩ := encode hi.continuous hε
  let base : (Option ℕ → I) → X := fun u ↦ p (fun n ↦ u (some n))
  have hb : Continuous base := hp.comp (continuous_pi fun n ↦ continuous_apply (some n))
  let b : (Option ℕ → I) → ConeSpace X := fun u ↦ collapse (base u, u none)
  have hbc : Continuous b := continuous_collapse.comp (hb.prodMk (continuous_apply none))
  obtain ⟨u, hu⟩ := (CompleteInvariance.fixedPointProperty_pi_unitInterval (Option ℕ)).out
    (a ∘ f ∘ b) (ha.comp (hf.comp hbc))
  obtain ⟨⟨y, t⟩, hy⟩ := quotient_collapse.surjective (f (b u))
  have he : a (collapse (y, t)) = u := (congrArg a hy).trans hu
  have ht : t = u none := (hheight y t).symm.trans (congrFun he none)
  subst t
  obtain ⟨hl, hd⟩ := hsep (base u) y (u none) hy.symm
  have h : (fun n ↦ u (some n)) = i y := by
    simpa only [he] using hbase y (u none) hl
  have heq : base u = p (i y) := congrArg p h
  rw [heq] at hd
  exact (happ y).not_ge hd

/-- TBE-OP-0903. Every continuous self-map of the cone over a dendroid has a fixed point. -/
theorem coneOverDendroidFPP : ContinuaAndDimension.ConeOverDendroidFPP := by
  intro X _ hX
  have : MetrizableSpace X := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  exact coneFPP_of_aar (TbeOp0718.aar X hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp0903

end

end _Consolidated_005

-- Source: WeakDimension/Metric.lean
section _Consolidated_006

/-!
# Weak infinite-dimensionality and binary covers

In a normal paracompact space, weak infinite-dimensionality is equivalent to the existence of
disjoint selections for sequences of binary open covers. The closed-map selection theorem then
gives a weak infinite-dimensionality theorem for metrizable domains above a C-space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Weak infinite-dimensionality supplies a disjoint selection for any sequence of binary
open covers. -/
theorem binary_screens_of_weak (h : IsWeaklyInfiniteDimensional X)
    {U : ℕ → Bool → Set X} (hu : Rows U) : Screens U := by
  obtain ⟨A, B, hsep, hc⟩ := h (fun n ↦ (U n true)ᶜ) (fun n ↦ (U n false)ᶜ) (fun n ↦ by
    refine ⟨((hu n).1 true).isClosed_compl, ((hu n).1 false).isClosed_compl,
      Set.disjoint_left.mpr fun x ha hb ↦ ?_⟩
    obtain ⟨b, hxb⟩ := (hu n).2 x
    cases b
    · exact hb hxb
    · exact ha hxb)
  let V (n : ℕ) (b : Bool) := if b then B n else A n
  refine ⟨V, fun n b ↦ ?_, fun n i j hij ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨ha, hb, hd, hta, hfb⟩ := hsep n
    cases b
    · exact ⟨ha, disjoint_compl_right_iff_subset.mp (hd.mono_right hfb)⟩
    · exact ⟨hb, disjoint_compl_right_iff_subset.mp (hd.symm.mono_right hta)⟩
  · cases i <;> cases j
    · exact (hij rfl).elim
    · exact (hsep n).2.2.1
    · exact (hsep n).2.2.1.symm
    · exact (hij rfl).elim
  · by_contra! hx
    apply Set.eq_empty_iff_forall_notMem.mp hc x
    exact mem_iInter.mpr fun n h' ↦ h'.elim (hx n false) (hx n true)

/-- Shrinking a selected cover produces partitions for the corresponding closed pairs. -/
theorem weak_of_binary_screens [NormalSpace X] [ParacompactSpace X]
    (h : ∀ U : ℕ → Bool → Set X, Rows U → Screens U) : IsWeaklyInfiniteDimensional X := by
  intro A B hab
  let U (n : ℕ) (b : Bool) := if b then (A n)ᶜ else (B n)ᶜ
  have hu : Rows U := by
    intro n
    obtain ⟨ha, hb, hd⟩ := hab n
    constructor
    · rintro (_ | _)
      · exact hb.isOpen_compl
      · exact ha.isOpen_compl
    · intro x
      by_cases hx : x ∈ A n
      · exact ⟨false, Set.disjoint_left.mp hd hx⟩
      · exact ⟨true, hx⟩
  obtain ⟨V, hv, hd, hc⟩ := h U hu
  let W (p : ℕ × Bool) := V p.1 p.2
  have hfull : ⋃ p, W p = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨n, b, hb⟩ := hc x
    exact mem_iUnion.mpr ⟨(n, b), hb⟩
  obtain ⟨R, hro, hrU, hrf, hrv⟩ := precise_refinement W (fun p ↦ (hv p.1 p.2).1) hfull
  obtain ⟨C, hcU, hcl, hcr⟩ := exists_iUnion_eq_closed_subset hro hrf.point_finite hrU
  have hcv (n : ℕ) (b : Bool) : C (n, b) ⊆ V n b := (hcr _).trans (hrv _)
  have sep (n : ℕ) : ∃ S T : Set X, IsOpen S ∧ IsOpen T ∧ Disjoint S T ∧
      A n ∪ C (n, false) ⊆ S ∧ B n ∪ C (n, true) ⊆ T := by
    obtain ⟨ha, hb, hd'⟩ := hab n
    have hdis : Disjoint (A n ∪ C (n, false)) (B n ∪ C (n, true)) := by
      rw [Set.disjoint_union_left, Set.disjoint_union_right, Set.disjoint_union_right]
      refine ⟨⟨hd', ?_⟩, ?_, ?_⟩
      · exact Set.disjoint_left.mpr fun _ hx hy ↦ (hv n true).2 (hcv n true hy) hx
      · exact Set.disjoint_left.mpr fun _ hx hy ↦ (hv n false).2 (hcv n false hx) hy
      · exact (hd n (show false ≠ true by decide)).mono (hcv n false) (hcv n true)
    obtain ⟨S, T, hs, ht, hsa, htb, hst⟩ :=
      normal_separation (ha.union (hcl _)) (hb.union (hcl _)) hdis
    exact ⟨S, T, hs, ht, hst, hsa, htb⟩
  choose S T hs ht hst hsa htb using sep
  refine ⟨S, T, fun n ↦ ⟨hs n, ht n, hst n, subset_union_left.trans (hsa n),
    subset_union_left.trans (htb n)⟩, Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  obtain ⟨⟨n, b⟩, hb⟩ := mem_iUnion.mp (hcU.symm ▸ mem_univ x : x ∈ ⋃ p, C p)
  apply mem_iInter.mp hx n
  cases b
  · exact Or.inl (hsa n (Or.inr hb))
  · exact Or.inr (htb n (Or.inr hb))

/-- Weak infinite-dimensionality is equivalent to screening all binary open covers. -/
theorem weak_iff_binary_screens [MetrizableSpace X] :
    IsWeaklyInfiniteDimensional X ↔ ∀ U : ℕ → Bool → Set X, Rows U → Screens U := by
  have : ParacompactSpace X := TopologyByExample.paracompactSpace_of_pseudoMetrizableSpace
  exact ⟨fun h _ ↦ binary_screens_of_weak h, weak_of_binary_screens⟩

/-- A closed continuous map from a metrizable space to a C-space has a weakly
infinite-dimensional domain if all of its fibers are weakly infinite-dimensional. -/
theorem weak_of_closed_map [MetrizableSpace X] {f : X → Y} (hf : Continuous f)
    (hcl : IsClosedMap f) (hy : IsCSpace Y)
    (hs : ∀ y : Y, IsWeaklyInfiniteDimensional ↥(f ⁻¹' {y})) :
    IsWeaklyInfiniteDimensional X := by
  apply weak_iff_binary_screens.mpr
  intro U hu
  refine screens_of_closed_map hf hcl hy hu fun r y ↦ binary_screens_of_weak (hs y) fun n ↦ ?_
  exact ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩

/-- TBE-OP-0091 implies TBE-OP-0253 by giving the base space property C. -/
theorem tbe_op_0091_implies_0253 (h : WeaklyInfiniteDimCompactMetricIsCSpace) :
    RecentProgress2.PolTorunczykWeaklyInfiniteDimFibersAndImageImpliesDomainWid := by
  intro X Y _ _ f hcX hmX hcY hmY hf hy hs
  exact weak_of_closed_map hf hf.isClosedMap (h Y hcY hmY hy) hs

/-- TBE-OP-0515 implies its compact metrizable specialization, TBE-OP-0091. -/
theorem tbe_op_0515_implies_0091 (h : WeaklyInfiniteDimMetrizableIsCSpace) :
    WeaklyInfiniteDimCompactMetricIsCSpace :=
  fun X _ _ hm hw ↦ h X hm hw

private theorem propertyC_of_single_point (x : X) (h : ∀ y : X, y = x) : IsCSpace X := by
  intro U hU
  obtain ⟨O, hOU, hxO⟩ := mem_sUnion.mp ((hU 0).2.symm ▸ mem_univ x : x ∈ ⋃₀ U 0)
  let V (n : ℕ) : Set (Set X) := if n = 0 then {O} else ∅
  refine ⟨V, fun n ↦ ?_, eq_univ_of_forall fun y ↦ ?_⟩
  · by_cases hn : n = 0
    · subst n
      change (∀ v ∈ V 0, IsOpen v ∧ ∃ u ∈ U 0, v ⊆ u) ∧ (V 0).PairwiseDisjoint id
      rw [show V 0 = {O} by simp [V]]
      refine ⟨?_, subsingleton_singleton.pairwise _⟩
      intro v hv
      have he : v = O := mem_singleton_iff.mp hv
      subst v
      exact ⟨(hU 0).1 O hOU, O, hOU, Subset.rfl⟩
    · simp only [hn, ↓reduceIte, mem_empty_iff_false, IsEmpty.forall_iff, implies_true,
        pairwiseDisjoint_empty, and_self, V]
  · have hyO : y ∈ O := h y ▸ hxO
    exact mem_iUnion.mpr ⟨0, mem_sUnion.mpr ⟨O, by simp [V], hyO⟩⟩

/-- TBE-OP-0515 is equivalent to the closed-map statement with weakly
infinite-dimensional metrizable base and C-space fibers. -/
theorem tbe_op_0515_iff_closed_map :
    WeaklyInfiniteDimMetrizableIsCSpace ↔
      ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
        MetrizableSpace X → MetrizableSpace Y → Continuous f → IsClosedMap f →
        IsWeaklyInfiniteDimensional Y → (∀ y : Y, IsCSpace ↥(f ⁻¹' {y})) → IsCSpace X := by
  constructor
  · intro h X Y _ _ f hmX hmY hf hc hy hs
    exact propertyC_of_closed_map hf hc (h Y hmY hy) hs
  · intro h X _ hm hw
    refine h X X id hm hm continuous_id (fun S hS ↦ by simpa using hS) hw fun y ↦ ?_
    exact propertyC_of_single_point ⟨y, rfl⟩
      (fun x ↦ Subtype.ext (mem_singleton_iff.mp x.property))

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_006
