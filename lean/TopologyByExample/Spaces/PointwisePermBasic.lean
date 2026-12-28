/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Perm.Basic
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Topology.Constructions
public import Mathlib.Data.Set.Countable

/-!
# Pointwise permutation groups

Consider subgroups of the symmetric group of an infinite set containing
all finitely supported permutations. Their topology is inherited from
the power of the set with the discrete topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

/-- The set of moved points, also for infinite permutations. -/
def moved {I : Type} (f : Perm I) := {x | f x ≠ x}

/-- A permutation group containing all finitary permutations. -/
structure Data where
  /-- The underlying set. -/
  I : Type
  /-- The set permuted is infinite. -/
  infinite : Infinite I
  /-- The subgroup of the full symmetric group. -/
  perms : Subgroup (Perm I)
  contains : ∀ f, (moved f).Finite → f ∈ perms

attribute [instance] Data.infinite

namespace Data

variable (d : Data)

/-- The group with pointwise convergence on the discrete set. -/
def Space := ↥d.perms

instance : Group d.Space := inferInstanceAs (Group d.perms)

/-- Forget the membership proof. -/
def act (g : d.Space) : Perm d.I := (show d.perms from g).val

/-- Construct an element from a permutation in the subgroup. -/
def ofPerm (f : Perm d.I) (h : f ∈ d.perms) : d.Space := (⟨f, h⟩ : d.perms)

/-- Construct an element from a finitely supported permutation. -/
def ofFinite (f : Perm d.I) (h : (moved f).Finite) : d.Space :=
  d.ofPerm f (d.contains f h)

theorem act_injective : Function.Injective d.act := by
  intro f g h
  exact Subtype.ext h

@[simp] theorem act_ofPerm (f : Perm d.I) (h) : d.act (d.ofPerm f h) = f := rfl

@[simp] theorem act_ofFinite (f : Perm d.I) (h) : d.act (d.ofFinite f h) = f := rfl

@[simp] theorem act_one : d.act 1 = 1 := rfl

@[simp] theorem act_mul (f g : d.Space) : d.act (f * g) = d.act f * d.act g := rfl

@[simp] theorem act_inv (f : d.Space) : d.act f⁻¹ = (d.act f)⁻¹ := rfl

/-- The pointwise coordinates in the discrete power. -/
def code (g : d.Space) (x : d.I) : WithDiscreteTopology d.I :=
  WithTopology.toTopology ⊥ (d.act g x)

instance : TopologicalSpace d.Space := TopologicalSpace.induced d.code inferInstance

theorem code_inj : Function.Injective d.code := by
  intro f g h
  apply d.act_injective
  ext x
  exact (WithTopology.equiv d.I ⊥).symm.injective (congrFun h x)

theorem embedding : IsEmbedding d.code :=
  ⟨⟨rfl⟩, d.code_inj⟩

end Data

end TopologyByExample.PointwisePerm
