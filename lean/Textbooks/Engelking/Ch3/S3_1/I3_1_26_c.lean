import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

/-! Proof plan (our own wording). A finite subcover is built in three moves. First, every point of
the inner circle `C₁` lies in a small arc whose neighbourhood sits inside some member of the cover.
Second, compactness of `C₁` (checked in the plane, with the arcs described by a dot-product
inequality) gives finitely many such arcs covering `C₁`. Third, the projected point `p(z)` of each
chosen centre `z` gets one more member of the cover. -/

private lemma dc_disjoint (p : ℝ × ℝ) (h1 : p ∈ circleC1) (h2 : p ∈ circleC2) : False := by
  have a : p.1 ^ 2 + p.2 ^ 2 = 1 := h1
  have b : p.1 ^ 2 + p.2 ^ 2 = 2 := h2
  linarith

private lemma dc_union_or (p : ℝ × ℝ) (h : p ∈ circleC1 ∪ circleC2) :
    p ∈ circleC1 ∨ p ∈ circleC2 := h

private lemma dc_rot_zero (p : ℝ × ℝ) : rotPlane 0 p = p := by
  simp [rotPlane]

private lemma dc_rot_mem {y : ℝ × ℝ} (hy : y ∈ circleC1) (t : ℝ) :
    rotPlane t y ∈ circleC1 := by
  have h1 : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  show (rotPlane t y).1 ^ 2 + (rotPlane t y).2 ^ 2 = 1
  simp only [rotPlane]
  linear_combination (y.1 ^ 2 + y.2 ^ 2) * Real.sin_sq_add_cos_sq t + h1

private lemma dc_rot_add (s t : ℝ) (y : ℝ × ℝ) :
    rotPlane (s + t) y = rotPlane s (rotPlane t y) := by
  simp only [rotPlane, Real.cos_add, Real.sin_add]
  ext <;> dsimp only <;> ring

private lemma dc_pnat_pos (j : ℕ+) : (0 : ℝ) < (j : ℝ) := by
  exact_mod_cast j.pos

private lemma dc_delta_bounds (j : ℕ+) :
    0 < 1 / (2 * (j : ℝ)) ∧ 1 / (2 * (j : ℝ)) ≤ 1 := by
  have hj : (1 : ℝ) ≤ (j : ℝ) := by exact_mod_cast j.pos
  refine ⟨div_pos one_pos (by linarith), ?_⟩
  rw [div_le_one (by linarith)]
  linarith

private lemma dc_arc_self (y : ℝ × ℝ) (j : ℕ+) : y ∈ arcOfC1 y j := by
  refine ⟨0, ?_, (dc_rot_zero y).symm⟩
  rw [abs_zero]
  exact (dc_delta_bounds j).1

private lemma dc_arc_anti {y : ℝ × ℝ} {j k : ℕ+} (h : j ≤ k) :
    arcOfC1 y k ⊆ arcOfC1 y j := by
  rintro w ⟨t, ht, rfl⟩
  refine ⟨t, lt_of_lt_of_le ht ?_, rfl⟩
  have hjk : (j : ℝ) ≤ (k : ℝ) := by exact_mod_cast h
  have hj0 : (0 : ℝ) < (j : ℝ) := dc_pnat_pos j
  exact one_div_le_one_div_of_le (by linarith) (by linarith)

private lemma dc_zeta_norm {w y : ℝ × ℝ} (hw : w ∈ circleC1) (hy : y ∈ circleC1) :
    ‖(⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩ : ℂ)‖ = 1 := by
  have hw' : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  have hy' : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  have h2 : ‖(⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩ : ℂ)‖ ^ 2 = 1 := by
    rw [Complex.sq_norm, Complex.normSq_apply]
    linear_combination (y.1 ^ 2 + y.2 ^ 2) * hw' + hy'
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h2

