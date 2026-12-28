/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.Cover
public import TopologyByExample.Theorems.TwistedTorus.Torus

/-!
# The bundle projection and a single sheet

On a sheet of the base covering the only remaining identifications
are the lattice identifications in the hyperplane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwistedTorus

open Topology Set

variable {Γ X U ι : Type*} [Group Γ] [TopologicalSpace X] [TopologicalSpace U]
  [MulAction Γ U] {p : U → X} [Fintype ι] (ρ : Γ →* Equiv.Perm ι)
  (hp : IsQuotientCoveringMap p Γ)

/-- The bundle projection to the quotient of the first factor. -/
def projection (hp : IsQuotientCoveringMap p Γ) : Bundle ρ U → X :=
  Quotient.lift (fun z : U × Plane ι ↦ p z.1) (by
    intro x y h
    obtain ⟨g, rfl⟩ := (q_eq ρ).mp (show q ρ x = q ρ y from Quotient.sound h)
    exact hp.map_smul g.right)

theorem projection_q (x : U) (y : Plane ι) : projection ρ hp (q ρ (x, y)) = p x := rfl

theorem projection_continuous : Continuous (projection ρ hp) :=
  (q_quotient ρ).continuous_iff.mpr (hp.continuous.comp continuous_fst)

theorem projection_onto : Function.Surjective (projection ρ hp) := by
  intro x
  obtain ⟨u, rfl⟩ := hp.surjective x
  exact ⟨q ρ (u, 0), rfl⟩

variable {n : ℕ} (σ : Γ →* Equiv.Perm (Fin (n + 1)))

include hp

theorem sheet_eq {S : Set U} (hs : InjOn p S) (u w : S) (v z : Plane (Fin (n + 1))) :
    q σ (u.val, v) = q σ (w.val, z) ↔ u = w ∧ torusMap n v = torusMap n z := by
  rw [torus_eq, q_eq]
  constructor
  · rintro ⟨g, hg⟩
    have h : g.right • w.val = u.val := congrArg Prod.fst hg
    have hu : w = u := Subtype.ext
      (hs w.property u.property ((hp.map_smul g.right).symm.trans (congrArg p h)))
    subst u
    have := hp.isCancelSMul
    have hr : g.right = 1 := IsCancelSMul.right_cancel _ _ w.val (h.trans (one_smul _ _).symm)
    have hv : embed g.left.toAdd + permute (σ g.right) z = v := congrArg Prod.snd hg
    rw [hr, map_one, permute_one] at hv
    exact ⟨rfl, _, hv⟩
  · rintro ⟨rfl, k, rfl⟩
    refine ⟨shift σ k, ?_⟩
    change ((1 : Γ) • _, embed k + permute (σ 1) z) = _
    rw [one_smul, map_one, permute_one]

theorem sheet_onto {S : Set U} (u : U) (v : Plane (Fin (n + 1))) (h : p u ∈ p '' S) :
    ∃ w ∈ S, ∃ z, q σ (w, z) = q σ (u, v) := by
  obtain ⟨w, hw, he⟩ := h
  obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp he
  exact ⟨_, hw, _, (q_eq σ).mpr ⟨SemidirectProduct.inr g, rfl⟩⟩

end TopologyByExample.TwistedTorus
