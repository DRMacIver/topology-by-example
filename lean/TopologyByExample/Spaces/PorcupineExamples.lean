/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NetworkPorcupine
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Spaces.FiniteSupportSequences
public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.LeafBundle010
public import TopologyByExample.Spaces.LeafBundle013
public import TopologyByExample.Spaces.LeafBundle014
public import TopologyByExample.Spaces.SparseTwin029
public import TopologyByExample.Spaces.TinyBundle005
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Theorems.Compactness

/-!
# Two meagre porcupines

Placing eventually-zero sequences along the real line gives locally
path connected neighbourhoods. Placing rational arms along the Cantor
set gives totally disconnected ones.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.Porcupine

/-- Eventually-zero sequences attached at zero along the real line. -/
abbrev Sequences := Space ℝ (0 : FiniteSupportSequences)

/-- Rational arms attached at zero along the Cantor set. -/
abbrev Rationals := Space (ℕ → Bool) (0 : ℚ)

/-- Compact exhaustions on the spine and arms suffice. -/
theorem sigmaSequences : SigmaCompactSpace Sequences := by
  let := FiniteSupportSequences.sigmaCompactSpace
  infer_instance

/-- The arms are covered by finite-dimensional nowhere dense subspaces. -/
theorem meagreSequences : ¬¬IsMeagre (univ : Set Sequences) :=
  not_not.mpr (meagre FiniteSupportSequences.isMeagre_univ)

/-- Countability and the absence of isolated points suffice on the rational arms. -/
theorem meagreRationals : ¬¬IsMeagre (univ : Set Rationals) := by
  apply not_not.mpr
  apply meagre
  rw [← iUnion_of_singleton ℚ]
  exact isMeagre_iUnion fun x ↦
    (isClosed_singleton.isNowhereDense_iff.2 (interior_singleton x)).isMeagre

/-- Exhaust the rational arms by finite sets. -/
theorem sigmaRationals : SigmaCompactSpace Rationals := by
  have : SigmaCompactSpace ℚ := sigmaCompactSpace_of_countable
  infer_instance

/-- Cantor space supplies uncountably many arms. -/
theorem cantorUncountable : Uncountable (ℕ → Bool) := by
  constructor
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hf (fun k ↦ !(f k k))
  have he := congrFun hn n
  simp at he

/-- Countable local bases in the real line and sequence space give countable local bases. -/
theorem firstSequences : FirstCountableTopology Sequences := by
  let := FiniteSupportSequences.secondCountableTopology
  infer_instance

open Cardinal in
/-- There are continuum many countable arms. -/
theorem sizeRationals : #Rationals = 𝔠 := by
  let e : Rationals ≃ (ℕ → Bool) × ℚ :=
    ⟨fun p ↦ (p.base, p.pos), fun p ↦ ⟨p.1, p.2⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [mk_congr e, mk_prod, lift_id, lift_id, ← power_def, mk_bool, mk_nat, two_power_aleph0,
    Cardinal.mkRat, continuum_mul_aleph0]

end TopologyByExample.Porcupine
