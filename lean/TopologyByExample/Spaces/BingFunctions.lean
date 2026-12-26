/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.TypeStar

/-!
# Finite-range functions with two kinds of neighbourhoods

The principal evaluations have pointwise neighbourhoods. Away from them
the topology is uniform. Finite range gives a positive gap between
distinct values, needed when shrinking an entire family of tubes at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped BoundedContinuousFunction

namespace TopologyByExample.BingFunctions

variable {A : Type*}

/-- A discrete set of coordinates, one for every subset of the label set. -/
structure Index (A : Type*) where
  /-- The associated subset. -/
  subset : Set A

instance : TopologicalSpace (Index A) := ⊥
instance : DiscreteTopology (Index A) := ⟨rfl⟩

/-- A real function with finite range, recorded in the uniform norm. -/
@[ext] structure Space (A : Type*) where
  /-- The bounded function represented by this point. -/
  val : Index A →ᵇ ℝ
  /-- The range has only finitely many values. -/
  fin : (range val).Finite

/-- Package a function on the power set with finite range. -/
def ofFun (f : Set A → ℝ) (hf : (range f).Finite) : Space A :=
  ⟨⟨⟨fun i ↦ f i.subset, continuous_of_discreteTopology⟩,
    (Metric.isBounded_iff.mp ((hf.subset (range_comp_subset_range Index.subset f)).isBounded))
      |>.imp fun _ h x y ↦ h (mem_range_self x) (mem_range_self y)⟩,
    hf.subset (range_comp_subset_range Index.subset f)⟩

/-- The coordinate labelled by a subset. -/
def coord (x : Space A) (s : Set A) : ℝ := x.val ⟨s⟩

@[simp] theorem coord_ofFun (f : Set A → ℝ) (hf : (range f).Finite) (s : Set A) :
    coord (ofFun f hf) s = f s := rfl

theorem finite_coord (x : Space A) : (range (coord x)).Finite :=
  x.fin.subset (by rintro _ ⟨s, rfl⟩; exact ⟨⟨s⟩, rfl⟩)

/-- A binary function. -/
def binary (B : Set (Set A)) : Space A := by
  classical
  refine ofFun (fun s ↦ if s ∈ B then 1 else 0)
    ((Set.finite_singleton (1 : ℝ) |>.insert 0).subset ?_)
  rintro _ ⟨s, rfl⟩
  by_cases h : s ∈ B <;> simp [h]

@[simp] theorem coord_binary (B : Set (Set A)) (s : Set A) [Decidable (s ∈ B)] :
    coord (binary B) s = if s ∈ B then 1 else 0 := by
  classical
  simp [binary]

/-- Principal evaluation at a label. -/
def point (a : A) : Space A := binary {s | a ∈ s}

@[simp] theorem coord_point (a : A) (s : Set A) [Decidable (a ∈ s)] :
    coord (point a) s = if a ∈ s then 1 else 0 := by
  classical
  simp [point]

/-- A tube in the finitely many indicated coordinates. -/
def tube (x : Space A) (F : Finset (Set A)) (ε : ℝ) : Set (Space A) :=
  {y | ∀ s ∈ F, dist (coord y s) (coord x s) < ε}

theorem mem_tube (x : Space A) (F : Finset (Set A)) {ε : ℝ} (hε : 0 < ε) :
    x ∈ tube x F ε := fun _ _ ↦ by simpa using hε

/-- An open set is uniformly open and contains a tube about each of its evaluations. -/
instance : TopologicalSpace (Space A) where
  IsOpen U := (∀ x ∈ U, ∃ ε > (0 : ℝ), ∀ y : Space A, dist y.val x.val < ε → y ∈ U) ∧
    ∀ a : A, point a ∈ U → ∃ F, ∃ ε > 0, tube (point a) F ε ⊆ U
  isOpen_univ := ⟨fun _ _ ↦ ⟨1, one_pos, fun _ _ ↦ trivial⟩,
    fun _ _ ↦ ⟨∅, 1, one_pos, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    classical
    constructor
    · rintro x ⟨hx, hx'⟩
      obtain ⟨e, he, h⟩ := hU.1 x hx
      obtain ⟨d, hd, k⟩ := hV.1 x hx'
      exact ⟨_, lt_min he hd, fun y hy ↦ ⟨h y (lt_min_iff.mp hy).1, k y (lt_min_iff.mp hy).2⟩⟩
    · rintro a ⟨ha, ha'⟩
      obtain ⟨F, e, he, h⟩ := hU.2 a ha
      obtain ⟨G, d, hd, k⟩ := hV.2 a ha'
      exact ⟨F ∪ G, _, lt_min he hd, fun y hy ↦
        ⟨h fun s hs ↦ (lt_min_iff.mp (hy s (Finset.mem_union_left _ hs))).1,
         k fun s hs ↦ (lt_min_iff.mp (hy s (Finset.mem_union_right _ hs))).2⟩⟩
  isOpen_sUnion U hU := by
    constructor
    · rintro x ⟨V, hV, hx⟩
      obtain ⟨e, he, h⟩ := (hU V hV).1 x hx
      exact ⟨e, he, fun y hy ↦ mem_sUnion.mpr ⟨V, hV, h y hy⟩⟩
    · rintro a ⟨V, hV, ha⟩
      obtain ⟨F, e, he, h⟩ := (hU V hV).2 a ha
      exact ⟨F, e, he, h.trans (subset_sUnion_of_mem hV)⟩

