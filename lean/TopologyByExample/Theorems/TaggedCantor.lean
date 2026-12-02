/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BaireRealEmbedding
public import Mathlib.Topology.Constructions.SumProd

/-!
# Tagged disjoint subspaces of Cantor space

Prepending a binary tag places two embedded spaces in disjoint clopen
regions of Cantor space. Their topological sum therefore embeds into Cantor
space. The Baire-space code reuses the singleton-coordinate encoding already
used for its real embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ScaleSets

open SelectionPrinciples

/-- The existing singleton code viewed in Cantor space before its real embedding. -/
def baireCantor (f : ℕ → ℕ) : ℕ → Bool :=
  cantorSpaceHomeomorphNatToCantorSpace.symm (fun n ↦ singletonCode (f n))

/-- The Baire code is a topological embedding into Cantor space. -/
theorem isEmbedding_baireCantor : IsEmbedding baireCantor :=
  cantorSpaceHomeomorphNatToCantorSpace.symm.isEmbedding.comp
    (IsEmbedding.piMap (fun _ : ℕ ↦ isEmbedding_singletonCode))

/-- Prepend a fixed binary tag to a sequence. -/
def tagged (b : Bool) (x : ℕ → Bool) : ℕ → Bool
  | 0 => b
  | n + 1 => x n

/-- Prepending a fixed tag is continuous. -/
theorem continuous_tagged (b : Bool) : Continuous (tagged b) := by
  apply continuous_pi
  intro n
  cases n with
  | zero => exact continuous_const
  | succ n => exact continuous_apply n

/-- The tail map continuously recovers the input, so tagging is an embedding. -/
theorem isEmbedding_tagged (b : Bool) : IsEmbedding (tagged b) :=
  (show Function.LeftInverse (fun x : ℕ → Bool ↦ fun n ↦ x (n + 1)) (tagged b)
    from fun _ ↦ rfl).isEmbedding (continuous_pi fun _ ↦ continuous_apply _) (continuous_tagged b)

/-- The condition of having a fixed first binary coordinate is closed. -/
theorem isClosed_first_coordinate (b : Bool) : IsClosed {x : ℕ → Bool | x 0 = b} :=
  isClosed_eq (continuous_apply 0) continuous_const

/-- Two differently tagged Cantor embeddings jointly embed their topological sum. -/
theorem isEmbedding_tagged_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → ℕ → Bool} {g : Y → ℕ → Bool} (hf : IsEmbedding f) (hg : IsEmbedding g) :
    IsEmbedding (Sum.elim (tagged false ∘ f) (tagged true ∘ g)) := by
  have hfc : closure (range (tagged false ∘ f)) ⊆ {x : ℕ → Bool | x 0 = false} :=
    closure_minimal (by rintro _ ⟨x, rfl⟩; rfl) (isClosed_first_coordinate false)
  have hgc : closure (range (tagged true ∘ g)) ⊆ {x : ℕ → Bool | x 0 = true} :=
    closure_minimal (by rintro _ ⟨x, rfl⟩; rfl) (isClosed_first_coordinate true)
  apply ((isEmbedding_tagged false).comp hf).sumElim ((isEmbedding_tagged true).comp hg)
  · apply Set.disjoint_left.mpr
    rintro x hx ⟨y, rfl⟩
    have h := hfc hx
    cases h
  · apply Set.disjoint_left.mpr
    rintro x ⟨y, rfl⟩ hx
    have h := hgc hx
    cases h

end TopologyByExample.ScaleSets
