/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CoveringDimCountableSum
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.CutPoints

/-!
# The convergent bouquet of cubes

The **convergent bouquet of cubes** is the subspace `CubeBouquet` of `ℕ → ℕ → ℝ` (product
topology) of the arrays `x` with entries in `[0, 1]`, with `x m j = 0` whenever `m ≤ j`, and with
at most one nonzero row. Its points with all rows other than the `m`-th zero form a copy of the
cube `[0, 1]^m` (the `m`-th cube, `cubeIncl m`); the cubes meet only at the origin, and every
neighbourhood of the origin contains all but finitely many of them.

We prove:

* it is compact, metrizable, contractible (the straight-line contraction to the origin) and
  locally connected;
* it has the fixed-point property (Brouwer's theorem on the cube containing the image of the
  origin);
* it is countable-dimensional but not finite-dimensional (it contains closed `n`-cubes for every
  `n`);
* the origin is a cut point;
* it is not rigid (swapping two coordinates of the second cube).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function unitInterval

namespace TopologyByExample

/-- The points of the convergent bouquet of cubes inside `ℕ → ℕ → ℝ`. -/
def cubeBouquetSet : Set (ℕ → ℕ → ℝ) :=
  {x | (∀ m j, x m j ∈ Icc (0 : ℝ) 1) ∧ (∀ m j, m ≤ j → x m j = 0) ∧
    ∀ m m' j j', m ≠ m' → x m j = 0 ∨ x m' j' = 0}

/-- The **convergent bouquet of cubes**. -/
abbrev CubeBouquet : Type := ↥cubeBouquetSet

namespace CubeBouquet

theorem continuous_coord (m j : ℕ) : Continuous fun x : ℕ → ℕ → ℝ ↦ x m j := by
  fun_prop

theorem isClosed_cubeBouquetSet : IsClosed cubeBouquetSet := by
  rw [cubeBouquetSet, ofPred_and, ofPred_and]
  refine IsClosed.inter ?_ (IsClosed.inter ?_ ?_)
  · simp only [ofPred_forall]
    exact isClosed_iInter fun m ↦ isClosed_iInter fun j ↦
      isClosed_Icc.preimage (continuous_coord m j)
  · simp only [ofPred_forall]
    exact isClosed_iInter fun m ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_coord m j) continuous_const
  · simp only [ofPred_forall, ofPred_or]
    exact isClosed_iInter fun m ↦ isClosed_iInter fun m' ↦ isClosed_iInter fun j ↦
      isClosed_iInter fun j' ↦ isClosed_iInter fun _ ↦
        (isClosed_eq (continuous_coord m j) continuous_const).union
          (isClosed_eq (continuous_coord m' j') continuous_const)

/-- The convergent bouquet of cubes is compact. -/
theorem compactSpace : CompactSpace CubeBouquet := by
  refine isCompact_iff_compactSpace.1 (IsCompact.of_isClosed_subset
    (isCompact_univ_pi fun _ : ℕ ↦ isCompact_univ_pi fun _ : ℕ ↦
      (isCompact_Icc : IsCompact (Icc (0 : ℝ) 1))) isClosed_cubeBouquetSet
    fun x hx ↦ ?_)
  exact mem_univ_pi.2 fun m ↦ mem_univ_pi.2 fun j ↦ hx.1 m j

instance : CompactSpace CubeBouquet := compactSpace

/-- The convergent bouquet of cubes is metrizable. -/
theorem metrizableSpace : MetrizableSpace CubeBouquet := inferInstance

theorem zero_mem : (0 : ℕ → ℕ → ℝ) ∈ cubeBouquetSet :=
  ⟨fun _ _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ rfl, fun _ _ _ _ _ ↦ Or.inl rfl⟩

/-- The origin. -/
def origin : CubeBouquet := ⟨0, zero_mem⟩