/-- Membership in an arc, read off from the dot product `w · y`: the arc of length `1/j` is
exactly the set of points of `C₁` whose dot product with the centre exceeds `cos (1/(2j))`. -/
private lemma dc_mem_arc_iff {w y : ℝ × ℝ} (hw : w ∈ circleC1) (hy : y ∈ circleC1) (j : ℕ+) :
    w ∈ arcOfC1 y j ↔ Real.cos (1 / (2 * (j : ℝ))) < w.1 * y.1 + w.2 * y.2 := by
  have hyp : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  have hδ0 := (dc_delta_bounds j).1
  constructor
  · rintro ⟨t, ht, rfl⟩
    have hdot : (rotPlane t y).1 * y.1 + (rotPlane t y).2 * y.2 = Real.cos t := by
      simp only [rotPlane]
      linear_combination (Real.cos t) * hyp
    rw [hdot, ← Real.cos_abs t]
    exact Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg t)
      (le_trans (dc_delta_bounds j).2 (by linarith [Real.pi_gt_three])) ht
  · intro hc
    have hn := dc_zeta_norm hw hy
    have hζ0 : (⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩ : ℂ) ≠ 0 := by
      intro h
      rw [h, norm_zero] at hn
      exact zero_ne_one hn
    have hcos : Real.cos (Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩) =
        w.1 * y.1 + w.2 * y.2 := by
      rw [Complex.cos_arg hζ0, hn, div_one]
    have hsin : Real.sin (Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩) =
        w.2 * y.1 - w.1 * y.2 := by
      rw [Complex.sin_arg, hn, div_one]
    have hlt : |Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩| <
        1 / (2 * (j : ℝ)) := by
      by_contra hcon
      have hcon' : 1 / (2 * (j : ℝ)) ≤ |Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩| :=
        not_lt.1 hcon
      have hpi : |Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩| ≤ Real.pi :=
        abs_le.2 ⟨(Complex.neg_pi_lt_arg _).le, Complex.arg_le_pi _⟩
      have h3 := Real.cos_le_cos_of_nonneg_of_le_pi hδ0.le hpi hcon'
      rw [Real.cos_abs, hcos] at h3
      linarith
    refine ⟨Complex.arg ⟨w.1 * y.1 + w.2 * y.2, w.2 * y.1 - w.1 * y.2⟩, hlt, ?_⟩
    apply Prod.ext
    · simp only [rotPlane]
      rw [hcos, hsin]
      linear_combination (-w.1) * hyp
    · simp only [rotPlane]
      rw [hcos, hsin]
      linear_combination (-w.2) * hyp

private lemma dc_exists_small {ε : ℝ} (hε : 0 < ε) : ∃ j : ℕ+, 1 / (2 * (j : ℝ)) ≤ ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
  have h1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have h2 : 1 / (2 * (((n + 1 : ℕ)) : ℝ)) ≤ 1 / ((n : ℝ) + 1) := by
    apply one_div_le_one_div_of_le h1
    push_cast
    linarith
  exact h2.trans hn.le

private lemma dc_one_sub_le_cos {a : ℝ} (h0 : 0 ≤ a) (h1 : a ≤ 1) : 1 - a ≤ Real.cos a := by
  have := Real.one_sub_sq_div_two_le_cos (x := a)
  nlinarith

private lemma dc_dot_lt_one {w y : ℝ × ℝ} (hw : w ∈ circleC1) (hy : y ∈ circleC1)
    (hne : w ≠ y) : w.1 * y.1 + w.2 * y.2 < 1 := by
  have hw' : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  have hy' : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  by_contra h
  have h' : 1 ≤ w.1 * y.1 + w.2 * y.2 := not_lt.1 h
  apply hne
  have e1 : (w.1 - y.1) ^ 2 = 0 :=
    le_antisymm (by nlinarith [sq_nonneg (w.2 - y.2)]) (sq_nonneg _)
  have e2 : (w.2 - y.2) ^ 2 = 0 :=
    le_antisymm (by nlinarith [sq_nonneg (w.1 - y.1)]) (sq_nonneg _)
  exact Prod.ext (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 e1))
    (sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 e2))

