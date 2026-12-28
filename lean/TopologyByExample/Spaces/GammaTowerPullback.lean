/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerChain

/-!
# Pulling chains back along finite-to-one surjections

Cofinite inclusion and hitting survive pulling back traces. The
surjection also preserves strictness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Function


/-- The labelling of a countable set by a countable set, using every
label and using each one only finitely often. -/
structure Labelling where
  /-- The integer assigned to a position. -/
  read : ℕ → ℕ
  /-- Every label occurs. -/
  onto : Surjective read
  /-- Each label has finitely many occurrences. -/
  fibre : ∀ n, (read ⁻¹' {n}).Finite

namespace Labelling

variable (q : Labelling)

theorem preimage_finite {S : Set ℕ} (h : S.Finite) : (q.read ⁻¹' S).Finite := by
  apply (h.biUnion fun n _ ↦ q.fibre n).subset
  exact fun n hn ↦ mem_biUnion (show q.read n ∈ S from hn) rfl

theorem image_infinite {S : Set ℕ} (h : S.Infinite) : (q.read '' S).Infinite :=
  fun he ↦ h ((q.preimage_finite he).subset (subset_preimage_image _ _))

theorem preimage_infinite {S : Set ℕ} (h : S.Infinite) : (q.read ⁻¹' S).Infinite := by
  intro he
  have hm := he.image q.read
  rw [image_preimage_eq _ q.onto] at hm
  exact h hm

/-- The chain of all positions whose labels belong to the original trace. -/
def pull (C : Chain) : Chain where
  part i := q.read ⁻¹' C.part i
  infinite i := q.preimage_infinite (C.infinite i)
  mono _ _ h := q.preimage_finite (C.mono h)
  strict _ _ h := q.preimage_infinite (C.strict h)

theorem pull_hits (C : Chain) (h : C.Hits) : (q.pull C).Hits := by
  intro S hs
  obtain ⟨i, hi⟩ := h _ (q.image_infinite hs)
  refine ⟨i, fun he ↦ hi ((he.image q.read).subset ?_)⟩
  rintro _ ⟨⟨n, hn, rfl⟩, hm⟩
  exact ⟨n, ⟨hn, hm⟩, rfl⟩

end Labelling

end TopologyByExample.GammaTowers
