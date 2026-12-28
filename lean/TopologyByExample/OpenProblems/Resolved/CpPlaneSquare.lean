/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
import TopologyByExample.Theorems.Consolidated.TbeOp0442

/-!
# A function space which is not `d`-separable but has a `d`-separable square

The space `X` is the union of `ω₂` copies of the plane in a product of planes that was built from a
coloring of pairs in the answer to the question on squares (TBE-OP-0442). The hereditary Lindelöf
degree of `C_p(X)` is at most `ℵ₁`. The `i`-th copy projects identically to the `i`-th coordinate,
and onto a subset of a line in every other coordinate.

A pair of functions is a map to the plane. There are `ℵ₂` finite systems of rational conditions on
such maps. Give each satisfiable system its own coordinate, and add to that coordinate a bounded
correction such that the sum satisfies the system. For a given bound on the correction these maps
form a discrete set, since a large triangle in the copy with the same index is nearly fixed by the
corresponding map, while the other maps nearly flatten it. So the square of `C_p(X)` has a
`σ`-discrete dense subset.

A `σ`-discrete dense subset of `C_p(X)` itself would have cardinality at most `ℵ₁`. Then one
function would nearly take the values `0`, `1`, `2` at the vertices of a triangle in `ℵ₂` copies of
the plane. With this function one can write down `ℵ₂` functions, the sums of the distances of a
coordinate to the vertices weighted by bump functions, which form a discrete set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PlaneSquare

open DowkerAlephTwo Solutions.TbeOp0442

/-- The vertices of a triangle. -/
private def vertex (k : Fin 3) : Plane := (if k = 1 then 1 else 0, if k = 2 then 1 else 0)

/-- Points near the vertices are not collinear. -/
private theorem not_onLine {u : Plane → Plane} (hu : OnLine u)
    (h : ∀ k, dist (u (vertex k)) (vertex k) < 1 / 10) : False := by
  obtain ⟨v, w, hu⟩ := hu
  choose t ht using hu
  have h1 (k : Fin 3) (x y : ℝ) (hx : (vertex k).1 = x) (hy : (vertex k).2 = y) :
      |(u (vertex k)).1 - x| < 1 / 10 ∧ |(u (vertex k)).2 - y| < 1 / 10 := by
    rw [← hx, ← hy]
    have h2 := h k
    rw [Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq] at h2
    exact h2
  have h3 (k : Fin 3) : (u (vertex k)).1 = v.1 + t (vertex k) * (w.1 - v.1) ∧
      (u (vertex k)).2 = v.2 + t (vertex k) * (w.2 - v.2) := by
    rw [ht (vertex k)]
    exact ⟨rfl, rfl⟩
  obtain ⟨h01, h02⟩ := h1 0 0 0 (by simp [vertex]) (by simp [vertex])
  obtain ⟨h11, h12⟩ := h1 1 1 0 (by simp [vertex]) (by simp [vertex])
  obtain ⟨h21, h22⟩ := h1 2 0 1 (by simp [vertex]) (by simp [vertex])
  obtain ⟨e01, e02⟩ := h3 0
  obtain ⟨e11, e12⟩ := h3 1
  obtain ⟨e21, e22⟩ := h3 2
  set a0 := (u (vertex 0)).1
  set b0 := (u (vertex 0)).2
  set a1 := (u (vertex 1)).1
  set b1 := (u (vertex 1)).2
  set a2 := (u (vertex 2)).1
  set b2 := (u (vertex 2)).2
  rw [abs_lt] at h01 h02 h11 h12 h21 h22
  have hdet : (a1 - a0) * (b2 - b0) = (a2 - a0) * (b1 - b0) := by
    rw [e01, e02, e11, e12, e21, e22]
    ring
  have h4 : (8 / 10 : ℝ) * (8 / 10) ≤ (a1 - a0) * (b2 - b0) :=
    mul_le_mul (by linarith) (by linarith) (by norm_num) (by linarith)
  have h5 : |(a2 - a0) * (b1 - b0)| ≤ (2 / 10) * (2 / 10) := by
    rw [abs_mul]
    exact mul_le_mul (abs_le.2 ⟨by linarith, by linarith⟩) (abs_le.2 ⟨by linarith, by linarith⟩)
      (abs_nonneg _) (by norm_num)
  have h6 := (abs_le.1 h5).2
  linarith

