/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Decode

/-!
# Uniqueness of the product interpretation

Each relation defining the interpretation is single valued.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode

open Forcing Forcing.TransitiveModel Atoms

variable {V : Set ZFSet.{u}}
  {g t n x y z d L T : ZFSet.{u}}

theorem Match.unique {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : ∀ {a b c}, R a b → R a c → b = c) (h : Match R x y) (k : Match R x z) :
    y = z := by
  ext u
  constructor
  · intro hu
    obtain ⟨v, hv, h⟩ := h.2 u hu
    obtain ⟨w, hw, k⟩ := k.1 v hv
    exact hr k h ▸ hw
  intro hu
  obtain ⟨v, hv, k⟩ := k.2 u hu
  obtain ⟨w, hw, h⟩ := h.1 v hv
  exact hr h k ▸ hw

theorem Graph.unique (h : Graph g t n x) (k : Graph g t n y) : x = y :=
  ZFSet.ext fun z ↦ ⟨fun hz ↦ (k.2 z (h.1 hz)).2 ((h.2 z (h.1 hz)).1 hz),
    fun hz ↦ (h.2 z (k.1 hz)).2 ((k.2 z (k.1 hz)).1 hz)⟩

theorem Names.subset (h : Names g t x) (k : Names g t y) : x ⊆ y := by
  intro w hw
  obtain ⟨hne, n, hn, hg⟩ := h.2.2 w hw
  obtain ⟨a, ha⟩ := w.eq_empty_or_nonempty.resolve_left hne
  obtain ⟨u, hu, hk⟩ := k.2.1 n hn a (hg.1 ha) ((hg.2 a (hg.1 ha)).1 ha)
  exact hk.unique hg ▸ hu

theorem Names.unique (h : Names g t x) (k : Names g t y) : x = y :=
  ZFSet.ext fun _ ↦ ⟨fun hz ↦ h.subset k hz, fun hz ↦ k.subset h hz⟩

theorem Leaf.unique (h : Leaf V g x y) (k : Leaf V g x z) : y = z := by
  obtain ⟨i, _, t, _, K, _, rfl, rfl, h⟩ := h
  obtain ⟨j, _, t', _, K', _, he, rfl, k⟩ := k
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
  exact congrArg _ (h.unique k)

theorem Slot.unique (h : Slot V g x y) (k : Slot V g x z) : y = z := by
  obtain ⟨i, _, t, _, K, _, rfl, rfl, h⟩ := h
  obtain ⟨j, _, t', _, K', _, he, rfl, k⟩ := k
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
  exact congrArg _ (Match.unique (R := Leaf V g) (fun h k ↦ h.unique k) h k)

theorem Item.unique (hd : ZFSet.IsOrdinal d) (h : Item V d L g x y) (k : Item V d L g x z) :
    y = z := by
  obtain ⟨i, _, t, _, K, _, rfl, rfl, h⟩ := h
  obtain ⟨j, _, t', _, K', _, he, rfl, k⟩ := k
  obtain ⟨he', rfl⟩ := ZFSet.pair_inj.1 he
  obtain rfl := label_injective hd he'
  exact congrArg _ (h.unique k)

variable [TransitiveModel V]

theorem Value.unique (hd : ZFSet.IsOrdinal d) (hy : y ∈ V) (hz : z ∈ V)
    (h : Value V d L g T x y) (k : Value V d L g T x z) : y = z := by
  rcases h with h | ⟨rfl, h⟩ <;> rcases k with k | ⟨rfl, k⟩
  exacts [Match.unique (R := Item V d L g) (fun i j ↦ Item.unique hd i j) h.1 k.1,
    (k ⟨_, hy, h⟩).elim,
    (h ⟨_, hz, k⟩).elim, rfl]

theorem Value.empty : Value V d L g T ∅ ∅ := by
  left
  have hf : IsFunction (∅ : ZFSet.{u}) := by
    constructor <;> simp
  exact ⟨⟨by simp, by simp⟩, isFiniteIn_empty, hf, by simp [dom_empty]⟩

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode
