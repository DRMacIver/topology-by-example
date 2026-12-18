/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.OpenPartialHomeomorph.Constructions
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.Sphere
public import TopologyByExample.Spaces.CWManifoldLandmarks
import Mathlib.Geometry.Manifold.Instances.Sphere

/-!
# Local Euclidean models

We distinguish charts of a fixed dimension from charts whose dimensions may depend
on the point. Dimension zero is allowed, including in the boundary case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalModels

/-- A chart at a point with values in an open subset of the model. -/
def At {X : Type*} [TopologicalSpace X] (x : X) (M : Type*) [TopologicalSpace M] : Prop :=
  ∃ e : OpenPartialHomeomorph X M, x ∈ e.source

/-- Every point admits a chart. -/
class Charts (X M : Type*) [TopologicalSpace X] [TopologicalSpace M] : Prop where
  /-- Local coordinates. -/
  out : ∀ x : X, At x M

variable {X Y M N : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace M] [TopologicalSpace N]

/-- Change the target of a chart. -/
theorem At.change {x : X} (h : At x M) (f : M ≃ₜ N) : At x N := by
  obtain ⟨e, he⟩ := h
  exact ⟨e.transHomeomorph f, he⟩

/-- Carry a chart across a homeomorphism. -/
theorem At.map {x : X} (h : At x M) (f : X ≃ₜ Y) : At (f x) M := by
  obtain ⟨e, he⟩ := h
  exact ⟨f.symm.toOpenPartialHomeomorph.trans e, by simpa using he⟩

/-- Restrict the domain to an open subspace. -/
theorem At.pull {x : X} {f : X → Y} (hf : IsOpenEmbedding f) (h : At (f x) M) : At x M := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := h
  exact ⟨(hf.toOpenPartialHomeomorph f).trans e, by simpa using he⟩

/-- Push the chart forward into an open subspace. -/
theorem At.push {x : X} {f : X → Y} (h : At x M) (hf : IsOpenEmbedding f) : At (f x) M := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := h
  refine ⟨(hf.toOpenPartialHomeomorph f).symm.trans e, ?_⟩
  rw [OpenPartialHomeomorph.trans_source]
  exact ⟨by simp, by simpa only [mem_preimage, hf.toOpenPartialHomeomorph_left_inv] using he⟩

/-- Product coordinates. -/
theorem At.prod {x : X} {y : Y} (hx : At x M) (hy : At y N) : At (x, y) (M × N) := by
  obtain ⟨e, he⟩ := hx
  obtain ⟨f, hf⟩ := hy
  exact ⟨e.prod f, he, hf⟩

/-- The identity gives a chart on a model. -/
theorem self (x : X) : At x X := ⟨OpenPartialHomeomorph.refl X, mem_univ _⟩

/-- Invariance of a fixed local model. -/
theorem charts_iff (e : X ≃ₜ Y) : Charts X M ↔ Charts Y M := by
  constructor
  · exact fun h ↦ ⟨fun y ↦ by simpa using (h.out (e.symm y)).map e⟩
  · exact fun h ↦ ⟨fun x ↦ by simpa using (h.out (e x)).map e.symm⟩

/-- A model in dimension n, with or without boundary. -/
def ModelAt (boundary : Bool) (x : X) (n : ℕ) : Prop :=
  if boundary then
    match n with
    | 0 => At x (Fin 0 → ℝ)
    | k + 1 => At x ((Fin k → ℝ) × Ici (0 : ℝ))
  else At x (Fin n → ℝ)

/-- Allow the dimension to vary with the point. -/
class Variable (boundary : Bool) (X : Type*) [TopologicalSpace X] : Prop where
  /-- The chart and its dimension. -/
  out : ∀ x : X, ∃ n, ModelAt boundary x n

/-- One dimension suffices for every chart. -/
class Fixed (boundary : Bool) (X : Type*) [TopologicalSpace X] : Prop where
  /-- A common dimension. -/
  out : ∃ n, ∀ x : X, ModelAt boundary x n