/-- The basis point with a single coordinate `1` in row `m`, column `j < m`. -/
def basisPt (m j : ℕ) (hj : j < m) : CubeBouquet :=
  ⟨fun m' j' ↦ if m' = m ∧ j' = j then 1 else 0, by
    refine ⟨fun m' j' ↦ ?_, fun m' j' h ↦ ?_, fun m₁ m₂ j₁ j₂ h ↦ ?_⟩
    · dsimp only
      split_ifs <;> simp
    · simp only [ite_eq_right_iff]
      rintro ⟨rfl, rfl⟩; omega
    · by_cases h1 : m₁ = m
      · right; simp only [ite_eq_right_iff]; rintro ⟨rfl, -⟩; exact absurd h1 h
      · left; simp only [ite_eq_right_iff]; rintro ⟨h', -⟩; exact absurd h' h1⟩

instance : Nonempty CubeBouquet := ⟨origin⟩

instance : Nontrivial CubeBouquet :=
  ⟨⟨origin, basisPt 1 0 one_pos, fun h ↦ by
    have := congrFun (congrFun (congrArg Subtype.val h) 1) 0
    simp [origin, basisPt] at this⟩⟩

/-! ### Contraction -/

/-- Scaling a point of the bouquet by `t ∈ [0, 1]`. -/
def scale (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) (x : CubeBouquet) : CubeBouquet :=
  ⟨fun m j ↦ t * x.val m j, by
    obtain ⟨h1, h2, h3⟩ := x.property
    refine ⟨fun m j ↦ ⟨mul_nonneg ht.1 (h1 m j).1, ?_⟩, fun m j h ↦ by simp [h2 m j h],
      fun m m' j j' h ↦ (h3 m m' j j' h).imp (fun h ↦ by simp [h]) fun h ↦ by simp [h]⟩
    exact (mul_le_of_le_one_left (h1 m j).1 ht.2).trans (h1 m j).2⟩

/-- The convergent bouquet of cubes is contractible. -/
theorem contractibleSpace : ContractibleSpace CubeBouquet := by
  refine (contractible_iff_id_nullhomotopic CubeBouquet).2 ⟨origin, ⟨?_⟩⟩
  exact
    { toFun := fun p ↦ scale (σ p.1) (σ p.1).property p.2
      continuous_toFun := by
        refine Continuous.subtype_mk (continuous_pi fun m ↦ continuous_pi fun j ↦ ?_) _
        exact (continuous_subtypeVal.comp (continuous_symm.comp continuous_fst)).mul
          ((continuous_coord m j).comp (continuous_subtypeVal.comp continuous_snd))
      map_zero_left := fun x ↦ by
        apply Subtype.ext; funext m j; simp [scale]
      map_one_left := fun x ↦ by
        apply Subtype.ext; funext m j; simp [scale, origin] }

instance : ContractibleSpace CubeBouquet := contractibleSpace

/-! ### Local connectedness -/

theorem starConvex_cubeBouquetSet : StarConvex ℝ 0 cubeBouquetSet := by
  intro y hy a b ha hb hab
  simp only [smul_zero, zero_add]
  have hb1 : b ≤ 1 := by linarith
  exact (scale b ⟨hb, hb1⟩ ⟨y, hy⟩).property

theorem eq_zero_of_pos {x : ℕ → ℕ → ℝ} (hx : x ∈ cubeBouquetSet) {m₀ j₀ : ℕ}
    (h : 0 < x m₀ j₀) {m : ℕ} (hm : m ≠ m₀) (j : ℕ) : x m j = 0 :=
  (hx.2.2 m₀ m j₀ j hm.symm).resolve_left h.ne'

