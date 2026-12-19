/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionTag
import TopologyByExample.Spaces.Sphere
import all TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import TopologyByExample.Theorems.PolishSpacesAtlasBase
import TopologyByExample.Theorems.PiBases
import TopologyByExample.Theorems.LeafBundle003

/-!
# Topology of a sphere attachment

The pair of retractions embeds the attachment as a closed subspace
of the product. Away from the point of attachment the inclusions are
open. This suffices to lift local π-bases and the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.Tag

open WedgeAt Sapirovskii CWManifolds CWComplexes PolishSpaces

variable {X : Type} [TopologicalSpace X] {x : X} {s : S}

local notation "W" => WedgeAt S X s x

/-- Each summand sits on an axis of the product. -/
theorem axes [T1Space X] :
    IsClosedEmbedding (fun w : W ↦ (retractLeft w, retractRight w)) := by
  rw [IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap]
  refine ⟨continuous_retractLeft.prodMk continuous_retractRight, ?_, ?_⟩
  · intro w v h
    rcases parts w with ⟨a, rfl⟩ | ⟨b, rfl⟩ <;>
      rcases parts v with ⟨c, rfl⟩ | ⟨d, rfl⟩ <;>
      simp only [retractLeft_inl, retractRight_inl, retractLeft_inr, retractRight_inr,
        Prod.mk.injEq, and_true, true_and] at h
    · rw [h]
    · exact inl_eq_inr_iff.mpr ⟨h.1, h.2.symm⟩
    · exact (inl_eq_inr_iff.mpr ⟨h.1.symm, h.2⟩).symm
    · rw [h]
  intro U hu
  have eq : (fun w : W ↦ (retractLeft w, retractRight w)) '' U =
      (inl ⁻¹' U) ×ˢ {x} ∪ {s} ×ˢ (inr ⁻¹' U) := by
    ext ⟨a, b⟩
    constructor
    · rintro ⟨w, hw, he⟩
      rcases parts w with ⟨c, rfl⟩ | ⟨d, rfl⟩ <;>
        simp only [retractLeft_inl, retractRight_inl, retractLeft_inr, retractRight_inr,
          Prod.mk.injEq] at he
      · exact Or.inl ⟨he.1 ▸ hw, he.2.symm⟩
      · exact Or.inr ⟨he.1.symm, he.2 ▸ hw⟩
    rintro (⟨ha, hb⟩ | ⟨ha, hb⟩)
    · exact ⟨inl a, ha, Prod.ext (retractLeft_inl a) ((retractRight_inl a).trans
        (show b = x from hb).symm)⟩
    exact ⟨inr b, hb, Prod.ext ((retractLeft_inr b).trans (show a = s from ha).symm)
      (retractRight_inr b)⟩
  rw [eq]
  exact ((hu.preimage WedgeAt.continuous_inl).prod isClosed_singleton).union
    (isClosed_singleton.prod (hu.preimage WedgeAt.continuous_inr))

/-- Local π-bases lift through a continuous map open off one nonisolated point. -/
theorem pi_at {Y : Type} [TopologicalSpace Y] [T1Space X] [CountablePiCharacter X]
    {f : X → Y} (hf : Continuous f) (a : X) (ha : Dense ({a}ᶜ : Set X))
    (ho : ∀ U, IsOpen U → a ∉ U → IsOpen (f '' U)) (p : X) :
    ∃ B, IsLocalPiBase (f p) B ∧ B.Countable := by
  obtain ⟨B, ⟨hB, hb⟩, hc⟩ := CountablePiCharacter.out p
  refine ⟨(fun U ↦ f '' (U \ {a})) '' B, ⟨?_, ?_⟩, hc.image _⟩
  · rintro _ ⟨U, hu, rfl⟩
    have h := hB U hu
    exact ⟨ho _ (h.1.sdiff isClosed_singleton) (by simp),
      (ha.inter_open_nonempty U h.1 h.2).image f⟩
  intro U hu hp
  obtain ⟨V, hv, hV⟩ := hb _ (hu.preimage hf) hp
  exact ⟨_, mem_image_of_mem _ hv, image_subset_iff.mpr (sdiff_subset.trans hV)⟩


variable [T1Space X]

