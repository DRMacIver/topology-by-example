/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanNoWeak
public import TopologyByExample.Spaces.TransversalFanWeight
public import TopologyByExample.Spaces.TransversalFanLocals
public import TopologyByExample.Spaces.TransversalFanDiscrete
public import TopologyByExample.Spaces.TransversalFanMetric

/-!
# Incidence bounds for transversal fans

Finite or countable rows supply immediate cutoffs. A finite or countable
alphabet gives the corresponding bound by looking at the splitting coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans.Data

open Set Cardinal

variable {K : Type} (M : Data K)

/-- Each node is incident with finitely many tips. -/
def FiniteRows : Prop := ∀ u : M.Node, u.points.Finite

/-- Each node is incident with countably many tips. -/
def CountableRows : Prop := ∀ u : M.Node, u.points.Countable

theorem finiteRows_of_finite [Finite K] : M.FiniteRows :=
  fun u ↦ Set.Finite.of_finite_image (toFinite _) u.coord_injective

theorem countableRows_of_countable [Countable K] : M.CountableRows :=
  fun u ↦ u.countable

variable {M}

theorem FiniteRows.countable (h : M.FiniteRows) : M.CountableRows :=
  fun u ↦ (h u).countable

theorem FiniteRows.sharp (h : M.FiniteRows) : M.Sharp :=
  fun u _ _ ↦ (h u).subset inter_subset_left

theorem FiniteRows.metacompact (h : M.FiniteRows) : MetacompactSpace M.Space :=
  M.metacompact_iff.mpr ⟨fun _ ↦ 0, fun u ↦ (h u).subset fun _ hx ↦ hx.2⟩

theorem CountableRows.thin (h : M.CountableRows) : M.Thin :=
  fun u _ _ ↦ (h u).mono inter_subset_left

theorem CountableRows.cuts (h : M.CountableRows) : M.CountableCuts :=
  ⟨fun _ ↦ 0, fun u ↦ (h u).mono fun _ hx ↦ hx.2⟩

theorem CountableRows.pointCountable (h : M.CountableRows) : M.PointCountable :=
  M.pointCountable_iff.mpr h.cuts

theorem CountableRows.metaLindelof (h : M.CountableRows) : MetaLindelofSpace M.Space :=
  M.metaLindelof_iff.mpr h.cuts

theorem IncludesCountable.full (h : M.IncludesCountable) : M.Full :=
  full_of_pairs fun _ x y hs ↦ h _ _ hs.pair ((countable_singleton y).insert x)

theorem Sharp.hasWeak (h : M.Sharp) : M.HasWeak :=
  ⟨M.basis, M.isBasis, h.weaklyUniform⟩

theorem Full.large [Nontrivial K] (h : M.Full) :
    ∃ D : Set M.Space, IsClopen D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  obtain ⟨a⟩ := (inferInstance : Nonempty K)
  exact ⟨M.rank 0, M.rank_clopen _, M.rank_discrete _,
    (h.rank_lower (fun _ ↦ a) 0).trans (mk_le_mk_of_subset inter_subset_left)⟩

end TopologyByExample.TransversalFans.Data
