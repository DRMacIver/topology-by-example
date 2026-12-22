/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.MetricSpace.Defs
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Sets.VietorisTopology
import Mathlib.Analysis.Normed.Group.Quotient
import Mathlib.Analysis.Normed.Order.Lattice
import Mathlib.Order.CompletePartialOrder
import Mathlib.Topology.Algebra.ProperAction.Basic
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Topology.MetricSpace.Closeds
import TopologyByExample.Theorems.Consolidated.WeakDimension
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer064
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer067
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer070
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer071
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Resolved.RecentProgress3Part1Part02

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer072`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0336/Charts.lean
section _Consolidated_001

/-!
# Two small sheets over neighborhoods in a single coordinate

Local separation gives two disjoint balls about a fiber. On preimages
of a sufficiently fine coordinate cover the resulting two labels are
characterized, up to exchange, by a fixed distance threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

variable {X : Type} [MetricSpace X]

/-- Two points have the same label precisely when their distance is small. -/
def Labels (ρ : ℝ) (D : Set X) (g : X → Bool) : Prop :=
  ∀ x ∈ D, ∀ y ∈ D, g x = g y ↔ dist x y < ρ / 2

/-- A change of labeling is either the identity or a swap. -/
theorem Labels.change {ρ : ℝ} {D : Set X} {g k : X → Bool}
    (hg : Labels ρ D g) (hk : Labels ρ D k) :
    ∃ b : Bool, ∀ x ∈ D, g x = (k x ^^ b) := by
  rcases D.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨false, by simp⟩
  refine ⟨k x ^^ g x, ?_⟩
  intro y hy
  have eq := (hg x hx y hy).trans (hk x hx y hy).symm
  revert eq
  cases g x <;> cases g y <;> cases k x <;> cases k y <;> decide

theorem Labels.restrict {ρ : ℝ} {D E : Set X} {g : X → Bool}
    (hg : Labels ρ D g) (hs : E ⊆ D) : Labels ρ E g :=
  fun x hx y hy => hg x (hs hx) y (hs hy)

private theorem two_balls {a b : X} {ρ : ℝ} (hd : ρ ≤ dist a b) :
    ∃ g : X → Bool, ContinuousOn g (ball a (ρ / 5) ∪ ball b (ρ / 5)) ∧
      Labels ρ (ball a (ρ / 5) ∪ ball b (ρ / 5)) g := by
  classical
  let A := ball a (ρ / 5)
  let B := ball b (ρ / 5)
  let g (x : X) := if x ∈ A then true else false
  have left (x) (hx : x ∈ A) : g x = true := ite_eq_left hx
  have right (x) (hx : x ∈ B) : g x = false := by
    apply ite_eq_right
    intro hx'
    linarith [mem_ball.mp hx, mem_ball.mp hx', dist_triangle_left a b x,
      (dist_nonneg : 0 ≤ dist x a)]
  have same (z x y : X) (hx : dist x z < ρ / 5) (hy : dist y z < ρ / 5) :
      dist x y < ρ / 2 := by
    linarith [dist_triangle_right x y z, (dist_nonneg : 0 ≤ dist x z)]
  have far (x y : X) (hx : x ∈ A) (hy : y ∈ B) : ρ / 2 ≤ dist x y := by
    linarith [mem_ball.mp hx, mem_ball.mp hy, dist_triangle_left a b x,
      dist_triangle_right x b y, dist_comm b y, (dist_nonneg : 0 ≤ dist x a)]
  refine ⟨g, continuousOn_of_locally_continuousOn ?_, ?_⟩
  · rintro x (hx | hx)
    · exact ⟨A, isOpen_ball, hx, (continuousOn_const (c := true)).congr
        fun y hy => left y hy.2⟩
    · exact ⟨B, isOpen_ball, hx, (continuousOn_const (c := false)).congr
        fun y hy => right y hy.2⟩
  · rintro x (hx | hx) y (hy | hy)
    · simp only [left x hx, left y hy, same a x y (mem_ball.mp hx) (mem_ball.mp hy)]
    · simp [left x hx, right y hy, (far x y hx hy).not_gt]
    · rw [dist_comm]
      simp [right x hx, left y hy, (far y x hy hx).not_gt]
    · simp only [right x hx, right y hy, same b x y (mem_ball.mp hx) (mem_ball.mp hy)]

variable [CompactSpace X] {v : Scalar} {f : X → Sol v} {K : Set (Sol v)}

/-- A single coordinate suffices to locate all the sheet charts. -/
theorem charts (hf : Continuous f) (h : IsExactlyKToOne 2 f) (hk : Reduced f K)
    {ρ : ℝ} (hr : 0 < ρ) (hg : ∀ z ∈ K, Gap f ρ z) :
    ∃ n : ℕ, ∀ z : Circ, ∃ (U : Set Circ) (g : X → Bool), IsOpen U ∧ z ∈ U ∧
      ContinuousOn g ((f ⁻¹' K) ∩ (coord v n ∘ f) ⁻¹' U) ∧
      Labels ρ ((f ⁻¹' K) ∩ (coord v n ∘ f) ⁻¹' U) g := by
  have aux (y : Sol v) : ∃ (V : Set (Sol v)) (g : X → Bool), IsOpen V ∧ y ∈ V ∧
      ContinuousOn g (f ⁻¹' (K ∩ V)) ∧ Labels ρ (f ⁻¹' (K ∩ V)) g := by
    by_cases hy : y ∈ K
    · obtain ⟨a, b, hne, ha, hb, hab⟩ := pair h y
      obtain ⟨g, hc, hl⟩ := two_balls (hg y hy a b ha hb hne)
      let O := ball a (ρ / 5) ∪ ball b (ρ / 5)
      let V := (f '' Oᶜ)ᶜ
      have ho : IsOpen O := isOpen_ball.union isOpen_ball
      have hv : y ∈ V := by
        rintro ⟨x, hx, hxy⟩
        rcases hab x hxy with rfl | rfl
        · exact hx (.inl (mem_ball_self (by positivity)))
        · exact hx (.inr (mem_ball_self (by positivity)))
      have hs : f ⁻¹' (K ∩ V) ⊆ O :=
        fun x hx => Classical.byContradiction fun hno => hx.2 ⟨x, hno, rfl⟩
      exact ⟨V, g, (hf.isClosedMap _ ho.isClosed_compl).isOpen_compl, hv,
        hc.mono hs, hl.restrict hs⟩
    · refine ⟨Kᶜ, fun _ => false, hk.closed.isOpen_compl, hy, continuousOn_const, ?_⟩
      exact fun _ hx => (hx.2 hx.1).elim
  choose V g ho hy hc hl using aux
  obtain ⟨n, U, hu, hcov, hs⟩ := projection_cover v V ho
    (eq_univ_of_forall fun y => mem_iUnion.mpr ⟨y, hy y⟩)
  refine ⟨n, ?_⟩
  intro z
  obtain ⟨y, hz⟩ := mem_iUnion.mp (show z ∈ ⋃ i, U i from hcov ▸ mem_univ _)
  have sub : (f ⁻¹' K) ∩ (coord v n ∘ f) ⁻¹' U y ⊆ f ⁻¹' (K ∩ V y) :=
    fun _ hx => ⟨hx.1, hs y hx.2⟩
  exact ⟨U y, g y, hu y, hz, (hc y).mono sub, (hl y).restrict sub⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end

end _Consolidated_001

-- Source: TbeOp0336/Lift.lean
section _Consolidated_002

/-!
# The first projection has no real lift

Following Lemma 1 of Heath's 1996 paper, the first projection cannot lift
because a lift descends to some finite coordinate. For the tree-cover
definition, integer labels on the nerve let local inverse branches agree.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua TbeOp0502

private theorem tree_lift {Y : Type} [TopologicalSpace Y] (ht : IsTreeLikeContinuum Y)
    (F : C(Y, Circ)) : ∃ g : C(Y, ℝ), ∀ x, p (g x) = F x := by
  classical
  let := ht.1.1.2.1
  let W (r : ℝ) := F ⁻¹' (p '' Ioo r (r + 1))
  have ho (r : ℝ) : IsOpen (W r) :=
    F.continuous.isOpen_preimage _ (QuotientAddGroup.isOpenMap_coe _ isOpen_Ioo)
  have hc : univ ⊆ ⋃ r, W r := by
    intro x _
    obtain ⟨a, _, ha⟩ := AddCircle.eq_coe_Ico (F x)
    exact mem_iUnion.mpr ⟨a - 1/2, a, ⟨by linarith, by linarith⟩, ha⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover W ho hc
  let z (j : Fin s.card) : ℝ := (s.equivFin.symm j).val
  have hs' : ⋃ j, W (z j) = univ := by
    refine eq_univ_of_forall fun y => ?_
    obtain ⟨r, hr, hyr⟩ := mem_iUnion₂.mp (hs (mem_univ y))
    refine mem_iUnion.mpr ⟨s.equivFin ⟨r, hr⟩, ?_⟩
    simpa only [z, Equiv.symm_apply_apply] using hyr
  obtain ⟨m, U, hm, hu, hcov, _, hp, he⟩ := ht.2 _ _ (fun j => ho (z j)) hs'
  choose a ha using fun i => (hu i).2.2
  let b (i : Fin m) := z (a i)
  let L (i : Fin m) (x : Y) := (AddCircle.equivIco 2 (b i) (F x)).val
  have proj (i) (x) : p (L i x) = F x := AddCircle.coe_equivIco
  have branch (i) (x) (hx : x ∈ U i) : L i x ∈ Ioo (b i) (b i + 1) := by
    obtain ⟨t, ht', et⟩ := ha i hx
    change t ∈ Ioo (b i) (b i + 1) at ht'
    change (t : Circ) = F x at et
    have hlt : t ∈ Ico (b i) (b i + 2) := ⟨ht'.1.le, by linarith [ht'.2]⟩
    simpa only [L, ← et, AddCircle.equivIco_coe_eq hlt] using ht'
  let G (i : Fin m) (k : ℤ) (x : Y) := L i x + k * 2
  have proj' (i k x) : p (G i k x) = F x := by
    have hz : p (k * 2) = 0 :=
      (AddCircle.coe_eq_zero_iff _).mpr ⟨k, zsmul_eq_mul ..⟩
    exact (AddCircle.coe_add ..).trans (by rw [show ((L i x : ℝ) : Circ) = _ from proj i x,
      show ((k * 2 : ℝ) : Circ) = _ from hz, add_zero])
  let R (i j : Fin m) (k l : ℤ) := ∀ x ∈ U i ∩ U j, G i k x = G j l x
  have step' (i j) (hh : (U i ∩ U j).Nonempty) (k : ℤ) : ∃ l, R i j k l := by
    obtain ⟨x, hxi, hxj⟩ := hh
    have hz : p (G i k x - L j x) = 0 := (AddCircle.coe_sub ..).trans
      (sub_eq_zero.mpr ((proj' ..).trans (proj ..).symm))
    obtain ⟨l, hl⟩ := (AddCircle.coe_eq_zero_iff _).mp hz
    rw [zsmul_eq_mul] at hl
    refine ⟨l, ?_⟩
    rintro y ⟨hyi, hyj⟩
    apply two_gap ((proj' ..).trans (proj' ..).symm)
    unfold G at *
    obtain ⟨h1, h2⟩ := branch _ _ hxi
    obtain ⟨h3, h4⟩ := branch _ _ hxj
    obtain ⟨h5, h6⟩ := branch _ _ hyi
    obtain ⟨h7, h8⟩ := branch _ _ hyj
    rw [abs_lt]
    constructor <;> linarith
  obtain ⟨w, hw⟩ := TbeOp0250.Nerve.label R
    (fun _ _ _ _ h x hx => (h x ⟨hx.2, hx.1⟩).symm) step' hm hp he
  choose j hj using fun x => mem_iUnion.mp (show x ∈ ⋃ i, U i from hcov ▸ mem_univ _)
  let g (x : Y) := G (j x) (w (j x)) x
  refine ⟨⟨g, continuous_iff_continuousAt.mpr ?_⟩, fun x => proj' ..⟩
  intro x
  let i := j x
  have hne : F x ≠ p (b i) := by
    intro ex
    obtain ⟨h1, h2⟩ := branch i x (hj x)
    exact h1.ne' (two_gap ((proj i x).trans ex) (by rw [abs_lt]; constructor <;> linarith))
  have hg : ContinuousAt (G i (w i)) x :=
    ((continuous_subtypeVal.continuousAt.comp
      ((AddCircle.continuousAt_equivIco 2 (b i) hne).comp
        F.continuous.continuousAt))).add continuousAt_const
  apply hg.congr_of_eventuallyEq
  filter_upwards [(hu i).1.mem_nhds (hj x)] with y hy
  by_cases h : j y = i
  · simp only [g, h]
  exact hw _ _ h ⟨y, hj y, hy⟩ y ⟨hj y, hy⟩

variable (v : Scalar)

private theorem growth (n : ℕ) : v.u^[n] 0 + 2 ≤ v.u^[n] 2 := by
  suffices ∃ k : ℕ, 0 < k ∧ v.u^[n] 2 = 2 * (k : ℝ) + v.u^[n] 0 by
    obtain ⟨k, hk, he⟩ := this
    have h : 1 ≤ (k : ℝ) := by exact_mod_cast hk
    linarith
  induction n with
  | zero => exact ⟨1, by decide, by simp⟩
  | succ n ih =>
    obtain ⟨k, hk, he⟩ := ih
    refine ⟨2 * k, by omega, ?_⟩
    have hp := v.period (k : ℤ) (v.u^[n] 0)
    push_cast at hp ⊢
    rw [iterate_succ_apply', iterate_succ_apply', he, hp]
    ring

private theorem essential (n : ℕ) (g : C(Circ, ℝ))
    (he : ∀ y, p (g y) = (bond v : Circ → Circ)^[n] y) : False := by
  let d (t : ℝ) := g (p t) - v.u^[n] t
  have hd : Continuous d := (g.continuous.comp cp).sub (v.cont.iterate n)
  have hp (t) : p (d t) = 0 :=
    (AddCircle.coe_sub ..).trans (sub_eq_zero.mpr ((he _).trans (iter_coe v t n)))
  have ht : d 2 ≤ d 0 - 1 := by
    have e : p 2 = p 0 := by simp [p]
    unfold d
    rw [e]
    linarith [growth v n]
  obtain ⟨t, _, et⟩ := isPreconnected_univ.intermediate_value (mem_univ 2) (mem_univ 0)
    hd.continuousOn (show d 0 - 1 ∈ Icc (d 2) (d 0) from ⟨ht, by linarith⟩)
  have := two_gap ((hp t).trans (hp 0).symm) (by rw [abs_lt]; constructor <;> linarith)
  linarith

/-- The first projection is essential, excluding a cover refinement with tree nerve. -/
theorem not_tree : ¬ IsTreeLikeContinuum (Sol v) := by
  intro ht
  obtain ⟨g, hg⟩ := tree_lift ht (coord v 0)
  let W (r : ℝ) := g ⁻¹' Ioo (r - 1) (r + 1)
  have ho (r) : IsOpen (W r) := isOpen_Ioo.preimage g.continuous
  have hc : ⋃ r, W r = univ := eq_univ_of_forall fun x =>
    mem_iUnion.mpr ⟨g x, by change g x ∈ Ioo _ _; exact ⟨by linarith, by linarith⟩⟩
  obtain ⟨n, V, _, hcov, hs⟩ := projection_cover v W ho hc
  have factor : FactorsThrough g (coord v n) := by
    intro x y hxy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show coord v n x ∈ ⋃ i, V i from hcov ▸ mem_univ _)
    have hx : g x ∈ Ioo (i - 1) (i + 1) := hs i hi
    have hy : g y ∈ Ioo (i - 1) (i + 1) :=
      hs i (show coord v n y ∈ V i from hxy ▸ hi)
    apply two_gap
    · rw [hg, hg, ← iter_coord v 0 n, ← iter_coord v 0 n y, zero_add, hxy]
    · rw [abs_lt]
      constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]
  have hq := (coord v n).continuous.isClosedMap.isQuotientMap
    (coord v n).continuous (onto v n)
  apply essential v n (hq.lift g factor)
  intro y
  obtain ⟨x, rfl⟩ := onto v n y
  have e : hq.lift g factor (coord v n x) = g x :=
    DFunLike.congr_fun (hq.lift_comp g factor) x
  rw [e, hg]
  simpa using (iter_coord v 0 n x).symm

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end

end _Consolidated_002

-- Source: TbeOp0336/Nested.lean
section _Consolidated_003

/-!
# Nesting subcontinua in the even-degree circle limit

A compact connected set omitting a point of a circle lifts to a compact interval
of the line. Applying the scalar bending estimate to two intersecting such lifts
rules out incomparability of subcontinua in the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open TreeLike SequentialInverseLimit TbeOp0502

private theorem short {A : Set ℝ} (ha : IsPreconnected A) (hne : p '' A ≠ univ) :
    diam A ≤ 2 := by
  refine diam_le_of_forall_dist_le (by norm_num) ?_
  have aux (x : ℝ) (hx : x ∈ A) (y : ℝ) (hy : y ∈ A) : y - x ≤ 2 := by
    by_contra! h
    have ht : Icc x (x + 2) ⊆ A :=
      (Icc_subset_Icc_right (show x + 2 ≤ y by linarith)).trans (ha.Icc_subset hx hy)
    apply hne
    exact univ_subset_iff.mp ((AddCircle.coe_image_Icc_eq (2 : ℝ) x) ▸ image_mono
      (f := p) ht)
  intro x hx y hy
  rw [Real.dist_eq, abs_sub_le_iff]
  exact ⟨aux y hy x hx, aux x hx y hy⟩

/-- Lift a proper connected compact part of the circle through any given real representative. -/
private theorem lift_part {A : Set Circ} (ha : IsCompact A) (hc : IsPreconnected A)
    (hne : A ≠ univ) {t : ℝ} (ht : p t ∈ A) :
    ∃ I : Set ℝ, IsCompact I ∧ IsConnected I ∧ t ∈ I ∧ p '' I = A := by
  obtain ⟨z, hz⟩ := not_forall.mp (mt eq_univ_of_forall hne)
  obtain ⟨a, _, rfl⟩ := AddCircle.eq_coe_Ico z
  let g (x : Circ) : ℝ := (AddCircle.equivIco 2 a x).val
  have hg : ContinuousOn g A := fun x hx =>
    (continuous_subtypeVal.continuousAt.comp
      (AddCircle.continuousAt_equivIco 2 a (ne_of_mem_of_not_mem hx hz))).continuousWithinAt
  let f (x : Circ) := g x - g (p t) + t
  have hf : ContinuousOn f A := (hg.sub continuousOn_const).add continuousOn_const
  refine ⟨f '' A, ha.image_of_continuousOn hf, (show IsConnected A from
    ⟨⟨_, ht⟩, hc⟩).image f hf, ⟨_, ht, by simp [f]⟩, ?_⟩
  have he : p ∘ f = id := by
    funext x
    change p (g x - g (p t) + t) = x
    have hg' (y : Circ) : p (g y) = y := AddCircle.coe_equivIco
    simp only [p, AddCircle.coe_add, AddCircle.coe_sub] at *
    rw [hg', hg', sub_add_cancel]
  rw [image_image, show (fun x => p (f x)) = id from he, image_id]

private theorem misses {a : Circ} {s : Set Circ} (h : a ∉ s) : s ≠ univ :=
  fun e => h (e.symm ▸ mem_univ a)

variable (v : Scalar) {A B : Set (Sol v)}

private theorem late {x : Sol v} (ha : IsCompact A) (hx : x ∉ A) :
    ∃ m, ∀ n ≥ m, coord v n x ∉ coord v n '' A := by
  obtain ⟨m, U, _, hxU, hU⟩ := exists_projection_nhds (X := fun _ => Circ)
    (constSys (bond v)) ha.isClosed.isOpen_compl hx
  refine ⟨m, ?_⟩
  rintro n hmn ⟨y, hy, he⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hmn
  have hh : coord v m y = coord v m x := by
    rw [← iter_coord v m k y, he, iter_coord]
  exact hU (show coord v m y ∈ U from hh.symm ▸ (show coord v m x ∈ U from hxU)) hy

private theorem block {m : ℕ} {x : Sol v} (ha : IsCompact A)
    (hx : coord v m x ∉ coord v m '' A) :
    ∃ ε > 0, ∀ I J : Set ℝ, ∀ δ : ℝ, δ < ε →
      coord v m x ∈ p '' I → p '' J = coord v m '' A →
      ¬ (∀ a ∈ I, ∃ b ∈ J, |a - b| ≤ δ) := by
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp
    (ha.image (coord v m).continuous).isClosed.isOpen_compl _ hx
  refine ⟨ε, hε, ?_⟩
  rintro I J δ hd ⟨a, ha', he⟩ hJ hs
  obtain ⟨b, hb', hdist⟩ := hs a ha'
  suffices p b ∈ ball (coord v m x) ε from
    hb this (hJ ▸ mem_image_of_mem p hb')
  rw [mem_ball, ← he, dist_comm, dist_eq_norm, ← AddCircle.coe_sub]
  exact (QuotientAddGroup.norm_mk_le_norm.trans (Real.norm_eq_abs _).le).trans_lt
    (hdist.trans_lt hd)

private theorem at_iter (m n : ℕ) {I : Set ℝ} (he : p '' I = coord v (m + n) '' A) :
    p '' (v.u^[n] '' I) = coord v m '' A := by
  rw [← image_comp, show p ∘ v.u^[n] = (bond v : Circ → Circ)^[n] ∘ p from
    funext fun x => (iter_coe v x n).symm, image_comp, he, ← image_comp,
    show (bond v : Circ → Circ)^[n] ∘ coord v (m + n) = coord v m from funext (iter_coord v m n)]

/-- Intersecting compact connected subsets are comparable by inclusion. -/
theorem nested : HasNestedSubcontinua (Sol v) := by
  intro A B ha hca hb hcb hi
  by_contra! h
  obtain ⟨x, hxa, hxb⟩ := not_subset.mp h.1
  obtain ⟨y, hyb, hya⟩ := not_subset.mp h.2
  obtain ⟨r, hr⟩ := late v hb hxb
  obtain ⟨s, hs⟩ := late v ha hya
  let m := max r s
  have hx := hr m (le_max_left ..)
  have hy := hs m (le_max_right ..)
  obtain ⟨ε, he, he'⟩ := block v hb hx
  obtain ⟨η, hf, hf'⟩ := block v ha hy
  obtain ⟨δ, hd, hd'⟩ := exists_between (lt_min he hf)
  obtain ⟨n, hn⟩ := v.bends 4 δ (by norm_num) hd
  obtain ⟨z, hza, hzb⟩ := hi
  obtain ⟨t, _, ht⟩ := AddCircle.eq_coe_Ico (coord v (m + n) z)
  have ha' := ha.image (coord v (m + n)).continuous
  have hb' := hb.image (coord v (m + n)).continuous
  obtain ⟨I, ci, hi, ti, ei⟩ := lift_part ha'
    (hca.image _ (coord v (m + n)).continuous.continuousOn)
    (misses (hs (m + n) ((le_max_right r s).trans (Nat.le_add_right m n))))
    (show p t ∈ _ from ⟨z, hza, ht.symm⟩)
  obtain ⟨J, cj, hj, tj, ej⟩ := lift_part hb'
    (hcb.image _ (coord v (m + n)).continuous.continuousOn)
    (misses (hr (m + n) ((le_max_left r s).trans (Nat.le_add_right m n))))
    (show p t ∈ _ from ⟨z, hzb, ht.symm⟩)
  have ia := at_iter v m n ei
  have jb := at_iter v m n ej
  have hc := v.cont.iterate n
  have h1 := short (hi.image _ hc.continuousOn).2 (ia.symm ▸ misses hy)
  have h2 := short (hj.image _ hc.continuousOn).2 (jb.symm ▸ misses hx)
  have bd : diam (v.u^[n] '' (I ∪ J)) ≤ 4 := by
    rw [image_union]
    exact (Bend.spread_bound (ci.image hc) (cj.image hc)
      ⟨_, mem_image_of_mem _ ti, mem_image_of_mem _ tj⟩).trans (by linarith)
  rcases hn I J ci hi cj hj ⟨_, ti, tj⟩ bd with h | h
  · exact he' _ _ _ (lt_min_iff.mp hd').1 (ia.symm ▸ mem_image_of_mem _ hxa) jb h
  · exact hf' _ _ _ (lt_min_iff.mp hd').2 (jb.symm ▸ mem_image_of_mem _ hyb) ia h

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end

end _Consolidated_003

-- Source: TbeOp0502.lean
section _Consolidated_004

/-!
# A hereditarily indecomposable tree-like continuum without the fixed-point property

This gives the negative answer to Rogers's Question 7 (TBE-OP-0502). The result is
the period-one case of P. Minc, *A hereditarily indecomposable tree-like continuum
without the fixed point property*, Trans. Amer. Math. Soc. 352 (2000), Theorem 1.1.

We adapt Minc’s perturbation method and pass to a natural extension.
Here we use a subcontinuum of Lucas Wiman's labelled example in
`TreeLike.PeriodicPointFree`. The perturbation on a dense ray comes from an odd
degree-two lift on the real line. We obtain crooked iterates at all scales by
the Baire theorem and detect nesting of subcontinua through the scaled
interval projections. The itinerary shift on the split fibres prevents fixed
points. The shift of the natural extension is a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

open Opit1GeneralContinuaAlgCp

/-- A hereditarily indecomposable tree-like metric continuum can admit
a fixed-point-free homeomorphism. -/
theorem counterexample : ∃ (X : Type) (_ : TopologicalSpace X),
    IsTreeLikeContinuum X ∧ IsHereditarilyIndecomposable X ∧
      ∃ f : X ≃ₜ X, ∀ x, f x ≠ x := by
  obtain ⟨v⟩ := exists_scalar
  refine ⟨TreeLike.natExt (perturb v), inferInstance,
    TreeLike.treeLike_natExt _ core_treeLike (perturb_surjective v),
    hereditary_perturb v, TreeLike.shift (perturb v), fun x hx => ?_⟩
  exact perturb_no_fixed v (TreeLike.proj (perturb v) 0 x)
    (congrArg (TreeLike.proj (perturb v) 0) hx)

/-- Rogers's Question 7 has a negative answer. -/
theorem not_rogers : ¬ RogersHereditarilyIndecomposableTreeLikeFPP := by
  obtain ⟨X, _, ht, hh, f, hf⟩ := counterexample
  intro h
  obtain ⟨x, hx⟩ := h X ht hh _ f.continuous
  exact hf x hx

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end

end _Consolidated_004

-- Source: TbeOp0696.lean
section _Consolidated_005

/-!
# The fixed-point property for both hyperspaces of a dendroid

R. Cauty, *Sur l'approximation interne des dendroïdes par des arbres* (preprint, 2007),
p. 1, Corollary 1, states both conclusions as applications of the approximation
theorem (Theorem 1). See also R. Mańka, *Results and Problems in Fixed Point
Theory for Tree-Like Continua*, Topology Proceedings 39 (2012), 113–130,
Corollary 3.7 on p. 120.

We use the small retractions proved for TBE-OP-0058 and TBE-OP-0718. On a finite
arc hull, small paths and unions over connected parameter spaces yield the
controlled fillings needed to apply Brouwer's theorem. Pushing compact sets
forward along the small retractions then gives approximate fixed points on
the original hyperspace. Compactness gives a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Metric TopologicalSpace
open TopologyByExample.OpenProblems.ContinuaAndDimension

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0696

open TbeOp0508 TbeOp0718 Family

/-- Taking direct images under small tree retractions gives approximate fixed
points in either hyperspace of the dendroid. -/
theorem dendroid {X : Type} [MetricSpace X] {P : Prop} (hX : IsDendroid X) :
    HasFixedPointProperty (Family X P) := by
  have : CompactSpace X := hX.1.1.2.1
  have : CompactSpace (Family X P) := Family.compact
  intro f hf
  apply fixedPoint_of_approx hf
  intro ε hε
  obtain ⟨T, _, hd⟩ := exists_tree hX (finite_empty : (∅ : Set X).Finite) hε
  let r (x : X) : T.carrier := ⟨T.map x, T.mem x⟩
  have hr : Continuous r := T.map.continuous.subtype_mk _
  let i : T.carrier → X := Subtype.val
  have hi : Continuous i := continuous_subtypeVal
  obtain ⟨A, hA⟩ := tree hX T (push r hr ∘ f ∘ push i hi)
    ((continuous_push hr).comp (hf.comp (continuous_push hi)))
  let B := push i hi A
  have heq : pts B = T.map '' pts (f B) := by
    have he : pts A = r '' pts (f B) := congrArg pts hA.symm
    change i '' pts A = _
    rw [he, image_image]
  refine ⟨B, ?_⟩
  change hausdorffDist (pts B) (pts (f B)) ≤ ε
  rw [heq]
  refine hausdorffDist_le_of_mem_dist hε.le ?_ ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hx, (dist_comm _ _).le.trans (hd x).le⟩
  · exact fun x hx ↦ ⟨_, mem_image_of_mem _ hx, (hd x).le⟩

/-- The hyperspace of subcontinua of a dendroid has the fixed-point property. -/
theorem subcontinua : DendroidSubcontinuaHyperspaceFPP := by
  intro X _ hX
  have : MetrizableSpace X := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  have : CompactSpace X := hX.1.1.2.1
  exact fixedPoint_of_homeomorph (Family.connected X) (dendroid hX)

/-- The full Vietoris hyperspace of a dendroid has the fixed-point property. -/
theorem full : DendroidVietorisHyperspaceFPP := by
  intro X _ hX
  have : MetrizableSpace X := hX.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  have : CompactSpace X := hX.1.1.2.1
  exact fixedPoint_of_homeomorph (Family.all X) (dendroid hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp0696

end

end _Consolidated_005

-- Source: WeakDimension/Thin.lean
section _Consolidated_006

/-!
# Thinning a compactum while preserving failure of a selection problem

Given a sequence of covers without a disjoint selection, use one block to test
each real function in a separating family. On every compact C-subspace, some
level of the function is entirely covered. Thus the remainder has no nontrivial
connected compact C-subspace. If the remainder had property C, the reserved
block would complete a selection on the original space.

For property C we use the compact-subspace conclusion of Theorem 7.8 in
Fedorchuk, *Weakly infinite-dimensional spaces* (2007). The same argument for
binary covers gives a reduction to zero-dimensional fibers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

open RecentProgress3Part1


variable {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X]

/-- Restrict one infinite block to a closed set on which it still has no solution.
Every compact set that solves the other blocks meets this closed set in a totally
disconnected set. -/
theorem thin_covers {ι : ℕ → Type} {U : ∀ n, ι n → Set X} (hu : Rows U) (hn : ¬ Screens U) :
    ∃ S : Set X, IsClosed S ∧
      ¬ Screens (fun n i ↦ (Subtype.val : S → X) ⁻¹' U (Nat.pair 0 n) i) ∧
      ∀ K : Set X, IsCompact K →
        (∀ r, Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U (Nat.pair (r + 1) n) i)) →
        IsTotallyDisconnected (S ∩ K) := by
  obtain ⟨t, ht, hsep⟩ := exists_separators X
  let e := Nat.pairEquiv
  let B (r n : ℕ) := U (e (r, n))
  choose W ho hd hc using fun r ↦
    select_compact_levels (U := B (r + 1)) (fun n ↦ hu _) (ht r)
  let S := (⋃ r, ⋃ n, ⋃ i, W r n i)ᶜ
  have hs : IsClosed S := (isOpen_iUnion fun r ↦ isOpen_iUnion fun n ↦
    isOpen_iUnion fun i ↦ (ho r n i).1).isClosed_compl
  refine ⟨S, hs, ?_, ?_⟩
  swap
  · intro K hk hK T hT hconn a ha b hb
    by_contra hne
    obtain ⟨r, h₀, h₁⟩ := hsep a b hne
    obtain ⟨c, hcc, hlev⟩ := hc r K hk (hK r)
    obtain ⟨x, hx, he⟩ := hconn.intermediate_value ha hb (ht r).continuousOn
      (show c ∈ Icc (t r a) (t r b) by rwa [h₀, h₁])
    obtain ⟨n, i, hi⟩ := hlev x (hT hx).2 he
    exact (hT hx).1 (mem_iUnion.mpr ⟨r, mem_iUnion₂.mpr ⟨n, i, hi⟩⟩)
  intro hS
  apply hn
  obtain ⟨V, hv, hvd, hcov⟩ := ambient_selections (S := S) (U := B 0) (fun n ↦ hu _) hS
  let Z : ∀ p : ℕ × ℕ, ι (e p) → Set X := fun
    | (0, n) => V n
    | (r + 1, n) => W r n
  refine ⟨Equiv.piCongrLeft (fun n ↦ ι n → Set X) e Z, ?_, ?_, fun x ↦ ?_⟩
  · intro n
    obtain ⟨⟨r, j⟩, rfl⟩ := e.surjective n
    rw [Equiv.piCongrLeft_apply_apply]
    cases r
    · exact hv j
    · exact ho _ j
  · intro n
    obtain ⟨⟨r, j⟩, rfl⟩ := e.surjective n
    rw [Equiv.piCongrLeft_apply_apply]
    cases r
    · exact hvd j
    · exact hd _ j
  · by_cases hx : x ∈ S
    · obtain ⟨n, i, hi⟩ := hcov x hx
      refine ⟨e (0, n), i, ?_⟩
      rw [Equiv.piCongrLeft_apply_apply]
      exact hi
    · obtain ⟨r, hr⟩ := mem_iUnion.mp (not_not.mp hx)
      obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp hr
      refine ⟨e (r + 1, n), i, ?_⟩
      rw [Equiv.piCongrLeft_apply_apply]
      exact hi

/-- Extract a closed subspace still without property C in which every compact
C-subspace is totally disconnected. -/
theorem exists_nonC_remainder (hn : ¬ IsCSpace X) :
    ∃ S : Set X, IsClosed S ∧ ¬ IsCSpace S ∧
      ∀ K : Set X, K ⊆ S → IsCompact K → IsCSpace K → IsTotallyDisconnected K := by
  by_contra h
  apply hn
  apply propertyC_of_screens
  intro ι U hu
  by_contra hbad
  obtain ⟨S, hs, hS, ht⟩ := thin_covers hu hbad
  have localC (K : Set X) (hK : IsCSpace K) (r : ℕ) :
      Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U (Nat.pair r n) i) :=
    screens_of_propertyC hK fun n ↦
      ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩
  refine h ⟨S, hs, fun hc ↦ hS (localC _ hc 0), fun K hsub hk hK ↦ ?_⟩
  simpa only [inter_eq_self_of_subset_right hsub] using ht K hk (fun r ↦ localC _ hK (r + 1))

/-- In a strongly infinite-dimensional compactum there is a closed strongly
infinite-dimensional subspace meeting each weakly infinite-dimensional compact
subset of the original space in a totally disconnected set. -/
theorem exists_strong_remainder (hn : ¬ IsWeaklyInfiniteDimensional X) :
    ∃ S : Set X, IsClosed S ∧ ¬ IsWeaklyInfiniteDimensional S ∧
      ∀ K : Set X, IsCompact K → IsWeaklyInfiniteDimensional K →
        IsTotallyDisconnected (S ∩ K) := by
  by_contra h
  apply hn
  apply weak_iff_binary_screens.mpr
  intro U hu
  by_contra hbad
  obtain ⟨S, hs, hS, ht⟩ := thin_covers hu hbad
  have localW (K : Set X) (hK : IsWeaklyInfiniteDimensional K) (r : ℕ) :
      Screens (fun n i ↦ (Subtype.val : K → X) ⁻¹' U (Nat.pair r n) i) :=
    binary_screens_of_weak hK fun n ↦
      ⟨fun i ↦ ((hu _).1 i).preimage continuous_subtypeVal, fun x ↦ (hu _).2 x.val⟩
  exact h ⟨S, hs, fun hw ↦ hS (localW _ hw 0), fun K hk hK ↦
    ht K hk (fun r ↦ localW _ hK (r + 1))⟩

/-- A negative answer to TBE-OP-0091 supplies the compactum in TBE-OP-0490. -/
theorem tbe_op_0490_of_not_0091 (h : ¬ WeaklyInfiniteDimCompactMetricIsCSpace) :
    ContinuaAndDimension.WeaklyInfiniteDimCompactumNoOneDimSubcompactum := by
  by_contra hn
  apply h
  intro X _ _ _ hw
  by_contra hc
  obtain ⟨S, hs, hbad, ht⟩ := exists_nonC_remainder hc
  exact hn (tbe_op_0490_of_no_C_pieces hw hs hbad ht)

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_006
