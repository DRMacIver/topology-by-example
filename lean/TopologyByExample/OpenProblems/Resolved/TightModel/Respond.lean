/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.SouslinExtension.Basic
public import TopologyByExample.OpenProblems.Resolved.TightModel.IndexUniform

/-!
# Universal requests on a tree branch

A ground relation supplies demands on cones. Another supplies
answers. An entire family of demands met on a generic branch
is already handled densely above a single node of that branch.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises

namespace Requests

variable {M : CTM.{u}} {T I s t r x i : ZFSet.{u}} (hT : T ∈ M.carrier)
  (ht : IsBinarySouslinTreeIn M.carrier T)
  {P Q : ZFSet.{u} → ZFSet.{u} → Prop} {G : Set ZFSet.{u}}
  (hg : IsGeneric (souslinTreePoset T hT ht) G)

/-- Each request made on a subcone admits an answer further up. -/
def Answers (T I : ZFSet.{u}) (P Q : ZFSet.{u} → ZFSet.{u} → Prop) (s : ZFSet.{u}) :=
  ∀ t ∈ T, s ⊆ t → ∀ i ∈ I, P t i → ∃ r ∈ T, t ⊆ r ∧ Q r i

/-- All demands on the branch are answered on the branch. -/
def Solved (I : ZFSet.{u}) (P Q : ZFSet.{u} → ZFSet.{u} → Prop) (G : Set ZFSet.{u}) :=
  ∀ t ∈ G, ∀ i ∈ I, P t i → ∃ r ∈ G, Q r i

include hg

/-- Passing to a generic branch through a successful node. -/
theorem solved (hi : I ∈ M.carrier) (hd : Definable2 M.carrier Q)
    (hp : ∀ t ∈ T, ∀ s ∈ T, t ⊆ s → ∀ i ∈ I, P t i → P s i)
    (hs : s ∈ G) (h : Answers T I P Q s) : Solved I P Q G := by
  intro t htg i hii hx
  obtain ⟨v, hv, hvs, hvt⟩ := hg.directed hs htg
  have le := @souslinTreePoset_le_iff _ _ T hT ht
  have hv' : i ∈ M.carrier := trans hi hii
  obtain ⟨r, hr, hr', -⟩ := hg.meets_definable_denseBelow hv
    (Q := fun r ↦ Q r i) (by zfdef [hd]) (by
      intro u hu huv
      have h₁ := (le.mp (huv.trans hvs)).2.2
      have h₂ := (le.mp (huv.trans hvt)).2.2
      obtain ⟨r, hr, hur, hr'⟩ := h u hu h₁ i hii (hp t (hg.subset htg) u hu h₂ i hii hx)
      exact ⟨_, hr, le.mpr ⟨hr, hu, hur⟩, hr'⟩)
  exact ⟨_, hr, hr'⟩

/-- Find a single node handling all demands. If none works on an
open cone, the generic encounters a demand with no possible answer. -/
theorem responds (hi : I ∈ M.carrier) (hp : Definable2 M.carrier P)
    (hd : Definable2 M.carrier Q)
    (hq : ∀ t ∈ T, ∀ s ∈ T, t ⊆ s → ∀ i ∈ I, Q t i → Q s i)
    (h : Solved I P Q G) : ∃ s ∈ G, Answers T I P Q s := by
  let F (s : ZFSet.{u}) := Answers T I P Q s ∨
    ∃ i ∈ I, P s i ∧ ∀ r ∈ T, s ⊆ r → ¬ Q r i
  have hf : Definable1 M.carrier F := by unfold F Answers; zfdef [hp, hd]
  have le := @souslinTreePoset_le_iff _ _ T hT ht
  obtain ⟨s, hs, hF, -⟩ := hg.meets_definable_denseBelow hg.one_mem hf (by
    intro t ht' _
    by_cases ha : Answers T I P Q t
    · exact ⟨_, ht', le.mpr ⟨ht', ht', fun _ h ↦ h⟩, .inl ha⟩
    unfold Answers at ha
    push Not at ha
    obtain ⟨r, hr, htr, i, hii, hpi, hh⟩ := ha
    exact ⟨_, hr, le.mpr ⟨hr, ht', htr⟩, .inr ⟨i, hii, hpi, hh⟩⟩)
  rcases hF with ha | ⟨i, hii, hpi, hh⟩
  · exact ⟨_, hs, ha⟩
  obtain ⟨r, hr, hri⟩ := h _ hs i hii hpi
  obtain ⟨v, hv, hvs, hvr⟩ := hg.directed hs hr
  exact (hh _ (hg.subset hv) (le.mp hvs).2.2
    (hq _ (hg.subset hr) v (hg.subset hv) (le.mp hvr).2.2 i hii hri)).elim

end Requests

end TopologyByExample.Forcing.LevelSelection
