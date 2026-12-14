/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Order.Zorn

/-!
# A minimal closed subspace projecting onto the second factor

Compactness of the first factor keeps the projection surjective when taking intersections
of decreasing chains of closed sets. On a minimal such set, every nonempty relatively
open set projects onto a set with nonempty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.BiconnectedGroups

/-- In a closed subset of a product surjecting onto the second factor, compactness of the
first factor gives a closed subspace projecting irreducibly onto the second factor. -/
theorem minimal_closed_projection {A B : Type} [TopologicalSpace A] [CompactSpace A]
    [TopologicalSpace B] (F : Set (A × B)) (hc : IsClosed F)
    (hs : ∀ b, ∃ a, (a, b) ∈ F) :
    ∃ M : Set (A × B), IsClosed M ∧ M ⊆ F ∧ (∀ b, ∃ a, (a, b) ∈ M) ∧
      ∀ U : Set M, IsOpen U → U.Nonempty → (interior ((fun x : M ↦ x.val.2) '' U)).Nonempty := by
  let P := {K : Set (A × B) | IsClosed K ∧ ∀ b, ∃ a, (a, b) ∈ K}
  have bound : ∀ C ⊆ P, IsChain (· ⊆ ·) C → C.Nonempty →
      ∃ K ∈ P, ∀ L ∈ C, K ⊆ L := by
    intro C hC hchain hn
    have : Nonempty C := hn.to_subtype
    refine ⟨⋂₀ C, ⟨isClosed_sInter fun _ h ↦ (hC h).1, ?_⟩, fun _ ↦ sInter_subset_of_mem⟩
    intro b
    let fiber (K : C) := {a : A | (a, b) ∈ K.val}
    have hcl (K : C) : IsClosed (fiber K) :=
      (hC K.property).1.preimage (continuous_id.prodMk continuous_const)
    have hd : Directed (· ⊇ ·) fiber := by
      intro K L
      rcases hchain.total K.property L.property with h | h
      · exact ⟨K, Subset.rfl, fun _ ha ↦ h ha⟩
      · exact ⟨L, fun _ ha ↦ h ha, Subset.rfl⟩
    obtain ⟨a, ha⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      fiber hd (fun K ↦ (hC K.property).2 b) (fun K ↦ (hcl K).isCompact) hcl
    exact ⟨a, fun K hK ↦ mem_iInter.mp ha ⟨K, hK⟩⟩
  obtain ⟨M, hMF, ⟨hM, hm⟩, hmin⟩ := zorn_superset_nonempty P bound F ⟨hc, hs⟩
  refine ⟨M, hM, hMF, hm, ?_⟩
  rintro U hU ⟨x, hx⟩
  let L := Subtype.val '' Uᶜ
  have hL : IsClosed L := hM.isClosedMap_subtypeVal _ hU.isClosed_compl
  have hns : ¬∀ b, ∃ a, (a, b) ∈ L := by
    intro h
    have hsub : L ⊆ M := image_subset_iff.mpr fun y _ ↦ y.property
    obtain ⟨y, hy, he⟩ := hmin ⟨hL, h⟩ hsub x.property
    exact hy (Subtype.val_injective he ▸ hx)
  push Not at hns
  obtain ⟨b, hb⟩ := hns
  have ho := (isClosedMap_snd_of_compactSpace L hL).isOpen_compl
  have hsub : (Prod.snd '' L)ᶜ ⊆ (fun x : M ↦ x.val.2) '' U := by
    intro y hy
    obtain ⟨a, ha⟩ := hm y
    refine ⟨⟨(a, y), ha⟩, ?_, rfl⟩
    by_contra he
    exact hy ⟨(a, y), ⟨⟨_, ha⟩, he, rfl⟩, rfl⟩
  refine ⟨b, interior_maximal hsub ho ?_⟩
  rintro ⟨⟨a, b⟩, ha, rfl⟩
  exact hb a ha

end TopologyByExample.BiconnectedGroups
