/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
public import TopologyByExample.Forcing.Capture.Iteration.Guides.Levels
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Lifting tests to a common level

Each countable set of stages uses only a bounded set of levels. The pullback
of a test to a higher level is itself a test since the projection is an
internal function between countable sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureGuides

open TransitiveModel

open Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {S X B Ω π α β γ C A g b z l k : ZFSet.{u}}

namespace Levels

variable (T : Levels V Ω π)
include T

/-- Comparability of levels. -/
theorem total (hα : α ∈ Ω) (hβ : β ∈ Ω) : α ⊆ β ∨ β ⊆ α :=
  ((T.ord hα).mem_or_subset (T.ord hβ)).imp_left fun h ↦ (T.ord hβ).isTransitive _ h

/-- Any countable set of levels has a common upper bound. -/
theorem bound (hA : A ∈ V) (hs : A ⊆ Ω) (hc : IsCountableIn V A) :
    ∃ β ∈ Ω, ∀ α ∈ A, α ⊆ β := by
  rcases T.height with rfl | rfl
  · let β := ZFSet.sUnion A
    have ho : ZFSet.IsOrdinal β := isOrdinal_sUnion fun _ ha ↦ T.ord (hs ha)
    have hb := isCountableIn_sUnion_of_isCountableIn hA hc fun α hα ↦
      isCountableIn_of_mem_aleph1In (hs hα)
    have hβ : β ∈ aleph1In V :=
      (ho.mem_or_subset isOrdinal_aleph1In).resolve_right fun h ↦
        not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem (sUnion_mem hA) h hb)
    exact ⟨β, hβ, fun α hα _ hx ↦ ZFSet.mem_sUnion.mpr ⟨α, hα, hx⟩⟩
  refine ⟨∅, T.zero, fun α hα ↦ ?_⟩
  rw [ZFSet.mem_singleton.mp (hs hα)]

/-- A countable internal set of steps has a common level, which may be
required to lie above a designated level. -/
theorem above (hB : B ∈ V) (hC : C ∈ V) (hs : C ⊆ ZFSet.prod Ω B)
    (hc : IsCountableIn V C) (hα : α ∈ Ω) :
    ∃ β ∈ Ω, α ⊆ β ∧ ∀ γ ∈ dom C, γ ⊆ β := by
  have hdom : dom C ⊆ Ω := by
    intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (ZFSet.pair_mem_prod.mp (hs hy)).1
  have hd : IsCountableIn V (dom C) := by
    refine SouslinPair.countable_of_relation (dom_mem hC) hC hc
      (R := fun x z ↦ ∃ y ∈ B, z = ZFSet.pair x y) (by zfdef) ?_ ?_
    · intro x hx
      obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact ⟨_, hy, y, (ZFSet.pair_mem_prod.mp (hs hy)).2, rfl⟩
    · rintro x - x' - z - ⟨y, -, rfl⟩ ⟨y', -, h⟩
      exact (ZFSet.pair_inj.mp h).1
  obtain ⟨γ, hγ, hg⟩ := T.bound (dom_mem hC) hdom hd
  rcases T.total hα hγ with h | h
  · exact ⟨γ, hγ, h, hg⟩
  exact ⟨α, hα, fun _ h ↦ h, fun i hi _ hx ↦ h (hg i hi hx)⟩

/-- The projection is an internal relation on letters. -/
theorem map_mem (hβ : β ∈ Ω) (hα : α ∈ Ω) :
    apply π (ZFSet.pair β α) ∈ V :=
  apply_mem T.mem (pair_mem (trans T.indices hβ) (trans T.indices hα))

/-- A measurable family of requests pulls back to each higher level. -/
theorem test (F : Frame V S X B) (hs : Stored V S B) (hβ : β ∈ Ω)
    (hα : α ∈ Ω) (he : α ⊆ β) (hg : g ∈ B) :
    Binary S B fun u l ↦ ∃ k ∈ ZFSet.omega,
      row (apply π (ZFSet.pair β α)) l k ∧ row g u k := by
  have h := F.alg
  have hω := F.naturals
  have hm := hs.pairs h (T.map_mem hβ hα) (T.func _ hβ _ hα he).1
  trace_def h [binary_row h hm, binary_row h hg]

/-- On actual letters this test reads the old request at the projection. -/
theorem test_iff (hβ : β ∈ Ω) (hα : α ∈ Ω) (he : α ⊆ β) (hl : l ∈ ZFSet.omega) :
    (∃ k ∈ ZFSet.omega, row (apply π (ZFSet.pair β α)) l k ∧ row g z k) ↔
      row g z (down π β α l) := by
  have hf := T.func _ hβ _ hα he
  refine ⟨fun ⟨k, _, h, h'⟩ ↦ ?_, fun h ↦ ⟨_, T.letter hβ hα he hl,
    pair_apply_mem_of_isFunc hf hl, h⟩⟩
  rw [down, apply_eq_of_mem (isFunction_of_isFunc hf) h]
  exact h'

/-- Code the pullback by a single measurable binary test. -/
theorem code (F : Frame V S X B) (hs : Stored V S B) (hβ : β ∈ Ω)
    (hα : α ∈ Ω) (he : α ⊆ β) (hg : g ∈ B) :
    ∃ b ∈ B, ∀ z ∈ S, ∀ l ∈ ZFSet.omega, row b z l ↔ row g z (down π β α l) :=
  ⟨_, (T.test F hs hβ hα he hg).test, fun _ hz _ hl ↦
    (row_code (Γ := fun u l ↦ ∃ k ∈ ZFSet.omega,
      row (apply π (ZFSet.pair β α)) l k ∧ row g u k) F.alg.toDomain hz (F.alg.nat hl)).trans
        (T.test_iff hβ hα he hl)⟩

end Levels

end TopologyByExample.Forcing.CaptureGuides