private lemma dc_exists_arc_not_mem {w y : ℝ × ℝ} (hw : w ∈ circleC1) (hy : y ∈ circleC1)
    (hne : w ≠ y) : ∃ j : ℕ+, w ∉ arcOfC1 y j := by
  have hd := dc_dot_lt_one hw hy hne
  obtain ⟨j, hj⟩ := dc_exists_small
    (ε := min 1 (1 - (w.1 * y.1 + w.2 * y.2))) (lt_min one_pos (by linarith))
  refine ⟨j, fun hmem => ?_⟩
  rw [dc_mem_arc_iff hw hy] at hmem
  have ha0 : 0 ≤ 1 / (2 * (j : ℝ)) := (dc_delta_bounds j).1.le
  have ha1 : 1 / (2 * (j : ℝ)) ≤ 1 := hj.trans (min_le_left _ _)
  have ha2 : 1 / (2 * (j : ℝ)) ≤ 1 - (w.1 * y.1 + w.2 * y.2) := hj.trans (min_le_right _ _)
  have e1 := dc_one_sub_le_cos ha0 ha1
  linarith

private lemma dc_arcs_disjoint {x y : ℝ × ℝ} (hx : x ∈ circleC1) (hy : y ∈ circleC1)
    (hne : x ≠ y) : ∃ j : ℕ+, ∀ v ∈ circleC1, v ∈ arcOfC1 x j → v ∉ arcOfC1 y j := by
  have hd := dc_dot_lt_one hx hy hne
  have hx' : x.1 ^ 2 + x.2 ^ 2 = 1 := hx
  have hy' : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  obtain ⟨j, hj⟩ := dc_exists_small
    (ε := min 1 ((1 - (x.1 * y.1 + x.2 * y.2)) / 4)) (lt_min one_pos (by linarith))
  refine ⟨j, fun v hv hvx hvy => ?_⟩
  have hv' : v.1 ^ 2 + v.2 ^ 2 = 1 := hv
  rw [dc_mem_arc_iff hv hx] at hvx
  rw [dc_mem_arc_iff hv hy] at hvy
  have ha0 : 0 ≤ 1 / (2 * (j : ℝ)) := (dc_delta_bounds j).1.le
  have ha1 : 1 / (2 * (j : ℝ)) ≤ 1 := hj.trans (min_le_left _ _)
  have ha2 : 1 / (2 * (j : ℝ)) ≤ (1 - (x.1 * y.1 + x.2 * y.2)) / 4 :=
    hj.trans (min_le_right _ _)
  have e1 := dc_one_sub_le_cos ha0 ha1
  have key : 2 - 2 * (x.1 * y.1 + x.2 * y.2) ≤
      4 * (1 - (v.1 * x.1 + v.2 * x.2)) + 4 * (1 - (v.1 * y.1 + v.2 * y.2)) := by
    nlinarith [sq_nonneg (x.1 - 2 * v.1 + y.1), sq_nonneg (x.2 - 2 * v.2 + y.2)]
  linarith

private lemma dc_arc_sub_c1 {y : ℝ × ℝ} (hy : y ∈ circleC1) {j : ℕ+} {v : ℝ × ℝ}
    (hv : v ∈ arcOfC1 y j) : v ∈ circleC1 := by
  obtain ⟨t, _, rfl⟩ := hv
  exact dc_rot_mem hy t

