/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.SuspensionBasic

/-!
# Suspensions of compact CW complexes

The two poles give the zero-cells. Each open cell of the base times the open interval
gives a cell of the next dimension. In the maximum norm on the characteristic cubes, the
first coordinate is the height and the remaining coordinates parametrize the base cell.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Topology Filter Function Metric

namespace TopologyByExample.Suspension

universe u

local notation "J" => Icc (-1 : ℝ) 1

private def clip : ℝ → J := projIcc (-1) 1 (by norm_num)

private theorem clip_val {s : ℝ} (hs : s ∈ Icc (-1 : ℝ) 1) : (clip s : ℝ) = s := by
  rw [clip, projIcc_of_mem _ hs]

private theorem clip_coe (s : J) : clip s = s := Subtype.ext (clip_val s.property)

private theorem ball_iff {n : ℕ} {v : Fin (n + 1) → ℝ} :
    v ∈ ball 0 1 ↔ (-1 < v 0 ∧ v 0 < 1) ∧ Fin.tail v ∈ ball 0 1 := by
  simp only [mem_ball_zero_iff, pi_norm_lt_iff zero_lt_one, Fin.forall_fin_succ,
    Real.norm_eq_abs, abs_lt, Fin.tail]

private theorem closed_iff {n : ℕ} {v : Fin (n + 1) → ℝ} :
    v ∈ closedBall 0 1 ↔ v 0 ∈ Icc (-1 : ℝ) 1 ∧ Fin.tail v ∈ closedBall 0 1 := by
  simp only [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one,
    Fin.forall_fin_succ, Real.norm_eq_abs, abs_le, Fin.tail, mem_Icc]

private theorem tail_sphere {n : ℕ} {v : Fin (n + 1) → ℝ} (hv : v ∈ sphere 0 1)
    (hl : v 0 ≠ -1) (hr : v 0 ≠ 1) : Fin.tail v ∈ sphere 0 1 := by
  obtain ⟨h, ht⟩ := closed_iff.mp (sphere_subset_closedBall hv)
  rw [mem_sphere]
  apply le_antisymm (mem_closedBall.mp ht)
  by_contra! hlt
  have hmem := (ball_iff (v := v)).mpr ⟨⟨lt_of_le_of_ne h.1 hl.symm, lt_of_le_of_ne h.2 hr⟩, hlt⟩
  exact (mem_ball.mp hmem).ne (mem_sphere.mp hv)

variable {X : Type u} [TopologicalSpace X]

private theorem interior {n : ℕ} {v : Fin (n + 1) → ℝ} (hv : v ∈ ball 0 1) :
    (clip (v 0) : ℝ) ≠ -1 ∧ (clip (v 0) : ℝ) ≠ 1 := by
  rw [clip_val (closed_iff.mp (ball_subset_closedBall hv)).1]
  exact ⟨(ball_iff.mp hv).1.1.ne', (ball_iff.mp hv).1.2.ne⟩

omit [TopologicalSpace X] in
private theorem height_lt {z : Suspension X} (hz : z ∈ cap 1 ∩ cap (-1)) :
    -1 < (height z : ℝ) ∧ (height z : ℝ) < 1 := by
  obtain ⟨hl, hr⟩ := mem_inter.mp hz
  exact ⟨lt_of_le_of_ne (height z).property.1 hl.symm,
    lt_of_le_of_ne (height z).property.2 hr⟩

variable (c : CWComplex (univ : Set X))

private def prism (n : ℕ) (i : c.cell n) : PartialEquiv (Fin (n + 1) → ℝ) (Suspension X) where
  toFun v := mk (c.map n i (Fin.tail v), clip (v 0))
  invFun z := Fin.cons (height z : ℝ) ((c.map n i).symm (base z))
  source := ball 0 1
  target := {z | z ∈ cap 1 ∩ cap (-1) ∧ base z ∈ (c.map n i).target}
  map_source' v hv := by
    refine ⟨mem_inter.mpr (interior hv), ?_⟩
    rw [base_mk _ (interior hv).1 (interior hv).2]
    exact (c.map n i).map_source (by rw [c.source_eq]; exact (ball_iff.mp hv).2)
  map_target' z hz := by
    rw [ball_iff, Fin.cons_zero, Fin.tail_cons]
    exact ⟨height_lt hz.1, c.source_eq n i ▸ (c.map n i).map_target hz.2⟩
  left_inv' v hv := by
    have ht : Fin.tail v ∈ (c.map n i).source := by rw [c.source_eq]; exact (ball_iff.mp hv).2
    rw [base_mk _ (interior hv).1 (interior hv).2, height_mk]
    simp only [clip_val (closed_iff.mp (ball_subset_closedBall hv)).1, (c.map n i).left_inv ht,
      Fin.cons_self_tail]
  right_inv' z hz := by
    rw [Fin.tail_cons, Fin.cons_zero, clip_coe, (c.map n i).right_inv hz.2, mk_base_height]