/-- The scaled form of the preceding statement. -/
private theorem not_onLine_scaled {u : Plane → Plane} (hu : OnLine u) {s : ℝ} (hs : 0 < s)
    (h : ∀ k, dist (u (s • vertex k)) (s • vertex k) < s / 10) : False := by
  have hl : OnLine fun x ↦ s⁻¹ • u (s • x) := by
    obtain ⟨v, w, hu⟩ := hu
    refine ⟨s⁻¹ • v, s⁻¹ • w, fun x ↦ ?_⟩
    obtain ⟨t, ht⟩ := hu (s • x)
    refine ⟨t, ?_⟩
    simp only [ht, along, smul_add, smul_sub]
    rw [smul_comm s⁻¹ t v, smul_comm s⁻¹ t w]
  refine not_onLine hl fun k ↦ ?_
  have h1 : vertex k = s⁻¹ • s • vertex k := (inv_smul_smul₀ hs.ne' _).symm
  have h2 := h k
  calc dist (s⁻¹ • u (s • vertex k)) (vertex k)
      = dist (s⁻¹ • u (s • vertex k)) (s⁻¹ • s • vertex k) := by rw [← h1]
    _ = s⁻¹ * dist (u (s • vertex k)) (s • vertex k) := by
      rw [dist_smul₀, Real.norm_of_nonneg (inv_pos.mpr hs).le]
    _ < s⁻¹ * (s / 10) := by gcongr
    _ = 1 / 10 := by field_simp

/-! ### Clamping -/

/-- The nearest point of the square of radius `r`. -/
private noncomputable def clamp (r : ℝ) (p : Plane) : Plane :=
  (max (-r) (min r p.1), max (-r) (min r p.2))

private theorem continuous_clamp (r : ℝ) : Continuous (clamp r) := by
  unfold clamp
  fun_prop

private theorem norm_clamp {r : ℝ} (hr : 0 ≤ r) (p : Plane) : ‖clamp r p‖ ≤ r := by
  rw [Prod.norm_def, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs, abs_le, abs_le]
  refine ⟨⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩,
    le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩

private theorem clamp_eq {r : ℝ} {p : Plane} (h : ‖p‖ ≤ r) : clamp r p = p := by
  rw [Prod.norm_def, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs, abs_le, abs_le] at h
  refine Prod.ext ?_ ?_
  · rw [clamp, min_eq_right h.1.2, max_eq_right h.1.1]
  · rw [clamp, min_eq_right h.2.2, max_eq_right h.2.1]

/-! ### The square -/

section Square

variable (c : Omega2 → Omega2 → ℕ)

/-- The index of a ball with rational data. -/
private abbrev Idx : Type := ℕ × ℕ

private noncomputable def centre (a : Idx) : Plane := denseSeq Plane a.1

private noncomputable def rad (a : Idx) : ℝ := 1 / ((a.2 : ℝ) + 1)

private theorem rad_pos (a : Idx) : 0 < rad a := Nat.one_div_pos_of_nat

private theorem exists_idx {U : Set Plane} (hU : IsOpen U) {x : Plane} (hx : x ∈ U) :
    ∃ a : Idx, x ∈ Metric.ball (centre a) (rad a) ∧ Metric.closedBall (centre a) (rad a) ⊆ U := by
  obtain ⟨ε, hε, hs⟩ := Metric.isOpen_iff.mp hU x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨m, hm⟩ := (denseRange_denseSeq Plane).exists_dist_lt x
    (show (0 : ℝ) < 1 / ((n : ℝ) + 1) from Nat.one_div_pos_of_nat)
  refine ⟨(m, n), hm, fun y hy ↦ hs ?_⟩
  have h1 : dist y (denseSeq Plane m) ≤ 1 / ((n : ℝ) + 1) := hy
  have h2 := dist_triangle_right y x (denseSeq Plane m)
  exact Metric.mem_ball.mpr (by linarith)

/-- A finite system of conditions on maps from the space to the plane. -/
private abbrev Datum : Type := Finset (Omega2 × Idx × Idx)

/-- A bounded continuous map satisfies a system of conditions. -/
private def Sat (e : Datum) (g : carrier c → Plane) : Prop :=
  Continuous g ∧ (∃ b, ∀ x, ‖g x‖ ≤ b) ∧ ∀ q ∈ e,
    ∀ t ∈ Metric.closedBall (centre q.2.1) (rad q.2.1),
      g (point c q.1 t) ∈ Metric.ball (centre q.2.2) (rad q.2.2)

/-- The map attached to a system of conditions and an index `j`: the coordinate `j` with a bounded
correction. -/
private theorem exists_map (e : Datum) (h : ∃ g, Sat c e g) (j : Omega2) :
    ∃ (m : carrier c → Plane) (n : ℕ), Continuous m ∧ 0 < n ∧
      (∀ x, dist (m x) (x.val j) < (n : ℝ) / 20) ∧
      ∀ q ∈ e, ∀ t ∈ Metric.closedBall (centre q.2.1) (rad q.2.1),
        m (point c q.1 t) ∈ Metric.ball (centre q.2.2) (rad q.2.2) := by
  obtain ⟨g, hg, ⟨b, hb⟩, hs⟩ := h
  have hr : ∃ r : ℝ, 0 ≤ r ∧ ∀ q ∈ e, ∀ t ∈ Metric.closedBall (centre q.2.1) (rad q.2.1),
      ‖coord c q.1 j t‖ ≤ r := by
    have h1 (q : Omega2 × Idx × Idx) : ∃ r : ℝ,
        ∀ t ∈ Metric.closedBall (centre q.2.1) (rad q.2.1), ‖coord c q.1 j t‖ ≤ r := by
      obtain ⟨r, hr⟩ := (isCompact_closedBall (centre q.2.1)
        (rad q.2.1)).exists_bound_of_continuousOn (coord_continuous c q.1 j).continuousOn
      exact ⟨r, hr⟩
    choose r hr using h1
    obtain ⟨R, hR⟩ := (e.finite_toSet.image r).bddAbove
    exact ⟨max 0 R, le_max_left _ _, fun q hq t ht ↦ (hr q t ht).trans
      ((hR (mem_image_of_mem r hq)).trans (le_max_right _ _))⟩
  obtain ⟨r, hr0, hr⟩ := hr
  obtain ⟨n, hn⟩ := exists_nat_gt (20 * (max 0 b + r))
  have hn0 : (0 : ℝ) < n := lt_of_le_of_lt (by positivity) hn
  have hcont : Continuous fun x : carrier c ↦ x.val j :=
    (continuous_apply j).comp continuous_subtypeVal
  refine ⟨fun x ↦ x.val j + (g x - clamp r (x.val j)), n,
    hcont.add (hg.sub ((continuous_clamp r).comp hcont)), Nat.cast_pos.mp hn0, fun x ↦ ?_,
    fun q hq t ht ↦ ?_⟩
  · rw [dist_eq_norm, add_sub_cancel_left]
    have h1 := norm_sub_le (g x) (clamp r (x.val j))
    have h2 := norm_clamp hr0 (x.val j)
    have h3 := (hb x).trans (le_max_right 0 b)
    linarith
  · have h1 : clamp r ((point c q.1 t).val j) = (point c q.1 t).val j := clamp_eq (hr q hq t ht)
    simp only [h1, add_sub_cancel]
    exact hs q hq t ht

private theorem exists_index : ∃ J : Datum → Omega2, Function.Injective J := by
  have hinf : ℵ₀ ≤ #Omega2 := by
    rw [mk_omega2]
    exact (aleph0_le_aleph 1).trans (Order.le_succ _)
  have : Infinite Omega2 := infinite_iff.mpr hinf
  have h : #Datum ≤ #Omega2 := by
    rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id]
    exact mul_le_of_le hinf le_rfl (mk_le_aleph0.trans hinf)
  obtain ⟨J⟩ := (le_def _ _).mp h
  exact ⟨J, J.injective⟩

