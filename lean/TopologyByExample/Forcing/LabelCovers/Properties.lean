/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Algebra
public import TopologyByExample.Forcing.LabelCovers.Blocks

/-!
# Two properties of families indexed by the countable ordinals

One gives free sets for relations from compacta. The other controls
finite covers by distinguished labels. Their topological consequences
are proved in the ambient universe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

/-- Every relation satisfying the condition on filter bases admits an
uncountable set free of increasing edges. -/
def FreeBlocksIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) → Blocks V R →
    ∃ J ∈ V, J ⊆ aleph1In V ∧ IsCofinalAleph1In V J ∧ Misses R J J

/-- A family of subsets surviving finite deletions, but whose uncountable
lists of refinements always contain a finitely covered term. -/
def LabelsIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ X ∈ V, ∃ B ∈ V, ∃ H ∈ V, Algebra V X B H ∧
    ∀ J ∈ V, J ⊆ aleph1In V → IsCofinalAleph1In V J →
      ∀ f ∈ V, ZFSet.IsFunc J B f → (∀ i ∈ J, apply f i ⊆ apply H i) → HasCover V J f

theorem Good.labelsIn {V : Set ZFSet.{u}} [TransitiveModel V] {X B H : ZFSet.{u}}
    (h : Good V B H) (ha : Algebra V X B H) : LabelsIn V :=
  ⟨X, trans h.mem ha.top, B, h.mem, H, h.marks, ha, h.cover⟩

end TopologyByExample.Forcing.LabelCovers