/-- A topological manifold, allowing boundary when specified. -/
def Manifold (boundary : Bool) (X : Type*) [TopologicalSpace X] : Prop :=
  Fixed boundary X ∧ T2Space X ∧ SecondCountableTopology X

variable {b : Bool}

private theorem map_model (e : X ≃ₜ Y) {x : X} {n : ℕ} (h : ModelAt b x n) :
    ModelAt b (e x) n := by
  cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at h ⊢ <;>
    exact h.map e

private theorem var_map (e : X ≃ₜ Y) (h : Variable b X) : Variable b Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨n, hn⟩ := h.out x
  exact ⟨n, map_model e hn⟩

private theorem fixed_map (e : X ≃ₜ Y) (h : Fixed b X) : Fixed b Y := by
  obtain ⟨n, hn⟩ := h.out
  refine ⟨n, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := e.surjective y
  exact map_model e (hn x)

/-- Homeomorphisms preserve local charts of varying dimensions. -/
theorem variable_iff (e : X ≃ₜ Y) : Variable b X ↔ Variable b Y :=
  ⟨var_map e, var_map e.symm⟩

/-- Homeomorphisms preserve a common chart dimension. -/
theorem fixed_iff (e : X ≃ₜ Y) : Fixed b X ↔ Fixed b Y :=
  ⟨fixed_map e, fixed_map e.symm⟩

/-- Manifold conditions are invariant. -/
theorem manifold_iff (e : X ≃ₜ Y) : Manifold b X ↔ Manifold b Y :=
  and_congr (fixed_iff e)
    (and_congr (Homeomorph.t2Space_iff e) (Homeomorph.secondCountableTopology_iff e))

/-- A common chart dimension is sufficient pointwise. -/
theorem Fixed.variable (h : Fixed b X) : Variable b X := by
  obtain ⟨n, hn⟩ := h.out
  exact ⟨fun x ↦ ⟨n, hn x⟩⟩

private theorem local_metric [MetrizableSpace M] {x : X} (h : At x M) :
    ∃ s ∈ 𝓝 x, MetrizableSpace s := by
  obtain ⟨e, he⟩ := h
  exact ⟨_, e.open_source.mem_nhds he, e.toHomeomorphSourceTarget.isEmbedding.metrizableSpace⟩

/-- All the models are metrizable. -/
theorem Variable.local_metric_space (h : Variable b X) : LocallyMetrizableSpace X := by
  constructor
  intro x
  obtain ⟨n, hn⟩ := h.out x
  cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn <;>
    exact local_metric hn

/-- Real charts are one-dimensional. -/
theorem real_fixed (h : Charts X ℝ) : Fixed false X :=
  ⟨1, fun x ↦ (h.out x).change (_root_.Homeomorph.funUnique (Fin 1) ℝ).symm⟩

/-- The real line has a global chart. -/
theorem line : Charts ℝ ℝ := ⟨self⟩

/-- The plane has two real coordinates. -/
theorem plane : Fixed false (ℝ × ℝ) :=
  ⟨2, fun x ↦ (self x).change _root_.Homeomorph.finTwoArrow.symm⟩

/-- Two factors with line charts give a common dimension of two. -/
theorem prod_line (hx : Charts X ℝ) (hy : Charts Y ℝ) : Fixed false (X × Y) :=
  ⟨2, fun p ↦ ((hx.out p.1).prod (hy.out p.2)).change _root_.Homeomorph.finTwoArrow.symm⟩

/-- Replacing a point by several origins preserves any local model on a T₁ space. -/
theorem origins [T1Space X] {p : X} {I : Type*} (h : Charts X M) :
    Charts (WithOrigins X p I) M := by
  constructor
  intro y
  obtain ⟨⟨i, x⟩, rfl⟩ := Quotient.exists_rep y
  exact (h.out x).push (WithOrigins.isOpenEmbedding_chart i)

/-- The sheets of a line with several origins are line charts. -/
theorem line_origins {I : Type*} : Charts (WithOrigins ℝ 0 I) ℝ :=
  origins line

/-- Each point has its own real chart. -/
theorem everywhere : Charts EverywhereDoubledLine ℝ := by
  constructor
  intro x
  simpa using (self (EverywhereDoubledLine.coord x)).push
    (EverywhereDoubledLine.isOpenEmbedding_chart x)

