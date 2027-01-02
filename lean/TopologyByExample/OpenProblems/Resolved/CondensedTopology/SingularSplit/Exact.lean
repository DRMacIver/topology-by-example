/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Sentence
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Cohen
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A lower bound for the open splitting number in the model

Every smaller family of open codes has an injective sequence on which
membership in each open set is eventually constant. The bit flips at a
quiet point supply such a sequence inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Exact

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ f K x y y' n : ZFSet.{u}}

/-- Eventual agreement on a basic-open code. -/
def Settles (f K : ZFSet.{u}) : Prop :=
  (∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → Avoids K (apply f n)) ∨
  (∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n → ¬ Avoids K (apply f n))

/-- No smaller family of open sets splits every injective sequence. -/
def Lower (V : Set ZFSet.{u}) [TransitiveModel V] (κ : ZFSet.{u}) : Prop :=
  ∀ A ∈ V, A ⊆ powersetIn V rndBinSeqs → ¬ HasInjectionIn V κ A →
    ∃ f ∈ V, IsInjection ZFSet.omega (cantorRealsIn V) f ∧ ∀ K ∈ A, Settles f K

/-- The two bounds and countable cofinality in the same model. -/
def Statement (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ κ ∈ V, ∃ f ∈ V, ∃ U ∈ V, CountableCofinalityIn V κ f ∧
    OpenSplit.CantorSplitIn V κ U ∧ Lower V κ

theorem exists_change (hx : x ∈ cantorRealsIn V) (hn : n ∈ ZFSet.omega) :
    ∃ y ∈ cantorRealsIn V, Changes n x y := by
  obtain ⟨hxV, hxf⟩ := mem_cantorRealsIn.1 hx
  have hnV := trans (M := V) omega_mem hn
  obtain ⟨y, hy, hyf, h⟩ := exists_selector_of_definable (M := V) omega_mem zfNat_two_mem
    (P := fun i b ↦ b = apply x i ↔ i ≠ n) (by zfdef)
    (fun i hi ↦ ⟨_, Cohen.bit_mem n i (apply_mem_codomain hxf hi), Cohen.bit_eq _ _ _⟩)
  exact ⟨y, mem_cantorRealsIn.2 ⟨hy, hyf⟩, h⟩

theorem change_unique (hx : x ∈ cantorRealsIn V) (hy : y ∈ cantorRealsIn V)
    (hy' : y' ∈ cantorRealsIn V) (h : Changes n x y) (h' : Changes n x y') : y = y' := by
  have hx' := (mem_cantorRealsIn.1 hx).2
  have hf := (mem_cantorRealsIn.1 hy).2
  have hf' := (mem_cantorRealsIn.1 hy').2
  refine isFunc_ext hf hf' fun i hi ↦ ?_
  have ha := (h i hi).trans (h' i hi).symm
  rcases mem_zfNat_two_iff.1 (apply_mem_codomain hx' hi) with he | he <;>
    rcases mem_zfNat_two_iff.1 (apply_mem_codomain hf hi) with h₁ | h₁ <;>
    rcases mem_zfNat_two_iff.1 (apply_mem_codomain hf' hi) with h₂ | h₂ <;>
    rw [he, h₁, h₂] at ha <;> rw [h₁, h₂] <;> grind

theorem exists_sequence (hx : x ∈ cantorRealsIn V) :
    ∃ f ∈ V, IsInjection ZFSet.omega (cantorRealsIn V) f ∧
      ∀ n ∈ ZFSet.omega, Changes n x (apply f n) := by
  have hxV := (mem_cantorRealsIn.1 hx).1
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨f, hf, hg, he⟩ := exists_selector_of_definable hw cantorRealsIn_mem
    (P := fun n y ↦ Changes n x y) (by unfold Changes; zfdef) fun _ hn ↦ exists_change hx hn
  refine ⟨f, hf, ⟨hg, fun a ha b hb z _ h₁ h₂ ↦ ?_⟩, he⟩
  by_contra h
  have h' := (he b hb a ha).2 h
  rw [apply_eq_of_mem (isFunction_of_isFunc hg) h₂,
    ← apply_eq_of_mem (isFunction_of_isFunc hg) h₁] at h'
  exact (he a ha a ha).1 h' rfl

theorem lower (h : QuietIn V κ) : Lower V κ := by
  intro A hA hs hn
  obtain ⟨x, hx, hq⟩ := h A hA hs hn
  obtain ⟨f, hf, hi, he⟩ := exists_sequence hx
  refine ⟨f, hf, hi, fun K hK ↦ ?_⟩
  by_cases ha : Avoids K x
  · obtain ⟨m, hm, hh⟩ := hq K hK ha
    refine .inl ⟨m, hm, fun n hn hmn ↦ ?_⟩
    obtain ⟨y, hy, hc, hy'⟩ := hh n hn hmn
    exact change_unique hx hy (apply_mem_codomain hi.1 hn) hc (he n hn) ▸ hy'
  unfold Avoids at ha
  push Not at ha
  obtain ⟨s, hK', hsub⟩ := ha
  have hs' : s ∈ rndBinSeqs := ((mem_powersetIn (M := V) rndBinSeqs_mem).1 (hs hK)).2 hK'
  obtain ⟨m, hm, hsm⟩ := mem_finSeqs.1 hs'
  refine .inr ⟨m, hm, fun n hn hmn h ↦ h _ hK' fun z hz ↦ ?_⟩
  obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.1 (hsm.1 hz)
  have haw := isOrdinal_omega.isTransitive _ hm ha
  have hne : a ≠ n := fun h ↦ ZFSet.mem_asymm ha (h ▸ hmn)
  have h' := ((he n hn a haw).2 hne).trans
    (apply_eq_of_mem (isFunction_of_isFunc (mem_cantorRealsIn.1 hx).2) (hsub hz))
  rw [← h']
  have hg := (mem_cantorRealsIn.1 (apply_mem_codomain hi.1 hn)).2
  exact pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ haw)

theorem statement (h : HasSplitModel V) : Statement V := by
  obtain ⟨κ, hκ, f, hf, U, hU, hc, hs, hq⟩ := h
  exact ⟨κ, hκ, f, hf, U, hU, hc, hs, lower hq⟩

assert_standard_axioms statement

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Exact
