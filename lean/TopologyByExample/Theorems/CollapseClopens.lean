/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedSetCollapse

/-!
# Clopen separation after collapsing a P-set

Separators descend when they contain the entire exceptional fibre or avoid
it. A P-set allows a countable separator to be modified into one of these
two forms without losing either prescribed countable clopen union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace OnePoint
namespace TopologyByExample.ClosedSetCollapse

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- A set containing or avoiding the entire exceptional fibre is saturated. -/
theorem preimage_image_of_saturated {F C : Set X} (hs : F ⊆ C ∨ F ⊆ Cᶜ) :
    collapse F ⁻¹' (collapse F '' C) = C := by
  apply Subset.antisymm _ (subset_preimage_image _ _)
  rintro x ⟨y, hy, he⟩
  by_cases hx : x ∈ F
  · have hyF : y ∈ F := by
      rw [← preimage_infty F]
      change collapse F y = ∞
      rw [he]
      simp [collapse, hx]
    exact hs.elim (fun h ↦ h hx) (fun h ↦ (h hyF hy).elim)
  · have he' : collapse F y = ((⟨x, hx⟩ : ↥(Fᶜ)) : Space F) := by
      simpa only [collapse, dite_eq_right hx] using he
    have hyx : y = x := (collapse_eq_coe_iff F y ⟨x, hx⟩).mp he'
    exact hyx ▸ hy

/-- Saturated clopens descend to clopens of the quotient. -/
theorem isClopen_image [CompactSpace X] [T2Space X] {F : Set X} (hF : IsClosed F)
    (hn : F.Nonempty) (C : Clopens X) (hs : F ⊆ C ∨ F ⊆ (C : Set X)ᶜ) :
    IsClopen (collapse F '' (C : Set X)) := by
  have hq := (isClosedMap hF).isQuotientMap (continuous hF) (surjective hn)
  have he := preimage_image_of_saturated hs
  refine ⟨isClosedMap hF _ C.isClosed, hq.isOpen_preimage.mp ?_⟩
  rw [he]
  exact C.isOpen

/-- Clopen separators can be chosen saturated when the exceptional fibre is a P-set. -/
theorem exists_saturated_separator [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    {F : Set X} (hF : IsClosed F) (hp : SpecialPoints.IsPSet F)
    (hS : ClopenPatterns.CountableSeparation X)
    (A B : ℕ → Clopens (Space F))
    (hd : Disjoint (⋃ n, (A n : Set (Space F))) (⋃ n, (B n : Set (Space F)))) :
    ∃ C : Clopens X, (collapse F ⁻¹' ⋃ n, (A n : Set (Space F))) ⊆ C ∧
      (collapse F ⁻¹' ⋃ n, (B n : Set (Space F))) ⊆ (C : Set X)ᶜ ∧
      (F ⊆ C ∨ F ⊆ (C : Set X)ᶜ) := by
  let A' (n : ℕ) : Clopens X := ⟨collapse F ⁻¹' (A n : Set (Space F)),
    (A n).isClopen.preimage (continuous hF)⟩
  let B' (n : ℕ) : Clopens X := ⟨collapse F ⁻¹' (B n : Set (Space F)),
    (B n).isClopen.preimage (continuous hF)⟩
  have ha : (⋃ n, (A' n : Set X)) = collapse F ⁻¹' ⋃ n, (A n : Set (Space F)) :=
    (preimage_iUnion).symm
  have hb : (⋃ n, (B' n : Set X)) = collapse F ⁻¹' ⋃ n, (B n : Set (Space F)) :=
    (preimage_iUnion).symm
  have hd' : Disjoint (⋃ n, (A' n : Set X)) (⋃ n, (B' n : Set X)) := by
    rw [ha, hb]
    exact hd.preimage _
  obtain ⟨C, hAC, hBC⟩ := hS A' B' hd'
  rw [ha] at hAC
  rw [hb] at hBC
  by_cases hiA : ∞ ∈ ⋃ n, (A n : Set (Space F))
  · refine ⟨C, hAC, hBC, Or.inl ?_⟩
    intro x hx
    apply hAC
    simpa [collapse, hx] using hiA
  by_cases hiB : ∞ ∈ ⋃ n, (B n : Set (Space F))
  · refine ⟨C, hAC, hBC, Or.inr ?_⟩
    intro x hx
    apply hBC
    simpa [collapse, hx] using hiB
  obtain ⟨W, hFW, hW⟩ := hp.exists_clopen_avoiding hF.isCompact (fun n ↦ A' n ⊔ B' n) (by
    intro n
    apply disjoint_left.mpr
    intro x hx hxn
    have hc : collapse F x = ∞ := by simp [collapse, hx]
    rcases hxn with hn | hn
    · apply hiA
      exact mem_iUnion.mpr ⟨n, by simpa only [A', Clopens.coe_mk, mem_preimage, hc] using hn⟩
    · apply hiB
      exact mem_iUnion.mpr ⟨n, by simpa only [B', Clopens.coe_mk, mem_preimage, hc] using hn⟩)
  refine ⟨C ⊓ Wᶜ, ?_, ?_, Or.inr ?_⟩
  · intro x hx
    refine ⟨hAC hx, fun hxW ↦ ?_⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact Set.disjoint_left.mp hW hxW (mem_iUnion.mpr ⟨n, Or.inl hn⟩)
  · intro x hx hxc
    exact hBC hx hxc.1
  · intro x hx hxc
    exact hxc.2 (hFW hx)

/-- Collapsing a nonempty closed P-set preserves countable clopen separation. -/
theorem countableSeparation [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    {F : Set X} (hF : IsClosed F) (hn : F.Nonempty) (hp : SpecialPoints.IsPSet F)
    (hS : ClopenPatterns.CountableSeparation X) : ClopenPatterns.CountableSeparation (Space F) := by
  intro A B hd
  obtain ⟨C, hAC, hBC, hs⟩ := exists_saturated_separator hF hp hS A B hd
  refine ⟨⟨collapse F '' (C : Set X), isClopen_image hF hn C hs⟩, ?_, ?_⟩
  · intro y hy
    obtain ⟨x, rfl⟩ := surjective hn y
    exact ⟨x, hAC hy, rfl⟩
  · rintro y hy ⟨x, hx, rfl⟩
    exact hBC hy hx

end TopologyByExample.ClosedSetCollapse
