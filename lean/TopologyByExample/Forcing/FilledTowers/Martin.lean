/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.FilledTowers.Schedule

/-!
# An iteration of tower forcings which satisfies Martin's axiom

Over a model of GCH there is a finite support iteration of length `ω₂` which uses tower forcings at
the stages which are not successors and all ccc posets of size `ℵ₁` at the successor stages. Its
final model satisfies Martin's axiom at `ℵ₁`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel

/-- Any cofinal set of tower stages contains consecutive pairs above every stage. -/
theorem exists_prev_above_of_cofinal {N : CTM.{u}} {D : Code.{u}}
    (hT : ∀ β ∈ aleph2In N.carrier, ∃ ζ ∈ D.T, β ∈ ζ) (hs : D.T ⊆ aleph2In N.carrier)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In N.carrier) :
    ∃ ζ ∈ D.T, ∃ β, γ ∈ β ∧ D.Prev ζ β := by
  obtain ⟨β, hβ, hγβ⟩ := hT γ hγ
  obtain ⟨α, hα, hβα⟩ := hT β (hs hβ)
  obtain ⟨ζ, hζ, hprev, -⟩ := D.exists_next hβ hα (isOrdinal_aleph2In.mem (hs hα)) hβα
  exact ⟨ζ, hζ, β, hγβ, hprev⟩

/-- Above every stage there are a stage `ζ` with a tower forcing and a last such stage before
`ζ`. -/
theorem exists_prev_above {N : CTM.{u}} {D : Code.{u}} (hT : D.T = limitStages N.carrier)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In N.carrier) :
    ∃ ζ ∈ D.T, ∃ β, γ ∈ β ∧ D.Prev ζ β := by
  refine exists_prev_above_of_cofinal ?_ ?_ hγ
  · rw [hT]
    exact fun _ ↦ exists_limitStage_above
  · rw [hT]
    exact limitStages_subset

/-- Over a model of GCH there is an iteration with tower forcings at the stages which are not
successors whose final model satisfies Martin's axiom at `ℵ₁`. -/
theorem exists_martinAxiom_book (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ (D : Code.{u}) (B : Book M), D.T = limitStages M.carrier ∧ D.Ok M.carrier ∧
      D.Full M.carrier ∧ IsTower D B ∧
      ∀ G (hG : IsGeneric (B.poset B.index_top) G),
        MartinAxiomAleph1In (M.extend _ hG).carrier := by
  obtain ⟨D, hT, ok, hF⟩ := exists_code (gchIn_implies_chIn hGCH) limitStages_mem
    limitStages_subset (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev
  obtain ⟨B, ht, -, hB⟩ := exists_active_book hGCH ok hT Book.isRule_eq
  exact ⟨D, B, hT, ok, hF, ht, fun _ hG ↦ fsIter_satisfies_MA_aleph1 M B.mem B.func
    (fun F hF α₀ hα₀ ↦ hB F hF α₀ hα₀ fun _ _ _ ↦ rfl) hG⟩

end TopologyByExample.Forcing.MixedTower
