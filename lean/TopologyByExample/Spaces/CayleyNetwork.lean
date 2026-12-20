/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PuncturedRigidSquareSum
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.UniformConvergence

/-!
# Metric networks with rigid square edges

Embed the vertices and the edges into a product of two uniform function spaces
and a countable product of lines. The slots of the first two factors record the
incident vertices and the open edge, while the last factor distinguishes points
inside each edge. At both endpoints only the relevant vertex slot is nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval
open scoped UniformConvergence

namespace TopologyByExample.Cayley

open PuncturedRigidSquareSum (puncture puncture_injective)


/-- An oriented graph with parallel edges allowed. Every vertex is incident
with infinitely many edges. Each edge has a nonzero label. -/
structure Plan (V E : Type) where
  /-- Initial vertex of an oriented edge. -/
  src : E → V
  /-- Terminal vertex of an oriented edge. -/
  dst : E → V
  distinct : ∀ e, src e ≠ dst e
  many : ∀ v, {e | src e = v ∨ dst e = v}.Infinite
  /-- Puncture height that distinguishes the label of the edge. -/
  mark : E → I
  nz : ∀ e, mark e ≠ 0
  /-- Use the weak topology with independent neighbourhoods along incident edges. -/
  weak : Bool

namespace Plan

variable {V E : Type} (P : Plan V E)

local instance : MetrizableSpace RigidSquare := RigidSquare.metrizableSpace
/-- A compatible metric on the model square used to measure distances to the two marks. -/
local instance : MetricSpace RigidSquare := metrizableSpaceMetric RigidSquare
local instance : CompactSpace RigidSquare := RigidSquare.compactSpace
local instance : SecondCountableTopology RigidSquare := by infer_instance

/-- The coordinate along an edge connecting the mark at height t to the mark at zero. -/
def weight (t : I) (x : RigidSquare) : I :=
  ⟨dist x (puncture t) / (dist x (puncture t) + dist x (puncture 0)), by
    refine ⟨by positivity, div_le_one_of_le₀ ?_ (by positivity)⟩
    exact le_add_of_nonneg_right dist_nonneg⟩

private theorem positive (t : I) (ht : t ≠ 0) (x : RigidSquare) :
    0 < dist x (puncture t) + dist x (puncture 0) := by
  refine (dist_pos.mpr (puncture_injective.ne ht)).trans_le ?_
  rw [dist_comm x (puncture t)]
  exact dist_triangle _ _ _

