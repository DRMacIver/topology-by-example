/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Theorems.CWCellEuler

/-!
# The square cell structure on the Klein bottle

The half-open square indexes the four open cells. Each boundary point has a
representative in a lower-dimensional open cell. Compactness of the closed
parameter cubes then gives continuity of the inverse characteristic maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Metric

namespace TopologyByExample.CWKleinBottle

/-- The vertex, horizontal and vertical edges, and the face of the square. -/
inductive Cell : ℕ → Type
  | vertex : Cell 0
  | horizontal : Cell 1
  | vertical : Cell 1
  | face : Cell 2

open Cell

private def kind : (Σ n, Cell n) → Fin 4
  | ⟨_, vertex⟩ => 0
  | ⟨_, horizontal⟩ => 1
  | ⟨_, vertical⟩ => 2
  | ⟨_, face⟩ => 3

instance : Finite (Σ n, Cell n) := Finite.of_injective kind (by
  rintro ⟨n, i⟩ ⟨m, j⟩ he
  cases i <;> cases j <;> simp [kind] at he ⊢)

instance (n : ℕ) : Finite (Cell n) :=
  Finite.of_injective (Sigma.mk n : Cell n → Σ m, Cell m) sigma_mk_injective

private def point : {n : ℕ} → Cell n → (Fin n → ℝ) → ℝ × ℝ
  | _, vertex, _ => (-1,-1)
  | _, horizontal, v => (v 0,-1)
  | _, vertical, v => (-1,v 0)
  | _, face, v => (v 0,v 1)

variable {n m : ℕ}

private lemma in_ball (v : Fin n → ℝ) :
    v ∈ ball 0 1 ↔ ∀ i, -1 < v i ∧ v i < 1 := by
  simp only [mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one, Real.norm_eq_abs, abs_lt]

private lemma point_mem (i : Cell n) {v : Fin n → ℝ} (h : v ∈ ball 0 1) :
    point i v ∈ Ico (-1 : ℝ) 1 ×ˢ Ico (-1 : ℝ) 1 := by
  have hv (j : Fin n) : v j ∈ Ico (-1 : ℝ) 1 :=
    ⟨((in_ball v).mp h j).1.le, ((in_ball v).mp h j).2⟩
  have hu : (-1 : ℝ) ∈ Ico (-1 : ℝ) 1 := by norm_num
  cases i with
  | vertex => exact ⟨hu, hu⟩
  | horizontal => exact ⟨hv _, hu⟩
  | vertical => exact ⟨hu, hv _⟩
  | face => exact ⟨hv _, hv _⟩

private lemma same_cell (i : Cell n) (j : Cell m) {v : Fin n → ℝ} {w : Fin m → ℝ}
    (hv : v ∈ ball 0 1) (hw : w ∈ ball 0 1) (he : q (point i v) = q (point j w)) :
    (⟨n,i⟩ : Σ l, Cell l) = ⟨m,j⟩ := by
  have h := square_inj (point_mem i hv) (point_mem j hw) he
  have hv' (k) := ((in_ball v).mp hv k).1.ne
  have hw' (k) := ((in_ball w).mp hw k).1.ne
  cases i <;> cases j <;> first | rfl | simp only [point, Prod.mk.injEq] at h; grind

private lemma point_inj (i : Cell n) : InjOn (q ∘ point i) (ball 0 1) := by
  intro v hv w hw h
  have he := square_inj (point_mem i hv) (point_mem i hw) h
  cases i with
  | vertex => exact Subsingleton.elim _ _
  | horizontal => funext k; fin_cases k; exact congrArg Prod.fst he
  | vertical => funext k; fin_cases k; exact congrArg Prod.snd he
  | face =>
    funext k
    fin_cases k
    · exact congrArg Prod.fst he
    · exact congrArg Prod.snd he

private def chart (i : Cell n) : PartialEquiv (Fin n → ℝ) CWKleinBottle :=
  (point_inj i).toPartialEquiv _ _

