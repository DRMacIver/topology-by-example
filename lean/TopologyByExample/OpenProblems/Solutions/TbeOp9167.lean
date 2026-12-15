/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Theorems.PathToArc
public import TopologyByExample.Theorems.CountableDispersionSet
public import Mathlib.NumberTheory.Real.Irrational

/-!
# A locally arc connected non-Fréchet–Urysohn space with a countable dispersion set (TBE-OP-9167)

Inside `CountableStar × [0, 1]` take the vertical segment over the centre together with a copy of
the `n`-th spoke placed at height `1 / (n + 2)`. The resulting comb is Hausdorff and locally path
connected, hence locally arc connected. Deleting the countably many points with a rational
coordinate leaves a totally disconnected set: the sum of the height and the distance from the
centre is irrational there, and the height takes only countably many values on each level set of
that sum.

The comb is not Fréchet–Urysohn. The bottom of the vertical segment lies in the closure of the
points at distance `1 / (m + 1)` from the centre on the teeth, but a sequence of such points
converging to it would have to visit infinitely many teeth, and its projection to the star would
be a compact set meeting infinitely many spokes.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9167

namespace StarComb

open CWStar

/-- The height `1 / (n + 2)` of the `n`-th tooth. -/
noncomputable def toothHeight (n : ℕ) : I :=
  ⟨1 / (n + 2), by positivity, by
    rw [div_le_one (by positivity)]
    linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]⟩

/-- The height of the `n`-th tooth is `1 / (n + 2)`. -/
theorem toothHeight_val (n : ℕ) : (toothHeight n : ℝ) = 1 / (n + 2) := rfl

