/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Checks
public import TopologyByExample.Forcing.Boolean.Label.Graph
public import TopologyByExample.Forcing.Iteration.FiniteSupport.BooleanStage
public import TopologyByExample.Forcing.Poset.Density
import TopologyByExample.Forcing.Boolean.Total.Enumeration
import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic

/-!
# Density at a finite-support successor

In the two-step poset the last coordinate can be a mixed name. In the actual
finite-support order it must be a label. Refine each member of a small dense set
to a check pair, choosing the refinements in the ground, and append the labels
to their prefixes. This works even if no small ground family of labels is dense
in every evaluation.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FSFrame

open TransitiveModel

variable {M : CTM.{u}} (I : FSFrame M.carrier) {book β κ μ : ZFSet.{u}}
  (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book) (hβ : β ∈ I.L)
  (hδ : insert β β ∈ insert I.L I.L)

/-- The last value belongs to the frame, including the default for an omitted coordinate. -/
theorem last_mem (hδ : insert β β ∈ insert I.L I.L) {q : ZFSet.{u}}
    (hq : q ∈ I.conds (insert β β)) :
    apply q β ∈ I.W := by
  by_cases hd : β ∈ dom q
  · exact I.apply_mem_aleph1 hδ hq hd
  · rw [apply_eq_empty_of_notMem_dom hd]
    exact I.zero

