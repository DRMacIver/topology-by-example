/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DisconnectedStabilizers
import all TopologyByExample.Theorems.DisconnectedStabilizers

/-!
# Trivial stabilizers, disconnections and homogeneity

On a disconnected space, a fixed-point-free homeomorphism must move a
point with trivial stabilizer across a clopen partition. This bounds
the size of the group by two. On a homogeneous space all stabilizers
are conjugate, so one trivial stabilizer gives unique homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.PointStabilizers

variable {X : Type*} [TopologicalSpace X]

/-- A disconnected space with a trivial point stabilizer and a fixed-point-free
homeomorphism has abelian homeomorphism group. -/
theorem abelian_of_not_hfpp (hd : ¬ PreconnectedSpace X)
    (hn : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X)
    (hf : ¬ HomeomorphismFixedPointProperty X) : AbelianHomeomorphismGroup X := by
  obtain ⟨x, hx⟩ := not_forall.mp hn
  have hi := injective_of_trivial hx
  obtain ⟨U, hu, hxu, y, hy⟩ := away hd x
  have hm : ∃ g : X ≃ₜ X, g x ∈ U := by
    by_contra hm
    apply hf
    constructor
    intro e
    have he := (crossing hi hu hxu e).resolve_right fun h ↦ hm ⟨e.symm, h.1⟩
    exact ⟨y, (clopen_injOn hi hu hxu hy (he y hy) (Quotient.sound ⟨e, rfl⟩)).symm⟩
  obtain ⟨g, hg⟩ := hm
  have h := two_of_crossing hi hu hxu hg
  refine ⟨fun e f ↦ ?_⟩
  rcases h e with rfl | rfl <;> rcases h f with rfl | rfl <;> rfl

/-- In a homogeneous space a single trivial point stabilizer implies
unique homogeneity. -/
theorem unique_of_homogeneous [HomogeneousSpace X]
    (hn : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    UniquelyHomogeneousSpace X := by
  obtain ⟨x, hx⟩ := not_forall.mp hn
  have hi := injective_of_trivial hx
  constructor
  intro y z
  obtain ⟨g, hg⟩ := HomogeneousSpace.out x y
  obtain ⟨f, hf⟩ := HomogeneousSpace.out y z
  refine ⟨f, hf, fun e he ↦ ?_⟩
  have h : g.trans e = g.trans f := hi (show e (g x) = f (g x) by rw [hg, he, hf])
  ext w
  simpa using congrArg (fun k : X ≃ₜ X ↦ k (g.symm w)) h

/-- Unique homogeneity on a nonempty space rules out nontrivial
stabilizers at all points. -/
theorem not_of_unique [UniquelyHomogeneousSpace X] (hne : ¬ IsEmpty X) :
    ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  intro h
  obtain ⟨e, he, hn⟩ := h x
  exact hn ((UniquelyHomogeneousSpace.out x x).unique he rfl)

/-- A nonempty rigid space cannot have nontrivial stabilizers everywhere. -/
theorem not_of_rigid [RigidSpace X] (hne : ¬ IsEmpty X) :
    ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  intro h
  obtain ⟨e, -, hn⟩ := h x
  exact hn (RigidSpace.out e)

/-- The condition on point stabilizers is vacuous for the empty space. -/
theorem of_isEmpty [IsEmpty X] :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X :=
  fun x ↦ isEmptyElim x

/-- A nonidentity homeomorphism fixing a point needs at least three points. -/
theorem three_of_nontrivial (hne : ¬ IsEmpty X)
    (h : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) : 3 ≤ #X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨e, he, hn⟩ := h x
  obtain ⟨y, hy⟩ : ∃ y, e y ≠ y := by
    by_contra! h
    exact hn (Homeomorph.ext h)
  have hxy : x ≠ y := by rintro rfl; exact hy he
  have hx : x ∉ ({e y, y} : Set X) :=
    fun h ↦ hxy ((h.elim fun h ↦ e.injective (he.trans h)) id)
  apply le_trans _ (mk_set_le ({x, e y, y} : Set X))
  rw [mk_insert hx, mk_insert (show e y ∉ ({y} : Set X) from hy), mk_singleton]
  norm_num

end TopologyByExample.PointStabilizers