theorem convex_inter_pos (m₀ j₀ : ℕ) :
    Convex ℝ (cubeBouquetSet ∩ {y | 0 < y m₀ j₀}) := by
  intro y ⟨hy, hy0⟩ z ⟨hz, hz0⟩ a b ha hb hab
  refine ⟨⟨fun m j ↦ ?_, fun m j h ↦ ?_, fun m m' j j' h ↦ ?_⟩, ?_⟩
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    obtain ⟨hy0', hy1⟩ := hy.1 m j
    obtain ⟨hz0', hz1⟩ := hz.1 m j
    exact ⟨add_nonneg (mul_nonneg ha hy0') (mul_nonneg hb hz0'),
      by linarith [mul_le_of_le_one_right ha hy1, mul_le_of_le_one_right hb hz1]⟩
  · simp [hy.2.1 m j h, hz.2.1 m j h]
  · have key : ∀ k, k ≠ m₀ → ∀ i, (a • y + b • z) k i = 0 := fun k hk i ↦ by
      simp [eq_zero_of_pos hy hy0 hk i, eq_zero_of_pos hz hz0 hk i]
    by_cases hm : m = m₀
    · exact Or.inr (key m' (fun h' ↦ h (hm.trans h'.symm)) j')
    · exact Or.inl (key m hm j)
  · change 0 < a * y m₀ j₀ + b * z m₀ j₀
    rcases ha.lt_or_eq with ha' | rfl
    · nlinarith [mul_pos ha' hy0, mul_nonneg hb hz0.le]
    · simp only [zero_add] at hab
      subst hab
      simpa using hz0

/-- The convergent bouquet of cubes is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace CubeBouquet := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun x U hU ↦ ?_
  obtain ⟨u, hu, huU⟩ := mem_nhds_subtype _ _ _ |>.1 hU
  obtain ⟨s, ⟨hs, hsc⟩, hsu⟩ := (LocallyConvexSpace.convex_basis (𝕜 := ℝ) x.val).mem_iff.1 hu
  have hxO : x.val ∈ interior s := mem_interior_iff_mem_nhds.2 hs
  have hOc : Convex ℝ (interior s) := hsc.interior
  by_cases hx0 : x.val = 0
  · refine ⟨Subtype.val ⁻¹' interior s, fun y hy ↦ huU (hsu (interior_subset hy)),
      isOpen_interior.preimage continuous_subtypeVal, hxO, ⟨x, hxO⟩, ?_⟩
    rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe]
    have hst : StarConvex ℝ 0 (cubeBouquetSet ∩ interior s) :=
      StarConvex.inter starConvex_cubeBouquetSet (hOc.starConvex (hx0 ▸ hxO))
    exact (StarConvex.isPathConnected hst ⟨zero_mem, hx0 ▸ hxO⟩).isConnected
      |>.isPreconnected
  · obtain ⟨m₀, hm₀⟩ := Function.ne_iff.1 hx0
    obtain ⟨j₀, hj₀⟩ := Function.ne_iff.1 hm₀
    have hpos : 0 < x.val m₀ j₀ := lt_of_le_of_ne (x.property.1 m₀ j₀).1 (Ne.symm hj₀)
    let O : Set (ℕ → ℕ → ℝ) := interior s ∩ {y | 0 < y m₀ j₀}
    have hOo : IsOpen O :=
      isOpen_interior.inter (isOpen_lt continuous_const (continuous_coord m₀ j₀))
    refine ⟨Subtype.val ⁻¹' O, fun y hy ↦ huU (hsu (interior_subset hy.1)),
      hOo.preimage continuous_subtypeVal, ⟨hxO, hpos⟩, ⟨x, hxO, hpos⟩, ?_⟩
    rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe]
    have : cubeBouquetSet ∩ O = interior s ∩ (cubeBouquetSet ∩ {y | 0 < y m₀ j₀}) := by
      ext y; simp only [O, mem_inter_iff]; tauto
    rw [this]
    exact (hOc.inter (convex_inter_pos m₀ j₀)).isPreconnected

instance : LocallyConnectedSpace CubeBouquet := locallyConnectedSpace

/-! ### The cubes -/

