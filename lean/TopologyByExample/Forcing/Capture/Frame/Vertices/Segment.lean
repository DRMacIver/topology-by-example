/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Rule
public import TopologyByExample.Forcing.Model.FunctionValues
import Mathlib.Data.Set.Finite.Range

/-!
# Increasing unions of forests and seals

A finite tuple of trees from a nonempty segment is already a tuple in one
of its stages. In particular all its coordinates are present together with
any specified earlier seal. This proves predensity in the union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b : Plan V}
  {B α β ξ η r m p : ZFSet.{u}}

/-- Forest at the end of a stage. -/
abbrev trees (r ξ : ZFSet.{u}) : ZFSet.{u} := apply (apply r ξ) (zfNat 0)

/-- Seals at the end of a stage. -/
abbrev marks (r ξ : ZFSet.{u}) : ZFSet.{u} := apply (apply r ξ) (zfNat 1)

/-- Vertex chosen at a stage. -/
abbrev point (r ξ : ZFSet.{u}) : ZFSet.{u} := apply (apply r ξ) (zfNat 2)

/-- Forest through all stages strictly below the given ordinal. -/
abbrev prior (B r α : ZFSet.{u}) : ZFSet.{u} := history B 0 α r

/-- Seals through all stages strictly below the given ordinal. -/
abbrev earlier (r α : ZFSet.{u}) : ZFSet.{u} := history ∅ 1 α r

/-- A valid initial segment, possibly all the way up to the first uncountable ordinal. -/
structure Segment (b : Plan V) (B r α : ZFSet.{u}) : Prop where
  base : Forest V B
  mem : r ∈ V
  index : α ∈ V
  ord : ZFSet.IsOrdinal α
  step : ∀ ξ ∈ α, Rule b B ξ r (apply r ξ)

/-- Membership in the prior seals has no initial contribution. -/
theorem mem_earlier : p ∈ earlier r α ↔ ∃ ξ ∈ α, p ∈ marks r ξ := by
  rw [earlier, mem_history, or_iff_right (ZFSet.notMem_empty p)]

/-- Trees of an earlier stage lie in the union. -/
theorem trees_prior (h : ξ ∈ α) : trees r ξ ⊆ prior B r α :=
  fun _ ht ↦ mem_history.mpr (.inr ⟨_, h, ht⟩)

/-- Seals of an earlier stage lie in the union. -/
theorem marks_earlier (h : ξ ∈ α) : marks r ξ ⊆ earlier r α :=
  fun _ ht ↦ mem_earlier.mpr ⟨_, h, ht⟩

namespace Segment

variable (s : Segment b B r α)
include s

/-- Forests increase along the history. -/
theorem inc (hη : η ∈ α) (h : ξ ∈ η) : trees r ξ ⊆ trees r η :=
  fun _ ht ↦ (s.step _ hη).inc (trees_prior h ht)

/-- Seals increase along the history. -/
theorem incK (hη : η ∈ α) (h : ξ ∈ η) : marks r ξ ⊆ marks r η :=
  fun _ ht ↦ (s.step _ hη).incK (marks_earlier h ht)

/-- Every tree from the union occurs at some stage, provided there is a stage. -/
theorem occurs (hξ : ξ ∈ α) {T : ZFSet.{u}} (ht : T ∈ prior B r α) :
    ∃ η ∈ α, T ∈ trees r η := by
  rcases mem_history.mp ht with ht | ht
  · exact ⟨_, hξ, (s.step _ hξ).inc (mem_history.mpr (.inl ht))⟩
  exact ht

/-- A common stage for two forests, retaining the first family of seals. -/
theorem joint (hξ : ξ ∈ α) (hη : η ∈ α) :
    ∃ β ∈ α, marks r ξ ⊆ marks r β ∧ trees r ξ ⊆ trees r β ∧ trees r η ⊆ trees r β := by
  rcases (s.ord.mem hξ).mem_trichotomous (s.ord.mem hη) with h | rfl | h
  · exact ⟨_, hη, s.incK hη h, s.inc hη h, fun _ h ↦ h⟩
  · exact ⟨_, hξ, fun _ h ↦ h, fun _ h ↦ h, fun _ h ↦ h⟩
  exact ⟨_, hξ, fun _ h ↦ h, fun _ h ↦ h, s.inc hξ h⟩