/-- Manifold conditions assemble from the three defining properties. -/
theorem manifold (h : Fixed b X) [T2Space X] [SecondCountableTopology X] :
    Manifold b X := ⟨h, inferInstance, inferInstance⟩

/-- A manifold has a fixed chart dimension. -/
theorem dimension (h : Manifold b X) : Fixed b X := h.1

/-- A manifold is Hausdorff. -/
theorem hausdorff (h : Manifold b X) : T2Space X := h.2.1

/-- A manifold has a countable base. -/
theorem countable_base (h : Manifold b X) : SecondCountableTopology X := h.2.2

/-- The closed half-line is the boundary model in dimension one. -/
theorem half_fixed (h : Charts X (Ici (0 : ℝ))) : Fixed true X :=
  ⟨1, fun x ↦ (h.out x).change
    (_root_.Homeomorph.uniqueProd (Fin 0 → ℝ) (Ici (0 : ℝ))).symm⟩

/-- Products with a closed half-line chart. -/
theorem prod_half (hx : Charts X ℝ) (hy : Charts Y (Ici (0 : ℝ))) :
    Fixed true (X × Y) :=
  ⟨2, fun p ↦ ((hx.out p.1).change (_root_.Homeomorph.funUnique (Fin 1) ℝ).symm).prod
    (hy.out p.2)⟩

/-- The half-open interval is a copy of the whole model. -/
theorem half_open : Charts (Ico (0 : ℝ) 1) (Ici (0 : ℝ)) :=
  ⟨fun x ↦ (self x).change HalfOpenInterval.homeomorphIci⟩

private theorem from_charts [ChartedSpace M X] (x : X) : At x M :=
  ⟨chartAt M x, mem_chart_source M x⟩

private noncomputable def coords (n : ℕ) :
    EuclideanSpace ℝ (Fin n) ≃ₜ (Fin n → ℝ) :=
  (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n ↦ ℝ)).toHomeomorph

/-- Stereographic coordinates on the sphere. -/
theorem sphere : Fixed false (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) :=
  ⟨2, fun x ↦ (from_charts (M := EuclideanSpace ℝ (Fin 2)) x).change (coords 2)⟩

/-- Stereographic coordinates on the circle. -/
theorem circle : Charts Circle ℝ := by
  apply (charts_iff Circle.sphereHomeomorph).mp
  exact ⟨fun x ↦ (from_charts (M := EuclideanSpace ℝ (Fin 1)) x).change
    ((coords 1).trans (_root_.Homeomorph.funUnique (Fin 1) ℝ))⟩

/-- Each sheet is an open copy of the circle. -/
theorem circle_origins : Charts CircleTwoOrigins ℝ := origins circle

open CWManifolds in
/-- Translate the standard affine chart using homogeneity. -/
theorem projective : Fixed false RealProjectivePlane := by
  let e := rp2OpenUHomeomorph.trans (coords 2)
  let p := e.symm 0
  have hp := ((self p).change e).push isOpen_rp2OpenU.isOpenEmbedding_subtypeVal
  refine ⟨2, fun x ↦ ?_⟩
  obtain ⟨f, hf⟩ := realProjectivePlane_homogeneous.out p.val x
  rw [← hf]
  exact hp.map f

/-- A singleton has dimension zero. -/
theorem point : Fixed false Unit :=
  ⟨0, fun x ↦ (self x).change (_root_.Homeomorph.homeomorphOfUnique _ _)⟩

/-- The two summands need not have the same dimension. -/
theorem sum (hx : Variable b X) (hy : Variable b Y) : Variable b (X ⊕ Y) := by
  constructor
  rintro (x | y)
  · obtain ⟨n, hn⟩ := hx.out x
    refine ⟨n, ?_⟩
    cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn ⊢ <;>
      exact hn.push .inl
  · obtain ⟨n, hn⟩ := hy.out y
    refine ⟨n, ?_⟩
    cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at hn ⊢ <;>
      exact hn.push .inr

