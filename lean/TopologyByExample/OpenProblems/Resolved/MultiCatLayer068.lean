/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.ContinuousMap.Bounded.Basic
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Analysis.Complex.Circle
import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Topology.Connected.Separation
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Metrizable.ContinuousMap
import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Topology.Separation.Connected
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer011
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer065
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer066
public import TopologyByExample.OpenProblems.Resolved.TopologicalGroups

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer068`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0311.lean
section _Consolidated_001

/-!
# Dense Fréchet–Urysohn subspaces of compact groups

For each continuous real function, the kernel of its two-sided translates gives
a compact metric quotient. These are the normal subgroups of
`TbeOp3236.NormalGauges`. The joint kernel is trivial. The coordinate theorem
therefore embeds a finite-support product densely into the group.

This answers Arhangel'skii's Problem 10.21(b) in Recent Progress II,
Arhangel'skii and Tkachenko's Problems 4.1.1 and 4.1.2, and the compact group
question in §2.2 of Arhangel'skii's Topology Proceedings survey.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Topology TopologicalSpace Filter Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

open TbeOp3236

private theorem metrizable_quotient {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] (f : C(G, ℝ)) :
    MetrizableSpace (G ⧸ gaugeKernel f) := by
  let a : C(G, C(G × G, ℝ)) :=
    ContinuousMap.curry ⟨fun z => f (z.2.1 * z.1 * z.2.2), by fun_prop⟩
  have he (x y : G) : a x = a y ↔ x⁻¹ * y ∈ gaugeKernel f := by
    constructor
    · intro h u v
      have ht : f (u * x⁻¹ * x * v) = f (u * x⁻¹ * y * v) :=
        ContinuousMap.congr_fun h (u * x⁻¹, v)
      simpa only [← mul_assoc, inv_mul_cancel_right] using ht.symm
    · intro h
      ext ⟨u, v⟩
      change f (u * x * v) = f (u * y * v)
      simpa only [← mul_assoc, mul_inv_cancel_right] using (h (u * x) v).symm
  let b : G ⧸ gaugeKernel f → C(G × G, ℝ) :=
    Quotient.lift (s := QuotientGroup.leftRel (gaugeKernel f)) a
      fun x y h => (he x y).mpr (QuotientGroup.leftRel_apply.mp h)
  have hb : Continuous b :=
    (QuotientGroup.isQuotientMap_mk (gaugeKernel f)).continuous_iff.mpr a.continuous
  have hin : Injective b := by
    intro x y
    obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective x
    obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective y
    exact fun h => QuotientGroup.eq.mpr ((he x y).mp h)
  exact (hb.isClosedEmbedding hin).isEmbedding.metrizableSpace

private theorem frechet_of_tests {I G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] {M : I → Type}
    [∀ i, Group (M i)] [∀ i, MetricSpace (M i)] [∀ i, IsTopologicalGroup (M i)]
    [∀ i, CompactSpace (M i)] (q : ∀ i, G →* M i) (hq : ∀ i, Continuous (q i))
    (hsep : ∀ x y, (∀ i, q i x = q i y) → x = y) :
    ∃ X : Set G, Dense X ∧ FrechetUrysohnSpace X := by
  classical
  let : LinearOrder I := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT I := IsWellOrder.wf (r := @WellOrderingRel I)
  exact frechet_of_coordinates q hq hsep

/-- TBE-OP-1565. Every compact Hausdorff group has a dense Fréchet–Urysohn subspace. -/
theorem denseFrechet : RecentProgress2.ArhangelskiiCompactGroupDenseFrechetSubspace := by
  classical
  intro G _ _ hg hc ht
  let M (f : C(G, ℝ)) := G ⧸ gaugeKernel f
  let q (f : C(G, ℝ)) : G →* M f := QuotientGroup.mk' _
  let : ∀ f, MetrizableSpace (M f) := fun f => metrizable_quotient f
  let : ∀ f, MetricSpace (M f) := fun f => metrizableSpaceMetric _
  refine frechet_of_tests (M := M) q (fun _ => QuotientGroup.continuous_mk) ?_
  intro x y he
  exact inv_mul_eq_one.mp (eq_one_of_mem_gaugeKernel fun f => QuotientGroup.eq.mp (he f))

/-- TBE-OP-0311. The dense Fréchet–Urysohn subspace is sequential. -/
theorem denseSequential :
    ArhangelskiiTkachenkoGroups1.At412CompactGroupDenseSequentialSubspace := by
  intro G _ _ hg hc ht
  obtain ⟨X, hx, h⟩ := denseFrechet G hg hc ht
  exact ⟨X, hx, inferInstance⟩

/-- TBE-OP-0161. The range of each witnessing sequence gives countable tightness. -/
theorem denseCountablyTight :
    ArhangelskiiTkachenkoGroups1.At411CompactGroupDenseCountablyTightSubspace := by
  intro G _ _ hg hc ht
  obtain ⟨X, hx, h⟩ := denseFrechet G hg hc ht
  refine ⟨X, hx, ⟨fun A x ha => ?_⟩⟩
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ha
  exact ⟨range u, range_subset_iff.mpr hu, countable_range _,
    mem_closure_of_tendsto ht (Eventually.of_forall fun n => mem_range_self n)⟩

/-- TBE-OP-2842. In particular, the sequential conclusion holds for infinite groups. -/
theorem infiniteDenseSequential :
    PearlTopologyProceedings2.ArhangelskiiS22CompactGroupDenseSequentialSubspace :=
  fun G _ _ _ hg hc ht => denseSequential G hg hc ht

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

end

end _Consolidated_001

-- Source: TbeOp0326.lean
section _Consolidated_002

/-!
# A countably tight topological group whose square fails countable tightness

We answer Comfort's Question 1A.15 in *Open Problems in Topology* and the
paratopological group question of Arhangel'skii and Tkachenko (Problem 5.2.8).

Moore's simultaneous oscillations on finite blocks give a coloring with a finite degree
bound on each row. For rectangles respecting these bounds, we can prescribe a matrix of
colors. We use the nonzero binary vectors of length two as colors. Linear tests using
these vectors, together with the degree filtration, define a Hausdorff group topology
on the direct sum of the binary planes. The matrix property gives countable tightness.
The two generators in each plane witness its failure in the square.

The oscillation argument follows J. T. Moore, *A solution to the L space problem and
related ZFC constructions*, arXiv version, Lemma 4.1 (1)–(2). See also A. Shani,
*On Moore's partition*, Theorem 9, and the fixed-width coloring in Section 5.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0326

/-- TBE-OP-0326. There exists a countably tight Hausdorff topological group whose
square fails countable tightness. -/
public theorem comfort :
    TopologicalGroups.ComfortCountablyTightGroupNonCountablyTightSquare := by
  obtain ⟨_, _, hc⟩ := exists_rowPattern Color exists_blockOsc
  exact comfort_of_rowPattern hc

/-- TBE-OP-1930. The same group gives an example among paratopological groups. -/
public theorem paratopological :
    ArhangelskiiTkachenkoGroups1.At528ZfcParaCountablyTightNonCountablyTightSquare := by
  obtain ⟨G, g, t, hG, hT, hC, hP⟩ := comfort
  exact ⟨G, g, t, continuous_mul, hT, hC, hP⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0326

end _Consolidated_002

-- Source: TbeOp0473/Square.lean
section _Consolidated_003

/-!
# An open family witnessing uncountable o-tightness in the square

The pairs of generators from TbeOp0326.Group lie in open rectangles fixing one row.
An upper test cannot annihilate both prescribed values in the same rectangle,
because the color has a nonzero coordinate and no other row can cancel its action.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0473

open Set Topology MooreLSpace TbeOp0326

open ArhangelskiiTkachenkoGroups1

variable {d : Ω → ℕ} {c : Ω → Ω → Color}

/-- The rectangle prescribing the two generators at a fixed row. -/
def rectangle (α : Ω) : Set (Rows × Rows) :=
  {x | x α = (1, 0)} ×ˢ {x | x α = (0, 1)}

theorem rectangle_open (d : Ω → ℕ) (c : Ω → Ω → Color) (α : Ω) :
    letI := (kernelBasis d c).topology
    IsOpen (rectangle α) := by
  let := (kernelBasis d c).topology
  have h (v : Row) : IsOpen {x : Rows | x α = v} := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦
      ((kernelBasis d c).nhds_hasBasis x).mem_iff.mpr
        ⟨_, ⟨d α + 1, ∅, rfl⟩, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    have he : z α = 0 := Finsupp.notMem_support_iff.mp
      fun ha ↦ Nat.not_succ_le_self _ (hz.1 α ha)
    change (x + z) α = v
    rw [Finsupp.add_apply, he, add_zero]
    exact hx
  exact (h _).prod (h _)

private theorem single_mem_kernel {n : ℕ} {α : Ω} {F : Finset Ω}
    (hn : n ≤ d α) (hF : ∀ β ∈ F, β ≤ α) (v : Row) :
    Finsupp.single α v ∈ rowKernel d c n F := by
  constructor
  · intro γ hγ
    have : γ = α := Finset.mem_singleton.mp (Finsupp.support_single_subset hγ)
    exact this.symm ▸ hn
  · intro β hβ γ
    by_cases he : α = γ
    · subst γ
      simp only [dot, weight, not_lt.mpr (hF β hβ), ↓reduceIte, Prod.fst_zero, mul_zero,
          Prod.snd_zero, add_zero, Finsupp.single_eq_same, AddMonoidHom.coe_mk, ZeroHom.coe_mk]
    rw [Finsupp.single_eq_of_ne (Ne.symm he), map_zero]

theorem not_o_tight_square (hc : RowConstant d c) :
    letI := (kernelBasis d c).topology
    ¬ IsCountablyOTight (Rows × Rows) := by
  let := (kernelBasis d c).topology
  have h := (kernelBasis d c).nhds_zero_hasBasis
  have hprod := h.prod_nhds h
  have hcl : ((0, 0) : Rows × Rows) ∈ closure (⋃₀ range rectangle) := by
    rw [mem_closure_iff_frequently, hprod.frequently_iff]
    rintro ⟨_, _⟩ ⟨⟨n, E, rfl⟩, ⟨m, F, rfl⟩⟩
    obtain ⟨α, hα, hd⟩ := hc.1 (max n m) ((E ∪ F).sup id)
    have hle (β) (hβ : β ∈ E ∪ F) : β ≤ α :=
      (Finset.le_sup (f := id) hβ).trans hα.le
    refine ⟨rowPair α,
      ⟨single_mem_kernel ((le_max_left _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_left _ hβ)) _,
       single_mem_kernel ((le_max_right _ _).trans hd)
        (fun β hβ ↦ hle β (Finset.mem_union_right _ hβ)) _⟩,
      mem_sUnion.mpr ⟨_, mem_range_self α, ?_⟩⟩
    simp only [rectangle, rowPair, mem_prod, mem_ofPred_eq, Finsupp.single_eq_same, and_self]
  intro ht
  obtain ⟨C, hC, hcount, hzero⟩ :=
    ht (range rectangle) _ (by rintro _ ⟨α, rfl⟩; exact rectangle_open d c α) hcl
  choose i hi using fun U : C ↦ hC U.property
  have := hcount.to_subtype
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
  obtain ⟨β, hβ⟩ := exists_gt γ
  have hbase : (rowKernel d c 0 {β} : Set Rows) ∈ kernelBasis d c := ⟨0, {β}, rfl⟩
  rw [mem_closure_iff_frequently, hprod.frequently_iff] at hzero
  obtain ⟨p, ⟨hp, hq⟩, hpC⟩ :=
    hzero (rowKernel d c 0 {β}, rowKernel d c 0 {β}) ⟨hbase, hbase⟩
  obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hpC
  let α := i ⟨U, hU⟩
  have hlt : α < β := (hγ (mem_range_self _)).trans_lt hβ
  have he : rectangle α = U := hi ⟨U, hU⟩
  rw [← he] at hu
  have h₁ : dot (weight c α β) (p.1 α) = 0 := hp.2 _ (Finset.mem_singleton_self _) α
  have h₂ : dot (weight c α β) (p.2 α) = 0 := hq.2 _ (Finset.mem_singleton_self _) α
  rw [show p.1 α = (1, 0) from hu.1] at h₁
  rw [show p.2 α = (0, 1) from hu.2] at h₂
  refine (c α β).property (Prod.ext ?_ ?_)
  · simpa only [ne_eq, Prod.fst_zero, dot, weight, hlt, ↓reduceIte, AddMonoidHom.coe_mk,
      ZeroHom.coe_mk, one_mul, zero_mul, add_zero] using h₁
  · simpa only [ne_eq, Prod.snd_zero, dot, weight, hlt, ↓reduceIte, AddMonoidHom.coe_mk,
      ZeroHom.coe_mk, zero_mul, one_mul, zero_add] using h₂

end TopologyByExample.OpenProblems.Solutions.TbeOp0473

end
end

end _Consolidated_003

-- Source: TbeOp0502/Limit.lean
section _Consolidated_004

/-!
# Simultaneous crookedness by the Baire theorem

The role of the approximation sequence in P. Minc, *A hereditarily indecomposable
tree-like continuum without the fixed point property*, Theorem 2.13, can be
played by a Baire argument. The complete space is the uniform closure of
the bounded differences between the finite stages and the doubling map.
For each scale we adjust a finite stage to satisfy a stronger condition.
Stability of one fixed iterate then gives a whole neighbourhood of solutions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open Metric
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

namespace UniformAdjustment

/-- The lift associated to a bounded continuous correction of the doubling map. -/
def lift (b : ℝ →ᵇ ℝ) (x : ℝ) := 2 * x + b x

theorem continuous_lift (b : ℝ →ᵇ ℝ) : Continuous (lift b) :=
  (continuous_const.mul continuous_id).add b.continuous

theorem continuous_lift_at (x : ℝ) : Continuous (fun b => lift b x) :=
  continuous_const.add (BoundedContinuousFunction.lipschitz_eval_const x).continuous

theorem dist_lift (b c : ℝ →ᵇ ℝ) (x : ℝ) : dist (lift b x) (lift c x) ≤ dist b c := by
  rw [lift, lift, dist_add_left]
  exact BoundedContinuousFunction.dist_coe_le_dist x

theorem diam_bound {f g : ℝ → ℝ} {ε : ℝ} (he : 0 ≤ ε)
    (h : ∀ x, dist (f x) (g x) ≤ ε) {I : Set ℝ} (hb : Bornology.IsBounded (g '' I)) :
    diam (f '' I) ≤ diam (g '' I) + 2 * ε := by
  apply diam_le_of_forall_dist_le (add_nonneg diam_nonneg (by positivity))
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  have hd := dist_le_diam_of_mem hb (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  have ht := dist_triangle4 (f x) (g x) (g y) (f y)
  rw [dist_comm (g y)] at ht
  linarith [h x, h y]

theorem stable {f g : ℝ → ℝ} {μ δ : ℝ} (hδ : 0 < δ) (hg : Continuous g)
    (h : ∀ x, dist (f x) (g x) ≤ min (1 / 2) (δ / 4))
    (hf : Bends f (μ + 1) (δ / 2)) : Bends g μ δ := by
  intro I J hi hci hj hcj hne hd
  have he : 0 ≤ min (1 / 2 : ℝ) (δ / 4) := by positivity
  have hD : diam (f '' (I ∪ J)) ≤ μ + 1 := by
    apply (diam_bound he h (((hi.union hj).image hg).isBounded)).trans
    linarith [min_le_left (1 / 2 : ℝ) (δ / 4)]
  have aux (C D : Set ℝ) (hh : ∀ x ∈ f '' C, ∃ y ∈ f '' D, |x - y| ≤ δ / 2) :
      ∀ x ∈ g '' C, ∃ y ∈ g '' D, |x - y| ≤ δ := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨_, ⟨y, hy, rfl⟩, hxy⟩ := hh _ (mem_image_of_mem _ hx)
    refine ⟨g y, mem_image_of_mem _ hy, ?_⟩
    rw [← Real.dist_eq] at hxy ⊢
    have ht := dist_triangle4 (g x) (f x) (f y) (g y)
    rw [dist_comm (g x) (f x)] at ht
    linarith [h x, h y, min_le_right (1 / 2 : ℝ) (δ / 4)]
  exact (hf I J hi hci hj hcj hne hD).imp (aux I J) (aux J I)

theorem iterate_control {b : ℝ →ᵇ ℝ} (h : Stage (lift b)) (n : ℕ) (ε : ℝ) (hε : 0 < ε) :
    ∃ η > 0, ∀ c : ℝ →ᵇ ℝ, dist b c < η →
      ∀ x, dist ((lift b)^[n] x) ((lift c)^[n] x) ≤ ε := by
  obtain ⟨s, hs⟩ := h.lip
  induction n generalizing ε with
  | zero => exact ⟨1, one_pos, fun c _ x => by simp [hε.le]⟩
  | succ n ih =>
    have hp : 0 < (s : ℝ) + 1 := by positivity
    let δ : ℝ := ε / (s + 1)
    have hδ : 0 < δ := div_pos hε hp
    obtain ⟨η, hη, ha⟩ := ih δ hδ
    refine ⟨min η δ, lt_min hη hδ, fun c hc x => ?_⟩
    rw [iterate_succ_apply', iterate_succ_apply']
    apply (dist_triangle _ (lift b ((lift c)^[n] x)) _).trans
    have h₁ := (hs.dist_le_mul _ _).trans
      (mul_le_mul_of_nonneg_left (ha c (lt_min_iff.mp hc).1 x) s.property)
    have h₂ := (dist_lift b c ((lift c)^[n] x)).trans (lt_min_iff.mp hc).2.le
    have he : δ * (s + 1 : ℝ) = ε := div_mul_cancel₀ _ hp.ne'
    linarith

/-- The complete metric space of possible limits of corrections. -/
def corrections : Set (ℝ →ᵇ ℝ) := closure {b | Stage (lift b)}

instance : CompleteSpace corrections :=
  (isClosed_closure : IsClosed corrections).completeSpace_coe

theorem stage_zero : Stage (lift 0) := by
  have he : lift 0 = fun t => 2 * t := by ext; simp only [lift, zero_apply, add_zero]
  rw [he]
  have hd (x y : ℝ) : dist (2 * x) (2 * y) = 2 * dist x y := by
    rw [Real.dist_eq, ← mul_sub, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2), Real.dist_eq]
  refine ⟨⟨2, LipschitzWith.of_dist_le_mul fun x y => by simp [hd]⟩,
    fun x => by ring, fun k x => by ring, ?_⟩
  intro I hi _
  let J := (fun t => 2 * t) '' I
  have hb : Bornology.IsBounded J :=
    (hi.image (continuous_const.mul continuous_id)).isBounded
  have h : diam I ≤ diam J / 2 := by
    apply diam_le_of_forall_dist_le (div_nonneg diam_nonneg (by norm_num))
    intro x hx y hy
    have hh := dist_le_diam_of_mem hb (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    change dist (2 * x) (2 * y) ≤ diam J at hh
    rw [hd] at hh
    linarith
  change _ ≤ diam J
  linarith [diam_nonneg (s := I)]

theorem limiting_expansion (b : corrections) (I : Set ℝ) (hi : IsCompact I)
    (hc : IsConnected I) : (3 / 2) * diam I ≤ diam (lift b.val '' I) := by
  apply le_of_forall_pos_le_add
  intro ε hε
  obtain ⟨c, hc', hd⟩ := Metric.mem_closure_iff.mp b.property (ε / 2) (by positivity)
  have h : Stage (lift c) := hc'
  apply (h.expands I hi hc).trans
  apply (diam_bound dist_nonneg (dist_lift c b.val)
    (hi.image (continuous_lift b.val)).isBounded).trans
  rw [dist_comm c]
  linarith

theorem limiting_odd (b : corrections) (t : ℝ) : lift b.val (-t) = -lift b.val t :=
  closure_minimal (s := {c | Stage (lift c)}) (fun _ h => h.odd t)
    (isClosed_eq (continuous_lift_at (-t)) (continuous_lift_at t).neg) b.property

theorem limiting_period (b : corrections) (k : ℤ) (t : ℝ) :
    lift b.val (2 * k + t) = 4 * k + lift b.val t :=
  closure_minimal (s := {c | Stage (lift c)}) (fun _ h => h.period k t)
    (isClosed_eq (continuous_lift_at (2 * k + t))
      (continuous_const.add (continuous_lift_at t))) b.property

theorem make_correction {f : ℝ → ℝ} (hf : Stage f) (b : ℝ →ᵇ ℝ) (η : ℝ)
    (hη : 0 < η) (h : ∀ x, |f x - lift b x| ≤ η) :
    ∃ c : ℝ →ᵇ ℝ, lift c = f ∧ dist c b ≤ η := by
  obtain ⟨s, hs⟩ := hf.lip
  let g : C(ℝ, ℝ) := ⟨fun x => f x - 2 * x,
    hs.continuous.sub (continuous_const.mul continuous_id)⟩
  have hg (x : ℝ) : dist (g x) (b x) ≤ η := by
    rw [Real.dist_eq]
    change |f x - 2 * x - b x| ≤ η
    rw [sub_sub]
    exact h x
  obtain ⟨m, hm⟩ := b.bounded
  have hgb (x y : ℝ) : dist (g x) (g y) ≤ η + m + η := by
    have ht := dist_triangle4 (g x) (b x) (b y) (g y)
    rw [dist_comm (b y)] at ht
    linarith [hg x, hg y, hm x y]
  refine ⟨BoundedContinuousFunction.mkOfBound g _ hgb, ?_,
    (BoundedContinuousFunction.dist_le hη.le).mpr hg⟩
  funext x
  change 2 * x + (f x - 2 * x) = f x
  ring

/-- The corrections whose lifts have a crooked iterate at the given scale. -/
def good (μ δ : ℝ) : Set corrections :=
  {b | ∃ n : ℕ, Bends ((lift b.val)^[n]) μ δ}

theorem dense_interior (h : Adjustment) (μ δ : ℝ) (hμ : 0 < μ) (hδ : 0 < δ) :
    Dense (interior (good μ δ)) := by
  rw [Metric.dense_iff]
  intro a r hr
  obtain ⟨b, hb, hb'⟩ := Metric.mem_closure_iff.mp a.property (r / 2) (by positivity)
  obtain ⟨f, n, hf, he, hf'⟩ := h _ hb (μ + 1) (δ / 2) (r / 2) (by positivity)
    (by positivity) (by positivity)
  obtain ⟨c, hc, hd⟩ := make_correction hf b (r / 2) (by positivity) he
  rw [← hc] at hf hf'
  let c' : corrections := ⟨c, subset_closure hf⟩
  refine ⟨c', ?_, ?_⟩
  · rw [mem_ball, Subtype.dist_eq]
    change dist c a.val < r
    rw [dist_comm]
    linarith [dist_triangle a.val b c, dist_comm b c]
  · rw [mem_interior_iff_mem_nhds, Metric.mem_nhds_iff]
    obtain ⟨η, hη, ha⟩ := iterate_control hf n (min (1 / 2) (δ / 4)) (by positivity)
    refine ⟨η, hη, fun d hd' => ⟨n, stable hδ ((continuous_lift d.val).iterate n)
      (ha d.val ?_) hf'⟩⟩
    rw [mem_ball, Subtype.dist_eq, dist_comm] at hd'
    exact hd'

theorem all_scales (h : Adjustment) :
    ∃ c : corrections, dist c.val 0 < 1 / 8 ∧
      ∀ μ δ : ℝ, 0 < μ → 0 < δ → c ∈ good μ δ := by
  have hd := dense_iInter_of_isOpen_nat (fun _ => isOpen_interior)
    (fun n : ℕ => dense_interior h (n + 1) (1 / (n + 1)) (by positivity) (by positivity))
  let b : corrections := ⟨0, subset_closure stage_zero⟩
  obtain ⟨c, hc, hc'⟩ := Metric.dense_iff.mp hd b (1 / 8) (by norm_num)
  refine ⟨c, hc, fun μ δ _ hδ => ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_gt (max μ (1 / δ))
  have hm : μ ≤ (n : ℝ) + 1 := by linarith [(max_lt_iff.mp hn).1]
  have he : 1 / (n + (1 : ℝ)) ≤ δ := by
    rw [div_le_iff₀ (by positivity)]
    linarith [(div_lt_iff₀ hδ).mp (max_lt_iff.mp hn).2]
  obtain ⟨k, hk⟩ := interior_subset (mem_iInter.mp hc' n)
  refine ⟨k, fun I J hi ci hj cj ov d => ?_⟩
  rcases hk I J hi ci hj cj ov (d.trans hm) with H | H
  · exact Or.inl fun x hx => (H x hx).imp fun _ h => ⟨h.1, h.2.trans he⟩
  · exact Or.inr fun x hx => (H x hx).imp fun _ h => ⟨h.1, h.2.trans he⟩

end UniformAdjustment

open UniformAdjustment in
/-- Arbitrarily small single-scale adjustments yield a single map with crooked
iterates at all scales while preserving expansion and both symmetries. -/
theorem makeScalar (h : Adjustment) : Nonempty Scalar := by
  obtain ⟨c, hc, hgood⟩ := all_scales h
  refine ⟨⟨lift c.val, continuous_lift _, limiting_odd c, limiting_period c,
    fun x => ?_, limiting_expansion c, hgood⟩⟩
  have hd := (dist_lift c.val 0 x).trans hc.le
  rw [Real.dist_eq] at hd
  simpa only [show lift 0 x = 2 * x by simp [lift]] using hd

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end

end _Consolidated_004

-- Source: TbeOp0666.lean
section _Consolidated_005

/-!
# TBE-OP-0666: a Lindelöf space that is closed in no Lindelöf topological group

We prove `disproved : ¬ ArhangelskiiEveryLindelofClosedInLindelofGroup`. The Sorgenfrey line is a
Lindelöf Tychonoff space, and by `TbeOp0688.disproved` it is not a closed subspace of any
Lindelöf topological group. No published source recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0666

/-- Not every Lindelöf Tychonoff space is a closed subspace of a Lindelöf Hausdorff topological
group: the Sorgenfrey line is a counterexample. -/
theorem disproved :
    ¬ Opit1GeneralContinuaAlgCp.ArhangelskiiEveryLindelofClosedInLindelofGroup := fun h =>
  TbeOp0688.disproved (h SorgenfreyLine inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp0666

end

end _Consolidated_005

-- Source: TbeOp0718/Charts.lean
section _Consolidated_006

/-!
# Local real charts on a finite arc hull

For each ordered pair of arcs mark the last point of the first that
belongs to the second. Their intersection is an initial segment by
hereditary unicoherence. Away from the marks and the root, a point on
an arc therefore has a neighborhood in that arc open in the whole tree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X : Type} [MetricSpace X]

private theorem chart_of_arc {Z : Type} [TopologicalSpace Z] {q : I → Z}
    (hq : IsEmbedding q) {t : I} (ht₀ : t ≠ 0) (ht₁ : t ≠ 1)
    {O : Set Z} (ho : IsOpen O) (ht : q t ∈ O) (hs : O ⊆ range q) :
    ∃ U : Set Z, IsOpen U ∧ q t ∈ U ∧ Nonempty (U ≃ₜ ℝ) := by
  obtain ⟨V, hv, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp (ho.preimage hq.continuous)
  have htV : t.val ∈ V := show t ∈ (Subtype.val : I → ℝ) ⁻¹' V by rw [he]; exact ht
  have hm : t.val ∈ Ioo (0 : ℝ) 1 :=
    ⟨unitInterval.pos_iff_ne_zero.mpr ht₀, unitInterval.lt_one_iff_ne_one.mpr ht₁⟩
  obtain ⟨a, b, hab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    ((hv.inter isOpen_Ioo).mem_nhds (show t.val ∈ V ∩ Ioo (0 : ℝ) 1 from ⟨htV, hm⟩))
  let J := (Subtype.val : I → ℝ) ⁻¹' Ioo a b
  have hJ : J ⊆ q ⁻¹' O := by
    rw [← he]
    exact fun _ hu ↦ (hsub hu).1
  obtain ⟨W, hw, heW⟩ := hq.isInducing.isOpen_iff.mp
    (show IsOpen J from isOpen_Ioo.preimage continuous_subtypeVal)
  have hU : q '' J = W ∩ O := by
    ext z
    constructor
    · rintro ⟨u, hu, rfl⟩
      exact ⟨show u ∈ q ⁻¹' W by rw [heW]; exact hu, hJ hu⟩
    · rintro ⟨hzw, hzo⟩
      obtain ⟨u, rfl⟩ := hs hzo
      exact ⟨u, by rw [← heW]; exact hzw, rfl⟩
  have hreal : (Subtype.val : I → ℝ) '' J = Ioo a b := by
    apply image_preimage_eq_of_subset
    intro x hx
    exact ⟨⟨x, Ioo_subset_Icc_self ((hsub hx).2)⟩, rfl⟩
  refine ⟨q '' J, hU.symm ▸ hw.inter ho, mem_image_of_mem _ hab, ⟨?_⟩⟩
  exact (hq.homeomorphImage J).symm.trans ((IsEmbedding.subtypeVal.homeomorphImage J).trans
    ((Homeomorph.setCongr hreal).trans
      (SeparatedRealSubsets.intervalReal a b (hab.1.trans hab.2))))

private theorem intersection_initial (T : TreeMap X) (hX : IsDendroid X)
    (j i : T.index) :
    ∃ m : I, T.path j ⁻¹' range (T.path i) = Iic m := by
  let S := T.path j ⁻¹' range (T.path i)
  have h₀ : (0 : I) ∈ S := ⟨0, (T.source i).trans (T.source j).symm⟩
  have hs : IsClosed S := (isCompact_range (T.cont i)).isClosed.preimage (T.cont j)
  obtain ⟨m, hm, hmax⟩ := hs.isCompact.exists_isGreatest ⟨0, h₀⟩
  refine ⟨m, Subset.antisymm (fun _ hx ↦ hmax hx) ?_⟩
  intro t ht
  rcases T.simple j with hj | hj
  · have h : IsPreconnected S := hj.isInducing.isPreconnected_image.mp (by
      unfold S
      rw [image_preimage_eq_inter_range]
      exact hereditary hX _ _ (isCompact_range (T.cont i)) (isPreconnected_range (T.cont i))
        (isCompact_range (T.cont j)) (isPreconnected_range (T.cont j)))
    exact h.ordConnected.out h₀ hm ⟨bot_le, ht⟩
  · change T.path j t ∈ range (T.path i)
    rw [hj t]
    exact h₀

/-- A finite rooted family of arcs in a dendroid admits local real charts
except at a finite set of vertices. -/
theorem TreeMap.charts (T : TreeMap X) (hX : IsDendroid X) :
    ∃ F : Set T.carrier, F.Finite ∧ ∀ x : T.carrier, x ∉ F →
      ∃ U : Set T.carrier, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ ℝ) := by
  let : Finite T.index := T.finite
  choose m hm using intersection_initial T hX
  let mark (p : T.index × T.index) := T.path p.1 (m p.1 p.2)
  let F := insert T.root (range mark)
  refine ⟨Subtype.val ⁻¹' F, ((finite_range mark).insert _).preimage Subtype.val_injective.injOn,
    ?_⟩
  intro x hx
  have hroot : x.val ≠ T.root := fun e ↦ hx (.inl e)
  have hmark (j i : T.index) : T.path j (m j i) ≠ x.val :=
    fun e ↦ hx (.inr ⟨(j, i), e⟩)
  obtain ⟨i, t, ht⟩ := mem_iUnion.mp (show x.val ∈ ⋃ i, range (T.path i) by
    rw [← T.cover]; exact x.property)
  have hi : IsEmbedding (T.path i) :=
    (T.simple i).resolve_right fun h ↦ hroot (ht.symm.trans ((h t).trans (T.source i)))
  have h₀ : t ≠ 0 := by
    rintro rfl
    exact hroot (ht.symm.trans (T.source i))
  have ht' (j : T.index) (u : I) (hu : T.path j u = x.val) : u ≤ m j i := by
    change u ∈ Iic (m j i)
    rw [← hm j i]
    exact ⟨t, ht.trans hu.symm⟩
  have h₁ : t ≠ 1 := by
    intro he
    have hti := (ht' i t ht).antisymm (he.symm ▸ (le_top : m i i ≤ (1 : I)))
    exact hmark i i (hti ▸ ht)
  let B := ⋃ j, T.path j '' Ici (m j i)
  have hb : IsClosed B := isClosed_iUnion_of_finite fun j ↦
    (T.cont j).isClosedMap _ isClosed_Ici
  have hxb : x.val ∉ B := by
    intro h
    obtain ⟨j, u, hu, he⟩ := mem_iUnion.mp h
    exact hmark j i ((ht' j u he).antisymm hu ▸ he)
  have hs (s : I) : T.path i s ∈ T.carrier := by
    rw [T.cover]
    exact mem_iUnion.mpr ⟨i, mem_range_self s⟩
  let q := codRestrict (T.path i) T.carrier hs
  have hqx : q t = x := Subtype.ext ht
  have hsub : (Subtype.val : T.carrier → X) ⁻¹' Bᶜ ⊆ range q := by
    intro y hy
    obtain ⟨j, u, he⟩ := mem_iUnion.mp (show y.val ∈ ⋃ j, range (T.path j) by
      rw [← T.cover]; exact y.property)
    have hu : u < m j i := lt_of_not_ge fun h ↦ hy (mem_iUnion.mpr ⟨j, u, h, he⟩)
    have hy' : u ∈ T.path j ⁻¹' range (T.path i) := by
      rw [hm j i]
      exact hu.le
    obtain ⟨s, he'⟩ := hy'
    exact ⟨s, Subtype.ext (he'.trans he)⟩
  rw [← hqx]
  exact chart_of_arc (hi.codRestrict _ hs) h₀ h₁
    (hb.isOpen_compl.preimage continuous_subtypeVal)
    (show q t ∈ Subtype.val ⁻¹' Bᶜ by rw [hqx]; exact hxb) hsub

/-- The encyclopedia formulation of a finite tree holds for every
nondegenerate finite arc hull in a dendroid. -/
theorem TreeMap.encyclopedia (T : TreeMap X) (hX : IsDendroid X)
    (hnt : Nontrivial T.carrier) : EncyclopediaAndHandbook.IsFiniteTree T.carrier := by
  obtain ⟨hk, hm, hc, hl, hn⟩ := T.tree.1
  refine ⟨⟨⟨⟨hnt, hk, hc, inferInstance⟩, hm⟩, hl⟩, hm, ?_, T.charts hX⟩
  rintro ⟨e, he⟩
  let f : Circle → EncyclopediaAndHandbook.UnitSphere 1 := fun z ↦
    ⟨![(z : ℂ).re, (z : ℂ).im], by
      rw [Fin.sum_univ_two]
      change (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1
      rw [sq, sq, ← Complex.normSq_apply, Complex.normSq_eq_norm_sq, Circle.norm_coe, one_pow]⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    fin_cases i
    · exact Complex.continuous_re.comp continuous_subtypeVal
    · exact Complex.continuous_im.comp continuous_subtypeVal
  apply hn ⟨e ∘ f, he.continuous.comp hf⟩
  apply he.injective.comp (f := f)
  intro z w h
  exact Circle.ext (Complex.ext (congrArg (fun x ↦ x.val 0) h)
    (congrArg (fun x ↦ x.val 1) h))

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end

end _Consolidated_006

-- Source: TbeOp0718/Extension.lean
section _Consolidated_007

/-!
# Absolute extension into finite arc hulls

In a dendroid the intersection of one rooted arc with a union of other
rooted arcs is connected. Tietze extension on the arc and its subcontinua
therefore lets us glue extensions along that intersection. We use the
pasting argument implemented for TBE-OP-0058 in the ambient product of
the dendroid and the source of the map.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval
open TopologyByExample.OpenProblems.Solutions.TbeOp0058

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X Y : Type} [MetricSpace X] [MetricSpace Y]

private theorem extend_path {p : I → X} (hp : IsEmbedding p ∨ ∀ t, p t = p 0)
    {e : X → Y} (he : IsEmbedding e) {A : Set X} (hc : IsConnected A)
    (ha : A ⊆ range p) : ExtendsInto (e '' A) := by
  rcases hp with h | h
  · refine extendsInto_subarc (he.comp h) (hc.image _ he.continuous.continuousOn) ?_
    rw [range_comp]
    exact image_mono ha
  · have hs : A ⊆ {p 0} := by
      apply ha.trans
      rintro _ ⟨t, rfl⟩
      exact h t
    rw [hc.nonempty.subset_singleton_iff.mp hs, image_singleton]
    exact extendsInto_singleton _

/-- Extension into a finite tree within an arbitrary metric ambient space
containing the dendroid. -/
theorem TreeMap.extendsInto_image (T : TreeMap X) (hX : IsDendroid X)
    {e : X → Y} (he : IsEmbedding e) : ExtendsInto (e '' T.carrier) := by
  let D (i : T.index) := range (T.path i)
  have ha (i : T.index) : T.root ∈ D i := ⟨0, T.source i⟩
  have h (s : Set T.index) (hs : s.Finite) :
      IsCompact ({T.root} ∪ ⋃ i ∈ s, D i) ∧ IsConnected ({T.root} ∪ ⋃ i ∈ s, D i) ∧
        ExtendsInto (e '' ({T.root} ∪ ⋃ i ∈ s, D i)) := by
    induction s, hs using Set.Finite.induction_on with
    | empty =>
      rw [biUnion_empty, union_empty, image_singleton]
      exact ⟨isCompact_singleton, isConnected_singleton, extendsInto_singleton _⟩
    | @insert i s _ _ ih =>
      rw [biUnion_insert, union_left_comm, image_union]
      have hk := isCompact_range (T.cont i)
      have hc := isConnected_range (T.cont i)
      have hm : (D i ∩ ({T.root} ∪ ⋃ j ∈ s, D j)).Nonempty := ⟨T.root, ha i, .inl rfl⟩
      refine ⟨hk.union ih.1, IsConnected.union hm hc ih.2.1,
        (extend_path (T.simple i) he hc Subset.rfl).union ih.2.2
          (hk.image he.continuous).isClosed (ih.1.image he.continuous).isClosed ?_⟩
      rw [← image_inter he.injective]
      exact extend_path (T.simple i) he
        ⟨hm, hereditary hX _ _ hk hc.isPreconnected ih.1 ih.2.1.isPreconnected⟩
        inter_subset_left
  let : Finite T.index := T.finite
  have hr : T.root ∈ T.carrier := by
    obtain ⟨i, _⟩ := mem_iUnion.mp (T.cover ▸ T.mem T.root : T.map T.root ∈ ⋃ i, D i)
    rw [T.cover]
    exact mem_iUnion.mpr ⟨i, ha i⟩
  have ht := (h univ (toFinite _)).2.2
  rw [biUnion_univ, show (⋃ i, D i) = T.carrier from T.cover.symm,
    union_eq_self_of_subset_left (singleton_subset_iff.mpr hr)] at ht
  exact ht

/-- A map of a closed subset of a metric space into a finite arc hull extends
continuously over the whole space with values in that hull. -/
theorem TreeMap.extend (T : TreeMap X) (hX : IsDendroid X) {F : Set Y}
    (hF : IsClosed F) {f : Y → X} (hf : ContinuousOn f F) (hm : MapsTo f F T.carrier) :
    ∃ g : Y → X, Continuous g ∧ (∀ y, g y ∈ T.carrier) ∧ EqOn g f F := by
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨f, continuous_of_discreteTopology, fun y ↦ isEmptyElim y, eqOn_refl _ _⟩
  obtain ⟨y₀⟩ := h
  let e : X → X × Y := fun x ↦ (x, y₀)
  have he : IsEmbedding e :=
    IsEmbedding.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsEmbedding.id
  obtain ⟨k, hk, hkT, hkf⟩ := T.extendsInto_image hX he _ (hF.preimage continuous_snd)
    (e ∘ f ∘ Prod.snd)
    (he.continuous.comp_continuousOn (hf.comp continuous_snd.continuousOn (mapsTo_preimage _ _)))
    (fun _ hz ↦ mem_image_of_mem _ (hm hz))
  refine ⟨fun y ↦ (k (T.root, y)).1,
    (hk.comp (continuous_const.prodMk continuous_id)).fst, ?_, ?_⟩
  · intro y
    obtain ⟨x, hx, heq⟩ := hkT (T.root, y)
    change (k (T.root, y)).1 ∈ T.carrier
    rw [← heq]
    exact hx
  · intro y hy
    exact congrArg Prod.fst (hkf (x := (T.root, y)) hy)

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end

end _Consolidated_007

-- Source: TbeOp0718/Sequence.lean
section _Consolidated_008

/-!
# Uniform limits of composites of small retractions

Choose successively larger trees so that composing on the right by the new
retraction changes every previous composite by at most a summable bound.
The limit of each row of composites is a retraction onto the corresponding
tree. These limits satisfy the bonding equations exactly.

The uniform limit argument follows the approach to approximate inverse
systems in the project's InverseApproximationLimit module. Here we retain
each finite tree pointwise, which gives coordinate surjectivity directly.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0718

variable {X : Type} [MetricSpace X] [CompactSpace X]

/-- Nested finite trees with a uniformly controlled sequence of partial composites
in each row. The entry at row `i`, column `n` is the composite starting at the
`i`-th retraction and ending just before the `n`-th retraction. -/
structure TreeSequence (X : Type) [MetricSpace X] [CompactSpace X] where
  /-- The chosen retractions. -/
  tree : ℕ → TreeMap X
  /-- Each tree includes all earlier trees. -/
  nested : Monotone fun n ↦ (tree n).carrier
  /-- The partial composites. -/
  row : ℕ → ℕ → C(X, X)
  /-- Empty composites act as identities. -/
  diagonal : ∀ i, row i i = ContinuousMap.id X
  /-- Append the next retraction. -/
  append : ∀ i n, i ≤ n → row i (n + 1) = (row i n).comp (tree n).map
  /-- Appending a retraction changes all previous composites by a small amount. -/
  bound : ∀ i n, dist (row i n) (row i (n + 1)) ≤ 1 / 2 / 2 ^ n

private theorem next_tree (hX : IsDendroid X) (n : ℕ) (S : TreeMap X)
    (a : ℕ → C(X, X)) :
    ∃ T : TreeMap X, S.carrier ⊆ T.carrier ∧
      ∀ i ≤ n, dist (a i) ((a i).comp T.map) ≤ 1 / 2 / 2 ^ n := by
  let f : X → Fin (n + 1) → X := fun x i ↦ a i.val x
  have hf : Continuous f := continuous_pi fun i ↦ (a i.val).continuous
  have hu := CompactSpace.uniformContinuous_of_continuous hf
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.mp hu (1 / 2 / 2 ^ n) (by positivity)
  obtain ⟨A, ha, hA⟩ := S.generators hX
  obtain ⟨T, hat, ht⟩ := exists_tree hX ha hδ
  have hsub := hA T.carrier (isCompact_iff_compactSpace.mpr T.tree.1.1)
    (isConnected_iff_connectedSpace.mpr T.tree.1.2.2.1) hat
  refine ⟨T, hsub, fun i hi ↦ (ContinuousMap.dist_le (by positivity)).mpr fun x ↦ ?_⟩
  exact (dist_le_pi_dist (f x) (f (T.map x)) ⟨i, Nat.lt_succ_of_le hi⟩).trans (hd (ht x)).le

/-- Every metric dendroid admits such a nested sequence. -/
theorem exists_sequence (hX : IsDendroid X) : Nonempty (TreeSequence X) := by
  obtain ⟨S, _, _⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) zero_lt_one
  choose next hsub hd using next_tree hX
  let step (n : ℕ) (p : TreeMap X × (ℕ → C(X, X))) : TreeMap X × (ℕ → C(X, X)) :=
    let T := next n p.1 p.2
    (T, fun i ↦ if i ≤ n then (p.2 i).comp T.map else p.2 i)
  let stages : ℕ → TreeMap X × (ℕ → C(X, X)) :=
    Nat.rec (motive := fun _ ↦ TreeMap X × (ℕ → C(X, X))) (S, fun _ ↦ ContinuousMap.id X) step
  let T (n : ℕ) := (stages (n + 1)).1
  let a (i n : ℕ) := (stages n).2 i
  have hnext (n : ℕ) : T n = next n (stages n).1 (stages n).2 := rfl
  have ha (i n : ℕ) :
      a i (n + 1) = if i ≤ n then (a i n).comp (T n).map else a i n := rfl
  have hdiag (i n : ℕ) (hn : n ≤ i) : a i n = ContinuousMap.id X := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [ha, ite_eq_right (by omega : ¬ i ≤ n)]
      exact ih (by omega)
  refine ⟨T, monotone_nat_of_le_succ ?_, a, fun i ↦ hdiag i i le_rfl, ?_, ?_⟩
  · intro n
    rw [hnext (n + 1)]
    exact hsub (n + 1) (stages (n + 1)).1 (stages (n + 1)).2
  · intro i n hi
    rw [ha, ite_eq_left hi]
  · intro i n
    rw [ha]
    split
    · rename_i hi
      exact hd n (stages n).1 (stages n).2 i hi
    · rw [dist_self]
      positivity

namespace TreeSequence

variable (D : TreeSequence X)

/-- For a fixed row, the partial composites converge uniformly to a continuous map. -/
theorem row_limit (i : ℕ) : ∃ g : C(X, X), Tendsto (D.row i) atTop (𝓝 g) :=
  cauchySeq_tendsto_of_complete (cauchySeq_of_le_geometric_two (C := 1) (D.bound i))

/-- The limiting map of a row. -/
noncomputable def coord (i : ℕ) : C(X, X) := (D.row_limit i).choose

/-- Pointwise convergence of the partial composites. -/
theorem tendsto_coord (i : ℕ) (x : X) :
    Tendsto (fun n ↦ D.row i n x) atTop (𝓝 (D.coord i x)) :=
  (continuous_eval_const x).tendsto _ |>.comp (D.row_limit i).choose_spec

/-- Since the diagonal is the identity, the geometric tail estimate gives
uniform convergence of the limiting coordinates to the identity. -/
theorem coord_dist (i : ℕ) (x : X) : dist x (D.coord i x) ≤ 1 / 2 ^ i := by
  have h : dist (D.row i i) (D.coord i) ≤ 1 / 2 ^ i :=
    dist_le_of_le_geometric_two_of_tendsto (C := 1) (D.bound i) (D.row_limit i).choose_spec i
  rw [D.diagonal] at h
  exact ContinuousMap.dist_le (by positivity) |>.mp h x

/-- Each row factors through the following row by the appropriate retraction. -/
theorem row_factor (i n : ℕ) (hn : i + 1 ≤ n) :
    D.row i n = (D.tree i).map.comp (D.row (i + 1) n) := by
  induction n, hn using Nat.le_induction with
  | base =>
    rw [D.append i i le_rfl, D.diagonal, D.diagonal, ContinuousMap.id_comp,
      ContinuousMap.comp_id]
  | succ n hn ih =>
    rw [D.append i n (by omega), D.append (i + 1) n hn, ih, ContinuousMap.comp_assoc]

/-- The limiting maps satisfy the bonding equations. -/
theorem coord_bond (i : ℕ) (x : X) :
    (D.tree i).map (D.coord (i + 1) x) = D.coord i x := by
  have h := (D.tree i).map.continuous.continuousAt.tendsto.comp (D.tendsto_coord (i + 1) x)
  apply tendsto_nhds_unique _ (D.tendsto_coord i x)
  apply h.congr'
  filter_upwards [eventually_ge_atTop (i + 1)] with n hn
  rw [D.row_factor i n hn]
  rfl

/-- The limiting maps take values in their corresponding trees. -/
theorem coord_mem (i : ℕ) (x : X) : D.coord i x ∈ (D.tree i).carrier := by
  rw [← D.coord_bond]
  exact (D.tree i).mem _

/-- Each limiting map fixes its entire tree. -/
theorem coord_fixes (i : ℕ) {x : X} (hx : x ∈ (D.tree i).carrier) : D.coord i x = x := by
  apply tendsto_nhds_unique (D.tendsto_coord i x)
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop i] with n hn
  induction n, hn using Nat.le_induction with
  | base => rw [D.diagonal, ContinuousMap.id_apply]
  | succ n hn ih =>
    rw [D.append i n hn, ContinuousMap.comp_apply, (D.tree n).fixes (D.nested hn hx)]
    exact ih

/-- The stage spaces of the inverse sequence, with their subspace topologies. -/
abbrev Stage (n : ℕ) := ↥(D.tree n).carrier

/-- Bonding maps obtained by restricting the original retractions. -/
def bond (n : ℕ) : C(D.Stage (n + 1), D.Stage n) :=
  ⟨fun x ↦ ⟨(D.tree n).map x.val, (D.tree n).mem _⟩,
    ((D.tree n).map.continuous.comp continuous_subtypeVal).subtype_mk _⟩

/-- The map from the dendroid into the actual inverse limit. -/
noncomputable def lift : C(X, SequentialInverseLimit.Limit D.bond) :=
  SequentialInverseLimit.lift D.bond
    (fun i ↦ ⟨fun x ↦ ⟨D.coord i x, D.coord_mem i x⟩, (D.coord i).continuous.subtype_mk _⟩)
    (fun i x ↦ Subtype.ext (D.coord_bond i x))

/-- The limiting coordinates recover the original point. -/
theorem coord_tendsto (x : X) : Tendsto (fun i ↦ D.coord i x) atTop (𝓝 x) := by
  have h : Tendsto (fun i : ℕ ↦ 1 / (2 : ℝ) ^ i) atTop (𝓝 0) := by
    simpa only [div_pow, one_pow] using
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  filter_upwards [h.eventually (gt_mem_nhds hε)] with i hi
  rw [dist_comm]
  exact (D.coord_dist i x).trans_lt hi

/-- Compatibility and the uniform tail estimate give a continuous injection. -/
theorem injective_lift : Function.Injective D.lift := by
  intro x y h
  have he : (fun i ↦ D.coord i x) = fun i ↦ D.coord i y :=
    funext fun i ↦ congrArg (fun z : SequentialInverseLimit.Limit D.bond ↦ (z.val i).val) h
  exact tendsto_nhds_unique (he ▸ D.coord_tendsto x) (D.coord_tendsto y)

/-- A compact subset of the inverse limit with full coordinate projections is the
whole inverse limit. Each projection is full because each coordinate fixes its tree. -/
theorem surjective_lift : Function.Surjective D.lift := by
  intro z
  apply (SequentialInverseLimit.mem_compact_iff_projections D.bond
    (isCompact_range D.lift.continuous) z).mpr
  intro n
  exact ⟨D.lift (z.val n).val, mem_range_self _, Subtype.ext (D.coord_fixes n (z.val n).property)⟩

/-- The dendroid is homeomorphic to the inverse limit of the nested trees. -/
noncomputable def homeomorph : X ≃ₜ SequentialInverseLimit.Limit D.bond :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective D.lift ⟨D.injective_lift, D.surjective_lift⟩) D.lift.continuous

end TreeSequence

end TopologyByExample.OpenProblems.Solutions.TbeOp0718

end

end _Consolidated_008

-- Source: TbeOp1520.lean
section _Consolidated_009

/-!
# TBE-OP-1520: no Lindelöf group topology on `F_a(S)` with `S` closed

We prove `disproved : ¬ FreeGroupSorgenfreyLindelofTopologyClosed`. Mathlib's `FreeGroup` on the
Sorgenfrey line `S` satisfies the universal property of the abstract free group; a Lindelöf
Hausdorff group topology on it in which `S` is closed would contradict `TbeOp0688.disproved`
(the Sorgenfrey line is not a closed subspace of any Lindelöf topological group). The same
argument answers the abelian case (`A_a(S)`) negatively. No published source recording this
answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1520

/-- A Lindelöf Hausdorff group topology on the free group over the Sorgenfrey line in which the
line is closed would give a closed embedding into a Lindelöf Hausdorff topological group. -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ ArhangelskiiTkachenkoGroups2.FreeGroupSorgenfreyLindelofTopologyClosed := by
  intro h
  have hf : ArhangelskiiTkachenkoGroups2.IsAbstractFreeGroup SorgenfreyLine
      (FreeGroup SorgenfreyLine) FreeGroup.of := by
    intro H _ f
    exact ⟨FreeGroup.lift f, fun _ => FreeGroup.lift_apply_of, fun g hg =>
      MonoidHom.ext fun x => FreeGroup.lift_unique g hg⟩
  obtain ⟨t, hG, hT, hL, he⟩ := h _ _ hf
  exact noGroup ⟨FreeGroup SorgenfreyLine, inferInstance, t, hG, hT, hL, FreeGroup.of, he⟩

/-- The abstract free group over the Sorgenfrey line admits no Lindelöf Hausdorff group topology
in which the line is a closed subspace. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.FreeGroupSorgenfreyLindelofTopologyClosed :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp1520

end

end _Consolidated_009

-- Source: WeakDimension/Words.lean
section _Consolidated_010

/-!
# A diagram on finite binary words

The vertices at level `n` are the words of length `n`. Given a relation on binary
streams, join two words whenever they have related extensions, allowing the two
words to have different lengths.

For a continuous surjection of Cantor space onto a compact metrizable space,
use equality of images as the relation. A word determines an open set consisting
of points all of whose representatives have adjacent prefixes. The larger set
obtained by requiring just one representative gives a useful bound. The closed
and open sets can be made uniformly small together.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1

universe u

variable {X : Type u} [TopologicalSpace X]

namespace Words

/-- Binary streams. -/
abbrev Bits := ℕ → Bool

/-- Number of words of length `n`. -/
abbrev width (n : ℕ) := Fintype.card (Fin n → Bool)

/-- Words of length `n`, enumerated as a finite interval. -/
abbrev Word (n : ℕ) := Fin (width n)

/-- Code the first `n` bits as a single vertex. -/
noncomputable def initial (n : ℕ) (x : Bits) : Word n :=
  Fintype.equivFin (Fin n → Bool) (fun i ↦ x i)

theorem initial_eq_iff {n : ℕ} {x y : Bits} :
    initial n x = initial n y ↔ ∀ i < n, x i = y i := by
  unfold initial
  rw [Equiv.apply_eq_iff_eq]
  exact ⟨fun h i hi ↦ congrFun h ⟨i, hi⟩, fun h ↦ funext fun i ↦ h i i.isLt⟩

theorem initial_continuous (n : ℕ) : Continuous (initial n) := by
  have hc : Continuous (fun x : Bits ↦ fun i : Fin n ↦ x i) :=
    continuous_pi fun i ↦ continuous_apply i.val
  exact (continuous_of_discreteTopology (f := Fintype.equivFin (Fin n → Bool))).comp hc

theorem initial_surjective (n : ℕ) : Function.Surjective (initial n) := by
  intro a
  let v := (Fintype.equivFin (Fin n → Bool)).symm a
  let x : Bits := fun i ↦ if hi : i < n then v ⟨i, hi⟩ else false
  have hx : (fun i : Fin n ↦ x i) = v := by
    funext i
    simp only [i.isLt, ↓reduceDIte, Fin.eta, x]
  exact ⟨x, by rw [initial, hx]; exact Equiv.apply_symm_apply _ _⟩

/-- Words touch if they have related extensions. -/
def Touch (R : Bits → Bits → Prop) {k l : ℕ} (i : Word k) (j : Word l) : Prop :=
  ∃ x y, initial k x = i ∧ initial l y = j ∧ R x y

/-- Build the diagram using only touch relations of finite words.
Edges join words with a common neighbor. Containment requires the two-step
neighborhood in the target level to consist of neighbors of the target word. -/
def wordDiagram (R : Bits → Bits → Prop) : Diagram width where
  meet k i j := ∃ a : Word k, Touch R i a ∧ Touch R j a
  inside k l i j := ∀ (a : Word k) (b : Word l), Touch R i a → Touch R a b → Touch R j b

/-- All representatives of a point have prefixes touching the given word. -/
def star (q : Bits → X) (k : ℕ) (i : Word k) : Set X :=
  {z | ∀ x, q x = z → Touch (Function.onFun (· = ·) q) i (initial k x)}

/-- Some representative of a point has a prefix touching the given word. -/
def outer (q : Bits → X) (k : ℕ) (i : Word k) : Set X :=
  {z | ∃ x, q x = z ∧ Touch (Function.onFun (· = ·) q) i (initial k x)}

variable {q : Bits → X}

omit [TopologicalSpace X] in
theorem star_subset (hs : Function.Surjective q) (k : ℕ) (i : Word k) :
    star q k i ⊆ outer q k i := by
  intro z hz
  obtain ⟨x, hx⟩ := hs z
  exact ⟨x, hx, hz x hx⟩

theorem star_covers [T2Space X] (hq : Continuous q) (hs : Function.Surjective q) :
    Covers (star q) := by
  intro k
  constructor
  · intro i
    let S := {a : Word k | ¬ Touch (Function.onFun (· = ·) q) i a}
    have he : star q k i = (q '' (initial k ⁻¹' S))ᶜ := by
      ext z
      simp only [mem_compl_iff, mem_image, mem_preimage, not_exists, not_and]
      exact ⟨fun h x h₁ h₂ ↦ h₁ (h x h₂), fun h x hx ↦ Classical.byContradiction fun hn ↦ h x hn hx⟩
    rw [he]
    exact (hq.isClosedMap _ ((isClosed_discrete S).preimage
      (initial_continuous k))).isOpen_compl
  · intro z
    obtain ⟨x, rfl⟩ := hs z
    exact ⟨initial k x, fun y hy ↦ ⟨x, y, rfl, rfl, hy.symm⟩⟩

/-- Long common prefixes force the images of two streams to be uniformly close. -/
theorem small_prefix {Y : Type u} [MetricSpace Y] {f : Bits → Y}
    (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ n : ℕ, ∀ x y, initial n x = initial n y → dist (f x) (f y) < ε := by
  let S (n : ℕ) : Set (Bits × Bits) :=
    {p | dist (f p.1) (f p.2) < ε} ∪ {p | initial n p.1 = initial n p.2}ᶜ
  have ho (n : ℕ) : IsOpen (S n) :=
    (isOpen_lt ((hf.comp continuous_fst).dist (hf.comp continuous_snd)) continuous_const).union
      (isClosed_eq ((initial_continuous n).comp continuous_fst)
        ((initial_continuous n).comp continuous_snd)).isOpen_compl
  have hc : univ ⊆ ⋃ n, S n := by
    rintro ⟨x, y⟩ _
    by_cases he : x = y
    · exact mem_iUnion.mpr ⟨0, Or.inl (by simpa [he] using hε)⟩
    · obtain ⟨i, hi⟩ := Function.ne_iff.mp he
      exact mem_iUnion.mpr ⟨i + 1, Or.inr fun h ↦ hi (initial_eq_iff.mp h i (by omega))⟩
  have hmono : Monotone S := by
    intro n m hnm p hp
    exact hp.imp_right fun h he ↦ h (initial_eq_iff.mpr fun i hi ↦
      initial_eq_iff.mp he i (hi.trans_le hnm))
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_cover S ho hc hmono.directed_le
  exact ⟨n, fun x y he ↦ (hn (mem_univ (x, y))).resolve_right fun h ↦ h he⟩

/-- The outer sets refine any open cover once the prefixes are sufficiently long. -/
theorem outer_refines [CompactSpace X] [MetrizableSpace X] (hq : Continuous q)
    {W : Set (Set X)} (ho : ∀ w ∈ W, IsOpen w) (hc : ⋃₀ W = univ) :
    ∃ k, ∀ i, ∃ w ∈ W, outer q k i ⊆ w := by
  let := TopologicalSpace.metrizableSpaceMetric X
  obtain ⟨δ, hδ, hl⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun w : W ↦ ho _ w.property) (by simpa [sUnion_eq_iUnion] using hc.ge)
  obtain ⟨k, hk⟩ := small_prefix hq (half_pos hδ)
  refine ⟨k, fun i ↦ ?_⟩
  obtain ⟨x, hx⟩ := initial_surjective k i
  obtain ⟨w, hw⟩ := hl (q x) (mem_univ _)
  refine ⟨w, w.property, fun z hz ↦ hw ?_⟩
  obtain ⟨y, rfl, a, b, ha, hb, hab⟩ := hz
  change q a = q b at hab
  apply Metric.mem_ball.mpr
  refine (dist_triangle (q y) (q b) (q x)).trans_lt ?_
  have h₁ := hk y b hb.symm
  have h₂ := hk a x (ha.trans hx.symm)
  rw [hab] at h₂
  linarith

theorem star_cofinal [CompactSpace X] [MetrizableSpace X]
    (hq : Continuous q) (hs : Function.Surjective q) : Cofinal (star q) := by
  refine ⟨star_covers hq hs, fun W ho hc ↦ ?_⟩
  obtain ⟨k, hk⟩ := outer_refines hq ho hc
  refine ⟨k, fun i ↦ ?_⟩
  obtain ⟨w, hw, hsub⟩ := hk i
  exact ⟨w, hw, (star_subset hs k i).trans hsub⟩


omit [TopologicalSpace X] in
private theorem outer_meet {k : ℕ} {i j : Word k}
    (h : (wordDiagram (Function.onFun (· = ·) q)).meet k i j) :
    (outer q k i ∩ outer q k j).Nonempty := by
  obtain ⟨a, hi, hj⟩ := h
  obtain ⟨x, rfl⟩ := initial_surjective k a
  exact ⟨q x, ⟨x, rfl, hi⟩, x, rfl, hj⟩

omit [TopologicalSpace X] in
private theorem inside_iff {k l : ℕ} {i : Word k} {j : Word l} :
    (wordDiagram (Function.onFun (· = ·) q)).inside k l i j ↔
      outer q k i ⊆ star q l j := by
  constructor
  · rintro h _ ⟨x, rfl, hi⟩ y hy
    exact h (initial k x) (initial l y) hi ⟨x, y, rfl, rfl, hy.symm⟩
  · rintro h a b hi ⟨x, y, rfl, rfl, he⟩
    exact h (show q x ∈ outer q k i from ⟨x, rfl, hi⟩) y (Eq.symm he)

/-- The coloring rule can be read from related prefixes alone. -/
theorem word_fits_iff [CompactSpace X] [MetrizableSpace X]
    (hq : Continuous q) (hs : Function.Surjective q) {L : Type} (d : ℕ → ℕ)
    (label : ∀ n, Word (d n) → L) :
    (wordDiagram (Function.onFun (· = ·) q)).Fits d label ↔
      (diagram (star q)).Fits d label := by
  constructor
  · intro h
    refine h.transfer fun k ↦ ⟨k, id, ?_, ?_⟩
    · rintro i j ⟨z, hi, hj⟩
      obtain ⟨x, rfl⟩ := hs z
      exact ⟨initial k x, hi x rfl, hj x rfl⟩
    · exact fun i _ _ h ↦ (star_subset hs k i).trans (inside_iff.mp h)
  · intro h
    apply h.transfer
    intro k
    have hc : ⋃₀ range (star q k) = univ := by
      refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨i, hi⟩ := ((star_covers hq hs) k).2 z
      exact mem_sUnion.mpr ⟨_, mem_range_self i, hi⟩
    obtain ⟨l, hl⟩ := outer_refines hq
      (by rintro _ ⟨i, rfl⟩; exact ((star_covers hq hs) k).1 i) hc
    have aux (i : Word l) : ∃ j, outer q l i ⊆ star q k j := by
      obtain ⟨_, ⟨j, rfl⟩, hsub⟩ := hl i
      exact ⟨j, hsub⟩
    choose p hp using aux
    refine ⟨l, p, ?_, fun i _ _ hsub ↦ inside_iff.mpr ((hp i).trans hsub)⟩
    intro i j hij
    obtain ⟨z, hi, hj⟩ := outer_meet hij
    exact ⟨z, hp i hi, hp j hj⟩

/-- The stream relation of a compact metrizable image detects both covering properties. -/
theorem word_tests [CompactSpace X] [MetrizableSpace X]
    (hq : Continuous q) (hs : Function.Surjective q) :
    (IsWeaklyInfiniteDimensional X ↔ (wordDiagram (Function.onFun (· = ·) q)).Binary) ∧
    (IsCSpace X ↔ (wordDiagram (Function.onFun (· = ·) q)).Full) := by
  rw [weak_iff_binary (star_cofinal hq hs), propertyC_iff_full (star_cofinal hq hs)]
  exact ⟨forall_congr' fun d ↦ forall_congr' fun l ↦ (word_fits_iff hq hs d l).symm,
    forall_congr' fun d ↦ (word_fits_iff hq hs d _).symm⟩

end Words

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_010