/-- A common stage for finitely many trees and any previously admitted seals. -/
theorem finite_stage (hξ : ξ ∈ α) {H : Set ZFSet.{u}} (hf : H.Finite)
    (hs : ∀ T ∈ H, T ∈ prior B r α) :
    ∃ η ∈ α, marks r ξ ⊆ marks r η ∧ ∀ T ∈ H, T ∈ trees r η := by
  induction H, hf using Set.Finite.induction_on with
  | empty => exact ⟨_, hξ, fun _ h ↦ h, fun _ h ↦ h.elim⟩
  | @insert T H _ _ ih =>
    obtain ⟨η, hη, he, h'⟩ := ih fun _ ht ↦ hs _ (Set.mem_insert_of_mem _ ht)
    obtain ⟨β, hβ, ht⟩ := s.occurs hξ (hs _ (Set.mem_insert _ _))
    obtain ⟨γ, hγ, h₁, h₂, h₃⟩ := s.joint hη hβ
    refine ⟨_, hγ, fun _ h ↦ h₁ (he h), fun U hu ↦ ?_⟩
    rcases hu with rfl | hu
    · exact h₃ ht
    exact h₂ (h' U hu)

/-- A finite tuple already belongs to a single stage retaining the given seals. -/
theorem tuple_stage (hξ : ξ ∈ α) (hm : m ∈ ZFSet.omega)
    (hp : ZFSet.IsFunc m (prior B r α) p) :
    ∃ η ∈ α, marks r ξ ⊆ marks r η ∧ ZFSet.IsFunc m (trees r η) p := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨f, hf, rfl⟩ := tuple_cases hp
  obtain ⟨η, hη, he, h⟩ := s.finite_stage hξ (Set.finite_range f)
    fun _ ⟨i, e⟩ ↦ e ▸ hf i
  exact ⟨_, hη, he, tuple_func fun i ↦ h _ ⟨i, rfl⟩⟩

/-- The union is again a forest. -/
theorem forest : Forest V (prior B r α) := by
  have hj := s.base
  refine ⟨history_mem 0 hj.mem _ s.index _ s.mem, fun T ht ↦ ?_,
    mem_history.mpr (.inl hj.full), fun T ht t htt ↦ ?_, fun S hs T ht ↦ ?_⟩
  · rcases mem_history.mp ht with ht | ⟨ξ, hξ, ht⟩
    · exact hj.sub ht
    exact (s.step _ hξ).forest.sub ht
  · rcases mem_history.mp ht with ht | ⟨ξ, hξ, ht⟩
    · exact mem_history.mpr (.inl (hj.cone _ ht _ htt))
    exact trees_prior hξ ((s.step _ hξ).forest.cone _ ht _ htt)
  rcases ZFSet.eq_empty_or_nonempty α with h | ⟨ξ, hξ⟩
  · have h' {T} (ht : T ∈ prior B r α) : T ∈ B :=
      (mem_history.mp ht).resolve_right fun ⟨_, hξ, _⟩ ↦ ZFSet.notMem_empty _ (h ▸ hξ)
    exact mem_history.mpr (.inl (hj.union _ (h' hs) _ (h' ht)))
  obtain ⟨β, hβ, hs⟩ := s.occurs hξ hs
  obtain ⟨η, hη, ht⟩ := s.occurs hξ ht
  obtain ⟨γ, hγ, -, h₁, h₂⟩ := s.joint hβ hη
  exact trees_prior hγ ((s.step _ hγ).forest.union _ (h₁ hs) _ (h₂ ht))

/-- All previous seals remain predense in the union. -/
theorem seals : Seals V (prior B r α) (earlier r α) := by
  intro z hz
  obtain ⟨ξ, hξ, hz⟩ := mem_earlier.mp hz
  obtain ⟨m, hm, D, hd, rfl, h⟩ := (s.step _ hξ).sealed _ hz
  refine ⟨_, hm, _, hd, rfl, fun _ he ↦ isFunc_mono_right (h.1 _ he) (trees_prior hξ), fun p hp ↦
    ?_⟩
  obtain ⟨η, hη, hsub, hp'⟩ := s.tuple_stage hξ hm hp
  obtain ⟨d, hD, hh⟩ := ((s.step _ hη).sealed.get (hsub hz)).2.2.2 _ hp'
  exact ⟨_, hD, fun _ hi ↦ (hh _ hi).mono (trees_prior hη)⟩

end Segment

end TopologyByExample.Forcing.CaptureVertices
