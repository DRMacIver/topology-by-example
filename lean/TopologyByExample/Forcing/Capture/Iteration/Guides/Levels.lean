/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Ordinary
public import TopologyByExample.Forcing.Capture.Frame.Base.SelectLists
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple

/-!
# Systems of countable levels

At a tree stage the letters at one height project onto the letters at each
earlier height. To include the fan case use one level and the identity
projection. A tree guide is allowed to select an individual node.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π I α β γ D C U A g b z t l k : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}

open PartitionForcing

/-- A model ultrafilter on the letters, possibly principal. -/
structure Ultra (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u}) : Prop where
  /-- The entire alphabet belongs to the filter. -/
  top : ZFSet.omega ∈ U
  /-- Members are internal sets of letters. -/
  sub : U ⊆ powersetIn V ZFSet.omega
  /-- Every member contains a letter. -/
  witness : ∀ A ∈ U, ∃ l ∈ ZFSet.omega, l ∈ A
  /-- Closure under intersection. -/
  inter : ∀ A ∈ U, ∀ B ∈ U, A ∩ B ∈ U
  /-- Every subset in the model is decided. -/
  ultra : ∀ A ∈ powersetIn V ZFSet.omega, A ∈ U ∨ ZFSet.omega \ A ∈ U

/-- A free ultrafilter in particular satisfies the ordinary ultrafilter laws. -/
theorem Ultra.of_free (h : Narrow.IsUltra V U) : Ultra V U where
  top := h.top
  sub := h.sub
  witness A ha := by
    obtain ⟨l, hl, -, he⟩ := h.unbounded A ha _ ZFSet.omega_zero
    exact ⟨_, hl, he⟩
  inter := h.inter
  ultra := h.ultra

/-- Letter sets identified by the generated filter are members. -/
theorem Ultra.of_large (h : Ultra V U) (ha : A ∈ powersetIn V ZFSet.omega)
    (hl : Large U fun l ↦ l ∈ A) : A ∈ U := by
  refine (h.ultra A ha).resolve_right fun hn ↦ ?_
  obtain ⟨b, hb, he⟩ := hl
  obtain ⟨l, -, h⟩ := h.witness _ (h.inter _ hb _ hn)
  exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp h).2).2 (he l (ZFSet.mem_inter.mp h).1)

/-- Any two eventual assertions hold at a common letter. -/
theorem Ultra.both (h : Ultra V U) {R T : ZFSet.{u} → Prop} (hr : Large U R)
    (ht : Large U T) : ∃ l ∈ ZFSet.omega, R l ∧ T l := by
  obtain ⟨A, ha, he⟩ := hr
  obtain ⟨B, hb, he'⟩ := ht
  obtain ⟨l, hl, hs⟩ := h.witness _ (h.inter _ ha _ hb)
  exact ⟨l, hl, he _ (ZFSet.mem_inter.mp hs).1, he' _ (ZFSet.mem_inter.mp hs).2⟩

/-- The letter at level `α` determined by a letter at level `β`. -/
def down (π β α l : ZFSet.{u}) := apply (apply π (ZFSet.pair β α)) l

/-- Countable levels related by commuting surjections. -/
structure Levels (V : Set ZFSet.{u}) [TransitiveModel V] (Ω π : ZFSet.{u}) : Prop where
  /-- The tree case or the one-level case. -/
  height : Ω = aleph1In V ∨ Ω = {∅}
  /-- The system belongs to the model. -/
  mem : π ∈ V
  /-- Projections are total functions. -/
  func : ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β →
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (apply π (ZFSet.pair β α))
  /-- Every node lifts to each higher level. -/
  onto : ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β →
    ∀ k ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega, down π β α l = k
  /-- Projection to the same level does nothing. -/
  refl : ∀ β ∈ Ω, ∀ l ∈ ZFSet.omega, down π β β l = l
  /-- Projection factors at each intermediate level. -/
  comp : ∀ γ ∈ Ω, ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β → β ⊆ γ →
    ∀ l ∈ ZFSet.omega, down π β α (down π γ β l) = down π γ α l

/-- Lifting a test to a higher level preserves and reflects positivity. -/
def Stable (Ω π : ZFSet.{u}) (P : (ZFSet.{u} → Prop) → Prop) : Prop :=
  ∀ β ∈ Ω, ∀ α ∈ Ω, α ⊆ β → ∀ R, P (fun l ↦ R (down π β α l)) ↔ P R

namespace Levels

variable (T : Levels V Ω π)
include T

/-- The index set belongs to the model. -/
theorem indices : Ω ∈ V := by
  rcases T.height with rfl | rfl
  · exact aleph1In_mem
  · exact singleton_mem (empty_mem V)

/-- Level zero occurs. -/
theorem zero : ∅ ∈ Ω := by
  rcases T.height with rfl | rfl
  · exact omega_subset_aleph1In ZFSet.omega_zero
  · exact ZFSet.mem_singleton.mpr rfl

/-- Levels are countable ordinals. -/
theorem small : Ω ⊆ aleph1In V := by
  rcases T.height with rfl | rfl
  · exact fun _ h ↦ h
  intro x hx
  exact (ZFSet.mem_singleton.mp hx) ▸ omega_subset_aleph1In ZFSet.omega_zero

/-- Every level is an ordinal. -/
theorem ord (h : α ∈ Ω) : ZFSet.IsOrdinal α := isOrdinal_aleph1In.mem (T.small h)

/-- Projections preserve the alphabet. -/
theorem letter (hβ : β ∈ Ω) (hα : α ∈ Ω) (h : α ⊆ β) (hl : l ∈ ZFSet.omega) :
    down π β α l ∈ ZFSet.omega := apply_mem_codomain (T.func β hβ α hα h) hl

/-- Nonemptiness is stable. -/
theorem stable : Stable Ω π inhabited := by
  intro β hβ α hα h R
  constructor
  · rintro ⟨l, hl, he⟩
    exact ⟨_, T.letter hβ hα h hl, he⟩
  rintro ⟨k, hk, he⟩
  obtain ⟨l, hl, h'⟩ := T.onto β hβ α hα h k hk
  exact ⟨l, hl, by simpa only [h'] using he⟩

end Levels

/-- Hypotheses used for constructing one coherent family of ultrafilters. -/
structure Context (V : Set ZFSet.{u}) [TransitiveModel V] (S X B Ω π : ZFSet.{u})
    (P : (ZFSet.{u} → Prop) → Prop) (I : ZFSet.{u}) where
  /-- Tests support the configuration calculus. -/
  frame : Frame V S X B
  /-- The tests are stored inside the model. -/
  stored : Stored V S B
  /-- Positivity has the ideal and measurability properties. -/
  positive : Positive S B P
  /-- Positivity is tested by membership in an internal set. -/
  presents : Presents V P I
  /-- The levels form an inverse system. -/
  levels : Levels V Ω π
  /-- Pullback invariance. -/
  stable : Stable Ω π P

end TopologyByExample.Forcing.CaptureGuides