/-- Distinct teeth sit at distinct heights. -/
theorem toothHeight_injective : Function.Injective toothHeight := by
  intro m n h
  have h' : (1 : ℝ) / (m + 2) = 1 / (n + 2) := congrArg Subtype.val h
  rw [div_eq_div_iff (by positivity) (by positivity), one_mul, one_mul] at h'
  exact_mod_cast (add_right_cancel h').symm

/-- The comb: the segment over the centre and the `n`-th spoke at height `1 / (n + 2)`. -/
def combSet : Set (CountableStar × I) :=
  {z | z.1 = CWStar.center ∨ ∃ n r, z.1 = pt n r ∧ z.2 = toothHeight n}

/-- The comb, as a subspace of `CountableStar × [0, 1]`. -/
abbrev Comb : Type := combSet

/-- The point at height `s` on the vertical segment. -/
def vert (s : I) : Comb := ⟨(CWStar.center, s), Or.inl rfl⟩

/-- The point at distance `t` from the vertical segment on the `n`-th tooth. -/
noncomputable def tooth (n : ℕ) (t : I) : Comb :=
  ⟨(spoke n t, toothHeight n), by
    by_cases ht : t.val = 0
    · left
      simp [spoke, ht]
    · right
      exact ⟨n, _, spoke_of_pos n (lt_of_le_of_ne t.property.left (Ne.symm ht)), rfl⟩⟩

/-- The root of the `n`-th tooth lies on the vertical segment. -/
theorem tooth_zero (n : ℕ) : tooth n 0 = vert (toothHeight n) :=
  Subtype.ext (Prod.ext (spoke_zero n) rfl)

/-- The vertical segment is a continuous image of the interval. -/
theorem continuous_vert : Continuous vert :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- Each tooth is a continuous image of the interval. -/
theorem continuous_tooth (n : ℕ) : Continuous (tooth n) :=
  ((continuous_spoke n).prodMk continuous_const).subtype_mk _

/-- A comb point over the centre lies on the vertical segment. -/
theorem eq_vert {z : Comb} (h : z.val.1 = CWStar.center) : z = vert z.val.2 :=
  Subtype.ext (Prod.ext h rfl)

/-- The unit-interval point underlying a point of an open spoke. -/
def ofIoc (r : Ioc (0 : ℝ) 1) : I := ⟨r.val, r.property.left.le, r.property.right⟩

/-- A comb point on the `n`-th open spoke lies at the height of the `n`-th tooth. -/
theorem height_of_pt {z : Comb} {n : ℕ} {r : Ioc (0 : ℝ) 1} (h : z.val.1 = pt n r) :
    z.val.2 = toothHeight n := by
  rcases z.property with h' | ⟨m, s, hs, hh⟩
  · rw [h] at h'
    exact absurd h' (by simp)
  · rw [h] at hs
    obtain ⟨rfl, -⟩ := pt.inj hs
    exact hh

/-- The spoke map at a positive parameter is the corresponding spoke point. -/
theorem spoke_ofIoc (n : ℕ) (r : Ioc (0 : ℝ) 1) : spoke n (ofIoc r) = pt n r :=
  spoke_of_pos n (t := ofIoc r) r.property.left

/-- A comb point on the `n`-th open spoke lies on the `n`-th tooth. -/
theorem eq_tooth {z : Comb} {n : ℕ} {r : Ioc (0 : ℝ) 1} (h : z.val.1 = pt n r) :
    z = tooth n (ofIoc r) :=
  Subtype.ext (Prod.ext (h.trans (spoke_ofIoc n r).symm) (height_of_pt h))

/-- The affine path from `a` to `b` in the unit interval. -/
noncomputable def seg (a b s : I) : I :=
  ⟨(1 - s) * a + s * b, by
    nlinarith [a.property.left, b.property.left, s.property.left, s.property.right], by
    nlinarith [a.property.right, b.property.right, s.property.left, s.property.right,
      a.property.left, b.property.left]⟩

/-- The affine path is continuous. -/
theorem continuous_seg (a b : I) : Continuous (seg a b) :=
  Continuous.subtype_mk (by fun_prop) _

/-- The affine path starts at `a`. -/
theorem seg_zero (a b : I) : seg a b 0 = a := Subtype.ext (by simp [seg])

/-- The affine path ends at `b`. -/
theorem seg_one (a b : I) : seg a b 1 = b := Subtype.ext (by simp [seg])

/-- The affine path stays above the smaller endpoint. -/
theorem min_le_seg (a b s : I) : min (a : ℝ) b ≤ seg a b s := by
  have h1 := min_le_left (a : ℝ) b
  have h2 := min_le_right (a : ℝ) b
  change _ ≤ (1 - (s : ℝ)) * a + s * b
  nlinarith [s.property.left, s.property.right]

/-- The affine path stays below the larger endpoint. -/
theorem seg_le_max (a b s : I) : (seg a b s : ℝ) ≤ max (a : ℝ) b := by
  have h1 := le_max_left (a : ℝ) b
  have h2 := le_max_right (a : ℝ) b
  change (1 - (s : ℝ)) * a + s * b ≤ _
  nlinarith [s.property.left, s.property.right]

/-- The affine path between two positive parameters stays positive. -/
theorem seg_pos {a b : I} (ha : 0 < (a : ℝ)) (hb : 0 < (b : ℝ)) (s : I) :
    0 < (seg a b s : ℝ) := by
  change 0 < (1 - (s : ℝ)) * a + s * b
  rcases le_total (s : ℝ) (1 / 2) with h | h
  · nlinarith [mul_nonneg s.property.left hb.le, mul_nonneg (sub_nonneg.mpr h) ha.le]
  · nlinarith [mul_nonneg (sub_nonneg.mpr s.property.right) ha.le,
      mul_nonneg (sub_nonneg.mpr h) hb.le]

/-- The affine path between two points of a ball stays in the ball. -/
theorem dist_seg_lt {a b c : I} {ε : ℝ} (ha : dist a c < ε) (hb : dist b c < ε) (s : I) :
    dist (seg a b s) c < ε := by
  rw [Subtype.dist_eq, Real.dist_eq, abs_sub_lt_iff] at *
  have h1 := min_le_seg a b s
  have h2 := seg_le_max a b s
  rcases le_total (a : ℝ) b with hab | hab
  · rw [min_eq_left hab] at h1
    rw [max_eq_right hab] at h2
    constructor <;> linarith [ha.left, ha.right, hb.left, hb.right]
  · rw [min_eq_right hab] at h1
    rw [max_eq_left hab] at h2
    constructor <;> linarith [ha.left, ha.right, hb.left, hb.right]

/-- A continuous map of the interval into a set joins its endpoints in that set. -/
theorem joinedIn_of_map {F : Set Comb} {x y : Comb} {γ : I → Comb} (hγ : Continuous γ)
    (h0 : γ 0 = x) (h1 : γ 1 = y) (hF : ∀ s, γ s ∈ F) : JoinedIn F x y := by
  subst h0 h1
  exact ⟨⟨⟨γ, hγ⟩, rfl, rfl⟩, hF⟩

/-- A spoke point below the radius lies in the star neighbourhood. -/
theorem spoke_mem_starNbhd {δ : ℕ → ℝ} (n : ℕ) {t : I}
    (ht : (t : ℝ) < δ n) : spoke n t ∈ starNbhd δ := by
  by_cases h0 : t.val = 0
  · simp only [spoke, h0, ↓reduceDIte, starNbhd, mem_ofPred_eq]
  · simpa [spoke, h0, starNbhd] using ht

/-- Every point has arbitrarily small open neighbourhoods in which it is joined to every
point. -/
theorem exists_open_joined (z : Comb) (U : Set Comb) (hU : IsOpen U) (hzU : z ∈ U) :
    ∃ V : Set Comb, IsOpen V ∧ z ∈ V ∧ V ⊆ U ∧ ∀ y ∈ V, JoinedIn V z y := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨u, v, hu, hv, hzu, hzv, huv⟩ := isOpen_prod_iff.mp hW z.val.1 z.val.2 hzU
  obtain ⟨ε, hε, hεv⟩ := Metric.isOpen_iff.mp hv _ hzv
  rcases hc : z.val.1 with _ | ⟨n, r⟩
  · rw [hc] at hzu
    obtain ⟨δ, hδ, hδu⟩ := exists_starNbhd_subset hu hzu
    rw [eq_vert hc]
    set t := z.val.2
    refine ⟨{y | y.val.1 ∈ starNbhd δ ∧ dist y.val.2 t < ε}, ?_,
      ⟨trivial, lt_of_eq_of_lt (dist_self _) hε⟩,
      fun y hy ↦ huv ⟨hδu hy.left, hεv hy.right⟩, ?_⟩
    · exact ((isOpen_starNbhd hδ).preimage (continuous_fst.comp continuous_subtypeVal)).inter
        (isOpen_lt ((continuous_snd.comp continuous_subtypeVal).dist continuous_const)
          continuous_const)
    have hvert : ∀ s : I, dist s t < ε → JoinedIn
        {y : Comb | y.val.1 ∈ starNbhd δ ∧ dist y.val.2 t < ε} (vert t) (vert s) := by
      intro s hs
      refine joinedIn_of_map (γ := fun τ ↦ vert (seg t s τ))
        (continuous_vert.comp (continuous_seg t s)) (by rw [seg_zero]) (by rw [seg_one]) ?_
      intro τ
      exact ⟨trivial, dist_seg_lt (lt_of_eq_of_lt (dist_self _) hε) hs τ⟩
    rintro y ⟨hy1, hy2⟩
    rcases hy : y.val.1 with _ | ⟨m, q⟩
    · rw [eq_vert hy]
      exact hvert _ hy2
    · have hh := height_of_pt hy
      rw [hh] at hy2
      rw [eq_tooth hy]
      refine (hvert _ hy2).trans ?_
      have hq : (q : ℝ) < δ m := by
        rw [hy] at hy1
        exact hy1
      refine joinedIn_of_map (γ := fun τ ↦ tooth m (seg 0 (ofIoc q) τ))
        ((continuous_tooth m).comp (continuous_seg _ _)) (by rw [seg_zero, tooth_zero])
        (by rw [seg_one]) ?_
      intro τ
      refine ⟨spoke_mem_starNbhd m ?_, hy2⟩
      have := seg_le_max 0 (ofIoc q) τ
      have h0 : max ((0 : I) : ℝ) (ofIoc q) = q := max_eq_right q.property.left.le
      rw [h0] at this
      exact lt_of_le_of_lt this hq
  · set r₀ := ofIoc r
    have hsp : spoke n r₀ = pt n r := spoke_of_pos n r.property.left
    have hzt : z.val.2 = toothHeight n := height_of_pt hc
    have hpre : IsOpen (spoke n ⁻¹' u) := hu.preimage (continuous_spoke n)
    obtain ⟨η, hη, hηu⟩ := Metric.isOpen_iff.mp hpre r₀ (by
      rw [mem_preimage, hsp, ← hc]
      exact hzu)
    have hret : ∀ s : Ioc (0 : ℝ) 1, retract n (pt n s) = ofIoc s := by
      intro s
      simp [retract, ofIoc]
    refine ⟨{y | y.val.1 ∈ {x : CountableStar | ∃ s, x = pt n s} ∧
      dist (retract n y.val.1) r₀ < η}, ?_,
      ⟨⟨r, hc⟩, by rw [hc, hret]; exact lt_of_eq_of_lt (dist_self _) hη⟩, ?_, ?_⟩
    · exact ((isOpen_openSpoke n).preimage (continuous_fst.comp continuous_subtypeVal)).inter
        (isOpen_lt (((continuous_retract n).comp (continuous_fst.comp continuous_subtypeVal)).dist
          continuous_const) continuous_const)
    · rintro y ⟨⟨s, hs⟩, hy⟩
      refine huv ⟨?_, ?_⟩
      · rw [hs, hret] at hy
        have := hηu hy
        rwa [mem_preimage, spoke_ofIoc, ← hs] at this
      · rw [height_of_pt hs, ← hzt]
        exact hzv
    · rintro y ⟨⟨s, hs⟩, hy⟩
      rw [hs, hret] at hy
      rw [eq_tooth hc, eq_tooth hs]
      refine joinedIn_of_map (γ := fun τ ↦ tooth n (seg r₀ (ofIoc s) τ))
        ((continuous_tooth n).comp (continuous_seg _ _)) (by rw [seg_zero])
        (by rw [seg_one]) ?_
      intro τ
      have hpos : (0 : ℝ) < seg r₀ (ofIoc s) τ := seg_pos r.property.left s.property.left τ
      refine ⟨⟨_, spoke_of_pos n hpos⟩, ?_⟩
      change dist (retract n (spoke n (seg r₀ (ofIoc s) τ))) r₀ < η
      rw [retract_spoke_self]
      exact dist_seg_lt (lt_of_eq_of_lt (dist_self _) hη) hy τ

/-- The comb is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Comb := by
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro z U hU hzU
  obtain ⟨V, hVo, hzV, hVU, hV⟩ := exists_open_joined z U hU hzU
  exact Filter.mem_of_superset (hVo.mem_nhds hzV) fun y hy ↦ (hV y hy).mono hVU

/-- The comb is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace Comb := by
  have := locallyPathConnectedSpace
  have : LocallyInjectivelyPathConnectedSpace Comb :=
    locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected
  exact .of_locallyInjectivelyPathConnectedSpace

/-- The point `1 / (m + 1)` of the unit interval. -/
noncomputable def invSucc (m : ℕ) : I :=
  ⟨1 / (m + 1), by positivity, by
    rw [div_le_one (by positivity)]
    linarith [(m.cast_nonneg : (0 : ℝ) ≤ m)]⟩

/-- The comb is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬ FrechetUrysohnSpace Comb := by
  intro hfu
  let A : Set Comb := range fun p : ℕ × ℕ ↦ tooth p.1 (invSucc p.2)
  have hcl : vert 0 ∈ closure A := by
    rw [_root_.mem_closure_iff]
    intro O hO hO0
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hO
    obtain ⟨u, v, hu, hv, hzu, hzv, huv⟩ := isOpen_prod_iff.mp hW CWStar.center 0 hO0
    obtain ⟨ε, hε, hεv⟩ := Metric.isOpen_iff.mp hv _ hzv
    obtain ⟨δ, hδ, hδu⟩ := exists_starNbhd_subset hu hzu
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (hδ n)
    refine ⟨tooth n (invSucc m), huv ⟨hδu (spoke_mem_starNbhd n hm), hεv ?_⟩, ⟨(n, m), rfl⟩⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |(1 : ℝ) / (n + 2) - 0| < ε
    rw [sub_zero, abs_of_pos (by positivity)]
    refine lt_of_le_of_lt ?_ hn
    gcongr
    norm_num
  obtain ⟨w, hwA, hw⟩ := hfu.closure_subset_seqClosure A hcl
  choose p hp using hwA
  have hK : IsCompact (insert CWStar.center (range fun k ↦ (w k).val.1)) :=
    ((continuous_fst.comp continuous_subtypeVal).tendsto _ |>.comp hw).isCompact_insert_range
  obtain ⟨B, hB⟩ := (isCompact_finite_spokes hK).bddAbove
  have hh : Tendsto (fun k ↦ ((w k).val.2 : ℝ)) atTop (𝓝 0) :=
    ((continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)).tendsto _).comp hw
  obtain ⟨k, hk⟩ := (hh.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / (B + 2) by positivity))).exists
  have hwk : w k = tooth (p k).1 (invSucc (p k).2) := (hp k).symm
  have hpos : (0 : ℝ) < invSucc (p k).2 := by
    change (0 : ℝ) < 1 / ((p k).2 + 1)
    positivity
  have hmem : (p k).1 ∈ {i | ∃ r : Ioc (0 : ℝ) 1, pt i r ∈
      insert CWStar.center (range fun k ↦ (w k).val.1)} :=
    ⟨_, Or.inr ⟨k, show (w k).val.1 = _ by rw [hwk]; exact spoke_of_pos _ hpos⟩⟩
  have hle : (p k).1 ≤ B := hB hmem
  rw [hwk] at hk
  change (1 : ℝ) / ((p k).1 + 2) < 1 / (B + 2) at hk
  rw [div_lt_div_iff_of_pos_left one_pos (by positivity) (by positivity)] at hk
  have : ((p k).1 : ℝ) ≤ B := by exact_mod_cast hle
  linarith

