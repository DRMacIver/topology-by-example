/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Data

/-!
# Deciding bits of a matrix

A bit is marked if its witness is already present. It is forced negative if no extension
marks it and forced positive if no extension forces it negative. A condition keeps a row
valid if every finite pattern it can decide is realized by some branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)

/-- The condition is below a witness. -/
def Marked (R p i k : ZFSet.{u}) : Prop :=
  ∃ s ∈ P.P, P.Le p s ∧ ZFSet.pair s (ZFSet.pair i k) ∈ R

/-- No extension can witness the bit. -/
def Off (R p i k : ZFSet.{u}) : Prop :=
  ∀ r ∈ P.P, P.Le r p → ¬ Marked P R r i k

/-- Witnesses are dense below this condition. -/
def On (R p i k : ZFSet.{u}) : Prop :=
  ∀ r ∈ P.P, P.Le r p → ¬ Off P R r i k

/-- Every bit in the finite pattern is forced. -/
def Fixes (R p i U : ZFSet.{u}) : Prop :=
  ∀ s ∈ finSubsetsIn V (aleph1In V), ∀ t ∈ finSubsetsIn V (aleph1In V),
    U = ZFSet.pair s t → ∀ k ∈ s, (k ∈ t → On P R p i k) ∧ (k ∉ t → Off P R p i k)

/-- Every possible finite decision is consistent with the closed levels. -/
def Valid (H J R p i : ZFSet.{u}) : Prop :=
  ∀ r ∈ P.P, P.Le r p → ∀ U ∈ basic V (aleph1In V), Fixes P R r i U →
    ∃ j ∈ J, ZFSet.pair j U ∈ contacts V H J

/-- The entire row is decided. -/
def Pinned (R p i : ZFSet.{u}) : Prop :=
  ∀ k ∈ aleph1In V, On P R p i k ∨ Off P R p i k

/-- No extension decides the entire row. -/
def Fresh (R p i : ZFSet.{u}) : Prop :=
  ∀ r ∈ P.P, P.Le r p → ¬ Pinned P R r i

/-- Two rows are distinguished by opposite decisions. -/
def Apart (R p i j : ZFSet.{u}) : Prop :=
  ∃ k ∈ aleph1In V, (On P R p i k ∧ Off P R p j k) ∨ (Off P R p i k ∧ On P R p j k)

variable {P} {H J R p r s i j k t x y U : ZFSet.{u}}

theorem Marked.mono (h : Marked P R p i k) (hl : P.Le r p) : Marked P R r i k :=
  let ⟨s, hs, he, hw⟩ := h
  ⟨s, hs, hl.trans he, hw⟩

theorem Off.mono (h : Off P R p i k) (hl : P.Le r p) : Off P R r i k :=
  fun _ hs he ↦ h _ hs (he.trans hl)

theorem On.mono (h : On P R p i k) (hl : P.Le r p) : On P R r i k :=
  fun _ hs he ↦ h _ hs (he.trans hl)

theorem Marked.on (h : Marked P R p i k) : On P R p i k :=
  fun _ hr hl h' ↦ h' _ hr (.refl hr) (h.mono hl)

theorem On.not_off (h : On P R p i k) (hp : p ∈ P.P) : ¬ Off P R p i k :=
  h p hp (.refl hp)

theorem decide (hp : p ∈ P.P) (R i k : ZFSet.{u}) :
    ∃ r ∈ P.P, P.Le r p ∧ (Marked P R r i k ∨ Off P R r i k) := by
  by_cases h : Off P R p i k
  · exact ⟨p, hp, .refl hp, Or.inr h⟩
  unfold Off at h
  push Not at h
  obtain ⟨r, hr, hle, he⟩ := h
  exact ⟨r, hr, hle, Or.inl he⟩

theorem fixes_iff (hu : U ∈ basic V (aleph1In V)) :
    Fixes P R p i U ↔
      ∀ k ∈ fst U, (k ∈ snd U → On P R p i k) ∧ (k ∉ snd U → Off P R p i k) := by
  obtain ⟨he, hf, hs⟩ := mem_basic hu
  refine ⟨fun h ↦ h _ hf _ (mem_finSubsetsIn_of_subset aleph1In_mem hf hs) he, ?_⟩
  rintro h s _ t _ rfl
  rwa [fst_pair, snd_pair] at h

