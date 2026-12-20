/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module
public import Katznelson.Haar

/-! Partition the sphere into finitely many measurable cells. -/
@[expose] public section
noncomputable section
namespace Katznelson.Spacer
open MeasureTheory Finset
open scoped ENNReal

structure Cells (δ : ℝ) (k : ℕ) where
  point : Fin k → Spin
  part : Fin k → Set Spin
  meas : ∀ i, MeasurableSet (part i)
  disj : Pairwise (Function.onFun Disjoint part)
  cover : ⋃ i, part i = Set.univ
  close : ∀ i, ∀ x ∈ part i, dist (point i) x < δ

variable {δ : ℝ} {k : ℕ}

theorem cells (hδ : 0 < δ) : ∃ k, Nonempty (Cells δ k) := by
  classical
  obtain ⟨t,ht⟩ := isCompact_univ.elim_finite_subcover (fun y : Spin => Metric.ball y δ)
    (fun _ => Metric.isOpen_ball)
    (fun x _ => Set.mem_iUnion.mpr ⟨x,Metric.mem_ball_self hδ⟩)
  let e := Fintype.equivFin t
  let u (i : Fin (Fintype.card t)) := (e.symm i).val
  let B (i : Fin (Fintype.card t)) := Metric.ball (u i) δ
  refine ⟨_,⟨u,disjointed B,?_,disjoint_disjointed B,?_,?_⟩⟩
  · intro i
    rw [disjointed_apply]
    exact Metric.isOpen_ball.measurableSet.diff (by
      rw [Finset.sup_eq_iSup]
      exact MeasurableSet.iUnion (fun _ => MeasurableSet.iUnion
        (fun _ => Metric.isOpen_ball.measurableSet)))
  · rw [iUnion_disjointed]
    refine Set.eq_univ_of_forall fun x => ?_
    obtain ⟨y,hy,he⟩ := Set.mem_iUnion₂.mp (ht (Set.mem_univ x))
    exact Set.mem_iUnion.mpr ⟨e ⟨y,hy⟩,by simpa [B,u] using he⟩
  intro i x hx
  rw [dist_comm]
  exact disjointed_le B i hx

theorem massSum {ι : Type} [Fintype ι] (a : ι → Measure Spin)
    [∀ i, IsFiniteMeasure (a i)] (E : Set Spin) :
    (∑ i, a i).real E = ∑ i, (a i).real E := by
  rw [measureReal_def,sum_apply,ENNReal.toReal_sum (by intros; finiteness)]
  rfl

namespace Cells
variable (C : Cells δ k)
def partLaw (i : Fin k) := law.restrict (C.part i)
instance (i : Fin k) : IsFiniteMeasure (C.partLaw i) := by unfold partLaw; infer_instance

theorem total (E : Set Spin) : ∑ i, (C.partLaw i).real E = law.real E := by
  rw [← massSum,← Measure.sum_fintype]
  unfold partLaw
  rw [← Measure.restrict_iUnion C.disj C.meas,C.cover,Measure.restrict_univ]

end Cells

end Katznelson.Spacer
end
