/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ContactRigid.Realises
public import TopologyByExample.Spaces.ContactRigid.SparseAction
import TopologyByExample.Spaces.ContactRigid.Marked

/-!
# The marked contact topology of a sparse action

The homeomorphisms are the elements of the group. A convergent sequence of marked points detects
every nonidentity element, so the compact-open topology on the homeomorphism group is discrete.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.ContactRigid

/-- The points of a sparse action, to carry its marked contact topology. -/
@[nolint unusedArguments]
def MarkedContact (G X : Type) [Group G] [MulAction G X] : Type := X

namespace MarkedContact

variable {G X : Type} [Group G] [MulAction G X]

instance : MulAction G (MarkedContact G X) := inferInstanceAs (MulAction G X)

variable [h : SparseAction G X]

variable (G X) in
/-- The realisation theorem from which the topology is chosen. -/
theorem exists_topology : ∃ (_ : TopologicalSpace X), T2Space X ∧ PreconnectedSpace X ∧
    (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
    (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧ CompactOpenHomeoGroup X := by
  obtain ⟨D, hd, hf⟩ := h.sparse
  have := h.countable_group
  have := h.countable_points
  have := SparseAction.infinite G X
  exact marked_on hd h.transitive hf

/-- The marked contact topology. -/
noncomputable instance : TopologicalSpace (MarkedContact G X) := (exists_topology G X).choose

private theorem spec : T2Space (MarkedContact G X) ∧ PreconnectedSpace (MarkedContact G X) ∧
    (∀ g : G, Continuous (fun x : MarkedContact G X ↦ g • x)) ∧
    (∀ e : MarkedContact G X ≃ₜ MarkedContact G X, ∃ g : G, ∀ x, e x = g • x) ∧
    CompactOpenHomeoGroup (MarkedContact G X) :=
  (exists_topology G X).choose_spec

instance : T2Space (MarkedContact G X) := spec.1

instance : PreconnectedSpace (MarkedContact G X) := spec.2.1

instance realises : Realises G (MarkedContact G X) := ⟨spec.2.2.1, spec.2.2.2.1⟩

/-- The homeomorphism group is a topological group, indeed a discrete one. -/
theorem compactOpen : CompactOpenHomeoGroup (MarkedContact G X) := spec.2.2.2.2

/-- There are infinitely many points. -/
theorem infinite : Infinite (MarkedContact G X) := SparseAction.infinite G X

/-- The space is not finite. -/
theorem not_finite : ¬ Finite (MarkedContact G X) :=
  not_finite_iff_infinite.mpr infinite

/-- There are no other homeomorphisms than the elements of the countable group. -/
theorem countable_homeo : CountableHomeomorphismGroup (MarkedContact G X) :=
  have := SparseAction.countable_group (G := G) (X := X)
  Realises.countable G

/-- Transitivity gives homogeneity. -/
theorem homogeneous :
    HomogeneousSpace (MarkedContact G X) :=
  Realises.homogeneous G (SparseAction.transitive (G := G) (X := X))

/-- An action interchanging any two points gives a bihomogeneous space. -/
theorem bihomogeneous
    (swap : ∀ x y : X, ∃ g : G, g • x = y ∧ g • y = x) :
    BihomogeneousSpace (MarkedContact G X) :=
  Realises.bihomogeneous G swap

/-- A pair which cannot be interchanged obstructs bihomogeneity. -/
theorem not_bihomogeneous
    (no : ∃ x y : X, ∀ g : G, g • x = y → g • y ≠ x) :
    ¬ BihomogeneousSpace (MarkedContact G X) :=
  Realises.not_bihomogeneous G no

/-- Double transitivity gives strong 2-homogeneity. -/
theorem strongly_two
    (two : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v) :
    StronglyTwoHomogeneousSpace (MarkedContact G X) :=
  Realises.strongly_two G two

/-- Two unrelated pairs obstruct strong 2-homogeneity. -/
theorem not_strongly_two
    (no : ∃ x y u v : X, x ≠ y ∧ u ≠ v ∧ ∀ g : G, g • x = u → g • y ≠ v) :
    ¬ StronglyTwoHomogeneousSpace (MarkedContact G X) :=
  Realises.not_strongly_two G no

/-- If every element fixes a point then so does every homeomorphism. -/
theorem fixed_point
    (fix : ∀ g : G, ∃ x : X, g • x = x) :
    HomeomorphismFixedPointProperty (MarkedContact G X) :=
  Realises.fixed_point G fix

/-- An element moving every point is a homeomorphism without fixed points. -/
theorem not_fixed_point
    (free : ∃ g : G, ∀ x : X, g • x ≠ x) :
    ¬ HomeomorphismFixedPointProperty (MarkedContact G X) :=
  Realises.not_fixed_point G free

/-- Elements of finite order give a torsion homeomorphism group. -/
theorem torsion
    (per : ∀ g : G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1) :
    TorsionHomeomorphismGroup (MarkedContact G X) :=
  Realises.torsion G per

/-- An element of infinite order is a homeomorphism of infinite order. -/
theorem not_torsion
    (inf : ∃ g : G, ∀ n : ℕ, 0 < n → g ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup (MarkedContact G X) :=
  Realises.not_torsion G (SparseAction.faithful (G := G) X) inf

end MarkedContact

end TopologyByExample.ContactRigid
