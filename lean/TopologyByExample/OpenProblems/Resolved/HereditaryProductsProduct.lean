/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.HereditaryProductsClopens
import TopologyByExample.Theorems.Connectedness
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Tomaszewski's product inequality in dimension one

The two sides of the neighbourhood construction of van Mill and Pol have
zero-dimensional frontiers by the countable closed sum theorem.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UnionProduct

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restriction of zero-dimensionality to a subset. -/
theorem zero_subset {S T : Set X} (hs : S ⊆ T) (ht : ZeroDimensionalSpace T) :
    ZeroDimensionalSpace S :=
  zeroDimensionalSpace_of_isInducing (f := inclusion hs)
    (IsInducing.subtypeVal.of_comp_iff.1
      (show IsInducing (Subtype.val : S → X) from IsInducing.subtypeVal))

variable [MetrizableSpace X] [SecondCountableTopology X]

private theorem zero_split {F C : Set X} (hc : IsClosed C)
    (h : ZeroDimensionalSpace ↥(F ∩ C)) (h' : ZeroDimensionalSpace ↥(F \ C)) :
    ZeroDimensionalSpace F := by
  obtain ⟨U, hu, he⟩ := hc.isGδ.eq_iInter_nat
  let D : ℕ → Set X
    | 0 => C
    | n + 1 => (U n)ᶜ
  have hd : ∀ n, IsClosed (D n)
    | 0 => hc
    | n + 1 => (hu n).isClosed_compl
  have hs : ∀ n, ZeroDimensionalSpace ↥(F ∩ D n)
    | 0 => h
    | n + 1 => zero_subset (T := F \ C) (fun _ hy ↦ ⟨hy.1, fun hy' ↦ hy.2
        (mem_iInter.1 (show _ ∈ ⋂ i, U i from he ▸ hy') n)⟩) h'
  refine PolishSpaces.zeroDimensionalSpace_of_countable_isClosed_union
    (fun n ↦ (Subtype.val : F → X) ⁻¹' D n) (fun n ↦ (hd n).preimage continuous_subtypeVal)
    (eq_univ_of_forall fun x ↦ ?_) (fun n ↦ ?_)
  · by_cases hx : x.val ∈ C
    · exact mem_iUnion.2 ⟨0, hx⟩
    rw [he, mem_iInter] at hx
    obtain ⟨n, hn⟩ := not_forall.1 hx
    exact mem_iUnion.2 ⟨n + 1, hn⟩
  · let f : ↥((Subtype.val : F → X) ⁻¹' D n) → ↥(F ∩ D n) :=
      fun x ↦ ⟨x.val.val, x.val.property, x.property⟩
    have := hs n
    have hf : IsInducing ((Subtype.val : ↥(F ∩ D n) → X) ∘ f) := by
      change IsInducing ((Subtype.val : F → X) ∘
        (Subtype.val : ↥((Subtype.val : F → X) ⁻¹' D n) → F))
      exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
    exact zeroDimensionalSpace_of_isInducing (f := f) (IsInducing.subtypeVal.of_comp_iff.1 hf)

variable [MetrizableSpace Y] [SecondCountableTopology Y]

private theorem side (h : Weak X) (k : Weak Y) {x : X} {O : Set X} (hO : IsOpen O) (hx : x ∈ O) :
    ∃ W : Set (X × Y), IsOpen W ∧ {x} ×ˢ univ ⊆ W ∧ W ⊆ O ×ˢ univ ∧
      ZeroDimensionalSpace (frontier W) := by
  obtain ⟨W, C, hw, hc, h1, h2, h3, h4⟩ := exists_side (Y := Y) h hO hx
  refine ⟨W, hw, h1, h2, zero_split hc (zero_subset h3 ?_) (zero_subset h4 ?_)⟩
  · have := zero_good (X := X)
    have := zero_good (X := Y)
    exact zeroDimensionalSpace_of_isInducing (Homeomorph.Set.prod _ _).isInducing
  · unfold Weak at h k
    exact zeroDimensionalSpace_of_isInducing (Homeomorph.Set.prod _ _).isInducing

/-- Two weakly one-dimensional separable metrizable spaces have product of
covering dimension at most one (Tomaszewski). -/
theorem weak_product (h : Weak X) (k : Weak Y) : TopologyByExample.CoveringDimLe (X × Y) 1 := by
  let _ := metrizableSpaceMetric (X × Y)
  suffices HasSmallInductiveDimensionLE (X × Y) 1 from
    (PolishSpaces.dimAtMostOne_of_smallInductiveDimensionLE_one (X := X × Y)).out
  refine .succ 1 {U | IsOpen U ∧ ZeroDimensionalSpace (frontier U)}
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ hv ↦ hv.1) ?_)
    (fun _ hv ↦ zeroDimensionalSpace_def'.1 hv.2)
  rintro ⟨x, y⟩ U hu ho
  obtain ⟨A, B, ha, hb, hx, hy, hs⟩ := isOpen_prod_iff.1 ho x y hu
  obtain ⟨V, hv, hxv, hva, hvd⟩ := side h k ha hx
  obtain ⟨W, hw, hyw, hwb, hwd⟩ := side k h hb hy
  let e := Homeomorph.prodComm X Y
  have hd : ZeroDimensionalSpace (frontier (e ⁻¹' W)) := by
    rw [← e.preimage_frontier]
    exact zeroDimensionalSpace_of_isInducing (f := fun z : ↥(e ⁻¹' frontier W) ↦
      (⟨e z.val, z.property⟩ : frontier W))
      (IsInducing.subtypeVal.of_comp_iff.1 (e.isInducing.comp IsInducing.subtypeVal))
  refine ⟨V ∩ e ⁻¹' W, ⟨hv.inter (hw.preimage e.continuous), ?_⟩,
    ⟨hxv ⟨rfl, trivial⟩, hyw ⟨rfl, trivial⟩⟩, fun z hz ↦ hs ⟨(hva hz.1).1, (hwb hz.2).1⟩⟩
  refine zero_split (C := frontier V) isClosed_frontier (zero_subset inter_subset_right hvd)
    (zero_subset (fun z hz ↦ ?_) hd)
  exact ((frontier_inter_subset _ _ hz.1).resolve_left fun hz' ↦ hz.2 hz'.1).2

end TopologyByExample.OpenProblems.Resolved.UnionProduct