/-- Arcs around a point of `C₁` nest inside arcs around any nearby centre, provided the
centre is not itself in the smaller arc. -/
private lemma dc_arc_nest {x y : ℝ × ℝ} (hx : x ∈ circleC1) (hy : y ∈ circleC1) {j : ℕ+}
    (hxj : x ∈ arcOfC1 y j) :
    ∃ k : ℕ+, arcOfC1 x k ⊆ arcOfC1 y j ∧ (x = y ∨ y ∉ arcOfC1 x k) := by
  by_cases hxy : x = y
  · exact ⟨j, by subst hxy; exact subset_rfl, Or.inl hxy⟩
  · obtain ⟨t0, ht0, hx_eq⟩ := hxj
    have hd := dc_dot_lt_one hx hy hxy
    have he : 0 < 1 / (2 * (j : ℝ)) - |t0| := sub_pos.2 ht0
    obtain ⟨k, hk⟩ := dc_exists_small
      (ε := min (1 / (2 * (j : ℝ)) - |t0|) (min 1 (1 - (x.1 * y.1 + x.2 * y.2))))
      (lt_min he (lt_min one_pos (by linarith)))
    have hk1 : 1 / (2 * (k : ℝ)) ≤ 1 / (2 * (j : ℝ)) - |t0| := hk.trans (min_le_left _ _)
    have hk2 : 1 / (2 * (k : ℝ)) ≤ 1 := (hk.trans (min_le_right _ _)).trans (min_le_left _ _)
    have hk3 : 1 / (2 * (k : ℝ)) ≤ 1 - (x.1 * y.1 + x.2 * y.2) :=
      (hk.trans (min_le_right _ _)).trans (min_le_right _ _)
    refine ⟨k, ?_, Or.inr ?_⟩
    · rintro w ⟨s, hs, rfl⟩
      refine ⟨s + t0, ?_, ?_⟩
      · have := abs_add_le s t0
        linarith
      · rw [hx_eq, dc_rot_add]
    · intro hyk
      rw [dc_mem_arc_iff hy hx] at hyk
      have e1 := dc_one_sub_le_cos (dc_delta_bounds k).1.le hk2
      have hcomm : y.1 * x.1 + y.2 * x.2 = x.1 * y.1 + x.2 * y.2 := by ring
      linarith

private lemma dc_proj_mem_c2 {z : ℝ × ℝ} (hz : z ∈ circleC1) : projC1ToC2 z ∈ circleC2 := by
  have hz' : z.1 ^ 2 + z.2 ^ 2 = 1 := hz
  have hs2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  show (Real.sqrt 2 * z.1) ^ 2 + (Real.sqrt 2 * z.2) ^ 2 = 2
  linear_combination (z.1 ^ 2 + z.2 ^ 2) * hs2 + 2 * hz'

private lemma dc_proj_not_c1 {w : ℝ × ℝ} (hw : w ∈ circleC1) : projC1ToC2 w ∉ circleC1 :=
  fun h => dc_disjoint _ h (dc_proj_mem_c2 hw)

private lemma dc_proj_inj {a b : ℝ × ℝ} (h : projC1ToC2 a = projC1ToC2 b) : a = b := by
  have hs : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 (by norm_num)).ne'
  have h1 : Real.sqrt 2 * a.1 = Real.sqrt 2 * b.1 := congrArg Prod.fst h
  have h2 : Real.sqrt 2 * a.2 = Real.sqrt 2 * b.2 := congrArg Prod.snd h
  exact Prod.ext (mul_left_cancel₀ hs h1) (mul_left_cancel₀ hs h2)

private lemma dc_proj_surj {p : ℝ × ℝ} (hp : p ∈ circleC2) :
    ∃ w ∈ circleC1, projC1ToC2 w = p := by
  have hp' : p.1 ^ 2 + p.2 ^ 2 = 2 := hp
  have hs2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hsne : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 (by norm_num)).ne'
  refine ⟨((Real.sqrt 2)⁻¹ * p.1, (Real.sqrt 2)⁻¹ * p.2), ?_, ?_⟩
  · show ((Real.sqrt 2)⁻¹ * p.1) ^ 2 + ((Real.sqrt 2)⁻¹ * p.2) ^ 2 = 1
    have h : (Real.sqrt 2)⁻¹ ^ 2 = 1 / 2 := by
      rw [inv_pow, hs2]
      norm_num
    linear_combination (p.1 ^ 2 + p.2 ^ 2) * h + (1 / 2 : ℝ) * hp'
  · apply Prod.ext
    · show Real.sqrt 2 * ((Real.sqrt 2)⁻¹ * p.1) = p.1
      rw [← mul_assoc, mul_inv_cancel₀ hsne, one_mul]
    · show Real.sqrt 2 * ((Real.sqrt 2)⁻¹ * p.2) = p.2
      rw [← mul_assoc, mul_inv_cancel₀ hsne, one_mul]