/-- The two sides inherit their sequential closure tests. -/
theorem frechet [FrechetUrysohnSpace X] : FrechetUrysohnSpace W := by
  refine ⟨fun A z hz ↦ ?_⟩
  rw [CompactHausdorff.wedgeAt_closure_eq isClosed_singleton isClosed_singleton] at hz
  rcases hz with ⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩
  · obtain ⟨u, hu, hux⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ ha
    exact ⟨inl ∘ u, hu, WedgeAt.continuous_inl.continuousAt.tendsto.comp hux⟩
  obtain ⟨v, hv, hvy⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hb
  exact ⟨inr ∘ v, hv, WedgeAt.continuous_inr.continuousAt.tendsto.comp hvy⟩

/-- A finite bound on covering dimension is preserved. -/
theorem dim [h : FiniteDimensionalSpace X] : FiniteDimensionalSpace W := by
  have := sphere_cwComplexSpace
  obtain ⟨m, hm⟩ := (cw_compact_finiteDimensional (X := S)).out
  obtain ⟨n, hn⟩ := h.out
  exact ⟨max m n, (wedgeAt_coveringDimLe_iff isClosed_singleton isClosed_singleton _).mpr
    ⟨hm.mono (le_max_left _ _), hn.mono (le_max_right _ _)⟩⟩

/-- A countable union of zero-dimensional subspaces stays such a union. -/
theorem countableDim [CountableDimensionalSpace X] : CountableDimensionalSpace W := by
  have := sphere_cwComplexSpace
  have := CWComplexes.countableDimensional (X := S)
  have : CountableDimensionalSpace (S × X) := prod_countableDimensional
  exact countableDimensionalSpace_of_isEmbedding axes.isEmbedding

variable [Nontrivial X] [ConnectedSpace X]

/-- Each local π-base may be chosen within a single open side. -/
theorem pi [CountablePiCharacter X] : CountablePiCharacter W := by
  have := sphere_simplyConnected
  have : Nontrivial S := Sphere.nontrivial
  have := CountablePiCharacter.of_first (X := S)
  constructor
  intro z
  rcases parts z with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · exact pi_at WedgeAt.continuous_inl s (dense_compl_singleton s)
      (fun _ ↦ isOpen_image_inl_of_notMem) a
  exact pi_at WedgeAt.continuous_inr x (dense_compl_singleton x)
    (fun _ ↦ isOpen_image_inr_of_notMem) b


private theorem hits {A B : Type} [TopologicalSpace A] [TopologicalSpace B] [BaireSpace A]
    [T1Space A] {f : A → B} (hf : Continuous f) (a : A) (ha : Dense ({a}ᶜ : Set A))
    (ho : ∀ U, IsOpen U → a ∉ U → IsOpen (f '' U))
    {V : ℕ → Set B} (hv : ∀ n, IsOpen (V n)) (hd : ∀ n, Dense (V n))
    {U : Set B} (hu : IsOpen U) {p : A} (hp : f p ∈ U) : (U ∩ ⋂ n, V n).Nonempty := by
  have dense (n) : Dense (f ⁻¹' V n) := by
    refine dense_iff_inter_open.mpr fun O hO hn ↦ ?_
    obtain ⟨_, ⟨b, hb, rfl⟩, h⟩ := (hd n).inter_open_nonempty _
      (ho (O \ {a}) (hO.sdiff isClosed_singleton) (by simp))
      ((ha.inter_open_nonempty O hO hn).image f)
    exact ⟨b, hb.1, h⟩
  obtain ⟨b, hb, h⟩ := (dense_iInter_of_isOpen (fun n ↦ (hv n).preimage hf) dense)
    |>.inter_open_nonempty _ (hu.preimage hf) ⟨p, hp⟩
  exact ⟨f b, hb, mem_iInter.mpr fun n ↦ mem_iInter.mp h n⟩

/-- Every nonempty open set is tested on at least one Baire summand. -/
theorem baire [BaireSpace X] : BaireSpace W := by
  have := sphere_simplyConnected
  have : Nontrivial S := Sphere.nontrivial
  refine ⟨fun V hv hd ↦ dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨w, hw⟩
  rcases parts w with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · exact hits WedgeAt.continuous_inl s (dense_compl_singleton s)
      (fun _ ↦ isOpen_image_inl_of_notMem) hv hd hu hw
  exact hits WedgeAt.continuous_inr x (dense_compl_singleton x)
    (fun _ ↦ isOpen_image_inr_of_notMem) hv hd hu hw

end TopologyByExample.IndependentProjection.Tag
