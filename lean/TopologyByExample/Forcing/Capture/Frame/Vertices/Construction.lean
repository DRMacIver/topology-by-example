/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Segment
public import TopologyByExample.Forcing.PPoint.Recursion

/-!
# The transfinite recursion

At each countable ordinal the previous forest, the family of seals and the
previous vertices are countable. Thus the internal recursion rule can always
be satisfied. Its final union is a forest in which every seal is predense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b : Plan V}
  {B r α β ξ m D : ZFSet.{u}}

namespace Segment

variable (s : Segment b B r α)
include s

/-- Countably many stages give a countable forest. -/
theorem count (hb : IsCountableIn V B) (hc : IsCountableIn V α) :
    IsCountableIn V (prior B r α) :=
  history_countable s.base.mem hb s.index hc s.mem fun _ hξ ↦ (s.step _ hξ).count

/-- Countably many stages give a countable family of seals. -/
theorem countK (hc : IsCountableIn V α) : IsCountableIn V (earlier r α) :=
  history_countable (empty_mem V) isCountableIn_empty s.index hc s.mem
    fun _ hξ ↦ (s.step _ hξ).countK

/-- All previous vertices are internal Cantor reals. -/
theorem points : gather 2 α r ⊆ cantorRealsIn V := by
  intro x hx
  obtain ⟨ξ, hξ, rfl⟩ := mem_gather.mp hx
  exact (s.step _ hξ).vertex

/-- There is a valid record for the next stage of any countable segment. -/
theorem next (hb : IsCountableIn V B) (hc : IsCountableIn V α) :
    ∃ y ∈ states V, Rule b B α r y :=
  b.progress α s.forest (s.count hb hc) (history_mem 1 (empty_mem V) _ s.index _ s.mem)
    (s.countK hc) s.seals (gather_mem 2 _ s.index _ s.mem)
    (gather_countable 2 s.index hc s.mem) s.points

end Segment

/-- An internal sequence satisfying the construction requirements all the way to ω₁. -/
structure Construction (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- Bookkeeping plan guiding the transfinite recursion. -/
  plan : Plan V
  /-- Initial countable forest at stage zero. -/
  base : ZFSet.{u}
  /-- Transfinite sequence of stage records through `ω₁`. -/
  sequence : ZFSet.{u}
  initial : IsCountableIn V base
  all : Segment plan base sequence (aleph1In V)

/-- Diamond suffices for the construction. -/
theorem exists_construction (h : DiamondIn V) : Nonempty (Construction V) := by
  obtain ⟨b⟩ := exists_plan h
  obtain ⟨B, hb, hbc⟩ := exists_initial (V := V)
  obtain ⟨r, hr, hf, hrec⟩ := exists_recursion_of_definable aleph1In_mem
    isOrdinal_aleph1In states_mem empty_record (definable_rule b hb.mem)
  refine ⟨⟨b, B, r, hbc, hb, hr, aleph1In_mem, isOrdinal_aleph1In, ?_⟩⟩
  intro α
  induction α using ZFSet.inductionOn with
  | h α ih =>
    intro hα
    have ht := isOrdinal_aleph1In.isTransitive α hα
    have s : Segment b B r α := ⟨hb, hr, trans aleph1In_mem hα, isOrdinal_aleph1In.mem hα,
      fun ξ hξ ↦ ih ξ hξ (ht hξ)⟩
    obtain ⟨y, hy, h⟩ := s.next hbc (isCountableIn_of_mem_aleph1In hα)
    exact (rule_restrict b hf ht _).mp
      (hrec _ hα ⟨y, hy, (rule_restrict b hf ht _).mpr h⟩)

namespace Construction

variable (c : Construction V)

/-- The final forest. -/
def J : ZFSet.{u} := prior c.base c.sequence (aleph1In V)

/-- The final set of vertices. -/
def X : ZFSet.{u} := gather 2 (aleph1In V) c.sequence

/-- The forest at the start of stage `α`. -/
abbrev before (α : ZFSet.{u}) : ZFSet.{u} := prior c.base c.sequence α

/-- The set of vertices before stage `α`. -/
abbrev old (α : ZFSet.{u}) : ZFSet.{u} := gather 2 α c.sequence

/-- The construction up to any countable ordinal. -/
theorem segment (hα : α ∈ aleph1In V) : Segment c.plan c.base c.sequence α :=
  ⟨c.all.base, c.all.mem, trans aleph1In_mem hα, isOrdinal_aleph1In.mem hα,
    fun _ hξ ↦ c.all.step _ (isOrdinal_aleph1In.isTransitive.mem_trans hξ hα)⟩

/-- The final forest is closed under the required operations. -/
theorem forest : Forest V c.J := c.all.forest

/-- The forest at the start of a stage is closed under the required operations. -/
theorem start (hα : α ∈ aleph1In V) : Forest V (c.before α) := (c.segment hα).forest

/-- The forest before a countable ordinal is countable. -/
theorem count_before (hα : α ∈ aleph1In V) : IsCountableIn V (c.before α) :=
  (c.segment hα).count c.initial (isCountableIn_of_mem_aleph1In hα)

/-- Old forests lie in the final forest. -/
theorem sub (hα : α ∈ aleph1In V) : c.before α ⊆ c.J :=
  history_mono (isOrdinal_aleph1In.isTransitive _ hα)

/-- Each family sealed at a stage is predense in the final order. -/
theorem sealed (hα : α ∈ aleph1In V) (hd : ZFSet.pair m D ∈ marks c.sequence α) :
    Predense c.J m D := (c.all.seals.get (marks_earlier hα hd)).2.2

/-- All vertices are in the model. -/
theorem mem_X : c.X ∈ V := gather_mem 2 _ aleph1In_mem _ c.all.mem

/-- Every vertex is a Cantor real. -/
theorem points : c.X ⊆ cantorRealsIn V := c.all.points

/-- Earlier vertices form an internal set. -/
theorem mem_old (hα : α ∈ aleph1In V) : c.old α ∈ V :=
  gather_mem 2 _ (trans aleph1In_mem hα) _ c.all.mem

/-- Earlier vertices form a countable set. -/
theorem count_old (hα : α ∈ aleph1In V) : IsCountableIn V (c.old α) :=
  gather_countable 2 (trans aleph1In_mem hα) (isCountableIn_of_mem_aleph1In hα) c.all.mem

end Construction

end TopologyByExample.Forcing.CaptureVertices
