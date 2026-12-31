/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.ChoquetCharacterization
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.CWNormal

/-!
# Top cells of finite-dimensional CW complexes

Maximising the dimension of a cell meeting a closed subset gives a
relatively open piece with compact closure. Maximising over the whole
space produces a homeomorphism of infinite order unless the space is
discrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Metric

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

section Cells

variable [T2Space X] [cw : CWComplex (univ : Set X)]

private theorem top_cell [hd : FiniteDimensionalSpace X] {A : Set X} (ha : A.Nonempty) :
    ∃ d, ∃ i : cw.cell d, (A ∩ cwOpenCell d i).Nonempty ∧
      ∀ m (j : cw.cell m), (A ∩ cwOpenCell m j).Nonempty → m ≤ d := by
  let D := {m : ℕ | ∃ j : cw.cell m, (A ∩ cwOpenCell m j).Nonempty}
  obtain ⟨n, hn⟩ := hd.out
  have hb : BddAbove D := by
    refine ⟨n, fun m ⟨j, _⟩ ↦ le_of_not_gt fun h ↦ ?_⟩
    exact (cw_coveringDimLe_isEmpty_cell_gt hn h).false j
  obtain ⟨x, hx⟩ := ha
  have hcov : (⋃ k, ⋃ i : cw.cell k, cwOpenCell k i) = (univ : Set X) :=
    CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  obtain ⟨k, j, hj⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
    x ∈ ⋃ k, ⋃ i : cw.cell k, cwOpenCell k i)
  obtain ⟨i, hi⟩ := Nat.sSup_mem (show D.Nonempty from ⟨k, j, x, hx, hj⟩) hb
  exact ⟨_, i, hi, fun _ j hj ↦ le_csSup hb ⟨j, hj⟩⟩

private theorem remove_top_cell {F : Set X} (hf : IsClosed F) {d : ℕ} (i : cw.cell d)
    (ht : ∀ m (j : cw.cell m), (F ∩ cwOpenCell m j).Nonempty → m ≤ d) :
    IsClosed (F \ cwOpenCell d i) := by
  apply CWComplex.isClosed_of_disjoint_openCell_or_isClosed_inter_closedCell (subset_univ _)
  intro m _ j
  by_cases h : Disjoint (F \ cwOpenCell d i) (cwOpenCell m j)
  · exact Or.inl h
  obtain ⟨x, ⟨hx, hxi⟩, hxj⟩ := not_disjoint_iff.mp h
  have hmd := ht m j ⟨x, hx, hxj⟩
  have hdis : Disjoint (cwClosedCell m j) (cwOpenCell d i) := by
    apply disjoint_left.mpr
    intro y hy hyi
    rw [cwClosedCell, ← CWComplex.cellFrontier_union_openCell_eq_closedCell] at hy
    rcases hy with hy | hy
    · obtain ⟨I, hI⟩ := CWComplex.cellFrontier_subset_finite_openCell m j
      obtain ⟨k, hk, hki⟩ := mem_iUnion₂.mp (hI hy)
      obtain ⟨l, -, hyl⟩ := mem_iUnion₂.mp hki
      have he : (⟨k, l⟩ : Σ n, cw.cell n) = ⟨d, i⟩ :=
        CWComplex.eq_of_not_disjoint_openCell (not_disjoint_iff.mpr ⟨y, hyl, hyi⟩)
      exact (hk.trans_le hmd).ne (congrArg Sigma.fst he)
    have he : (⟨m, j⟩ : Σ n, cw.cell n) = ⟨d, i⟩ :=
      CWComplex.eq_of_not_disjoint_openCell (not_disjoint_iff.mpr ⟨y, hy, hyi⟩)
    exact hxi ((congrArg (fun c : Σ n, cw.cell n ↦ cwOpenCell c.1 c.2) he).subset hxj)
  right
  have he : (F \ cwOpenCell d i) ∩ cwClosedCell m j = F ∩ cwClosedCell m j :=
    Subset.antisymm (inter_subset_inter_left _ sdiff_subset)
      fun _ h ↦ ⟨⟨h.1, fun hy ↦ disjoint_left.mp hdis h.2 hy⟩, h.2⟩
  rw [he]
  exact hf.inter CWComplex.isClosed_closedCell

end Cells

/-- Every nonempty closed subset of a finite-dimensional CW complex has a
nonempty relatively open part with compact closure. -/
theorem cScattered [h : CWComplexSpace X] [FiniteDimensionalSpace X] : CScattered X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  intro F hf hn
  obtain ⟨d, i, ⟨x, hx, hxi⟩, ht⟩ := top_cell hn
  refine ⟨x, hx, _, (remove_top_cell hf i ht).isOpen_compl, fun h ↦ h.2 hxi, ?_⟩
  have hk : IsCompact (cwClosedCell d i) := CWComplex.isCompact_closedCell
  apply IsCompact.of_isClosed_subset hk isClosed_closure
  refine closure_minimal ?_ CWComplex.isClosed_closedCell
  intro y hy
  have hopen : y ∈ cwOpenCell d i := by
    by_contra hi
    exact hy.2 ⟨hy.1, hi⟩
  exact RelCWComplex.openCell_subset_closedCell (C := (univ : Set X)) (D := ∅) d i hopen