/-- Every neighbourhood contains a uniform ball. -/
theorem uniform_ball {x : Space A} {U : Set (Space A)} (h : U ∈ 𝓝 x) :
    ∃ ε > (0 : ℝ), ∀ y : Space A, dist y.val x.val < ε → y ∈ U := by
  obtain ⟨V, hV, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨ε, he, hk⟩ := ho.1 x hx
  exact ⟨ε, he, fun y hy ↦ hV (hk y hy)⟩

/-- A neighbourhood of a principal evaluation contains a finite tube. -/
theorem exists_tube {a : A} {U : Set (Space A)} (h : U ∈ 𝓝 (point a)) :
    ∃ F, ∃ ε > 0, tube (point a) F ε ⊆ U := by
  obtain ⟨V, hV, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨F, ε, he, hk⟩ := ho.2 a hx
  exact ⟨F, ε, he, hk.trans hV⟩

theorem continuous_coord (s : Set A) : Continuous fun x : Space A ↦ coord x s := by
  classical
  apply continuous_def.mpr
  intro U hU
  constructor
  · intro x hx
    obtain ⟨ε, he, hk⟩ := Metric.isOpen_iff.mp hU _ hx
    exact ⟨ε, he, fun y hy ↦ hk (lt_of_le_of_lt (BoundedContinuousFunction.dist_coe_le_dist
      (f := y.val) (g := x.val) ⟨s⟩) hy)⟩
  · intro a ha
    obtain ⟨ε, he, hk⟩ := Metric.isOpen_iff.mp hU _ ha
    exact ⟨{s}, ε, he, fun y hy ↦ hk (hy s (Finset.mem_singleton_self _))⟩

theorem isOpen_tube (x : Space A) (F : Finset (Set A)) (ε : ℝ) :
    IsOpen (tube x F ε) := by
  have he : tube x F ε = ⋂ s ∈ F, (fun y ↦ coord y s) ⁻¹' Metric.ball (coord x s) ε := by
    ext y
    simp [tube]
  rw [he]
  exact F.finite_toSet.isOpen_biInter fun s _ ↦ Metric.isOpen_ball.preimage (continuous_coord s)

theorem coord_ext {x y : Space A} (h : ∀ s, coord x s = coord y s) : x = y := by
  apply Space.ext
  exact BoundedContinuousFunction.ext fun i ↦ h i.subset

instance : T2Space (Space A) :=
  T2Space.of_injective_continuous (f := coord)
    (fun _ _ h ↦ coord_ext (congrFun h)) (continuous_pi continuous_coord)

theorem point_injective : Function.Injective (point (A := A)) := by
  classical
  intro a b h
  by_contra hn
  have he := congrArg (fun x ↦ coord x {b}) h
  simp [hn] at he

/-- The coordinate at the singleton isolates its principal evaluation among all of them. -/
theorem unique_point {a b : A} {ε : ℝ} (he : ε ≤ 1)
    (h : dist (coord (point b) {a}) (coord (point a) {a}) < ε) : b = a := by
  classical
  by_contra hn
  have := h.trans_le he
  simp [hn, Real.dist_eq] at this

theorem isDiscrete_points : IsDiscrete (range (point (A := A))) := by
  classical
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨a, rfl⟩
  refine ⟨tube (point a) {{a}} 1, isOpen_tube .., ?_⟩
  ext y
  constructor
  · rintro ⟨hy, b, rfl⟩
    exact congrArg point (unique_point le_rfl (hy _ (Finset.mem_singleton_self _)))
  · rintro rfl
    exact ⟨mem_tube _ _ one_pos, mem_range_self _⟩

theorem isClosed_range_val :
    IsClosed (range (fun a : A ↦ (point a).val)) := by
  apply Metric.isClosed_of_pairwise_le_dist one_pos
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hn
  by_contra! hd
  have h : a = b := unique_point le_rfl
    (lt_of_le_of_lt (BoundedContinuousFunction.dist_coe_le_dist
      (f := (point a).val) (g := (point b).val) ⟨{b}⟩) hd)
  exact hn (h ▸ rfl)

