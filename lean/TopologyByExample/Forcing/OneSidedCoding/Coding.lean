/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Coding
public import TopologyByExample.Forcing.Model.Elements

/-!
# One-sided coding of a subset of an almost disjoint family

Consider a tower of sets `B i`, `i < ω₁`, of natural numbers with large gaps and an almost disjoint
family of sets `A i`, almost contained in `B i` and almost disjoint from the later `B j`, as in
`BoundedQSet/Coding.lean`. For `Y ⊆ ω₁` consider the partial functions `f` from `ω` to `2` such that

* `f` is undefined almost everywhere on some `B i`;
* if `i ∈ Y`, then `f` has the value `1` at only finitely many points of `A i`;
* if `i ∉ Y`, then infinitely many points of `A i` are not zeros of `f`.

A generic function has the value `1` at finitely many points of `A i` if and only if `i ∈ Y`. So it
makes `{A i : i ∈ Y}` relatively `F_σ` in the family of all `A i`. In contrast to the forcing in
`BoundedQSet/Coding.lean`, a condition can be extended by zeros at any finite set of places on all
sets `A i`, and the generic function does not separate the two parts of the family.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OneSidedCoding

open TransitiveModel
open BoundedQSet (Ev ev_iff Has Free IsCode IsTower tree has_tree tree_mem Has.mono Free.mono
  subset_of_has definable_has definable_free)

/-- The predicate holds for infinitely many natural numbers. -/
def Fr (P : ZFSet.{u} → Prop) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ P k

/-- A predicate holds for infinitely many natural numbers in terms of the filter `atTop`. -/
theorem fr_iff {P : ZFSet.{u} → Prop} : Fr P ↔ ∃ᶠ k : ℕ in Filter.atTop, P (zfNat k) := by
  rw [Filter.frequently_atTop]
  constructor
  · intro h m
    obtain ⟨k, hk, hmk, h⟩ := h _ (zfNat_mem_omega m)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, zfNat_subset_iff.mp hmk, h⟩
  · intro h m hm
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, hk, h⟩ := h m
    exact ⟨_, zfNat_mem_omega k, zfNat_subset_iff.mpr hk, h⟩

/-- The set `T` represents a partial function which codes the predicate `y` on one side. -/
def IsCoding (I B A e : ZFSet.{u}) (y : ZFSet.{u} → Prop) (T : ZFSet.{u}) : Prop :=
  T ⊆ rndBinSeqs.{u} ∧
  (∀ s ∈ rndBinSeqs.{u}, s ∉ T → ∃ k ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
    ZFSet.pair k (ZFSet.pair b s) ∈ e) ∧
  (∀ k ∈ ZFSet.omega.{u}, ¬(Has e T k ∅ ∧ Has e T k (zfNat 1))) ∧
  (∃ i ∈ I, Ev fun k ↦ ZFSet.pair i k ∈ B → Free e T k) ∧
  ∀ i ∈ I, (y i → Ev fun k ↦ ZFSet.pair i k ∈ A → ¬Has e T k (zfNat 1)) ∧
    (¬y i → Fr fun k ↦ ZFSet.pair i k ∈ A ∧ ¬Has e T k ∅)

section Trees

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I B A e : ZFSet.{u}}
  {h : ZFSet.{u} → ZFSet.{u} → Prop} {y : ZFSet.{u} → Prop}

/-- Coding conditions are definable. -/
theorem definable_isCoding (hI : I ∈ V) (hB : B ∈ V) (hA : A ∈ V) (he : e ∈ V)
    (hy : Definable1 V y) : Definable1 V (IsCoding I B A e y) := by
  have hr := rndBinSeqs_mem (M := V)
  have h2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have h1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have h := definable_has he
  have h' := definable_free he
  unfold IsCoding Ev Fr
  zfdef [h, h', hy]

end Trees

/-- The conditions: the set of all sequences, and the coding conditions if the rows form a tower. -/
def IsCond (V : Set ZFSet.{u}) (I B A e : ZFSet.{u}) (y : ZFSet.{u} → Prop) (T : ZFSet.{u}) :
    Prop :=
  T = rndBinSeqs.{u} ∨ (IsCode e ∧ IsTower V I B A .unbounded) ∧ IsCoding I B A e y T

/-- The set of conditions. -/
def codeP (V : Set ZFSet.{u}) [TransitiveModel V] (I B A e Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsCond V I B A e (· ∈ Y)) (powersetIn V rndBinSeqs.{u})

section Poset

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I B A e Y S T : ZFSet.{u}}

/-- The members of the set of conditions. -/
theorem mem_codeP : T ∈ codeP V I B A e Y ↔ T ∈ V ∧ IsCond V I B A e (· ∈ Y) T := by
  refine ZFSet.mem_sep.trans ⟨fun h ↦ ⟨((mem_powersetIn rndBinSeqs_mem).mp h.1).1, h.2⟩,
    fun h ↦ ⟨(mem_powersetIn rndBinSeqs_mem).mpr ⟨h.1, ?_⟩, h.2⟩⟩
  rcases h.2 with rfl | h
  · exact fun _ h ↦ h
  · exact h.2.1

/-- The set of conditions belongs to the model. -/
theorem codeP_mem (hI : I ∈ V) (hB : B ∈ V) (hA : A ∈ V) (he : e ∈ V) (hY : Y ∈ V) :
    codeP V I B A e Y ∈ V := by
  have hr := rndBinSeqs_mem (M := V)
  have h := definable_isCoding (y := (· ∈ Y)) hI hB hA he (by zfdef)
  refine sep_mem_of_definable ?_ (powersetIn_mem hr)
  unfold IsCond
  zfdef [h]

/-- Conditions consist of finite binary sequences. -/
theorem codeP_subset (h : T ∈ codeP V I B A e Y) : T ⊆ rndBinSeqs.{u} :=
  ((mem_powersetIn rndBinSeqs_mem).mp (ZFSet.mem_sep.mp h).1).2

/-- The forcing which codes the set `Y` on one side. -/
def codePoset (V : Set ZFSet.{u}) [TransitiveModel V] (hI : I ∈ V) (hB : B ∈ V) (hA : A ∈ V)
    (he : e ∈ V) (hY : Y ∈ V) : ForcingPoset V :=
  .ofInclusion (codeP_mem hI hB hA he hY) (mem_codeP.mpr ⟨rndBinSeqs_mem, .inl rfl⟩)
    fun _ ↦ codeP_subset

/-- The order of the coding forcing. -/
theorem codePoset_le {hI : I ∈ V} {hB : B ∈ V} {hA : A ∈ V} {he : e ∈ V} {hY : Y ∈ V} :
    (codePoset V hI hB hA he hY).Le S T ↔
      S ∈ codeP V I B A e Y ∧ T ∈ codeP V I B A e Y ∧ S ⊆ T :=
  ForcingPoset.ofInclusion_le

end Poset

end TopologyByExample.Forcing.OneSidedCoding
