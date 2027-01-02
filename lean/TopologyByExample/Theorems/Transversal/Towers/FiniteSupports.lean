/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Transition

/-!
# The finite supports are not separated from a generalized tower

The codes of a generalized tower form a λ-set. If the finite supports
were a relative Gδ in their union with the codes, that union would be a
λ-set too. This contradicts the failure of pseudonormality for its
branch space. In particular the codes never form a λ′-set.

This file was written by Claude (Anthropic's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.GeneralizedTower

open ScaleSets PsiPartitions OpenProblems.Solutions.TbeOp0149

variable {X : Set (ℕ → ℕ)}

/-- A relative Gδ set is the trace of a Gδ set. -/
private theorem exists_isGδ_preimage {α : Type*} [TopologicalSpace α] {A : Set α} {S : Set A}
    (h : IsGδ S) : ∃ G, IsGδ G ∧ Subtype.val ⁻¹' G = S := by
  obtain ⟨U, hU, rfl⟩ := h.eq_iInter_nat
  choose V hV he using fun n ↦ isOpen_induced_iff.mp (hU n)
  exact ⟨⋂ n, V n, IsGδ.iInter_of_isOpen hV, by simp [preimage_iInter, he]⟩

/-- Every Gδ set containing the finite supports contains the code of a
member of the tower. -/
theorem exists_code_mem_of_isGδ (h : GeneralizedTower X) {G : Set (ℕ → Bool)}
    (hG : IsGδ G) (hs : ScaleSets.finiteSupport ⊆ G) : ∃ x ∈ X, rangeCode x ∈ G := by
  by_contra! hn
  let Y := rangeCode '' X
  let L := ScaleSets.finiteSupport ∪ Y
  have hY (z : L) : z.val ∈ Y ↔ z.val ∉ G :=
    ⟨fun ⟨x, hx, he⟩ ↦ he ▸ hn x hx, fun hz ↦
      Or.resolve_left z.property fun hf : z.val ∈ ScaleSets.finiteSupport ↦ hz (hs hf)⟩
  apply (Branch.generalized_tower_transition h).2.1
  refine (branches.pseudonormalSpace_iff _).mpr fun C hC ↦ ?_
  let i : Y → L := inclusion subset_union_right
  obtain ⟨H, hH, he⟩ := exists_isGδ_preimage (h.lambda_codes (i ⁻¹' C)
    (hC.preimage (inclusion_injective _)))
  have hF : ({z : L | z.val ∈ ScaleSets.finiteSupport} \ C).Countable :=
    (countable_finiteSupport.preimage Subtype.val_injective).mono sdiff_subset
  have hGH : IsGδ (Subtype.val ⁻¹' (G ∪ H) : Set L) :=
    (hG.union hH).preimage continuous_subtypeVal
  convert hGH.inter hF.isGδ_compl using 1
  ext z
  have hz : z.val ∈ Y → (z ∈ C ↔ z.val ∈ H) := fun hy ↦
    (Set.ext_iff.mp he ⟨z.val, hy⟩).symm
  by_cases hy : z.val ∈ Y
  · have hg := (hY z).mp hy
    have hf : z ∉ {w : L | w.val ∈ ScaleSets.finiteSupport} := fun hf ↦ hg (hs hf)
    simp [hz hy, hg, hf]
  · have hg : z.val ∈ G := by_contra fun hg ↦ hy ((hY z).mpr hg)
    have hf : z.val ∈ ScaleSets.finiteSupport := z.property.resolve_right hy
    have hf' : z ∈ {w : L | w.val ∈ ScaleSets.finiteSupport} := hf
    simpa [hg] using Or.inl hf'

/-- The finite supports are not a relative Gδ in their union with the
codes of a generalized tower. -/
theorem not_isGδ_finiteSupport (h : GeneralizedTower X) :
    ¬IsGδ (Subtype.val ⁻¹' ScaleSets.finiteSupport :
      Set ↥(ScaleSets.finiteSupport ∪ rangeCode '' X : Set (ℕ → Bool))) := by
  intro hg
  obtain ⟨G, hG, he⟩ := exists_isGδ_preimage hg
  have hm {z : ℕ → Bool} (hz : z ∈ ScaleSets.finiteSupport ∪ rangeCode '' X) :
      z ∈ G ↔ z ∈ ScaleSets.finiteSupport := Set.ext_iff.mp he ⟨z, hz⟩
  obtain ⟨x, hx, hxG⟩ := h.exists_code_mem_of_isGδ hG fun z hz ↦ (hm (.inl hz)).mpr hz
  have hf := (hm (.inr (mem_image_of_mem _ hx))).mp hxG
  have hf' : (support (rangeCode x)).Finite := hf
  rw [support_rangeCode] at hf'
  exact infinite_range_of_injective (h.2.1 _ hx).injective hf'

/-- The codes of a generalized tower never form a λ′-set. -/
theorem not_lambdaPrime_codes (h : GeneralizedTower X) : ¬LambdaPrime (rangeCode '' X) := by
  intro hl
  obtain ⟨G, hG, hs, hd⟩ := Branch.lambdaPrime_iff_gdelta.mp hl _ countable_finiteSupport
  obtain ⟨x, hx, hxG⟩ := h.exists_code_mem_of_isGδ hG hs
  have hf : (support (rangeCode x)).Finite := hd _ (mem_image_of_mem _ hx) hxG
  rw [support_rangeCode] at hf
  exact infinite_range_of_injective (h.2.1 _ hx).injective hf

end TopologyByExample.Alpha.GeneralizedTower
