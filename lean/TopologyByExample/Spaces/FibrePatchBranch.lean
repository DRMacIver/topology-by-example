/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchBasic

/-!
# Choices of children at a labelled patch

A sequence approaches the central point in the coarser product.
The construction will further restrict each child patch to fit its
prescribed label neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Function Set Filter Topology PiNat TopologicalSpace
open TwinPatches (cyl_clopen)

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y]

/-- A fixed nested open neighbourhood base at every label. -/
def base (y : Y) : ℕ → Set Y := (nhds_basis_opens y).exists_antitone_subbasis.choose

theorem base_mem (y : Y) (n : ℕ) : y ∈ base y n :=
  ((nhds_basis_opens y).exists_antitone_subbasis.choose_spec.1 n).1

theorem base_open (y : Y) (n : ℕ) : IsOpen (base y n) :=
  ((nhds_basis_opens y).exists_antitone_subbasis.choose_spec.1 n).2

theorem base_shrink {y : Y} {U : Set Y} (hu : U ∈ 𝓝 y) :
    ∀ᶠ n in atTop, base y n ⊆ U :=
  (nhds_basis_opens y).exists_antitone_subbasis.choose_spec.2.eventually_subset hu

/-- A sequence of children with disjoint clopen neighbourhoods in the code. -/
structure Branch (Y : Type) where
  /-- The points at the centres of the attached patches. -/
  child : ℕ → Point Y
  /-- Disjoint clopen neighbourhoods of their codes. -/
  zone : ℕ → Set Code
  inside : ∀ n, (child n).1 ∈ zone n
  clopen : ∀ n, IsClopen (zone n)
  disjoint : Pairwise (Disjoint on zone)

namespace Branch

variable (q : Branch Y)

/-- A branch approaches a specified point in the product. -/
structure At (x : Point Y) : Prop where
  avoid : ∀ n, x.1 ∉ q.zone n
  shrink : ∀ U ∈ 𝓝 x.1, ∀ᶠ n in atTop, q.zone n ⊆ U
  label : ∀ n, (q.child n).2 ∈ base x.2 n

variable (x : Point Y) (n : ℕ) (P : Set (Point Y))

/-- The label values over an initial segment lie in the specified open. -/
def Fits (k : ℕ) : Prop :=
  ∀ z ∈ P, z.1 ∈ cylinder (q.child n).1 k → z.2 ∈ base x.2 n

/-- Choose a sufficiently long initial segment whenever possible. -/
def length : ℕ := by
  classical
  exact if h : ∃ k, q.Fits x n P k then h.choose else 0

/-- The clopen restriction for the child patch. -/
def block : Set Code := q.zone n ∩ cylinder (q.child n).1 (q.length x n P)

theorem inside_block : (q.child n).1 ∈ q.block x n P :=
  ⟨q.inside n, self_mem_cylinder _ _⟩

theorem clopen_block : IsClopen (q.block x n P) := (q.clopen n).inter (cyl_clopen _ _)

theorem small (h : q.At x) (hm : q.child n ∈ P) (ht : Tracks P)
    {z : Point Y} (hz : z ∈ P) (he : z.1 ∈ q.block x n P) : z.2 ∈ base x.2 n := by
  have hh : ∃ k, q.Fits x n P k := ht _ hm _ ((base_open _ _).mem_nhds (h.label n))
  have hp : q.Fits x n P (q.length x n P) := by
    rw [length, dite_eq_left hh]
    exact hh.choose_spec
  exact hp z hz he.2

end Branch

end TopologyByExample.FibrePatches
