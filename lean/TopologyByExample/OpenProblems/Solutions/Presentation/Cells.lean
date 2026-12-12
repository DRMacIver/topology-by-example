/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.CWWedgeLandmarks
public import TopologyByExample.OpenProblems.Solutions.Presentation.Cone

/-!
# Cells of the mapping cone of a map between bouquets

For a center-preserving map of finite bouquets, the mapping cone has two vertices,
one edge for each target petal and one edge joining the vertices, and one two-cell
for each source petal.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Topology Filter Function Metric
open scoped unitInterval

namespace TopologyByExample.Presentation

/-- The center makes every bouquet nonempty. -/
private instance {ι : Type} : Nonempty (Bouquet ι) := ⟨Bouquet.center⟩

private def scale (r : ℝ) : I := projIcc 0 1 zero_le_one ((r + 1) / 2)

private def unscale (r : ℝ) : ℝ := 2 * r - 1

private theorem continuous_scale : Continuous scale :=
  continuous_projIcc.comp ((continuous_id.add continuous_const).div_const 2)

private theorem continuous_unscale : Continuous unscale :=
  (continuous_const.mul continuous_id).sub continuous_const

private theorem scale_val {r : ℝ} (h : |r| ≤ 1) : (scale r : ℝ) = (r + 1) / 2 := by
  obtain ⟨hl, hu⟩ := abs_le.mp h
  exact congrArg Subtype.val (projIcc_of_mem zero_le_one ⟨by linarith, by linarith⟩)

private theorem scale_unscale (t : I) : scale (unscale t) = t := by
  have he : (unscale t + 1) / 2 = (t : ℝ) := by unfold unscale; ring
  unfold scale
  rw [he, projIcc_of_mem _ t.property]

private theorem abs_unscale_le (t : I) : |unscale t| ≤ 1 := by
  have := t.property
  unfold unscale
  exact abs_le.mpr ⟨by linarith [this.1], by linarith [this.2]⟩

private theorem scale_inside {r : ℝ} (h : |r| < 1) :
    0 < (scale r : ℝ) ∧ (scale r : ℝ) < 1 := by
  rw [scale_val h.le]
  obtain ⟨hl, hu⟩ := abs_lt.mp h
  exact ⟨by linarith, by linarith⟩

private theorem scale_ne_zero {r : ℝ} (h : |r| < 1) : scale r ≠ 0 :=
  unitInterval.coe_ne_zero.mp (scale_inside h).1.ne'

private theorem scale_ne_one {r : ℝ} (h : |r| < 1) : scale r ≠ 1 :=
  unitInterval.coe_ne_one.mp (scale_inside h).2.ne

private theorem scale_neg_one : scale (-1) = 0 := by
  apply Subtype.ext
  rw [scale_val (by norm_num)]
  norm_num

private theorem scale_one : scale 1 = 1 := by
  apply Subtype.ext
  rw [scale_val (by norm_num)]
  norm_num

private theorem abs_lt_of_mem_ball {n : ℕ} {v : Fin n → ℝ} (hv : v ∈ ball 0 1)
    (j : Fin n) : |v j| < 1 := by
  simpa only [Real.norm_eq_abs] using
    (pi_norm_lt_iff zero_lt_one).mp (mem_ball_zero_iff.mp hv) j

private theorem point_closedBall {n : ℕ} (t : Fin n → I) :
    (fun j ↦ unscale (t j)) ∈ closedBall (0 : Fin n → ℝ) 1 := by
  rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
  intro j
  simpa only [Real.norm_eq_abs] using abs_unscale_le (t j)

private theorem eq_endpoint_of_abs_eq_one {r : ℝ} (h : |r| = 1) :
    scale r = 0 ∨ scale r = 1 := by
  rcases abs_choice r with he | he
  · right
    rw [← he, h, scale_one]
  · left
    have : r = -1 := by linarith
    rw [this, scale_neg_one]

private theorem sphere_endpoint {n : ℕ} {v : Fin n → ℝ} (hv : v ∈ sphere 0 1) :
    ∃ j, scale (v j) = 0 ∨ scale (v j) = 1 := by
  have hc := mem_closedBall.mp (sphere_subset_closedBall hv)
  rw [dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one] at hc
  by_contra! h
  have hlt : v ∈ ball 0 1 := by
    rw [mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one]
    intro j
    by_contra! hj
    have he : |v j| = 1 := le_antisymm (by simpa only [← Real.norm_eq_abs] using hc j)
      (by simpa only [Real.norm_eq_abs] using hj)
    exact (eq_endpoint_of_abs_eq_one he).elim (h j).1 (h j).2
  exact (mem_ball.mp hlt).ne (mem_sphere.mp hv)

private def petalRadius {ι : Type} : Bouquet ι → ℝ
  | .center => 0
  | .pt _ r => r

private theorem petal_scale {ι : Type} (i : ι) {r : ℝ} (hr : |r| < 1) :
    Bouquet.petal i (scale r) = .pt i ⟨scale r, (scale_inside hr).1, (scale_inside hr).2⟩ :=
  Bouquet.petal_of_mem_Ioo i (scale_inside hr).1 (scale_inside hr).2

private theorem radius_continuousOn {ι : Type} (i : ι) :
    ContinuousOn petalRadius (Bouquet.openPetal i) := by
  rw [continuousOn_open_iff (Bouquet.isOpen_openPetal i)]
  intro U hU
  apply (Bouquet.isOpen_iff _).mpr
  intro j
  by_cases hji : j = i
  · subst j
    have he : Bouquet.petal i ⁻¹' (Bouquet.openPetal i ∩ petalRadius ⁻¹' U) =
        ({t : I | 0 < (t : ℝ) ∧ (t : ℝ) < 1} ∩ ((↑) : I → ℝ) ⁻¹' U) := by
      ext t
      by_cases ht : 0 < (t : ℝ) ∧ (t : ℝ) < 1
      · rw [mem_preimage, Bouquet.petal_of_mem_Ioo i ht.1 ht.2]
        exact ⟨fun h ↦ ⟨ht, h.2⟩, fun h ↦ ⟨⟨_, rfl⟩, h.2⟩⟩
      · rw [mem_preimage, Bouquet.petal_of_not_mem_Ioo i ht]
        constructor
        · rintro ⟨⟨_, e⟩, _⟩
          exact nomatch e
        · exact fun h ↦ (ht h.1).elim
    rw [he]
    exact ((isOpen_Ioi.preimage continuous_subtypeVal).inter
      (isOpen_Iio.preimage continuous_subtypeVal)).inter (hU.preimage continuous_subtypeVal)
  · have he : Bouquet.petal j ⁻¹' (Bouquet.openPetal i ∩ petalRadius ⁻¹' U) = ∅ := by
      ext t
      rw [mem_preimage, mem_empty_iff_false, iff_false]
      rintro ⟨⟨r, hr⟩, _⟩
      by_cases ht : 0 < (t : ℝ) ∧ (t : ℝ) < 1
      · rw [Bouquet.petal_of_mem_Ioo j ht.1 ht.2] at hr
        exact hji (Bouquet.pt.inj hr).1
      · rw [Bouquet.petal_of_not_mem_Ioo j ht] at hr
        exact nomatch hr
    rw [he]
    exact isOpen_empty

private abbrev ConeCell (ι κ : Type) : ℕ → Type
  | 0 => Bool
  | 1 => Option κ
  | 2 => ι
  | _ + 3 => Empty

variable {ι κ : Type} (f : C(Bouquet ι, Bouquet κ))

open MapCone

private def vertex (b : Bool) : MapCone f :=
  if b then apex f else incl f Bouquet.center

private def param : (n : ℕ) → ConeCell ι κ n → (Fin n → I) → MapCone f
  | 0, b, _ => vertex f b
  | 1, none, t => cyl f (Bouquet.center, t 0)
  | 1, some j, t => incl f (Bouquet.petal j (t 0))
  | 2, i, t => cyl f (Bouquet.petal i (t 1), t 0)
  | _ + 3, e, _ => e.elim