private lemma chart_cont (i : Cell n) : Continuous (chart i) := by
  change Continuous (q ∘ point i)
  apply q_cont.comp
  change Continuous fun v ↦ point i v
  cases i <;> simp only [point] <;> fun_prop

private def Lower (n : ℕ) (z : CWKleinBottle) : Prop :=
  ∃ m < n, ∃ (j : Cell m) (w : Fin m → ℝ), w ∈ ball 0 1 ∧ q (point j w) = z

private lemma edge_lower (i : Cell 1) {x : ℝ} (hx : x ∈ Icc (-1 : ℝ) 1) :
    Lower 2 (q (point i (fun _ ↦ x))) := by
  rcases hx.1.eq_or_lt with he | ha
  · subst x
    exact ⟨0, by decide, vertex, 0, mem_ball_self zero_lt_one, by cases i <;> rfl⟩
  rcases hx.2.eq_or_lt with he | hb
  · subst x
    refine ⟨0, by decide, vertex, 0, mem_ball_self zero_lt_one, ?_⟩
    cases i with
    | horizontal => exact (q_horizontal _).symm
    | vertical => simp [point, q_vertical, q_horizontal]
  exact ⟨1, by decide, i, _, (in_ball _).mpr fun _ ↦ ⟨ha,hb⟩, rfl⟩

private lemma edge_sphere {v : Fin 1 → ℝ} (h : v ∈ sphere 0 1) : v 0 = -1 ∨ v 0 = 1 := by
  rw [mem_sphere, dist_zero_right] at h
  have hh := (pi_norm_le_iff_of_nonneg (show (0 : ℝ) ≤ 1 by norm_num)).mp h.le 0
  have hn : ¬ v ∈ ball 0 1 := by simp [mem_ball, h]
  rw [in_ball, Fin.forall_fin_one] at hn
  rw [Real.norm_eq_abs, abs_le] at hh
  grind

private lemma boundary_lower (i : Cell n) (v : Fin n → ℝ) (h : v ∈ sphere 0 1) :
    Lower n (q (point i v)) := by
  cases i with
  | vertex =>
    have hv : v = 0 := Subsingleton.elim _ _
    rw [mem_sphere, hv, dist_self] at h
    exact (zero_ne_one h).elim
  | horizontal =>
    refine ⟨0, by decide, vertex, 0, mem_ball_self zero_lt_one, ?_⟩
    rcases edge_sphere h with he | he <;> simp [point, he, q_horizontal]
  | vertical =>
    refine ⟨0, by decide, vertex, 0, mem_ball_self zero_lt_one, ?_⟩
    rcases edge_sphere h with he | he <;> simp [point, he, q_vertical, q_horizontal]
  | face =>
    rw [mem_sphere, dist_zero_right] at h
    have hv (j : Fin 2) : v j ∈ Icc (-1 : ℝ) 1 :=
      abs_le.mp ((pi_norm_le_iff_of_nonneg zero_le_one).mp h.le j)
    have hn : ¬ v ∈ ball 0 1 := by simp [mem_ball, h]
    rw [in_ball, Fin.forall_fin_two] at hn
    have hc : v 0 = -1 ∨ v 0 = 1 ∨ v 1 = -1 ∨ v 1 = 1 := by
      have := hv 0
      have := hv 1
      simp only [mem_Icc] at *
      grind
    simp only [point]
    rcases hc with he | he | he | he
    · rw [he]; exact edge_lower vertical (hv 1)
    · rw [he, q_horizontal]; exact edge_lower vertical (hv 1)
    · rw [he]; exact edge_lower horizontal (hv 0)
    · rw [he, q_vertical]
      exact edge_lower horizontal (x := -v 0) ⟨by linarith [(hv 0).2], by linarith [(hv 0).1]⟩

