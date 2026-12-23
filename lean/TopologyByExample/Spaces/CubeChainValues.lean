/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountablyCompactChains
public import TopologyByExample.Spaces.HomogeneousCellularity.Properties
public import TopologyByExample.Spaces.SparseTwin011
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.ContinuumCube
public import TopologyByExample.Theorems.TailCleanupMainClosures

/-!
# Large cubes in a homogeneous compactum and in a cube chain

The homogeneous compactum of cellularity `ℵ₁` contains a copy of the Cantor cube of weight
`2 ^ ℵ₁`, and the products and chains built from the cube `[0, 1] ^ [0, 1]` contain the Cantor
cube of weight `𝔠`. So all of them contain a copy of `βℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- A space containing a copy of a space that contains `βℕ` contains `βℕ`. -/
private theorem containsBetaNat_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsEmbedding f) (h : ContainsBetaNat X) :
    ContainsBetaNat Y := by
  obtain ⟨g, hg⟩ := h.out
  exact ⟨f ∘ g, hf.comp hg⟩

namespace HomogeneousCellularity

open Classical in
/-- The cube of the copies of a row without constraints. -/
private theorem exists_isEmbedding_cube {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    ∃ f : (CopyIdx κ → Bool) → RowSpace κ, IsEmbedding f := by
  have hne_L : Nonempty (Level κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_level]
    exact (lt_of_le_of_lt zero_le (Order.lt_succ κ)).ne'
  have hne_V : Nonempty (ValIdx κ) := by
    rw [← Cardinal.mk_ne_zero_iff, mk_valIdx]
    exact (lt_of_lt_of_le (Cardinal.natCast_lt_aleph0 (n := 0)) hκ).ne'
  obtain ⟨α₀⟩ := hne_L
  obtain ⟨i₀⟩ := hne_V
  have hpsi : ∀ _i : ValIdx κ, ∀ s ∈ (Formula.top : Formula (Row κ) (ValIdx κ)).support,
      s.level < α₀ := fun _ _ hs ↦ by simp only [Formula.support_top, Finset.notMem_empty] at hs
  let r : CopyIdx κ → Row κ := Row.mkOfLevel α₀ (fun _ ↦ Formula.top) hpsi
  have hr : Function.Injective r := Row.mkOfLevel_injective_copy α₀ _ hpsi
  let F (b : CopyIdx κ → Bool) (s : Row κ) : BlankOr (ValIdx κ) :=
    if h : ∃ c, r c = s ∧ b c = true then BlankOr.val i₀ else BlankOr.blank
  have hF (b : CopyIdx κ → Bool) (c : CopyIdx κ) :
      F b (r c) = if b c = true then BlankOr.val i₀ else BlankOr.blank := by
    have h : (∃ d, r d = r c ∧ b d = true) ↔ b c = true :=
      ⟨fun ⟨d, hd, hb⟩ ↦ hr hd ▸ hb, fun hb ↦ ⟨c, rfl, hb⟩⟩
    simp only [F, h, dite_eq_ite]
  have hmem (b : CopyIdx κ → Bool) (s : Row κ) (j : ValIdx κ) (hj : F b s = BlankOr.val j) :
      (s.formula j).eval (F b) := by
    by_cases h : ∃ c, r c = s ∧ b c = true
    · obtain ⟨c, rfl, -⟩ := h
      rw [Row.formula_mkOfLevel_eval]
      exact Formula.eval_top _
    · simp only [F, h, ↓reduceDIte] at hj
      exact (BlankOr.blank_ne_val j hj).elim
  let f (b : CopyIdx κ → Bool) : RowSpace κ := ⟨F b, fun s j ↦ hmem b s j⟩
  have hc : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun s ↦ ?_) _
    by_cases h : ∃ c, r c = s
    · obtain ⟨c, rfl⟩ := h
      simp only [hF]
      exact (continuous_of_discreteTopology (f := fun t : Bool ↦
        if t = true then (BlankOr.val i₀ : BlankOr (ValIdx κ)) else BlankOr.blank)).comp
          (continuous_apply c)
    · have h' (b : CopyIdx κ → Bool) : F b s = BlankOr.blank :=
        dite_eq_right fun ⟨c, hc, _⟩ ↦ h ⟨c, hc⟩
      simp only [h']
      exact continuous_const
  refine ⟨f, (hc.isClosedEmbedding fun b b' h ↦ funext fun c ↦ ?_).isEmbedding⟩
  have h1 : F b (r c) = F b' (r c) := congrFun (congrArg Subtype.val h) (r c)
  rw [hF, hF] at h1
  cases hb : b c <;> cases hb' : b' c <;>
    simp only [hb, hb', Bool.false_eq_true, ↓reduceIte] at h1 ⊢
  · exact (BlankOr.blank_ne_val i₀ h1).elim
  · exact (BlankOr.blank_ne_val i₀ h1.symm).elim

/-- The homogeneous compactum of cellularity `ℵ₁` contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat HomogeneousCellularityAlephOne := by
  classical
  obtain ⟨f, hf⟩ := exists_isEmbedding_cube (κ := Order.succ ℵ₀) (Order.le_succ ℵ₀)
  have hc : #ℝ ≤ #(CopyIdx (Order.succ ℵ₀)) := by
    rw [mk_copyIdx, lambdaCard, mk_real, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero (Order.le_succ ℵ₀)
  obtain ⟨j⟩ := Cardinal.le_def _ _ |>.1 hc
  let g (b : ℝ → Bool) (c : CopyIdx (Order.succ ℵ₀)) : Bool :=
    if h : c ∈ range j then b (Classical.choose h) else false
  have hg (b : ℝ → Bool) (x : ℝ) : g b (j x) = b x := by
    have h : j x ∈ range j := mem_range_self x
    simp only [g, h, ↓reduceDIte]
    exact congrArg b (j.injective (Classical.choose_spec h))
  have hgc : Continuous g := by
    refine continuous_pi fun c ↦ ?_
    by_cases h : c ∈ range j
    · simp only [g, h, ↓reduceDIte]
      exact continuous_apply _
    · simp only [g, h, ↓reduceDIte]
      exact continuous_const
  have hge : IsEmbedding g := (hgc.isClosedEmbedding fun b b' h ↦ funext fun x ↦ by
    rw [← hg b x, ← hg b' x, h]).isEmbedding
  exact containsBetaNat_of_isEmbedding (hf.comp hge) CantorCubeContinuum.containsBetaNat

/-- The homogeneous compactum of cellularity `ℵ₁` is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace :
    ¬ SequentiallyDiscreteSpace HomogeneousCellularityAlephOne := fun h ↦ by
  classical
  obtain ⟨f, hf⟩ := exists_isEmbedding_cube (κ := Order.succ ℵ₀) (Order.le_succ ℵ₀)
  have hc : ℵ₀ ≤ #(CopyIdx (Order.succ ℵ₀)) := by
    rw [mk_copyIdx]
    exact aleph0_le_lambdaCard _ (Order.le_succ ℵ₀)
  have : Infinite (CopyIdx (Order.succ ℵ₀)) := infinite_iff.2 hc
  let c := Infinite.natEmbedding (CopyIdx (Order.succ ℵ₀))
  have ht : Tendsto (fun n i ↦ decide (c n = i)) atTop (𝓝 fun _ ↦ false) := by
    refine tendsto_pi_nhds.2 fun i ↦ tendsto_nhds_of_eventually_eq ?_
    by_cases hi : ∃ n, c n = i
    · obtain ⟨m, rfl⟩ := hi
      exact (eventually_gt_atTop m).mono fun n hn ↦
        decide_eq_false (c.injective.ne hn.ne')
    · exact Eventually.of_forall fun n ↦ decide_eq_false fun h' ↦ hi ⟨n, h'⟩
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ ((hf.continuous.tendsto _).comp ht)).exists
  have h1 := congrFun (hf.injective hn) (c n)
  simp only [decide_true, Bool.true_eq_false] at h1

end HomogeneousCellularity

/-- The cube `[0, 1] ^ [0, 1]` contains a copy of `βℕ`. -/
private theorem containsBetaNat_continuumCube : ContainsBetaNat ContinuumCube := by
  obtain ⟨e⟩ : Nonempty (unitInterval ≃ ℝ) :=
    Cardinal.eq.1 ((mk_Icc_real zero_lt_one).trans mk_real.symm)
  let g (b : ℝ → Bool) (x : unitInterval) : unitInterval := if b (e x) = true then 1 else 0
  have hg : Continuous g := continuous_pi fun x ↦
    (continuous_of_discreteTopology (f := fun t : Bool ↦
      if t = true then (1 : unitInterval) else 0)).comp (continuous_apply (e x))
  refine containsBetaNat_of_isEmbedding (hg.isClosedEmbedding fun b b' h ↦ funext fun x ↦ ?_
    ).isEmbedding CantorCubeContinuum.containsBetaNat
  have h1 := congrFun h (e.symm x)
  simp only [g, Equiv.apply_symm_apply] at h1
  cases hb : b x <;> cases hb' : b' x <;> simp [hb, hb'] at h1 ⊢

namespace DenseConvexCubeProduct

/-- The product of the dense convex set with the cube contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat (DenseConvexSet × ContinuumCube) :=
  containsBetaNat_of_isEmbedding (isEmbedding_prodMkRight (Classical.arbitrary DenseConvexSet))
    containsBetaNat_continuumCube

/-- The horizontal sections of the product. -/
private theorem isPreconnected_section (q : ContinuumCube) :
    IsPreconnected (range fun x : DenseConvexSet ↦ (x, q)) :=
  isPreconnected_range (by fun_prop)

private theorem nontrivial_denseConvexSet : Nontrivial DenseConvexSet := by
  by_contra h
  rw [not_nontrivial_iff_subsingleton] at h
  have h1 : (range (Subtype.val : DenseConvexSet → ContinuumCube)).Subsingleton :=
    subsingleton_range _
  have h2 := h1.closure
  rw [denseRange_val.closure_range] at h2
  have h3 := h2 (mem_univ fun _ ↦ 0) (mem_univ fun _ ↦ 1)
  exact zero_ne_one (congrFun h3 0)

private theorem uncountable_continuumCube : Uncountable ContinuumCube := by
  rw [← Cardinal.aleph0_lt_mk_iff, ContinuumCube.cardinality]
  exact aleph0_lt_continuum.trans (cantor _)

/-- The product has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬ HasCountableDispersionSet (DenseConvexSet × ContinuumCube) := by
  have := uncountable_continuumCube
  refine TailCleanupMainClosures.not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun q : ContinuumCube ↦ range fun x : DenseConvexSet ↦ (x, q)) (fun p q hpq ↦ ?_)
    isPreconnected_section fun q h ↦ ?_
  · refine disjoint_left.2 ?_
    rintro _ ⟨x, rfl⟩ ⟨y, h⟩
    exact hpq (congrArg Prod.snd h).symm
  · have := nontrivial_denseConvexSet
    obtain ⟨x, y, hxy⟩ := exists_pair_ne DenseConvexSet
    exact hxy (congrArg Prod.fst (h ⟨x, rfl⟩ ⟨y, rfl⟩))

end DenseConvexCubeProduct

namespace CubeChain

/-- The cube chain contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat CubeChain :=
  containsBetaNat_of_isEmbedding (data.closedEmbedding_chart 0).isEmbedding
    DenseConvexCubeProduct.containsBetaNat

/-- The cube chain has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet CubeChain := by
  have := DenseConvexCubeProduct.uncountable_continuumCube
  refine TailCleanupMainClosures.not_hasCountableDispersionSet_of_disjoint_preconnected
    (fun q : ContinuumCube ↦ data.chart 0 '' range fun x : DenseConvexSet ↦ (x, q))
    (fun p q hpq ↦ ?_) (fun q ↦ (DenseConvexCubeProduct.isPreconnected_section q).image _
      (data.continuous_chart 0).continuousOn) fun q h ↦ ?_
  · refine disjoint_left.2 ?_
    rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩ ⟨_, ⟨y, rfl⟩, h⟩
    exact hpq (congrArg Prod.snd ((data.closedEmbedding_chart 0).injective h)).symm
  · have := DenseConvexCubeProduct.nontrivial_denseConvexSet
    obtain ⟨x, y, hxy⟩ := exists_pair_ne DenseConvexSet
    exact hxy (congrArg Prod.fst ((data.closedEmbedding_chart 0).injective
      (h ⟨_, ⟨x, rfl⟩, rfl⟩ ⟨_, ⟨y, rfl⟩, rfl⟩)))

end CubeChain

end TopologyByExample
