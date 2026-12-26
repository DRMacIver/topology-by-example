/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.MotiveTest
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Lift

/-!
# Changing parameters and lifting letters

A projected parameter and a projection to a lower level can be
substituted simultaneously in variable and coefficient tables.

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

open CaptureGuides Program

variable {W π Ω α β : ZFSet.{u}} {p q : ZFSet.{u} → ZFSet.{u}}

/-- A measurable change of alphabet. -/
structure LetterMap (S B : ZFSet.{u}) (p : ZFSet.{u} → ZFSet.{u}) : Prop where
  /-- A letter maps to a letter. -/
  nat : ∀ ⦃l⦄, l ∈ ZFSet.omega → p l ∈ ZFSet.omega
  /-- The graph on the alphabet is a test. -/
  graph : Binary S B fun l k ↦ l ∈ ZFSet.omega ∧ p l = k

omit [TransitiveModel V] in
theorem identity (F : Frame V S X B) : LetterMap S B id := by
  have a := F.alg
  have hω := F.naturals
  exact ⟨fun _ h ↦ h, by unfold id; trace_def a⟩

theorem projection (F : Frame V S X B) (hs : Stored V S B)
    (T : Levels V Ω π) (hβ : β ∈ Ω) (hα : α ∈ Ω) (hle : α ⊆ β) :
    LetterMap S B (down π β α) := by
  have a := F.alg
  have hω := F.naturals
  have hm := hs.pairs a (T.map_mem hβ hα) (T.func _ hβ _ hα hle).1
  have hf := T.func _ hβ _ hα hle
  have he : Binary S B fun l k ↦ l ∈ ZFSet.omega ∧ row (apply π (ZFSet.pair β α)) l k := by
    trace_def a [binary_row a hm]
  refine ⟨fun _ ↦ T.letter hβ hα hle, Read.of_iff a.toDomain he fun ρ _ ↦
    and_congr_right fun hl ↦ ?_⟩
  exact ⟨fun h ↦ apply_eq_of_mem (isFunction_of_isFunc hf) h,
    fun h ↦ h ▸ graph hf hl⟩

theorem term_at (hq : Expr S q) {s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (h : Term S s) :
    Term S fun ρ ↦ q (s ρ) := fun e he ↦ hq.comp (h e he)

omit [TransitiveModel V] in
theorem change_array (F : Frame V S X B) (hf : Array S B f) (hq : Expr S q)
    (hp : LetterMap S B p) :
    ∃ g, Array S B g ∧ ∀ t ∈ S, ∀ l ∈ ZFSet.omega, atLetter g t l = atLetter f (q t) (p l) := by
  let R t l z := ∃ i ∈ ZFSet.omega, (l ∈ ZFSet.omega ∧ p l = i) ∧ row f (ZFSet.pair (q t) i) z
  have a := F.alg
  have hω := F.naturals
  have hr : Ternary S B R := by
    unfold R
    trace_def a [hp.graph, binary_row a hf.mem, term_at hq]
  have he t (ht : t ∈ S) l (hl : l ∈ ZFSet.omega) z :
      R t l z ↔ atLetter f (q t) (p l) = z := by
    rw [← hf.at_iff (hq.mem a.toDomain ht) (hp.nat hl)]
    exact ⟨fun ⟨_, _, ⟨_, h⟩, hh⟩ ↦ h.symm ▸ hh,
      fun h ↦ ⟨_, hp.nat hl, ⟨hl, rfl⟩, h⟩⟩
  have hh : Listing S B R := by
    refine ⟨hr, fun t ht l hl ↦ ?_⟩
    exact ⟨_, ⟨hf.name (hq.mem a.toDomain ht) (hp.nat hl), (he t ht l hl _).mpr rfl⟩,
      fun z hz ↦ ((he t ht l hl z).mp hz.2).symm⟩
  obtain ⟨g, hg, hh⟩ := array_of_listing a hω hh
  exact ⟨g, hg, fun t ht l hl ↦ ((he t ht l hl _).mp (hh t ht l hl)).symm⟩

omit [TransitiveModel V] in
theorem change_basis (F : Frame V S X B) (hv : Basis S B W v) (hq : Expr S q) :
    ∃ g, Basis S B W g ∧ ∀ t ∈ S, seq g t = seq v (q t) := by
  obtain ⟨g, hg, he⟩ := change_array F hv.toArray hq (identity F)
  have hh (t) (ht : t ∈ S) : seq g t = seq v (q t) :=
    funext fun i ↦ he t ht _ (zfNat_mem_omega i)
  refine ⟨g, ⟨hg, fun t ht ↦ ?_, fun t ht n ↦ ?_⟩, hh⟩
  · rw [hh t ht]
    exact hv.inj (hq.mem F.alg.toDomain ht)
  rw [hh t ht]
  exact hv.pool (hq.mem F.alg.toDomain ht) n

omit [TransitiveModel V] in
theorem change_table (F : Frame V S X B) (he : a ∈ B) (hq : Expr S q)
    (hp : LetterMap S B p) :
    ∃ e ∈ B, ∀ t ∈ S, ∀ l ∈ ZFSet.omega, ∀ y ∈ S,
      row e (ZFSet.pair t l) y ↔ row a (ZFSet.pair (q t) (p l)) y := by
  let R (z : ZFSet.{u}) := ∃ i ∈ ZFSet.omega,
    ((unpack (unpack z).1).2 ∈ ZFSet.omega ∧ p (unpack (unpack z).1).2 = i) ∧
      row a (ZFSet.pair (q (unpack (unpack z).1).1) i) (unpack z).2
  have ha := F.alg
  have hω := F.naturals
  have hr : Unary S B R := by
    unfold R
    trace_def ha [hp.graph, binary_row ha he, term_at hq]
  refine ⟨_, hr.test, fun t ht l hl y hm ↦ ?_⟩
  simp only [row, ZFSet.mem_sep, and_iff_right (ha.pair (ha.pair ht (ha.nat hl)) hm),
    R, unpack_pair, hl, true_and]
  exact ⟨fun ⟨_, _, h, hh⟩ ↦ h.symm ▸ hh, fun h ↦ ⟨_, hp.nat hl, rfl, h⟩⟩

end Germ

end TopologyByExample.Forcing.CaptureSmall