/-- The distance from the centre along a spoke. -/
def radius : CountableStar → ℝ
  | CWStar.center => 0
  | pt _ r => r.val

/-- The distance from the centre of a spoke point is its parameter. -/
theorem radius_spoke (n : ℕ) (t : I) : radius (spoke n t) = t := by
  by_cases ht : t.val = 0
  · simp [radius, spoke, ht]
  · simp [radius, spoke, ht]

/-- The distance from the centre is continuous. -/
theorem continuous_radius : Continuous radius := by
  rw [CWStar.continuous_iff]
  intro i
  have : radius ∘ spoke i = fun t : I ↦ (t : ℝ) := funext (radius_spoke i)
  rw [this]
  exact continuous_subtypeVal

/-- The countable set of comb points with a rational coordinate. -/
noncomputable def ratSet : Set Comb :=
  range (fun q : ℚ ↦ vert (projIcc 0 1 zero_le_one q)) ∪
    range (fun p : ℕ × ℚ ↦ tooth p.1 (projIcc 0 1 zero_le_one p.2))

/-- Only countably many comb points have a rational coordinate. -/
theorem ratSet_countable : ratSet.Countable :=
  (countable_range _).union (countable_range _)

/-- Off the rational points, height plus distance from the centre is irrational. -/
theorem irrational_of_notMem {z : Comb} (hz : z ∉ ratSet) :
    Irrational ((z.val.2 : ℝ) + radius z.val.1) := by
  rcases hc : z.val.1 with _ | ⟨n, r⟩
  · rw [eq_vert hc] at hz
    simp only [radius, add_zero]
    rintro ⟨q, hq⟩
    refine hz (Or.inl ⟨q, ?_⟩)
    change vert (projIcc 0 1 zero_le_one (q : ℝ)) = vert z.val.2
    rw [hq, projIcc_of_mem _ z.val.2.property]
  · rw [eq_tooth hc] at hz
    have hr : Irrational (r : ℝ) := by
      rintro ⟨q, hq⟩
      refine hz (Or.inr ⟨(n, q), ?_⟩)
      change tooth n (projIcc 0 1 zero_le_one (q : ℝ)) = tooth n (ofIoc r)
      rw [hq]
      congr 1
      exact projIcc_of_mem _ (ofIoc r).property
    rw [height_of_pt hc, toothHeight_val]
    have h := hr.ratCast_add ((1 : ℚ) / (n + 2))
    push_cast at h
    exact h