private lemma dc_mem_U_cases {x q : AlexandroffDoubleCircle} {j : ℕ+}
    (h : q ∈ doubleCircleU x j) :
    q.1 ∈ arcOfC1 x.1 j ∨ ∃ v ∈ arcOfC1 x.1 j, v ≠ x.1 ∧ q.1 = projC1ToC2 v := by
  rcases h with h | ⟨v, ⟨hv, hvne⟩, hqv⟩
  · exact Or.inl h
  · exact Or.inr ⟨v, hv, hvne, hqv.symm⟩

private lemma dc_U_anti (x : AlexandroffDoubleCircle) {j k : ℕ+} (h : j ≤ k) :
    doubleCircleU x k ⊆ doubleCircleU x j := by
  intro q hq
  rcases dc_mem_U_cases hq with h' | ⟨v, hv, hvne, hqv⟩
  · exact Or.inl (dc_arc_anti h h')
  · exact Or.inr ⟨v, ⟨dc_arc_anti h hv, hvne⟩, hqv.symm⟩

private lemma dc_sing_mem (x : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC2) :
    ({x} : Set AlexandroffDoubleCircle) ∈ doubleCircleNbhd x :=
  Or.inr ⟨hx, rfl⟩

private lemma dc_arc_mem (x : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC1) (j : ℕ+) :
    doubleCircleU x j ∈ doubleCircleNbhd x :=
  Or.inl ⟨hx, j, rfl⟩

/-- Separation of a point of `C₂` from a point of `C₁`: the one-point set is a member of the
system at the `C₂` point, and a small arc around the `C₁` point misses it. -/
private lemma dc_sep_c2_c1 (x y : AlexandroffDoubleCircle) (hx : x.1 ∈ circleC2)
    (hy : y.1 ∈ circleC1) :
    ∃ U ∈ doubleCircleNbhd x, ∃ V ∈ doubleCircleNbhd y, U ∩ V = ∅ := by
  obtain ⟨w, hw, hxw⟩ := dc_proj_surj hx
  obtain ⟨j, hj⟩ : ∃ j : ℕ+, w ∈ arcOfC1 y.1 j → w = y.1 := by
    by_cases hwy : w = y.1
    · exact ⟨1, fun _ => hwy⟩
    · obtain ⟨j, hj⟩ := dc_exists_arc_not_mem hw hy hwy
      exact ⟨j, fun h => absurd h hj⟩
  refine ⟨{x}, dc_sing_mem x hx, doubleCircleU y j, dc_arc_mem y hy j, ?_⟩
  refine Set.eq_empty_iff_forall_notMem.2 ?_
  rintro q ⟨h1, h2⟩
  rw [Set.mem_singleton_iff.1 h1] at h2
  rcases dc_mem_U_cases h2 with h | ⟨v, hv, hvne, hxv⟩
  · exact dc_disjoint x.1 (dc_arc_sub_c1 hy h) hx
  · have hvw : v = w := dc_proj_inj (hxv.symm.trans hxw.symm)
    rw [hvw] at hv hvne
    exact hvne (hj hv)

private lemma dc_bp1_nonempty (x : AlexandroffDoubleCircle) : (doubleCircleNbhd x).Nonempty := by
  rcases dc_union_or x.1 x.2 with h | h
  · exact ⟨_, dc_arc_mem x h 1⟩
  · exact ⟨_, dc_sing_mem x h⟩

private lemma dc_bp1_mem (x : AlexandroffDoubleCircle) (U : Set AlexandroffDoubleCircle)
    (hU : U ∈ doubleCircleNbhd x) : x ∈ U := by
  rcases hU with ⟨hx, j, rfl⟩ | ⟨_, rfl⟩
  · exact Or.inl (dc_arc_self x.1 j)
  · exact Set.mem_singleton x

private lemma dc_bp2 (x y : AlexandroffDoubleCircle) (U : Set AlexandroffDoubleCircle)
    (hx : x ∈ U) (hU : U ∈ doubleCircleNbhd y) : ∃ V ∈ doubleCircleNbhd x, V ⊆ U := by
  rcases hU with ⟨hy, j, rfl⟩ | ⟨hy, rfl⟩
  · rcases dc_union_or x.1 x.2 with hx1 | hx2
    · have harc : x.1 ∈ arcOfC1 y.1 j := by
        rcases dc_mem_U_cases hx with h | ⟨v, hv, _, hxv⟩
        · exact h
        · exfalso
          rw [hxv] at hx1
          exact dc_proj_not_c1 (dc_arc_sub_c1 hy hv) hx1
      obtain ⟨k, hk1, hk2⟩ := dc_arc_nest hx1 hy harc
      refine ⟨doubleCircleU x k, dc_arc_mem x hx1 k, ?_⟩
      intro q hq
      rcases dc_mem_U_cases hq with h | ⟨w, hw, hwne, hqw⟩
      · exact Or.inl (hk1 h)
      · have hne' : w ≠ y.1 := by
          rcases hk2 with e | hnot
          · rw [e] at hwne
            exact hwne
          · intro hwy
            rw [hwy] at hw
            exact hnot hw
        exact Or.inr ⟨w, ⟨hk1 hw, hne'⟩, hqw.symm⟩
    · exact ⟨{x}, dc_sing_mem x hx2, singleton_subset_iff.2 hx⟩
  · have hxy : x = y := hx
    subst hxy
    exact ⟨_, dc_sing_mem _ hy, subset_rfl⟩

private lemma dc_bp3 (x : AlexandroffDoubleCircle) :
    ∀ U₁ ∈ doubleCircleNbhd x, ∀ U₂ ∈ doubleCircleNbhd x,
      ∃ U ∈ doubleCircleNbhd x, U ⊆ U₁ ∩ U₂ := by
  intro U₁ h₁ U₂ h₂
  rcases h₁ with ⟨hx, j, rfl⟩ | ⟨hx, rfl⟩
  · rcases h₂ with ⟨_, k, rfl⟩ | ⟨hx2, _⟩
    · have hjk : j ≤ j + k := by
        rw [← PNat.coe_le_coe, PNat.add_coe]
        omega
      have hkjk : k ≤ j + k := by
        rw [← PNat.coe_le_coe, PNat.add_coe]
        omega
      exact ⟨doubleCircleU x (j + k), dc_arc_mem x hx (j + k),
        subset_inter (dc_U_anti x hjk) (dc_U_anti x hkjk)⟩
    · exact (dc_disjoint x.1 hx hx2).elim
  · rcases h₂ with ⟨hx1, _⟩ | ⟨_, rfl⟩
    · exact (dc_disjoint x.1 hx1 hx).elim
    · exact ⟨{x}, dc_sing_mem x hx, subset_inter subset_rfl subset_rfl⟩

private lemma dc_bp4 : NbhdSystemSeparated doubleCircleNbhd := by
  intro x y hxy
  rcases dc_union_or x.1 x.2 with hx1 | hx2 <;> rcases dc_union_or y.1 y.2 with hy1 | hy2
  · have hne : x.1 ≠ y.1 := fun h => hxy (Subtype.ext h)
    obtain ⟨j, hj⟩ := dc_arcs_disjoint hx1 hy1 hne
    refine ⟨doubleCircleU x j, dc_arc_mem x hx1 j, doubleCircleU y j, dc_arc_mem y hy1 j, ?_⟩
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro q ⟨hqx, hqy⟩
    rcases dc_mem_U_cases hqx with h1 | ⟨v, hv, _, hqv⟩ <;>
      rcases dc_mem_U_cases hqy with h2 | ⟨v', hv', _, hqv'⟩
    · exact hj q.1 (dc_arc_sub_c1 hx1 h1) h1 h2
    · exact dc_disjoint q.1 (dc_arc_sub_c1 hx1 h1)
        (by rw [hqv']; exact dc_proj_mem_c2 (dc_arc_sub_c1 hy1 hv'))
    · exact dc_disjoint q.1 (dc_arc_sub_c1 hy1 h2)
        (by rw [hqv]; exact dc_proj_mem_c2 (dc_arc_sub_c1 hx1 hv))
    · have hvv : v = v' := dc_proj_inj (hqv.symm.trans hqv')
      rw [← hvv] at hv'
      exact hj v (dc_arc_sub_c1 hx1 hv) hv hv'
  · obtain ⟨A, hA, B, hB, h⟩ := dc_sep_c2_c1 y x hy2 hx1
    exact ⟨B, hB, A, hA, by rw [Set.inter_comm]; exact h⟩
  · exact dc_sep_c2_c1 x y hx2 hy1
  · refine ⟨{x}, dc_sing_mem x hx2, {y}, dc_sing_mem y hy2, ?_⟩
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro q ⟨h1, h2⟩
    exact hxy ((Set.mem_singleton_iff.1 h1).symm.trans (Set.mem_singleton_iff.1 h2))

