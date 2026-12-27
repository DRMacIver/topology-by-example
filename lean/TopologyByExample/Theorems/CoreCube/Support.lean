/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Transport of homeomorphism groups supported on a closed subspace

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

/-- A closed copy of `X` in `Y` on which all homeomorphisms of `Y` are supported.
Every homeomorphism of the copy extends by the identity. -/
structure Support (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The inclusion. -/
  inc : X → Y
  /-- Closedness is needed to restrict the compact tests. -/
  closed : IsClosedEmbedding inc
  /-- The extension correspondence. -/
  ext : (X ≃ₜ X) ≃ (Y ≃ₜ Y)
  /-- The action on the closed subspace. -/
  act : ∀ g x, ext g (inc x) = inc (g x)
  /-- All other points are fixed. -/
  fixed : ∀ g y, y ∉ range inc → ext g y = y

namespace Support

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] (H : Support X Y)

theorem refl : H.ext (Homeomorph.refl X) = Homeomorph.refl Y := by
  ext y
  by_cases hy : y ∈ range H.inc
  · obtain ⟨x, rfl⟩ := hy
    exact H.act _ _
  · exact H.fixed _ _ hy

theorem trans (g h : X ≃ₜ X) : H.ext (g.trans h) = (H.ext g).trans (H.ext h) := by
  ext y
  by_cases hy : y ∈ range H.inc
  · obtain ⟨x, rfl⟩ := hy
    simp only [Homeomorph.trans_apply, H.act]
  · rw [Homeomorph.trans_apply, H.fixed _ _ hy, H.fixed _ _ hy, H.fixed _ _ hy]

theorem symm (g : X ≃ₜ X) : H.ext g.symm = (H.ext g).symm := by
  ext y
  apply (H.ext g).injective
  change ((H.ext g.symm).trans (H.ext g)) y = _
  rw [← H.trans, Homeomorph.apply_symm_apply]
  simp [H.refl]

include H

theorem abelian : AbelianHomeomorphismGroup Y ↔ AbelianHomeomorphismGroup X := by
  constructor
  · intro h
    exact ⟨fun g k ↦ H.ext.injective (by rw [H.trans, H.trans, h.out])⟩
  · intro h
    refine ⟨fun g k ↦ ?_⟩
    obtain ⟨g, rfl⟩ := H.ext.surjective g
    obtain ⟨k, rfl⟩ := H.ext.surjective k
    rw [← H.trans, ← H.trans, h.out]

theorem countable : CountableHomeomorphismGroup Y ↔ CountableHomeomorphismGroup X := by
  constructor
  · intro h
    have := h.out
    exact ⟨H.ext.injective.countable⟩
  · intro h
    have := h.out
    exact ⟨H.ext.symm.injective.countable⟩

theorem iterate (g : X ≃ₜ X) (x : X) (n : ℕ) :
    (H.ext g : Y → Y)^[n] (H.inc x) = H.inc (g^[n] x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', iterate_succ_apply', ih, H.act]

theorem torsion : TorsionHomeomorphismGroup Y ↔ TorsionHomeomorphismGroup X := by
  constructor
  · intro h
    refine ⟨fun g ↦ ?_⟩
    obtain ⟨n, hn, he⟩ := h.out (H.ext g)
    refine ⟨n, hn, funext fun x ↦ H.closed.injective ?_⟩
    rw [← H.iterate, he]
    rfl
  · intro h
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨g, rfl⟩ := H.ext.surjective e
    obtain ⟨n, hn, he⟩ := h.out g
    refine ⟨n, hn, funext fun y ↦ ?_⟩
    by_cases hy : y ∈ range H.inc
    · obtain ⟨x, rfl⟩ := hy
      rw [H.iterate, he]
      rfl
    · exact iterate_fixed (H.fixed _ _ hy) n

/-- Nontrivial stabilizers are also detected on the supporting subspace. -/
theorem stabilizers [Nonempty X] :
    (∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl _) ↔
      ∀ x : X, ∃ g : X ≃ₜ X, g x = x ∧ g ≠ Homeomorph.refl _ := by
  constructor
  · intro h x
    obtain ⟨e, he, hne⟩ := h (H.inc x)
    obtain ⟨g, rfl⟩ := H.ext.surjective e
    rw [H.act] at he
    exact ⟨g, H.closed.injective he, fun hg ↦ hne (hg ▸ H.refl)⟩
  · intro h y
    by_cases hy : y ∈ range H.inc
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨g, hg, hn⟩ := h x
      exact ⟨H.ext g, (H.act _ _).trans (congrArg H.inc hg),
        fun he ↦ hn (H.ext.injective (he.trans H.refl.symm))⟩
    · obtain ⟨g, _, hn⟩ := h (Classical.arbitrary X)
      exact ⟨H.ext g, H.fixed _ _ hy, fun he ↦ hn (H.ext.injective (he.trans H.refl.symm))⟩

end Support

end TopologyByExample.CoreCube