private theorem prism_continuous (n : ℕ) (i : c.cell n) :
    ContinuousOn (prism c n i) (closedBall 0 1) := by
  have ht : Continuous (Fin.tail : (Fin (n + 1) → ℝ) → (Fin n → ℝ)) :=
    continuous_pi fun j ↦ continuous_apply j.succ
  exact continuous_mk.comp_continuousOn
    (((c.continuousOn n i).comp ht.continuousOn (fun _ h ↦ (closed_iff.mp h).2)).prodMk
      (continuous_projIcc.comp (continuous_apply 0)).continuousOn)

private theorem prism_continuous_symm (n : ℕ) (i : c.cell n) :
    ContinuousOn (prism c n i).symm (prism c n i).target := by
  have ht : ContinuousOn (fun z ↦ (c.map n i).symm (base z)) (prism c n i).target :=
    (c.continuousOn_symm n i).comp (continuousOn_base.mono fun _ h ↦ h.1) (fun _ h ↦ h.2)
  rw [continuousOn_pi, Fin.forall_fin_succ]
  constructor
  · exact (continuous_subtypeVal.comp continuous_height).continuousOn
  · intro j
    simpa only [prism, PartialEquiv.coe_symm_mk, Fin.cons_succ, comp_def] using
      (continuous_apply j).comp_continuousOn ht

private def level (b : Bool) : J := if b then ⟨1, by norm_num⟩ else ⟨-1, by norm_num⟩

private def vertex (x : X) (b : Bool) : PartialEquiv (Fin 0 → ℝ) (Suspension X) where
  toFun _ := mk (x, level b)
  invFun _ := 0
  source := ball 0 1
  target := {mk (x, level b)}
  map_source' _ _ := rfl
  map_target' _ _ := mem_ball_self zero_lt_one
  left_inv' _ _ := Subsingleton.elim _ _
  right_inv' _ h := h.symm

private def cell : ℕ → Type u
  | 0 => ULift.{u} Bool
  | n + 1 => c.cell n

private def chart (x : X) : (n : ℕ) → cell c n → PartialEquiv (Fin n → ℝ) (Suspension X)
  | 0, b => vertex x b.down
  | n + 1, i => prism c n i

private theorem prism_target {n : ℕ} {i : c.cell n} {z : Suspension X}
    (hz : z ∈ prism c n i '' ball 0 1) :
    z ∈ cap 1 ∩ cap (-1) ∧ base z ∈ c.map n i '' ball 0 1 := by
  obtain ⟨v, hv, rfl⟩ := hz
  have ht := (prism c n i).map_source hv
  refine ⟨ht.1, ?_⟩
  rw [← c.source_eq n i, (c.map n i).image_source_eq_target]
  exact ht.2

omit [TopologicalSpace X] in
private theorem no_pole {x : X} {b : Bool} :
    mk (x, level b) ∉ cap 1 ∩ cap (-1) := by
  rw [mem_inter]
  cases b <;> simp [level]

