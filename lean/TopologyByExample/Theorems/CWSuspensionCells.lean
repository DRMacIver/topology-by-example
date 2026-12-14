/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWSuspensionBase

/-!
# Finite cell structures on suspensions

Give the poles two vertices and suspend each cell of the base.
The first coordinate of the parameter cube measures height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Metric
open scoped unitInterval

namespace TopologyByExample.CWSuspension

universe u
variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [Nonempty X] [CWComplex (univ : Set X)]

open RelCWComplex

private def Cell (X : Type u) [TopologicalSpace X] [CWComplex (univ : Set X)] : ℕ → Type u
  | 0 => ULift Bool
  | n+1 => cell (univ : Set X) n

private def level (r : ℝ) : I := projIcc 0 1 zero_le_one ((r+1)/2)

private def pt : {n : ℕ} → Cell X n → (Fin n → ℝ) → CWSuspension X
  | 0, i, _ => q (Classical.arbitrary X, if (show ULift Bool from i).down then 1 else 0)
  | n+1, i, v => q (RelCWComplex.map (C := (univ : Set X)) n i (Fin.tail v), level (v 0))


variable {n m : ℕ}

private lemma cube (v : Fin (n + 1) → ℝ) :
    v ∈ ball 0 1 ↔ (-1 < v 0 ∧ v 0 < 1) ∧ Fin.tail v ∈ ball 0 1 := by
  simp only [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one, Real.norm_eq_abs,
    abs_lt, Fin.forall_fin_succ, Fin.tail]

private lemma closed_cube (v : Fin (n + 1) → ℝ) :
    v ∈ closedBall 0 1 ↔ (-1 ≤ v 0 ∧ v 0 ≤ 1) ∧ Fin.tail v ∈ closedBall 0 1 := by
  simp only [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one,
    Real.norm_eq_abs, abs_le, Fin.forall_fin_succ, Fin.tail]

private lemma level_val {r : ℝ} (h : -1 ≤ r ∧ r ≤ 1) : (level r : ℝ) = (r+1)/2 := by
  rw [level, projIcc_of_mem _ (show (r+1)/2 ∈ Icc (0:ℝ) 1 from ⟨by linarith, by linarith⟩)]

private lemma inner {r : ℝ} (h : -1 < r ∧ r < 1) : level r ≠ 0 ∧ level r ≠ 1 := by
  have he := level_val ⟨h.1.le, h.2.le⟩
  constructor <;> intro e <;> rw [e] at he <;> simp at he <;> linarith

private lemma same (i : Cell X n) (j : Cell X m) {v : Fin n → ℝ} {w : Fin m → ℝ}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : pt i v = pt j w) :
    (⟨n,i⟩ : Σ l, Cell X l) = ⟨m,j⟩ := by
  cases n <;> cases m
  · change ULift Bool at i j
    have := congrArg ht he
    cases i with | up a =>
      cases j with | up b => cases a <;> cases b <;> simp [pt] at this ⊢
  · have h := inner ((cube w).mp hw).1
    have := congrArg ht he
    simp only [pt, ht_q] at this
    split at this <;> grind
  · have h := inner ((cube v).mp hv).1
    have := congrArg ht he
    simp only [pt, ht_q] at this
    split at this <;> grind
  · rename_i a b
    have h := inner ((cube v).mp hv).1
    have hx := (((eq_iff _ _ _ _).mp he).2.resolve_left h.1).resolve_left h.2
    have he' : (⟨a,i⟩ : Σ l, cell (univ : Set X) l) = ⟨b,j⟩ :=
      eq_of_not_disjoint_openCell (not_disjoint_iff.mpr
        ⟨_, ⟨_, ((cube v).mp hv).2, hx⟩, ⟨_, ((cube w).mp hw).2, rfl⟩⟩)
    exact congrArg (fun p : Σ l, cell (univ : Set X) l ↦
      (⟨p.1+1,p.2⟩ : Σ l, Cell X l)) he'


