/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.Elementary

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

/-- A countable elementary submodel of a sufficiently large H(θ). -/
structure Model (V : Set ZFSet.{u}) [TransitiveModel V] (θ N : ZFSet.{u}) : Prop where
  mem : θ ∈ V
  regular : IsRegularCardinalIn V θ
  large : aleph1In V ∈ θ
  elem : IsCountableElemSubmodel V N (heredCardLtIn V θ)

theorem Model.trans (h : Model V θ N) (hx : x ∈ N) : x ∈ V :=
  ((mem_heredCardLtIn h.mem h.regular.1).mp (h.elem.2.2.1 hx)).1

theorem Model.omega (h : Model V θ N) : ZFSet.omega.{u} ∈ θ :=
  h.regular.1.1.isTransitive.mem_trans omega_mem_aleph1In h.large

theorem Model.pick (h : Model V θ N) (ha : A ∈ N) (hn : ∃ x, x ∈ A) :
    ∃ x ∈ N, x ∈ A := by
  obtain ⟨x, hx⟩ := hn
  have hh := heredCardLtIn_isTransitive h.mem h.regular.1
  exact elemSubmodel_witness h.elem.2.2 (φ := .mem 0 1) (ρ := fun _ ↦ A)
    (fun _ ↦ ha) ⟨x, hh _ (h.elem.2.2.1 ha) hx, hx⟩

theorem Model.section_mem (h : Model V θ N) (ha : A ∈ N) (ht : T ∈ N) (hx : x ∈ N) :
    ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ T) A ∈ N := by
  have hh := heredCardLtIn_isTransitive h.mem h.regular.1
  have hd : Definable1 V (fun y ↦ ZFSet.pair x y ∈ T) :=
    ((Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty
      (h.trans ht) 0 1).spec (h.trans hx)).toDefinable
  have hm := TransitiveModel.sep_mem_of_definable hd (h.trans ha)
  have hs := subset_mem_heredCardLtIn_of_mem h.mem h.regular.1 hm
    (h.elem.2.2.1 ha) ZFSet.sep_subset
  obtain ⟨φ, _, hφ⟩ := PureDelta0.pair_mem.{u} 1 0 2
  let ρ := fun (i : ℕ) ↦ if i = 0 then x else T
  have hρ (i) : ρ i ∈ N := by unfold ρ; split <;> assumption
  refine elemSubmodel_sep_mem h.elem.2.2 hh (φ := φ) hρ ha hs ZFSet.sep_subset
    fun y hy ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ hh _ hu hv) _ (fun i ↦ by
    cases i with
    | zero => exact hh _ (h.elem.2.2.1 ha) hy
    | succ i => exact h.elem.2.2.1 (hρ i))]
  exact ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hy, h⟩⟩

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
