/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Tame

/-!
# A basis and table sufficient for positive intersections

In the weaker positivity test, a prescribed finite set of low columns
can be folded into the older requests. A fixed number of higher
columns is handled uniformly by numerical selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Reserve

open Germ CaptureGuides Filter

variable {P J : Size.{u}} {K : Columns.{u}} {U a : ZFSet.{u}} {R : ZFSet.{u} → Prop}

variable (h : Reserve V P J K)
include h

theorem basic (hr : P R) : J R :=
  h.mono ((h.positive R).mp hr _ (mem_pool.mpr Small.empty)) fun _ _ he ↦ he.1

theorem extra (hr : P R) (ha : Small (aleph1In V) a) : P fun l ↦ R l ∧ K a l := by
  refine (h.positive _).mpr fun b hb ↦
    h.mono ((h.positive _).mp hr _ (mem_pool.mpr (ha.union (mem_pool.mp hb)))) fun l _ he ↦ ?_
  obtain ⟨h₁, h₂⟩ := (h.union _ _ _).mp he.2
  exact ⟨⟨he.1, h₁⟩, h₂⟩

theorem auxiliary (ha : a ∈ V) : ZFSet.sep (K a) ZFSet.omega ∈ V := by
  exact sep_mem_of_definable (by zfdef [h.definition]) omega_mem

theorem test (D : Frame V S X B) (hs : Stored V S B) (ha : a ∈ V) :
    Unary S B fun l ↦ l ∈ ZFSet.omega ∧ K a l := by
  have hm := hs.real D.alg (h.auxiliary ha) ZFSet.sep_subset
  exact Read.of_iff D.alg.toDomain (Read.pred D.alg hm (.var 0)) fun _ _ ↦ ZFSet.mem_sep

theorem eventual (hc : Positive S B P) (hu : Ultra V U)
    (hp : ∀ d ∈ U, P (fun l ↦ l ∈ d)) (ha : Small (aleph1In V) a) :
    ∀ᶠ l in letters hu, K a l := by
  have hm := trans (pool_mem aleph1In_mem) (mem_pool.mpr ha)
  rcases decides hu (h.auxiliary hm) ZFSet.sep_subset with he | he
  · exact he.mono fun _ hh ↦ (ZFSet.mem_sep.mp hh).2
  obtain ⟨b, hb, hh⟩ := he
  obtain ⟨l, hl, hl', hk⟩ := hc.witness (h.extra (hp b hb) ha)
  exact (hh l hl' (ZFSet.mem_sep.mpr ⟨hl, hk⟩)).elim

end Reserve

namespace Motive

open Language Germ Walsh Program

variable {W v t Z : ZFSet.{u}} {n p : ℕ} {P J : Size.{u}} {K : Columns.{u}}

open CaptureGuides Filter

/-- Passing the one table of tests ensures an intersection of positive
basic size after imposing the high columns. -/
theorem assure (D : Frame V S X B) (hs : Stored V S B)
    (hr : Reserve V P J K) (hq : Selects V (language D) J K)
    (hw : W ∈ B) (hω : ZFSet.omega ⊆ W)
    (A : Motive S B W n p) (e : Fin n → Bool) (d r k : ℕ) :
    ∃ ξ ∈ aleph1In V, ∃ v, Basis S B W v ∧ ∃ g ∈ B, ∀ t ∈ S,
      ∀ {U} (hu : Ultra V U), (∀ d ∈ U, P fun l ↦ l ∈ d) →
      A.Live hu t d → ∀ Z, Grade g t v Z → ∀ b, Beyond V ξ k b →
        J (fun l ↦ A.Fits t e r Z l ∧ K b l) := by
  obtain ⟨ξ, hξ, v, hv, g, hg, hh⟩ := test_signs D hs hr hq hw hω (A.refineAt D hs d) e r k
  refine ⟨_, hξ, v, hv, _, hg, fun t ht U hu hp ha Z hz b hb ↦ ?_⟩
  have hj : ∀ R, (∀ᶠ l in letters hu, R l) → J R := by
    rintro R ⟨a, ha, he⟩
    exact hr.mono (hr.basic (hp a ha)) fun _ _ h ↦ he _ h
  exact hr.mono (hh t ht d (ha.ready ht D hs hj) Z hz b hb)
    fun _ _ h ↦ ⟨⟨h.1.1.1, h.1.2⟩, h.2⟩

end Motive

end TopologyByExample.Forcing.CaptureSmall
