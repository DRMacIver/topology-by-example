/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Series
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.UpperHistory
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Reading all the cofinal splitting blocks

Cofinal products over the extended labels give the desired upper bound
once every color is empty or the active set of some index.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Rounds.Series

open Forcing Forcing.TransitiveModel Atoms

variable {M : CTM.{u}} {D : Memory M.carrier} {θ : Rule.{u}} {ξ : ℕ → ZFSet.{u}}
  (J : Series D.memI D.memL θ ξ)

/-- A pointwise hypothesis on the rule for colors, checked on the
actual prefix extensions. -/
def RightColors : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph1In M.carrier, β ≠ ∅ → ∀ G, ∀ hg : IsGeneric (J.cut hβ) G,
    let V := (M.extend _ hg).carrier
    ∀ C ∈ V, θ V (envCons C (envCons (genericSet (J.cut hβ) G) (envCons β ξ))) →
    ∀ x ∈ cantorRealsIn V, apply C x = ∅ ∨ ∃ k ∈ D.I, apply C x = D.active k

theorem round (h : J.RightColors) {β} (hβ : β ∈ aleph1In M.carrier) (hn : β ≠ ∅) :
    Upper.Round J.vertical D β hβ := by
  refine ⟨J.good β hβ, fun G hg ↦ ?_⟩
  obtain ⟨C, hc, hθ, T, ht, hT, B, he, hu⟩ := J.product hβ hn hg
  refine ⟨C, hc, T, ht, hT.func, h β hβ hn G hg C hc hθ, fun _ ha ↦ hT.value ha,
    B, he, fun i hi z hz ↦ ?_⟩
  have ha := alphabet_mem aleph1In_mem D.memI D.memL
  have hw := Upper.code_mem ha (fun _ h ↦ (mem_label isOrdinal_aleph1In).2 h) hi hz
  have hl : D.L ∈ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem D.memL
  exact ⟨hw, Decode.Value.unique isOrdinal_aleph1In
    (trans B.Q.P_mem (apply_mem_codomain B.func hw))
    (trans (Factor.array hl ht hT.func).product.P_mem (Upper.entry_mem hl ht hT.func hi hz))
    (hu _ hw) (Upper.value _ _ hl ht hT.func hi hz)⟩

theorem history (h : J.RightColors) (G) (hg : IsGeneric J.vertical.final G) :
    ∃ W ∈ (M.extend _ hg).carrier, J.vertical.History G (alephOmegaIn M.carrier) W :=
  Upper.history J.vertical D (fun _ hβ hn ↦ J.round h hβ hn) G hg

assert_standard_axioms history

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Rounds.Series