private def inclInv : MapCone f → Bouquet κ := invFun (incl f)

private theorem inclInv_incl (x : Bouquet κ) : inclInv f (incl f x) = x :=
  leftInverse_invFun (incl_injective f) x

private theorem continuousOn_inclInv [Finite κ] :
    ContinuousOn (inclInv f) (range (incl f)) := by
  have := Bouquet.compactSpace (ι := κ)
  have he := (isClosedEmbedding_incl f).isEmbedding.isInducing
  rw [← image_univ]
  exact he.continuousOn_image_iff.mpr
    (continuous_id.continuousOn.congr (fun x _ ↦ inclInv_incl f x))

private def coord : (n : ℕ) → ConeCell ι κ n → MapCone f → Fin n → ℝ
  | 0, _, _, j => j.elim0
  | 1, none, z, _ => height f z
  | 1, some _, z, _ => petalRadius (inclInv f z)
  | 2, _, z, j => Fin.cases (height f z : ℝ) (fun _ ↦ petalRadius (base f z)) j
  | _ + 3, e, _, _ => e.elim

private def chartFun (n : ℕ) (i : ConeCell ι κ n) (v : Fin n → ℝ) : MapCone f :=
  param f n i (fun j ↦ scale (v j))

private theorem recover_coord (n : ℕ) (i : ConeCell ι κ n) (v : Fin n → ℝ)
    (hv : v ∈ ball 0 1) (j : Fin n) : coord f n i (chartFun f n i v) j = scale (v j) := by
  match n, i with
  | 0, _ => exact j.elim0
  | 1, none =>
    have hj : j = 0 := Subsingleton.elim _ _
    subst j
    simp only [coord, chartFun, param, height_cyl]
  | 1, some i =>
    have hj : j = 0 := Subsingleton.elim _ _
    subst j
    simp only [coord, chartFun, param, inclInv_incl, petal_scale i (abs_lt_of_mem_ball hv 0)]
    rfl
  | 2, i =>
    have h0 := abs_lt_of_mem_ball hv 0
    have h1 := abs_lt_of_mem_ball hv 1
    refine Fin.cases ?_ (fun k ↦ ?_) j
    · simp only [coord, chartFun, param, Fin.cases_zero, height_cyl]
    · have hk : k = 0 := Subsingleton.elim _ _
      subst k
      change petalRadius (base f (cyl f (Bouquet.petal i (scale (v 1)), scale (v 0)))) =
        ↑(scale (v 1))
      rw [base_cyl f (Bouquet.petal i (scale (v 1)), scale (v 0))
        (scale_ne_zero h0) (scale_ne_one h0)]
      change petalRadius (Bouquet.petal i (scale (v 1))) = _
      rw [petal_scale i h1]
      rfl
  | _ + 3, i => exact i.elim

private theorem recover_point (n : ℕ) (i : ConeCell ι κ n) (v : Fin n → ℝ)
    (hv : v ∈ ball 0 1) : (fun j ↦ unscale (coord f n i (chartFun f n i v) j)) = v := by
  funext j
  rw [recover_coord f n i v hv j, scale_val (abs_lt_of_mem_ball hv j).le]
  unfold unscale
  ring

private def chart (n : ℕ) (i : ConeCell ι κ n) : PartialEquiv (Fin n → ℝ) (MapCone f) where
  toFun := chartFun f n i
  invFun z j := unscale (coord f n i z j)
  source := ball 0 1
  target := chartFun f n i '' ball 0 1
  map_source' v hv := mem_image_of_mem _ hv
  map_target' _ := by
    rintro ⟨v, hv, rfl⟩
    rwa [recover_point f n i v hv]
  left_inv' v hv := recover_point f n i v hv
  right_inv' _ := by
    rintro ⟨v, hv, rfl⟩
    rw [recover_point f n i v hv]