/-- Finite-dimensional CW complexes are strongly Choquet. -/
theorem stronglyChoquet [h : CWComplexSpace X] [FiniteDimensionalSpace X] :
    StronglyChoquetSpace X := by
  have : T2Space X := h.t2
  have : ParacompactSpace X := cw_paracompact
  exact cScattered.stronglyChoquet

private theorem infinite_order_on_ball [T2Space X] {d : ℕ} (hd : 0 < d) {U : Set X}
    (ho : IsOpen U) (e : ball (0 : Fin d → ℝ) 1 ≃ₜ U) :
    ¬ TorsionHomeomorphismGroup X := by
  let a : Fin d → ℝ := fun _ ↦ 1 / 4
  have ha : ‖a‖ ≤ (1 / 2 : ℝ) / 2 := by
    rw [pi_norm_le_iff_of_nonneg (by norm_num)]
    intro i
    norm_num [a]
  let ψ := euclideanBallShift a (r := 1 / 2) (by norm_num) ha
  have hs (v : Fin d → ℝ) (hv : 1 / 2 ≤ ‖v‖) : ψ v = v :=
    euclideanBallShift_eq_self a (by norm_num) ha hv
  let H := extendBallHomeo ho e ψ (by norm_num) hs
  let z : ball (0 : Fin d → ℝ) 1 := ⟨0, mem_ball_self zero_lt_one⟩
  let k : Fin d := ⟨0, hd⟩
  have hit (n : ℕ) : ∃ v : ball (0 : Fin d → ℝ) 1,
      (H : X → X)^[n] (e z).val = (e v).val ∧ ‖v.val‖ < 1 / 2 ∧ 0 ≤ v.val k ∧
        (0 < n → 0 < v.val k) := by
    induction n with
    | zero => exact ⟨z, rfl, by norm_num [z], le_rfl, fun h ↦ False.elim (Nat.lt_irrefl 0 h)⟩
    | succ n ih =>
      obtain ⟨v, hv, hv', hvk, -⟩ := ih
      have hψ : ‖ψ v.val‖ < 1 / 2 := by
        by_contra! h
        exact hv'.not_ge (ψ.injective (hs _ h) ▸ h)
      have hm : ψ v.val ∈ ball (0 : Fin d → ℝ) 1 := by
        rw [mem_ball, dist_zero_right]
        exact hψ.trans (by norm_num)
      have hpos : 0 < ψ v.val k := by
        change 0 < v.val k + max 0 (1 - ‖v.val‖ / (1 / 2)) * (1 / 4)
        have hlt : 0 < 1 - ‖v.val‖ / (1 / 2) := by linarith
        exact add_pos_of_nonneg_of_pos hvk (mul_pos (lt_max_of_lt_right hlt) (by norm_num))
      refine ⟨⟨_, hm⟩, ?_, hψ, hpos.le, fun _ ↦ hpos⟩
      rw [Function.iterate_succ_apply', hv]
      exact extendBallHomeo_apply_of_mem ho e ψ _ hs v hm
  intro h
  obtain ⟨n, hn, he⟩ := h.out H
  obtain ⟨v, hv, -, -, hpos⟩ := hit n
  rw [he] at hv
  have heq : z = v := e.injective (Subtype.ext hv)
  exact (hpos hn).ne (congrArg (fun w : ball (0 : Fin d → ℝ) 1 ↦ w.val k) heq)

/-- A finite-dimensional CW complex with torsion homeomorphism group is discrete. -/
theorem discrete_of_torsion [h : CWComplexSpace X] [FiniteDimensionalSpace X]
    [ht : TorsionHomeomorphismGroup X] : DiscreteTopology X := by
  have : T2Space X := h.t2
  obtain ⟨cw⟩ := h.cw
  let : CWComplex (univ : Set X) := cw
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨d, i, -, hmax⟩ := top_cell (show (univ : Set X).Nonempty from ⟨x, trivial⟩)
  have he (m) (hm : d < m) : IsEmpty (cw.cell m) :=
    ⟨fun j ↦ hm.not_ge (hmax m j ⟨_, mem_univ _, ⟨0, mem_ball_self zero_lt_one, rfl⟩⟩)⟩
  obtain ⟨ho, ⟨e⟩⟩ := cw_openCell_isOpen_of_maxDim he i
  by_cases hd : 0 < d
  · exact (infinite_order_on_ball hd ho e ht).elim
  have hcov : (⋃ k, ⋃ j : cw.cell k, cwOpenCell k j) = (univ : Set X) :=
    CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))
  obtain ⟨k, j, hj⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ x :
    x ∈ ⋃ k, ⋃ j : cw.cell k, cwOpenCell k j)
  have hk : k = 0 := Nat.eq_zero_of_not_pos fun h ↦
    (he k (by omega)).false j
  subst k
  have hs : (cwOpenCell 0 j).Subsingleton := by
    rintro _ ⟨u, -, rfl⟩ _ ⟨v, -, rfl⟩
    rw [Subsingleton.elim u v]
  rw [← hs.eq_singleton_of_mem hj]
  exact (cw_openCell_isOpen_of_maxDim (fun m hm ↦ he m (by omega)) j).1

end TopologyByExample.CWComplexes

end