/-- A preconnected set of irrational numbers has at most one point. -/
theorem subsingleton_of_irrational {T : Set ℝ} (hT : IsPreconnected T)
    (h : ∀ x ∈ T, Irrational x) : T.Subsingleton := by
  intro a ha b hb
  by_contra hne
  rcases lt_or_gt_of_ne hne with hab | hab
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hab
    exact h _ (hT.Icc_subset ha hb ⟨hq1.le, hq2.le⟩) ⟨q, rfl⟩
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hab
    exact h _ (hT.Icc_subset hb ha ⟨hq1.le, hq2.le⟩) ⟨q, rfl⟩

/-- A comb point is determined by its height and its distance from the centre. -/
theorem eq_of_height_radius {x y : Comb} (hh : (x.val.2 : ℝ) = y.val.2)
    (hr : radius x.val.1 = radius y.val.1) : x = y := by
  rcases hx : x.val.1 with _ | ⟨n, r⟩ <;> rcases hy : y.val.1 with _ | ⟨m, s⟩
  · exact Subtype.ext (Prod.ext (hx.trans hy.symm) (Subtype.ext hh))
  · rw [hx, hy] at hr
    exact absurd hr (ne_of_lt s.property.left)
  · rw [hx, hy] at hr
    exact absurd hr (ne_of_gt r.property.left)
  · rw [height_of_pt hx, height_of_pt hy] at hh
    obtain rfl := toothHeight_injective (Subtype.ext hh)
    rw [hx, hy] at hr
    rw [eq_tooth hx, eq_tooth hy]
    congr 1
    exact Subtype.ext hr

