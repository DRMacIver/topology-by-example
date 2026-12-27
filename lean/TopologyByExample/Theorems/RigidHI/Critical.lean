/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.TwoPairs

/-!
# Minimal closed sets carrying a zero obstruction

A failure of extension into the punctured plane supplies a
prescribed function such that every extension has a zero.
Minimize the closed set in which a zero must occur.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open HyperspaceDimension

variable {X : Type*} [TopologicalSpace X]

/-- Prescribed nonvanishing data on a closed set. -/
structure Prescription (X : Type*) [TopologicalSpace X] where
  /-- Prescribed set. -/
  A : Set X
  /-- The data in the ambient space. -/
  g : C(X, ℂ)
  closed : IsClosed A
  ne : ∀ x ∈ A, g x ≠ 0

namespace Prescription

variable (P : Prescription X)

/-- Every solution to the prescribed equalities has a zero in K. -/
def forces (K : Set X) : Prop :=
  ∀ g : C(X, ℂ), EqOn g P.g P.A → ∃ x ∈ K, g x = 0

/-- A minimal closed set in which every extension has a zero. -/
def Critical (K : Set X) : Prop := Minimal (fun L ↦ IsClosed L ∧ P.forces L) K

theorem exists_forcing (h : ¬AvoidsZero X) : ∃ P : Prescription X, P.forces univ := by
  unfold AvoidsZero at h
  push Not at h
  obtain ⟨A, g, ha, hg, h⟩ := h
  refine ⟨⟨A, g, ha, hg⟩, fun f e ↦ ?_⟩
  by_contra! hf
  exact h f (fun x ↦ hf x trivial) e

theorem critical [CompactSpace X] (h : P.forces univ) : ∃ K, P.Critical K := by
  let S := {K | IsClosed K ∧ P.forces K}
  have hlo (c : Set (Set X)) (hc : c ⊆ S) (hl : IsChain (· ⊆ ·) c) (he : c.Nonempty) :
      ∃ K ∈ S, ∀ L ∈ c, K ⊆ L := by
    have : Nonempty c := he.to_subtype
    refine ⟨⋂ L : c, L.val, ⟨isClosed_iInter (fun L ↦ (hc L.property).1), ?_⟩,
      fun L hL ↦ iInter_subset _ (⟨L, hL⟩ : c)⟩
    intro g hg
    let F := fun L : c ↦ L.val ∩ g ⁻¹' {0}
    have hf (L : c) : IsClosed (F L) :=
      (hc L.property).1.inter (isClosed_singleton.preimage g.continuous)
    have hm {L T : c} (h : L.val ⊆ T.val) : F L ⊆ F T := fun _ hx ↦ ⟨h hx.1, hx.2⟩
    have hd : Directed (· ⊇ ·) F := by
      intro L T
      rcases hl.total L.property T.property with h | h
      · exact ⟨L, Subset.rfl, hm h⟩
      · exact ⟨T, hm h, Subset.rfl⟩
    have hn (L : c) : (F L).Nonempty := (hc L.property).2 g hg
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed F hd hn
      (fun L ↦ (hf L).isCompact) hf
    exact ⟨x, mem_iInter.mpr fun L ↦ (mem_iInter.mp hx L).1,
      (mem_iInter.mp hx (Classical.arbitrary c)).2⟩
  obtain ⟨K, _, hk⟩ := zorn_superset_nonempty S hlo univ ⟨isClosed_univ, h⟩
  exact ⟨K, hk⟩

namespace Critical

variable {P} {K : Set X}

theorem closed (h : P.Critical K) : IsClosed K := h.1.1

theorem nonempty (h : P.Critical K) : K.Nonempty := by
  obtain ⟨x, hx, _⟩ := h.1.2 P.g (fun _ _ ↦ rfl)
  exact ⟨x, hx⟩

theorem erase (h : P.Critical K) {L : Set X} (hl : IsClosed L)
    (hL : L ⊆ K) (he : ¬ K ⊆ L) :
    ∃ g : C(X, ℂ), EqOn g P.g P.A ∧ ∀ x ∈ L, g x ≠ 0 := by
  by_contra! hh
  exact he (h.2 ⟨hl, hh⟩ hL)

end Critical

end Prescription

end TopologyByExample.RigidHI