private theorem interval_chart {L : Type*} [LinearOrder L] [TopologicalSpace L]
    [OrderTopology L] {a x c : L} (hx : x ∈ Ioo a c)
    (e : Icc a c ≃o Icc (0 : ℝ) 1) : At x ℝ := by
  have : Fact (a ≤ c) := ⟨(hx.1.trans hx.2).le⟩
  have : Fact ((0 : ℝ) ≤ 1) := ⟨zero_le_one⟩
  let i (z : Ioo a c) : Icc a c := ⟨z, z.property.1.le, z.property.2.le⟩
  let f (z : Ioo a c) : Ioo (0 : ℝ) 1 :=
    ⟨e (i z), by
      have hl := e.strictMono (show ⊥ < i z from z.property.1)
      have hr := e.strictMono (show i z < ⊤ from z.property.2)
      rw [e.map_bot] at hl
      rw [e.map_top] at hr
      exact ⟨hl, hr⟩⟩
  have hm : StrictMono f := fun _ _ h ↦ e.strictMono h
  have hs : Function.Surjective f := by
    intro y
    let t : Icc (0 : ℝ) 1 := ⟨y, y.property.1.le, y.property.2.le⟩
    have hl := e.symm.strictMono (show ⊥ < t from y.property.1)
    have hr := e.symm.strictMono (show t < ⊤ from y.property.2)
    rw [e.symm.map_bot] at hl
    rw [e.symm.map_top] at hr
    refine ⟨⟨(e.symm t).val, hl, hr⟩, Subtype.ext ?_⟩
    exact congrArg (fun z : Icc (0 : ℝ) 1 ↦ z.val) (e.apply_symm_apply t)
  let g := (hm.orderIsoOfSurjective f hs).toHomeomorph
  let z : Ioo a c := ⟨x, hx⟩
  have hz := At.pull (x := g z) isOpen_Ioo.isOpenEmbedding_subtypeVal (self (g z).val)
  have h : At z ℝ := by simpa using hz.map g.symm
  exact h.push isOpen_Ioo.isOpenEmbedding_subtypeVal

/-- Around every point choose an interval with countable dense order. -/
theorem long_line : Charts LongLine ℝ := by
  constructor
  intro x
  obtain ⟨a, ha⟩ := exists_lt x
  obtain ⟨c, hc⟩ := exists_gt x
  obtain ⟨_, hd, hd'⟩ := LongLine.exists_countable_dense a c
  obtain ⟨e⟩ := nonempty_orderIso_Icc_of_countable_dense (ha.trans hc) hd hd'
  exact interval_chart ⟨ha, hc⟩ e

/-- The open long ray is open in the long line. -/
theorem open_long_ray : Charts OpenLongRay ℝ :=
  ⟨fun x ↦ At.pull (x := x) LongLine.isOpenEmbedding_ofOpenLongRay (long_line.out _)⟩

private theorem half_at {x : unitInterval} (hx : x < 1) : At x (Ici (0 : ℝ)) := by
  let f (p : Iio (1 : unitInterval)) : Ico (0 : ℝ) 1 := ⟨p.val, p.val.property.1, p.property⟩
  have hm : StrictMono f := fun _ _ h ↦ h
  have hs : Function.Surjective f := fun p ↦
    ⟨⟨⟨p, p.property.1, p.property.2.le⟩, p.property.2⟩, rfl⟩
  let e := (hm.orderIsoOfSurjective f hs).toHomeomorph
  exact ((self (⟨x, hx⟩ : Iio (1 : unitInterval))).change
    (e.trans HalfOpenInterval.homeomorphIci)).push isOpen_Iio.isOpenEmbedding_subtypeVal

/-- Reversing the interval supplies a chart at its right endpoint. -/
theorem interval : Charts unitInterval (Ici (0 : ℝ)) := by
  constructor
  intro x
  rcases (show x ≤ 1 from x.property.2).eq_or_lt with rfl | hx
  · have h := (half_at (show (0 : unitInterval) < 1 from zero_lt_one)).map
      unitInterval.symmHomeomorph
    simpa using h
  · exact half_at hx