private theorem chart_continuous (n : ℕ) (i : ConeCell ι κ n) :
    Continuous (chart f n i) := by
  have hc : ∀ j : Fin n, Continuous (fun v : Fin n → ℝ ↦ scale (v j)) :=
    fun j ↦ continuous_scale.comp (continuous_apply j)
  match n, i with
  | 0, _ => exact continuous_const
  | 1, none => exact (continuous_cyl f).comp (continuous_const.prodMk (hc 0))
  | 1, some i => exact (continuous_incl f).comp ((Bouquet.continuous_petal i).comp (hc 0))
  | 2, i =>
    exact (continuous_cyl f).comp
      (((Bouquet.continuous_petal i).comp (hc 1)).prodMk (hc 0))
  | _ + 3, i => exact i.elim

private theorem coord_continuousOn [Finite κ] (n : ℕ)
    (i : ConeCell ι κ n) (j : Fin n) :
    ContinuousOn (fun z ↦ coord f n i z j) (chart f n i).target := by
  match n, i with
  | 0, _ => exact j.elim0
  | 1, none =>
    exact (continuous_subtypeVal.comp (continuous_height f)).continuousOn
  | 1, some i =>
    apply (radius_continuousOn i).comp
      ((continuousOn_inclInv f).mono ?_) ?_
    · rintro z ⟨v, _, rfl⟩
      exact ⟨_, rfl⟩
    · rintro z ⟨v, hv, rfl⟩
      have h := abs_lt_of_mem_ball hv 0
      change inclInv f (incl f (Bouquet.petal i (scale (v 0)))) ∈ Bouquet.openPetal i
      rw [inclInv_incl, petal_scale i h]
      exact ⟨_, rfl⟩
  | 2, i =>
    refine Fin.cases ?_ (fun k ↦ ?_) j
    · exact (continuous_subtypeVal.comp (continuous_height f)).continuousOn
    · apply (radius_continuousOn i).comp ((continuousOn_base f).mono ?_) ?_
      · rintro z ⟨v, hv, rfl⟩
        have h := abs_lt_of_mem_ball hv 0
        change height f (cyl f (_, scale (v 0))) ≠ 0 ∧
          height f (cyl f (_, scale (v 0))) ≠ 1
        exact ⟨scale_ne_zero h, scale_ne_one h⟩
      · rintro z ⟨v, hv, rfl⟩
        have h := abs_lt_of_mem_ball hv 0
        change base f (cyl f (Bouquet.petal i (scale (v 1)), scale (v 0))) ∈ Bouquet.openPetal i
        rw [base_cyl f (Bouquet.petal i (scale (v 1)), scale (v 0))
          (scale_ne_zero h) (scale_ne_one h)]
        change Bouquet.petal i (scale (v 1)) ∈ Bouquet.openPetal i
        rw [petal_scale i (abs_lt_of_mem_ball hv 1)]
        exact ⟨_, rfl⟩
  | _ + 3, i => exact i.elim

private def cellOf (z : MapCone f) : Σ n, ConeCell ι κ n :=
  if height f z = 0 then
    match inclInv f z with
    | .center => ⟨0, false⟩
    | .pt i _ => ⟨1, some i⟩
  else if height f z = 1 then ⟨0, true⟩
  else
    match base f z with
    | .center => ⟨1, none⟩
    | .pt i _ => ⟨2, i⟩

private theorem label_chart (n : ℕ) (i : ConeCell ι κ n) (v : Fin n → ℝ)
    (hv : v ∈ ball 0 1) : cellOf f (chart f n i v) = ⟨n, i⟩ := by
  match n, i with
  | 0, false => simp [chart, chartFun, param, vertex, cellOf, height_incl, inclInv_incl]
  | 0, true =>
    rw [show chart f 0 true v = cyl f (Bouquet.center, 1) from (cyl_one f _).symm]
    simp [cellOf]
  | 1, none =>
    have h := abs_lt_of_mem_ball hv 0
    simp [chart, chartFun, param, cellOf, height_cyl, scale_ne_zero h, scale_ne_one h,
      base_cyl f (Bouquet.center, scale (v 0)) (scale_ne_zero h) (scale_ne_one h)]
  | 1, some i =>
    simp [chart, chartFun, param, cellOf, height_incl, inclInv_incl,
      petal_scale i (abs_lt_of_mem_ball hv 0)]
  | 2, i =>
    have h := abs_lt_of_mem_ball hv 0
    simp only [chart, PartialEquiv.coe_mk, chartFun, param, cellOf, height_cyl, scale_ne_zero h,
      scale_ne_one h, ite_false]
    rw [base_cyl f (Bouquet.petal i (scale (v 1)), scale (v 0)) (scale_ne_zero h) (scale_ne_one h)]
    simp only [petal_scale i (abs_lt_of_mem_ball hv 1)]
  | _ + 3, i => exact i.elim