private lemma chart_symm (i : Cell n) : ContinuousOn (chart i).symm (chart i).target := by
  rw [continuousOn_iff_isClosed]
  intro S hs
  refine ⟨chart i '' (closedBall 0 1 ∩ S),
    (((isCompact_closedBall _ _).inter_right hs).image (chart_cont i)).isClosed, ?_⟩
  ext z
  constructor
  · rintro ⟨hz, ht⟩
    exact ⟨⟨_, ⟨ball_subset_closedBall ((chart i).map_target ht), hz⟩,
      (chart i).right_inv ht⟩, ht⟩
  · rintro ⟨⟨v, ⟨hv, hS⟩, rfl⟩, ht⟩
    have hv' : v ∈ ball 0 1 := by
      rcases (mem_closedBall.mp hv).lt_or_eq with h | h
      · exact h
      obtain ⟨m, hm, j, w, hw, he⟩ := boundary_lower i v h
      obtain ⟨u, hu, hu'⟩ := (show chart i v ∈ (q ∘ point i) '' ball 0 1 from ht)
      have he' := same_cell j i hw hu (he.trans hu'.symm)
      exact (hm.ne (congrArg Sigma.fst he')).elim
    exact ⟨by simpa only [mem_preimage, (chart i).left_inv hv'] using hS, ht⟩

/-- The standard four-cell CW structure of the Klein bottle. -/
@[instance_reducible]
private def cw : CWComplex (univ : Set CWKleinBottle) := by
  refine CWComplex.mkFinite _ Cell (fun _ i ↦ chart i) ?_ (fun _ ↦ inferInstance)
    (fun _ _ ↦ rfl) (fun _ i ↦ (chart_cont i).continuousOn) (fun _ i ↦ chart_symm i) ?_ ?_ ?_
  · refine Filter.eventually_atTop.mpr ⟨3, fun n hn ↦ ⟨fun i ↦ ?_⟩⟩
    cases i <;> omega
  · rintro ⟨n,i⟩ _ ⟨m,j⟩ _ hn
    apply disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    exact hn (same_cell i j hv hw he.symm)
  · intro n i v hv
    obtain ⟨m, hm, j, w, hw, he⟩ := boundary_lower i v hv
    exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨j, _, ball_subset_closedBall hw, he⟩⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨⟨x,y⟩, ⟨hx,hy⟩, rfl⟩ := square_surj z
    refine mem_iUnion₂.mpr ⟨2, face, ![x,y], ?_, rfl⟩
    rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
    intro j
    rw [Real.norm_eq_abs, abs_le]
    fin_cases j
    · exact ⟨hx.1, hx.2.le⟩
    · exact ⟨hy.1, hy.2.le⟩

theorem cwComplexSpace : CWComplexSpace CWKleinBottle := ⟨inferInstance, ⟨cw⟩⟩

theorem euler : EulerCharacteristicZeroSpace CWKleinBottle := by
  let e : (Σ n, Cell n) ≃ Fin 4 :=
    { toFun := kind
      invFun := ![⟨0,vertex⟩, ⟨1,horizontal⟩, ⟨1,vertical⟩, ⟨2,face⟩]
      left_inv := by rintro ⟨n,i⟩; cases i <;> rfl
      right_inv := by intro i; fin_cases i <;> rfl }
  let : Fintype (Σ n, Cell n) := Fintype.ofEquiv _ e.symm
  have h := @CWComplexes.cw_euler_cell_count CWKleinBottle _ _ cw ‹Fintype (Σ n, Cell n)›
  have hz : (∑ c : Σ n, Cell n, (-1 : ℤ) ^ c.1) = 0 := by
    rw [← Equiv.sum_comp e.symm (fun c ↦ (-1 : ℤ) ^ c.1)]
    norm_num [Fin.sum_univ_four, e]
  change CWComplexes.HasEuler CWKleinBottle (∑ c : Σ n, Cell n, (-1 : ℤ) ^ c.1) at h
  rw [hz] at h
  exact h.euler_zero

end TopologyByExample.CWKleinBottle