private lemma dc_nbhd_axioms : NbhdSystemAxioms doubleCircleNbhd :=
  ⟨dc_bp1_nonempty, dc_bp1_mem, dc_bp2, dc_bp3⟩

private lemma dc_isOpen_of_nbhd {x : AlexandroffDoubleCircle}
    {U : Set AlexandroffDoubleCircle} (hU : U ∈ doubleCircleNbhd x) : IsOpen U :=
  (NbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff dc_nbhd_axioms).2
    ⟨{U}, singleton_subset_iff.2 (mem_iUnion.2 ⟨x, hU⟩), (sUnion_singleton U).symm⟩

private lemma dc_nbhd_subset {U : Set AlexandroffDoubleCircle} (hU : IsOpen U)
    {x : AlexandroffDoubleCircle} (hx : x ∈ U) : ∃ V ∈ doubleCircleNbhd x, V ⊆ U := by
  obtain ⟨A, hA, rfl⟩ := (NbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff dc_nbhd_axioms).1 hU
  obtain ⟨W, hWA, hxW⟩ := mem_sUnion.1 hx
  obtain ⟨y, hy⟩ := mem_iUnion.1 (hA hWA)
  obtain ⟨V, hV, hVW⟩ := dc_bp2 x y W hxW hy
  exact ⟨V, hV, hVW.trans (subset_sUnion_of_mem hWA)⟩

