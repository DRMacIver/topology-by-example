/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lottery.Atomic
public import TopologyByExample.Forcing.Boolean.Label.Conditional
public import TopologyByExample.Forcing.Boolean.Label.Constant
public import TopologyByExample.Forcing.Layer014

/-!
# A binary lottery of arbitrary ground forcings

First choose an atom. Both alternatives are genuine ground forcings,
so the conditional iteration realises exactly the union of their
possible final models.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

variable {M N : CTM.{u}} (P Q : ForcingPoset M.carrier)

/-- The actual endpoint models of a forcing over the indicated ground. -/
def ForcingPoset.outcomes (P : ForcingPoset M.carrier) : Set CTM.{u} :=
  {N | ∃ G, ∃ hG : IsGeneric P G, M.extend P hG = N}

theorem ForcingPoset.outcomes_boolean :
    P.booleanPoset.outcomes = P.outcomes := by
  ext N
  exact (P.booleanEmbedding_dense.exists_generic_iff (fun K => K = N)).symm

namespace Lottery

/-- A selector with precisely two atoms. -/
def coin (M : CTM.{u}) : ForcingPoset M.carrier :=
  selector (trans omega_mem (zfNat_mem_omega 2))

theorem zero_mem (M : CTM.{u}) : zfNat 0 ∈ (coin M).P :=
  ZFSet.mem_insert_of_mem _ (zfNat_mem_iff.mpr (by decide))

theorem one_mem (M : CTM.{u}) : zfNat 1 ∈ (coin M).P :=
  ZFSet.mem_insert_of_mem _ (zfNat_mem_iff.mpr (by decide))

/-- The event of choosing the left branch. -/
def left (M : CTM.{u}) : (coin M).completion := (coin M).atCondition (zero_mem M)

theorem both (M : CTM.{u}) :
    (∃ G, ∃ hg : IsGeneric (coin M) G, hg.point (left M)) ∧
    (∃ G, ∃ hg : IsGeneric (coin M) G, ¬ hg.point (left M)) := by
  obtain ⟨G, hg, ha⟩ := exists_generic M _ (zero_mem M)
  obtain ⟨H, hh, hb⟩ := exists_generic M _ (one_mem M)
  refine ⟨⟨G, hg, (hg.point_atCondition _).mpr ha⟩, H, hh, fun hp => ?_⟩
  exact zfNat_zero_ne_zfNat_one (unique _ hh (zfNat_mem_iff.mpr (by decide))
    (zfNat_mem_iff.mpr (by decide)) ((hh.point_atCondition (zero_mem M)).mp hp) hb)

/-- A ground forcing as a named option of the lottery. -/
def option (P : ForcingPoset M.carrier) : ForcedPosetData M (coin M) :=
  (BooleanStage.constant (coin M) P).name

theorem after_option {G} (hg : IsGeneric (coin M) G) (φ : CTM.{u} → Prop) :
    (option P).after hg φ ↔ ∀ H (hh : IsGeneric P H), φ (M.extend P hh) := by
  rw [ForcedPosetData.after, option, BooleanStage.name_eval, BooleanStage.eval_constant]
  have eq {W : CTM.{u}} (hs : M.carrier ⊆ W.carrier) (he : W = M) :
      (∀ H (hh : IsGeneric (P.over hs) H), φ (W.extend _ hh)) ↔
        ∀ H (hh : IsGeneric P H), φ (M.extend P hh) := by
    subst W
    rfl
  exact eq _ (extend_selector _ hg)

/-- Use the named Boolean choice between constant iterands. -/
def sum : ForcingPoset M.carrier :=
  twoStepPoset M (coin M) (ForcedPosetData.branch (left M) (option P) (option Q))

theorem forall_sum_iff (φ : CTM.{u} → Prop) :
    (∀ G (hg : IsGeneric (sum P Q) G), φ (M.extend _ hg)) ↔
      (∀ G (hg : IsGeneric P G), φ (M.extend _ hg)) ∧
        ∀ H (hh : IsGeneric Q H), φ (M.extend _ hh) := by
  refine (ForcedPosetData.forall_branch_iff (left M) (option P) (option Q)
    (fun _ _ => φ)).trans ?_
  constructor
  · intro h
    obtain ⟨⟨G, hg, ha⟩, H, hh, hb⟩ := both M
    exact ⟨(after_option P hg φ).mp ((h G hg).1 ha), (after_option Q hh φ).mp ((h H hh).2 hb)⟩
  · rintro ⟨h, k⟩ G hg
    exact ⟨fun _ => (after_option P hg φ).mpr h, fun _ => (after_option Q hg φ).mpr k⟩

theorem outcomes_sum : (sum P Q).outcomes = P.outcomes ∪ Q.outcomes := by
  ext N
  apply not_iff_not.mp
  simpa only [ForcingPoset.outcomes, Set.mem_ofPred_eq, Set.mem_union, not_exists, not_or]
    using forall_sum_iff P Q (fun W => ¬ W = N)

end Lottery

end TopologyByExample.Forcing
