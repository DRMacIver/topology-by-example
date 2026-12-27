/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Dual
public import TopologyByExample.Theorems.HereditaryNss.Test
public import TopologyByExample.Theorems.CompactAbelian.DeterminedIffMetrizable

/-!
# Compact abelian groups without small subgroups

An identity neighbourhood controls the common kernel of finitely many
characters by compactness of its complement. In the reverse direction
the right half-plane gives a neighbourhood test on each circle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

open OpenProblems.Solutions.CompactAbelian

variable {A : Type} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
  [T2Space A] [CompactSpace A]

local notation "Char" => ContinuousMonoidHom A Circle

/-- The dual of a compact Hausdorff abelian group without small subgroups
is finitely generated. -/
theorem dual_fg (h : Small A) : IsMulFG Char := by
  obtain ⟨U, hu, ht⟩ := h
  obtain ⟨V, hv, ho, h₁⟩ := mem_nhds_iff.mp hu
  let T (χ : Char) := {x | χ x ≠ 1}
  have hc : Vᶜ ⊆ ⋃ χ, T χ := by
    intro x hx
    obtain ⟨χ, hχ⟩ := charsSeparate_of_compact A x fun h ↦ hx (h.symm ▸ h₁)
    exact mem_iUnion.mpr ⟨χ, hχ⟩
  obtain ⟨s, hs⟩ := ho.isClosed_compl.isCompact.elim_finite_subcover T
    (fun χ ↦ (isClosed_eq χ.continuous continuous_const).isOpen_compl) hc
  refine Group.isMulFG_iff.mpr ⟨s, generates_dual _ fun a ha ↦ ?_⟩
  let K := ⨅ χ ∈ s, χ.toMonoidHom.ker
  have hK : K = ⊥ := by
    apply ht
    refine Subset.trans ?_ hv
    intro x hx
    by_contra hn
    obtain ⟨χ, hχ, he⟩ := mem_iUnion₂.mp (hs hn)
    exact he ((iInf₂_le χ hχ : K ≤ χ.toMonoidHom.ker) hx)
  have ha' : a ∈ K := by
    simp only [K, Subgroup.mem_iInf]
    exact ha
  exact Subgroup.mem_bot.mp (hK ▸ ha')

omit [T2Space A] [CompactSpace A] [IsTopologicalGroup A] in
/-- A finite separating family provides a test neighbourhood. -/
theorem small_of_separating (s : Finset Char)
    (hs : ∀ a : A, (∀ χ ∈ s, χ a = 1) → a = 1) : Small A := by
  let U := ⋂ χ ∈ s, χ ⁻¹' halfPlane
  have hU : U ∈ 𝓝 (1 : A) := by
    apply (isOpen_biInter_finset fun χ _ ↦ isOpen_halfPlane.preimage χ.continuous).mem_nhds
    exact mem_iInter₂.mpr fun χ _ ↦ by simpa using one_mem_halfPlane
  refine ⟨U, hU, fun H hh ↦ bot_unique fun x hx ↦ Subgroup.mem_bot.mpr (hs x ?_)⟩
  intro χ hχ
  exact eq_one_of_forall_pow_mem_halfPlane (χ x) fun j _ ↦ by
    rw [← map_pow]
    exact mem_iInter₂.mp (hh (H.pow_mem hx j)) χ hχ

end TopologyByExample.HereditaryNss
