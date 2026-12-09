/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Data.Set.Countable
public import Mathlib.Algebra.Group.Equiv.Defs

/-!
# Korovin mappings: the definition

A map `f : G → X` from a group to a set is a *Korovin mapping* if every prescription of values
on a countable subset of `G` is realised by some translate of `f`: for every countable `M ⊆ G` and
every `h : G → X` there is `a ∈ G` with `f (m * a) = h m` for all `m ∈ M`. The terminology is that
of Arhangel'skii and Hušek, following Korovin's construction of pseudocompact quasitopological
groups, as recalled by Hernández and Tkachenko (Topology Appl. 153 (2006) 3615–3620, §2).

The *orbit map* sends `a` to the translate `x ↦ f (x * a)`; the Korovin group `KorovinGroup f`
is `G` with the topology induced by the orbit map from the product topology of `G → X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

variable {G X : Type*} [Group G]

/-- `f` is a *Korovin mapping*: every assignment of values on a countable subset of `G` is
realised by a translate of `f`. -/
def IsKorovin (f : G → X) : Prop :=
  ∀ M : Set G, M.Countable → ∀ h : G → X, ∃ a : G, ∀ m ∈ M, f (m * a) = h m

/-- The orbit map of `f`: `a` goes to the translate `x ↦ f (x * a)`. -/
def orbitMap (f : G → X) (a : G) : G → X := fun x ↦ f (x * a)

/-- The group `G` carrying the Korovin topology of `f`, the topology induced by the orbit map. -/
def KorovinGroup (_f : G → X) : Type _ := G

namespace KorovinGroup

variable {G : Type*} [CommGroup G] (f : G → X)

instance : CommGroup (KorovinGroup f) := inferInstanceAs (CommGroup G)

/-- The identification of the Korovin group with the underlying group. -/
def toGroup : KorovinGroup f ≃* G := MulEquiv.refl G

instance [TopologicalSpace X] : TopologicalSpace (KorovinGroup f) :=
  TopologicalSpace.induced (fun a : KorovinGroup f ↦ orbitMap f (toGroup f a)) inferInstance

end KorovinGroup

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits
