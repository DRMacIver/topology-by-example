/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.SierpinskiContinuum
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08

/-!
# An arc connected Noetherian space that is not locally path connected (TBE-OP-10939)

Let `Y` be the product of the cofinite topologies on `ℕ` and on `ℝ`, and let `X` be its open
extension: a new point `p` is adjoined whose only neighbourhood is the whole space.

* `Y` is Noetherian, as a product of two Noetherian spaces, and so is `X`.
* `X` is arc connected. Every injective map from the unit interval to the cofinite topology on `ℝ`
  is continuous, which joins two points with the same first coordinate. Any point is joined to
  `p` by an arc that stays in one fibre `{n} × ℝ` before reaching `p`, because a map into `X` is
  continuous at a point sent to `p`; two points in different fibres are joined through `p`.
* `Y` is not locally path connected: every neighbourhood of a point contains points with
  different first coordinates, while every path in the countable T₁ space `CofiniteTopology ℕ`
  is constant by Sierpiński's theorem. Since `Y` is an open subspace of `X`, neither is `X`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10939

/-- The product of the cofinite topologies on `ℕ` and on `ℝ`. -/
abbrev Y : Type := CofiniteTopology ℕ × CofiniteTopology ℝ

/-- The open extension of `Y`. -/
abbrev X : Type := OpenExtension Y

/-- An injective map from a T₁ space to the cofinite topology on `ℝ` is continuous. -/
theorem continuous_of_injective {Z : Type*} [TopologicalSpace Z] [T1Space Z]
    {f : Z → CofiniteTopology ℝ} (hf : Injective f) : Continuous f := by
  refine continuous_def.2 fun s hs ↦ ?_
  rcases CofiniteTopology.isOpen_iff'.1 hs with rfl | hfin
  · simp
  · rw [← isClosed_compl_iff, ← preimage_compl]
    exact (hfin.preimage hf.injOn).isClosed

