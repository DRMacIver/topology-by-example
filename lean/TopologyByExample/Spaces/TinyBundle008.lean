/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.InductiveDimension.Functions
public import Mathlib.Topology.Instances.Irrational
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.TinyBundle001
public import TopologyByExample.Spaces.TinyBundle003
public import TopologyByExample.Theorems.SparseTwin044

/-!
# `TopologyByExample.Spaces.TinyBundle008`

Antichain bundle of 2 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.SolomonCovering
section _Consolidated_001

/-!
# Normality and countable metacompactness fail for Solomon's space

Full fibres over dense sets of levels force dense ordinary interiors in the
isolated traces. Disjoint rational and irrational fibres obstruct normality;
decreasing rational tails and the Baire theorem obstruct countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.SolomonSystem.Space

namespace TopologyByExample

namespace Solomon

/-- A fixed ordinary interval of levels bounded away from the apex. -/
noncomputable abbrev Window := Ioo (1 / 4 : ℝ) (1 / 2)

/-- The window contains its midpoint. -/
instance : Nonempty Window := ⟨⟨3 / 8, by norm_num⟩⟩

/-- The window as a subset of the isolated interval. -/
def windowPoint (x : Window) : SolomonInterval :=
  ⟨x, lt_trans (by norm_num) x.property.1, lt_trans x.property.2 (by norm_num)⟩

/-- Its set-theoretic inclusion in the isolated stratum. -/
def windowIsolated (x : Window) : SolomonScattered := isolated (windowPoint x)

/-- All middle fibres with levels in a prescribed subset of the window. -/
def fibres (B : Set ℝ) : Set SolomonScattered :=
  middle '' {a : Middle | (a.1 : ℝ) ∈ Window ∧ (a.1 : ℝ) ∈ B}

/-- Every such collection of fibres is closed, independently of the level set. -/
theorem isClosed_fibres (B : Set ℝ) : IsClosed (fibres B) :=
  isClosed_middle_image ⟨1 / 2, by norm_num, fun _ ha ↦ ha.1.2.le⟩

