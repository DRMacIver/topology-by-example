/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermPartial
public import TopologyByExample.Spaces.PointwisePermTopology

/-!
# The dense finitary subgroup

Inside any cylinder one can choose a finitely supported permutation
whose support lies in the support of every member of that cylinder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

namespace Data

variable (d : Data)

/-- Permutations of finite support in the group. -/
def finitePart := {f : d.Space | (moved (d.act f)).Finite}

theorem approximate (g : d.Space) (F : Finset d.I) :
    ∃ f ∈ d.finitePart, f ∈ d.cyl g F ∧
      ∀ h ∈ d.cyl g F, moved (d.act f) ⊆ moved (d.act h) := by
  obtain ⟨p, hp, hs⟩ := PointwisePerm.extend (d.act g) F
  have hf : (moved p).Finite :=
    (F.finite_toSet.union (F.finite_toSet.image _)).subset hs
  have he : p '' (F : Set d.I) = d.act g '' (F : Set d.I) := image_congr hp
  rw [← he] at hs
  exact ⟨d.ofFinite _ hf, hf, hp, fun h hh ↦ support_minimal hs
    (fun x hx ↦ (hh x hx).trans (hp x hx).symm)⟩

theorem dense_finite : Dense d.finitePart := by
  intro g
  apply mem_closure_iff_nhds.mpr
  intro U hu
  obtain ⟨F, hf⟩ := d.refine hu
  obtain ⟨p, hp, hs, -⟩ := d.approximate g F
  exact ⟨p, hf hs, hp⟩

/-- Every element moves at most countably many points. -/
def Supported : Prop := ∀ g : d.Space, (moved (d.act g)).Countable

/-- All elements have finite support. -/
def Finitary : Prop := ∀ g : d.Space, (moved (d.act g)).Finite

/-- The group contains every countably supported permutation. -/
def ContainsCountable : Prop :=
  ∀ f : Equiv.Perm d.I, (moved f).Countable → f ∈ d.perms

/-- The group contains all permutations. -/
def Full : Prop := ∀ f : Equiv.Perm d.I, f ∈ d.perms

theorem Finitary.supported {d : Data} (h : d.Finitary) : d.Supported :=
  fun g ↦ (h g).countable

theorem Full.containsCountable {d : Data} (h : d.Full) : d.ContainsCountable :=
  fun f _ ↦ h f

end Data

end TopologyByExample.PointwisePerm
