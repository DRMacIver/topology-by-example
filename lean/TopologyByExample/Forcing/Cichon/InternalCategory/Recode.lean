/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Binary
public import TopologyByExample.Forcing.Cichon.InternalCategory.Charts

/-!
# Changing representations by a prefix embedding

If the input real admits arbitrarily long prefixes in the source table,
the union of the corresponding target graphs is a total function. Its
prefix tests agree exactly with the tests in the source.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection.Cantor

open ZFSet BooleanCategory Cylinder

/-- Prefix embeddings with values in the given alphabet. -/
structure Alphabet (X : Word → Word) (A : ZFSet.{u}) : Prop where
  /-- Prefixes are preserved and reflected. -/
  preserves : ∀ s t, X s <+: X t ↔ s <+: t
  /-- Long inputs give long outputs. -/
  length : ∀ s : Word, s.length ≤ (X s).length
  /-- The output uses the given alphabet. -/
  bound : ∀ s, ∀ k ∈ X s, zfNat k ∈ A

theorem natural : Alphabet.{u} id omega :=
  ⟨fun _ _ => Iff.rfl, fun _ => le_rfl, fun _ _ _ => zfNat_mem_omega _⟩

theorem binary : Alphabet.{u} encode (zfNat 2) :=
  ⟨prefix_encode, length_encode, fun s k h => zfNat_mem_iff.mpr (binary_encode s k h)⟩

/-- The real contains arbitrarily long prefixes of the required form. -/
def Unbounded (X : Word → Word) (f : ZFSet.{u}) : Prop :=
  ∀ n, ∃ s : Word, n < s.length ∧ graph (X s) ⊆ f

variable {X Y : Word → Word} {A B f g : ZFSet.{u}}

theorem Unbounded.representation (h : Unbounded X f) (hX : Alphabet X A)
    (hY : Alphabet Y B) (hf : IsFunc omega A f) :
    IsFunc omega B (recode X Y f) ∧ Along X Y f (recode X Y f) := by
  have hm (s : Word) (hs : graph (X s) ⊆ f) : graph (Y s) ⊆ recode X Y f :=
    fun _ hz => mem_recode.mpr ⟨s, hs, hz⟩
  have hg : IsFunc omega B (recode X Y f) := by
    constructor
    · intro z hz
      obtain ⟨s, _, he⟩ := mem_recode.mp hz
      obtain ⟨i, rfl⟩ := mem_range.mp he
      exact pair_mem_prod.mpr ⟨zfNat_mem_omega _, hY.bound s _ (List.getElem_mem i.isLt)⟩
    intro z hz
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
    obtain ⟨s, hn, hs⟩ := h n
    have hi := hn.trans_le (hY.length s)
    have he := Cylinder.entry.{u} (Y s) hi
    refine ⟨_, hm s hs he, fun a ha => ?_⟩
    obtain ⟨t, ht, ha⟩ := mem_recode.mp ha
    have hp {s t : Word} (hp : X s <+: X t) : graph.{u} (Y s) ⊆ graph (Y t) :=
      (prefix_iff _ _).mpr ((hY.preserves _ _).mpr ((hX.preserves _ _).mp hp))
    rcases comparable hf hs ht with hv | hv
    · obtain ⟨_, hv'⟩ := (entry_iff _ _ _).mp (hp hv he)
      exact ((entry_iff _ _ _).mp ha).choose_spec.trans hv'.symm
    · exact ((entry_iff _ _ _).mp (hp hv ha)).choose_spec
  refine ⟨hg, fun s => ⟨hm s, fun hs => ?_⟩⟩
  obtain ⟨t, hn, ht⟩ := h (Y s).length
  have hp := prefix_in hg hs (hm t ht) (hn.le.trans (hY.length t))
  have hi := (prefix_iff.{u} _ _).mpr ((hX.preserves _ _).mpr ((hY.preserves _ _).mp hp))
  exact fun _ hz => ht (hi hz)

theorem unbounded_natural (hf : IsFunc omega omega f) : Unbounded id f := by
  obtain ⟨x, hx⟩ := readsReal_of_func hf
  intro n
  exact ⟨initial x (n + 1), by rw [initial_length]; exact Nat.lt_succ_self _,
    (begins_iff hx _).mpr (begins_initial _ _)⟩

end TopologyByExample.Forcing.Reflection.Cantor