private theorem disjoint_cells :
    (univ : Set (Σ n, ConeCell ι κ n)).PairwiseDisjoint
      (fun ni ↦ chart f ni.1 ni.2 '' ball 0 1) := by
  rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
  apply disjoint_left.mpr
  rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
  exact hne ((label_chart f n i v hv).symm.trans
    ((congrArg (cellOf f) he).symm.trans (label_chart f m j w hw)))

private theorem param_mem_closed (n : ℕ) (i : ConeCell ι κ n) (t : Fin n → I) :
    param f n i t ∈ chart f n i '' closedBall 0 1 := by
  refine ⟨_, point_closedBall t, ?_⟩
  change param f n i (fun j ↦ scale (unscale (t j))) = param f n i t
  simp only [scale_unscale]

private theorem incl_mem_closed (b : Bouquet κ) :
    ∃ n < 2, ∃ i : ConeCell ι κ n, incl f b ∈ chart f n i '' closedBall 0 1 := by
  cases b with
  | center => exact ⟨0, by decide, false, param_mem_closed f 0 false (fun j ↦ j.elim0)⟩
  | pt i r =>
    let t : I := ⟨r, r.property.1.le, r.property.2.le⟩
    have ht := param_mem_closed f 1 (some i) (fun _ ↦ t)
    change incl f (Bouquet.petal i t) ∈ _ at ht
    rw [Bouquet.petal_of_mem_Ioo i r.property.1 r.property.2] at ht
    exact ⟨1, by decide, some i, ht⟩

private theorem boundary (hf : f Bouquet.center = Bouquet.center)
    (n : ℕ) (i : ConeCell ι κ n) :
    MapsTo (chart f n i) (sphere 0 1)
      (⋃ (m < n) (j : ConeCell ι κ m), chart f m j '' closedBall 0 1) := by
  intro v hv
  simp only [mem_iUnion, exists_prop]
  match n, i with
  | 0, _ =>
    obtain ⟨j, _⟩ := sphere_endpoint hv
    exact j.elim0
  | 1, none =>
    obtain ⟨j, hj⟩ := sphere_endpoint hv
    have hej : j = 0 := Subsingleton.elim _ _
    subst j
    change ∃ m < 1, ∃ j : ConeCell ι κ m, cyl f (_, scale (v 0)) ∈ _
    rcases hj with h | h
    · rw [h, cyl_zero, hf]
      exact ⟨0, by decide, false, param_mem_closed f 0 false (fun j ↦ j.elim0)⟩
    · rw [h, cyl_one]
      exact ⟨0, by decide, true, param_mem_closed f 0 true (fun j ↦ j.elim0)⟩
  | 1, some i =>
    obtain ⟨j, hj⟩ := sphere_endpoint hv
    have hej : j = 0 := Subsingleton.elim _ _
    subst j
    have he : Bouquet.petal i (scale (v 0)) = Bouquet.center :=
      hj.elim (fun h ↦ h ▸ Bouquet.petal_zero i) (fun h ↦ h ▸ Bouquet.petal_one i)
    change ∃ m < 1, ∃ j : ConeCell ι κ m, incl f (Bouquet.petal i (scale (v 0))) ∈ _
    rw [he]
    exact ⟨0, by decide, false, param_mem_closed f 0 false (fun j ↦ j.elim0)⟩
  | 2, i =>
    obtain ⟨j, hj⟩ := sphere_endpoint hv
    change ∃ m < 2, ∃ j : ConeCell ι κ m,
      cyl f (Bouquet.petal i (scale (v 1)), scale (v 0)) ∈ _
    fin_cases j
    · change scale (v 0) = 0 ∨ scale (v 0) = 1 at hj
      rcases hj with h | h
      · rw [h, cyl_zero]
        exact incl_mem_closed f _
      · rw [h, cyl_one]
        exact ⟨0, by decide, true, param_mem_closed f 0 true (fun j ↦ j.elim0)⟩
    · change scale (v 1) = 0 ∨ scale (v 1) = 1 at hj
      have he : Bouquet.petal i (scale (v 1)) = Bouquet.center :=
        hj.elim (fun h ↦ h ▸ Bouquet.petal_zero i) (fun h ↦ h ▸ Bouquet.petal_one i)
      rw [he]
      exact ⟨1, by decide, none, param_mem_closed f 1 none (fun _ ↦ scale (v 0))⟩
  | _ + 3, i => exact i.elim

