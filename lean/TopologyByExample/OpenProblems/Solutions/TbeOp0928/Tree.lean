/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Ray

/-!
# Tree covers of the winding ray

At step n we lower the tail to the triod at height z(n + 1).
The image is a triod with an arc attached at one point. These
projections distinguish points and refine one another.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric Filter
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open TreeLike TreeLike.PeriodicPointFree

theorem tree_interval : HasTreeCovers unitInterval := by
  let G := SimpleGraph.pathGraph 2
  have he : G.Adj 0 1 := SimpleGraph.pathGraph_adj.mpr (by decide)
  let f : Realization G → unitInterval := fun x =>
    ⟨x.val 1, nonneg_of_mem_realization x.property _, le_one_of_mem_realization x.property _⟩
  have hc : Continuous f := ((continuous_apply _).comp continuous_subtypeVal).subtype_mk _
  have hs : Surjective f := fun u =>
    ⟨⟨_, segPoint_mem_realization he u.property.1 u.property.2⟩,
      Subtype.ext (segPoint_apply_right (by decide : (0 : Fin 2) ≠ 1) _)⟩
  have hi : Injective f := by
    have eq (x : Realization G) : x.val = segPoint 0 1 (f x) :=
      eq_segPoint_of_support x.property (by decide) (by intro u h k; fin_cases u <;> contradiction)
    intro x y e
    exact Subtype.ext ((eq x).trans ((congrArg (fun u : unitInterval => segPoint 0 1 u) e).trans
      (eq y).symm))
  exact hasTreeCovers_of_homeomorph
    (Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hi, hs⟩) hc)
    (hasTreeCovers_realization (SimpleGraph.isTree_pathGraph.mpr (by decide)))

private theorem tree_range {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {f : unitInterval → Y} (hf : Continuous f) (hi : Injective f) :
    HasTreeCovers (range f) :=
  hasTreeCovers_of_homeomorph
    (Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofInjective f hi) (hf.subtype_mk _))
    tree_interval

private def spoke (i : L) : unitInterval → V := fun t => arm i t

private theorem spoke_c (i : L) : Continuous (spoke i) := (arm_c i).comp continuous_subtypeVal

private theorem spoke_i (i : L) : Injective (spoke i) := by
  intro s t e
  exact Subtype.ext (by simpa [spoke, arm] using congrFun e i)

private theorem spoke_inter {i j : L} (h : i ≠ j) :
    range (spoke i) ∩ range (spoke j) = {0} := by
  ext v
  constructor
  · rintro ⟨⟨u, rfl⟩, t, e⟩
    have h0 : (0 : ℝ) = u := by simpa [spoke, arm, h] using congrFun e i
    simp [spoke, arm, ← h0]
  · rintro rfl
    exact ⟨⟨0, by simp [spoke, arm]⟩, ⟨0, by simp [spoke, arm]⟩⟩

theorem tree_fork : HasTreeCovers fork := by
  have he : fork = range (spoke 0) ∪ range (spoke 1) ∪ range (spoke 2) := by
    have hr (i : L) : arm i '' Icc 0 1 = range (spoke i) := by
      exact (range_domRestrict (s := Icc (0 : ℝ) 1) (f := arm i)).symm
    simp only [fork, hr]
    ext v
    rw [mem_iUnion]
    constructor
    · rintro ⟨i, h⟩
      fin_cases i
      · exact Or.inl (Or.inl h)
      · exact Or.inl (Or.inr h)
      · exact Or.inr h
    · rintro ((h | h) | h)
      · exact ⟨0, h⟩
      · exact ⟨1, h⟩
      · exact ⟨2, h⟩
  have hc (i) := (isCompact_range (spoke_c i)).isClosed
  have ht (i) := tree_range (spoke_c i) (spoke_i i)
  rw [he]
  apply hasTreeCovers_union ((hc 0).union (hc 1)) (hc 2) (p := 0) _
    (hasTreeCovers_union (hc 0) (hc 1) (spoke_inter (by decide)) (ht 0) (ht 1)) (ht 2)
  rw [union_inter_distrib_right, spoke_inter (by decide), spoke_inter (by decide), union_self]

private def front (r : ℝ) (u : unitInterval) : ℝ × V := (run (r * u)).val

private theorem front_c (r : ℝ) : Continuous (front r) :=
  continuous_subtypeVal.comp (run_c.comp (continuous_const.mul continuous_subtypeVal))

private theorem front_i {r : ℝ} (hr : 0 < r) : Injective (front r) := by
  intro u v e
  have hu := mul_nonneg hr.le u.property.1
  have hv := mul_nonneg hr.le v.property.1
  have he : ht (run (r * u)) = ht (run (r * v)) := congrArg Prod.fst e
  rw [run_ht hu, run_ht hv] at he
  exact Subtype.ext (mul_left_cancel₀ hr.ne' (z_anti.injOn hu hv he))

private def back (r : ℝ) (w : fork) : ℝ × V := (z r, w.val)

private theorem back_c (r : ℝ) : Continuous (back r) :=
  continuous_const.prodMk continuous_subtypeVal

private theorem tree_back (r : ℝ) : HasTreeCovers (range (back r)) := by
  let := isCompact_iff_compactSpace.mp compact_fork
  exact hasTreeCovers_of_homeomorph
    (Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofInjective (back r)
      (fun _ _ e => Subtype.ext (congrArg Prod.snd e))) ((back_c r).subtype_mk _)) tree_fork

