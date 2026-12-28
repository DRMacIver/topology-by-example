/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.PurePairs

/-!
# Restrictions of functions as a bounded formula

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- `q = restrict p β` as a bounded formula in `q`, `p` and `β`. -/
theorem pureDelta0_isRestrict (qIdx pIdx βIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ qIdx = restrict (ρ pIdx) (ρ βIdx)) := by
  have h1 : PureDelta0 (fun ρ =>
      ∀ z ∈ ρ qIdx, z ∈ ρ pIdx ∧ ∃ γ v, z = ZFSet.pair γ v ∧ γ ∈ ρ βIdx) :=
    PureDelta0.ball qIdx ((PureDelta0.mem 0 (pIdx + 1)).and
      (PureDelta0.bex_pair 0 (PureDelta0.mem 1 (βIdx + 3))))
  have h2 : PureDelta0 (fun ρ =>
      ∀ z ∈ ρ pIdx, ∀ γ v, z = ZFSet.pair γ v → γ ∈ ρ βIdx → z ∈ ρ qIdx) :=
    PureDelta0.ball pIdx (PureDelta0.ball_pair 0
      ((PureDelta0.mem 1 (βIdx + 3)).imp (PureDelta0.mem 2 (qIdx + 3))))
  refine (h1.and h2).of_iff fun ρ => ?_
  constructor
  · rintro ⟨hf, hb⟩; ext z; rw [mem_restrict]
    exact ⟨fun hz => let ⟨hp, γ, v, heq, hγ⟩ := hf z hz; ⟨hp, γ, hγ, v, heq⟩,
      fun ⟨hp, γ, hγ, v, heq⟩ => hb z hp γ v heq hγ⟩
  · intro heq; rw [heq]
    exact ⟨fun z hz => let ⟨hp, γ, hγ, v, heq'⟩ := mem_restrict.mp hz; ⟨hp, γ, v, heq', hγ⟩,
      fun z hp γ v heq' hγ => mem_restrict.mpr ⟨hp, γ, hγ, v, heq'⟩⟩

end TopologyByExample.Forcing
