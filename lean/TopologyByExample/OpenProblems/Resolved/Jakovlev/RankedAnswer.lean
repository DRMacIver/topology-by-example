/-
Copyright (c) 2026 Deklan Webster and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Jakovlev.RankedStep
public import TopologyByExample.OpenProblems.Resolved.Jakovlev.RankedSchedule
public import TopologyByExample.OpenProblems.Opit2Ch18To37

/-!
# A Jakovlev space of size ℵ₂ under CH

Run a ranked neighbourhood recursion in ω₂ columns. The argument of
Deklan Webster for the continuum case then applies to sets of bounded rank,
using the scheduled subset of each infinite set. Under CH this supplies the
successor case, and hence also the implication from the continuum case.

The original proof was written by Claude Opus 5.6 (Anthropic's AI model) working
under the direction of Deklan Webster. This adaptation was written by
Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LongRanked

open RankedSystem Opit2Ch18To37

theorem exists_data (S : Stage → Set Stage)
    (hr : ∀ x, S x = ∅ ∨ Reaches (col x) (S x)) :
    ∃ N : Stage → Data, (∀ x, Good S N x) ∧ ∀ x, ((N x).1 0).Countable := by
  classical
  obtain ⟨c⟩ := exists_cuts
  let P (x : Stage) (old : Iio x → Data) (e : Data) :=
    Step (S x) x old e ∧ Escapes c x e ∧ (e.1 0).Countable
  let F (x : Stage) (old : ∀ y, y < x → Data) : Data :=
    if h : ∃ e, P x (fun y ↦ old y.val y.property) e then h.choose else (fun _ ↦ ∅, 0)
  let N : Stage → Data := WellFoundedLT.fix F
  have hN (x : Stage) : N x = F x fun y _ ↦ N y := WellFoundedLT.fix_eq F x
  have hp (x : Stage) : Good S N x ∧ Escapes c x (N x) ∧ ((N x).1 0).Countable := by
    induction x using WellFoundedLT.induction with
    | ind x ih =>
      have he : ∃ e, P x (fun y ↦ N y.val) e :=
        exists_step (hr x) (fun y hy ↦ (ih y hy).1)
          (fun y hy ↦ (ih y hy).2.1) (fun y hy ↦ (ih y hy).2.2)
      have eq : N x = he.choose := (hN x).trans (dite_eq_left he)
      change P x (fun y ↦ N y.val) (N x)
      rw [eq]
      exact he.choose_spec
  exact ⟨N, fun x ↦ (hp x).1, fun x ↦ (hp x).2.2⟩

/-- Under CH a Jakovlev space can have size the successor of the continuum.
This settles the consistency direction of TBE-OP-2126. -/
theorem op2126_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    JuhaszWeissJakovlevSpaceContinuumSuccZfc := by
  obtain ⟨S, hr, hs⟩ := schedule hCH
  obtain ⟨N, hN, hc⟩ := exists_data S hr
  let _ : TopologicalSpace Stage := (sys hN).topology
  have : (sys hN).Compatible := ⟨rfl⟩
  have hu : ¬ Countable Stage := fun h ↦
    (aleph0_lt_aleph_one.trans (Order.lt_succ _)).not_ge
      (mk_stage.ge.trans (mk_le_aleph0_iff.mpr h))
  refine ⟨Stage, inferInstance, ⟨(sys hN).regularSpace fun _ x y hy ↦
    (hN x).exists_disjoint (hN y) hy, ?_, hu, fun n ↦ {x | (N x).2 = n},
    fun m n hmn ↦ disjoint_left.mpr fun _ hx hx' ↦ hmn (hx.symm.trans hx'),
    iUnion_eq_univ_iff.mpr fun x ↦ ⟨(N x).2, rfl⟩, fun n x hx ↦ ?_, fun n T hTn hT ↦ ?_⟩,
    by rw [mk_stage, hCH]⟩
  · have := t2Space hN
    infer_instance
  · refine ⟨(N x).1 0, (sys hN).isOpen 0 x, isCompact_nbhd hN x, (hN x).self 0, hc x, ?_⟩
    rintro y ⟨hy, hyx⟩
    exact mem_iUnion₂.mpr ⟨(N y).2, (((hN x).lt hy hyx).2.trans_eq hx), rfl⟩
  · obtain ⟨x, hsub, hi, hbefore⟩ := hs T hT
    have hex : ∃ y, ∀ j, ((N y).1 j ∩ S x).Infinite := by
      rcases (hN x).acc hbefore hi ⟨n, fun _ hy ↦ (hTn (hsub hy)).le⟩ with ⟨y, hy⟩ | h
      exacts [⟨y, hy⟩, ⟨x, h⟩]
    obtain ⟨y, hy⟩ := hex
    refine ⟨y, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
    obtain ⟨j, -, hj⟩ := ((sys hN).hasBasis y).mem_iff.mp hU
    obtain ⟨z, hz, hzy⟩ := (hy j).exists_notMem_finite (finite_singleton y)
    exact ⟨z, ⟨hj hz.1, hsub hz.2⟩, hzy⟩

/-- The implication in TBE-OP-3694 holds under CH because its conclusion does. -/
theorem op3694_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    JuhaszWeissJakovlevContinuumImpliesSucc :=
  fun _ ↦ op2126_of_ch hCH

end TopologyByExample.OpenProblems.Resolved.LongRanked
