/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Books
public import TopologyByExample.Forcing.CompactPoints.FreeStage

/-!
# A schedule for free sequences and omitted points

Between limit stages four iterands with prescribed choices are used. At the remaining
reserved stage any totally proper iterand is allowed. This leaves room for an arbitrary
iteration outside the first five stages of each block of length `ω`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel ProperIteration FarRelationRows FarQSetRows RowHitting
open PartitionForcing (Small small_empty small_pair)
open BoundedQSet (tag)

variable {M : CTM.{u}} {B : FarRelationRows.Book M} {A S : CSIterSpec M (aleph2In M.carrier)}

/-- Stages available after the five reserved stages in each block. -/
def freeStages (M : CTM.{u}) : ZFSet.{u} := ZFSet.sep (IsFree M) (aleph2In M.carrier)

theorem freeStages_mem : freeStages M ∈ M.carrier := by
  have h₀ := limits_mem (M := M)
  have h₁ := nexts_mem (M := M)
  have h₂ := thirds_mem (M := M)
  have h₃ := fourths_mem (M := M)
  have h₄ := fifths_mem (M := M)
  exact sep_mem_of_definable (by unfold IsFree; zfdef) aleph2In_mem

/-- At stages other than the first, second, fourth and fifth, use the given iterand. -/
abbrev reserved (B : FarRelationRows.Book M) (A : CSIterSpec M (aleph2In M.carrier)) :=
  guessStages B (withPoints B A)

/-- Reserving stages does not introduce new reals if the given iterand adds none. -/
theorem isFiller_reserved (hA : IsFiller A) : IsFiller (reserved B A) where
  pic := supplies_guessStages B (fun _ _ h _ ↦ h) (supplies_withPoints_isPicIn hA.pic)
  total := supplies_guessStages B (fun _ _ _ h ↦ h)
    (supplies_withPoints (fun _ _ _ h _ ↦ h) hA.total)
  small := guessStages_small B (.mix _ (firstChoice B).orders.names_small
    (.mix _ (secondChoice B).orders.names_small hA.small))

/-- At a free stage the given iterand is unchanged. -/
theorem sameStage_reserved {β : ZFSet.{u}} (h : IsFree M β) :
    SameStage (reserved B A) A β :=
  (sameStage_rest B h.1.1 h.1.2.1).trans (withPoints_of_isFree B A h)

/-- Only limit stages carrying possible guesses must be reserved. -/
theorem usesPoints_of_reserved_on {U : ZFSet.{u}} (hA : IsFiller A)
    (hU : ∀ α ∈ aleph2In M.carrier, α ∉ U → ZFSet.pair α ∅ ∈ B.g)
    (h : ∀ β, ¬ IsFree M β → (β ∈ limits M → β ∈ U) → SameStage S (reserved B A) β) :
    UsesPoints B S U where
  empty := hU
  limit β hl hu := (h β (fun hf ↦ hf.1.1 hl) fun _ ↦ hu).trans (sameStage_limit B hl)
  next β hl hn :=
    (h β (fun hf ↦ hf.1.2.1 hn) fun hh ↦ (hl hh).elim).trans (sameStage_next B hl hn)
  third β hl _ ht := keepsRealsAt_of_totallyProper fun hβ _ hK ↦
    (h β (fun hf ↦ hf.1.2.2 ht) fun hh ↦ (hl hh).elim).stage (isFiller_reserved hA).total hβ hK
  fourth β hl hn _ h₄ := chosenAt_of_sameStage
    (((h β (fun hf ↦ hf.2.1 h₄) fun hh ↦ (hl hh).elim).trans (sameStage_rest B hl hn)).trans
      (.mix_left _ h₄))
  fifth β hl hn _ h₄ h₅ := chosenAt_of_sameStage
    (((h β (fun hf ↦ hf.2.2 h₅) fun hh ↦ (hl hh).elim).trans (sameStage_rest B hl hn)).trans
      ((SameStage.mix_right _ h₄).trans (.mix_left _ h₅)))

/-- Outside the five reserved stages the iteration is unrestricted. -/
theorem usesPoints_of_reserved (hA : IsFiller A)
    (h : ∀ β, ¬ IsFree M β → SameStage S (reserved B A) β) : UsesPoints B S :=
  usesPoints_of_reserved_on hA (fun _ h h' ↦ (h' h).elim) fun β hf _ ↦ h β hf

