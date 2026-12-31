/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Codes
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer
public import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder
import TopologyByExample.Forcing.Definability.Choice

/-!
# Presenting an iterand by fixed labels

Each label naming a valid condition represents that condition, and
the other labels represent the largest condition. The resulting
preorder on the labels is determined even before we know it is ccc.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- Interpretation of a label with the largest condition as fallback. -/
def Decodes (P one e i p : ZFSet.{u}) : Prop :=
  (apply e i ∈ P ∧ apply e i = p) ∨ (apply e i ∉ P ∧ one = p)

/-- The pullback, specified only on pairs of labels. -/
def Presents (P l one W e R : ZFSet.{u}) : Prop :=
  ∀ i ∈ W, ∀ j ∈ W, ZFSet.pair i j ∈ R ↔
    ∀ p ∈ P, ∀ q ∈ P, Decodes P one e i p → Decodes P one e j q → ZFSet.pair p q ∈ l

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W e f R X : ZFSet.{u}} {Q : ForcingPoset V}

/-- The map realising the presentation, with no surjectivity requirement. -/
structure Decoding (Q : ForcingPoset V) (W e f : ZFSet.{u}) : Prop where
  mem : f ∈ V
  func : ZFSet.IsFunc W Q.P f
  rule : ∀ i ∈ W, Decodes Q.P Q.one e i (apply f i)

theorem exists_decoding (Q : ForcingPoset V) (hw : W ∈ V) (he : e ∈ V) :
    ∃ f, Decoding Q W e f := by
  have hp := Q.P_mem
  have ho := trans hp Q.one_mem_P
  have h : Definable2 V (Decodes Q.P Q.one e) := by unfold Decodes; zfdef
  obtain ⟨f, hf, hff, hfr⟩ := exists_selector_of_definable hw hp h fun i _ ↦ by
    by_cases hi : apply e i ∈ Q.P
    · exact ⟨_, hi, .inl ⟨hi, rfl⟩⟩
    exact ⟨_, Q.one_mem_P, .inr ⟨hi, rfl⟩⟩
  exact ⟨_, hf, hff, hfr⟩

theorem Decodes.unique {P one i p q : ZFSet.{u}} (hp : Decodes P one e i p)
    (hq : Decodes P one e i q) : p = q := by
  rcases hp with ⟨h, rfl⟩ | ⟨h, rfl⟩ <;> rcases hq with ⟨k, rfl⟩ | ⟨k, rfl⟩ <;>
    first | rfl | contradiction

theorem Decoding.valid (h : Decoding Q W e f) {i p : ZFSet.{u}} (hi : i ∈ W)
    (he : apply e i = p) (hp : p ∈ Q.P) : apply f i = p :=
  (h.rule i hi).unique (.inl ⟨he.symm ▸ hp, he⟩)

theorem Decoding.onto (h : Decoding Q W e f) (he : Lists W X e) (hs : Q.P ⊆ X) :
    ∀ p ∈ Q.P, ∃ i ∈ W, apply f i = p := by
  intro p hp
  obtain ⟨i, hi, hpi⟩ := he.2 p (hs hp)
  exact ⟨_, hi, h.valid hi hpi hp⟩

theorem Decoding.top (h : Decoding Q W e f) (he : Lists W X e) (h₀ : ∅ ∈ W)
    (ho : ∅ ∈ Q.P → Q.one = ∅) : apply f ∅ = Q.one := by
  rcases h.rule _ h₀ with ⟨hi, hfi⟩ | ⟨-, hfi⟩
  · rw [← hfi, he.1, ho (he.1 ▸ hi)]
  exact hfi.symm

theorem Decoding.presents (h : Decoding Q W e f) :
    Presents Q.P Q.le Q.one W e R ↔
      ∀ i ∈ W, ∀ j ∈ W, ZFSet.pair i j ∈ R ↔ Q.Le (apply f i) (apply f j) := by
  refine ⟨fun hl i hi j hj ↦ (hl i hi j hj).trans ⟨fun h' ↦ h' _ (apply_mem_codomain h.func hi)
    _ (apply_mem_codomain h.func hj) (h.rule _ hi) (h.rule _ hj), ?_⟩, ?_⟩
  · intro hl p _ q _ hp hq
    rwa [hp.unique (h.rule _ hi), hq.unique (h.rule _ hj)]
  intro hl i hi j hj
  rw [hl _ hi _ hj]
  exact ⟨fun h' p _ q _ hp hq ↦ by rwa [hp.unique (h.rule _ hi), hq.unique (h.rule _ hj)],
    fun h' ↦ h' _ (apply_mem_codomain h.func hi) _ (apply_mem_codomain h.func hj)
      (h.rule _ hi) (h.rule _ hj)⟩

theorem exists_presentation (Q : ForcingPoset V) (hw : W ∈ V) (he : e ∈ V) :
    ∃ R ∈ V, R ⊆ ZFSet.prod W W ∧ Presents Q.P Q.le Q.one W e R := by
  obtain ⟨f, h⟩ := exists_decoding Q hw he
  refine ⟨_, pullback_le_mem Q hw h.mem, fun z hz ↦ ?_, h.presents.mpr ?_⟩
  · obtain ⟨i, hi, j, hj, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩
  intro i hi j hj
  rw [ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, _, _, heq, hl⟩ ↦ by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; exact hl,
    fun hl ↦ ⟨_, hi, _, hj, rfl, hl⟩⟩

theorem Decoding.bounded (h : Decoding Q W e f) (hw : W = aleph1In V)
    (he : Lists W X e) (hs : Q.P ⊆ X) (ho : ∅ ∈ Q.P → Q.one = ∅)
    (hr : Presents Q.P Q.le Q.one W e R) (hc : HasCCC V Q) : BoundedPreorder V W R := by
  subst W
  exact boundedPreorder_of_map hc h.mem h.func
    (h.top he (omega_subset_aleph1In ZFSet.omega_zero) ho) (h.onto he hs) (h.presents.mp hr)

end TopologyByExample.Forcing.DowCompacta