private lemma inject (i : Cell X n) : InjOn (pt i) (ball 0 1) := by
  intro v hv w hw he
  cases n with
  | zero => exact Subsingleton.elim _ _
  | succ n =>
    obtain ⟨av,bv⟩ := (cube v).mp hv
    obtain ⟨aw,bw⟩ := (cube w).mp hw
    obtain ⟨h,k⟩ := (eq_iff _ _ _ _).mp he
    have h0 := congrArg Subtype.val h
    rw [level_val ⟨av.1.le,av.2.le⟩, level_val ⟨aw.1.le,aw.2.le⟩] at h0
    have h1 : v 0 = w 0 := by linarith
    have h2 : Fin.tail v = Fin.tail w := by
      change cell (univ : Set X) n at i
      apply (RelCWComplex.map (C := (univ : Set X)) n i).injOn
      · rwa [source_eq]
      · rwa [source_eq]
      exact (k.resolve_left (inner av).1).resolve_left (inner av).2
    exact (Fin.cons_self_tail v).symm.trans (by rw [h1, h2, Fin.cons_self_tail])

private def chart (i : Cell X n) : PartialEquiv (Fin n → ℝ) (CWSuspension X) :=
  (inject i).toPartialEquiv _ _

omit [CompactSpace X] [T2Space X] in
private lemma pt_cont (i : Cell X n) : ContinuousOn (pt i) (closedBall 0 1) := by
  cases n with
  | zero => exact continuousOn_const
  | succ n =>
    apply continuous_q.comp_continuousOn
    apply ContinuousOn.prodMk
    · apply (RelCWComplex.continuousOn n i).comp
      · exact (continuous_pi fun j ↦ continuous_apply j.succ).continuousOn
      · exact fun v hv ↦ ((closed_cube v).mp hv).2
    · unfold level
      fun_prop

private def Lower (n : ℕ) (z : CWSuspension X) : Prop :=
  ∃ m < n, ∃ (j : Cell X m) (w : Fin m → ℝ), w ∈ ball 0 1 ∧ pt j w = z


omit [CompactSpace X] in
private lemma side (i : Cell X (n + 1)) (v : Fin (n + 1) → ℝ)
    (hv : v ∈ sphere 0 1) : Lower (n + 1) (pt i v) := by
  obtain ⟨ha,hb⟩ := (closed_cube v).mp (sphere_subset_closedBall hv)
  have ht := level_val ha
  rcases ha.1.eq_or_lt with he | hl
  · have h : level (v 0) = 0 := Subtype.ext (by rw [ht, ← he]; norm_num)
    refine ⟨0, Nat.zero_lt_succ _, ULift.up false, 0, mem_ball_self zero_lt_one, ?_⟩
    simp only [pt, h, Bool.false_eq_true, ↓reduceIte]
    exact bottom _ _
  rcases ha.2.eq_or_lt with he | hr
  · have h : level (v 0) = 1 := Subtype.ext (by rw [ht, he]; norm_num)
    refine ⟨0, Nat.zero_lt_succ _, ULift.up true, 0, mem_ball_self zero_lt_one, ?_⟩
    simp only [pt, h, ↓reduceIte]
    exact top _ _
  have hu : Fin.tail v ∈ sphere 0 1 := by
    apply le_antisymm (mem_closedBall.mp hb)
    exact le_of_not_gt fun h ↦ (mem_sphere.mp hv).not_lt
      (mem_ball.mp ((cube v).mpr ⟨⟨hl,hr⟩,h⟩))
  change cell (univ : Set X) n at i
  have hs := cellFrontier_subset_skeletonLT n i ⟨Fin.tail v, hu, rfl⟩
  obtain ⟨m,hm,j,w,hw,he⟩ := CWComplex.mem_skeletonLT_iff.mp hs
  refine ⟨m+1, Nat.succ_lt_succ (by exact_mod_cast hm), j, Fin.cons (v 0) w, ?_, ?_⟩
  · rw [cube, Fin.cons_zero, Fin.tail_cons]
    exact ⟨⟨hl,hr⟩,hw⟩
  · simp only [pt, Fin.tail_cons, Fin.cons_zero, he]