private theorem tree_finite {r : ℝ} (hr : 0 < r) :
    HasTreeCovers ↥(range (front r) ∪ range (back r)) := by
  let := isCompact_iff_compactSpace.mp compact_fork
  refine hasTreeCovers_union (isCompact_range (front_c r)).isClosed
    (isCompact_range (back_c r)).isClosed (p := (run r).val) ?_
    (tree_range (front_c r) (front_i hr)) (tree_back r)
  ext x
  constructor
  · rintro ⟨⟨u, rfl⟩, w, e⟩
    have hu := mul_nonneg hr.le u.property.1
    have he : z r = ht (run (r * u)) := congrArg Prod.fst e
    rw [run_ht hu] at he
    rw [front, ← z_anti.injOn hr.le hu he]
    rfl
  · rintro rfl
    exact ⟨⟨1, by simp [front]⟩, ⟨⟨_, (run r).property.1.2⟩, Prod.ext (run_ht hr.le).symm rfl⟩⟩

private def cut (r : ℝ) (x : X) : ℝ × V := (max (z r) (ht x), pos x)

private theorem cut_range {r : ℝ} (hr : 0 < r) :
    range (cut r) = range (front r) ∪ range (back r) := by
  ext w
  constructor
  · rintro ⟨x, rfl⟩
    rcases le_or_gt (ht x) (z r) with h | h
    · exact Or.inr ⟨⟨_, x.property.1.2⟩, Prod.ext (max_eq_left h).symm rfl⟩
    rcases cases_X x with h0 | ⟨t, ht', rfl⟩
    · linarith [z_pos hr.le]
    have htr : t ≤ r := by
      rw [run_ht ht'] at h
      by_contra! h'
      exact (z_anti hr.le ht' h').asymm h
    refine Or.inl ⟨⟨t / r, div_nonneg ht' hr.le, (div_le_one hr).mpr htr⟩, ?_⟩
    change (run (r * (t / r))).val = _
    rw [mul_div_cancel₀ _ hr.ne']
    exact Prod.ext (max_eq_right h.le).symm rfl
  · rintro (⟨u, rfl⟩ | ⟨w, rfl⟩)
    · have hu := mul_nonneg hr.le u.property.1
      have he : r * u ≤ r := mul_le_of_le_one_right hr.le u.property.2
      refine ⟨run (r * u), Prod.ext (max_eq_right ?_) rfl⟩
      rw [run_ht hu]
      exact z_anti.antitoneOn hu hr.le he
    · exact ⟨base w w.property, Prod.ext (max_eq_left (z_pos hr.le).le) rfl⟩

theorem tree : HasTreeCovers X := by
  let r (n : ℕ) := (n : ℝ) + 1
  have rp (n : ℕ) : 0 < r n := by unfold r; positivity
  let σ (n : ℕ) : C(X, range (cut (r n))) :=
    ⟨rangeFactorization _, ((continuous_const.max ht_c).prodMk pos_c).subtype_mk _⟩
  refine hasTreeCovers_of_separating σ (fun _ => rangeFactorization_surjective) ?_ ?_ ?_
  · intro k x y e
    have he : cut (r (k + 1)) x = cut (r (k + 1)) y := congrArg Subtype.val e
    have hl := z_anti.antitoneOn (rp k).le (rp (k + 1)).le
      (by unfold r; push_cast; linarith)
    refine Subtype.ext (Prod.ext ?_ (by have e' := congrArg Prod.snd he; exact e'))
    change max (z (r k)) (ht x) = max (z (r k)) (ht y)
    simpa only [cut, ← max_assoc, max_eq_left hl] using
      congrArg (fun p => max (z (r k)) p.1) he
  · intro x y hn
    by_contra! he
    have he' (k : ℕ) : cut (r k) x = cut (r k) y := congrArg Subtype.val (he k)
    have hh {x y : X} (h : ∀ k, cut (r k) x = cut (r k) y) : ht x ≤ ht y := by
      by_contra! hxy
      have hx : 0 < ht x := lt_of_le_of_lt y.property.1.1.1 hxy
      obtain ⟨k, hk⟩ := exists_nat_gt (ht x)⁻¹
      have hlt : z (r k) < ht x := (inv_lt_comm₀ (by unfold r; positivity) hx).mpr
        (by unfold r; linarith)
      exact (lt_irrefl (ht x)) (calc
        ht x ≤ max (z (r k)) (ht x) := le_max_right ..
        _ = max (z (r k)) (ht y) := congrArg Prod.fst (h k)
        _ < ht x := max_lt hlt hxy)
    exact hn (Subtype.ext (Prod.ext (le_antisymm (hh he') (hh fun k => (he' k).symm))
      (by have e' := congrArg Prod.snd (he' 0); exact e')))
  · intro k
    rw [cut_range (rp k)]
    exact tree_finite (rp k)

instance : Nontrivial X :=
  ⟨⟨run 0, base _ (walk_mem (by norm_num : (0 : ℝ) ≤ 0)), fun e =>
    (z_pos le_rfl).ne' ((run_ht le_rfl).symm.trans (congrArg ht e))⟩⟩

theorem tree_like : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X :=
  isTreeLikeContinuum_of_hasTreeCovers tree

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