/-- Dense levels of full fibres force dense ordinary interiors of their isolated trace. -/
theorem dense_window_trace_interior {B : Set ℝ} (hB : Dense B)
    {U : Set SolomonScattered} (hU : IsOpen U) (hBU : fibres B ⊆ U) :
    Dense ((fun x : Window ↦ (x : ℝ)) ⁻¹' interior (trace U)) := by
  apply dense_iff_inter_open.mpr
  intro V hV hVne
  have hVo : IsOpen ((fun x : Window ↦ (x : ℝ)) '' V) :=
    isOpen_Ioo.isOpenEmbedding_subtypeVal.isOpenMap _ hV
  obtain ⟨r, hrV, hrB⟩ := dense_iff_inter_open.mp hB _ hVo (hVne.image _)
  obtain ⟨v, hv, rfl⟩ := hrV
  have hcl : (v : ℝ) ∈ closure (interior (trace U)) := by
    apply mem_closure_interior_trace hU (windowPoint v)
    intro s
    exact hBU ⟨⟨windowPoint v, s⟩, ⟨v.property, hrB⟩, rfl⟩
  obtain ⟨x, ⟨w, hw, rfl⟩, hx⟩ := mem_closure_iff.mp hcl _ hVo ⟨v, hv, rfl⟩
  exact ⟨w, hw, hx⟩

/-- The ordinary interior of each relevant preimage is dense; no continuity of
`windowIsolated` is used. -/
theorem dense_window_preimage_interior {B : Set ℝ} (hB : Dense B)
    {U : Set SolomonScattered} (hU : IsOpen U) (hBU : fibres B ⊆ U) :
    Dense (interior (windowIsolated ⁻¹' U)) := by
  apply (dense_window_trace_interior hB hU hBU).mono
  apply interior_maximal _ (isOpen_interior.preimage continuous_subtypeVal)
  intro x hx
  exact mem_trace.mp (interior_subset hx)

/-- Rational and irrational level fibres cannot have disjoint open neighbourhoods. -/
theorem not_normalSpace : ¬ NormalSpace SolomonScattered := by
  intro h
  let := h
  have hdis : Disjoint (fibres (range ((↑) : ℚ → ℝ))) (fibres {x | Irrational x}) := by
    apply disjoint_left.mpr
    rintro x ⟨a, ha, rfl⟩ ⟨b, hb, hba⟩
    have hba' : b = a := middle.inj hba
    subst b
    exact hb.2 ha.2
  obtain ⟨U, V, hU, hV, hRU, hIV, hUV⟩ :=
    normal_separation (isClosed_fibres _) (isClosed_fibres _) hdis
  have hUd := dense_window_preimage_interior Rat.denseRange_cast hU hRU
  have hVd := dense_window_preimage_interior dense_irrational hV hIV
  obtain ⟨x, hxU, hxV⟩ := (hUd.inter_of_isOpen_left hVd isOpen_interior).nonempty
  exact hUV.le_bot ⟨show x ∈ windowIsolated ⁻¹' U from interior_subset hxU,
    show x ∈ windowIsolated ⁻¹' V from interior_subset hxV⟩

/-- Rational levels remaining after finitely many encoded rationals are removed. -/
def rationalLevels (n : ℕ) : Set ℝ :=
  ((↑) : ℚ → ℝ) '' {q | n ≤ Encodable.encode q}

/-- Every rational tail remains dense in the usual real line. -/
theorem dense_rationalLevels (n : ℕ) : Dense (rationalLevels n) := by
  have hfinite : ({q : ℚ | Encodable.encode q < n} : Set ℚ).Finite :=
    (finite_Iio n).preimage Encodable.encode_injective.injOn
  apply (Rat.denseRange_cast.sdiff_finite (hfinite.image ((↑) : ℚ → ℝ))).mono
  rintro y ⟨⟨q, rfl⟩, hq⟩
  refine ⟨q, ?_, rfl⟩
  change n ≤ Encodable.encode q
  by_contra hn
  exact hq ⟨q, lt_of_not_ge hn, rfl⟩

/-- The corresponding closed fibre sets decrease. -/
theorem antitone_rationalFibres : Antitone (fun n ↦ fibres (rationalLevels n)) := by
  intro m n hmn
  rintro x ⟨a, ha, rfl⟩
  obtain ⟨q, hq, hqa⟩ := ha.2
  exact ⟨a, ⟨ha.1, q, hmn.trans hq, hqa⟩, rfl⟩

/-- No middle point remains in every rational fibre tail. -/
theorem iInter_rationalFibres : ⋂ n, fibres (rationalLevels n) = ∅ := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨a, ha, rfl⟩ := mem_iInter.mp hx 0
  obtain ⟨q, _, hqa⟩ := ha.2
  obtain ⟨b, hb, hba⟩ := mem_iInter.mp hx (Encodable.encode q + 1)
  have hba' : b = a := middle.inj hba
  subst b
  obtain ⟨p, hp, hpa⟩ := hb.2
  have hpq : p = q := Rat.cast_injective (hpa.trans hqa.symm)
  subst p
  change Encodable.encode q + 1 ≤ Encodable.encode q at hp
  omega

/-- Solomon's scattered space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace SolomonScattered := by
  let : BaireSpace Window := isOpen_Ioo.baireSpace
  apply not_countablyMetacompactSpace_of_dense_interiors windowIsolated
    (fun n ↦ fibres (rationalLevels n)) (fun _ ↦ isClosed_fibres _)
    antitone_rationalFibres iInter_rationalFibres
  intro n U hU hFU
  exact dense_window_preimage_interior (dense_rationalLevels n) hU hFU

end Solomon
end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ErdosDimension
section _Consolidated_002

/-!
# `TopologyByExample.Spaces.ErdosDimension`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.ErdosBoundary
section _Consolidated_001

/-!
# The recursive boundary construction for complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- A point inside the neighbourhood with its tail still zero. -/
def BoundaryState (U : Set CompleteErdos) (n : ℕ) := {x : CompleteErdos //
  x ∈ U ∧ x ∈ finiteStage n}

/-- The reciprocal index selected at a state. -/
def boundaryIndex {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (n : ℕ) (s : BoundaryState U n) : ℕ :=
  Classical.choose (exists_boundary_step hU hb s.val s.property.1 n (s.property.2 n le_rfl))

/-- The chosen reciprocal lies inside; its predecessor lies outside. -/
theorem boundaryIndex_spec {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (n : ℕ) (s : BoundaryState U n) :
    0 < boundaryIndex hU hb n s ∧
    insertReciprocal s.val n (s.property.2 n le_rfl) (boundaryIndex hU hb n s) ∈ U ∧
    insertReciprocal s.val n (s.property.2 n le_rfl) (boundaryIndex hU hb n s - 1) ∉ U :=
  Classical.choose_spec (exists_boundary_step hU hb s.val s.property.1 n
    (s.property.2 n le_rfl))

/-- Advance by filling the next zero coordinate. -/
def boundaryNext {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (n : ℕ) (s : BoundaryState U n) :
    BoundaryState U (n + 1) :=
  ⟨insertReciprocal s.val n (s.property.2 n le_rfl) (boundaryIndex hU hb n s),
    (boundaryIndex_spec hU hb n s).2.1, by
      intro i hi
      rw [insertReciprocal_away _ _ _ _ _ (by omega)]
      exact s.property.2 i (by omega)⟩

/-- The increasing sequence obtained by successive coordinate choices. -/
def boundaryStates {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (hzero : origin ∈ U) : ∀ n, BoundaryState U n
  | 0 => ⟨origin, hzero, fun _ _ ↦ rfl⟩
  | n + 1 => boundaryNext hU hb n (boundaryStates hU hb hzero n)

/-- Every coordinate in the model is nonnegative. -/
theorem coordinate_nonneg (x : CompleteErdos) (i : ℕ) : 0 ≤ x.val i := by
  obtain h | ⟨n, hn⟩ := x.property i
  · exact h ▸ le_rfl
  · rw [← hn]; positivity

/-- The recursive sequence increases coordinatewise. -/
theorem boundaryStates_monotone {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (hzero : origin ∈ U) (i : ℕ) :
    Monotone (fun n ↦ (boundaryStates hU hb hzero n).val.val i) := by
  apply monotone_nat_of_le_succ
  intro n
  change (boundaryStates hU hb hzero n).val.val i ≤
    (insertReciprocal (boundaryStates hU hb hzero n).val n
      ((boundaryStates hU hb hzero n).property.2 n le_rfl)
      (boundaryIndex hU hb n (boundaryStates hU hb hzero n))).val i
  by_cases hi : i = n
  · subst i
    rw [insertReciprocal_at, (boundaryStates hU hb hzero n).property.2 n le_rfl]
    positivity
  · rw [insertReciprocal_away _ _ _ _ _ hi]

/-- The recursive sequence converges in the norm topology. -/
theorem boundaryStates_converge {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (hzero : origin ∈ U) :
    ∃ x : CompleteErdos,
      Tendsto (fun n ↦ (boundaryStates hU hb hzero n).val) atTop (𝓝 x) ∧
      (∀ n i, (boundaryStates hU hb hzero n).val.val i ≤ x.val i) := by
  obtain ⟨x, hx, _, _, hle⟩ := exists_limit_of_monotone_bounded
    (fun n ↦ (boundaryStates hU hb hzero n).val.val)
    (fun n i ↦ coordinate_nonneg _ i) (boundaryStates_monotone hU hb hzero)
    1 (fun n ↦ (hb _ (boundaryStates hU hb hzero n).property.1).le)
  have hxc : x ∈ carrier := isClosed_carrier.mem_of_tendsto hx
    (.of_forall fun n ↦ (boundaryStates hU hb hzero n).val.property)
  exact ⟨⟨x, hxc⟩, tendsto_subtype_rng.mpr hx, hle⟩

/-- The adjacent point excluded by minimality at the next coordinate. -/
def boundaryOutside {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (hzero : origin ∈ U) (n : ℕ) : CompleteErdos :=
  insertReciprocal (boundaryStates hU hb hzero n).val n
    ((boundaryStates hU hb hzero n).property.2 n le_rfl)
    (boundaryIndex hU hb n (boundaryStates hU hb hzero n) - 1)

/-- The adjacent reciprocal gap is at most twice the smaller reciprocal. -/
theorem reciprocal_gap_bound (d : ℕ) (hd : 0 < d) :
    |1 / (d : ℝ) - 1 / ((d : ℝ) + 1)| ≤ 2 * (1 / ((d : ℝ) + 1)) := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  have hd1 : (1 : ℝ) ≤ d := by exact_mod_cast hd
  have hle : 1 / ((d : ℝ) + 1) ≤ 1 / (d : ℝ) :=
    one_div_le_one_div_of_le hd' (by linarith)
  rw [abs_of_nonneg (sub_nonneg.mpr hle)]
  have htwo : 1 / (d : ℝ) ≤ 2 / ((d : ℝ) + 1) :=
    (div_le_div_iff₀ hd' (by positivity)).mpr (by nlinarith)
  have hpos : 0 ≤ 1 / ((d : ℝ) + 1) := by positivity
  simp only [div_eq_mul_inv, one_mul] at *
  linarith

/-- The exterior sequence is asymptotically close to the interior sequence. -/
theorem boundaryOutside_converges {U : Set CompleteErdos} (hU : IsOpen U)
    (hb : ∀ x ∈ U, ‖x.val‖ < 1) (hzero : origin ∈ U) (x : CompleteErdos)
    (hx : Tendsto (fun n ↦ (boundaryStates hU hb hzero n).val) atTop (𝓝 x))
    (hle : ∀ n i, (boundaryStates hU hb hzero n).val.val i ≤ x.val i) :
    Tendsto (boundaryOutside hU hb hzero) atTop (𝓝 x) := by
  let d : ℕ → ℕ := fun n ↦ boundaryIndex hU hb n (boundaryStates hU hb hzero n)
  have hd : ∀ n, 0 < d n := fun n ↦
    (boundaryIndex_spec hU hb n (boundaryStates hU hb hzero n)).1
  let a : ℕ → ℝ := fun n ↦ 1 / (d n : ℝ) - 1 / ((d n : ℝ) + 1)
  have ha : Tendsto a atTop (𝓝 0) := by
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    apply squeeze_zero (fun n ↦ norm_nonneg _) (g := fun n ↦ 2 * x.val n)
    · intro n
      have hc := hle (n + 1) n
      change (insertReciprocal (boundaryStates hU hb hzero n).val n
        ((boundaryStates hU hb hzero n).property.2 n le_rfl) (d n)).val n ≤ x.val n at hc
      rw [insertReciprocal_at] at hc
      exact (reciprocal_gap_bound (d n) (hd n)).trans (by gcongr)
    · simpa using (tendsto_coordinate_zero x.val).const_mul 2
  have he : ∀ n, (boundaryOutside hU hb hzero n).val =
      (boundaryStates hU hb hzero (n + 1)).val.val + lp.single 2 n (a n) := by
    intro n
    have hc : ((d n - 1 : ℕ) : ℝ) + 1 = (d n : ℝ) := by
      rw [Nat.cast_sub (hd n)]
      simp
    apply lp.ext
    funext i
    change ((boundaryStates hU hb hzero n).val.val +
      lp.single 2 n (1 / (((d n - 1 : ℕ) : ℝ) + 1)) : Ambient) i =
      ((boundaryStates hU hb hzero n).val.val +
        lp.single 2 n (1 / ((d n : ℝ) + 1)) + lp.single 2 n (a n) : Ambient) i
    simp only [lp.coeFn_add, Pi.add_apply, lp.single_apply, hc]
    by_cases hi : i = n
    · subst i
      simp [a]
    · simp [Pi.single_eq_of_ne hi]
  apply tendsto_subtype_rng.mpr
  have hu := (continuous_subtypeVal.tendsto x).comp (hx.comp (tendsto_add_atTop_nat 1))
  have hv := hu.add (tendsto_single_zero a ha)
  simpa only [Function.comp_apply, ← he, add_zero] using hv

/-- The origin has no clopen neighbourhood contained in the norm unit ball. -/
theorem no_small_clopen {U : Set CompleteErdos} (hU : IsClopen U)
    (hzero : origin ∈ U) (hb : ∀ x ∈ U, ‖x.val‖ < 1) : False := by
  obtain ⟨x, hx, hle⟩ := boundaryStates_converge hU.isOpen hb hzero
  have hxin := hU.isClosed.mem_of_tendsto hx
    (.of_forall fun n ↦ (boundaryStates hU.isOpen hb hzero n).property.1)
  have hxout := hU.isOpen.isClosed_compl.mem_of_tendsto
    (boundaryOutside_converges hU.isOpen hb hzero x hx hle)
    (.of_forall fun n ↦ (boundaryIndex_spec hU.isOpen hb n
      (boundaryStates hU.isOpen hb hzero n)).2.2)
  exact hxout hxin

/-- Complete Erdős space is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace CompleteErdos := by
  intro h
  let := h
  have ho : IsOpen {x : CompleteErdos | ‖x.val‖ < 1} :=
    isOpen_lt continuous_subtypeVal.norm continuous_const
  obtain ⟨U, hU, hzero, hsub⟩ := exists_isClopen_mem_of_isOpen ho
    (show origin ∈ {x : CompleteErdos | ‖x.val‖ < 1} by simp [origin])
  exact no_small_clopen hU hzero (fun x hx ↦ hsub hx)

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.ErdosDimension
section _Consolidated_002

/-!
# The small inductive dimension of complete Erdős space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology TopologicalSpace Metric
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- The coordinate map on a sphere, with values in the countable coordinate alphabet. -/
def sphereCoordinates (c : CompleteErdos) (r : ℝ) : sphere c r → (ℕ → coordinates) :=
  fun x i ↦ ⟨x.val.val i, x.val.property i⟩

/-- The sphere coordinate map is continuous. -/
theorem continuous_sphereCoordinates (c : CompleteErdos) (r : ℝ) :
    Continuous (sphereCoordinates c r) :=
  continuous_pi fun i ↦ ((continuous_coordinate i).comp continuous_subtypeVal).subtype_mk _

/-- On a norm sphere the coordinate topology agrees with the norm topology. -/
theorem isInducing_sphereCoordinates (c : CompleteErdos) (r : ℝ) :
    IsInducing (sphereCoordinates c r) := by
  rw [isInducing_iff_nhds]
  intro z
  apply le_antisymm ((continuous_sphereCoordinates c r).tendsto z).le_comap
  let l := comap (sphereCoordinates c r) (𝓝 (sphereCoordinates c r z))
  have hf : Tendsto (sphereCoordinates c r) l (𝓝 (sphereCoordinates c r z)) := tendsto_comap
  have hcoord : ∀ i, Tendsto (fun y : sphere c r ↦ y.val.val i - c.val i)
      l (𝓝 (z.val.val i - c.val i)) := by
    intro i
    exact (((continuous_subtypeVal.comp (continuous_apply i)).tendsto _).comp hf).sub_const _
  have hnorm : ∀ y : sphere c r, ‖y.val.val - c.val‖ = r := by
    intro y
    simpa only [mem_sphere, Subtype.dist_eq, dist_eq_norm] using y.property
  have hn : Tendsto (fun y : sphere c r ↦ ‖y.val.val - c.val‖)
      l (𝓝 ‖z.val.val - c.val‖) := by
    simpa only [hnorm] using (tendsto_const_nhds (x := r) (f := l))
  have h := tendsto_of_coordinates_and_norm
    (fun y : sphere c r ↦ y.val.val - c.val) (z.val.val - c.val) hcoord hn
  have hv : Tendsto (fun y : sphere c r ↦ y.val.val) l (𝓝 z.val.val) := by
    simpa only [sub_add_cancel] using h.add_const c.val
  have hz : Tendsto (fun y : sphere c r ↦ y) l (𝓝 z) :=
    tendsto_subtype_rng.mpr (tendsto_subtype_rng.mpr hv)
  simpa only [Tendsto, map_id'] using hz

/-- Every sphere in complete Erdős space is zero-dimensional. -/
instance sphere_zeroDimensional (c : CompleteErdos) (r : ℝ) :
    ZeroDimensionalSpace (sphere c r) := by
  have : ZeroDimensionalSpace coordinates := countable_coordinates.zeroDimensionalSpace
  exact (isInducing_sphereCoordinates c r).hasSmallInductiveDimensionLT inferInstance

/-- Ball frontiers inherit zero-dimensionality from their containing spheres. -/
instance frontier_ball_zeroDimensional (c : CompleteErdos) (r : ℝ) :
    ZeroDimensionalSpace (frontier (ball c r)) :=
  (IsEmbedding.inclusion frontier_ball_subset_sphere).isInducing.hasSmallInductiveDimensionLT
    (sphere_zeroDimensional c r)

/-- Complete Erdős space has small inductive dimension at most one. -/
instance smallInductiveDimensionLE_one : HasSmallInductiveDimensionLE CompleteErdos 1 := by
  let B : Set (Set CompleteErdos) := {U | ∃ c r, U = ball c r}
  have hB : IsTopologicalBasis B := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro U ⟨c, r, rfl⟩
      exact isOpen_ball
    · intro x U hx hU
      obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp (hU.mem_nhds hx)
      exact ⟨ball x r, ⟨x, r, rfl⟩, mem_ball_self hr, hsub⟩
  exact .succ 1 B hB (by rintro U ⟨c, r, rfl⟩; infer_instance)

/-- Complete Erdős space has small inductive dimension exactly one. -/
theorem smallInductiveDimension_eq_one : smallInductiveDimension CompleteErdos = 1 :=
  smallInductiveDimension_eq 1 smallInductiveDimensionLE_one not_zeroDimensionalSpace

end TopologyByExample.CompleteErdos

end
end
end _Consolidated_002

end _Consolidated_002
