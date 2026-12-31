/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Hereditary
public import TopologyByExample.Theorems.RigidTraces.Category
public import TopologyByExample.Theorems.CoverGames
import TopologyByExample.Spaces.MichaelCovers

/-!
# Rothberger subspaces and the Luzin ideal

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {e : Y → X}

/-- A separable nodec space of countable extent is concentrated on
each countable dense set. -/
theorem rothberger [SeparableSpace X] (hn : NodecSpace X)
    (hc : ∀ D : Set X, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) :
    Wins .point .one .sequence X := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense X
  refine MichaelModification.rothberger_of_concentrated hD fun U ho hs ↦ ?_
  have hm := (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho, hd.mono hs⟩).2
  exact small_preimage hn .id hc _ hm

/-- For a subspace of a nodec space with countable π-weight, even
countable extent already implies hereditary Rothberger selection. -/
theorem selection [CountablePiWeight X] (hn : NodecSpace X) (he : IsEmbedding e)
    (hc : ∀ D : Set Y, ¬ D.Countable → ∃ y, AccPt y (𝓟 D)) (S : Set Y) :
    Wins .point .one .sequence S := by
  have hh := hereditary hn he hc
  have hs := hh.out S
  have := countableSpread_of_hereditarilySeparable (X := Y)
  have := countableSpread_of_embedding (IsEmbedding.subtypeVal (p := (· ∈ S)))
  exact rothberger (hn.of_isEmbedding (he.comp .subtypeVal)) countableExtent_of_countableSpread

theorem equivalent [CountablePiWeight X] (hn : NodecSpace X) (he : IsEmbedding e) :
    List.TFAE [∀ D : Set Y, ¬ D.Countable → ∃ y, AccPt y (𝓟 D),
      CountableSpread Y, HereditarilySeparableSpace Y, HereditarilyLindelofSpace Y,
      LindelofSpace Y, Wins .point .one .sequence Y, ∀ S : Set Y, Wins .point .one .sequence S,
      ∀ M : Set X, IsNowhereDense M → (e ⁻¹' M).Countable] := by
  tfae_have 1 → 3 := hereditary hn he
  tfae_have 3 → 2 := fun _ ↦ countableSpread_of_hereditarilySeparable
  tfae_have 2 → 1 := fun _ ↦ countableExtent_of_countableSpread
  tfae_have 1 → 7 := selection hn he
  tfae_have 7 → 4 := fun h ↦
    ⟨fun S _ ↦ isLindelof_iff_lindelofSpace.mpr (menger_lindelof (h S).finite)⟩
  tfae_have 4 → 5 := fun _ ↦ inferInstance
  tfae_have 5 → 1 := fun _ ↦ countableExtent_of_lindelofSpace
  tfae_have 1 → 6 := fun h ↦ by
    have := separable_of_small he (small_preimage hn he h)
    exact rothberger (hn.of_isEmbedding he) h
  tfae_have 6 → 5 := fun h ↦ menger_lindelof h.finite
  tfae_have 1 → 8 := small_preimage hn he
  tfae_have 8 → 3 := fun h ↦ ⟨fun _ ↦ separable_of_small (he.comp .subtypeVal)
    fun M hm ↦ (h M hm).preimage Subtype.val_injective⟩
  tfae_finish

open BooleanLuzin

/-- There is no density hypothesis on the chosen subspace. -/
theorem lindelof_iff (A : Set Full) :
    LindelofSpace A ↔ ∀ M : Set Branch, IsMeagre M → (project '' A ∩ M).Countable := by
  have := pi_weight dense_univ
  have he : LindelofSpace A ↔ ∀ M : Set Full, IsNowhereDense M →
      ((Subtype.val : A → Full) ⁻¹' M).Countable :=
    (equivalent (nodec dense_univ) (IsEmbedding.subtypeVal (p := (· ∈ A)))).out 5 8
  rw [he]
  constructor
  · intro h M hm
    obtain ⟨T, ht, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
    have hpre (D) (hd : D ∈ T) :
        (project '' A ∩ D).Countable := by
      have hn : IsNowhereDense ((project : Full → Branch) ⁻¹' D) :=
        (nowhere_iff dense_univ).mpr ((ht _ hd).mono (image_preimage_subset _ _))
      refine ((h _ hn).image (fun x : A ↦ project x.val)).mono ?_
      rintro _ ⟨⟨x, hx, rfl⟩, hx'⟩
      exact ⟨⟨x, hx⟩, hx', rfl⟩
    have hsub : project '' A ∩ M ⊆ ⋃ D ∈ T, project '' A ∩ D := by
      intro x hx
      obtain ⟨D, hd, hx'⟩ := hs hx.2
      exact mem_iUnion₂.mpr ⟨D, hd, hx.1, hx'⟩
    exact (hc.biUnion hpre).mono hsub
  intro h N hn
  have hc := h _ ((nowhere_iff dense_univ).mp hn).isMeagre
  refine (hc.preimage (project_injective.comp (Subtype.val_injective (p := (· ∈ A))))).mono ?_
  exact fun x hx ↦ ⟨mem_image_of_mem _ x.property, mem_image_of_mem _ hx⟩

end TopologyByExample.RigidTraces
