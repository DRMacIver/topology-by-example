/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# Reflecting sections of a ground-model relation

One internal set can code all the sections of a definable relation
with a fixed finite list of argument domains. Putting this code into
an elementary submodel ensures closure under taking sections at its
parameters, even if the original definition is not absolute to H(θ).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N x T A : ZFSet.{u}}

/-- All sections of R at parameters in N belong to N. The first argument
ranges over A, the remaining arguments over the indicated domains. -/
def ClosedSections (N A : ZFSet.{u}) (domains : List ZFSet.{u})
    (R : (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∀ xs : List ZFSet.{u}, List.Forall₂ (fun x B ↦ x ∈ N ∧ x ∈ B) xs domains →
    ZFSet.sep (fun y ↦ R (envCons y (envOfList xs))) A ∈ N

/-- Precompute a code for all sections, in one ambient model. -/
theorem code_sections (ha : A ∈ V) {domains : List ZFSet.{u}} (hds : ∀ B ∈ domains, B ∈ V)
    {R : (ℕ → ZFSet.{u}) → Prop} (hr : DefinablePred V R) :
    ∃ T ∈ V, ∀ θ N, Model V θ N → T ∈ N → ClosedSections N A domains R := by
  induction domains generalizing A R with
  | nil =>
    have hd : Definable1 V (fun y ↦ R (envCons y (envOfList []))) := by
      refine ((hr.reindex (fun | 0 => 1 | _ => 0)).spec
        (TransitiveModel.empty_mem V)).of_iff fun ρ _ ↦ ?_
      apply iff_of_eq
      apply congrArg R
      funext i
      cases i <;> rfl
    refine ⟨_, TransitiveModel.sep_mem_of_definable hd ha, fun θ N _ h xs hx ↦ ?_⟩
    cases hx
    exact h
  | cons B ds ih =>
    have hb := hds B (.head _)
    have ht := TransitiveModel.trans (M := V)
    have he := TransitiveModel.nonempty (M := V)
    let F (ρ : ℕ → ZFSet.{u}) := ∃ x ∈ B, ∃ y ∈ A, ρ 0 = ZFSet.pair x y ∧
      R (envCons y (envCons x (fun i ↦ ρ (i+1))))
    have hf : DefinablePred V F := by
      refine (DefinablePred.bex_const ht hb (DefinablePred.bex_const ht ha
        ((Delta0Pred.isPair ht he 1 0 2).toDefinable.and
          (hr.reindex (fun | 0 => 0 | 1 => 1 | i+2 => i+3))))).of_iff fun ρ _ ↦ ?_
      refine exists_congr fun x ↦ and_congr_right fun _ ↦ exists_congr fun y ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      apply iff_of_eq
      apply congrArg R
      funext i
      rcases i with _ | _ | _ <;> rfl
    obtain ⟨T, ht, hc⟩ := ih (TransitiveModel.prod_mem hb ha)
      (fun X h ↦ hds X (.tail _ h)) hf
    refine ⟨_, TransitiveModel.pair_mem ha ht, fun θ N hm h xs hx ↦ ?_⟩
    obtain ⟨haN, htN⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
    cases hx with
    | @cons x _ xs _ hx hxs =>
      have hs := hm.section_mem haN (hc _ _ hm htN xs hxs) hx.1
      refine Eq.mp (congrArg (fun z ↦ z ∈ N) ?_) hs
      ext y
      rw [ZFSet.mem_sep, ZFSet.mem_sep, ZFSet.mem_sep, envOfList_cons]
      refine and_congr_right fun hy ↦ ?_
      rw [and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hx.2, hy⟩)]
      constructor
      · rintro ⟨a, _, b, _, heq, hh⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact hh
      exact fun h ↦ ⟨_, hx.2, _, hy, rfl, h⟩

end TopologyByExample.Forcing.PPointLimit
