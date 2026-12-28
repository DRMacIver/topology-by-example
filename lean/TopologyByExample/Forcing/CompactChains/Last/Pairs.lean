/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Iteration
public import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.PartitionForcing.SmallSets
import TopologyByExample.Forcing.PointChains.Late
import TopologyByExample.Forcing.SymmetricSystems.Operations
import TopologyByExample.Forcing.NoNewReals.Sequences

/-!
# Listing a relation at two successive stages

Every relation on the reals of an intermediate model has a small
name which works at all sufficiently late stages. In particular the
bookkeeping can use it twice consecutively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel ProperIteration StageReflect
open PointProduct.Single (aux aux_eq)

variable {M : CTM.{u}} {b R α β : ZFSet.{u}} (hb : b ∈ M.carrier)
  (hCH : CHIn M.carrier) (hbook : PairBook M.carrier b)
  {G : Set ZFSet.{u}} (hG : IsGeneric (full (iteration hb)) G)

include hG

theorem reals_stage (hα : α ∈ aleph2In M.carrier) :
    realsIn (stage hG hα).carrier = realsIn M.carrier :=
  (noNew_iteration hb _).reals (generic_upTo hG hα)

/-- The actual relation used as input to the order scheme at a stage. -/
@[expose] noncomputable def relationAt (_hG : IsGeneric (full (iteration hb)) G) (β : ZFSet.{u}) :
    ZFSet.{u} :=
  val (upTo (S := iteration hb) β G) (aux b β (csIterP M (iteration hb) β))

include hCH hbook

/-- There is a pair of stages listing the given relation, beginning at a limit stage. -/
theorem occurs (hα : α ∈ aleph2In M.carrier) (hR : R ∈ (stage hG hα).carrier)
    (hs : R ⊆ ZFSet.prod (realsIn (stage hG hα).carrier) (realsIn (stage hG hα).carrier)) :
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ IsLimitOrdinal β ∧ relationAt hb hG β = R ∧
      relationAt hb hG (insert β β) = R := by
  rw [reals_stage hb hG hα] at hs
  have hr := PartitionForcing.reals_small hCH
  obtain ⟨τ, hτ, γ, hγ, hv⟩ := exists_late_name ((pic hb).aleph2CC hCH)
    (small_conditions hb hCH _ _) hG (SymmetricSystems.hered_prod hr hr) (stage_subset hG hα hR) hs
  obtain ⟨μ, hμ, hαμ, hγμ⟩ : ∃ μ ∈ aleph2In M.carrier, α ⊆ μ ∧ γ ⊆ μ := by
    rcases (isOrdinal_aleph2In.mem hα).mem_or_subset (isOrdinal_aleph2In.mem hγ) with h | h
    · exact ⟨γ, hγ, (isOrdinal_aleph2In.mem hγ).isTransitive _ h, fun _ h ↦ h⟩
    exact ⟨α, hα, fun _ h ↦ h, h⟩
  obtain ⟨β, hβ, hμβ, hl, he, he'⟩ := hbook τ hτ μ hμ
  have key (δ) (hδ : δ ∈ aleph2In M.carrier) (h : β ⊆ δ) (he : apply b δ = τ) :
      relationAt hb hG δ = R := by
    obtain ⟨hτn, ht⟩ := hv δ hδ (hγμ.trans (hμβ.trans h))
    unfold relationAt
    rw [aux_eq (he.symm ▸ hτn), he, ht]
  exact ⟨β, hβ, hαμ.trans hμβ, hl, key β hβ (fun _ h ↦ h) he,
    key _ (isLimitOrdinal_aleph2In.2.2 _ hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) he'⟩

end TopologyByExample.Forcing.CompactPoints.Cells
