/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Pieces
public import TopologyByExample.Theorems.DenseSplitting
public import TopologyByExample.Operators.Product

/-!
# Three zero-dimensional pieces in an ordered product

In each factor choose three disjoint dense sets. The complements
have clopen bases cut out by intervals with endpoints in the omitted
set. Some index is missed by both coordinates of each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open TopologicalSpace ChartDimension

variable {X Y : Type*} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
  [DenselyOrdered X] [NoMinOrder X] [NoMaxOrder X]

/-- In a densely ordered space without endpoints, the complement of
any dense subset is zero-dimensional. -/
theorem zero_of_missing {D : Set X} (hd : Dense D) : ZeroDimensionalSpace (Dᶜ : Set X) := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x U hx ho ↦ ?_
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨l, r, ⟨hl, hr⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (hv.mem_nhds (show x.val ∈ V from hx))
  obtain ⟨u, ⟨hlu, hux⟩, hu⟩ := dense_iff_inter_open.mp hd _ isOpen_Ioo (nonempty_Ioo.mpr hl)
  obtain ⟨v, ⟨hxv, hvr⟩, hv⟩ := dense_iff_inter_open.mp hd _ isOpen_Ioo (nonempty_Ioo.mpr hr)
  let A := ((Subtype.val : (Dᶜ : Set X) → X) ⁻¹' Ioo u v)
  have he : A = Subtype.val ⁻¹' Icc u v := by
    refine Subset.antisymm (preimage_mono Ioo_subset_Icc_self) fun z hz ↦ ?_
    exact ⟨hz.1.lt_of_ne fun h ↦ z.property (h ▸ hu), hz.2.lt_of_ne fun h ↦ z.property (h ▸ hv)⟩
  have hc : IsClosed A := he.symm ▸ isClosed_Icc.preimage continuous_subtypeVal
  exact ⟨A, ⟨hc, isOpen_Ioo.preimage continuous_subtypeVal⟩, ⟨hux, hxv⟩,
    preimage_mono ((Ioo_subset_Ioo hlu.le hvr.le).trans hs)⟩

variable [FirstCountableTopology X] [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y]
  [DenselyOrdered Y] [NoMinOrder Y] [NoMaxOrder Y] [FirstCountableTopology Y]

private theorem split_order (X : Type*) [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    [DenselyOrdered X] [NoMinOrder X] [NoMaxOrder X] [FirstCountableTopology X] :
    ∃ D : Fin 3 → Set X, (∀ i, ZeroDimensionalSpace ((D i)ᶜ : Set X)) ∧
      Pairwise (fun i j ↦ Disjoint (D i) (D j)) := by
  have : TDSpace X := tdSpace_of_t1Space
  have : CountablePiCharacter X := CountablePiCharacter.of_first
  have hi : ¬ HasIsolatedPoint X := by
    rintro ⟨x, hx⟩
    obtain ⟨a, b, ⟨ha, hb⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp
      (hx.mem_nhds (mem_singleton x))
    obtain ⟨y, hy, hxy⟩ := exists_between ha
    exact hxy.ne (hs ⟨hy, hxy.trans hb⟩)
  obtain ⟨D, hd, hp⟩ := exists_disjoint_dense_sequence hi
  exact ⟨fun i ↦ D i.val, fun i ↦ zero_of_missing (hd i.val),
    fun _ _ h ↦ hp (Fin.val_injective.ne h)⟩

/-- Each product of two first-countable densely ordered spaces
without endpoints is a union of three zero-dimensional subspaces. -/
theorem ordered_pieces : Pieces (X × Y) 3 := by
  obtain ⟨A, ha, hd⟩ := split_order X
  obtain ⟨B, hb, he⟩ := split_order Y
  refine ⟨fun i ↦ (A i)ᶜ ×ˢ (B i)ᶜ, fun i ↦ ?_, fun x ↦ ?_⟩
  · have := ha i
    have := hb i
    exact zeroDimensionalSpace_of_isInducing
      (_root_.Homeomorph.Set.prod (A i)ᶜ (B i)ᶜ).isInducing
  by_cases hx : x.1 ∈ A 0
  · by_cases hy : x.2 ∈ B 1
    · exact ⟨2, disjoint_left.mp (hd (by decide : (0 : Fin 3) ≠ 2)) hx,
        disjoint_left.mp (he (by decide : (1 : Fin 3) ≠ 2)) hy⟩
    exact ⟨1, disjoint_left.mp (hd (by decide : (0 : Fin 3) ≠ 1)) hx, hy⟩
  by_cases hy : x.2 ∈ B 0
  · by_cases hx' : x.1 ∈ A 1
    · exact ⟨2, disjoint_left.mp (hd (by decide : (1 : Fin 3) ≠ 2)) hx',
        disjoint_left.mp (he (by decide : (0 : Fin 3) ≠ 2)) hy⟩
    exact ⟨1, hx', disjoint_left.mp (he (by decide : (0 : Fin 3) ≠ 1)) hy⟩
  exact ⟨0, hx, hy⟩

end TopologyByExample.ChartGood
