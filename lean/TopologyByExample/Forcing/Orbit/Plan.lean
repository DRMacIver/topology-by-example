/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitHulls.Result
public import TopologyByExample.Forcing.OrbitSelection.Listing
import TopologyByExample.Forcing.OrbitTree.Result

/-!
# Preparing all the parameters in the ground model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel

/-- The ground data used throughout the iteration. The support and height
requirements are imposed on the fixed table before any order is chosen. -/
structure Plan (M : CTM.{u}) where
  /-- The numbered tree order. -/
  R : ZFSet.{u}
  /-- The tree table of decisions about individual bits. -/
  D : ZFSet.{u}
  /-- The action on tree labels. -/
  π : ZFSet.{u}
  /-- The set of possible branch nodes. -/
  N : ZFSet.{u}
  /-- Distinct real labels for the nodes. -/
  z : ZFSet.{u}
  /-- A numbering of nodes increasing with height along each branch. -/
  j : ZFSet.{u}
  /-- Labels for the finite support product over the group of changes. -/
  e : ZFSet.{u}
  /-- For each stage, the heights of elementary submodels containing it. -/
  C : ZFSet.{u}
  /-- Other label actions at designated stages, indexed by stage and then by change. -/
  Y : ZFSet.{u}
  /-- The table giving the action of every finite change on conditions. -/
  A : ZFSet.{u}
  /-- Names for sets of ordinals or binary relations. -/
  F : ZFSet.{u}
  /-- Names for the corresponding tests of common strict upper bounds. -/
  U : ZFSet.{u}
  /-- The schedule of stage types. -/
  k : ZFSet.{u}
  /-- Codes of finite sets of ordinals for the upper bound tests. -/
  c : ZFSet.{u}
  /-- The ordinal listing from which individual orders are selected. -/
  L : ZFSet.{u}
  gch : GCHIn M.carrier
  layout : Layout M.carrier R D π N z j e C Y
  table : Table M.carrier π e C Y A
  lists : OrbitList.Lists M F U k c
  fixed : OrbitHulls.Fixed M F U c C A
  listing : OrbitSelection.Listing M.carrier L

namespace Plan

variable {M : CTM.{u}}

theorem plain {p : Plan M} (h : p.Y = ∅) (α : ZFSet.{u}) : α ∉ dom p.Y :=
  h.symm ▸ outside_empty α

/-- All parameters can be chosen in advance, including the action at
every future stage and all the sets of positions for possible flips. -/
theorem exists_plan (hg : GCHIn M.carrier) (hd : DiamondIn M.carrier) :
    Nonempty (Plan M) := by
  obtain ⟨R, D, π, N, z, j, hs⟩ := OrbitTree.exists_start hd
  obtain ⟨F, U, k, c, hl⟩ := OrbitList.exists_lists hg
  obtain ⟨e, he⟩ := OrbitProduct.exists_codes M.carrier
  obtain ⟨L, hL⟩ := OrbitSelection.exists_list M.carrier
  obtain ⟨C, hc, -, hfix⟩ := OrbitHulls.exists_sets hl hs
  have l : Layout M.carrier R D π N z j e C ∅ := ⟨hs, he, hc, .empty⟩
  obtain ⟨A, ha⟩ := l.table
  exact ⟨⟨R, D, π, N, z, j, e, C, ∅, A, F, U, k, c, L, hg, l, ha, hl, hfix l ha, hL⟩⟩

end Plan

end TopologyByExample.Forcing.Orbit
