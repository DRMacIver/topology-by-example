/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Index
public import TopologyByExample.Forcing.PartitionForcing.Hereditary

/-!
# A list of all small positive tables

Each small relation is used arbitrarily late. Decisions are dense at
every stage since the table entries themselves are legal conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Edges.{u}}
variable {p q b c B a t w : ZFSet.{u}}

/-- A decision with a prescribed bit. The empty set codes no. -/
def Says (B c p a w : ZFSet.{u}) : Prop :=
  (w = ∅ ∧ No B c p a) ∨ (w ≠ ∅ ∧ Yes B c p a)

theorem Says.mono (h : Says B c p a w) (hs : p ⊆ q) : Says B c q a w :=
  h.imp (fun h ↦ ⟨h.1, h.2.mono hs⟩) (fun h ↦ ⟨h.1, h.2.mono hs⟩)

theorem Says.same (h : Says B c p a w) {e : ZFSet.{u}} (he : Says B c p e w) :
    Same B c p e a := by
  rcases h with h | h <;> rcases he with he | he
  · exact .inr ⟨he.2, h.2⟩
  · exact (he.1 h.1).elim
  · exact (h.1 he.1).elim
  · exact .inl ⟨he.2, h.2⟩

namespace Edges

/-- The legal parts of all small relations occur cofinally. -/
structure Book (D : Edges.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (B : ZFSet.{u}) :
    Prop extends D.Tables V B (aleph2In V) where
  /-- A table can be assigned to any small relation past any prescribed bound. -/
  lists : ∀ R ∈ PartitionForcing.Small V, ∀ α ∈ aleph2In V, ∃ c ∈ aleph2In V, α ⊆ c ∧
    ∀ x ∈ aleph1In V, ∀ t, D.Legal V B c t →
      (ZFSet.pair x t ∈ apply B c ↔ ZFSet.pair x t ∈ R)

theorem Valid.book (h : D.Valid V) (hg : GCHIn V) : ∃ B, D.Book V B := by
  obtain ⟨f, hf, hfn, hlist⟩ := exists_book hg
  obtain ⟨B, hB, hindex⟩ := h.index aleph2In_mem isOrdinal_aleph2In hf
  refine ⟨B, hB, fun R hR α hα ↦ ?_⟩
  obtain ⟨c, hc, hαc, hp⟩ := hlist R hR α hα
  refine ⟨c, hc, hαc, ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hfn) hp]
  exact hindex c hc

theorem Tables.decide (h : D.Tables V B b) (hc : c ∈ b) (hp : D.Legal V B c p)
    (a : ZFSet.{u}) :
    ∃ q, D.Legal V B c q ∧ p ⊆ q ∧ ∃ w ∈ ZFSet.omega, Says B c q a w := by
  by_cases hn : No B c p a
  · exact ⟨p, hp, fun _ hx ↦ hx, zfNat 0, zfNat_mem_omega 0, .inl ⟨rfl, hn⟩⟩
  unfold No at hn
  push Not at hn
  obtain ⟨t, ht, hx, hi⟩ := hn
  have hu := hp.union (h.earlier c hc t ht) hi
  exact ⟨_, hu, left_union _ _, zfNat 1, zfNat_mem_omega 1, .inr
    ⟨fun he ↦ ZFSet.notMem_empty (zfNat 0) (he ▸ zfNat_mem_iff.mpr (show 0 < 1 by decide)),
      t, ht, hx, right_union _ _⟩⟩

end Edges

end TopologyByExample.Forcing.VariableLadders
