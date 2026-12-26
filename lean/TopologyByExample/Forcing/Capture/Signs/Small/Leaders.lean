/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Reindex
public import TopologyByExample.Forcing.Capture.Signs.Small.VariableCode
public import TopologyByExample.Forcing.Capture.Signs.Small.EarlyOps

/-!
# Representatives of a list of labels

An ordered list of labels determines an injective enumeration of
the same range. Its members can each be lifted to the first occurrence
in the original list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

open Language Walsh

variable {m : Language.{u}} {W b n j i e u : ZFSet.{u}}

/-- A list with all of the basic variables present. -/
def IncludesNaturals (S v : ZFSet.{u}) :=
  ∀ t ∈ S, ∀ i, zfNat i ∈ Set.range (seq v t)

/-- A basis containing all the basic variables. -/
structure Full (S B v : ZFSet.{u}) : Prop extends Basis S B S v where
  /-- The list covers the natural numbers. -/
  includes : IncludesNaturals S v

/-- An enumeration with the same labels as an initial list. -/
structure Enumerates (S B b v : ZFSet.{u}) : Prop extends Full S B v where
  /-- The initial list is measurable. -/
  original : Array S B b
  /-- Every original label occurs exactly once in the new list. -/
  eq : ∀ ⦃t⦄, t ∈ S → Set.range (seq v t) = Set.range (seq b t)

theorem exists_full (F : Frame V S X B) (hs : Stored V S B) (hb : Array S B b)
    (hn : IncludesNaturals S b) : ∃ v, Enumerates S B b v := by
  obtain ⟨v, hv, h⟩ := enumerate F hs hb (full_test F.alg) F.alg.nat hn
  have he (t) (ht : t ∈ S) : Set.range (seq v t) = Set.range (seq b t) := by
    ext x
    exact ((h t ht).2 x).trans (and_iff_right_of_imp (by
      rintro ⟨i, rfl⟩
      exact hb.seq_mem ht i))
  exact ⟨v, ⟨⟨⟨hv, fun _ ht ↦ (h _ ht).1, fun _ ht i ↦ hv.seq_mem ht i⟩,
    fun t ht i ↦ (he t ht).symm ▸ hn t ht i⟩, hb, fun _ ↦ he _⟩⟩

open Classical in
/-- The first occurrence of the given value. -/
def leader (b t x : ZFSet.{u}) :=
  if h : ∃ i, seq b t i = x then Nat.find h else 0

theorem leader_spec (h : x ∈ Set.range (seq b t)) :
    seq b t (leader b t x) = x ∧ ∀ k < leader b t x, seq b t k ≠ x := by
  classical
  have he : ∃ i, seq b t i = x := h
  rw [leader, dite_eq_left he]
  exact ⟨Nat.find_spec he, fun _ h ↦ Nat.find_min he h⟩

theorem leader_eq (h : x ∈ Set.range (seq b t)) (i : ℕ) :
    leader b t x = i ↔ seq b t i = x ∧ ∀ k < i, seq b t k ≠ x := by
  refine ⟨fun he ↦ he ▸ leader_spec h, fun ⟨hi, hp⟩ ↦ ?_⟩
  have ht := leader_spec h
  exact le_antisymm (le_of_not_gt fun hh ↦ ht.2 _ hh hi)
    (le_of_not_gt fun hh ↦ hp _ hh ht.1)

/-- The representative position corresponding to a basis index. -/
def source (b v t : ZFSet.{u}) (i : ℕ) := leader b t (seq v t i)

theorem Enumerates.at_source (h : Enumerates S B b v) (ht : t ∈ S) (i : ℕ) :
    seq b t (source b v t i) = seq v t i :=
  (leader_spec ((h.eq ht) ▸ (show seq v t i ∈ Set.range (seq v t) from ⟨_, rfl⟩))).1

theorem Enumerates.source_code (h : Enumerates m.space m.tests b v) :
    m.Fn fun t _ ↦ source b v t := by
  have hh : m.Arith fun t _ (p : ℕ × ℕ) ↦ seq b t p.2 = seq v t p.1 :=
    same_term h.original h.toArray (q := id) (.var 0)
  have he : m.Arith fun t _ (p : ℕ × ℕ) ↦ ∀ k < p.2, ¬ seq b t k = seq v t p.1 := by
    apply Arith.all
    have hp : m.Simple (fun p : (ℕ × ℕ) × ℕ ↦ (p.1.1, p.2)) :=
      Simple.id.fst.fst.pair Simple.id.snd
    have ha := Arith.not hh
    apply Arith.imp (Arith.lt Simple.id.snd.fn Simple.id.fst.snd.fn)
    with_reducible exact Arith.pull ha hp
  refine (hh.and he).of_iff fun t ht _ _ p ↦ ?_
  have hp : seq v t p.1 ∈ Set.range (seq b t) := by
    rw [← h.eq ht]
    exact ⟨_, rfl⟩
  exact (leader_eq hp p.2).symm

end Germ

end TopologyByExample.Forcing.CaptureSmall