theorem Fixes.mono (h : Fixes P R p i U) (hl : P.Le r p) : Fixes P R r i U :=
  fun a ha b hb he k hk ↦ ⟨fun h' ↦ ((h a ha b hb he k hk).1 h').mono hl,
    fun h' ↦ ((h a ha b hb he k hk).2 h').mono hl⟩

theorem Valid.mono (h : Valid P H J R p i) (hl : P.Le r p) : Valid P H J R r i :=
  fun _ hs he ↦ h _ hs (he.trans hl)

theorem Pinned.mono (h : Pinned P R p i) (hl : P.Le r p) : Pinned P R r i :=
  fun _ hk ↦ (h _ hk).imp (·.mono hl) (·.mono hl)

theorem Fresh.mono (h : Fresh P R p i) (hl : P.Le r p) : Fresh P R r i :=
  fun _ hs he ↦ h _ hs (he.trans hl)

theorem Apart.mono (h : Apart P R p i j) (hl : P.Le r p) : Apart P R r i j :=
  let ⟨k, hk, he⟩ := h
  ⟨k, hk, he.imp (fun h ↦ ⟨h.1.mono hl, h.2.mono hl⟩) (fun h ↦ ⟨h.1.mono hl, h.2.mono hl⟩)⟩

theorem Valid.possible (hv : Valid P H J R p i) (hp : p ∈ P.P) (h : System V H J)
    (hu : U ∈ basic V (aleph1In V)) (hf : Fixes P R p i U) :
    ∃ x ∈ branches V H, Hits x U :=
  (h.possible_iff hu).mp (hv _ hp (.refl hp) _ hu hf)

/-- A condition can decide the pattern on a given finite set. -/
theorem fixes_extension (hp : p ∈ P.P) (R i : ZFSet.{u})
    (hs : s ∈ finSubsetsIn V (aleph1In V)) :
    ∃ r ∈ P.P, P.Le r p ∧ ∃ x ∈ finSubsetsIn V (aleph1In V), x ⊆ s ∧
      Fixes P R r i (ZFSet.pair s x) := by
  have ex (S : Set ZFSet.{u}) (hf : S.Finite) :
      ∃ r ∈ P.P, P.Le r p ∧ ∀ k ∈ S, On P R r i k ∨ Off P R r i k := by
    induction S, hf using Set.Finite.induction_on with
    | empty => exact ⟨p, hp, .refl hp, fun _ h ↦ h.elim⟩
    | @insert k S _ _ ih =>
      obtain ⟨q, hq, hqp, he⟩ := ih
      obtain ⟨r, hr, hrq, hh⟩ := decide hq R i k
      refine ⟨r, hr, hrq.trans hqp, ?_⟩
      rintro j (rfl | hj)
      · exact hh.imp_left (·.on)
      exact (he _ hj).imp (·.mono hrq) (·.mono hrq)
  have hf := finite_of_mem_finSubsetsIn aleph1In_mem hs
  obtain ⟨r, hr, hl, he⟩ := ex _ hf
  let x := ZFSet.sep (On P R r i) s
  have hxs : x ⊆ s := ZFSet.sep_subset
  have hx := mem_finSubsetsIn_of_subset aleph1In_mem hs hxs
  refine ⟨r, hr, hl, x, hx, hxs, (fixes_iff (pair_mem_basic.mpr ⟨hs, hx, hxs⟩)).mpr ?_⟩
  rw [fst_pair, snd_pair]
  exact fun k hk ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦
    (he _ hk).resolve_left (fun h' ↦ h (ZFSet.mem_sep.mpr ⟨hk, h'⟩))⟩

/-- Each row can be classified as pinned or fresh. -/
theorem classify (hp : p ∈ P.P) (R i : ZFSet.{u}) :
    ∃ r ∈ P.P, P.Le r p ∧ (Pinned P R r i ∨ Fresh P R r i) := by
  by_cases h : Fresh P R p i
  · exact ⟨p, hp, .refl hp, Or.inr h⟩
  unfold Fresh at h
  push Not at h
  obtain ⟨r, hr, hl, he⟩ := h
  exact ⟨r, hr, hl, Or.inl he⟩

end TopologyByExample.Forcing.SplittingLimit.Frame
