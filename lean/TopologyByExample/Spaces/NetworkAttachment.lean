/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointAttachment
public import TopologyByExample.Spaces.SineContinuumNetwork
public import TopologyByExample.Theorems.BlockWords
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle028

/-!
# Countable attachments of sine continuum networks

Using the same network as both spine and attached pieces gives a locally
connected space in which every path is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter TopologicalSpace

namespace TopologyByExample.NetworkAttachment

local notation "G" => SineContinuumNetwork.Space

theorem marks :
    ∃ (u : ℕ → G) (o : G), Tendsto u atTop (𝓝 o) ∧ ∀ n, u n ≠ o := by
  apply exists_tendsto_ne_of_not_discreteTopology
  intro hd
  obtain ⟨x,y,hxy⟩ := exists_pair_ne G
  have he := (show IsClopen ({y} : Set G) from
    ⟨isClosed_singleton,isOpen_discrete _⟩).eq_univ (singleton_nonempty y)
  exact hxy (show x ∈ ({y} : Set G) from he.symm ▸ mem_univ x)

/-- A nontrivial convergent sequence in the network. -/
abbrev seed : PointAttachment.Seed where
  carrier := G
  disp := SineContinuumNetwork.hasCountableDispersionSet
  origin := marks.choose_spec.choose
  seq := marks.choose
  ne := marks.choose_spec.choose_spec.2
  lim := marks.choose_spec.choose_spec.1

/-- Copies attached at the terms of a convergent sequence. -/
abbrev Comb := PointAttachment.Comb seed

/-- Copies attached at a single point. -/
abbrev Bouquet := PointAttachment.Bouquet seed

theorem comb_not_frechet : ¬ FrechetUrysohnSpace Comb := PointAttachment.comb_not_frechet

theorem bouquet_frechet : FrechetUrysohnSpace Bouquet := PointAttachment.bouquet_frechet

theorem bouquet_not_first : ¬ FirstCountableTopology Bouquet := PointAttachment.bouquet_not_first

end TopologyByExample.NetworkAttachment
