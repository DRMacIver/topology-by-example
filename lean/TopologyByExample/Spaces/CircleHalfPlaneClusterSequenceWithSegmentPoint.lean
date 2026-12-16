/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.CircleHalfPlaneClusterSequence

/-!
# Circle wedge half-plane with a cluster sequence and absorbing segment point (`Y_{D,z}(S¹)`)

On the metric wedge `E = S¹ ∪ H ⊆ ℝ × ℝ`, the space `Y_{D,z}(S¹)` equips `E` with the
cofinite-cluster condition on `D = {(0, n + 2) | n : ℕ}` together with the absorbing-point
condition at `z = (3/2, 1)` over the boundary segment `B = [1, 2] × {0}`: a metric-open set `U`
is open iff whenever `U` meets `D` it contains all but finitely many points of `D`, and whenever
`z ∈ U` it contains all but finitely many points of `B`.

## Main definitions

* `TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.segmentB`:
  the boundary segment `[1, 2] × {0}`.
* `TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.clusterData`:
  `ClusterData` for `Y_{D,z}(S¹)`.
* `TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space`:
  the space `Y_{D,z}(S¹)`.

## Main statements

* `Space.instNonempty`, `Space.embeddedArcConnected`, `Space.semiregularSpace`,
  `Space.not_weakHausdorffSpace`, `Space.not_kTwoHausdorff`,
  `Space.not_locallyHausdorffSpace`, `Space.not_soberSpace`,
  `Space.not_homogeneousSpace`, `Space.not_gdelta_points`,
  `Space.not_trivialFirstHomologySpace`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.ClusterSequence
open TopologyByExample.CircleHalfPlaneCluster

namespace TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint

/-- The boundary segment `B = [1, 2] × {0}` in `CircleHalfPlane`. -/
def segmentB : Set CircleHalfPlane :=
  {p : CircleHalfPlane | p.val.1 ∈ Icc (1 : ℝ) 2 ∧ p.val.2 = 0}

theorem isClosed_segmentB : IsClosed segmentB :=
  (isClosed_Icc.preimage (continuous_fst.comp continuous_subtypeVal)).inter
    (isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const)

theorem zPt_notMem_segmentB : CircleHalfPlane.zPt ∉ segmentB := by
  intro h
  have hy : (1 : ℝ) = 0 := h.2
  norm_num at hy

theorem hBSep (n : ℕ) (b : CircleHalfPlane) (hb : b ∈ segmentB) :
    1 ≤ dist (CircleHalfPlane.dPt n) b := by
  change 1 ≤ dist ((0 : ℝ), (n : ℝ) + 2) b.val
  rw [Prod.dist_eq]
  refine le_trans ?_ (le_max_right _ _)
  rw [Real.dist_eq, hb.2, sub_zero, abs_of_pos (by positivity)]
  linarith [Nat.cast_nonneg (α := ℝ) n]

/-- `ClusterData` for `Y_{D,z}(S¹)`. -/
def clusterData : ClusterData CircleHalfPlane where
  d := CircleHalfPlane.dPt
  z := CircleHalfPlane.zPt
  B := segmentB
  hdSep := CircleHalfPlane.hdSep
  hzSep := CircleHalfPlane.hzSep
  hBClosed := isClosed_segmentB
  hzNotMemB := zPt_notMem_segmentB
  hBSep := hBSep
  hdNotIsolated := CircleHalfPlane.hdNotIsolated

/-- The space `Y_{D,z}(S¹)`. -/
abbrev Space : Type := ClusterSpace clusterData

namespace Space

/-- `Y_{D,z}(S¹)` is nonempty. -/
instance instNonempty : Nonempty Space := ⟨ClusterSpace.mk CircleHalfPlane.origin⟩

/-- `Y_{D,z}(S¹)` is connected by embedded arcs. -/
theorem embeddedArcConnected : EmbeddedArcs.Connected Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : x.val ≠ y.val := fun h ↦ hxy (ClusterSpace.ext h)
  obtain ⟨p, hinj, hsub⟩ := CircleHalfPlane.exists_good_path x.val y.val hne
  refine ⟨p.map ClusterSpace.continuous_mk,
    ClusterSpace.isEmbedding_of_path p hinj (fun hz ↦ ?_)⟩
  exact (hsub hz).finite.subset (fun q ⟨hq1, hq2⟩ ↦ ⟨hq1, hq2.2⟩)

