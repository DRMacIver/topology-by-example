/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Early
public import TopologyByExample.OpenProblems.Resolved.TightModel.Activated
public import TopologyByExample.OpenProblems.Resolved.TightModel.Oracle
public import TopologyByExample.OpenProblems.Resolved.TightModel.Scheduled

/-!
# Numberings of the bounded-support conditions

The table is selected before choosing the stage arguments. Its
transitive closure bounds every prefix carrier that can arise.
One ground function numbers all these carriers simultaneously.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection HighDiamond

variable {α β γ δ Ω μ a b d e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Guessing

open StageChoice

/-- Recover a prefix carrier from a later carrier using domains. -/
def portion (C β : ZFSet.{u}) := ZFSet.sep (fun p ↦ dom p ⊆ β) C

/-- Recovery takes place inside the ground model. -/
theorem portion_mem (hc : C ∈ V) (hb : β ∈ V) : portion C β ∈ V :=
  sep_mem_of_definable (by zfdef) hc

/-- Uniformity of prefix recovery. -/
theorem portion_def : Definable3 V fun B C β ↦ B = portion C β := by
  have hd : Definable3 V fun B C β ↦ ∀ p ∈ V, p ∈ B ↔ p ∈ C ∧ dom p ⊆ β := by zfdef
  refine hd.of_iff fun ρ h ↦ ⟨fun he ↦ ZFSet.ext fun p ↦ ?_, ?_⟩
  · rw [portion, ZFSet.mem_sep]
    exact ⟨fun hp ↦ (he _ (trans (h 0) hp)).mp hp,
      fun hp ↦ (he _ (trans (h 1) hp.1)).mpr hp⟩
  intro he p _
  beta_reduce at he ⊢
  rw [he, portion, ZFSet.mem_sep]

/-- The domain test recovers the exact carrier. -/
theorem portion_eq (I : CSIterSpec M κ) (ha : α ∈ M.carrier) (hb : β ∈ M.carrier)
    (h : β ⊆ α) : portion (csIterP M I α) β = csIterP M I β := by
  ext p
  rw [portion, ZFSet.mem_sep]
  refine ⟨fun ⟨hp, hd⟩ ↦ ?_, fun hp ↦ ⟨csIterP_mono I hb ha h hp,
    ((mem_csIterP_raw I hb).mp hp).2.2.1⟩⟩
  obtain ⟨hm, hf, _, hc, hs⟩ := (mem_csIterP_raw I ha).mp hp
  exact (mem_csIterP_raw I hb).mpr ⟨hm, hf, hd, hc, hs⟩

/-- A simultaneous numbering function at all carriers in the fixed bound. -/
structure Directory (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) where
  /-- The graph of the function. -/
  f : ZFSet.{u}
  /-- It belongs to the ground model. -/
  mem : f ∈ V
  /-- On every relevant carrier the assigned graph is an injection. -/
  inj : ∀ C ∈ D, HasInjectionIn V C (aleph2In V) → IsInjection C (aleph2In V) (apply f C)

/-- Number all small subsets among the members of a transitive set. -/
theorem directory (hd : D ∈ V) (ht : D.IsTransitive) : Nonempty (Directory V D) := by
  have hk : aleph2In V ∈ V := aleph2In_mem
  have hp := prod_mem hd hk
  let U := powersetIn V (ZFSet.prod D (aleph2In V))
  let R (C f : ZFSet.{u}) := HasInjectionIn V C (aleph2In V) → IsInjection C (aleph2In V) f
  have hr : Definable2 V R := by
    unfold R IsInjection
    zfdef [PartitionForcing.definable_hasInjectionIn (V := V)]
  obtain ⟨F, hf, _, h⟩ := exists_selector_of_definable hd (powersetIn_mem hp) hr (by
    intro C hc
    by_cases hs : HasInjectionIn V C (aleph2In V)
    · obtain ⟨f, hf, hi⟩ := hs
      refine ⟨f, (mem_powersetIn hp).mpr ⟨hf, fun p h ↦ ?_⟩, fun _ ↦ hi⟩
      obtain ⟨x, hx, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 h)
      exact ZFSet.pair_mem_prod.mpr ⟨ht _ hc hx, hi⟩
    exact ⟨_, (mem_powersetIn hp).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩, fun h ↦ (hs h).elim⟩)
  exact ⟨F, hf, h⟩

/-- The transitive bound contains every carrier of the actual iteration. -/
theorem carrier_mem {φ : ZFFormula} {hΩ : Ω ∈ M.carrier} (d₀ : Portfolio φ hΩ)
    (t : Target M Ω) (ha : α ∈ aleph2In M.carrier) :
    csIterP M (d₀.run t) α ∈ tc d₀.graph := by
  obtain ⟨y, hy⟩ := mem_dom.mp (d₀.answered t ha).1
  have h := isTransitive_tc d₀.graph
  exact (pair_parts h (pair_parts h (pair_parts h (subset_tc _ hy)).1).2).1

/-- Every condition in the full order is in a proper prefix. -/
theorem bounded (I : CSIterSpec M (aleph2In M.carrier)) (hp : p ∈ csIterP M I
    (aleph2In M.carrier)) : ∃ β ∈ aleph2In M.carrier, p ∈ csIterP M I β := by
  obtain ⟨hm, hf, hs, hc, hu⟩ := (mem_csIterP_raw I aleph2In_mem).mp hp
  obtain ⟨β, hb, h⟩ := (high_aleph2 M.carrier).2 _ (dom_mem hm) hs hc
  exact ⟨_, hb, (mem_csIterP_raw I (trans aleph2In_mem hb)).mpr ⟨hm, hf, h, hc, hu⟩⟩

end Guessing

end TopologyByExample.Forcing.TightIteration
