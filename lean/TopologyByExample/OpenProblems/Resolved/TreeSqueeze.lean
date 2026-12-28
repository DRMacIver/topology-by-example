/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactOpenQuestions
import Mathlib.Tactic
import TopologyByExample.Spaces.SparseTwin013
import TopologyByExample.OpenProblems.Resolved.Butterfly

/-!
# The homeomorphism group of the complete rationally branching tree

Inversion of homeomorphisms of the complete `ℚ`-branching metric tree is not continuous in the
compact-open topology.

Let `p` be the middle of the root edge, and let `c m` be the child edge with number `m` at `p`. A
piecewise linear map of the unit interval which preserves the rational numbers gives a homeomorphism
of the tree: it acts on the edge `c m` and carries along the branches which are attached to this
edge, and it fixes all points outside the branch which starts with `c m`. We take maps which do not
increase the distance to `p` along the edge and which move the middle of `c m` to a point near `p`.

A compact set meets the branches at `p` in sets which shrink to `p`, except for finitely many of the
branches. So these homeomorphisms converge to the identity. But the inverse homeomorphisms move a
sequence with limit `p` to the middles of the edges `c m`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.TreeSqueeze

open TopologyByExample.OpenProblems.Solutions.BranchingTree

/-- The rational numbers between `0` and `1`. -/
abbrev Pos : Type := {r : ℚ // 0 < r ∧ r < 1}

/-- A map of the unit interval which preserves the rational numbers. -/
structure Move where
  /-- The map of the real line. -/
  f : ℝ → ℝ
  /-- The map of the rational positions. -/
  g : Pos → Pos
  /-- A Lipschitz constant. -/
  L : NNReal
  /-- The two maps agree. -/
  eq : ∀ q : Pos, f (q.val : ℝ) = ((g q).val : ℝ)
  /-- The map is Lipschitz. -/
  lip : LipschitzWith L f
  /-- The map fixes zero. -/
  zero : f 0 = 0
  /-- The map preserves the unit interval. -/
  maps : ∀ t ∈ Icc (0 : ℝ) 1, f t ∈ Icc (0 : ℝ) 1

/-- The child edge with a given number at the middle of the root edge. -/
def child (m : ℕ) : Word := [(⟨1 / 2, by norm_num⟩, m)]

variable (m : ℕ)

/-- Replace the position of a branch on the child edge. -/
def twist (g : Pos → Pos) : Word → Word
  | [] => []
  | k :: w => (if w = child m then (g k.1, k.2) else k) :: twist g w

variable {m}

theorem twist_length (g : Pos → Pos) (w : Word) : (twist m g w).length = w.length := by
  induction w with
  | nil => rfl
  | cons k w ih => simp only [twist, List.length_cons, ih]

theorem scale_twist (g : Pos → Pos) (w : Word) : scale (twist m g w) = scale w := by
  simp only [scale, twist_length]

theorem twist_eq_child (g : Pos → Pos) {w : Word} : twist m g w = child m ↔ w = child m := by
  rcases w with _ | ⟨k, w⟩
  · simp [twist, child]
  · rcases w with _ | ⟨l, w⟩
    · have h : ([] : Word) ≠ child m := by simp [child]
      rw [twist, ite_eq_right h]
      rfl
    · simp [twist, child]

theorem twist_twist {g g' : Pos → Pos} (h : ∀ q, g' (g q) = q) (w : Word) :
    twist m g' (twist m g w) = w := by
  induction w with
  | nil => rfl
  | cons k w ih =>
    rw [twist, twist, ih]
    congr 1
    by_cases hw : w = child m
    · rw [ite_eq_left ((twist_eq_child g).mpr hw), ite_eq_left hw, h]
    · rw [ite_eq_right fun h ↦ hw ((twist_eq_child g).mp h), ite_eq_right hw]

/-- The induced map of the ambient space, before a proof of boundedness. -/
def pre (u v : Move) (x : E) (j : Word) : ℝ :=
  if j = child m then scale j * u.f (x j / scale j) else x (twist m v.g j)

variable (m) in
theorem pre_sub_le (u v : Move) (x y : E) (j : Word) :
    ‖pre (m := m) u v x j - pre (m := m) u v y j‖ ≤ max u.L 1 * ‖x - y‖ := by
  have h1 (i : Word) : ‖x i - y i‖ ≤ ‖x - y‖ :=
    lp.norm_apply_le_norm ENNReal.top_ne_zero (x - y) i
  have h0 := norm_nonneg (x - y)
  unfold pre
  split_ifs with hj
  · have hs := scale_pos j
    have h2 := u.lip.dist_le_mul (x j / scale j) (y j / scale j)
    rw [Real.dist_eq, Real.dist_eq, ← sub_div, abs_div, abs_of_pos hs] at h2
    rw [← mul_sub, norm_mul, Real.norm_of_nonneg hs.le]
    calc scale j * ‖u.f (x j / scale j) - u.f (y j / scale j)‖
        ≤ scale j * (u.L * (|x j - y j| / scale j)) := mul_le_mul_of_nonneg_left h2 hs.le
      _ = u.L * |x j - y j| := by field_simp
      _ ≤ u.L * ‖x - y‖ := mul_le_mul_of_nonneg_left (h1 j) u.L.coe_nonneg
      _ ≤ _ := mul_le_mul_of_nonneg_right (le_max_left _ _) h0
  · exact (h1 _).trans (le_mul_of_one_le_left h0 (le_max_right _ _))

theorem pre_zero (u v : Move) (j : Word) : pre (m := m) u v 0 j = 0 := by
  unfold pre
  split_ifs
  · change scale j * u.f (0 / scale j) = 0
    rw [zero_div, u.zero, mul_zero]
  · rfl

variable (m) in
/-- The induced map of the ambient space. -/
def act (u v : Move) (x : E) : E :=
  ⟨pre (m := m) u v x, memℓp_infty_iff.mpr ⟨max u.L 1 * ‖x‖, by
    rintro _ ⟨j, rfl⟩
    have h := pre_sub_le m u v x 0 j
    rwa [pre_zero, sub_zero, sub_zero] at h⟩⟩

theorem act_child (u v : Move) (x : E) :
    act m u v x (child m) = scale (child m) * u.f (x (child m) / scale (child m)) :=
  ite_eq_left rfl

theorem act_other (u v : Move) (x : E) {j : Word} (hj : j ≠ child m) :
    act m u v x j = x (twist m v.g j) := ite_eq_right hj

theorem continuous_act (u v : Move) : Continuous (act m u v) := by
  suffices LipschitzWith (max u.L 1) (act m u v) from this.continuous
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  rw [dist_eq_norm, dist_eq_norm]
  exact lp.norm_le_of_forall_le (by positivity) fun j ↦ pre_sub_le m u v x y j

theorem axis_twist {u v : Move} (h : ∀ q, u.g (v.g q) = q) (h' : ∀ q, v.g (u.g q) = q)
    (w j : Word) (s : ℝ) : axis w s (twist m v.g j) = axis (twist m u.g w) s j := by
  by_cases he : j = twist m u.g w
  · rw [he, twist_twist h', axis_self, axis_self]
  · have hj : twist m v.g j ≠ w := by
      rintro rfl
      exact he (twist_twist h j).symm
    rw [axis_other w s hj, axis_other _ _ he]

/-- The images of the edges. -/
theorem act_edge_aux {u v : Move} (h : ∀ q, u.g (v.g q) = q) (h' : ∀ q, v.g (u.g q) = q)
    (w : Word) (hw : act m u v (base w) = base (twist m u.g w)) (t : ℝ) :
    act m u v (edge w t) = if w = child m then edge w (u.f t) else edge (twist m u.g w) t := by
  refine lp.ext (funext fun j ↦ ?_)
  have hb := congrArg (fun x : E ↦ x j) hw
  have hs := (scale_pos (child m)).ne'
  split_ifs with hwc
  · subst hwc
    rw [(twist_eq_child u.g).mpr rfl] at hb
    by_cases hj : j = child m
    · rw [hj, act_child, edge_self, edge_self, mul_div_cancel_left₀ _ hs]
    · rw [act_other _ _ _ hj, edge_other _ _ fun h ↦ hj ((twist_eq_child v.g).mp h),
        edge_other _ _ hj, ← hb]
      exact (act_other _ _ _ hj).symm
  · by_cases hj : j = child m
    · subst hj
      rw [act_child, edge_other _ _ (Ne.symm hwc),
        edge_other _ _ fun h ↦ hwc ((twist_eq_child u.g).mp h.symm), ← hb]
      exact (act_child _ _ _).symm
    · rw [act_other _ _ _ hj]
      change base w (twist m v.g j) + axis w (scale w * t) (twist m v.g j) =
        base (twist m u.g w) j + axis (twist m u.g w) (scale (twist m u.g w) * t) j
      rw [axis_twist h h', scale_twist, ← hb]
      congr 1
      exact (act_other _ _ _ hj).symm

theorem act_base {u v : Move} (h : ∀ q, u.g (v.g q) = q) (h' : ∀ q, v.g (u.g q) = q)
    (w : Word) : act m u v (base w) = base (twist m u.g w) := by
  induction w with
  | nil => exact lp.ext (funext fun j ↦ pre_zero u v j)
  | cons k w ih =>
    rw [base_cons, act_edge_aux h h' w ih, twist, base_cons]
    split_ifs with hw
    · rw [(twist_eq_child u.g).mpr hw, hw]
      congr 1
      exact u.eq k.1
    · rfl

theorem act_edge {u v : Move} (h : ∀ q, u.g (v.g q) = q) (h' : ∀ q, v.g (u.g q) = q)
    (w : Word) (t : ℝ) :
    act m u v (edge w t) = if w = child m then edge w (u.f t) else edge (twist m u.g w) t :=
  act_edge_aux h h' w (act_base h h' w) t

theorem mapsTo_act {u v : Move} (h : ∀ q, u.g (v.g q) = q) (h' : ∀ q, v.g (u.g q) = q) :
    MapsTo (act m u v) (closure skeleton) (closure skeleton) := by
  refine MapsTo.closure ?_ (continuous_act u v)
  intro x hx
  obtain ⟨w, t, rfl⟩ := mem_iUnion.mp hx
  change act m u v (edge w t) ∈ skeleton
  rw [act_edge h h']
  split_ifs
  · exact mem_iUnion.mpr ⟨w, ⟨u.f t, u.maps t t.property⟩, rfl⟩
  · exact mem_iUnion.mpr ⟨twist m u.g w, t, rfl⟩

theorem act_act {u v : Move} (h' : ∀ q, v.g (u.g q) = q)
    (hf : ∀ t, v.f (u.f t) = t) (x : E) : act m v u (act m u v x) = x := by
  refine lp.ext (funext fun j ↦ ?_)
  have hs := (scale_pos (child m)).ne'
  by_cases hj : j = child m
  · rw [hj, act_child, act_child, mul_div_cancel_left₀ _ hs, hf, mul_div_cancel₀ _ hs]
  · rw [act_other _ _ _ hj, act_other _ _ _ fun h ↦ hj ((twist_eq_child u.g).mp h),
      twist_twist h']

variable (m) in
/-- The homeomorphism of the tree. -/
def homeo (u v : Move) (h : ∀ q, u.g (v.g q) = q) (h' : ∀ q, v.g (u.g q) = q)
    (hf : ∀ t, v.f (u.f t) = t) (hf' : ∀ t, u.f (v.f t) = t) : Space ≃ₜ Space where
  toFun x := ⟨act m u v x.val, mapsTo_act h h' x.property⟩
  invFun x := ⟨act m v u x.val, mapsTo_act h' h x.property⟩
  left_inv x := Subtype.ext (act_act h' hf x.val)
  right_inv x := Subtype.ext (act_act h hf' x.val)
  continuous_toFun := ((continuous_act u v).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := ((continuous_act v u).comp continuous_subtypeVal).subtype_mk _

/-! ### Points outside and inside a branch -/

/-- Only coordinates in the branch change, and they are zero if the coordinate of the child edge
is. -/
theorem coord_child_ne {x : Space} {g : Pos → Pos} {j : Word} (hj : twist m g j ≠ j)
    (hx : x.val j ≠ 0) : x.val (child m) ≠ 0 := by
  induction j with
  | nil => exact absurd rfl hj
  | cons k w ih =>
    have h1 : x.val w ≠ 0 := by
      rw [parent_eq x hx]
      exact (mul_pos (scale_pos w) (attach_pos k)).ne'
    by_cases hw : w = child m
    · exact hw ▸ h1
    · refine ih (fun h ↦ hj ?_) h1
      rw [twist, ite_eq_right hw, h]

/-- The distance to the image is bounded by the coordinates in the branch. -/
theorem dist_act_le {u v : Move} (h : ∀ q, u.g (v.g q) = q) (hle : ∀ t ∈ Icc (0 : ℝ) 1, u.f t ≤ t)
    (x : Space) {ε : ℝ} (hε : 0 ≤ ε) (hx0 : x.val (child m) ≤ ε)
    (hx : ∀ g : Pos → Pos, ∀ j, twist m g j ≠ j → x.val j ≤ ε) :
    dist (act m u v x.val) x.val ≤ ε := by
  rw [dist_eq_norm]
  refine lp.norm_le_of_forall_le hε fun j ↦ ?_
  change ‖act m u v x.val j - x.val j‖ ≤ ε
  have hb := bounds x j
  by_cases hj : j = child m
  · subst hj
    have hs := scale_pos (child m)
    have ht : x.val (child m) / scale (child m) ∈ Icc (0 : ℝ) 1 :=
      ⟨div_nonneg hb.1 hs.le, (div_le_one hs).mpr hb.2⟩
    have h1 := mul_le_mul_of_nonneg_left (hle _ ht) hs.le
    have h2 := mul_nonneg hs.le (u.maps _ ht).1
    rw [mul_div_cancel₀ _ hs.ne'] at h1
    rw [act_child, Real.norm_eq_abs, abs_le]
    constructor <;> linarith
  · rw [act_other _ _ _ hj]
    by_cases h1 : twist m v.g j = j
    · rw [h1, sub_self, norm_zero]
      exact hε
    · have h2 : twist m u.g (twist m v.g j) ≠ twist m v.g j := by
        rw [twist_twist h]
        exact Ne.symm h1
      have h3 := hx _ _ h1
      have h4 := hx _ _ h2
      have h5 := bounds x (twist m v.g j)
      rw [Real.norm_eq_abs, abs_le]
      constructor <;> linarith [hb.1, h5.1]

/-- A point outside the branch is fixed. -/
theorem act_eq_self {u v : Move} (h : ∀ q, u.g (v.g q) = q)
    (hle : ∀ t ∈ Icc (0 : ℝ) 1, u.f t ≤ t) {x : Space} (hx : x.val (child m) = 0) :
    act m u v x.val = x.val := by
  have h1 := dist_act_le h hle x le_rfl hx.le fun g j hj ↦ by
    by_contra h2
    exact coord_child_ne hj (fun h ↦ h2 h.le) hx
  exact dist_le_zero.mp h1

/-- Different children of the middle point are not used at the same time. -/
theorem child_unique {x : Space} {n : ℕ} (hx : x.val (child n) ≠ 0) (hmn : m ≠ n) :
    x.val (child m) = 0 := by
  have h1 : child m ≠ child n := by simp [child, hmn]
  rw [low_match x hx (j := child m) le_rfl]
  exact edge_coord_zero _ le_rfl h1

/-- A sequence of homeomorphisms, one for each branch, converges to the identity if they do not
increase the distance along the child edges. -/
theorem eventually_mapsTo_branch (u v : ℕ → Move) (h : ∀ m q, (u m).g ((v m).g q) = q)
    (h' : ∀ m q, (v m).g ((u m).g q) = q) (hf : ∀ m t, (v m).f ((u m).f t) = t)
    (hf' : ∀ m t, (u m).f ((v m).f t) = t) (hle : ∀ m, ∀ t ∈ Icc (0 : ℝ) 1, (u m).f t ≤ t)
    {K W : Set Space} (hK : IsCompact K) (hW : IsOpen W) (hKW : K ⊆ W) :
    ∀ᶠ m in atTop, MapsTo (homeo m (u m) (v m) (h m) (h' m) (hf m) (hf' m)) K W := by
  have hself (m : ℕ) (x : Space) (hx : x.val (child m) = 0) :
      homeo m (u m) (v m) (h m) (h' m) (hf m) (hf' m) x = x :=
    Subtype.ext (act_eq_self (h m) (hle m) hx)
  refine hK.induction_on (p := fun S ↦ ∀ᶠ m in atTop,
    MapsTo (homeo m (u m) (v m) (h m) (h' m) (hf m) (hf' m)) S W)
    (Eventually.of_forall fun m ↦ mapsTo_empty _ _)
    (fun S T hST hT ↦ hT.mono fun m hm ↦ hm.mono_left hST)
    (fun S T hS hT ↦ (hS.and hT).mono fun m hm ↦ hm.1.union hm.2) fun y hy ↦ ?_
  by_cases hyc : ∃ n, y.val (child n) ≠ 0
  · obtain ⟨n, hn⟩ := hyc
    have ho : IsOpen {x : Space | x.val (child n) ≠ 0} :=
      isOpen_ne_fun ((coordinate_continuous _).comp continuous_subtypeVal) continuous_const
    refine ⟨_, mem_nhdsWithin_of_mem_nhds
      (inter_mem (ho.mem_nhds hn) (hW.mem_nhds (hKW hy))), ?_⟩
    filter_upwards [eventually_gt_atTop n] with m hm x hx
    rw [hself m x (child_unique hx.1 hm.ne')]
    exact hx.2
  · push Not at hyc
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW y (hKW hy)
    refine ⟨_, mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds y (half_pos hε)),
      Eventually.of_forall fun m x hx ↦ hball ?_⟩
    have hco (j : Word) (hj : y.val j = 0) : x.val j ≤ ε / 2 := by
      have h1 : ‖x.val j - y.val j‖ ≤ ‖x.val - y.val‖ :=
        lp.norm_apply_le_norm ENNReal.top_ne_zero (x.val - y.val) j
      rw [hj, sub_zero, ← dist_eq_norm] at h1
      exact (le_abs_self _).trans (h1.trans (le_of_lt hx))
    have h1 : dist (homeo m (u m) (v m) (h m) (h' m) (hf m) (hf' m) x) x ≤ ε / 2 :=
      dist_act_le (h m) (hle m) x (half_pos hε).le (hco _ (hyc m)) fun g j hj ↦
        hco j (by
          by_contra h2
          exact coord_child_ne hj h2 (hyc m))
    have h2 : dist x y < ε / 2 := hx
    rw [Metric.mem_ball]
    linarith [dist_triangle (homeo m (u m) (v m) (h m) (h' m) (hf m) (hf' m) x) x y]

/-! ### The piecewise linear maps -/

/-- The map with the slopes `2 a` and `2 (1 - a)` which meet at the middle of the interval. -/
def up {F : Type*} [Field F] [LinearOrder F] (a t : F) : F :=
  max (2 * a * t) (2 * (1 - a) * t + (1 - 2 * (1 - a)))

/-- The inverse map. -/
def down {F : Type*} [Field F] [LinearOrder F] (a t : F) : F :=
  min ((2 * a)⁻¹ * t) ((2 * (1 - a))⁻¹ * t + (1 - (2 * (1 - a))⁻¹))

section Linear

variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F] {a : F}

theorem down_up (ha : 0 < a) (ha1 : a < 1) (t : F) : down a (up a t) = t := by
  have h1 : 0 < 2 * a := by linarith
  have h2 : 0 < 2 * (1 - a) := by linarith
  have h3 : (2 * a)⁻¹ * (2 * a * t) = t := inv_mul_cancel_left₀ h1.ne' t
  have h4 : (2 * (1 - a))⁻¹ * (2 * (1 - a) * t + (1 - 2 * (1 - a))) + (1 - (2 * (1 - a))⁻¹) =
      t := by
    field_simp
    ring
  have h5 : 0 ≤ (2 * a)⁻¹ := (inv_pos.mpr h1).le
  have h6 : 0 ≤ (2 * (1 - a))⁻¹ := (inv_pos.mpr h2).le
  unfold up down
  rcases le_total (2 * a * t) (2 * (1 - a) * t + (1 - 2 * (1 - a))) with h | h
  · rw [max_eq_right h, h4, min_eq_right]
    exact h3.symm.le.trans (mul_le_mul_of_nonneg_left h h5)
  · rw [max_eq_left h, h3, min_eq_left]
    exact h4.symm.le.trans (by linarith [mul_le_mul_of_nonneg_left h h6])

theorem up_down (ha : 0 < a) (ha1 : a < 1) (t : F) : up a (down a t) = t := by
  have h1 : 0 < 2 * a := by linarith
  have h2 : 0 < 2 * (1 - a) := by linarith
  have h3 : 2 * a * ((2 * a)⁻¹ * t) = t := mul_inv_cancel_left₀ h1.ne' t
  have h4 : 2 * (1 - a) * ((2 * (1 - a))⁻¹ * t + (1 - (2 * (1 - a))⁻¹)) + (1 - 2 * (1 - a)) =
      t := by
    field_simp
    ring
  unfold up down
  rcases le_total ((2 * a)⁻¹ * t) ((2 * (1 - a))⁻¹ * t + (1 - (2 * (1 - a))⁻¹)) with h | h
  · rw [min_eq_left h, h3, max_eq_left]
    linarith [mul_le_mul_of_nonneg_left h h2.le]
  · rw [min_eq_right h, h4, max_eq_right]
    linarith [mul_le_mul_of_nonneg_left h h1.le]

theorem up_le (ha1 : 2 * a ≤ 1) {t : F} (ht : 0 ≤ t) (ht1 : t ≤ 1) : up a t ≤ t := by
  refine max_le (mul_le_of_le_one_left ht ha1) ?_
  nlinarith

theorem up_mem (ha : 0 < a) (ha1 : 2 * a ≤ 1) {t : F} (ht : 0 < t) (ht1 : t < 1) :
    0 < up a t ∧ up a t < 1 :=
  ⟨(by positivity : 0 < 2 * a * t).trans_le (le_max_left _ _),
    (up_le ha1 ht.le ht1.le).trans_lt ht1⟩

theorem down_mem (ha : 0 < a) (ha1 : 2 * a ≤ 1) {t : F} (ht : 0 < t) (ht1 : t < 1) :
    0 < down a t ∧ down a t < 1 := by
  have h2 : 1 ≤ 2 * (1 - a) := by linarith
  have h3 : 0 < (2 * (1 - a))⁻¹ := inv_pos.mpr (by linarith)
  have h4 : (2 * (1 - a))⁻¹ ≤ 1 := inv_le_one_of_one_le₀ h2
  refine ⟨lt_min (by positivity) (by nlinarith), (min_le_right _ _).trans_lt (by nlinarith)⟩

theorem up_zero (ha : 2 * a ≤ 1) : up a 0 = 0 := by
  unfold up
  rw [mul_zero, mul_zero, zero_add, max_eq_left]
  linarith

theorem up_one (ha : 2 * a ≤ 1) : up a 1 = 1 := by
  unfold up
  rw [mul_one, mul_one, max_eq_right] <;> linarith

theorem down_zero (ha : 0 < a) (ha1 : 2 * a ≤ 1) : down a 0 = 0 := by
  conv_lhs => rw [← up_zero ha1]
  exact down_up ha (by linarith) 0

theorem down_one (ha : 0 < a) (ha1 : 2 * a ≤ 1) : down a 1 = 1 := by
  conv_lhs => rw [← up_one ha1]
  exact down_up ha (by linarith) 1

theorem up_half : up a (1 / 2) = a := by
  have h1 : 2 * a * (1 / 2) = a := by ring
  have h2 : 2 * (1 - a) * (1 / 2) + (1 - 2 * (1 - a)) = a := by ring
  rw [up, h1, h2, max_self]

end Linear

theorem lipschitz_affine (c d : ℝ) : LipschitzWith ‖c‖₊ fun t ↦ c * t + d := by
  refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
  rw [Real.dist_eq, Real.dist_eq, coe_nnNorm, Real.norm_eq_abs, ← abs_mul]
  exact (congrArg abs (by ring)).le

theorem mem_Icc_of_mem {f : ℝ → ℝ} (h0 : f 0 = 0) (h1 : f 1 = 1)
    (h : ∀ t, 0 < t → t < 1 → 0 < f t ∧ f t < 1) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) :
    f t ∈ Icc (0 : ℝ) 1 := by
  rcases ht.1.eq_or_lt with rfl | h2
  · rw [h0]
    exact ⟨le_rfl, zero_le_one⟩
  rcases ht.2.eq_or_lt with rfl | h3
  · rw [h1]
    exact ⟨zero_le_one, le_rfl⟩
  exact ⟨(h t h2 h3).1.le, (h t h2 h3).2.le⟩

section Moves

variable {a : ℚ} (ha : 0 < a) (ha1 : 2 * a ≤ 1)

include ha ha1 in
theorem cast_bounds : 0 < (a : ℝ) ∧ 2 * (a : ℝ) ≤ 1 := by
  constructor
  · exact_mod_cast ha
  · exact_mod_cast ha1

/-- The first map as a move. -/
def upMove : Move where
  f := up (a : ℝ)
  g q := ⟨up a q.val, up_mem ha ha1 q.property.1 q.property.2⟩
  L := max ‖2 * (a : ℝ)‖₊ ‖2 * (1 - (a : ℝ))‖₊
  eq q := by simp [up]
  lip := by
    have h := (lipschitz_affine (2 * (a : ℝ)) 0).max
      (lipschitz_affine (2 * (1 - (a : ℝ))) (1 - 2 * (1 - (a : ℝ))))
    simp only [add_zero] at h
    exact h
  zero := up_zero (cast_bounds ha ha1).2
  maps := mem_Icc_of_mem (up_zero (cast_bounds ha ha1).2) (up_one (cast_bounds ha ha1).2)
    fun _ ↦ up_mem (cast_bounds ha ha1).1 (cast_bounds ha ha1).2

/-- The inverse map as a move. -/
def downMove : Move where
  f := down (a : ℝ)
  g q := ⟨down a q.val, down_mem ha ha1 q.property.1 q.property.2⟩
  L := max ‖(2 * (a : ℝ))⁻¹‖₊ ‖(2 * (1 - (a : ℝ)))⁻¹‖₊
  eq q := by simp [down]
  lip := by
    have h := (lipschitz_affine (2 * (a : ℝ))⁻¹ 0).min
      (lipschitz_affine (2 * (1 - (a : ℝ)))⁻¹ (1 - (2 * (1 - (a : ℝ)))⁻¹))
    simp only [add_zero] at h
    exact h
  zero := down_zero (cast_bounds ha ha1).1 (cast_bounds ha ha1).2
  maps := mem_Icc_of_mem (down_zero (cast_bounds ha ha1).1 (cast_bounds ha ha1).2)
    (down_one (cast_bounds ha ha1).1 (cast_bounds ha ha1).2)
    fun _ ↦ down_mem (cast_bounds ha ha1).1 (cast_bounds ha ha1).2

end Moves

/-- The new position of the middle of the child edge. -/
def pos (m : ℕ) : ℚ := 1 / (m + 3)

theorem pos_pos (m : ℕ) : 0 < pos m := by unfold pos; positivity

theorem two_mul_pos_le (m : ℕ) : 2 * pos m ≤ 1 := by
  unfold pos
  rw [mul_one_div, div_le_one (by positivity)]
  linarith [(Nat.cast_nonneg m : (0 : ℚ) ≤ m)]

theorem three_mul_pos_le (m : ℕ) : 3 * pos m ≤ 1 := by
  unfold pos
  rw [mul_one_div, div_le_one (by positivity)]
  linarith [(Nat.cast_nonneg m : (0 : ℚ) ≤ m)]

theorem tendsto_pos : Tendsto (fun m : ℕ ↦ (pos m : ℝ)) atTop (𝓝 0) := by
  have h : Tendsto (fun m : ℕ ↦ 1 / ((m : ℝ) + 3)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop)
  refine h.congr fun m ↦ ?_
  simp [pos]

/-- The homeomorphism for the child edge with number `m`. -/
def squeeze (m : ℕ) : Space ≃ₜ Space :=
  homeo m (upMove (pos_pos m) (two_mul_pos_le m)) (downMove (pos_pos m) (two_mul_pos_le m))
    (fun q ↦ Subtype.ext (up_down (pos_pos m) (by linarith [pos_pos m, two_mul_pos_le m]) q.val))
    (fun q ↦ Subtype.ext (down_up (pos_pos m) (by linarith [pos_pos m, two_mul_pos_le m]) q.val))
    (down_up (cast_bounds (pos_pos m) (two_mul_pos_le m)).1
      (by linarith [(cast_bounds (pos_pos m) (two_mul_pos_le m)).1,
        (cast_bounds (pos_pos m) (two_mul_pos_le m)).2]))
    (up_down (cast_bounds (pos_pos m) (two_mul_pos_le m)).1
      (by linarith [(cast_bounds (pos_pos m) (two_mul_pos_le m)).1,
        (cast_bounds (pos_pos m) (two_mul_pos_le m)).2]))

/-- The middle of the interval. -/
def half : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩

/-- The new position as a point of the interval. -/
def posI (m : ℕ) : unitInterval :=
  ⟨pos m, (cast_bounds (pos_pos m) (two_mul_pos_le m)).1.le, by
    linarith [(cast_bounds (pos_pos m) (two_mul_pos_le m)).1,
      (cast_bounds (pos_pos m) (two_mul_pos_le m)).2]⟩

theorem squeeze_middle (m : ℕ) : squeeze m (point (child m) half) = point (child m) (posI m) := by
  refine Subtype.ext ?_
  change act m _ _ (edge (child m) (1 / 2)) = edge (child m) (pos m)
  rw [act_edge, ite_eq_left rfl]
  · congr 1
    exact up_half
  · exact fun q ↦ Subtype.ext
      (up_down (pos_pos m) (by linarith [pos_pos m, two_mul_pos_le m]) q.val)
  · exact fun q ↦ Subtype.ext
      (down_up (pos_pos m) (by linarith [pos_pos m, two_mul_pos_le m]) q.val)

theorem dist_point (m : ℕ) (t : unitInterval) :
    dist (point (child m) t) (point [] half) = 1 / 2 * t := by
  have h1 : (point [] half).val = edge (child m) 0 := by
    rw [edge_zero]
    change edge [] (1 / 2) = edge [] (attach _)
    congr 1
    simp [attach]
  rw [Subtype.dist_eq, h1]
  change dist (edge (child m) t) (edge (child m) 0) = _
  rw [edge_dist, sub_zero, abs_of_nonneg t.property.1]
  simp [scale, child]

/-- The homeomorphism group of the complete rationally branching tree is not a topological group in
the compact-open topology. -/
public theorem op5965 : ¬ CompactOpenQuestions.CompactOpenGroupCompleteQBranchingTree := by
  have h1 : Tendsto (fun m ↦ point (child m) (posI m)) atTop (𝓝 (point [] half)) := by
    rw [tendsto_iff_dist_tendsto_zero]
    simp only [dist_point]
    have h2 := tendsto_pos.const_mul (1 / 2)
    rw [mul_zero] at h2
    exact h2
  refine Squeeze.not_compactOpenHomeoGroup (X := Space) squeeze (fun K U hK hU hKU ↦ ?_)
    h1.isCompact_insert_range (Metric.isOpen_ball (x := point [] half) (ε := 1 / 4)) ?_ fun m h ↦ ?_
  · exact eventually_mapsTo_branch _ _ _ _ _ _
      (fun m t ht ↦ up_le
        (cast_bounds (pos_pos m) (two_mul_pos_le m)).2 ht.1 ht.2) hK hU hKU
  · rintro _ (rfl | ⟨m, rfl⟩)
    · exact Metric.mem_ball_self (by norm_num)
    · rw [Metric.mem_ball, dist_point]
      have h2 : 3 * (pos m : ℝ) ≤ 1 := by exact_mod_cast three_mul_pos_le m
      change 1 / 2 * (pos m : ℝ) < 1 / 4
      linarith
  · have h2 : (squeeze m).symm (point (child m) (posI m)) ∈ Metric.ball (point [] half) (1 / 4) :=
      h (Or.inr ⟨m, rfl⟩)
    rw [← squeeze_middle, Homeomorph.symm_apply_apply, Metric.mem_ball, dist_point] at h2
    change 1 / 2 * (1 / 2 : ℝ) < 1 / 4 at h2
    norm_num at h2

end TopologyByExample.OpenProblems.Resolved.TreeSqueeze