/-- `segmentB` is uncountable. -/
private theorem not_countable_segmentB : ¬segmentB.Countable := by
  intro hcnt
  let f : ℝ → CircleHalfPlane := fun x ↦ ⟨(x, 0), Or.inl le_rfl⟩
  have hf_inj : Function.Injective f := fun _ _ h ↦
    congrArg (fun p : CircleHalfPlane ↦ p.val.1) h
  have hsub : f '' Icc (1 : ℝ) 2 ⊆ segmentB := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨hx, rfl⟩
  have hcntIcc : (Icc (1 : ℝ) 2).Countable :=
    ((hcnt.mono hsub).preimage hf_inj).mono (subset_preimage_image f _)
  have hcard : Cardinal.mk (Icc (1 : ℝ) 2) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.mpr hcntIcc
  rw [Cardinal.mk_Icc_real (by norm_num : (1 : ℝ) < 2)] at hcard
  exact not_lt_of_ge hcard Cardinal.aleph0_lt_continuum

/-- `Y_{D,z}(S¹)` does not have `G_δ` points (at `z`). -/
theorem not_gdelta_points : ¬∀ x : Space, IsGδ ({x} : Set Space) :=
  ClusterSpace.not_gdelta_points clusterData not_countable_segmentB

/-- Every closed ball of radius `1/4` misses infinitely many points of `segmentB`. -/
private theorem segmentB_sdiff_closedBall_infinite (x : CircleHalfPlane) :
    ∃ r > 0, (segmentB \ Metric.closedBall x r).Infinite := by
  refine ⟨1 / 4, by norm_num, ?_⟩
  let f : ℝ → CircleHalfPlane := fun t ↦ ⟨(t, 0), Or.inl le_rfl⟩
  have hf_inj : Function.Injective f := fun _ _ h ↦
    congrArg (fun p : CircleHalfPlane ↦ p.val.1) h
  by_cases hx : x.val.1 ≤ 3 / 2
  · refine ((Set.Ioo_infinite (by norm_num : (7 / 4 : ℝ) < 2)).image hf_inj.injOn).mono ?_
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨⟨⟨by linarith [ht.1], ht.2.le⟩, rfl⟩, fun hmem ↦ ?_⟩
    rw [Metric.mem_closedBall] at hmem
    have h1 : |t - x.val.1| ≤ 1 / 4 := by
      have hprod : max |t - x.val.1| |(0 : ℝ) - x.val.2| ≤ 1 / 4 := by
        simpa [f, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq] using hmem
      exact le_trans (le_max_left _ _) hprod
    rw [abs_of_pos (by linarith [ht.1])] at h1
    linarith [ht.1]
  · push Not at hx
    refine ((Set.Ioo_infinite (by norm_num : (1 : ℝ) < 5 / 4)).image hf_inj.injOn).mono ?_
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨⟨⟨ht.1.le, by linarith [ht.2]⟩, rfl⟩, fun hmem ↦ ?_⟩
    rw [Metric.mem_closedBall] at hmem
    have h1 : |t - x.val.1| ≤ 1 / 4 := by
      have hprod : max |t - x.val.1| |(0 : ℝ) - x.val.2| ≤ 1 / 4 := by
        simpa [f, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq] using hmem
      exact le_trans (le_max_left _ _) hprod
    rw [abs_of_neg (by linarith [ht.2])] at h1
    linarith [ht.2]

