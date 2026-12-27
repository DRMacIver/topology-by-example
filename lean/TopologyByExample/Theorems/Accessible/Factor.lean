/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Reversal

/-!
# The common contour factorization for pointed walks

Take the canonical lift and then bridge the marked excursions.
Its composite with every further walk preserving the second trace
has no negative departure. The construction is a discrete variant of
the common contour factorization of Ammerlaan, Anušić and Hoehn,
*The Nadler–Quinn problem for simplicial inverse systems*, Lemma 4.1.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

variable {t u v f g : ℤ → ℤ} {l r : ℕ}

theorem Plan.adjusted_walk (h : Plan t (left u) (right u) l r) :
    Walk (adjusted t u) :=
  (h.turn_leg h.first).join (h.turn_leg h.second)

theorem Plan.adjusted_value (h : Plan t (left u) (right u) l r) (i : ℤ) :
    t (adjusted t u i) = t (u i) := by
  unfold adjusted join
  split
  · rw [h.turn_value h.first, left, show -(i.natAbs : ℤ) = i by omega]
  rw [h.turn_value h.second, right, show (i.natAbs : ℤ) = i by omega]

theorem Plan.adjusted_inside (h : Plan t (left u) (right u) l r) (i : ℤ) :
    adjusted t u i ∈ inside l r := by
  unfold adjusted join
  split
  · exact (h.turn_band h.first).stay _
  exact (h.turn_band h.second).stay _

/-- If `f` and `f ∘ g` have the same traces, lift the composite through
the contours of `f` so that every further refinement preserving both
traces of `g` gives an oriented walk. -/
theorem common_factor (ht : Shape t l r) (hf : Walk f) (hg : Walk g)
    (he : Parallel t f) (he' : Parallel f (f ∘ g)) :
    ∃ s, Walk s ∧ (∀ i, s i ∈ inside l r) ∧ (∀ i, t (s i) = f (g i)) ∧
      ∀ v : ℤ → ℤ, Walk v → Parallel g (g ∘ v) → Oriented (s ∘ v) := by
  obtain ⟨a, ha, hb, hta⟩ := ht.lift hf he
  let u := a ∘ g
  have hu : Walk u := ha.comp hg
  have ht' : t ∘ right u = right (f ∘ g) := funext fun _ ↦ hta _
  have h : Plan t (left u) (right u) l r :=
    ⟨ht, ⟨hu.left, fun _ ↦ hb _⟩, ⟨hu.right, fun _ ↦ hb _⟩, by
      rw [ht']; exact he.2.trans he'.2⟩
  exact ⟨adjusted t u, h.adjusted_walk, h.adjusted_inside,
    fun i ↦ (h.adjusted_value i).trans (hta _), fun _ hv hv' ↦ h.oriented hv (hv'.comp a)⟩

end TopologyByExample.Accessible
