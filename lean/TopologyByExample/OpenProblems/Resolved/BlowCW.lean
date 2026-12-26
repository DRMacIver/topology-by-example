/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowRays
public import TopologyByExample.Spaces.CWDihedralCells
import all TopologyByExample.Spaces.CWDihedralCells

/-!
# A cell structure on the blow-up

Suppose that the complement of the open ball is covered by finitely many cells, and that one
point of the boundary sphere is a vertex. The blow-up has these cells, the cells of the space
of lines, an arc on the radius to the given vertex, and one further cell of full dimension.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

/-- Cells covering the outside of the open ball, one of them a vertex on the boundary. -/
structure Outside {M : Type} [TopologicalSpace M] {m : ℕ} (b : Ball M (m + 1)) where
  /-- The vertex. -/
  s : sphere (0 : E (m + 1)) 1
  /-- The indices of the cells. -/
  ι : Type
  /-- There are finitely many cells. -/
  finite : Finite ι
  /-- The dimensions. -/
  d : ι → ℕ
  /-- The characteristic maps. -/
  f : (i : ι) → (Fin (d i) → ℝ) → M
  /-- Continuity. -/
  cont : ∀ i, ContinuousOn (f i) (closedBall 0 1)
  /-- Injectivity inside. -/
  inj : ∀ i, InjOn (f i) (ball 0 1)
  /-- The open cells are disjoint. -/
  same : ∀ i j v w, v ∈ ball 0 1 → w ∈ ball 0 1 → f i v = f j w → i = j
  /-- The closed cells avoid the open ball. -/
  avoid : ∀ i, ∀ v ∈ closedBall 0 1, f i v ∉ b.map '' ball 0 1
  /-- The open cells cover the outside. -/
  onto : ∀ x, x ∉ b.map '' ball 0 1 → ∃ i v, v ∈ ball 0 1 ∧ f i v = x
  /-- The boundary of a cell lies in cells of lower dimension. -/
  lower : ∀ i j v w, v ∈ sphere 0 1 → w ∈ ball 0 1 → f i v = f j w → d j < d i
  /-- The boundary of the ball lies in cells of lower dimension. -/
  low : ∀ (u : sphere (0 : E (m + 1)) 1) j, ∀ w ∈ ball 0 1, b.map u.val = f j w →
    d j < 2 * m + 2
  /-- The chosen point is a vertex. -/
  vertex : ∀ j, ∀ w ∈ ball 0 1, b.map s.val = f j w → d j = 0

variable {M : Type} [TopologicalSpace M] {m : ℕ} {b : Ball M (m + 1)} (o : Outside b)

/-- The indices of the cells of the blow-up. -/
abbrev Index : Type := o.ι ⊕ Fin (m + 1) ⊕ Bool

/-- The dimensions of the cells of the blow-up. -/
def dim : Index o → ℕ
  | .inl i => o.d i
  | .inr (.inl i) => 2 * i.val
  | .inr (.inr false) => 1
  | .inr (.inr true) => 2 * m + 1 + 1

/-- The characteristic maps of the cells of the blow-up. -/
def cell (g : E (m + 1) → E (m + 1)) (c : (Fin (2 * m + 1) → ℝ) → sphere (0 : E (m + 1)) 1) :
    (i : Index o) → (Fin (dim o i) → ℝ) → Space b
  | .inl i => fun v ↦ out b o.s (o.f i v)
  | .inr (.inl i) => fun v ↦ ray b (unit o.s (g (hyper i v))) 0
  | .inr (.inr false) => fun v ↦ ray b o.s (level (v (0 : Fin 1)))
  | .inr (.inr true) => fun v ↦ ray b (c (Fin.tail (n := 2 * m + 1) v))
      (level (v (0 : Fin (2 * m + 1 + 1))))

theorem norm_one_dim (v : Fin 1 → ℝ) : ‖v‖ = |v 0| := by
  rw [norm_split, Subsingleton.elim (Fin.tail v) 0, norm_zero, max_eq_left (abs_nonneg _)]