/-- Regular-open neighbourhood inside `W` at the absorbing point `z`. -/
private theorem semiregular_at_z (W : Set Space) (hWopen : IsOpen W)
    (hzW : ClusterSpace.mk (data := clusterData) CircleHalfPlane.zPt ∈ W) :
    ∃ V : Set Space, IsOpen V ∧
      ClusterSpace.mk (data := clusterData) CircleHalfPlane.zPt ∈ V ∧
      interior (closure V) ⊆ W := by
  let W₀ : Set CircleHalfPlane := ClusterSpace.mk (data := clusterData) ⁻¹' W
  by_cases hWuniv : W₀ = univ
  · refine ⟨univ, isOpen_univ, trivial, fun y _ ↦ ?_⟩
    have : y.val ∈ W₀ := hWuniv ▸ trivial
    exact this
  have hWcompl_ne : W₀ᶜ.Nonempty := nonempty_compl.mpr hWuniv
  have hWcompl_cl : IsClosed W₀ᶜ := hWopen.1.isClosed_compl
  obtain ⟨r₀, hr₀pos, hr₀sub⟩ := Metric.isOpen_iff.mp hWopen.1 CircleHalfPlane.zPt hzW
  let rz : ℝ := min (r₀ / 2) (1 / 8)
  have hrz_pos : 0 < rz := lt_min (by linarith) (by norm_num)
  have hrz_lt : rz < 1 / 4 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  have hrz_sub : Metric.closedBall CircleHalfPlane.zPt rz ⊆ W₀ :=
    (Metric.closedBall_subset_ball (lt_of_le_of_lt (min_le_left _ _) (by linarith))).trans hr₀sub
  let r : CircleHalfPlane → ℝ := fun b ↦ min (1 / 4) (Metric.infDist b W₀ᶜ / 2)
  have hr_pos : ∀ b ∈ segmentB ∩ W₀, 0 < r b := by
    intro b ⟨_, hbW⟩
    have hpos : 0 < Metric.infDist b W₀ᶜ :=
      (hWcompl_cl.notMem_iff_infDist_pos hWcompl_ne).mp (not_not.mpr hbW)
    exact lt_min (by norm_num) (by linarith)
  let V₀ : Set CircleHalfPlane :=
    Metric.ball CircleHalfPlane.zPt rz ∪ ⋃ b ∈ segmentB ∩ W₀, Metric.ball b (r b)
  have hV₀open : IsOpen V₀ :=
    Metric.isOpen_ball.union (isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ Metric.isOpen_ball)
  have hV₀_far_D : ∀ n : ℕ, ∀ v ∈ V₀, 1 / 2 ≤ dist (CircleHalfPlane.dPt n) v := by
    intro n v hv
    rcases hv with hvz | hvB
    · have h1 := CircleHalfPlane.hzSep n
      have h2 : dist v CircleHalfPlane.zPt < 1 / 4 := lt_trans (Metric.mem_ball.mp hvz) hrz_lt
      have htri : dist CircleHalfPlane.zPt (CircleHalfPlane.dPt n) ≤
          dist CircleHalfPlane.zPt v + dist v (CircleHalfPlane.dPt n) := dist_triangle _ _ _
      rw [dist_comm CircleHalfPlane.zPt v, dist_comm v (CircleHalfPlane.dPt n)] at htri
      linarith
    · obtain ⟨b, ⟨hbB, _⟩, hvb⟩ := mem_iUnion₂.mp hvB
      have h1 := hBSep n b hbB
      have h2 : dist v b < 1 / 4 := lt_of_lt_of_le (Metric.mem_ball.mp hvb) (min_le_left _ _)
      have htri : dist (CircleHalfPlane.dPt n) b ≤
          dist (CircleHalfPlane.dPt n) v + dist v b := dist_triangle _ _ _
      linarith
  have hVopen : IsOpen (ClusterSpace.mk (data := clusterData) '' V₀) := by
    refine ClusterSpace.isOpen_image_mk hV₀open ?_ ?_
    · rintro ⟨u, huV, ⟨n, rfl⟩⟩
      have := hV₀_far_D n (CircleHalfPlane.dPt n) huV
      rw [dist_self] at this; linarith
    · intro _
      have hfinW : (segmentB \ W₀).Finite := hWopen.2.2 hzW
      refine hfinW.subset ?_
      intro b ⟨hbB, hbNotV⟩
      refine ⟨hbB, fun hbW ↦ hbNotV ?_⟩
      exact Or.inr (mem_iUnion₂.mpr ⟨b, ⟨hbB, hbW⟩, Metric.mem_ball_self (hr_pos b ⟨hbB, hbW⟩)⟩)
  -- `closure V₀` (metric closure) is closed in `Space`.
  have hclV₀_closed : IsClosed (ClusterSpace.mk (data := clusterData) '' closure V₀) := by
    rw [← isOpen_compl_iff]
    have hcompl : (ClusterSpace.mk (data := clusterData) '' closure V₀)ᶜ =
        ClusterSpace.mk '' (closure V₀)ᶜ := by
      ext ⟨u⟩; simp
    rw [hcompl]
    refine ClusterSpace.isOpen_image_mk isClosed_closure.isOpen_compl ?_ ?_
    · intro _
      have : range clusterData.d \ (closure V₀)ᶜ = ∅ := by
        ext u
        simp only [Set.mem_sdiff, mem_compl_iff, not_not, mem_empty_iff_false, iff_false, not_and]
        rintro ⟨n, rfl⟩ hcl
        rw [Metric.mem_closure_iff] at hcl
        obtain ⟨v, hvV, hdv⟩ := hcl (1 / 2) (by norm_num)
        have hfar : 1 / 2 ≤ dist (clusterData.d n) v := hV₀_far_D n v hvV
        linarith
      rw [this]; exact finite_empty
    · intro hz
      exact (hz (subset_closure (Or.inl (Metric.mem_ball_self hrz_pos)))).elim
  have hcl_sub : closure (ClusterSpace.mk (data := clusterData) '' V₀) ⊆
      ClusterSpace.mk '' closure V₀ :=
    closure_minimal (by rintro _ ⟨u, hu, rfl⟩; exact ⟨u, subset_closure hu, rfl⟩) hclV₀_closed
  refine ⟨ClusterSpace.mk '' V₀, hVopen,
    ⟨CircleHalfPlane.zPt, Or.inl (Metric.mem_ball_self hrz_pos), rfl⟩, fun y hy ↦ ?_⟩
  obtain ⟨u, huCl, rfl⟩ := hcl_sub (interior_subset hy)
  by_contra huNotW
  have huNotZ : u ∉ Metric.closedBall CircleHalfPlane.zPt rz := fun h ↦ huNotW (hrz_sub h)
  -- Show `u ∈ segmentB`.
  have huB : u ∈ segmentB := by
    rw [← isClosed_segmentB.closure_eq, Metric.mem_closure_iff]
    intro ε hε
    have hposZ : 0 < dist u CircleHalfPlane.zPt - rz := by
      have : rz < dist u CircleHalfPlane.zPt := by
        simpa [Metric.mem_closedBall] using huNotZ
      linarith
    rw [Metric.mem_closure_iff] at huCl
    obtain ⟨v, hvV, huv⟩ := huCl (min (ε / 2) (dist u CircleHalfPlane.zPt - rz))
      (lt_min (by linarith) hposZ)
    rcases hvV with hvz | hvB
    · have htri : dist u CircleHalfPlane.zPt ≤ dist u v + dist v CircleHalfPlane.zPt :=
        dist_triangle _ _ _
      have h1 : dist u v < dist u CircleHalfPlane.zPt - rz :=
        lt_of_lt_of_le huv (min_le_right _ _)
      have h2 : dist v CircleHalfPlane.zPt < rz := Metric.mem_ball.mp hvz
      linarith
    · obtain ⟨b, ⟨hbB, _⟩, hvb⟩ := mem_iUnion₂.mp hvB
      have hinf : Metric.infDist b W₀ᶜ ≤ dist b u := Metric.infDist_le_dist_of_mem huNotW
      have hrb : dist v b < dist b u / 2 :=
        lt_of_lt_of_le (Metric.mem_ball.mp hvb) (le_trans (min_le_right _ _) (by linarith))
      have htri : dist b u ≤ dist b v + dist v u := dist_triangle _ _ _
      rw [dist_comm b v, dist_comm v u] at htri
      have h1 : dist u v < ε / 2 := lt_of_lt_of_le huv (min_le_left _ _)
      refine ⟨b, hbB, ?_⟩
      rw [dist_comm]; linarith
  -- Since `mk u ∈ interior (closure V)`, a small metric ball around `u` lies in `closure V₀`.
  have hIntOpen : IsOpen (interior (closure
      (ClusterSpace.mk (data := clusterData) '' V₀))) := isOpen_interior
  obtain ⟨ε₀, hε₀pos, hε₀sub⟩ := Metric.isOpen_iff.mp hIntOpen.1 u hy
  let ε : ℝ := min ε₀ (1 / 4)
  have hεpos : 0 < ε := lt_min hε₀pos (by norm_num)
  have hε4 : ε ≤ 1 / 4 := min_le_right _ _
  let q : CircleHalfPlane := ⟨(u.val.1, ε / 2), Or.inl (by positivity)⟩
  have hqu : dist q u < ε₀ := by
    change dist ((u.val.1, ε / 2) : ℝ × ℝ) u.val < ε₀
    rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, Real.dist_eq, huB.2, sub_zero]
    dsimp only
    rw [abs_of_pos (by positivity)]
    exact lt_of_lt_of_le (by linarith : ε / 2 < ε) (min_le_left ε₀ (1 / 4))
  have hqCl : q ∈ closure V₀ := by
    have := hcl_sub (interior_subset (hε₀sub hqu))
    obtain ⟨w, hwCl, hwq⟩ := this
    have hEq : w = q := congrArg ClusterSpace.val hwq
    exact hEq ▸ hwCl
  rw [Metric.mem_closure_iff] at hqCl
  obtain ⟨v, hvV, hqv⟩ := hqCl (ε / 4) (by linarith)
  rcases hvV with hvz | hvB
  · have hqz : dist q CircleHalfPlane.zPt ≥ 1 - ε / 2 := by
      change 1 - ε / 2 ≤ dist ((u.val.1, ε / 2) : ℝ × ℝ) ((3 / 2 : ℝ), (1 : ℝ))
      rw [Prod.dist_eq]
      refine le_trans ?_ (le_max_right _ _)
      rw [Real.dist_eq, abs_of_neg (by linarith)]
      linarith
    have htri : dist q CircleHalfPlane.zPt ≤ dist q v + dist v CircleHalfPlane.zPt :=
      dist_triangle _ _ _
    have hvz' : dist v CircleHalfPlane.zPt < 1 / 4 := lt_trans (Metric.mem_ball.mp hvz) hrz_lt
    linarith
  · obtain ⟨b, ⟨hbB, _⟩, hvb⟩ := mem_iUnion₂.mp hvB
    have hinf : Metric.infDist b W₀ᶜ ≤ dist b u := Metric.infDist_le_dist_of_mem huNotW
    have hbu : dist b u = |b.val.1 - u.val.1| := by
      change dist b.val u.val = |b.val.1 - u.val.1|
      rw [Prod.dist_eq, hbB.2, huB.2, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
    have hrb : dist v b < |b.val.1 - u.val.1| / 2 := by
      have := lt_of_lt_of_le (Metric.mem_ball.mp hvb) (min_le_right _ _)
      linarith
    have hqb : dist q b = max |u.val.1 - b.val.1| (ε / 2) := by
      change dist ((u.val.1, ε / 2) : ℝ × ℝ) b.val = _
      rw [Prod.dist_eq]
      dsimp only
      rw [hbB.2, Real.dist_eq, Real.dist_eq, sub_zero, abs_of_pos (by linarith : 0 < ε / 2)]
    have htri : dist q b ≤ dist q v + dist v b := dist_triangle _ _ _
    rw [abs_sub_comm u.val.1 b.val.1] at hqb
    rcases le_total |b.val.1 - u.val.1| (ε / 2) with hle | hge
    · rw [hqb, max_eq_right hle] at htri
      linarith
    · rw [hqb, max_eq_left hge] at htri
      linarith

/-- `Y_{D,z}(S¹)` is semiregular. -/
theorem semiregularSpace : SemiregularSpace Space :=
  ClusterSpace.semiregularSpace clusterData
    (Or.inr segmentB_sdiff_closedBall_infinite)
    (Or.inr semiregular_at_z)

/-- `Y_{D,z}(S¹)` is not weak Hausdorff. -/
theorem not_weakHausdorffSpace : ¬WeakHausdorffSpace Space :=
  ClusterSpace.not_weakHausdorffSpace clusterData

/-- `Y_{D,z}(S¹)` is not k₂-Hausdorff. -/
theorem not_kTwoHausdorff : ¬CompactTests.KTwoHausdorff Space :=
  ClusterSpace.not_kTwoHausdorff clusterData

/-- `Y_{D,z}(S¹)` is not locally Hausdorff. -/
theorem not_locallyHausdorffSpace : ¬LocallyHausdorffSpace Space :=
  ClusterSpace.not_locallyHausdorffSpace clusterData

/-- `Y_{D,z}(S¹)` is not sober. -/
theorem not_soberSpace : ¬SoberSpace Space :=
  ClusterSpace.not_soberSpace clusterData

/-- `Y_{D,z}(S¹)` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace Space :=
  ClusterSpace.not_homogeneousSpace clusterData (g := CircleHalfPlane.southPole)
    (by
      rintro ⟨n, hn⟩
      have hy : ((n : ℝ) + 2) = -2 := congrArg (fun p : CircleHalfPlane ↦ p.val.2) hn
      linarith [Nat.cast_nonneg (α := ℝ) n])
    (by
      intro h
      have hy : (-2 : ℝ) = 1 := congrArg (fun p : CircleHalfPlane ↦ p.val.2) h
      norm_num at hy)

/-- `Y_{D,z}(S¹)` does not have trivial first homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace Space :=
  CircleHalfPlane.not_trivialFirstHomologySpace_cluster clusterData
    (fun n ↦ by dsimp [clusterData, CircleHalfPlane.dPt]; positivity)
    (by dsimp [clusterData, CircleHalfPlane.zPt]; norm_num)
    (fun _ hb ↦ by rw [hb.2])

end Space

end TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint
