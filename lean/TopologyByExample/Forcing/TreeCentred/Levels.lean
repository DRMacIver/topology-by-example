/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Uniform
public import TopologyByExample.Forcing.PnRows.SouslinCode
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Aronszajn orders on the first uncountable ordinal

For a tree order refining the ordinal order, we express countability of the
levels by asking that above each bound a countable family of cones cover all
sufficiently high nodes. This condition persists in extensions preserving
`ω₁`, even when the tree acquires new uncountable antichains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel CoherentTree TreePoset

/-- Countable levels and no uncountable chains. -/
@[expose] def IsAronszajnOrder (V : Set ZFSet.{u}) (O S : ZFSet.{u}) : Prop :=
  IndexTree V O S ∧ ∀ β ∈ O, ∃ δ ∈ O, ∀ y ∈ O, δ ∈ y →
    ∃ x ∈ δ, β ∈ x ∧ ZFSet.pair x y ∈ S

theorem uniform_indexTree : Uniform.{u} fun V _ ρ ↦ IndexTree V (ρ 0) (ρ 1) :=
  (Uniform.subst (P := fun V _ ρ ↦ ρ 0 = ZFSet.omega → IndexTree V (ρ 1) (ρ 2))
    (fun _ ↦ omega_mem) (.bounded (PureDelta0.isOmega 0))
    (.of_pure (IndexTree.pureFormula 1 2 0))).of_iff fun _ _ _ _ ↦
      ⟨fun h ↦ h rfl, fun h _ ↦ h⟩

theorem uniform_aronszajn : Uniform.{u} fun V _ ρ ↦ IsAronszajnOrder V (ρ 0) (ρ 1) := by
  unfold IsAronszajnOrder
  uform_auto [uniform_indexTree]

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {S : ZFSet.{u}}

/-- Under a fixed `ω₁`, the requirements reflect to the smaller model. -/
theorem IsAronszajnOrder.anti (h : IsAronszajnOrder V (aleph1In V) S) (hs : W ⊆ V)
    (he : aleph1In V = aleph1In W) : IsAronszajnOrder W (aleph1In W) S := by
  rw [← he]
  refine ⟨⟨h.1.lt, h.1.trans, h.1.tree, fun C hC hco hch ↦ ?_⟩, h.2⟩
  by_contra hn
  obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (hs hC) (fun _ ↦ hco _)
    (h.1.chain C (hs hC) hco hch)
  obtain ⟨x, hx, hγx⟩ := isCofinal_of_uncountable hC (he ▸ show C ⊆ aleph1In V from
    fun _ ↦ hco _) hn γ (he ▸ hγ)
  exact ZFSet.mem_asymm hγx (hb x hx)

/-- A tree with neither uncountable antichains nor uncountable chains is Aronszajn. -/
theorem isAronszajnOrder_of_no_antichain (h : IndexTree V (aleph1In V) S) (hs : S ∈ V)
    (ha : ∀ A ∈ V, A ⊆ aleph1In V → ¬ IsCountableIn V A →
      ∃ x ∈ A, ∃ y ∈ A, ZFSet.pair x y ∈ S) : IsAronszajnOrder V (aleph1In V) S := by
  refine ⟨h, fun β hb ↦ ?_⟩
  let W := ZFSet.sep (fun y ↦ β ∈ y) (aleph1In V)
  have hw : W ∈ V := sep_mem_of_definable (by have := trans aleph1In_mem hb; zfdef) aleph1In_mem
  obtain ⟨A, hA, haw, hc, he⟩ := h.exists_minimals hs ha hw ZFSet.sep_subset
  obtain ⟨δ, hδ, hd⟩ := exists_bound_of_isCountableIn_aleph1 hA
    (fun _ ha ↦ ZFSet.sep_subset (haw ha)) hc
  obtain ⟨γ, hγ, hβγ, hδγ⟩ := exists_mem_aleph1In_above hb hδ
  refine ⟨γ, hγ, fun y hy hγy ↦ ?_⟩
  have hβy := (isOrdinal_aleph1In.mem hy).isTransitive.mem_trans hβγ hγy
  rcases he y (ZFSet.mem_sep.mpr ⟨hy, hβy⟩) with h | ⟨x, hx, h⟩
  · exact (ZFSet.mem_asymm hγy ((isOrdinal_aleph1In.mem hγ).isTransitive _ hδγ (hd y h))).elim
  exact ⟨x, (isOrdinal_aleph1In.mem hγ).isTransitive _ hδγ (hd x hx),
    (ZFSet.mem_sep.mp (haw hx)).2, h⟩

theorem IsSouslinOrder.isAronszajnOrder (h : IsSouslinOrder V (aleph1In V) S) (hs : S ∈ V) :
    IsAronszajnOrder V (aleph1In V) S :=
  isAronszajnOrder_of_no_antichain h.indexTree hs fun A hA hAO hu ↦
    h.antichain A hA hAO (isCofinal_of_uncountable hA hAO hu)

assert_standard_axioms IsSouslinOrder.isAronszajnOrder

end TopologyByExample.Forcing.PnRows