variable {b : ZFSet.{u}}

/-- The unreserved stages with empty value. -/
def available (M : CTM.{u}) (b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ZFSet.pair β ∅ ∈ b) (freeStages M)

theorem available_mem (hb : b ∈ M.carrier) : available M b ∈ M.carrier := by
  have h := empty_mem M.carrier
  exact sep_mem_of_definable (by zfdef) freeStages_mem

/-- The five prescribed stages, `R` at available stages, and `A` at the other free stages. -/
abbrev scheduled (B : FarRelationRows.Book M) (hb : b ∈ M.carrier)
    (R A : CSIterSpec M (aleph2In M.carrier)) :=
  mix R (reserved B A) (available_mem hb)

variable {s : ZFSet.{u}} {C R : CSIterSpec M (aleph2In M.carrier)}

/-- Arbitrary tasks may be interleaved with the five choices, provided they occupy only free
stages. -/
theorem usesPoints_scheduled (B : FarRelationRows.Book M) (hb : b ∈ M.carrier)
    (hs : s ∈ M.carrier) (h : ∀ β ∈ s, IsFree M β) (hA : IsFiller A) :
    UsesPoints B (mix C (scheduled B hb R A) hs) :=
  usesPoints_of_reserved hA fun β hf ↦ (SameStage.mix_right hs fun hx ↦ hf (h β hx)).trans
    (.mix_right _ fun hx ↦ hf (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hx).1).2)

/-- Each of the two free iterands occurs cofinally when empty and tagged values
require no task. The iteration at reserved stages is unrestricted. -/
theorem IsPointBook.cofinally_mixed (hB : IsPointBook M b) (hb : b ∈ M.carrier)
    (hs : s ∈ M.carrier) (hS : ∀ β, IsFree M β → SameStage S A β)
    (h : ∀ β ∈ aleph2In M.carrier, ∀ x, ZFSet.pair β x ∈ b → x = ∅ ∨ tag ∈ x → β ∉ s)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hR : Supplies R Φ ∨ Supplies A Φ) :
    Cofinally (mix C (mix R S (available_mem hb)) hs) Φ := by
  intro α hα
  rcases hR with hR | hA
  · obtain ⟨β, hβ, hαβ, hf, hx⟩ := hB.late ∅ small_empty α hα
    have ha : β ∈ available M b := ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hβ, hf⟩, hx⟩
    exact ⟨β, hβ, hαβ, fun hβ _ hK ↦
      ((SameStage.mix_right hs (h β hβ _ hx (.inl rfl))).trans
        (.mix_left _ ha)).stage hR hβ hK⟩
  · obtain ⟨β, hβ, hαβ, hf, hx⟩ := hB.late (ZFSet.pair ∅ ∅) (small_pair small_empty small_empty)
      α hα
    have ht : tag.{u} ∈ ZFSet.pair ∅ ∅ := ZFSet.mem_pair.mpr (.inl rfl)
    have ha : β ∉ available M b := fun ha ↦ ZFSet.notMem_empty tag
      (((isFunction_of_isFunc hB.func).2 _ _ _ hx (ZFSet.mem_sep.mp ha).2).subset ht)
    exact ⟨β, hβ, hαβ, fun hβ _ hK ↦
      ((SameStage.mix_right hs (h β hβ _ hx (.inr ht))).trans
        ((SameStage.mix_right _ ha).trans (hS _ hf))).stage hA hβ hK⟩

/-- Each of the other two iterands occurs cofinally, provided that an empty or tagged value
requires no task. -/
theorem IsPointBook.cofinally (hB : IsPointBook M b) (hb : b ∈ M.carrier)
    (B : FarRelationRows.Book M) (hs : s ∈ M.carrier)
    (h : ∀ β ∈ aleph2In M.carrier, ∀ x, ZFSet.pair β x ∈ b → x = ∅ ∨ tag ∈ x → β ∉ s)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hR : Supplies R Φ ∨ Supplies A Φ) :
    Cofinally (mix C (scheduled B hb R A) hs) Φ :=
  hB.cofinally_mixed hb hs (fun _ hf ↦ sameStage_reserved hf) h hR

end TopologyByExample.Forcing.CompactPoints