private lemma dc_t2 : T2Space AlexandroffDoubleCircle := by
  refine ⟨fun x y hxy => ?_⟩
  obtain ⟨U, hU, V, hV, hUV⟩ := dc_bp4 x y hxy
  exact ⟨U, V, dc_isOpen_of_nbhd hU, dc_isOpen_of_nbhd hV, dc_bp1_mem x U hU,
    dc_bp1_mem y V hV, Set.disjoint_iff_inter_eq_empty.2 hUV⟩

private lemma dc_isOpen_dotSet (c : ℝ) (y : ℝ × ℝ) :
    IsOpen {p : ℝ × ℝ | c < p.1 * y.1 + p.2 * y.2} :=
  isOpen_lt continuous_const (by fun_prop)

/-- The point of `C₁` with coordinates `z`, as a point of the double circle. -/
private def dcPtC1 (z : circleC1) : AlexandroffDoubleCircle :=
  Subtype.mk z.1 (Or.inl z.2)

/-- The projection `p(z)` of a point `z` of `C₁` to `C₂`, as a point of the double circle. -/
private noncomputable def dcProjPt (z : circleC1) : AlexandroffDoubleCircle :=
  Subtype.mk (projC1ToC2 z.1) (Or.inr (dc_proj_mem_c2 z.2))