/-- Uniformly open sets missing every evaluation are open. -/
theorem isOpen_preimage {V : Set (Index A →ᵇ ℝ)} (hV : IsOpen V)
    (h : ∀ a : A, (point a).val ∉ V) : IsOpen (Space.val ⁻¹' V) := by
  constructor
  · intro x hx
    obtain ⟨ε, he, hk⟩ := Metric.isOpen_iff.mp hV x.val hx
    exact ⟨ε, he, fun y hy ↦ hk hy⟩
  · exact fun a ha ↦ (h a ha).elim

theorem isClosed_points : IsClosed (range (point (A := A))) := by
  have he : (range (point (A := A)))ᶜ =
      Space.val ⁻¹' (range (fun a : A ↦ (point a).val))ᶜ := by
    ext x
    exact not_congr ⟨fun ⟨a, ha⟩ ↦ ⟨a, congrArg Space.val ha⟩,
      fun ⟨a, ha⟩ ↦ ⟨a, Space.ext ha⟩⟩
  rw [← isOpen_compl_iff, he]
  exact isOpen_preimage isClosed_range_val.isOpen_compl fun a h ↦ h (mem_range_self a)


/-- Off the distinguished set, neighbourhoods can demand uniform closeness. -/
theorem continuousAt_val {x : Space A} (hx : x ∉ range point) :
    ContinuousAt Space.val x := by
  apply tendsto_def.mpr
  intro U hu
  obtain ⟨V, hs, ho, hv⟩ := mem_nhds_iff.mp hu
  have hm : x.val ∉ range (fun a : A ↦ (point a).val) :=
    fun ⟨a, ha⟩ ↦ hx ⟨a, Space.ext ha⟩
  exact mem_of_superset ((isOpen_preimage (ho.sdiff isClosed_range_val)
    (fun a h ↦ h.2 (mem_range_self a))).mem_nhds (show x ∈ Space.val ⁻¹' _ from ⟨hv, hm⟩))
    fun _ h ↦ hs h.1

/-- The uniformly topologised part. -/
abbrev Exterior (A : Type*) := ↥(range (point (A := A)))ᶜ

theorem isEmbedding_val : IsEmbedding fun x : Exterior A ↦ x.val.val := by
  let f : Exterior A → (Index A →ᵇ ℝ) := fun x ↦ x.val.val
  have hc : Continuous f :=
    continuous_iff_continuousAt.mpr fun x ↦ (continuousAt_val x.property).comp
      continuous_subtypeVal.continuousAt
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (map_le_iff_le_comap.mp (hc.continuousAt (x := x))) ?_, ?_⟩
  · intro U hU
    obtain ⟨V, hv, hsub⟩ := (mem_nhds_subtype _ _ _).mp hU
    obtain ⟨e, he, hk⟩ := uniform_ball hv
    exact mem_comap.mpr ⟨Metric.ball (f x) e, Metric.ball_mem_nhds _ he, fun y hy ↦
      hsub (hk y.val hy)⟩
  · exact fun _ _ h ↦ Subtype.ext (Space.ext h)

instance : MetrizableSpace (Exterior A) := isEmbedding_val.metrizableSpace

variable {Y : Type*} [TopologicalSpace Y] {f : Y → Space A} {y : Y}

/-- Uniform continuity at a point suffices for the mixed topology. -/
theorem continuousAt_of_val (h : ContinuousAt (fun z ↦ (f z).val) y) : ContinuousAt f y := by
  apply tendsto_def.mpr
  intro U hU
  obtain ⟨e, he, hk⟩ := uniform_ball hU
  exact mem_of_superset (h.preimage_mem_nhds (Metric.ball_mem_nhds _ he)) fun z hz ↦ hk (f z) hz

/-- Coordinatewise continuity suffices at a principal image. -/
theorem continuousAt_of_coord (h : f y ∈ range point)
    (hc : ∀ s, ContinuousAt (fun z ↦ coord (f z) s) y) : ContinuousAt f y := by
  obtain ⟨a, ha⟩ := h
  apply tendsto_def.mpr
  intro U hU
  change U ∈ 𝓝 (f y) at hU
  rw [← ha] at hU
  obtain ⟨F, e, he, hk⟩ := exists_tube hU
  have heach : ∀ s ∈ F, ∀ᶠ z in 𝓝 y, dist (coord (f z) s) (coord (point a) s) < e := by
    intro s _
    rw [ha]
    exact (hc s).preimage_mem_nhds (Metric.ball_mem_nhds _ he)
  filter_upwards [(eventually_all_finset F).mpr heach] with z hz using hk hz

end TopologyByExample.BingFunctions