/-- Each sheet is a copy of the unit interval. -/
theorem telophase : Charts Telophase (Ici (0 : ℝ)) := origins interval

/-- Initial open segments of the long ray are half-open real intervals. -/
theorem long_ray : Charts LongRay (Ici (0 : ℝ)) := by
  constructor
  intro x
  obtain ⟨c, hc⟩ := exists_gt x
  obtain ⟨_, hd, hd'⟩ := LongRay.exists_countable_dense ⊥ c
  obtain ⟨e⟩ := nonempty_orderIso_Icc_of_countable_dense (bot_le.trans_lt hc) hd hd'
  have : Fact ((⊥ : LongRay) ≤ c) := ⟨bot_le⟩
  have : Fact ((0 : ℝ) ≤ 1) := ⟨zero_le_one⟩
  let i (z : Iio c) : Icc (⊥ : LongRay) c := ⟨z, bot_le, z.property.le⟩
  let f (z : Iio c) : Ico (0 : ℝ) 1 :=
    ⟨e (i z), (e (i z)).property.1, by
      have hr := e.strictMono (show i z < ⊤ from z.property)
      rw [e.map_top] at hr
      exact hr⟩
  have hm : StrictMono f := fun _ _ h ↦ e.strictMono h
  have hs : Function.Surjective f := by
    intro y
    let t : Icc (0 : ℝ) 1 := ⟨y, y.property.1, y.property.2.le⟩
    have hr := e.symm.strictMono (show t < ⊤ from y.property.2)
    rw [e.symm.map_top] at hr
    refine ⟨⟨(e.symm t).val, hr⟩, Subtype.ext ?_⟩
    exact congrArg (fun z : Icc (0 : ℝ) 1 ↦ z.val) (e.apply_symm_apply t)
  let g := (hm.orderIsoOfSurjective f hs).toHomeomorph
  exact ((self (⟨x, hc⟩ : Iio c)).change
    (g.trans HalfOpenInterval.homeomorphIci)).push isOpen_Iio.isOpenEmbedding_subtypeVal

/-- Every empty space is vacuously a 0-dimensional topological manifold. -/
theorem manifold_of_isEmpty [IsEmpty X] : Manifold b X :=
  ⟨⟨0, fun x ↦ isEmptyElim x⟩, inferInstance, inferInstance⟩

/-- Every empty space vacuously admits charts to any model. -/
theorem charts_of_isEmpty [IsEmpty X] : Charts X M :=
  ⟨fun x ↦ isEmptyElim x⟩

/-- Every discrete space has a fixed 0-dimensional local Euclidean model (with or without
boundary). -/
theorem fixed_of_discrete [DiscreteTopology X] : Fixed b X := by
  refine ⟨0, fun x ↦ ?_⟩
  let e : OpenPartialHomeomorph X (Fin 0 → ℝ) :=
    { toFun := fun _ _ ↦ 0
      invFun := fun _ ↦ x
      source := {x}
      target := univ
      map_source' := fun _ _ ↦ mem_univ _
      map_target' := fun _ _ ↦ mem_singleton _
      left_inv' := fun y hy ↦ (mem_singleton_iff.mp hy).symm
      right_inv' := fun f _ ↦ by ext i; exact Fin.elim0 i
      open_source := isOpen_discrete _
      open_target := isOpen_univ
      continuousOn_toFun := continuous_const.continuousOn
      continuousOn_invFun := continuous_const.continuousOn }
  cases b <;> exact ⟨e, mem_singleton x⟩

/-- Every countable discrete space is a 0-dimensional topological manifold. -/
theorem manifold_of_countable_discrete [Countable X] [DiscreteTopology X] : Manifold b X :=
  ⟨fixed_of_discrete, inferInstance, inferInstance⟩