/-- Deleting the rational points leaves a totally disconnected set. -/
theorem isTotallyDisconnected_compl : IsTotallyDisconnected ratSetᶜ := by
  intro S hS hpre
  let f : Comb → ℝ := fun z ↦ (z.val.2 : ℝ) + radius z.val.1
  let g : Comb → ℝ := fun z ↦ (z.val.2 : ℝ)
  have hg : Continuous g := continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)
  have hf : Continuous f :=
    hg.add (continuous_radius.comp (continuous_fst.comp continuous_subtypeVal))
  have hfS : (f '' S).Subsingleton := subsingleton_of_irrational (hpre.image f hf.continuousOn)
    (by rintro _ ⟨z, hz, rfl⟩; exact irrational_of_notMem (hS hz))
  intro x hx y hy
  have hfxy : f x = f y := hfS ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  have hsub : g '' S ⊆ insert (f x) (range fun n : ℕ ↦ (1 : ℝ) / (n + 2)) := by
    rintro _ ⟨w, hw, rfl⟩
    rcases hc : w.val.1 with _ | ⟨n, r⟩
    · left
      have hfw : f w = f x := hfS ⟨w, hw, rfl⟩ ⟨x, hx, rfl⟩
      simp only [f, hc, radius, add_zero] at hfw
      exact hfw
    · right
      exact ⟨n, by simp only [g, height_of_pt hc, toothHeight_val]⟩
  have hgxy : g x = g y :=
    (((countable_range _).insert _).isTotallyDisconnected _ hsub
      (hpre.image g hg.continuousOn)) ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  refine eq_of_height_radius hgxy ?_
  have : f x - g x = f y - g y := by rw [hfxy, hgxy]
  simpa [f, g] using this

end StarComb

/-- **TBE-OP-9167**: a locally arc connected space with a countable dispersion set that is not
Fréchet–Urysohn. -/
theorem curated100Frontier9167 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9167 :=
  ⟨StarComb.Comb, inferInstance,
    ⟨⟨StarComb.ratSet, StarComb.ratSet_countable, StarComb.isTotallyDisconnected_compl⟩⟩,
    StarComb.locallyArcConnectedSpace, StarComb.not_frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9167
