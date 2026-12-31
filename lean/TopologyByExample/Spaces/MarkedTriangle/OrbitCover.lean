/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Projection
public import TopologyByExample.Theorems.TriangleGroups.Dual.OrbitTrace

/-!
# Counting orbits under a kernel

Fix a surjective label homomorphism with a subgroup presenting its
kernel, and suppose that the kernel acts freely. Over a single group
orbit the kernel orbits are counted by the index of the point
stabilizer in the group of labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.TriangleGroups.Dual

open OrbitLefschetz

/-- A presentation of the kernel of a surjective label homomorphism. -/
structure OrbitCover (N G A : Type) [Group N] [Group G] [Group A] where
  /-- The map presenting the kernel. -/
  inc : N →* G
  /-- Labels. -/
  label : G →* A
  /-- Every label occurs. -/
  onto : Surjective label
  /-- The image is the kernel. -/
  kernel : ∀ g, label g = 1 ↔ ∃ n, inc n = g

namespace OrbitCover

variable {N G A S I : Type} [Group N] [Group G] [Group A] (Q : OrbitCover N G A)
  [MulAction N S] [MulAction G S] (π : Projection G S I)

/-- Compatibility of the two actions on the generators. -/
def Acts (S : Type) [MulAction N S] [MulAction G S] : Prop :=
  ∀ n (x : S), Q.inc n • x = n • x

theorem trivial (n) : Q.label (Q.inc n) = 1 := (Q.kernel _).mpr ⟨n, rfl⟩

variable (h : Q.Acts S)

/-- Each kernel orbit lies in one group orbit. -/
def base (h : Q.Acts S) : Orbits N S → I :=
  Quotient.lift π.label fun x y he ↦ by
    obtain ⟨n, hn⟩ := (show ∃ n : N, n • y = x from he)
    exact (π.orbit _ _).mpr ⟨Q.inc n, (h n y).trans hn⟩

theorem base_mk (x : S) : Q.base π h (orbitOf N x) = π.label x := rfl

theorem base_out (x : Orbits N S) : π.label x.out = Q.base π h x :=
  (Q.base_mk π h x.out).symm.trans (congrArg (Q.base π h) (Quotient.out_eq x))

/-- The kernel orbits lying over one group orbit. -/
abbrev Fibre (i : I) := {q : Orbits N S // Q.base π h q = i}

theorem translate (i : I) (q : Q.Fibre π h i) : ∃ g : G, g • π.lift i = q.val.out :=
  (π.orbit _ _).mp ((Q.base_out π h q.val).trans (q.property.trans (π.section_eq _).symm))

include h in
theorem orbit_eq (x y : S) : orbitOf N y = orbitOf N x ↔
    ∃ g : G, Q.label g = 1 ∧ g • x = y := by
  rw [orbitOf_eq]
  constructor
  · rintro ⟨n, hn⟩
    exact ⟨Q.inc n, Q.trivial n, (h n x).trans hn⟩
  · rintro ⟨g, hg, he⟩
    obtain ⟨n, rfl⟩ := (Q.kernel g).mp hg
    exact ⟨n, (h n x).symm.trans he⟩

end OrbitCover

end TopologyByExample.TriangleGroups.Dual
