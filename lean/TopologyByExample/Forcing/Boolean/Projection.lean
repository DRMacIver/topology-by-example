/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.RegularOpen
public import Mathlib.Order.Hom.CompleteLattice

/-!
# Forcing projections

A surjection which lifts strengthenings gives a complete Boolean embedding by
inverse image. This is useful when forgetting coordinates has a particularly
simple description on conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

namespace RO

variable {P Q : Type*} [Preorder P] [Preorder Q]

/-- A monotone surjection lifting strengthenings up to a further strengthening. -/
structure IsProjection (r : Q → P) : Prop where
  mono : Monotone r
  onto : Function.Surjective r
  lift : ∀ q p, p ≤ r q → ∃ q' ≤ q, r q' ≤ p

namespace IsProjection

variable {r : Q → P} (hr : IsProjection r)

include hr in
theorem regular_preimage (a : RO P) : IsRegular (fun q => r q ∈ a) := by
  refine ⟨fun _ _ h => mem_of_le (hr.mono h), fun q h => mem_of_dense fun p hp => ?_⟩
  obtain ⟨t, ht, htp⟩ := hr.lift q p hp
  obtain ⟨s, hs, hsa⟩ := h t ht
  exact ⟨r s, (hr.mono hs).trans htp, hsa⟩

/-- Inverse image of a regular open under the projection. -/
def pre (a : RO P) : RO Q :=
  ofPred _ (hr.regular_preimage a)

theorem mem_pre {a : RO P} {q : Q} : q ∈ hr.pre a ↔ r q ∈ a :=
  mem_ofPred _

/-- A projection gives a complete homomorphism in the opposite direction. -/
def pull : CompleteLatticeHom (RO P) (RO Q) where
  toFun := hr.pre
  map_sSup' S := by
    ext q
    rw [hr.mem_pre, mem_sSup, mem_sSup]
    constructor
    · intro h t ht
      obtain ⟨p, hp, a, ha, hpa⟩ := h (r t) (hr.mono ht)
      obtain ⟨s, hs, hsp⟩ := hr.lift t p hp
      exact ⟨s, hs, hr.pre a, ⟨a, ha, rfl⟩, hr.mem_pre.mpr (mem_of_le hsp hpa)⟩
    · intro h p hp
      obtain ⟨t, ht, htp⟩ := hr.lift q p hp
      obtain ⟨s, hs, _, ⟨a, ha, rfl⟩, hsa⟩ := h t ht
      exact ⟨r s, (hr.mono hs).trans htp, a, ha, hr.mem_pre.mp hsa⟩
  map_sInf' S := by
    ext q
    rw [hr.mem_pre, sInf_eq_iInf, sInf_eq_iInf]
    simp only [mem_iInf, Set.forall_mem_image, hr.mem_pre]

theorem mem_pull {a : RO P} {q : Q} : q ∈ hr.pull a ↔ r q ∈ a :=
  hr.mem_pre

theorem pull_injective : Function.Injective hr.pull := by
  intro a b h
  ext p
  obtain ⟨q, rfl⟩ := hr.onto p
  rw [← hr.mem_pull, ← hr.mem_pull, h]

end IsProjection

end RO

end TopologyByExample.Forcing