/-- No nonempty discrete space is locally homeomorphic to the closed half-line `[0, ∞)`. -/
theorem not_charts_ici_of_discrete_nonempty [DiscreteTopology X] (h : ¬IsEmpty X) :
    ¬Charts X (Ici (0 : ℝ)) := by
  intro hc
  obtain ⟨x⟩ := not_isEmpty_iff.mp h
  obtain ⟨e, hx⟩ := hc.out x
  have hopen : IsOpen (e '' ({x} : Set X)) := by
    have hpre : e.target ∩ e.invFun ⁻¹' ({x} : Set X) = e '' ({x} : Set X) := by
      ext y
      constructor
      · rintro ⟨hy2, hy1⟩
        exact ⟨e.symm y, hy1, e.right_inv hy2⟩
      · rintro ⟨z, hz, rfl⟩
        rw [mem_singleton_iff.mp hz]
        exact ⟨e.map_source hx, by simpa using e.left_inv hx⟩
    rw [← hpre]
    exact e.continuousOn_invFun.isOpen_inter_preimage e.open_target (isOpen_discrete _)
  rw [image_singleton] at hopen
  obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.mp hopen
  have hyU : (e x : ℝ) ∈ U := by
    have : e x ∈ ({e x} : Set (Ici (0 : ℝ))) := mem_singleton _
    rw [← hUeq] at this
    exact this
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hUo (e x : ℝ) hyU
  have hex0 : (0 : ℝ) ≤ (e x : ℝ) := (e x).property
  have hy_nonneg : (0 : ℝ) ≤ (e x : ℝ) + r / 2 := by linarith
  have hy_mem : (e x : ℝ) + r / 2 ∈ U := hball (by
    rw [Metric.mem_ball, Real.dist_eq]
    have : (e x : ℝ) + r / 2 - (e x : ℝ) = r / 2 := by ring
    rw [this, abs_of_pos (half_pos hr)]
    linarith)
  have hy_eq : (⟨(e x : ℝ) + r / 2, hy_nonneg⟩ : Ici (0 : ℝ)) ∈ ({e x} : Set (Ici (0 : ℝ))) := by
    rw [← hUeq]
    exact hy_mem
  have hval : (e x : ℝ) + r / 2 = (e x : ℝ) := congrArg Subtype.val (mem_singleton_iff.mp hy_eq)
  linarith

/-- Disjoint union of two spaces with a fixed chart of the same dimension `n`. -/
theorem sum_fixed_eq {n : ℕ} (hx : ∀ x : X, ModelAt b x n) (hy : ∀ y : Y, ModelAt b y n) :
    Fixed b (X ⊕ Y) := by
  refine ⟨n, fun z ↦ ?_⟩
  cases z with
  | inl x =>
    have h := hx x
    cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at h ⊢ <;>
      exact h.push .inl
  | inr y =>
    have h := hy y
    cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at h ⊢ <;>
      exact h.push .inr

/-- Disjoint union of two copies of a space preserves fixed chart dimension. -/
theorem sum_self_fixed (hx : Fixed b X) : Fixed b (X ⊕ X) := by
  obtain ⟨n, hn⟩ := hx.out
  exact sum_fixed_eq hn hn

/-- Disjoint union of two copies of a manifold is a manifold. -/
theorem sum_self_manifold (hx : Manifold b X) : Manifold b (X ⊕ X) := by
  have := hx.2.1
  have := hx.2.2
  exact ⟨sum_self_fixed hx.1, inferInstance, inferInstance⟩

/-- An open subspace of a fixed-dimension chart space retains that fixed chart dimension. -/
theorem fixed_of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f) (hy : Fixed b Y) :
    Fixed b X := by
  obtain ⟨n, hn⟩ := hy.out
  refine ⟨n, fun x ↦ ?_⟩
  have h := hn (f x)
  cases b <;> cases n <;> simp only [ModelAt, Bool.false_eq_true, ↓reduceIte] at h ⊢ <;>
    exact h.pull hf

/-- An open subspace of a topological manifold is a topological manifold. -/
theorem manifold_of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f) (hy : Manifold b Y) :
    Manifold b X := by
  have := hy.2.1
  have := hy.2.2
  have := hf.isEmbedding.t2Space
  have := hf.isInducing.secondCountableTopology
  exact ⟨fixed_of_isOpenEmbedding hf hy.1, inferInstance, inferInstance⟩

end TopologyByExample.LocalModels
