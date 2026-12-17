/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.Dimension.Basic
public import Mathlib.LinearAlgebra.Quotient.Defs
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0172

/-!
# Independent circle maps of arbitrary finite multiplicity

For each finite index set, project the same tower onto a complete graph containing
one distinguished triangle for each index. A relation among the resulting circle
maps has zero increment around each triangle, forcing every coefficient to vanish.

The increment argument adapts the two-cycle proof in TbeOp0172, written by Codex
under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Real

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172.CircleRank

variable {ι : Type} [Fintype ι]

namespace Test

/-- A complete graph containing a triangle for each index. -/
def graph (ι : Type) [Fintype ι] : Graph where
  V := Option (ι × Fin 3)
  finite := inferInstance
  nonempty := inferInstance
  adj _ _ := True
  refl _ := trivial
  symm _ := trivial
  conn _ h x y := h x y trivial

/-- One vertex of a distinguished triangle. -/
def node (b : ι) (i : Fin 3) : (graph ι).V := some (b, i)

/-- The forward edges on the given cycle. -/
def forward (b : ι) (i j : (graph ι).V) : Prop :=
  ∃ k : Fin 3, i = node b k ∧ j = node b (k + 1)

theorem forward_iff (b c : ι) (i : Fin 3) :
    forward b (node c i) (node c (i + 1)) ↔ b = c := by
  constructor
  · rintro ⟨k, h, -⟩
    exact (congrArg Prod.fst (Option.some.inj h)).symm
  · rintro rfl
    exact ⟨i, rfl, rfl⟩

