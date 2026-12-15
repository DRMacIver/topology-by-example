/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06

/-!
# A KC, locally path connected space without KC square (TBE-OP-9474)

The space is the one-point compactification of `E = ℕ → ℝ` with the product topology.

* `E` is first countable and Hausdorff, so its one-point compactification is KC.
* A compact neighbourhood of `0` in `E` would contain the points `c • eₙ` for some coordinate
  `n` outside a finite set and all real `c`, so it would be unbounded in that coordinate; hence
  `E` is not locally compact and its one-point compactification is not Hausdorff. Being compact,
  it then has a compact diagonal that is not closed, so its square is not KC.
* Near a point of `E`, products of balls in finitely many coordinates are convex, hence path
  connected. An open set containing `∞` is path connected: from a point `y` of it, the ray that
  moves only a coordinate `m` outside a finite set of coordinates determining a neighbourhood of
  `y` inside the open set stays inside it, and tends to `∞` since compact sets of `E` are bounded
  in each coordinate.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OnePoint unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9474

/-- The countable power of the real line. -/
abbrev E : Type := ℕ → ℝ

/-- The ray from `y` moving only coordinate `m`. -/
def ray (y : E) (m : ℕ) (t : ℝ) : E := Function.update y m (y m + t)

/-- The ray leaves the other coordinates unchanged. -/
theorem ray_apply_of_ne {y : E} {m i : ℕ} (h : i ≠ m) (t : ℝ) : ray y m t i = y i :=
  Function.update_of_ne h _ _

/-- The moving coordinate of the ray. -/
theorem ray_apply_self (y : E) (m : ℕ) (t : ℝ) : ray y m t m = y m + t :=
  Function.update_self _ _ _

/-- The ray is continuous. -/
theorem continuous_ray (y : E) (m : ℕ) : Continuous (ray y m) :=
  continuous_const.update m (continuous_const.add continuous_id)

/-- The reparametrisation `[0, 1) → [0, ∞)`. -/
noncomputable def stretch (s : ℝ) : ℝ := s / (1 - s)

/-- The ray from `y` in coordinate `m`, parametrised by the unit interval and ending at `∞`. -/
noncomputable def rayFun (y : E) (m : ℕ) (s : I) : OnePoint E :=
  if (s : ℝ) = 1 then ∞ else ↑(ray y m (stretch s))

/-- The parametrised ray is continuous. -/
theorem continuous_rayFun (y : E) (m : ℕ) : Continuous (rayFun y m) := by
  refine continuous_iff_continuousAt.2 fun s ↦ ?_
  by_cases hs : (s : ℝ) = 1
  · have hs1 : s = 1 := Subtype.ext hs
    subst hs1
    have hval : rayFun y m 1 = ∞ := by simp [rayFun]
    rw [ContinuousAt, hval]
    refine (hasBasis_nhds_infty).tendsto_right_iff.2 fun C ⟨_, hCk⟩ ↦ ?_
    obtain ⟨B, hB⟩ := (hCk.image (continuous_apply m)).bddAbove
    set R : ℝ := max (B - y m) 0 + 1 with hR
    have hRpos : 0 < R := by positivity
    have hc : R / (R + 1) < 1 := by
      rw [div_lt_one (by linarith)]
      linarith
    filter_upwards [(continuous_subtypeVal.tendsto (1 : I)).eventually (lt_mem_nhds hc)]
      with s hs'
    by_cases h1 : (s : ℝ) = 1
    · simp [rayFun, h1]
    · refine Or.inl ⟨ray y m (stretch s), fun hC ↦ ?_, by simp [rayFun, h1]⟩
      have hle := hB ⟨_, hC, rfl⟩
      simp only [ray_apply_self] at hle
      have hs1 : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 h1
      have hpos : 0 < 1 - (s : ℝ) := by linarith
      have hstr : R < stretch s := by
        rw [stretch, lt_div_iff₀ hpos]
        rw [div_lt_iff₀ (by linarith)] at hs'
        linarith
      have : B - y m ≤ max (B - y m) 0 := le_max_left _ _
      linarith
  · have hopen : IsOpen {t : I | (t : ℝ) ≠ 1} :=
      (isClosed_singleton.preimage continuous_subtypeVal).isOpen_compl
    have heq : (fun t : I ↦ (↑(ray y m (stretch t)) : OnePoint E)) =ᶠ[𝓝 s] rayFun y m := by
      filter_upwards [hopen.mem_nhds hs] with t ht
      simp [rayFun, ht]
    refine ContinuousAt.congr ?_ heq
    refine continuous_coe.continuousAt.comp ((continuous_ray y m).continuousAt.comp ?_)
    exact continuousAt_subtypeVal.div (continuousAt_const.sub continuousAt_subtypeVal)
      (sub_ne_zero.2 (Ne.symm hs))

/-- The ray from `y` in coordinate `m`, as a path ending at `∞`. -/
noncomputable def rayPath (y : E) (m : ℕ) : Path (↑y : OnePoint E) ∞ where
  toFun := rayFun y m
  continuous_toFun := continuous_rayFun y m
  source' := by simp [rayFun, ray, stretch]
  target' := by simp [rayFun]

