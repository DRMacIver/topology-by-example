/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Order
import TopologyByExample.Forcing.Examples.BucketDGCH
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.FilledTowers.Exists

/-!
# An iteration of tower forcings which satisfies Martin's axiom

Over a model of GCH there is a finite support iteration of length `ω₂` which uses tower forcings at
the stages which are not successors and all ccc posets of size `ℵ₁` at the successor stages. Its
final model satisfies Martin's axiom at `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel

/-- Above every stage there are a stage `ζ` with a tower forcing and a last such stage before
`ζ`. -/
theorem exists_prev_above {N : CTM.{u}} {D : Code.{u}} (hT : D.T = limitStages N.carrier)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In N.carrier) :
    ∃ ζ ∈ D.T, ∃ β, γ ∈ β ∧ D.Prev ζ β := by
  obtain ⟨β, hβ, hγβ⟩ := exists_limitStage_above hγ
  have hβ2 := limitStages_subset hβ
  obtain ⟨α, hα, hβα⟩ := exists_limitStage_above hβ2
  -- the least such stage above `β`
  let S := ZFSet.sep (fun x ↦ β ∈ x) (limitStages N.carrier)
  obtain ⟨ζ, hζ, hmin⟩ := ZFSet.regularity S fun h ↦
    ZFSet.notMem_empty α (h ▸ ZFSet.mem_sep.mpr ⟨hα, hβα⟩)
  obtain ⟨hζT, hβζ⟩ := ZFSet.mem_sep.mp hζ
  refine ⟨ζ, hT ▸ hζT, β, hγβ, hT ▸ hβ, hβζ, fun x hx hxζ ↦ ?_⟩
  rw [hT] at hx
  rcases (isOrdinal_aleph2In.mem (limitStages_subset hx)).mem_trichotomous
    (isOrdinal_aleph2In.mem hβ2) with h | h | h
  · exact .inl h
  · exact .inr h
  · exact (ZFSet.notMem_empty x
      (hmin ▸ ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hx, h⟩, hxζ⟩)).elim

/-- Over a model of GCH there is an iteration with tower forcings at the stages which are not
successors whose final model satisfies Martin's axiom at `ℵ₁`. -/
theorem exists_martinAxiom_book (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ (D : Code.{u}) (B : Book M), D.T = limitStages M.carrier ∧ D.Ok M.carrier ∧
      D.Full M.carrier ∧ IsTower D B ∧
      ∀ G (hG : IsGeneric (B.poset B.index_top) G),
        MartinAxiomAleph1In (M.extend _ hG).carrier := by
  obtain ⟨D, hT, ok, hF⟩ := exists_code (gchIn_implies_chIn hGCH) limitStages_mem
    limitStages_subset (fun _ ↦ exists_limitStage_above) fun _ ↦ exists_prev
  obtain ⟨B, ht, -, hB⟩ := exists_book ok hT hGCH (A := fun _ _ _ ↦ True) (by
    have h2 := aleph2In_mem (M := M.carrier)
    have hN := fsNicePreorders_mem (M := M.carrier)
    have h : Definable2 M.carrier fun α F : ZFSet.{u} ↦
        α ∈ aleph2In M.carrier ∧ F ∈ fsNicePreorders M.carrier := by zfdef
    exact (h.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦
      ⟨fun h ↦ ⟨h.1, h.2, trivial⟩, fun h ↦ ⟨h.1, h.2.1⟩⟩)
  exact ⟨D, B, hT, ok, hF, ht, fun G hG ↦ fsIter_satisfies_MA_aleph1 M B.mem B.func
    (fun F hF α₀ hα₀ ↦ let ⟨α, hα, h, _, h'⟩ := hB F hF α₀ hα₀ fun _ _ _ ↦ trivial
      ⟨α, hα, h, h'⟩) hG⟩

end TopologyByExample.Forcing.MixedTower