theorem not_backward (b c : ι) (i : Fin 3) :
    ¬forward b (node c (i + 1)) (node c i) := by
  rintro ⟨k, h, h'⟩
  have h₁ : i + 1 = k := congrArg Prod.snd (Option.some.inj h)
  have h₂ : i = k + 1 := congrArg Prod.snd (Option.some.inj h')
  exact (show ∀ i : Fin 3, i ≠ (i + 1) + 1 from by decide) i (by rwa [h₁])

theorem node_ne_next (c : ι) (i : Fin 3) : node c i ≠ node c (i + 1) :=
  fun h ↦ (show ∀ i : Fin 3, i ≠ i + 1 from by decide) i (congrArg Prod.snd (Option.some.inj h))

end Test

variable {T : Tower} (C : CoverTower T) {n : ℕ} (f : CEpi (T.obj n) (Test.graph ι))

/-- On every edge directed forwards around a cycle the difference has fixed value. -/
def Increment (c : ι) (v : C.seq.Point → ℝ) (d : ℝ) : Prop :=
  ∀ i : Fin 3, ∀ x ∈ C.sheet f (Test.node c i), ∀ y ∈ C.sheet f (Test.node c (i + 1)),
    C.seq.Adj x y → v y - v x = d

theorem increment_nonpos {c : ι} {v : C.seq.Point → ℝ} {d : ℝ} (hv : Continuous v)
    (he : ∀ x, Circle.exp (v x) = 1)
    (hs : ∀ x y, C.seq.Adj x y → C.label f x = C.label f y → v x = v y)
    (hd : Increment C f c v d) : d ≤ 0 := by
  let U := fun i ↦ C.sheet f (Test.node c i)
  have hc : IsClosed (⋃ i, U i) :=
    isClosed_iUnion_of_finite fun _ ↦ (C.sheet_clopen f _).isClosed
  have hn : (⋃ i, U i).Nonempty :=
    (C.sheet_nonempty f (Test.node c 0)).mono (subset_iUnion U 0)
  obtain ⟨w, hw, hm⟩ := hc.isCompact.exists_isMaxOn hn hv.continuousOn
  obtain ⟨i, hi⟩ := mem_iUnion.mp hw
  have ha : (Test.graph ι).adj (Test.node c i) (Test.node c (i + 1)) :=
    trivial
  have hstable (x : C.seq.Point) (hx : x ∈ U i) (y : C.seq.Point) (hy : y ∈ U i)
      (hxy : C.seq.Adj x y) : v x = v w ↔ v y = v w := by
    change C.label f x = Test.node c i at hx
    change C.label f y = Test.node c i at hy
    rw [hs x y hxy (hx.trans hy.symm)]
  obtain ⟨x, hx, hxw, y, hy, hxy⟩ := C.sheet_hit f ha (angle_clopen hv he (v w))
    ⟨w, hi, rfl⟩ hstable
  change v x = v w at hxw
  rw [← hd i x hx y hy hxy, hxw, sub_nonpos]
  exact hm (mem_iUnion.mpr ⟨i + 1, hy⟩)

theorem increment_zero {c : ι} {v : C.seq.Point → ℝ} {d : ℝ} (hv : Continuous v)
    (he : ∀ x, Circle.exp (v x) = 1)
    (hs : ∀ x y, C.seq.Adj x y → C.label f x = C.label f y → v x = v y)
    (hd : Increment C f c v d) : d = 0 := by
  refine le_antisymm (increment_nonpos C f hv he hs hd) ?_
  apply neg_nonpos.mp
  refine increment_nonpos C f (c := c) (v := fun x ↦ -v x) hv.neg
    (fun x ↦ by simp [Circle.exp_neg, he x]) (fun x y h k ↦ congrArg Neg.neg (hs x y h k)) ?_
  intro i x hx y hy h
  rw [← hd i x hx y hy h]
  ring

variable {X : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
  (hT : T.Generic) (q : C.seq.Point → X) (hq : IsQuotientMap q)
  (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)

include hT hq he in
/-- A circle map recording a full turn on every forward edge of one cycle. -/
theorem cycle_map [DecidableEq ι] (b : ι) :
    ∃ (u : C.seq.Point → ℝ) (g : X → Circle), Continuous u ∧ Continuous g ∧
      (∀ x, g (q x) = Circle.exp (u x)) ∧
      (∀ x y, C.seq.Adj x y → C.label f x = C.label f y → u x = u y) ∧
      ∀ c, Increment C f c u (if b = c then -(2 * π) else 0) := by
  classical
  obtain ⟨u, g, hu, hg, hue, hs, hd⟩ := C.edge_angles f q hT hq he (Test.forward b)
  refine ⟨u, g, hu, hg, hue, hs, ?_⟩
  intro c i x hx y hy h
  change C.label f x = Test.node c i at hx
  change C.label f y = Test.node c (i + 1) at hy
  have hn : C.label f x ≠ C.label f y := by rw [hx, hy]; exact Test.node_ne_next _ _
  have h' : C.seq.Adj y x := fun n ↦ (C.seq.obj n).symm (h n)
  rw [hd y x h' hn.symm, hd x y h hn, hx, hy]
  by_cases hbc : b = c <;> simp [Test.not_backward, Test.forward_iff, hbc]

private theorem exp_sum (v : ι → ℝ) :
    Circle.exp (∑ i, v i) = ∏ i, Circle.exp (v i) := by
  classical
  suffices ∀ s : Finset ι, Circle.exp (∑ i ∈ s, v i) = ∏ i ∈ s, Circle.exp (v i) from
    this Finset.univ
  intro s
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi, Circle.exp_add, ih, Finset.prod_insert hi]

include hT hq he in
/-- Every finite number of integral circle classes can be chosen independently on the
same adjacency quotient. Independence is taken modulo exponentials of continuous lifts. -/
theorem exists_independent (h0 : Subsingleton (T.obj 0).V) :
    ∃ g : ι → X → Circle, (∀ i, Continuous (g i)) ∧
      ∀ a : ι → ℤ, ∀ F : X → ℝ, Continuous F →
        (∀ x, Circle.exp (F x) = ∏ i, g i x ^ a i) → ∀ i, a i = 0 := by
  classical
  obtain ⟨m, ⟨φ⟩⟩ := Tower.test_graph hT h0 (Test.graph ι)
  choose u g hu hg hue hus hud using cycle_map C φ hT q hq he
  refine ⟨g, hg, ?_⟩
  intro a F hF hfe c
  let z (x : C.seq.Point) := F (q x) - ∑ b, a b • u b x
  have hz : Continuous z := (hF.comp hq.continuous).sub
    (continuous_finsetSum _ fun b _ ↦ (hu b).const_smul (a b))
  have hez (x : C.seq.Point) : Circle.exp (z x) = 1 := by
    simp only [z, Circle.exp_sub, hfe, hue, exp_sum, Circle.exp_zsmul, div_self']
  have hzs (x y : C.seq.Point) (hxy : C.seq.Adj x y) (hl : C.label φ x = C.label φ y) :
      z x = z y := by
    simp only [z, (he x y).mpr hxy, fun b ↦ hus b x y hxy hl]
  have hzd : (∑ b, a b • (if b = c then -(2 * π) else 0 : ℝ)) = 0 := by
    apply neg_eq_zero.mp
    apply increment_zero C φ (c := c) hz hez hzs
    intro i x hx y hy hxy
    simp only [z, (he x y).mpr hxy, sub_sub_sub_cancel_left, ← Finset.sum_sub_distrib,
      ← smul_sub, ← neg_sub (u _ y) (u _ x), fun b ↦ hud b c i x hx y hy hxy,
      smul_neg, Finset.sum_neg_distrib]
  have hp : -(2 * π) ≠ 0 := neg_ne_zero.mpr (by positivity)
  simpa [smul_ite, zsmul_eq_mul, hp] using hzd

/-- A single tower supplies independent families of every finite size. -/
theorem tower_independent (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (ht : ∀ {x y z : C.seq.Point}, C.seq.Adj x y → C.seq.Adj y z → C.seq.Adj x z) (m : ℕ) :
    ∃ g : Fin m → C.seq.Space ht → Circle, (∀ i, Continuous (g i)) ∧
      ∀ a : Fin m → ℤ, ∀ F : C.seq.Space ht → ℝ, Continuous F →
        (∀ x, Circle.exp (F x) = ∏ i, g i x ^ a i) → ∀ i, a i = 0 :=
  exists_independent C hT (C.seq.q ht) (C.seq.isQuotientMap_q ht)
    (fun _ _ ↦ C.seq.q_eq_iff ht) h0

section Classes

open Cardinal TopologicalSpace

/-- The integral submodule of maps admitting a continuous real angle. -/
def liftable (Y : Type) [TopologicalSpace Y] : Submodule ℤ (Additive C(Y, Circle)) where
  carrier := {g | ∃ v : Y → ℝ, Continuous v ∧ ∀ y, Circle.exp (v y) = g.toMul y}
  zero_mem' := ⟨fun _ ↦ 0, continuous_const, fun _ ↦ Circle.exp_zero⟩
  add_mem' := by
    rintro f g ⟨u, hu, he⟩ ⟨v, hv, hv'⟩
    exact ⟨fun y ↦ u y + v y, hu.add hv, fun y ↦ by rw [Circle.exp_add, he, hv']; rfl⟩
  smul_mem' := by
    rintro a g ⟨u, hu, he⟩
    exact ⟨fun y ↦ a • u y, hu.const_smul a, fun y ↦ by
      rw [Circle.exp_zsmul, he, toMul_zsmul, ContinuousMap.zpow_apply]⟩

/-- Circle maps modulo continuous real angles. -/
abbrev Classes (Y : Type) [TopologicalSpace Y] := Additive C(Y, Circle) ⧸ liftable Y

/-- Every class of maps from a compact second-countable Hausdorff space has
a representative from any chosen dense sequence in the space of maps. -/
theorem countable_classes (Y : Type) [TopologicalSpace Y] [T2Space Y] [CompactSpace Y]
    [SecondCountableTopology Y] : Countable (Classes Y) := by
  let d := denseSeq C(Y, Circle)
  apply Function.Surjective.countable
    (f := fun n : ℕ ↦ (liftable Y).mkQ (Additive.ofMul (d n)))
  intro g
  obtain ⟨f, rfl⟩ := Submodule.Quotient.mk_surjective (liftable Y) g
  let U := {z : Circle | (z : ℂ) ∈ Complex.slitPlane}
  have ho : IsOpen U := Complex.isOpen_slitPlane.preimage continuous_subtypeVal
  have h : {p : C(Y, Circle) | range (p / f.toMul) ⊆ U} ∈ 𝓝 f.toMul := by
    apply (ContinuousMap.isOpen_setOfPred_range_subset ho).preimage
      (continuous_id.div' (continuous_const (y := f.toMul))) |>.mem_nhds
    change range (f.toMul / f.toMul) ⊆ U
    rw [div_self']
    rintro _ ⟨y, rfl⟩
    exact Complex.one_mem_slitPlane
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (denseRange_denseSeq C(Y, Circle)).inter_nhds_nonempty h
  refine ⟨n, (Submodule.Quotient.eq (liftable Y)).mpr ?_⟩
  let p := d n / f.toMul
  refine ⟨fun y ↦ Complex.arg (p y), ?_, fun y ↦ Circle.exp_arg (p y)⟩
  apply continuous_iff_continuousAt.mpr
  intro y
  exact (Complex.continuousAt_arg (hn (mem_range_self y))).comp (x := y) (f := fun x ↦ (p x : ℂ))
    (continuous_subtypeVal.comp p.continuous).continuousAt

omit [T2Space X] [NormalSpace X] in
/-- A finite family with no nonzero integral relation modulo lifts bounds the rank below. -/
theorem rank_lower_bound (g : ι → X → Circle) (hg : ∀ i, Continuous (g i))
    (h : ∀ a : ι → ℤ, ∀ F : X → ℝ, Continuous F →
      (∀ x, Circle.exp (F x) = ∏ i, g i x ^ a i) → ∀ i, a i = 0) :
    #ι ≤ Module.rank ℤ (Classes X) := by
  let v (i : ι) := Additive.ofMul (⟨g i, hg i⟩ : C(X, Circle))
  suffices LinearIndependent ℤ (fun i ↦ (liftable X).mkQ (v i)) from this.cardinal_le_rank
  apply Fintype.linearIndependent_iff.mpr
  intro a ha
  have he : (liftable X).mkQ (∑ i, a i • v i) = 0 := by
    rw [map_sum]
    simpa only [map_zsmul] using ha
  obtain ⟨F, hF, hfe⟩ := (Submodule.Quotient.mk_eq_zero (liftable X)).mp he
  apply h a F hF
  intro x
  rw [hfe, toMul_sum, ContinuousMap.prod_apply]
  simp only [toMul_zsmul, ContinuousMap.zpow_apply]
  rfl

/-- The circle classes of the homogeneous curve have countably infinite integral rank. -/
theorem tower_rank (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V)
    (ht : ∀ {x y z : C.seq.Point}, C.seq.Adj x y → C.seq.Adj y z → C.seq.Adj x z) :
    Module.rank ℤ (Classes (C.seq.Space ht)) = ℵ₀ := by
  apply le_antisymm
  · have := countable_classes (C.seq.Space ht)
    exact (rank_le_card _ _).trans Cardinal.mk_le_aleph0
  · apply Cardinal.aleph0_le.mpr
    intro m
    obtain ⟨g, hg, h⟩ := tower_independent C hT h0 ht m
    simpa using rank_lower_bound g hg h

/-- A homogeneous indecomposable metric curve with countably infinite rank of its
group of circle maps modulo exponentials. -/
theorem exists_curve :
    ∃ (Y : Type) (_ : TopologicalSpace Y), MetrizableSpace Y ∧ IsHomogeneousSpace Y ∧
      IsIndecomposableContinuum Y ∧ CoveringDimLe 1 Y ∧ ¬ CoveringDimLe 0 Y ∧
        Module.rank ℤ (Classes Y) = ℵ₀ := by
  obtain ⟨S, hS, h0⟩ := Tower.exists_generic
  obtain ⟨A, hA⟩ := CoverTower.exists_cofinal S
  let ht : ∀ {x y z : A.seq.Point}, A.seq.Adj x y → A.seq.Adj y z → A.seq.Adj x z :=
    A.adj_trans hS
  obtain ⟨hd, hn⟩ := A.dim_one hS hA ht
  exact ⟨A.seq.Space ht, inferInstance, inferInstance, A.homogeneous hS h0 hA,
    CoverTower.indecomp hS hA ht, hd, hn, tower_rank A hS h0 ht⟩

end Classes

end TopologyByExample.OpenProblems.Solutions.TbeOp0172.CircleRank
