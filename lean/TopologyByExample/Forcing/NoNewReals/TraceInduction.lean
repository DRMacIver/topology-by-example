/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.Induct
public import TopologyByExample.Forcing.NoNewReals.Keeping

/-!
# Induction for iterations preserving a property of the trace

Fix an extra requirement on the trace of a generic filter on the first
model. The successor and limit arguments may use the master condition
statement at earlier stages with an arbitrary list of parameters.
Composition restores genericity for the remaining auxiliary models.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {o a : ZFSet.{u}}
  {T : ZFSet.{u} → ZFSet.{u}} {A : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Master conditions at stage a for models with property A and filters belonging to T. -/
def TraceMasters (S : CSIterSpec M κ) (o : ZFSet.{u}) (T : ZFSet.{u} → ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → Prop) (a : ZFSet.{u}) : Prop :=
  ∀ q ∈ (full S).P, dom q ⊆ a → ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ M.carrier) →
    ∃ θ₀ K, Params S o θ₀ K ∧ A θ₀ K ∧ (∀ x ∈ l, x ∈ K) ∧
      ∃ g ∈ M.carrier, g ∈ T K ∧ Filt S K a g ∧ q ∈ g ∧
        ∃ r ∈ (full S).P, dom r ⊆ a ∧ LB S r g

/-- The induction assertion includes extensions starting at any earlier stage. -/
def TraceSteps (S : CSIterSpec M κ) (o : ZFSet.{u}) (T : ZFSet.{u} → ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → Prop) (a : ZFSet.{u}) : Prop :=
  ∀ θ₀ θ K X n, CtxWith S o θ₀ θ K X n (T K) → A θ₀ K → a ∈ K →
    ∀ b ∈ K, b ∈ insert κ κ → b ⊆ a → StepWith S K n b a (T K)

/-- Local data for preserving the allowed traces through the iteration. -/
structure TraceInduction (S : CSIterSpec M κ) (o : ZFSet.{u}) (T : ZFSet.{u} → ZFSet.{u})
    (A : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The ordinary iteration gives the no new reals hypothesis. -/
  iter : FusionIter S o
  /-- First models can include arbitrary additional parameters. -/
  setup : ∀ l : List ZFSet.{u}, (∀ x ∈ l, x ∈ M.carrier) →
    ∃ θ₀ K, Params S o θ₀ K ∧ A θ₀ K ∧ (∀ x ∈ l, x ∈ K) ∧
      (∀ c (hc : c ∈ κ), ExtendsAt S o θ₀ K hc) ∧ T K ∈ M.carrier ∧ {∅} ∈ T K
  /-- Preserve the trace across one coordinate. -/
  succ : ∀ {θ₀ θ K X n c}, CtxWith S o θ₀ θ K X n (T K) → A θ₀ K →
    ∀ hc : c ∈ κ, c ∈ K → NoNew (before S hc) → TraceMasters S o T A c →
      StepWith S K n c (insert c c) (T K)
  /-- Arrange a run through earlier stages with the required trace at the limit. -/
  limit : ∀ {θ₀ θ K X n a}, CtxWith S o θ₀ θ K X n (T K) → A θ₀ K →
    a ∈ insert κ κ → a ∈ K → (∀ c ∈ a, insert c c ∈ a) →
    (∀ c ∈ a, TraceMasters S o T A c) →
    (∀ c ∈ K, ∀ c' ∈ K, c ∈ a → c ⊆ c' → c' ∈ a → StepWith S K n c c' (T K)) →
      LimitRun S K n a (T K)


namespace TraceInduction

variable (h : TraceInduction S o T A)

include h

theorem masters_of_steps (ha : a ∈ insert κ κ) (hs : TraceSteps S o T A a) :
    TraceMasters S o T A a := by
  intro q hq hqa l hl
  obtain ⟨θ₀, K, hK, hk, hkl, hf, ht, h0⟩ := h.setup (a :: q :: ∅ :: l) (by
    simp only [List.forall_mem_cons]
    exact ⟨csIter_mem_M S ha, TransitiveModel.trans (full S).P_mem hq, empty_mem _, hl⟩)
  simp only [List.forall_mem_cons] at hkl
  obtain ⟨haK, hqK, h0K, hl⟩ := hkl
  obtain ⟨θ, X, n, hC⟩ := tower_with h.iter.toChainIter hK hf ht
  obtain ⟨hg, hgt, hr0, hsuit⟩ := hC.initial h0K a
  obtain ⟨g, hm, hgT, hgF, hqg, hu⟩ := hs θ₀ θ K X n hC hk haK ∅ h0K (empty_stage S)
    (ZFSet.empty_subset _) _ hg hgt h0 q hqK hq hqa (hr0 q) ⟨∅, hsuit⟩
  obtain ⟨r, hr, hra, -, hrl⟩ := hu ∅ hsuit.1 hsuit
  exact ⟨θ₀, K, hK, hk, hl, g, hm, hgT, hgF, hqg, r, hr, hra, hrl⟩

theorem steps (a : ZFSet.{u}) (ha : a ∈ insert κ κ) : TraceSteps S o T A a := by
  induction a using ZFSet.inductionOn with
  | h a ih =>
  intro θ₀ θ K X n hC hk haK b hbK hbκ hba
  have hao := csIter_isOrdinal S ha
  have haκ := stage_subset S ha
  have haI {c} (hc : c ∈ a) : c ∈ insert κ κ := ZFSet.mem_insert_of_mem _ (haκ hc)
  have prior (c) (hc : c ∈ a) := h.masters_of_steps (haI hc) (ih c hc (haI hc))
  rcases ((csIter_isOrdinal S hbκ).subset_iff_eq_or_mem hao).mp hba with rfl | hba
  · exact hC.step_self haK ha
  by_cases hsucc : ∃ c ∈ a, a = insert c c
  · obtain ⟨c, hcK, hca, hac⟩ := hC.base.model.witness haK (PureDelta0.isSucc 0 1) [a]
      (by simpa using haK) (fun _ _ ↦ Iff.rfl) hsucc
    change a = insert c c at hac
    have hbc : b ⊆ c := by
      rw [hac] at hba
      rcases ZFSet.mem_insert_iff.mp hba with rfl | h
      exacts [fun _ h ↦ h, (hao.mem hca).subset_of_mem h]
    have h₂ := h.succ hC hk (haκ hca) hcK (h.iter.noNew (haI hca)) (prior _ hca)
    rw [← hac] at h₂
    exact hC.comp hbK hbκ hcK (haI hca) hbc ha (hao.subset_of_mem hca)
      (ih c hca (haI hca) θ₀ θ K X n hC hk hcK b hbK hbκ hbc) h₂
  have hlim (c) (hc : c ∈ a) : insert c c ∈ a := by
    have hs : insert c c ⊆ a := fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      exacts [hc, hao.subset_of_mem hc hx]
    exact (((ZFSet.isOrdinal_succ (hao.mem hc)).subset_iff_eq_or_mem hao).mp hs).resolve_left
      fun h ↦ hsucc ⟨c, hc, h.symm⟩
  exact hC.step_limit ha (h.limit hC hk ha haK hlim prior fun c hcK c' hcK' hca hcc hca' ↦
    ih c' hca' (haI hca') θ₀ θ K X n hC hk hcK' c hcK (haI hca) hcc) hbK hba

theorem masters (ha : a ∈ insert κ κ) : TraceMasters S o T A a :=
  h.masters_of_steps ha (h.steps _ ha)

end TraceInduction

end TopologyByExample.Forcing.NoNewReals