/-- A pair of functions as a map to the plane. -/
private def pair (p : CpSpace (carrier c) × CpSpace (carrier c)) (x : carrier c) : Plane :=
  (p.1.val x, p.2.val x)

private theorem continuous_pair (x : carrier c) : Continuous fun p ↦ pair c p x :=
  (((continuous_apply x).comp continuous_subtypeVal).comp continuous_fst).prodMk
    (((continuous_apply x).comp continuous_subtypeVal).comp continuous_snd)

private def unpair (m : carrier c → Plane) (h : Continuous m) :
    CpSpace (carrier c) × CpSpace (carrier c) :=
  (⟨fun x ↦ (m x).1, continuous_fst.comp h⟩, ⟨fun x ↦ (m x).2, continuous_snd.comp h⟩)

private theorem exists_tests {U : Set (CpSpace (carrier c) × CpSpace (carrier c))} (hU : IsOpen U)
    {p : CpSpace (carrier c) × CpSpace (carrier c)} (hp : p ∈ U) :
    ∃ (S : Finset (carrier c)) (O : carrier c → Set Plane), (∀ x, IsOpen (O x) ∧ pair c p x ∈ O x) ∧
      ∀ q, (∀ x ∈ S, pair c q x ∈ O x) → q ∈ U := by
  classical
  obtain ⟨U1, U2, h1, h2, hp1, hp2, hs⟩ := isOpen_prod_iff.mp hU p.1 p.2 hp
  obtain ⟨V1, hV1, rfl⟩ := isOpen_induced_iff.mp h1
  obtain ⟨V2, hV2, rfl⟩ := isOpen_induced_iff.mp h2
  obtain ⟨S1, u1, hu1, hs1⟩ := isOpen_pi_iff.mp hV1 _ hp1
  obtain ⟨S2, u2, hu2, hs2⟩ := isOpen_pi_iff.mp hV2 _ hp2
  let w1 : carrier c → Set ℝ := fun x ↦ if x ∈ S1 then u1 x else univ
  let w2 : carrier c → Set ℝ := fun x ↦ if x ∈ S2 then u2 x else univ
  have hw1 (x) : IsOpen (w1 x) ∧ p.1.val x ∈ w1 x := by
    by_cases h : x ∈ S1
    · simpa only [w1, h, ite_true] using hu1 x h
    · simp [w1, h]
  have hw2 (x) : IsOpen (w2 x) ∧ p.2.val x ∈ w2 x := by
    by_cases h : x ∈ S2
    · simpa only [w2, h, ite_true] using hu2 x h
    · simp [w2, h]
  refine ⟨S1 ∪ S2, fun x ↦ w1 x ×ˢ w2 x, fun x ↦ ⟨(hw1 x).1.prod (hw2 x).1, (hw1 x).2, (hw2 x).2⟩,
    fun q hq ↦ hs ⟨hs1 fun x hx ↦ ?_, hs2 fun x hx ↦ ?_⟩⟩
  · have : q.1.val x ∈ w1 x := (hq x (Finset.mem_union_left _ hx)).1
    simpa only [w1, Finset.mem_coe.mp hx, ite_true] using this
  · have : q.2.val x ∈ w2 x := (hq x (Finset.mem_union_right _ hx)).2
    simpa only [w2, Finset.mem_coe.mp hx, ite_true] using this

