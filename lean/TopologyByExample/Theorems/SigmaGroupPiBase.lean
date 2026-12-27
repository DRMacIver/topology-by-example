/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupCofinal
public import TopologyByExample.Theorems.SigmaGroupRefine

/-!
# Point-countable π-bases for groups in Σ-products

A topological group embedding as a space into a Σ-product of
first-countable spaces has a point-countable π-base. No algebraic
structure on the factors, or homomorphism condition, is needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal Cardinals OrdinalFunction

variable {G I : Type} [Group G] [TopologicalSpace G]

omit [Group G] in
private theorem indexed_base (x : G) :
    ∃ U : (localCharacter G x).ord.ToType → Set G, (∀ j, IsOpen (U j) ∧ x ∈ U j) ∧
      ∀ P ∈ 𝓝 x, ∃ j, U j ⊆ P := by
  obtain ⟨B, hb, hu, hc⟩ := exists_nhds_basis_mk_eq_localCharacter x
  obtain ⟨e⟩ := Cardinal.eq.mp ((mk_ord_toType _).trans hc.symm)
  refine ⟨fun j ↦ (e j).val, fun j ↦ hb _ (e j).property, ?_⟩
  intro P hp
  obtain ⟨V, hv, hs⟩ := hu _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hp)
  refine ⟨e.symm ⟨V, hv⟩, ?_⟩
  simp only [e.apply_symm_apply]
  exact hs.trans interior_subset

variable [IsTopologicalGroup G]

private theorem regular_marks (p : Presentation G I) {κ : Cardinal.{0}}
    (U : κ.ord.ToType → Set G) (hU : ∀ j, U j ∈ 𝓝 (1 : G))
    (hk : ℵ₀ < κ) (hr : κ.IsRegular) (hg : κ ≤ localCharacter G 1) :
    LocallyMarked U := by
  have hc : #(univ : Set κ.ord.ToType) ≤ κ := by rw [mk_univ, mk_ord_toType]
  obtain ⟨_, -, hb⟩ := pool p U hU hk hr hg hc
  obtain ⟨b, -⟩ := hb ∅ (by simpa using hr.pos)
  exact ⟨b.mark, b.marks, _, (step b.root 0).property,
    fun x hx j ↦ b.local_reach x hx j (mem_univ _)⟩

/-- A Σ-product embedding suffices for a point-countable π-base. -/
theorem point_countable (h : SigmaEmbedding G) : PointCountablePiBase G := by
  obtain ⟨U, ho, hb⟩ := indexed_base (1 : G)
  have hu : Scales U := ⟨ho, hb⟩
  apply hu.piBase
  have hm (j) : U j ∈ 𝓝 (1 : G) := (ho j).1.mem_nhds (ho j).2
  let κ := localCharacter G 1
  rcases le_or_gt κ ℵ₀ with hk | hk
  · have hc : (univ : Set κ.ord.ToType).Countable :=
      le_aleph0_iff_set_countable.mp (by rw [mk_univ, mk_ord_toType]; exact hk)
    exact ⟨fun _ ↦ univ, ⟨fun _ ↦ isOpen_univ, fun _ ↦ hc.mono (subset_univ _)⟩,
      univ, univ_mem, fun _ _ j ↦ ⟨1, (ho j).2, mem_univ _⟩⟩
  obtain ⟨I, ⟨p⟩⟩ := presentation h
  rcases lt_or_ge κ.ord.cof κ with hs | hr
  · exact singular_marks h p U hm hk hs le_rfl
  exact regular_marks p U hm hk ⟨hk.le, hr⟩ le_rfl

end TopologyByExample.SigmaGroup
