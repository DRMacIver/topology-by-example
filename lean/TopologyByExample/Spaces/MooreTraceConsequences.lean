/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceEmbedding
public import TopologyByExample.Spaces.MooreTraceWeight
public import TopologyByExample.Theorems.TinyBundle009
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Closed discrete sets and coarser metrics

A large closed discrete set in the original space gives the same obstruction
in its separable extension. A coarser metric would restrict to the old part.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem closed_discrete {κ : Cardinal} (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ κ ≤ #D) :
    ∃ D : Set M.Space, IsClosed D ∧ IsDiscrete D ∧ κ ≤ #D := by
  obtain ⟨D, hc, hd, hs⟩ := h
  exact ⟨_, M.old_closed D hc, hd.image M.embedding.isEmbedding.isInducing,
    hs.trans_eq (mk_image_eq M.old_injective).symm⟩

theorem not_normal (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) :
    ¬ NormalSpace M.Space :=
  not_normalSpace_of_exists_closed_discrete_continuum_le (M.closed_discrete h)

theorem not_countably_paracompact (h : ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) :
    ¬ CountablyParacompactSpace M.Space :=
  not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le (M.closed_discrete h)

theorem not_submetrizable (h : ¬ SubmetrizableSpace X) : ¬ SubmetrizableSpace M.Space := by
  intro hy
  exact h (Factors.submetrizable M.embedding.isEmbedding)

theorem weight_c [h : WeightAtMostContinuum X] : WeightAtMostContinuum M.Space :=
  ⟨(M.weight_iff aleph0_le_continuum).mpr h.out⟩

end TopologyByExample.MooreTraces.Data