/-- The `m`-th cube, as a map from `[0, 1]^m`. -/
def cubeIncl (m : ℕ) (v : Fin m → I) : CubeBouquet :=
  ⟨fun m' j ↦ if h : m' = m ∧ j < m then (v ⟨j, h.2⟩ : ℝ) else 0, by
    refine ⟨fun m' j ↦ ?_, fun m' j h ↦ ?_, fun m₁ m₂ j₁ j₂ h ↦ ?_⟩
    · dsimp only
      split_ifs
      · exact (v _).property
      · exact ⟨le_rfl, zero_le_one⟩
    · dsimp only
      simp only [dite_eq_right_iff]; rintro ⟨rfl, h'⟩; omega
    · dsimp only
      by_cases h1 : m₁ = m
      · right; simp only [dite_eq_right_iff]
        rintro ⟨h', -⟩; exact absurd (h1.trans h'.symm) h
      · left; simp only [dite_eq_right_iff]
        rintro ⟨h', -⟩; exact absurd h' h1⟩

/-- The projection onto the `m`-th cube. -/
def cubeProj (m : ℕ) (x : CubeBouquet) : Fin m → I := fun j ↦ ⟨x.val m j, x.property.1 m j⟩

theorem continuous_cubeIncl (m : ℕ) : Continuous (cubeIncl m) := by
  refine Continuous.subtype_mk (continuous_pi fun m' ↦ continuous_pi fun j ↦ ?_) _
  by_cases h : m' = m ∧ j < m
  · simp only [h, and_self, dite_true]
    exact continuous_subtypeVal.comp (continuous_apply _)
  · simp only [h, dite_false]
    exact continuous_const

theorem continuous_cubeProj (m : ℕ) : Continuous (cubeProj m) :=
  continuous_pi fun j ↦ ((continuous_coord m j).comp continuous_subtypeVal).subtype_mk _

theorem cubeProj_cubeIncl (m : ℕ) (v : Fin m → I) : cubeProj m (cubeIncl m v) = v := by
  funext j
  apply Subtype.ext
  simp [cubeProj, cubeIncl, j.isLt]

/-- The points of the `m`-th cube. -/
def InCube (m : ℕ) (x : CubeBouquet) : Prop := ∀ m', m' ≠ m → ∀ j, x.val m' j = 0

theorem cubeIncl_cubeProj {m : ℕ} {x : CubeBouquet} (hx : InCube m x) :
    cubeIncl m (cubeProj m x) = x := by
  apply Subtype.ext
  funext m' j
  simp only [cubeIncl, cubeProj]
  split_ifs with h
  · obtain ⟨rfl, -⟩ := h; rfl
  · by_cases hm : m' = m
    · subst hm
      exact (x.property.2.1 m' j (not_lt.1 fun hj ↦ h ⟨rfl, hj⟩)).symm
    · exact (hx m' hm j).symm

theorem exists_inCube (x : CubeBouquet) : ∃ m, InCube m x := by
  by_cases h : ∃ m j, x.val m j ≠ 0
  · obtain ⟨m, j, hj⟩ := h
    exact ⟨m, fun m' hm' j' ↦ (x.property.2.2 m m' j j' hm'.symm).resolve_left hj⟩
  · simp only [not_exists, not_not] at h
    exact ⟨0, fun m' _ j ↦ h m' j⟩

theorem injective_cubeIncl (m : ℕ) : Injective (cubeIncl m) := fun v w h ↦ by
  rw [← cubeProj_cubeIncl m v, h, cubeProj_cubeIncl]

theorem isClosedEmbedding_cubeIncl (m : ℕ) : IsClosedEmbedding (cubeIncl m) :=
  (continuous_cubeIncl m).isClosedEmbedding (injective_cubeIncl m)

/-! ### Fixed points -/

/-- The convergent bouquet of cubes has the fixed-point property. -/
theorem fixedPointProperty : FixedPointProperty CubeBouquet := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨m, hm⟩ := exists_inCube (f origin)
  obtain ⟨v, hv⟩ := (PolishSpaces.fixedPointProperty_fin_unitInterval m).out
    (cubeProj m ∘ f ∘ cubeIncl m)
    ((continuous_cubeProj m).comp (hf.comp (continuous_cubeIncl m)))
  refine ⟨cubeIncl m v, ?_⟩
  by_cases hin : InCube m (f (cubeIncl m v))
  · rw [← cubeIncl_cubeProj hin]
    exact congrArg (cubeIncl m) hv
  · exfalso
    simp only [InCube, not_forall] at hin
    obtain ⟨m', hm', j', hj'⟩ := hin
    have hrow : ∀ j, (f (cubeIncl m v)).val m j = 0 := fun j ↦
      ((f (cubeIncl m v)).property.2.2 m m' j j' hm'.symm).resolve_right hj'
    have hv0 : v = 0 := by
      rw [← hv]
      funext j
      exact Subtype.ext (hrow j)
    have hx0 : cubeIncl m v = origin := by
      apply Subtype.ext
      funext m'' j
      simp [cubeIncl, origin, hv0]
    rw [hx0] at hj'
    exact hj' (hm m' hm' j')

/-! ### Dimension -/

/-- The convergent bouquet of cubes is not finite-dimensional. -/
theorem not_finiteDimensionalSpace : ¬FiniteDimensionalSpace CubeBouquet := by
  rintro ⟨k, hk⟩
  exact PolishSpaces.not_coveringDimLe_fin_unitInterval k
    (PolishSpaces.coveringDimLe_of_isClosedEmbedding (isClosedEmbedding_cubeIncl (k + 1)) hk)

/-- The convergent bouquet of cubes is countable-dimensional. -/
theorem countableDimensionalSpace : CountableDimensionalSpace CubeBouquet := by
  have hcube : ∀ m, CountableDimensionalSpace (Fin m → I) := fun m ↦ by
    have := CWComplexes.finiteDimensional_fin_unitInterval m
    exact PolishSpaces.finiteDimensional_secondCountable_regular_countableDimensional
  choose A hAcov hAzd using fun m ↦ (hcube m).out
  let C : ℕ × ℕ → Set CubeBouquet := fun p ↦ cubeIncl p.1 '' A p.1 p.2
  have hC : ∀ p, ZeroDimensionalSpace (C p) := fun p ↦ by
    have := hAzd p.1 p.2
    exact PolishSpaces.zeroDimensionalSpace_image (isClosedEmbedding_cubeIncl p.1).isEmbedding
  let e : ℕ ≃ ℕ × ℕ := (Denumerable.eqv (ℕ × ℕ)).symm
  refine ⟨⟨fun k ↦ C (e k), eq_univ_of_forall fun x ↦ ?_, fun k ↦ hC (e k)⟩⟩
  obtain ⟨m, hm⟩ := exists_inCube x
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hAcov m ▸ mem_univ (cubeProj m x))
  refine mem_iUnion.2 ⟨e.symm (m, j), ?_⟩
  simp only [Equiv.apply_symm_apply]
  exact ⟨cubeProj m x, hj, cubeIncl_cubeProj hm⟩

/-! ### The cut point at the origin -/

/-- The origin is a cut point of the convergent bouquet of cubes. -/
theorem hasCutPoint : HasCutPoint CubeBouquet := by
  refine ⟨⟨origin, fun h ↦ ?_⟩⟩
  let u : Set CubeBouquet := {x | 0 < x.val 1 0}
  let v : Set CubeBouquet := ⋃ p : {p : ℕ × ℕ // p ≠ (1, 0)}, {x | 0 < x.val p.val.1 p.val.2}
  have hu : IsOpen u :=
    isOpen_lt continuous_const ((continuous_coord 1 0).comp continuous_subtypeVal)
  have hv : IsOpen v := isOpen_iUnion fun p ↦
    isOpen_lt continuous_const ((continuous_coord _ _).comp continuous_subtypeVal)
  have hcov : ({origin}ᶜ : Set CubeBouquet) ⊆ u ∪ v := by
    intro x hx
    have hne : x.val ≠ 0 := fun h0 ↦ hx (Subtype.ext h0)
    obtain ⟨m, hm⟩ := Function.ne_iff.1 hne
    obtain ⟨j, hj⟩ := Function.ne_iff.1 hm
    have hpos : 0 < x.val m j := lt_of_le_of_ne (x.property.1 m j).1 (Ne.symm hj)
    by_cases h10 : (m, j) = (1, 0)
    · obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 h10
      exact Or.inl hpos
    · exact Or.inr (mem_iUnion.2 ⟨⟨(m, j), h10⟩, hpos⟩)
  have h1 : basisPt 1 0 one_pos ∈ u := by simp [u, basisPt]
  have h2 : basisPt 2 0 two_pos ∈ v := mem_iUnion.2 ⟨⟨(2, 0), by simp⟩, by simp [basisPt]⟩
  have hne : ∀ m j (hj : j < m), basisPt m j hj ≠ origin := fun m j hj h ↦ by
    have := congrFun (congrFun (congrArg Subtype.val h) m) j
    simp [origin, basisPt] at this
  obtain ⟨x, -, hxu, hxv⟩ := h u v hu hv hcov ⟨_, hne 1 0 one_pos, h1⟩ ⟨_, hne 2 0 two_pos, h2⟩
  obtain ⟨⟨⟨m, j⟩, hmj⟩, hx⟩ := mem_iUnion.1 hxv
  change 0 < x.val m j at hx
  change 0 < x.val 1 0 at hxu
  by_cases hm : m = 1
  · subst hm
    have hj : j ≠ 0 := fun hj ↦ hmj (by rw [hj])
    rw [x.property.2.1 1 j (by omega)] at hx
    exact lt_irrefl _ hx
  · rw [eq_zero_of_pos x.property hxu hm j] at hx
    exact lt_irrefl _ hx

/-! ### A nontrivial self-homeomorphism -/

/-- Swap columns `0` and `1` in row `2`. -/
def swapIdx (m j : ℕ) : ℕ := if m = 2 then Equiv.swap 0 1 j else j

theorem swapIdx_swapIdx (m j : ℕ) : swapIdx m (swapIdx m j) = j := by
  unfold swapIdx; split_ifs <;> simp

theorem le_swapIdx {m j : ℕ} (h : m ≤ j) : m ≤ swapIdx m j := by
  unfold swapIdx
  split_ifs with hm
  · subst hm
    rw [Equiv.swap_apply_of_ne_of_ne (by omega) (by omega)]
    exact h
  · exact h

/-- The coordinate swap, as a map of the bouquet. -/
def swapMap (x : CubeBouquet) : CubeBouquet :=
  ⟨fun m j ↦ x.val m (swapIdx m j), by
    obtain ⟨h1, h2, h3⟩ := x.property
    exact ⟨fun m j ↦ h1 m _, fun m j h ↦ h2 m _ (le_swapIdx h),
      fun m m' j j' h ↦ h3 m m' _ _ h⟩⟩

theorem swapMap_swapMap (x : CubeBouquet) : swapMap (swapMap x) = x := by
  apply Subtype.ext; funext m j; simp [swapMap, swapIdx_swapIdx]

theorem continuous_swapMap : Continuous swapMap :=
  Continuous.subtype_mk (continuous_pi fun m ↦ continuous_pi fun j ↦
    (continuous_coord m (swapIdx m j)).comp continuous_subtypeVal) _

/-- The convergent bouquet of cubes is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace CubeBouquet := by
  intro h
  let e : CubeBouquet ≃ₜ CubeBouquet :=
    { toFun := swapMap
      invFun := swapMap
      left_inv := swapMap_swapMap
      right_inv := swapMap_swapMap
      continuous_toFun := continuous_swapMap
      continuous_invFun := continuous_swapMap }
  have he := congrArg (fun g : CubeBouquet ≃ₜ CubeBouquet ↦ (g (basisPt 2 0 two_pos)).val 2 1)
    (h.out e)
  simp [e, swapMap, swapIdx, basisPt] at he

end CubeBouquet

end TopologyByExample