private theorem cover :
    (⋃ (n : ℕ) (j : ConeCell ι κ n), chart f n j '' closedBall 0 1) = univ := by
  apply eq_univ_of_forall
  intro z
  simp only [mem_iUnion]
  induction z using MapCone.inductionOn with
  | hi b =>
    obtain ⟨m, _, j, hj⟩ := incl_mem_closed f b
    exact ⟨m, j, hj⟩
  | hc x =>
    obtain ⟨a, t⟩ := x
    cases a with
    | center => exact ⟨1, none, param_mem_closed f 1 none (fun _ ↦ t)⟩
    | pt i r =>
      let s : I := ⟨r, r.property.1.le, r.property.2.le⟩
      let u : Fin 2 → I := Fin.cases t (fun _ ↦ s)
      have hu := param_mem_closed f 2 i u
      change cyl f (Bouquet.petal i s, t) ∈ _ at hu
      rw [Bouquet.petal_of_mem_Ioo i r.property.1 r.property.2] at hu
      exact ⟨2, i, hu⟩

/-- The finite CW structure of the mapping cone of a center-preserving map of finite bouquets. -/
@[instance_reducible]
def mapConeCWComplex [Finite ι] [Finite κ]
    (hf : f Bouquet.center = Bouquet.center) : CWComplex (univ : Set (MapCone f)) := by
  refine CWComplex.mkFinite univ (ConeCell ι κ) (chart f)
    ?_ ?_ (fun _ _ ↦ rfl) (fun n i ↦ (chart_continuous f n i).continuousOn) ?_
    (disjoint_cells f) (boundary f hf) (cover f)
  · refine eventually_atTop.mpr ⟨3, ?_⟩
    intro n hn
    match n with
    | 0 | 1 | 2 => omega
    | _ + 3 => exact inferInstanceAs (IsEmpty Empty)
  · intro n
    match n with
    | 0 => exact inferInstanceAs (Finite Bool)
    | 1 => exact inferInstanceAs (Finite (Option κ))
    | 2 => exact ‹Finite ι›
    | _ + 3 => exact inferInstanceAs (Finite Empty)
  · intro n i
    apply continuousOn_pi.mpr
    intro j
    exact continuous_unscale.comp_continuousOn (coord_continuousOn f n i j)

/-- The mapping cone of a center-preserving map of finite bouquets is a CW complex. -/
theorem mapCone_cwComplexSpace [Finite ι] [Finite κ]
    (hf : f Bouquet.center = Bouquet.center) : CWComplexSpace (MapCone f) :=
  ⟨inferInstance, ⟨mapConeCWComplex f hf⟩⟩

/-- The mapping cone of any continuous map between finite bouquets is compact. -/
theorem mapCone_compactSpace [Finite ι] [Finite κ] : CompactSpace (MapCone f) := by
  have := Bouquet.compactSpace (ι := ι)
  have := Bouquet.compactSpace (ι := κ)
  infer_instance

end TopologyByExample.Presentation