theorem sphere_split {k : ℕ} {v : Fin (k + 1) → ℝ} (hv : v ∈ sphere 0 1) :
    |v 0| = 1 ∨ Fin.tail v ∈ sphere 0 1 := by
  have := mem_sphere_zero_iff_norm.mp hv
  rw [norm_split] at this
  rcases max_choice |v 0| ‖Fin.tail v‖ with h | h
  · exact Or.inl (h.symm.trans this)
  · exact Or.inr (mem_sphere_zero_iff_norm.mpr (h.symm.trans this))

theorem zero_level : (0 : ℝ) ≤ 0 ∧ (0 : ℝ) ≤ 1 := ⟨le_rfl, zero_le_one⟩

/-- The blow-up has a finite cell structure. -/
theorem exists_cw (o : Outside b) [T2Space M] : CWComplexSpace (Space b) := by
  classical
  obtain ⟨c, c1, c2, c3, c4, c5⟩ := exists_collapse m o.s
  have hz : hyper (0 : Fin (m + 1)) 0 ≠ 0 := hyper_ne 0 (by rw [norm_zero]; exact zero_le_one)
  have hs : o.s.val ≠ 0 := norm_ne_zero_iff.mp
    ((mem_sphere_zero_iff_norm.mp o.s.property).trans_ne one_ne_zero)
  obtain ⟨g, hg⟩ := SeparatingDual.exists_continuousLinearEquiv_apply_eq (R := ℂ) hz hs
  have gne {z : E (m + 1)} (h : z ≠ 0) : g z ≠ 0 := fun e ↦ h (g.map_eq_zero_iff.mp e)
  have hne (i : Fin (m + 1)) {v : Fin (2 * i.val) → ℝ} (hv : v ∈ closedBall 0 1) :
      g (hyper i v) ≠ 0 := gne (hyper_ne i (mem_closedBall_zero_iff.mp hv))
  have flat {z w : E (m + 1)} (h1 : z ≠ 0) (h2 : w ≠ 0)
      (h : line (unit o.s (g z)) 0 = line (unit o.s (g w)) 0) : ∃ a : ℂ, a • w = z := by
    obtain ⟨a, ha⟩ := (unit_line o.s (gne h1) (gne h2)).mp h
    exact ⟨a, g.injective (by rw [map_smul, ha])⟩
  have os : unit o.s (g (hyper (0 : Fin (m + 1)) 0)) = o.s := by rw [hg, unit_self]
  have a1 {v : Fin 1 → ℝ} (hv : v ∈ closedBall 0 1) : |v 0| ≤ 1 := by
    rw [← norm_one_dim]; exact mem_closedBall_zero_iff.mp hv
  have a2 {v : Fin 1 → ℝ} (hv : v ∈ ball 0 1) : |v 0| < 1 := by
    rw [← norm_one_dim]; exact mem_ball_zero_iff.mp hv
  have t1 {v : Fin (2 * m + 1 + 1) → ℝ} (hv : v ∈ closedBall 0 1) :
      |v 0| ≤ 1 ∧ Fin.tail v ∈ closedBall 0 1 := by
    have := mem_closedBall_zero_iff.mp hv
    rw [norm_split, max_le_iff] at this
    exact ⟨this.1, mem_closedBall_zero_iff.mpr this.2⟩
  have t2 {v : Fin (2 * m + 1 + 1) → ℝ} (hv : v ∈ ball 0 1) :
      |v 0| < 1 ∧ Fin.tail v ∈ ball 0 1 := by
    have := mem_ball_zero_iff.mp hv
    rw [norm_split, max_lt_iff] at this
    exact ⟨this.1, mem_ball_zero_iff.mpr this.2⟩
  -- interior points of the cells which are not outside
  have inner (j : Fin (m + 1) ⊕ Bool) (w : Fin (dim o (.inr j)) → ℝ) (hw : w ∈ ball 0 1) :
      ∃ u r, 0 ≤ r ∧ r < 1 ∧ cell o g c (.inr j) w = ray b u r ∧
        (r = 0 → ∃ i, j = .inl i) := by
    rcases j with j | _ | _
    · exact ⟨_, 0, le_rfl, zero_lt_one, rfl, fun _ ↦ ⟨j, rfl⟩⟩
    · exact ⟨_, _, (level_open (a2 hw)).1.le, (level_open (a2 hw)).2, rfl,
        fun h ↦ absurd h (level_open (a2 hw)).1.ne'⟩
    · exact ⟨_, _, (level_open (t2 hw).1).1.le, (level_open (t2 hw).1).2, rfl,
        fun h ↦ absurd h (level_open (t2 hw).1).1.ne'⟩
  have apart (i : o.ι) (v : Fin (o.d i) → ℝ) (hv : v ∈ closedBall 0 1) (j : Fin (m + 1) ⊕ Bool)
      (w : Fin (dim o (.inr j)) → ℝ) (hw : w ∈ ball 0 1)
      (h : cell o g c (.inl i) v = cell o g c (.inr j) w) : False := by
    obtain ⟨u, r, h1, h2, h3, -⟩ := inner j w hw
    exact h2.ne (out_ray b o.s (o.avoid i v hv) ⟨h1, h2.le⟩ (h.trans h3)).1
  have : Finite o.ι := o.finite
  refine ⟨inferInstance, ⟨CWDihedral.assemble (dim o) (cell o g c) ?_ ?_ ?_ ?_ ?_⟩⟩
  · rintro (i | i | _ | _)
    · refine IsInducing.subtypeVal.continuousOn_iff.mpr ?_
      exact ((o.cont i).prodMk continuousOn_const).congr fun v hv ↦
        out_val b o.s (o.avoid i v hv)
    · refine (continuous_ray b).comp_continuousOn (ContinuousOn.prodMk ?_ continuousOn_const)
      exact (continuousOn_unit o.s).comp (g.continuous.comp (continuous_hyper i)).continuousOn
        fun v hv ↦ hne i hv
    · refine ((continuous_ray b).comp (continuous_const.prodMk ?_)).continuousOn
      exact (continuous_const.add (continuous_apply _)).div_const _
    · refine (continuous_ray b).comp_continuousOn (ContinuousOn.prodMk ?_ ?_)
      · refine c1.comp (Continuous.continuousOn ?_) fun v hv ↦ (t1 hv).2
        exact continuous_pi fun i ↦ continuous_apply i.succ
      · exact ((continuous_const.add (continuous_apply _)).div_const _).continuousOn
  · rintro (i | i | _ | _) v hv w hw h
    · exact o.inj i hv hw (out_out b o.s (o.avoid i v (ball_subset_closedBall hv))
        (o.avoid i w (ball_subset_closedBall hw)) h)
    · have h1 := mem_ball_zero_iff.mp hv
      have h2 := mem_ball_zero_iff.mp hw
      obtain ⟨a, ha⟩ := flat (hyper_ne i h1.le) (hyper_ne i h2.le)
        (ray_eq b zero_level zero_level h).2.2
      exact hyper_injective i h1 h2 ha
    · have h1 := (ray_eq b (level_closed (a2 hv).le) (level_closed (a2 hw).le) h).1
      funext k
      rw [show k = (0 : Fin 1) from Subsingleton.elim (α := Fin 1) _ _]
      exact level_injective h1
    · have h0 := level_open (t2 hv).1
      have h1 := ray_eq b (level_closed (t2 hv).1.le) (level_closed (t2 hw).1.le) h
      have h2 := c2 (t2 hv).2 (t2 hw).2 (h1.2.1 h0.1.ne' h0.2.ne)
      rw [← Fin.cons_self_tail (n := 2 * m + 1) v, ← Fin.cons_self_tail (n := 2 * m + 1) w, h2,
        level_injective h1.1]
  · rintro (i | i | _ | _) (j | j | _ | _) v w hv hw h
    · rw [o.same i j v w hv hw (out_out b o.s (o.avoid i v (ball_subset_closedBall hv))
        (o.avoid j w (ball_subset_closedBall hw)) h)]
    · exact (apart _ _ (ball_subset_closedBall hv) _ _ hw h).elim
    · exact (apart _ _ (ball_subset_closedBall hv) _ _ hw h).elim
    · exact (apart _ _ (ball_subset_closedBall hv) _ _ hw h).elim
    · exact (apart _ _ (ball_subset_closedBall hw) _ _ hv h.symm).elim
    · have h1 := mem_ball_zero_iff.mp hv
      have h2 := mem_ball_zero_iff.mp hw
      obtain ⟨a, ha⟩ := flat (hyper_ne i h1.le) (hyper_ne j h2.le)
        (ray_eq b zero_level zero_level h).2.2
      rw [hyper_index h1 h2 ha]
    · exact absurd (ray_eq b zero_level (level_closed (a2 hw).le) h).1
        (level_open (a2 hw)).1.ne
    · exact absurd (ray_eq b zero_level (level_closed (t2 hw).1.le) h).1
        (level_open (t2 hw).1).1.ne
    · exact (apart _ _ (ball_subset_closedBall hw) _ _ hv h.symm).elim
    · exact absurd (ray_eq b (level_closed (a2 hv).le) zero_level h).1
        (level_open (a2 hv)).1.ne'
    · rfl
    · have h0 := level_open (a2 hv)
      exact absurd ((ray_eq b (level_closed (a2 hv).le) (level_closed (t2 hw).1.le) h).2.1
        h0.1.ne' h0.2.ne).symm (c3 _ (t2 hw).2)
    · exact (apart _ _ (ball_subset_closedBall hw) _ _ hv h.symm).elim
    · exact absurd (ray_eq b (level_closed (t2 hv).1.le) zero_level h).1
        (level_open (t2 hv).1).1.ne'
    · have h0 := level_open (t2 hv).1
      exact absurd ((ray_eq b (level_closed (t2 hv).1.le) (level_closed (a2 hw).le) h).2.1
        h0.1.ne' h0.2.ne) (c3 _ (t2 hv).2)
    · rfl
  · intro q
    rcases point_cases b o.s q with ⟨x, hx, rfl⟩ | ⟨u, r, h1, h2, rfl⟩
    · obtain ⟨i, v, hv, rfl⟩ := o.onto x hx
      exact ⟨.inl i, v, hv, rfl⟩
    rcases h1.lt_or_eq with h1 | rfl
    · have hl : level (2 * r - 1) = r := by unfold level; ring
      have hr : |2 * r - 1| < 1 := abs_lt.mpr ⟨by linarith, by linarith⟩
      by_cases hu : u = o.s
      · subst hu
        refine ⟨.inr (.inr false), fun _ : Fin 1 ↦ 2 * r - 1, ?_, congrArg (ray b o.s) hl⟩
        exact mem_ball_zero_iff.mpr ((norm_one_dim _).trans_lt hr)
      · obtain ⟨v, hv, rfl⟩ := c5 u hu
        refine ⟨.inr (.inr true), (Fin.cons (2 * r - 1) v : Fin (2 * m + 1 + 1) → ℝ), ?_,
          congrArg (ray b (c v)) hl⟩
        refine mem_ball_zero_iff.mpr ((norm_split (k := 2 * m + 1) _).trans_lt ?_)
        exact max_lt hr (mem_ball_zero_iff.mp hv)
    · have hu : u.val ≠ 0 := norm_ne_zero_iff.mp
        ((mem_sphere_zero_iff_norm.mp u.property).trans_ne one_ne_zero)
      have hu' : g.symm u.val ≠ 0 := fun e ↦ hu (g.symm.map_eq_zero_iff.mp e)
      obtain ⟨i, v, hv, a, ha⟩ := exists_hyper hu'
      refine ⟨.inr (.inl i), v, mem_ball_zero_iff.mpr hv, (ray_zero b _ _ ?_).symm⟩
      rw [← unit_self o.s u]
      refine (unit_line o.s hu (gne (hyper_ne i hv.le))).mpr ⟨a, ?_⟩
      rw [← map_smul, ha, g.apply_symm_apply]
  · -- a point at height one lies in the outside cells only
    have top (u : sphere (0 : E (m + 1)) 1) (j : Fin (m + 1) ⊕ Bool)
        (w : Fin (dim o (.inr j)) → ℝ) (hw : w ∈ ball 0 1)
        (h : ray b u 1 = cell o g c (.inr j) w) : False := by
      obtain ⟨u', r, h1, h2, h3, -⟩ := inner j w hw
      exact h2.ne (ray_eq b ⟨zero_le_one, le_rfl⟩ ⟨h1, h2.le⟩ (h.trans h3)).1.symm
    -- a point at height zero lies in the cells of the space of lines only
    have bottom (u : sphere (0 : E (m + 1)) 1) (j : Index o)
        (w : Fin (dim o j) → ℝ) (hw : w ∈ ball 0 1)
        (h : ray b u 0 = cell o g c j w) : ∃ i, j = .inr (.inl i) := by
      rcases j with j | j
      · exact absurd (out_ray b o.s (o.avoid j w (ball_subset_closedBall hw)) zero_level
          h.symm).1 zero_ne_one
      · obtain ⟨u', r, h1, h2, h3, h4⟩ := inner j w hw
        obtain ⟨i, rfl⟩ := h4 (ray_eq b zero_level ⟨h1, h2.le⟩ (h.trans h3)).1.symm
        exact ⟨i, rfl⟩
    rintro (i | i | _ | _) j v w hv hw h
    · rcases j with j | j
      · exact o.lower i j v w hv hw (out_out b o.s (o.avoid i v (sphere_subset_closedBall hv))
          (o.avoid j w (ball_subset_closedBall hw)) h)
      · exact (apart _ _ (sphere_subset_closedBall hv) _ _ hw h).elim
    · obtain ⟨j, rfl⟩ := bottom _ j w hw h
      have h1 := mem_sphere_zero_iff_norm.mp hv
      have h2 := mem_ball_zero_iff.mp hw
      obtain ⟨a, ha⟩ := flat (hyper_ne i h1.le) (hyper_ne j h2.le)
        (ray_eq b zero_level zero_level h).2.2
      have h3 : j.val < i.val := hyper_low h1 h2 ha
      change 2 * j.val < 2 * i.val
      omega
    · have h0 : |v (0 : Fin 1)| = 1 :=
        (norm_one_dim _).symm.trans (mem_sphere_zero_iff_norm.mp hv)
      change ray b o.s (level (v (0 : Fin 1))) = _ at h
      rcases level_end h0 with h1 | h1 <;> rw [h1] at h
      · obtain ⟨j, rfl⟩ := bottom _ j w hw h
        have h2 := mem_ball_zero_iff.mp hw
        have h3 := (ray_eq b zero_level zero_level h).2.2
        obtain ⟨a, ha⟩ := flat hz (hyper_ne j h2.le) ((congrArg (line · 0) os).trans h3)
        rw [← hyper_index (by rw [norm_zero]; exact zero_lt_one) h2 ha]
        exact zero_lt_one
      · rcases j with j | j
        · have h2 := (out_ray b o.s (o.avoid j w (ball_subset_closedBall hw))
            ⟨zero_le_one, le_rfl⟩ h.symm).2
          change o.d j < 1
          rw [o.vertex j w hw h2.symm]
          exact zero_lt_one
        · exact (top _ _ _ hw h).elim
    · have hb := t1 (sphere_subset_closedBall hv)
      change ray b (c (Fin.tail (n := 2 * m + 1) v)) (level (v (0 : Fin (2 * m + 1 + 1)))) = _
        at h
      change dim o j < 2 * m + 1 + 1
      rcases j with j | j | _ | _
      · exact o.low _ j w hw (out_ray b o.s (o.avoid j w (ball_subset_closedBall hw))
          (level_closed hb.1) h.symm).2.symm
      · change 2 * j.val < _
        omega
      · change 1 < _
        omega
      · exfalso
        have h0 := level_open (t2 hw).1
        have h1 := ray_eq b (level_closed hb.1) (level_closed (t2 hw).1.le) h
        rcases sphere_split hv with h2 | h2
        · rcases level_end h2 with h3 | h3
          · exact h0.1.ne (h3.symm.trans h1.1)
          · exact h0.2.ne (h1.1.symm.trans h3)
        · refine c3 _ (t2 hw).2 ?_
          rw [← h1.2.1 (h1.1 ▸ h0.1.ne') (h1.1 ▸ h0.2.ne), c4 _ h2]

end TopologyByExample.OpenProblems.Resolved.BlowUp