/-- A point outside a closed set has a neighbourhood, determined by finitely many coordinates,
missing the set. -/
theorem exists_finite_avoid {K : Set E} (hK : IsClosed K) {y : E} (hy : y ∉ K) :
    ∃ J : Set ℕ, J.Finite ∧ ∀ z : E, (∀ i ∈ J, z i = y i) → z ∉ K := by
  have h := hK.isOpen_compl.mem_nhds hy
  rw [nhds_pi, Filter.mem_pi] at h
  obtain ⟨J, hJ, t, ht, hsub⟩ := h
  refine ⟨J, hJ, fun z hz ↦ hsub fun i hi ↦ ?_⟩
  rw [hz i hi]
  exact mem_of_mem_nhds (ht i)

/-- An open set containing `∞` contains every point joined to `∞` inside it. -/
theorem joinedIn_infty {U : Set (OnePoint E)} (hUo : IsOpen U) (hU : ∞ ∈ U) {y : E}
    (hy : (y : OnePoint E) ∈ U) : JoinedIn U ∞ (y : OnePoint E) := by
  have hK : IsClosed (((↑) : E → OnePoint E) ⁻¹' U)ᶜ := ((isOpen_iff_of_mem hU).1 hUo).1
  obtain ⟨J, hJ, hJy⟩ := exists_finite_avoid hK (y := y) (by simpa using hy)
  obtain ⟨m, hm⟩ := hJ.infinite_compl.nonempty
  refine ⟨(rayPath y m).symm, fun s ↦ ?_⟩
  change rayFun y m (σ s) ∈ U
  by_cases hs : ((σ s : I) : ℝ) = 1
  · rw [show rayFun y m (σ s) = ∞ from ite_eq_left hs]
    exact hU
  · rw [show rayFun y m (σ s) = ↑(ray y m (stretch (σ s))) from ite_eq_right hs]
    have := hJy (ray y m (stretch (σ s))) fun i hi ↦
      ray_apply_of_ne (fun (h : i = m) ↦ hm (h ▸ hi)) _
    simpa using this

/-- The one-point compactification of `E` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (OnePoint E) := by
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.2 fun x U hU hx ↦ ?_
  induction x using OnePoint.rec with
  | infty =>
    refine mem_of_superset (hU.mem_nhds hx) fun z hz ↦ ?_
    induction z using OnePoint.rec with
    | infty => exact mem_pathComponentIn_self hx
    | coe y => exact joinedIn_infty hU hx hz
  | coe x =>
    have h : ((↑) : E → OnePoint E) ⁻¹' U ∈ 𝓝 x := (hU.preimage continuous_coe).mem_nhds hx
    rw [nhds_pi, Filter.mem_pi] at h
    obtain ⟨J, hJ, t, ht, hsub⟩ := h
    have hε : ∀ i, ∃ ε > 0, Metric.ball (x i) ε ⊆ t i := fun i ↦ Metric.mem_nhds_iff.1 (ht i)
    choose ε hεpos hεt using hε
    let V : Set E := J.pi fun i ↦ Metric.ball (x i) (ε i)
    have hxV : x ∈ V := fun i _ ↦ Metric.mem_ball_self (hεpos i)
    have hVU : ((↑) : E → OnePoint E) '' V ⊆ U := by
      rintro _ ⟨z, hz, rfl⟩
      exact hsub fun i hi ↦ hεt i (hz i hi)
    have hV : IsPathConnected (((↑) : E → OnePoint E) '' V) :=
      ((convex_pi fun i _ ↦ convex_ball (x i) (ε i)).isPathConnected ⟨x, hxV⟩).image
        continuous_coe
    refine mem_of_superset ?_ (hV.subset_pathComponentIn ⟨x, hxV, rfl⟩ hVU)
    exact (isOpen_image_coe.2 (isOpen_set_pi hJ fun i _ ↦ Metric.isOpen_ball)).mem_nhds
      ⟨x, hxV, rfl⟩

/-- The one-point compactification of `E` is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space (OnePoint E) := by
  intro _
  have : LocallyCompactSpace E := OnePoint.locallyCompactSpace_of_onePoint
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (0 : E)
  rw [nhds_pi, Filter.mem_pi] at hKn
  obtain ⟨J, hJ, t, ht, hsub⟩ := hKn
  obtain ⟨n, hn⟩ := hJ.infinite_compl.nonempty
  obtain ⟨B, hB⟩ := (hK.image (continuous_apply n)).bddAbove
  have hmem : (Pi.single n (B + 1) : E) ∈ K := hsub fun i hi ↦ by
    rw [Pi.single_eq_of_ne (fun (h : i = n) ↦ hn (h ▸ hi))]
    exact mem_of_mem_nhds (ht i)
  have := hB ⟨_, hmem, rfl⟩
  simp at this
  linarith

/-- A compact space with KC square is Hausdorff. -/
theorem t2Space_of_kcSquare {X : Type*} [TopologicalSpace X] [CompactSpace X]
    (h : TopologyByExample.KCSquare X) : T2Space X := by
  have hc : IsCompact (range fun x : X ↦ (x, x)) :=
    isCompact_range (continuous_id.prodMk continuous_id)
  rw [t2_iff_isClosed_diagonal, ← range_diag]
  exact h.kc.isClosed_of_isCompact _ hc

/-- Resolution of `TBE-OP-9474`: the one-point compactification of `ℕ → ℝ` is KC and locally
path connected and does not have a KC square. -/
theorem curated100Frontier9474 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9474 :=
  ⟨OnePoint E, inferInstance, TopologyByExample.OnePoint.kcSpace_of_t2_of_firstCountable,
    locallyPathConnectedSpace, fun h ↦ not_t2Space (t2Space_of_kcSquare h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9474