private theorem square_dSeparable :
    QagtPartQ2.IsDSeparable (CpSpace (carrier c) × CpSpace (carrier c)) := by
  classical
  obtain ⟨J, hJ⟩ := exists_index
  choose m n hm hn hd hs using fun e : {e : Datum // ∃ g, Sat c e g} ↦
    exists_map c e.val e.property (J e.val)
  let D : ℕ → Set (CpSpace (carrier c) × CpSpace (carrier c)) := fun k ↦
    (fun e ↦ unpair c (m e) (hm e)) '' {e | n e = k}
  refine ⟨D, fun k ↦ isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, ?_⟩
  · rintro _ ⟨e, he, rfl⟩
    have he : n e = k := he
    have hk : (0 : ℝ) < k := by rw [← he]; exact_mod_cast hn e
    refine ⟨{p | ∀ i, dist (pair c p (point c (J e.val) ((k : ℝ) • vertex i)))
      ((k : ℝ) • vertex i) < (k : ℝ) / 20}, ?_,
        eq_singleton_iff_unique_mem.mpr ⟨⟨fun i ↦ ?_, e, he, rfl⟩, ?_⟩⟩
    · simp only [ofPred_forall]
      exact isOpen_iInter_of_finite fun i ↦
        isOpen_lt ((continuous_pair c _).dist continuous_const) continuous_const
    · have h1 := hd e (point c (J e.val) ((k : ℝ) • vertex i))
      have h2 : (point c (J e.val) ((k : ℝ) • vertex i)).val (J e.val) = (k : ℝ) • vertex i := by
        change coord c _ _ _ = _
        rw [coord_self, id]
      rw [h2, he] at h1
      exact h1
    · rintro _ ⟨hmem, e', he', rfl⟩
      have he' : n e' = k := he'
      by_cases hee : J e.val = J e'.val
      · have : e' = e := Subtype.ext (hJ hee.symm)
        rw [this]
      · refine (not_onLine_scaled (coord_onLine c hee) hk fun i ↦ ?_).elim
        have h1 := hd e' (point c (J e.val) ((k : ℝ) • vertex i))
        have h2 : dist (m e' (point c (J e.val) ((k : ℝ) • vertex i))) ((k : ℝ) • vertex i) <
          (k : ℝ) / 20 := hmem i
        rw [he'] at h1
        have h3 := dist_triangle_left (coord c (J e.val) (J e'.val) ((k : ℝ) • vertex i))
          ((k : ℝ) • vertex i) (m e' (point c (J e.val) ((k : ℝ) • vertex i)))
        have h4 : dist (m e' (point c (J e.val) ((k : ℝ) • vertex i)))
          (coord c (J e.val) (J e'.val) ((k : ℝ) • vertex i)) < (k : ℝ) / 20 := h1
        linarith
  · rw [dense_iff_inter_open]
    rintro U hU ⟨p, hp⟩
    obtain ⟨S, O, hO, hSU⟩ := exists_tests c hU hp
    have hG : Continuous (pair c p) := p.1.property.prodMk p.2.property
    choose i t hit using point_exists c
    choose b hb1 hb2 using fun x ↦ exists_idx (hO x).1 (hO x).2
    choose a ha1 ha2 using fun x ↦ exists_idx ((Metric.isOpen_ball (x := centre (b x))
      (ε := rad (b x))).preimage (hG.comp (point_continuous c (i x))))
      (show t x ∈ _ by
        rw [mem_preimage, Function.comp_apply, hit]
        exact hb1 x)
    let e : Datum := S.image fun x ↦ (i x, a x, b x)
    obtain ⟨R, hR⟩ := (S.finite_toSet.image fun x ↦ ‖centre (b x)‖ + rad (b x)).bddAbove
    have hsat : ∃ g, Sat c e g := by
      refine ⟨clamp (max 0 R) ∘ pair c p, (continuous_clamp _).comp hG,
        ⟨max 0 R, fun x ↦ norm_clamp (le_max_left _ _) _⟩, fun q hq s hs ↦ ?_⟩
      obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hq
      have h1 := ha2 x hs
      simp only [mem_preimage, Function.comp_apply] at h1 ⊢
      rw [clamp_eq]
      · exact h1
      · have h2 := norm_le_norm_add_norm_sub' (pair c p (point c (i x) s)) (centre (b x))
        rw [← dist_eq_norm] at h2
        have h3 := Metric.mem_ball.mp h1
        have h4 : ‖centre (b x)‖ + rad (b x) ≤ R := hR (mem_image_of_mem _ hx)
        exact le_trans (by linarith) (le_max_right 0 R)
    refine ⟨unpair c (m ⟨e, hsat⟩) (hm _), hSU _ fun x hx ↦ ?_,
      mem_iUnion.mpr ⟨n ⟨e, hsat⟩, ⟨e, hsat⟩, rfl, rfl⟩⟩
    have h1 := hs ⟨e, hsat⟩ (i x, a x, b x) (Finset.mem_image_of_mem _ hx) (t x)
      (Metric.ball_subset_closedBall (ha1 x))
    rw [hit] at h1
    exact hb2 x (Metric.ball_subset_closedBall h1)

end Square

/-! ### The function space itself -/

/-- A bump function around `k`. -/
private noncomputable def bump (k : Fin 3) (s : ℝ) : ℝ := max 0 (min 1 (3 / 2 - 2 * |s - k|))

private theorem continuous_bump (k : Fin 3) : Continuous (bump k) := by
  unfold bump
  fun_prop

private theorem bump_self {k : Fin 3} {s : ℝ} (h : |s - k| < 1 / 4) : bump k s = 1 := by
  rw [bump, min_eq_left (by linarith), max_eq_right zero_le_one]

private theorem bump_other {k l : Fin 3} {s : ℝ} (h : |s - k| < 1 / 4) (hl : l ≠ k) :
    bump l s = 0 := by
  have h1 : (1 : ℝ) ≤ |(l : ℝ) - k| := by
    fin_cases l <;> fin_cases k <;> simp_all <;> norm_num [abs_of_neg, abs_of_pos]
  have h2 : |(l : ℝ) - k| ≤ |s - k| + |s - l| := by
    have := abs_sub_le (l : ℝ) s k
    rw [abs_sub_comm (l : ℝ) s] at this
    linarith
  rw [bump, max_eq_left]
  exact (min_le_right _ _).trans (by linarith)

section Single

variable {c : Omega2 → Omega2 → ℕ}

private theorem continuous_eval (x : carrier c) :
    Continuous fun g : CpSpace (carrier c) ↦ g.val x :=
  (continuous_apply x).comp continuous_subtypeVal

private theorem not_dSeparable (hs : topSpread (CpSpace (carrier c)) ≤ ℵ₁) :
    ¬ QagtPartQ2.IsDSeparable (CpSpace (carrier c)) := by
  classical
  rintro ⟨D, hD, hd⟩
  have hcard : #(⋃ n, D n) ≤ ℵ₁ := by
    refine (mk_iUnion_le _).trans (mul_le_of_le (aleph0_le_aleph 1) ?_ ?_)
    · rw [mk_nat]
      exact aleph0_le_aleph 1
    · exact ciSup_le' fun n ↦ (le_spread _ (hD n)).trans hs
  have hc (i : Omega2) (k : Fin 3) (f : CpSpace (carrier c)) : IsOpen
      {g : CpSpace (carrier c) | |g.val (point c i (vertex k)) - k| < 1 / 4} :=
    isOpen_lt ((continuous_eval _).sub continuous_const).abs continuous_const
  have hex (i : Omega2) : ∃ h : (⋃ n, D n : Set (CpSpace (carrier c))),
      ∀ k : Fin 3, |h.val.val (point c i (vertex k)) - k| < 1 / 4 := by
    let f : CpSpace (carrier c) := ⟨fun x ↦ (x.val i).1 + 2 * (x.val i).2, by
      have : Continuous fun x : carrier c ↦ x.val i :=
        (continuous_apply i).comp continuous_subtypeVal
      exact (continuous_fst.comp this).add (continuous_const.mul (continuous_snd.comp this))⟩
    have ho : IsOpen (⋂ k : Fin 3,
        {g : CpSpace (carrier c) | |g.val (point c i (vertex k)) - k| < 1 / 4}) :=
      isOpen_iInter_of_finite fun k ↦ hc i k f
    obtain ⟨h, h1, h2⟩ := hd.inter_open_nonempty _ ho ⟨f, mem_iInter.mpr fun k ↦ by
      change |(coord c i i (vertex k)).1 + 2 * (coord c i i (vertex k)).2 - k| < 1 / 4
      rw [coord_self]
      fin_cases k <;> simp [vertex]⟩
    exact ⟨⟨h, h2⟩, fun k ↦ mem_iInter.mp h1 k⟩
  choose h hh using hex
  obtain ⟨g, hg⟩ : ∃ g, ℵ₁ < #(h ⁻¹' {g}) := by
    by_contra! hn
    have h1 : (univ : Set Omega2) = ⋃ g, h ⁻¹' {g} := by
      exact (eq_univ_of_forall fun i ↦ mem_iUnion.mpr ⟨h i, rfl⟩).symm
    have h2 : #Omega2 ≤ ℵ₁ := by
      rw [← mk_univ, h1]
      exact (mk_iUnion_le _).trans (mul_le_of_le (aleph0_le_aleph 1) hcard (ciSup_le' hn))
    rw [mk_omega2] at h2
    exact absurd h2 (not_le.mpr (Order.lt_succ _))
  let f (j : Omega2) : CpSpace (carrier c) :=
    ⟨fun x ↦ ∑ k : Fin 3, bump k (g.val.val x) * dist (x.val j) (vertex k),
      continuous_finsetSum _ fun k _ ↦ ((continuous_bump k).comp g.val.property).mul
        (((continuous_apply j).comp continuous_subtypeVal).dist continuous_const)⟩
  have hf (i j : Omega2) (hi : h i = g) (k : Fin 3) :
      (f j).val (point c i (vertex k)) = dist (coord c i j (vertex k)) (vertex k) := by
    have h1 := hh i k
    rw [hi] at h1
    change ∑ l : Fin 3, bump l (g.val.val (point c i (vertex k))) *
      dist (coord c i j (vertex k)) (vertex l) = _
    rw [Finset.sum_eq_single k (fun l _ hl ↦ by rw [bump_other h1 hl, zero_mul])
      (fun h ↦ (h (Finset.mem_univ k)).elim), bump_self h1, one_mul]
  let O (i : Omega2) : Set (CpSpace (carrier c)) :=
    {u | ∀ k : Fin 3, u.val (point c i (vertex k)) < 1 / 10}
  have hO (i : Omega2) : IsOpen (O i) := by
    simp only [O, ofPred_forall]
    exact isOpen_iInter_of_finite fun k ↦
      isOpen_lt (continuous_eval _) continuous_const
  have hself (i : Omega2) (hi : h i = g) : f i ∈ O i := fun k ↦ by
    rw [hf i i hi, coord_self, id, dist_self]
    norm_num
  have hother (i j : Omega2) (hi : h i = g) (hm : f j ∈ O i) : i = j := by
    by_contra hij
    exact not_onLine (coord_onLine c hij) fun k ↦ by rw [← hf i j hi k]; exact hm k
  have hinj : InjOn f (h ⁻¹' {g}) := fun i hi j hj he ↦ hother i j hi (he ▸ hself i hi)
  have hdis : IsDiscrete (f '' (h ⁻¹' {g})) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨i, hi, rfl⟩
    refine ⟨O i, hO i, eq_singleton_iff_unique_mem.mpr ⟨⟨hself i hi, i, hi, rfl⟩, ?_⟩⟩
    rintro _ ⟨hm, j, hj, rfl⟩
    rw [hother i j hi hm]
  have h1 := (le_spread _ hdis).trans hs
  rw [mk_image_eq_of_injOn _ _ hinj] at h1
  exact absurd h1 (not_le.mpr hg)

end Single

/-- TBE-OP-2291: the square of a function space can be `d`-separable when the function space is
not. -/
public theorem op2291 : ¬ QagtPartQ2.TkachukCpSquareDSeparableImpliesCpDSeparable := by
  intro h
  obtain ⟨c, hc⟩ := exists_matrixColor
  exact not_dSeparable (spread_le_hL.trans (hL_le_of_hit (hit_of_matrix hc)))
    (h (carrier c) inferInstance (square_dSeparable c))

end TopologyByExample.OpenProblems.Resolved.PlaneSquare
