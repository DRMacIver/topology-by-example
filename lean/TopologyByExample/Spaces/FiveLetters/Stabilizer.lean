/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Triples
import Mathlib.Tactic.FinCases

/-!
# Permuting the indices of one factor

Three-fold transitivity means that the action of each setwise
stabiliser on the three elements is the full symmetric group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Equiv Function

namespace TopologyByExample.FiveLetters

/-- An ordered triple which will specify the two commuting elements. -/
def seed : Fin 3 → Letter := ![4, 0, 2]

/-- The set of letters corresponding to the chosen triple. -/
def chosen : Triple := ⟨{4, 0, 2}, by decide +kernel⟩

theorem chosen_moved : blocks flip chosen ≠ chosen := by
  intro he
  have hh := (blocks_mem flip chosen 0).mpr (show (0 : Letter) ∈ chosen.val by decide +kernel)
  rw [he] at hh
  exact (show flip 0 ∉ chosen.val by decide +kernel) hh

theorem chosen_labels : ∃ i j, label chosen i = 4 ∧ label chosen j = 0 := by
  obtain ⟨i, hi⟩ := (mem_iff_label chosen 4).mp (by decide +kernel)
  obtain ⟨j, hj⟩ := (mem_iff_label chosen 0).mp (by decide +kernel)
  exact ⟨i, j, hi, hj⟩

namespace Rich

variable {Γ : Type*} [Group Γ] {ρ : Γ →* Perm Letter} (h : Rich ρ)
include h

theorem listed (f : Fin 3 → Letter) (hf : Injective f) :
    ∃ g, ∀ i, ρ g (seed i) = f i := by
  obtain ⟨g, ha, hb, hc⟩ := h.triple (f 0) (f 1) (f 2)
    (hf.ne (by decide)) (hf.ne (by decide)) (hf.ne (by decide))
  refine ⟨g, fun i ↦ ?_⟩
  fin_cases i
  · exact ha
  · exact hb
  exact hc

theorem stabilizer (s : Triple) (σ : Perm (Fin 3)) :
    ∃ g, blocks (ρ g) s = s ∧ shuffle (ρ g) s = σ := by
  obtain ⟨a, ha⟩ := h.listed _ (label_inj s)
  obtain ⟨b, hb⟩ := h.listed (label s ∘ σ) ((label_inj s).comp σ.injective)
  let g := b * a⁻¹
  have act (i : Fin 3) : ρ g (label s i) = label s (σ i) := by
    rw [← ha, show g = b * a⁻¹ from rfl, map_mul, map_inv, Perm.mul_apply,
      show (ρ a)⁻¹ = (ρ a).symm from rfl, Equiv.symm_apply_apply]
    exact hb i
  have fix : blocks (ρ g) s = s := by
    apply Subtype.ext
    ext z
    obtain ⟨u, rfl⟩ := (ρ g).surjective z
    rw [blocks_mem, mem_iff_label, mem_iff_label]
    constructor
    · rintro ⟨i, rfl⟩
      exact ⟨σ i, (act i).symm⟩
    rintro ⟨i, hi⟩
    obtain ⟨j, rfl⟩ := σ.surjective i
    exact ⟨j, (ρ g).injective ((act j).trans hi)⟩
  refine ⟨g, fix, Equiv.ext fun i ↦ label_inj s ?_⟩
  have hi := label_shuffle (ρ g) s i
  rwa [fix, act] at hi

end Rich

end TopologyByExample.FiveLetters