/-- The affine maps `t ↦ c + k t` with `k ≠ 0`, into the cofinite topology on `ℝ`, are
continuous on the unit interval. -/
theorem continuous_affine (c k : ℝ) (hk : k ≠ 0) :
    Continuous fun t : I ↦ CofiniteTopology.of (c + k * (t : ℝ)) := by
  refine continuous_of_injective fun s t h ↦ ?_
  have h' : c + k * (s : ℝ) = c + k * (t : ℝ) := CofiniteTopology.of.injective h
  exact Subtype.ext (mul_left_cancel₀ hk (add_left_cancel h'))

/-- A map into the open extension is continuous at a point sent to the new point. -/
theorem continuousAt_of_eq_point {f : I → X} {t : I} (h : f t = OpenExtension.point) :
    ContinuousAt f t := by
  unfold ContinuousAt
  rw [h, OpenExtension.nhds_point]
  exact tendsto_top

/-- A map into the open extension that agrees near `t` with a continuous map into `Y` is
continuous at `t`. -/
theorem continuousAt_of_eventuallyEq {f : I → X} {g : I → Y} {t : I} (hg : Continuous g)
    (h : ∀ᶠ s in 𝓝 t, f s = OpenExtension.some (g s)) : ContinuousAt f t :=
  ((OpenExtension.continuous_some.comp hg).continuousAt).congr (h.mono fun _ h ↦ h.symm)

/-- The arc from the new point to `y`, staying in the fibre of `y` away from its start. -/
noncomputable def arcFromPoint (y : Y) : I → X := fun t ↦
  if (t : ℝ) = 0 then OpenExtension.point
  else OpenExtension.some (y.1, CofiniteTopology.of (CofiniteTopology.of.symm y.2 + 1 - t))

theorem arcFromPoint_injective (y : Y) : Injective (arcFromPoint y) := by
  intro s t h
  unfold arcFromPoint at h
  by_cases hs : (s : ℝ) = 0 <;> by_cases ht : (t : ℝ) = 0
  · exact Subtype.ext (hs.trans ht.symm)
  · simp only [hs, ht, ite_true, ite_false] at h
    exact (OpenExtension.point_ne_some _ h).elim
  · simp only [hs, ht, ite_true, ite_false] at h
    exact (OpenExtension.some_ne_point _ h).elim
  · simp only [hs, ht, ite_false] at h
    have h1 := (Prod.ext_iff.1 (OpenExtension.some_injective h)).2
    have h2 := CofiniteTopology.of.injective h1
    exact Subtype.ext (by linarith)

theorem continuous_arcFromPoint (y : Y) : Continuous (arcFromPoint y) := by
  refine continuous_iff_continuousAt.2 fun t ↦ ?_
  by_cases ht : (t : ℝ) = 0
  · exact continuousAt_of_eq_point (by simp [arcFromPoint, ht])
  · refine continuousAt_of_eventuallyEq (g := fun s : I ↦ (y.1, CofiniteTopology.of
      (CofiniteTopology.of.symm y.2 + 1 + (-1) * (s : ℝ))))
      (continuous_const.prodMk (continuous_affine _ _ (by norm_num))) ?_
    have hopen : IsOpen {s : I | (s : ℝ) ≠ 0} := isOpen_ne_fun continuous_subtypeVal
      continuous_const
    filter_upwards [hopen.mem_nhds ht] with s hs
    simp only [arcFromPoint, hs, ite_false]
    congr 3
    ring

/-- The arc from the new point to `y` as a path. -/
noncomputable def pathFromPoint (y : Y) :
    Path (OpenExtension.point : X) (OpenExtension.some y) where
  toFun := arcFromPoint y
  continuous_toFun := continuous_arcFromPoint y
  source' := by simp [arcFromPoint]
  target' := by simp [arcFromPoint]

/-- The arc through the new point between two points in different fibres. -/
noncomputable def arcThrough (y z : Y) : I → X := fun t ↦
  if (t : ℝ) < 1 / 2 then
    OpenExtension.some (y.1, CofiniteTopology.of (CofiniteTopology.of.symm y.2 + t))
  else if (t : ℝ) = 1 / 2 then OpenExtension.point
  else OpenExtension.some (z.1, CofiniteTopology.of (CofiniteTopology.of.symm z.2 + 1 - t))

theorem arcThrough_of_lt {y z : Y} {t : I} (h : (t : ℝ) < 1 / 2) :
    arcThrough y z t =
      OpenExtension.some (y.1, CofiniteTopology.of (CofiniteTopology.of.symm y.2 + t)) := by
  simp only [arcThrough, h, ite_true]

theorem arcThrough_of_eq {y z : Y} {t : I} (h : (t : ℝ) = 1 / 2) :
    arcThrough y z t = OpenExtension.point := by
  unfold arcThrough
  rw [ite_eq_right_of_eq_false _ _ (eq_false (by linarith)), ite_eq_left_of_eq_true _ _ (eq_true h)]

theorem arcThrough_of_gt {y z : Y} {t : I} (h : 1 / 2 < (t : ℝ)) :
    arcThrough y z t =
      OpenExtension.some (z.1, CofiniteTopology.of (CofiniteTopology.of.symm z.2 + 1 - t)) := by
  have h' : ¬ (t : ℝ) < 1 / 2 := by linarith
  have h'' : ¬ (t : ℝ) = 1 / 2 := by linarith
  simp only [arcThrough, h', h'', ite_false]

theorem arcThrough_injective {y z : Y} (hyz : y.1 ≠ z.1) : Injective (arcThrough y z) := by
  intro s t h
  rcases lt_trichotomy (s : ℝ) (1 / 2) with hs | hs | hs <;>
    rcases lt_trichotomy (t : ℝ) (1 / 2) with ht | ht | ht
  · rw [arcThrough_of_lt hs, arcThrough_of_lt ht] at h
    have h2 := CofiniteTopology.of.injective (Prod.ext_iff.1 (OpenExtension.some_injective h)).2
    exact Subtype.ext (by linarith)
  · rw [arcThrough_of_lt hs, arcThrough_of_eq ht] at h
    exact (OpenExtension.some_ne_point _ h).elim
  · rw [arcThrough_of_lt hs, arcThrough_of_gt ht] at h
    exact (hyz (Prod.ext_iff.1 (OpenExtension.some_injective h)).1).elim
  · rw [arcThrough_of_eq hs, arcThrough_of_lt ht] at h
    exact (OpenExtension.point_ne_some _ h).elim
  · exact Subtype.ext (hs.trans ht.symm)
  · rw [arcThrough_of_eq hs, arcThrough_of_gt ht] at h
    exact (OpenExtension.point_ne_some _ h).elim
  · rw [arcThrough_of_gt hs, arcThrough_of_lt ht] at h
    exact (hyz (Prod.ext_iff.1 (OpenExtension.some_injective h)).1.symm).elim
  · rw [arcThrough_of_gt hs, arcThrough_of_eq ht] at h
    exact (OpenExtension.some_ne_point _ h).elim
  · rw [arcThrough_of_gt hs, arcThrough_of_gt ht] at h
    have h2 := CofiniteTopology.of.injective (Prod.ext_iff.1 (OpenExtension.some_injective h)).2
    exact Subtype.ext (by linarith)

theorem continuous_arcThrough (y z : Y) : Continuous (arcThrough y z) := by
  refine continuous_iff_continuousAt.2 fun t ↦ ?_
  rcases lt_trichotomy (t : ℝ) (1 / 2) with ht | ht | ht
  · refine continuousAt_of_eventuallyEq (g := fun s : I ↦ (y.1, CofiniteTopology.of
      (CofiniteTopology.of.symm y.2 + 1 * (s : ℝ))))
      (continuous_const.prodMk (continuous_affine _ _ one_ne_zero)) ?_
    have hopen : IsOpen {s : I | (s : ℝ) < 1 / 2} :=
      isOpen_lt continuous_subtypeVal continuous_const
    filter_upwards [hopen.mem_nhds ht] with s hs
    rw [arcThrough_of_lt hs, one_mul]
  · exact continuousAt_of_eq_point (arcThrough_of_eq ht)
  · refine continuousAt_of_eventuallyEq (g := fun s : I ↦ (z.1, CofiniteTopology.of
      (CofiniteTopology.of.symm z.2 + 1 + (-1) * (s : ℝ))))
      (continuous_const.prodMk (continuous_affine _ _ (by norm_num))) ?_
    have hopen : IsOpen {s : I | 1 / 2 < (s : ℝ)} :=
      isOpen_lt continuous_const continuous_subtypeVal
    filter_upwards [hopen.mem_nhds ht] with s hs
    rw [arcThrough_of_gt hs]
    congr 3
    ring

/-- The open extension of `Y` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with _ | x <;> rcases y with _ | y
  · exact (hxy rfl).elim
  · exact ⟨pathFromPoint y, arcFromPoint_injective y⟩
  · exact ⟨(pathFromPoint x).symm,
      (arcFromPoint_injective x).comp unitInterval.symm_involutive.injective⟩
  · by_cases h1 : x.1 = y.1
    · have h2 : CofiniteTopology.of.symm x.2 ≠ CofiniteTopology.of.symm y.2 := by
        intro h
        exact hxy (congrArg OpenExtension.some
          (Prod.ext h1 (CofiniteTopology.of.symm.injective h)))
      let k := CofiniteTopology.of.symm y.2 - CofiniteTopology.of.symm x.2
      have hk : k ≠ 0 := sub_ne_zero.2 (Ne.symm h2)
      let γ : Path (OpenExtension.some x : X) (OpenExtension.some y) :=
        { toFun := fun t ↦ OpenExtension.some (x.1, CofiniteTopology.of
            (CofiniteTopology.of.symm x.2 + k * (t : ℝ)))
          continuous_toFun := OpenExtension.continuous_some.comp
            (continuous_const.prodMk (continuous_affine _ _ hk))
          source' := by simp
          target' := by
            simp only [Icc.coe_one, mul_one, k, add_sub_cancel, Equiv.apply_symm_apply]
            rw [h1] }
      refine ⟨γ, fun s t h ↦ ?_⟩
      have h3 := CofiniteTopology.of.injective
        (Prod.ext_iff.1 (OpenExtension.some_injective h)).2
      exact Subtype.ext (mul_left_cancel₀ hk (add_left_cancel h3))
    · refine ⟨{ toFun := arcThrough x y
                continuous_toFun := continuous_arcThrough x y
                source' := by
                  rw [arcThrough_of_lt (by norm_num)]
                  simp only [Icc.coe_zero, add_zero, Equiv.apply_symm_apply]
                  rfl
                target' := by
                  rw [arcThrough_of_gt (by norm_num)]
                  simp only [Icc.coe_one, add_sub_cancel_right, Equiv.apply_symm_apply]
                  rfl }, arcThrough_injective h1⟩

/-- The product of the cofinite topologies on `ℕ` and `ℝ` is not locally path connected. -/
theorem not_locallyPathConnectedSpace_Y : ¬ LocallyPathConnectedSpace Y := by
  intro h
  let y : Y := (CofiniteTopology.of 0, CofiniteTopology.of 0)
  obtain ⟨W, ⟨hW, hWc⟩, -⟩ := (h.path_connected_basis y).mem_iff.1 univ_mem
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hW
  rw [CofiniteTopology.nhds_eq, mem_sup] at hu
  have hev : ∀ᶠ n : CofiniteTopology ℕ in cofinite, n ∈ u ∧ n ≠ CofiniteTopology.of 0 :=
    Filter.Eventually.and hu.2 (Filter.eventually_cofinite_ne _)
  obtain ⟨n, hnu, hn⟩ := hev.exists
  have hy : y ∈ W := huv ⟨mem_pure.1 hu.1, mem_of_mem_nhds hv⟩
  have hz : ((n : CofiniteTopology ℕ), (CofiniteTopology.of 0 : CofiniteTopology ℝ)) ∈ W :=
    huv ⟨hnu, mem_of_mem_nhds hv⟩
  have hj := ((hWc.joinedIn _ hy _ hz).joined).map continuous_fst
  exact hn (Joined.eq_of_countable hj).symm

/-- TBE-OP-10939 holds: there is an arc connected Noetherian space that is not locally path
connected. -/
theorem curated100Frontier10939 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10939 :=
  ⟨X, inferInstance, injectivelyPathConnectedSpace, inferInstance,
    fun h ↦ not_locallyPathConnectedSpace_Y (OpenExtension.locallyPathConnectedSpace_iff.1 h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10939