omit [CompactSpace X] in
private lemma boundary (i : Cell X n) (v : Fin n → ℝ)
    (hv : v ∈ sphere 0 1) : Lower n (pt i v) := by
  cases n with
  | zero => rw [Subsingleton.elim v 0, mem_sphere, dist_self] at hv; exact (zero_ne_one hv).elim
  | succ k => exact side i v hv

private lemma chart_symm (i : Cell X n) : ContinuousOn (chart i).symm (chart i).target := by
  rw [continuousOn_iff_isClosed]
  intro S hs
  refine ⟨chart i '' (closedBall 0 1 ∩ S),
    (((isCompact_closedBall _ _).inter_right hs).image_of_continuousOn
      ((pt_cont i).mono inter_subset_left)).isClosed, ?_⟩
  ext z
  constructor
  · rintro ⟨hz, ht⟩
    exact ⟨⟨_, ⟨ball_subset_closedBall ((chart i).map_target ht), hz⟩,
      (chart i).right_inv ht⟩, ht⟩
  · rintro ⟨⟨v, ⟨hv, hS⟩, rfl⟩, ht⟩
    have hv' : v ∈ ball 0 1 := by
      rcases (mem_closedBall.mp hv).lt_or_eq with h | h
      · exact h
      obtain ⟨m, hm, j, w, hw, he⟩ := boundary i v h
      obtain ⟨u, hu, hu'⟩ := (show chart i v ∈ pt i '' ball 0 1 from ht)
      have he' := same j i hw hu (he.trans hu'.symm)
      exact (hm.ne (congrArg Sigma.fst he')).elim
    exact ⟨by simpa only [mem_preimage, (chart i).left_inv hv'] using hS, ht⟩

/-- Suspend every cell of the base, adjoining two vertices. -/
@[instance_reducible] private def cells : CWComplex (univ : Set (CWSuspension X)) := by
  letI := CWComplexes.cw_compact_finiteCells (X := X)
  refine CWComplex.mkFinite _ (Cell X) (fun _ i ↦ chart i) ?_ ?_ (fun _ _ ↦ rfl)
    (fun _ i ↦ pt_cont i) (fun _ i ↦ chart_symm i) ?_ ?_ ?_
  · obtain ⟨N,hN⟩ := Filter.eventually_atTop.mp
      (CWComplex.FiniteDimensional.eventually_isEmpty_cell (D := ∅) (C := (univ : Set X)))
    refine Filter.eventually_atTop.mpr ⟨N+1, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ n => exact hN n (by omega)
  · intro n
    cases n with
    | zero => exact inferInstanceAs (_root_.Finite (ULift.{u} Bool))
    | succ n => exact CWComplex.FiniteType.finite_cell (D := ∅) (C := (univ : Set X)) n
  · rintro ⟨n,i⟩ _ ⟨m,j⟩ _ hn
    apply disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    exact hn (same i j hv hw he.symm)
  · intro n i v hv
    obtain ⟨m,hm,j,w,hw,he⟩ := boundary i v hv
    exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨j, _, ball_subset_closedBall hw, he⟩⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨⟨x,t⟩,rfl⟩ := onto z
    obtain ⟨n,i,w,hw,rfl⟩ := mem_iUnion₂.mp
      (show x ∈ ⋃ n, ⋃ j : cell (univ : Set X) n, openCell n j by
        rw [CWComplex.iUnion_openCell_eq_complex]; trivial)
    let r : ℝ := 2 * t - 1
    have hr : -1 ≤ r ∧ r ≤ 1 := by
      unfold r
      constructor <;> linarith [t.prop.1,t.prop.2]
    refine mem_iUnion₂.mpr ⟨n+1,i,Fin.cons r w,?_,?_⟩
    · rw [closed_cube,Fin.cons_zero,Fin.tail_cons]
      exact ⟨hr,ball_subset_closedBall hw⟩
    · change pt (X := X) (n := n+1) i (Fin.cons r w) = _
      have h : level r = t := Subtype.ext (by rw [level_val hr]; unfold r; ring)
      simp only [pt, Fin.tail_cons, Fin.cons_zero, h]

theorem cw : CWComplexSpace (CWSuspension X) := ⟨inferInstance, ⟨cells⟩⟩

end TopologyByExample.CWSuspension
