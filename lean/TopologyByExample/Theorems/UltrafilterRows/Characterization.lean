/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrafilterRows.Tails
public import TopologyByExample.Theorems.UltrafilterRows.Closure
public import TopologyByExample.Theorems.Metacompactness

/-!
# A sharp cardinal bound for shrinking in locally countable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterRows

noncomputable section

open Cardinal

namespace CommonClosure

variable {X : Type} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
  [SecondCountableTopology Y] {e : X → Y}

/-- Closed subsets of a member of the tail cover are countable.
Only disjoint pairs of closed sets are needed in this direction. -/
theorem small_closed (h : CommonClosure e) (hi : Function.Injective e)
    {U F : Set X} (ho : IsOpen U) (hc : (e ⁻¹' (closure (e '' Uᶜ))ᶜ).Countable)
    (hf : IsClosed F) (hs : F ⊆ U) : F.Countable := by
  let G (n : ℕ) := if n = 0 then F else Uᶜ
  have hG (n) : IsClosed (G n) := by
    unfold G
    split
    · exact hf
    exact ho.isClosed_compl
  have he : ⋂ n, G n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    exact (show x ∈ Uᶜ from mem_iInter.mp hx 1) (hs (mem_iInter.mp hx 0))
  refine (hc.union ((h.residual hi G hG he).preimage hi)).mono fun x hx ↦ ?_
  refine or_iff_not_imp_left.mpr fun hn ↦ mem_iInter.mpr fun n ↦ ?_
  unfold G
  split
  · exact subset_closure (mem_image_of_mem _ hx)
  exact by_contra hn

/-- An increasing open cover in which each member has only countable
closed subsets of the ambient space. -/
theorem chain [LocallyCountableSpace X] (h : CommonClosure e) (hi : Function.Injective e) :
    ∃ U : OmegaOne → Set X, Monotone U ∧ (∀ i, IsOpen (U i)) ∧ (⋃ i, U i) = Set.univ ∧
      ∀ i, ∀ F ⊆ U i, IsClosed F → F.Countable := by
  obtain ⟨U, hm, ho, hu, hc⟩ := tail_cover e
  exact ⟨U, hm, ho, hu, fun i _ hs hf ↦ h.small_closed hi (ho i) (hc i) hf hs⟩

/-- A shrinking of the tail cover is a cover by ℵ₁ countable sets. -/
theorem bound [LocallyCountableSpace X] (h : CommonClosure e)
    (hi : Function.Injective e) (hs : ShrinkingSpace X) : #X ≤ ℵ₁ := by
  obtain ⟨U, -, ho, hu, hc⟩ := h.chain hi
  obtain ⟨W, hw, hcov⟩ := hs.shrink (range U)
    (by rintro _ ⟨i, rfl⟩; exact ho i) (by rw [sUnion_range, hu])
  have hsmall (i : OmegaOne) : #(W (U i)) ≤ ℵ₀ :=
    le_aleph0_iff_set_countable.mpr <| (hc i _ (hw _ (mem_range_self i)).2 isClosed_closure).mono
      subset_closure
  have hW : (⋃ i, W (U i)) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨_, ⟨i, rfl⟩, hx⟩ := hcov x
    exact mem_iUnion.mpr ⟨i, hx⟩
  rw [← mk_univ, ← hW]
  refine (mk_iUnion_le _).trans ?_
  rw [ordinal_size]
  exact (mul_le_mul_right (ciSup_le hsmall) ℵ₁).trans_eq
    (Cardinal.mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero)

/-- In the normal countably metacompact case the bound is exact. -/
theorem shrinking_iff [LocallyCountableSpace X] [T2Space X] [NormalSpace X]
    [CountablyMetacompactSpace X] (h : CommonClosure e) (hi : Function.Injective e) :
    ShrinkingSpace X ↔ #X ≤ ℵ₁ := by
  have := LocallyCountableSpace.countablyTightSpace (X := X)
  exact ⟨h.bound hi, ChartShrinking.small_shrinking ⟨inferInstance, inferInstance⟩
    (h.extent hi)⟩

end CommonClosure

end

end TopologyByExample.UltrafilterRows
