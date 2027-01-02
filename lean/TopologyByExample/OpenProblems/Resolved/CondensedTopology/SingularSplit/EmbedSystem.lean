/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LocalCut
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Completeness of the iteration at one index

For an index k of a memory structure, the iteration on the codes available at k is a complete
suborder of the full iteration at every stage, provided that in the extensions by its later stages
there are enough reals with large colors.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms SplitCopy Project

variable {M : CTM.{u}} {D : Memory M.carrier} {k : ZFSet.{u}} {hk : k ∈ D.I}

/-- In the extension by the stage `β` of the iteration at `k` there are enough reals with large
colors. The completeness of the earlier stages may be used in the proof. -/
def SupplyAt (J : MainSystem D) (K : SmallSystem hk) (β : ZFSet.{u}) : Prop :=
  ∀ hβ : β ∈ aleph1In M.carrier, (∀ γ ∈ insert β β, Iter.FullAt (iter K) (iter J) γ) →
    ∀ G, IsGeneric (J.cut hβ) G →
      ∀ hG₀ : IsGeneric (K.cut hβ) ((cutFrame hk).res G β), ∀ C₀ ∈ (M.extend _ hG₀).carrier,
        Formula.θ (M.extend _ hG₀).carrier (envCons C₀ (envCons
          (genericSet (K.cut hβ) ((cutFrame hk).res G β)) (envCons β (Formula.ξ D (master D))))) →
        Supply (M.extend _ hG₀).carrier (cantorRealsIn (M.extend _ hG₀).carrier) C₀ (D.active k)

/-- **Completeness of the iteration at an index**, from the supply of colors at the later stages. -/
theorem full_of_supply (J : MainSystem D) (K : SmallSystem hk)
    (h : ∀ β ∈ aleph1In M.carrier, β ≠ ∅ → SupplyAt J K β) :
    ∀ α ∈ insert (aleph1In M.carrier) (aleph1In M.carrier), Iter.FullAt (iter K) (iter J) α :=
  full K J (own_subset hk) active_subset fun β hβ h0 hF G hG hG₀ _ ↦
    ⟨System.colors_agree J K hβ (hF β (ZFSet.mem_insert _ _)) hG hG₀, h β hβ h0 hβ hF G hG hG₀⟩

/-- The inclusion of the final poset at an index is a complete embedding. -/
theorem exists_final_embedding (J : MainSystem D) (K : SmallSystem hk)
    (h : ∀ β ∈ aleph1In M.carrier, β ≠ ∅ → SupplyAt J K β) :
    ∃ i : CompleteEmbedding K.vertical.final J.vertical.final,
      ∀ p ∈ K.vertical.final.P, apply i.fn p = p :=
  exists_embedding (ZFSet.mem_insert _ _) (full_of_supply J K h _ (ZFSet.mem_insert _ _))

assert_standard_axioms full_of_supply
assert_standard_axioms exists_final_embedding

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed
