/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.Combinatorics.SouslinTree.Levels
import TopologyByExample.Forcing.Cardinals.CountableFunctions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closure points of a maximal antichain

For a binary tree of height `ω₁` with countable levels and a maximal antichain `A`, the countable
ordinals `α` such that `A` is already maximal in the tree below `α` contain a club of limit
ordinals (`exists_sealing_club`).

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The limit ordinals `λ < ω₁` such that the enumeration `c` maps the nodes of `T` below `λ` to
ordinals below `λ`, and such that every node of `T` below `λ` is comparable with a member of `A'`
below `λ`, form a club. -/
theorem exists_sealing_club {T c A' : ZFSet.{u}}
    (hTM : T ∈ M) (hTB : T ⊆ binSeqsIn M)
    (hTcnt : ∀ α ∈ aleph1In M, IsCountableIn M (ZFSet.sep (fun t => dom t ∈ α) T))
    (hcM : c ∈ M) (hcInj : IsInjection (binSeqsIn M) (aleph1In M) c)
    (hA'M : A' ∈ M) (hA'Max : IsMaxAntichainIn T A') :
    let C := ZFSet.sep (fun lam => IsLimitOrdinal lam ∧
      (∀ t ∈ T, dom t ∈ lam → apply c t ∈ lam) ∧
      (∀ t ∈ T, dom t ∈ lam → ∃ a ∈ A', dom a ∈ lam ∧ (a ⊆ t ∨ t ⊆ a))) (aleph1In M)
    C ∈ M ∧ IsClubIn M C := by
  have hO := aleph1In_mem (M := M)
  have h0 := empty_mem M
  have ho {α : ZFSet.{u}} (hα : α ∈ aleph1In M) := isOrdinal_aleph1In.mem hα
  refine isClubInAt_sep hO isRegularUncountableIn_aleph1In (R := fun γ β ↦ ∀ t ∈ T, dom t ∈ γ →
      apply c t ∈ β ∧ ∃ a ∈ A', dom a ∈ β ∧ (a ⊆ t ∨ t ⊆ a))
    (by unfold IsLimitOrdinal; zfdef) (by zfdef) (fun γ hγ ↦ ?_) (fun δ hδ h0 h ↦ ?_)
    fun α hα hne h ↦ ?_
  · have hγM := trans hO hγ
    obtain ⟨α, hα, h⟩ := exists_countable_bound (M := M)
      (I := ZFSet.sep (fun t ↦ dom t ∈ γ) T) (sep_mem_of_definable (by zfdef) hTM) (hTcnt γ hγ)
      (R := fun t ξ ↦ apply c t ⊆ ξ ∧ ∃ a ∈ A', dom a ⊆ ξ ∧ (a ⊆ t ∨ t ⊆ a)) (by zfdef)
      fun t ht ↦ by
        obtain ⟨a, ha, hat⟩ := hA'Max.2.2 t (ZFSet.mem_sep.mp ht).1
        obtain ⟨_, β, hβ, haf⟩ := ZFSet.mem_sep.mp (hTB (hA'Max.1 ha))
        have hct := apply_mem_codomain hcInj.1 (hTB (ZFSet.mem_sep.mp ht).1)
        have hda : dom a ∈ aleph1In M := (dom_eq_of_isFunc haf).symm ▸ hβ
        exact ⟨_, union_mem_aleph1In hct hda, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), a, ha,
          fun _ h ↦ ZFSet.mem_union.mpr (.inr h), hat⟩
    refine ⟨α, hα, fun t ht hγt ↦ ?_⟩
    obtain ⟨ξ, hξ, h1, a, ha, h2, h3⟩ := h t (ZFSet.mem_sep.mpr ⟨ht, hγt⟩)
    obtain ⟨_, β, hβ, haf⟩ := ZFSet.mem_sep.mp (hTB (hA'Max.1 ha))
    have hda : (dom a).IsOrdinal := (dom_eq_of_isFunc haf).symm ▸ ho hβ
    exact ⟨(ho (apply_mem_codomain hcInj.1 (hTB ht))).mem_of_subset_of_mem (ho hα) h1 hξ, a, ha,
      hda.mem_of_subset_of_mem (ho hα) h2 hξ, h3⟩
  · have key {t : ZFSet.{u}} (ht : t ∈ T) (htδ : dom t ∈ δ) :
        apply c t ∈ δ ∧ ∃ a ∈ A', dom a ∈ δ ∧ (a ⊆ t ∨ t ⊆ a) := by
      obtain ⟨γ, hγ, hγt, -⟩ := h _ htδ
      obtain ⟨β, hβ, -, β', hβ', hR⟩ := h γ hγ
      obtain ⟨h1, a, ha, h2, h3⟩ := hR t ht hγt
      have h' := (ho hδ).mem_trans hβ' hβ
      exact ⟨(ho hδ).mem_trans h1 h', a, ha, (ho hδ).mem_trans h2 h', h3⟩
    exact ⟨isLimitOrdinal_of_unbounded (ho hδ) (fun he ↦ ZFSet.notMem_empty _ (he ▸ h0)) fun γ hγ ↦
      let ⟨β, hβ, h, _⟩ := h γ hγ; ⟨β, hβ, h⟩, fun t ht h ↦ (key ht h).1, fun t ht h ↦ (key ht h).2⟩
  · refine ⟨isLimitOrdinal_of_unbounded (ho hα) hne fun β hβ ↦
      let ⟨γ, _, _, h, h'⟩ := h β hβ; ⟨γ, h', h⟩, fun t ht htα ↦ ?_,
      fun t ht htα ↦ ?_⟩ <;> obtain ⟨γ, -, hQ, htγ, hγ⟩ := h _ htα
    · exact (ho hα).mem_trans (hQ.2.1 t ht htγ) hγ
    · obtain ⟨a, ha, h1, h2⟩ := hQ.2.2 t ht htγ
      exact ⟨a, ha, (ho hα).mem_trans h1 hγ, h2⟩

end TopologyByExample.Forcing