private lemma dc_compact : CompactSpace AlexandroffDoubleCircle := by
  classical
  refine ⟨isCompact_iff_finite_subcover.2 ?_⟩
  intro ι U hU hcov
  -- a basic neighbourhood of each point of `C₁`, inside one member of the cover
  have hA : ∀ z : circleC1, ∃ i : ι, ∃ j : ℕ+, doubleCircleU (dcPtC1 z) j ⊆ U i := by
    intro z
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (dcPtC1 z)))
    obtain ⟨V, hV, hVU⟩ := dc_nbhd_subset (hU i) hi
    rcases hV with ⟨_, j, rfl⟩ | ⟨hz2, _⟩
    · exact ⟨i, j, hVU⟩
    · exact (dc_disjoint z.1 z.2 hz2).elim
  choose ia ja hsub using hA
  -- a member of the cover through each projected point
  have hB : ∀ z : circleC1, ∃ i : ι, dcProjPt z ∈ U i := fun z =>
    mem_iUnion.1 (hcov (mem_univ (dcProjPt z)))
  choose ib hib using hB
  -- the arcs around the centres cover `C₁`, and they are open in the plane
  have hcover : circleC1 ⊆ ⋃ z : circleC1,
      {p : ℝ × ℝ | Real.cos (1 / (2 * ((ja z : ℕ+) : ℝ))) < p.1 * z.1.1 + p.2 * z.1.2} := by
    intro w hw
    exact mem_iUnion.2 ⟨⟨w, hw⟩, (dc_mem_arc_iff hw hw (ja ⟨w, hw⟩)).1 (dc_arc_self w _)⟩
  have hK : IsCompact circleC1 := by
    apply Metric.isCompact_of_isClosed_isBounded
    · show IsClosed {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 = 1}
      exact isClosed_eq (by fun_prop) continuous_const
    · refine (Metric.isBounded_closedBall (x := (0 : ℝ × ℝ)) (r := 1)).subset (fun p hp => ?_)
      have hp' : p.1 ^ 2 + p.2 ^ 2 = 1 := hp
      rw [mem_closedBall_zero_iff, Prod.norm_def]
      refine max_le ?_ ?_ <;> rw [Real.norm_eq_abs, abs_le] <;> constructor <;>
        nlinarith [sq_nonneg p.1, sq_nonneg p.2]
  obtain ⟨T, hT⟩ := hK.elim_finite_subcover
    (fun z : circleC1 => {p : ℝ × ℝ | Real.cos (1 / (2 * ((ja z : ℕ+) : ℝ))) < p.1 * z.1.1 + p.2 * z.1.2})
    (fun z => dc_isOpen_dotSet _ _) hcover
  refine ⟨T.image ia ∪ T.image ib, fun x _ => ?_⟩
  rw [mem_iUnion₂]
  by_cases hx1 : x.1 ∈ circleC1
  · obtain ⟨z, hzT, hzx⟩ := mem_iUnion₂.1 (hT hx1)
    have harc : x.1 ∈ arcOfC1 z.1 (ja z) := (dc_mem_arc_iff hx1 z.2 (ja z)).2 hzx
    exact ⟨ia z, Finset.mem_union_left _ (Finset.mem_image_of_mem ia hzT),
      hsub z (Or.inl harc)⟩
  · have hx2 : x.1 ∈ circleC2 := (dc_union_or x.1 x.2).resolve_left hx1
    obtain ⟨w, hw, hxw⟩ := dc_proj_surj hx2
    obtain ⟨z, hzT, hzw⟩ := mem_iUnion₂.1 (hT hw)
    have harc : w ∈ arcOfC1 z.1 (ja z) := (dc_mem_arc_iff hw z.2 (ja z)).2 hzw
    by_cases hwz : w = z.1
    · have hxeq : x = dcProjPt z := Subtype.ext (by
        show x.1 = projC1ToC2 z.1
        rw [← hxw, hwz])
      exact ⟨ib z, Finset.mem_union_right _ (Finset.mem_image_of_mem ib hzT), by
        rw [hxeq]
        exact hib z⟩
    · have hxU : x ∈ doubleCircleU (dcPtC1 z) (ja z) :=
        Or.inr ⟨w, ⟨harc, hwz⟩, hxw⟩
      exact ⟨ia z, Finset.mem_union_left _ (Finset.mem_image_of_mem ia hzT), hsub z hxU⟩

/-- Engelking 3.1.26.c. The Alexandroff double circle (`AlexandroffDoubleCircle`, the space
built from the neighbourhood system `doubleCircleNbhd`) is a compact space in the book's sense,
that is, Hausdorff and quasi-compact. -/
theorem alexandroffDoubleCircle_isCompactSpace :
    Engelking.IsCompactSpace AlexandroffDoubleCircle := by
  unfold IsCompactSpace
  exact ⟨dc_t2, dc_compact⟩

end Engelking