/-- A condition with an explicit last coordinate refines an arbitrary successor
condition exactly when the corresponding check pairs compare in the two-step
order. An omitted last coordinate on the right is read as the top label. -/
theorem insert_le_iff_twoStep {p q x : ZFSet.{u}} (hp : p ∈ I.conds β)
    (hq : q ∈ I.conds (insert β β)) (hx : x ∈ I.W) :
    (I.poset book hb hbf (insert β β) hδ).Le (insert (ZFSet.pair β x) p) q ↔
      (twoStepPoset M (I.before hb hbf hβ) (I.booleanStage hb hbf hβ).name).Le
        (ZFSet.pair p (check ∅ x)) (ZFSet.pair (restrict q β) (check ∅ (apply q β))) := by
  let P := I.before hb hbf hβ
  let B := I.booleanStage hb hbf hβ
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  have hδM := I.stage_mem hδ
  have hsub : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hq' := I.restrict_mem_conds hδM (I.stage_mem hβ') hsub hq
  have hy := I.last_mem hδ hq
  obtain ⟨hw, hr, hle⟩ := I.insert_spec (book := book) hβ hp hx
  have he : apply (insert (ZFSet.pair β x) p) β = x :=
    apply_eq_of_mem ((I.mem_conds hδM).mp hw).2.2.1 (ZFSet.mem_insert _ _)
  have ht : ZFSet.pair p (ZFSet.pair x (apply q β)) ∈ B.table ↔
      (I.Good β (I.le book β) (apply book β) →
        FSNameMem (I.conds β) (I.le book β) (apply book β) p x (apply q β)) :=
    (B.entry hp ⟨x, hx⟩ ⟨apply q β, hy⟩).trans
      (I.mem_stageValue hb hbf hβ hp ⟨x, hx⟩ ⟨apply q β, hy⟩)
  refine Iff.trans ?_ (B.check_le_iff hp hq' hx hy).symm
  rw [B.le_iff, ht]
  constructor
  · intro h
    have hrq := I.iter_le_restrict (book := book) hδ hβ' hsub h
    rw [hr] at hrq
    refine ⟨hrq, hx, hy, fun hg ↦ ?_⟩
    by_cases hd : β ∈ dom q
    · have htest := ((I.mem_le_iff (book := book) (I.stage_subset hδ) hδM).mp h).2.2.2 β hd hg
      rwa [hr, he] at htest
    · rw [apply_eq_empty_of_notMem_dom hd]
      exact fsNameMem_of_le (fun _ _ _ a b ↦ P.le_trans a b) (P.le_one p hp)
        ((I.good_preorder hg).2.1 x hx)
  · exact fun h ↦ hle q hq h.1 fun hg _ ↦ h.2.2.2 hg

/-- Transfer a ground density bound back from the two-step order. The selector
runs over the given dense set, so deciding a label costs no extra factor. -/
theorem density_succ_of_twoStep (hμ : μ ∈ M.carrier)
    (hd : (twoStepPoset M (I.before hb hbf hβ)
      (I.booleanStage hb hbf hβ).name).HasDenseSubset μ) :
    (I.poset book hb hbf (insert β β) hδ).HasDenseSubset μ := by
  let P := I.before hb hbf hβ
  let B := I.booleanStage hb hbf hβ
  let T := twoStepPoset M P B.name
  let S := I.poset book hb hbf (insert β β) hδ
  let R (s w : ZFSet.{u}) := ∃ p ∈ P.P, ∃ x ∈ I.W,
    w = insert (ZFSet.pair β x) p ∧ T.Le (apply B.checkGraph (ZFSet.pair p x)) s
  have hβM := trans I.L_mem hβ
  have hr : Definable2 M.carrier R := by
    unfold Definable2 R
    exact .bex' (.const P.P_mem) (.bex' (.const I.W_mem) (.and
      (.eq' (.var 3) (.insert (.pair (.const hβM) (.var 0)) (.var 1)))
      ((definable_le T).app (.apply (.const B.checkGraph_mem) (.pair (.var 1) (.var 0)))
        (.var 2))))
  obtain ⟨D, hD, hsub, hden, hi⟩ := hd
  refine S.hasDenseSubset_of_selector hD hμ hi hr ?_ ?_
  · intro s hs
    obtain ⟨p, hp, x, hx, h⟩ := B.exists_check_le (hsub hs)
    exact ⟨_, (I.insert_spec (book := book) hβ hp hx).1, p, hp, x, hx, rfl,
      by rwa [B.checkGraph_apply hp hx]⟩
  · intro q hq
    have hq' := I.restrict_mem_conds (I.stage_mem hδ) hβM
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hq
    obtain ⟨s, hs, hle⟩ := hden _ (B.pair_check hq' (I.last_mem hδ hq))
    refine ⟨s, hs, ?_⟩
    rintro _ _ ⟨p, hp, x, hx, rfl, h⟩
    rw [B.checkGraph_apply hp hx] at h
    exact (I.insert_le_iff_twoStep hb hbf hβ hδ hp hq hx).mpr (h.trans hle)

/-- The density hypothesis at a coordinate. It concerns every evaluation of a
used name, and the dense set and its injection may depend on the generic. -/
def StageDensity (κ : ZFSet.{u}) (hβ : β ∈ I.L) : Prop :=
  ∀ (hg : I.Good β (I.le book β) (apply book β)) (G : Set ZFSet.{u})
    (hG : IsGeneric (I.before hb hbf hβ) G),
    (I.stagePoset hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ)
      hg hG).HasDenseSubset κ

/-- Multiply the density bounds in the ground, with no bound on the size of the
label set. The ground index need only be nonempty, even at an unused coordinate. -/
theorem density_succ (hμ : μ ∈ M.carrier) (hκ : κ ∈ M.carrier) (hne : κ.Nonempty)
    (ih : (I.before hb hbf hβ).HasDenseSubset μ) (hs : I.StageDensity hb hbf κ hβ) :
    (I.poset book hb hbf (insert β β) hδ).HasDenseSubset (ZFSet.prod μ κ) := by
  let B := I.booleanStage hb hbf hβ
  obtain ⟨D, hD, hsub, hd, hi⟩ := ih
  refine I.density_succ_of_twoStep hb hbf hβ hδ (prod_mem hμ hκ)
    (B.name.twoStep_dense_bound_of_size hκ ?_ hD hsub hd hμ hi)
  intro G hG
  rw [B.name_eval]
  by_cases hg : I.Good β (I.le book β) (apply book β)
  · rw [I.booleanStage_eval hb hbf hβ hG hg]
    exact hs hg G hG
  · obtain ⟨i, hi⟩ := hne
    refine (B.eval hG).hasDenseSubset_of_le_all (subset_genericExtension _ hG.one_mem hκ)
      hi (B.eval hG).one_mem_P fun y hy ↦ ?_
    exact (B.eval_le hG 0 ⟨y, hy⟩).mpr
      ((I.point_stageValue hb hbf hβ hG 0 ⟨y, hy⟩).mpr fun h ↦ (hg h).elim)

end TopologyByExample.Forcing.FSFrame
