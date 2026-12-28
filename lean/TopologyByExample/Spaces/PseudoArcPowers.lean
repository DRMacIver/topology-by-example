/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PseudoArcDiagonal
import TopologyByExample.Theorems.OperationAxis

/-!
# Continuous idempotent operations of arbitrary arity on the pseudo-arc

Every such operation is a projection. First find an axis along which
the operation is the identity, using the binary theorem and continuity
at a constant vector. Varying all the other coordinates gives a compact
connected family through the identity, so the output cannot change.

It follows that diagonal-preserving maps between powers, with a
prescribed homeomorphism on constants, are given by a reindexing
followed by that same homeomorphism in each coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.PseudoArcConstruction

variable {I J : Type*}

/-- A continuous operation fixing constant inputs is a coordinate
projection, with no bound on the number of inputs. -/
theorem operation_eq_coordinate {f : (I → Space) → Space} (hf : Continuous f)
    (hid : ∀ x, f (fun _ => x) = x) : ∃ i : I, ∀ t, f t = t i := by
  classical
  obtain ⟨p⟩ := (inferInstance : Nonempty Space)
  obtain ⟨i, hi⟩ :=
    exists_identity_axis (fun _ => operation_eq_projection) hf hid p
  let H (z : (I → Space) × Space) := f (update z.1 i z.2)
  have hH : Continuous H := hf.comp (continuous_update i)
  have hp (x) : H (fun _ => p, x) = x := by
    unfold H
    rw [hi _ (fun j h => update_of_ne h _ _), update_self]
  refine ⟨i, fun t => ?_⟩
  simpa [H] using identity_of_compact_family hH _ hp t (t i)

/-- In a nonempty power, every retraction onto the diagonal repeats
a single input coordinate throughout the output. -/
theorem power_diagonal_retraction [Nonempty I] {r : (I → Space) → I → Space}
    (hr : Continuous r) (hd : ∀ t i j, r t i = r t j)
    (hid : ∀ x, r (fun _ => x) = fun _ => x) :
    ∃ i : I, ∀ t j, r t j = t i := by
  obtain ⟨j⟩ := ‹Nonempty I›
  obtain ⟨i, hi⟩ := operation_eq_coordinate ((continuous_apply j).comp hr)
    (fun x => congrFun (hid x) j)
  exact ⟨i, fun t k => (hd t k j).trans (hi t)⟩

private theorem eq_of_eval {i k : I} (h : ∀ t : I → Space, t i = t k) : i = k := by
  classical
  by_contra hn
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Space
  exact hxy (by simpa [hn] using h (fun j => if j = k then y else x))

/-- A continuous map of powers taking constant vectors to constant
vectors by a prescribed homeomorphism applies that homeomorphism
after a unique reindexing. -/
theorem power_map {f : (I → Space) → J → Space} (hf : Continuous f) (e : Space ≃ₜ Space)
    (he : ∀ x, f (fun _ => x) = fun _ => e x) :
    ∃! σ : J → I, ∀ t j, f t j = e (t (σ j)) := by
  have hj (j : J) : ∃ i : I, ∀ t, f t j = e (t i) := by
    obtain ⟨i, hi⟩ := operation_eq_coordinate
      (e.symm.continuous.comp ((continuous_apply j).comp hf))
      (fun x => by simp [he])
    exact ⟨i, fun t => e.symm_apply_eq.mp (hi t)⟩
  choose σ hσ using hj
  refine ⟨σ, fun t j => hσ j t, fun τ hτ => funext fun j => eq_of_eval fun t => ?_⟩
  exact e.injective ((hτ t j).symm.trans (hσ j t))

/-- For a homeomorphism of powers, the coordinate reindexing forced by
a homeomorphism on constant vectors is bijective. -/
theorem power_homeomorph (f : (I → Space) ≃ₜ (J → Space)) (e : Space ≃ₜ Space)
    (he : ∀ x, f (fun _ => x) = fun _ => e x) :
    ∃ σ : J ≃ I, ∀ t j, f t j = e (t (σ j)) := by
  obtain ⟨σ, hσ, -⟩ := power_map f.continuous e he
  have he' (x) : f.symm (fun _ => x) = fun _ => e.symm x := by
    apply f.injective
    rw [f.apply_symm_apply, he, e.apply_symm_apply]
  obtain ⟨τ, hτ, -⟩ := power_map f.symm.continuous e.symm he'
  have hl : LeftInverse τ σ := by
    intro j
    apply eq_of_eval
    intro t
    have h := hσ (f.symm t) j
    rwa [f.apply_symm_apply, hτ, e.apply_symm_apply, eq_comm] at h
  have hr : RightInverse τ σ := by
    intro i
    apply eq_of_eval
    intro t
    have h := hτ (f t) i
    rwa [f.symm_apply_apply, hσ, e.symm_apply_apply, eq_comm] at h
  exact ⟨⟨σ, τ, hl, hr⟩, hσ⟩

end TopologyByExample.PseudoArcConstruction
