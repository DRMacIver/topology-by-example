/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.PrefixSuccessful

/-!
# Projecting successful extensions to a successor stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreeIterPrefix

variable [TreeIteration.{u}]

open TreeIterLocal

variable {M : CTM.{u}} {β δ η ξ p q r s t A f D : ZFSet.{u}}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hδ : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hη : η ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {n : ℕ} {E L : Finset ZFSet.{u}}

/-- Membership in the success set. -/
theorem mem_successful :
    q ∈ successful M hδ hβ n E p D ↔
      q ∈ (csIterPoset M (TreeIteration.spec M) hβ).P ∧
      (csIterPoset M (TreeIteration.spec M) hβ).Le q p ∧ Success hδ D q ∧ Protect M n E q p := by
  simp only [successful, ZFSet.mem_sep]

/-- Apply one-colour narrowing to a maximal antichain of projections and assign an
internal family of successful continuations to the countable subfamily it selects. -/
theorem Goal.narrow (H : Goal M hδ hβ n L p D)
    (hξ : ξ ∈ aleph2In M.carrier) (hξp : ξ ∈ dom p)
    (hηβ : insert ξ ξ ⊆ β) (hE : ∀ ζ ∈ E, ζ ∈ dom p)
    (hdense : ∀ s, (succPoset M hξ).Le s (restrict p (insert ξ ξ)) →
      ∃ u ∈ successful M hδ hβ n E p D, (succPoset M hξ).Le (restrict u (insert ξ ξ)) s) :
    ∃ t A f, TreeIterMix.Data M (succ_mem M hξ) hβ p t A f ∧
      TreeIterKeep M hξ (zfNat n) t (restrict p (insert ξ ξ)) ∧
      ∀ a ∈ A, Success hδ D (apply f a) ∧ Protect M n E (apply f a) p := by
  let S := TreeIteration.spec M
  let η := insert ξ ξ
  let P := succPoset M hξ
  let B := csIterPoset M S hβ
  let U := successful M hδ hβ n E p D
  let W := ZFSet.sep (fun a => ∃ u ∈ U, a = restrict u η) P.P
  have hU := H.successful_mem hE
  have ht := M.model.trans
  have hn := TransitiveModel.nonempty (M := M.carrier)
  have hηM := csIter_mem_M S (succ_mem M hξ)
  have hW : W ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const ht hU
      ((Delta0Pred.isRestrict ht hn 1 0 2).spec hηM).toDefinable).of_iff fun _ _ => Iff.rfl)
    P.P_mem
  obtain ⟨A, hAI, hAW, hmax⟩ := exists_max_antichain_in_subset P hW ZFSet.sep_subset
  obtain ⟨hA, ha⟩ := (mem_antichainsIn P).mp hAI
  have hpred : IsPredenseBelow P A (restrict p η) := by
    intro s hs
    obtain ⟨u, hu, hle⟩ := hdense s hs
    have hw : restrict u η ∈ W := ZFSet.mem_sep.mpr ⟨hle.mem_left, u, hu, rfl⟩
    obtain ⟨a, ha, w, hwP, hwu, hwa⟩ := hmax _ hw
    exact ⟨a, ha, w, hwP, hwu.trans hle, hwa⟩
  have hdp : ξ ∈ dom (restrict p η) := by
    rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hξp, ZFSet.mem_insert _ _⟩
  have hda (a) (haA : a ∈ A) : ξ ∈ dom a := by
    obtain ⟨_, u, hu, rfl⟩ := ZFSet.mem_sep.mp (hAW haA)
    have hle : B.Le u p := (mem_successful.mp hu).2.1
    exact ((csIterPoset_le_iff S (succ_mem M hξ)).mp
      (csIter_le_restrict S (succ_mem M hξ) hβ hle)).2.2.1 hdp
  have hrp := (csIter_le_restrict S (succ_mem M hξ) hβ (.refl H.mem)).mem_left
  obtain ⟨t, htr, htk, C, hC, hc, hCA, hpredC, _⟩ :=
    narrow_successor hrp hdp hA ha hda hpred n (fun _ : Unit => A)
      (fun _ => hA) (fun _ _ h => h) (fun _ h => ⟨(), h⟩)
  have haC : P.IsAntichain C := ⟨fun _ h => ha.1 (hCA h), fun a h b h' =>
    ha.2 a (hCA h) b (hCA h')⟩
  have hrel : Definable2 M.carrier (fun a u => a = restrict u η) :=
    ((Delta0Pred.isRestrict ht hn 2 0 1).spec hηM).toDefinable
  obtain ⟨f, hf, hfunc, hall⟩ := Singular.select_rel hC hU hrel
    (fun _ h => (ZFSet.mem_sep.mp (hAW (hCA h))).2)
  have hfB : ZFSet.IsFunc C B.P f := by
    refine ⟨fun z hz => ?_, hfunc.2⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfunc.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_successful.mp hy).1⟩
  have hres (a) (ha : a ∈ C) : restrict (apply f a) η = a :=
    (hall _ _ (pair_apply_mem (isFunction_of_isFunc hfunc)
      ((dom_eq_of_isFunc hfunc).symm ▸ ha))).symm
  have hu (a) (ha : a ∈ C) := (mem_successful.mp (apply_mem_codomain hfunc ha)).2
  exact ⟨t, C, f, .of_countable hηβ H.mem htr hC hc haC hpredC hf hfB hres
    (fun a h => (hu a h).1), htk, fun a h => (hu a h).2⟩

end TopologyByExample.Forcing.TreeIterPrefix