private theorem disjoint_cells (x : X) :
    (univ : Set (Σ n, cell c n)).PairwiseDisjoint
      (fun ni ↦ chart c x ni.1 ni.2 '' ball 0 1) := by
  rintro ⟨n, i⟩ hn ⟨m, j⟩ hm hne
  clear hn hm
  apply disjoint_left.mpr
  intro z hz hw
  cases n <;> cases m
  · obtain ⟨v, _, rfl⟩ := hz
    obtain ⟨w, _, he⟩ := hw
    apply hne
    change ULift Bool at i j
    have hlevel : level j.down = level i.down := congrArg height he
    have h : j.down = i.down := by
      cases hi : i.down <;> cases hj : j.down <;>
        simp [hi, hj, level, Subtype.ext_iff] at hlevel ⊢ <;> norm_num at hlevel
    rw [show i = j from ULift.ext h.symm]
  · obtain ⟨v, _, rfl⟩ := hz
    exact no_pole (prism_target c (i := j) hw).1
  · obtain ⟨v, _, rfl⟩ := hw
    exact no_pole (prism_target c (i := i) hz).1
  · rename_i n m
    have hbase : (⟨n, i⟩ : Σ n, c.cell n) ≠ ⟨m, j⟩ := by
      intro e
      apply hne
      exact congrArg (fun p : Σ n, c.cell n ↦ (⟨p.1 + 1, p.2⟩ : Σ n, cell c n)) e
    exact disjoint_left.mp (c.pairwiseDisjoint' (mem_univ _) (mem_univ _) hbase)
      (prism_target c (i := i) hz).2 (prism_target c (i := j) hw).2

private theorem mem_prism {n : ℕ} {i : c.cell n} {x : X}
    (hx : x ∈ c.map n i '' closedBall 0 1) (s : J) :
    mk (x, s) ∈ prism c n i '' closedBall 0 1 := by
  obtain ⟨v, hv, rfl⟩ := hx
  refine ⟨Fin.cons (s : ℝ) v, ?_, ?_⟩
  · rw [closed_iff, Fin.cons_zero, Fin.tail_cons]
    exact ⟨s.property, hv⟩
  · simp only [prism, PartialEquiv.coe_mk, Fin.tail_cons, Fin.cons_zero, clip_coe]

private theorem boundary (x : X) (n : ℕ) (i : cell c n) :
    MapsTo (chart c x n i) (sphere 0 1)
      (⋃ (m < n) (j : cell c m), chart c x m j '' closedBall 0 1) := by
  intro v hv
  cases n with
  | zero =>
    have hv0 : v = 0 := Subsingleton.elim _ _
    rw [mem_sphere, hv0, dist_self] at hv
    exact (zero_ne_one hv).elim
  | succ n =>
    change mk (c.map n i (Fin.tail v), clip (v 0)) ∈ _
    simp only [mem_iUnion, exists_prop]
    have hclip := clip_val (closed_iff.mp (sphere_subset_closedBall hv)).1
    by_cases hl : v 0 = -1
    · refine ⟨0, Nat.succ_pos _, ULift.up false, 0, mem_closedBall_self zero_le_one, ?_⟩
      refine mk_eq_iff.mpr ⟨Subtype.ext ?_, Or.inr (Or.inl rfl)⟩
      exact (hclip.trans hl).symm
    by_cases hr : v 0 = 1
    · refine ⟨0, Nat.succ_pos _, ULift.up true, 0, mem_closedBall_self zero_le_one, ?_⟩
      refine mk_eq_iff.mpr ⟨Subtype.ext ?_, Or.inr (Or.inr rfl)⟩
      exact (hclip.trans hr).symm
    obtain ⟨K, hK⟩ := c.mapsTo' n i
    have ht := hK (tail_sphere hv hl hr)
    simp only [mem_iUnion, exists_prop] at ht
    obtain ⟨m, hmn, j, _, hmem⟩ := ht
    exact ⟨m + 1, Nat.succ_lt_succ hmn, j, mem_prism c (i := j) hmem _⟩

private theorem cover (x : X) :
    (⋃ (n : ℕ) (j : cell c n), chart c x n j '' closedBall 0 1) = univ := by
  apply eq_univ_of_forall
  intro z
  have h : base z ∈ ⋃ (n : ℕ) (j : c.cell n), c.map n j '' closedBall 0 1 := by
    rw [c.union']
    exact mem_univ _
  simp only [mem_iUnion] at h ⊢
  obtain ⟨n, j, hj⟩ := h
  exact ⟨n + 1, j, by simpa only [chart, mk_base_height] using mem_prism c (i := j) hj (height z)⟩

/-- Suspending a nonempty compact CW complex gives another CW complex, with the poles
as its two zero-cells. -/
theorem cwComplexSpace [Nonempty X] [CompactSpace X] [hX : CWComplexSpace X] :
    CWComplexSpace (Suspension X) := by
  have := hX.t2
  obtain ⟨c⟩ := hX.cw
  obtain ⟨x⟩ := ‹Nonempty X›
  have hfin := CWComplexes.cw_compact_finiteCells (hCW := c)
  refine ⟨inferInstance, ⟨CWComplex.mkFinite univ (cell c) (chart c x) ?_ ?_ ?_ ?_ ?_
    (disjoint_cells c x) (boundary c x) (cover c x)⟩⟩
  · obtain ⟨N, hN⟩ := eventually_atTop.mp hfin.eventually_isEmpty_cell
    refine eventually_atTop.mpr ⟨N + 1, fun n hn ↦ ?_⟩
    cases n with
    | zero => omega
    | succ n => exact hN n (by omega)
  · intro n
    cases n with
    | zero => exact inferInstanceAs (Finite (ULift.{u} Bool))
    | succ n => exact hfin.finite_cell n
  · intro n i
    cases n <;> rfl
  · intro n i
    cases n with
    | zero => exact continuous_const.continuousOn
    | succ n => exact prism_continuous c n i
  · intro n i
    cases n with
    | zero => exact continuous_const.continuousOn
    | succ n => exact prism_continuous_symm c n i

end TopologyByExample.Suspension