theorem continuous_weight {t : I} (h : t ≠ 0) : Continuous (weight t) :=
  Continuous.subtype_mk (by
    exact (by fun_prop : Continuous (fun x ↦ dist x (puncture t))).div
      (by fun_prop) (fun x ↦ (positive t h x).ne')) _

theorem weight_zero (t : I) (x : RigidSquare) : weight t x = 0 ↔ x = puncture t := by
  have h : weight t x = 0 ↔ (weight t x).val = 0 := Subtype.ext_iff
  rw [h]
  simp only [weight, div_eq_zero_iff, dist_eq_zero]
  refine or_iff_left_of_imp fun he ↦ ?_
  exact dist_eq_zero.mp (le_antisymm (by linarith [dist_nonneg (x := x) (y := puncture 0)])
    dist_nonneg)

theorem weight_one (t : I) (h : t ≠ 0) (x : RigidSquare) :
    weight t x = 1 ↔ x = puncture 0 := by
  have he : weight t x = 1 ↔ (weight t x).val = 1 := Subtype.ext_iff
  rw [he]
  simp only [weight, div_eq_one_iff_eq (positive t h x).ne', left_eq_add, dist_eq_zero]

open Classical in
/-- Interpolation between two distinct vertex vectors. -/
def vector (a b : V) (u : I) : V →ᵤ I :=
  UniformFun.ofFun (fun v ↦ if v = a then σ u else if v = b then u else 0)

open Classical in
/-- The vector supported at one index with prescribed size. -/
def spike {A : Type} (e : A) (u : I) : A →ᵤ I :=
  UniformFun.ofFun (fun i ↦ if i = e then u else 0)

theorem continuous_vector (a b : V) : Continuous (vector a b) := by
  classical
  suffices LipschitzWith 1 (vector a b) from this.continuous
  refine UniformFun.lipschitzWith_iff.mpr fun i ↦ ?_
  by_cases h : i = a
  · simp only [vector, UniformFun.toFun_ofFun, ite_eq_left h]
    refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
    change dist (1 - x.val) (1 - y.val) ≤ _ * dist x.val y.val
    rw [Real.dist_eq, Real.dist_eq, sub_sub_sub_cancel_left, abs_sub_comm]
    simp
  by_cases h' : i = b
  · simp only [vector, UniformFun.toFun_ofFun, ite_eq_right h, ite_eq_left h']
    exact LipschitzWith.id
  simp only [vector, UniformFun.toFun_ofFun, ite_eq_right h, ite_eq_right h']
  exact (LipschitzWith.const _).weaken zero_le_one

theorem continuous_spike (e : E) : Continuous (spike e) := by
  classical
  suffices LipschitzWith 1 (spike e) from this.continuous
  refine UniformFun.lipschitzWith_iff.mpr fun i ↦ ?_
  by_cases h : i = e
  · simp only [spike, UniformFun.toFun_ofFun, ite_eq_left h]
    exact LipschitzWith.id
  simp only [spike, UniformFun.toFun_ofFun, ite_eq_right h]
  exact (LipschitzWith.const _).weaken zero_le_one

/-- A fixed embedding of the rigid square in a countable cube. -/
def code : RigidSquare → ℕ → I :=
  (Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := RigidSquare)).choose

theorem embeds_code : IsEmbedding code :=
  (Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := RigidSquare)).choose_spec

/-- Ambient product for the network. -/
abbrev Model (V E : Type) := (V →ᵤ I) × (E →ᵤ I) × (ℕ → ℝ)

/-- Coordinates of a vertex. -/
def point (v : V) : Model V E :=
  (spike v 1, UniformFun.ofFun (fun _ ↦ 0), fun _ ↦ 0)

/-- Height of an edge coordinate away from its endpoints. -/
def size (t : I) (x : RigidSquare) := min (weight t x) (σ (weight t x))

/-- Coordinates of a point of edge e. -/
def edge (e : E) (x : RigidSquare) : Model V E :=
  (vector (P.src e) (P.dst e) (weight (P.mark e) x), spike e (size (P.mark e) x),
    fun n ↦ (size (P.mark e) x).val * (code x n).val)

private theorem continuous_edge (e : E) : Continuous (P.edge e) := by
  have hw := continuous_weight (P.nz e)
  have hs : Continuous (size (P.mark e)) := hw.min (continuous_symm.comp hw)
  exact ((continuous_vector _ _).comp hw).prodMk (((continuous_spike _).comp hs).prodMk
    (continuous_pi fun n ↦ (continuous_subtypeVal.comp hs).mul
      (continuous_subtypeVal.comp ((continuous_apply n).comp embeds_code.continuous))))

/-- The vertex vectors and edge images of the plan. -/
structure Space where
  /-- Ambient coordinates. -/
  val : Model V E
  /-- Coordinates of either a vertex or an edge point. -/
  property : (∃ v, point v = val) ∨ ∃ e x, P.edge e x = val

theorem val_injective : Injective (Space.val (P := P)) := by
  rintro ⟨x, hx⟩ ⟨y, hy⟩ h
  exact by cases (show x = y from h); rfl

/-- The point corresponding to vertex v. -/
def vertex (v : V) : P.Space := ⟨point v, Or.inl ⟨v, rfl⟩⟩

/-- The parametrisation of an edge by a rigid square. -/
def put (e : E) (x : RigidSquare) : P.Space := ⟨P.edge e x, Or.inr ⟨e, x, rfl⟩⟩

/-- Weak topology induced by all edges or the topology of the ambient metric product. -/
instance spaceTopology : TopologicalSpace P.Space :=
  if P.weak then .coinduced (fun z : Σ _ : E, RigidSquare ↦ P.put z.1 z.2) inferInstance
  else .induced Space.val inferInstance

theorem continuous_val : Continuous (Space.val (P := P)) := by
  unfold spaceTopology
  by_cases hw : P.weak = true
  · rw [ite_eq_left hw]
    exact continuous_coinduced_dom.mpr (continuous_sigma_iff.mpr P.continuous_edge)
  rw [ite_eq_right hw]
  exact continuous_induced_dom

theorem continuous_put (e : E) : Continuous (P.put e) := by
  unfold spaceTopology
  by_cases hw : P.weak = true
  · rw [ite_eq_left hw]
    refine continuous_def.mpr fun U hU ↦ ?_
    rw [isOpen_coinduced, isOpen_sigma_iff] at hU
    exact hU e
  rw [ite_eq_right hw]
  exact continuous_induced_rng.mpr (P.continuous_edge e)

instance t2Space : T2Space P.Space :=
  .of_injective_continuous P.val_injective P.continuous_val

theorem weak_open (hw : P.weak = true) (U : Set P.Space) :
    IsOpen U ↔ ∀ e, IsOpen (P.put e ⁻¹' U) := by
  unfold spaceTopology
  rw [ite_eq_left hw, isOpen_coinduced, isOpen_sigma_iff]
  rfl

theorem induced (hw : P.weak = false) :
    IsEmbedding (Space.val (P := P)) := by
  refine ⟨⟨?_⟩, P.val_injective⟩
  unfold spaceTopology
  rw [hw, ite_eq_right Bool.false_ne_true]

theorem put_src (e : E) : P.put e (puncture (P.mark e)) = P.vertex (P.src e) := by
  classical
  apply P.val_injective
  change P.edge _ _ = point _
  have h := (weight_zero (P.mark e) _).mpr rfl
  simp [edge, point, size, h, vector, spike]

theorem put_dst (e : E) : P.put e (puncture 0) = P.vertex (P.dst e) := by
  classical
  apply P.val_injective
  change P.edge _ _ = point _
  have h := (weight_one (P.mark e) (P.nz e) _).mpr rfl
  simp [edge, point, size, h, vector, spike, funext_iff, P.distinct e]

/-- The coordinate of an edge, nonzero precisely away from its endpoints. -/
def signal (e : E) (z : P.Space) : I := UniformFun.toFun z.val.2.1 e

theorem continuous_signal (e : E) : Continuous (P.signal e) :=
  (UniformFun.lipschitzWith_eval _).continuous.comp
    (continuous_snd.fst.comp P.continuous_val)

theorem signal_vertex (e : E) (v : V) : P.signal e (P.vertex v) = 0 := rfl

theorem signal_put (e : E) (x : RigidSquare) :
    P.signal e (P.put e x) = size (P.mark e) x := by
  simp [signal, put, edge, spike]

theorem signal_other (e f : E) (h : e ≠ f) (x : RigidSquare) :
    P.signal e (P.put f x) = 0 := by
  simp [signal, put, edge, spike, h]

theorem signal_ne (e : E) (x : RigidSquare) :
    P.signal e (P.put e x) ≠ 0 ↔ x ≠ puncture (P.mark e) ∧ x ≠ puncture 0 := by
  rw [P.signal_put, size]
  have hh (a : I) : a ≠ 0 ↔ 0 < a := bot_lt_iff_ne_bot.symm
  rw [hh, lt_min_iff, ← hh, ← hh]
  simp only [Ne, symm_eq_zero, weight_zero, weight_one _ (P.nz e)]

theorem vertex_injective : Injective P.vertex := by
  intro v w h
  have he := congrArg (fun x : P.Space ↦ UniformFun.toFun x.val.1 v) h
  by_contra hn
  simp [vertex, point, spike, hn] at he

theorem put_injective (e : E) : Injective (P.put e) := by
  intro x y h
  have hs := congrArg (P.signal e) h
  rw [P.signal_put, P.signal_put] at hs
  by_cases hx : size (P.mark e) x = 0
  · have he (z : RigidSquare) (hz : size (P.mark e) z = 0) :
        z = puncture (P.mark e) ∨ z = puncture 0 := by
      by_contra! hn
      exact (P.signal_ne e z).mpr hn ((P.signal_put e z).trans hz)
    rcases he x hx with rfl | rfl <;> rcases he y (hs.symm.trans hx) with rfl | rfl
    · rfl
    · rw [P.put_src, P.put_dst] at h
      exact (P.distinct e (P.vertex_injective h)).elim
    · rw [P.put_src, P.put_dst] at h
      exact (P.distinct e (P.vertex_injective h.symm)).elim
    · rfl
  apply embeds_code.injective
  funext n
  have hh : (size (P.mark e) x).val * (code x n).val =
      (size (P.mark e) y).val * (code y n).val :=
    congrArg (fun z : P.Space ↦ z.val.2.2 n) h
  rw [← hs] at hh
  exact Subtype.ext (mul_left_cancel₀ (fun he ↦ hx (Subtype.ext he)) hh)

/-- Each full square is a closed embedded edge. -/
theorem embeds (e : E) : IsClosedEmbedding (P.put e) :=
  (P.continuous_put e).isClosedEmbedding (P.put_injective e)

end Plan

end TopologyByExample.Cayley
