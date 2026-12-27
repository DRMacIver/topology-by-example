/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.Theorems.EulerCorrection
import Mathlib.Topology.GDelta.MetrizableSpace
import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Operators.SumCompactCovers
import TopologyByExample.Spaces.BingPart01
import TopologyByExample.Spaces.MengerNonSigmaCompactRealSet
import TopologyByExample.Theorems.Collectionwise
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.GenericPoints
import TopologyByExample.Theorems.ProjectionNegative
import TopologyByExample.Theorems.SparseTwin029
import all TopologyByExample.Theorems.CoverGames
import TopologyByExample.Theorems.TelgarskyMenger
import TopologyByExample.Spaces.CWWedgeLandmarks

/-!
# Contractible one-point extensions and the figure eight

A space with a point whose only neighbourhood is the whole space, or with a point in every nonempty
open set, is contractible. The disjoint sum of a contractible space and the figure eight has Euler
characteristic zero.

* The open extension of a completely normal space is completely normal. Bing's Example H is an open
  subspace that is not collectionwise normal.
* The closed extension of a space is Menger if the space is, and a winning strategy in the Menger
  game on it gives one on the space. We use a set of reals that is Menger and not σ-compact.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ExtensionPoints

private theorem euler_sum {X : Type} [TopologicalSpace X] [ContractibleSpace X] :
    EulerCharacteristicZeroSpace (X ⊕ FigureEight) := by
  have := CWComplexes.contractible_acyclic (X := X)
  have := CWComplexes.acyclic_rationallyAcyclic (X := X)
  have h : IndependentProjection.HasEuler X 1 :=
    IndependentProjection.hasEuler_iff_over_rat.mpr CWComplexes.HasEulerOver.of_acyclic
  have h := h.sum IndependentProjection.hasEuler_figureEight
  rw [add_neg_cancel] at h
  exact IndependentProjection.hasEuler_zero_iff.1 h

/-! ### Complete normality -/

section Normal

variable {X : Type} [TopologicalSpace X]

private theorem open_completelyNormal [CompletelyNormalSpace X] :
    CompletelyNormalSpace (OpenExtension X) where
  completely_normal s t hst hts := by
    rcases s.eq_empty_or_nonempty with rfl | hs
    · simp
    rcases t.eq_empty_or_nonempty with rfl | ht
    · simp
    have hps : OpenExtension.point ∉ s := fun h ↦
      disjoint_left.1 hts h (OpenExtension.point_mem_closure ht)
    have hpt : OpenExtension.point ∉ t := fun h ↦
      disjoint_left.1 hst (OpenExtension.point_mem_closure hs) h
    have hemb := OpenExtension.isOpenEmbedding_some (X := X)
    have h : Disjoint (𝓝ˢ (OpenExtension.some ⁻¹' s : Set X))
        (𝓝ˢ (OpenExtension.some ⁻¹' t : Set X)) := by
      refine completely_normal ?_ ?_
      · rw [hemb.isEmbedding.isInducing.closure_eq_preimage_closure_image]
        refine Disjoint.preimage _ (hst.mono_left (closure_mono (image_preimage_subset _ _)))
      · rw [hemb.isEmbedding.isInducing.closure_eq_preimage_closure_image]
        refine Disjoint.preimage _ (hts.mono_right (closure_mono (image_preimage_subset _ _)))
    obtain ⟨U, V, hU, hV, hsU, htV, hd⟩ := separatedNhds_iff_disjoint.2 h
    refine separatedNhds_iff_disjoint.1 ⟨OpenExtension.some '' U, OpenExtension.some '' V,
      hemb.isOpenMap _ hU, hemb.isOpenMap _ hV, ?_, ?_,
      (disjoint_image_iff hemb.injective).2 hd⟩
    · rw [← OpenExtension.image_some_preimage_some hps]
      exact image_mono hsU
    · rw [← OpenExtension.image_some_preimage_some hpt]
      exact image_mono htV

private theorem sum_completelyNormal {Y : Type} [TopologicalSpace Y] [CompletelyNormalSpace X]
    [CompletelyNormalSpace Y] : CompletelyNormalSpace (X ⊕ Y) where
  completely_normal s t hst hts := by
    have hl : Disjoint (𝓝ˢ (Sum.inl ⁻¹' s : Set X)) (𝓝ˢ (Sum.inl ⁻¹' t)) := by
      refine completely_normal ?_ ?_
      · rw [(IsEmbedding.inl (X := X) (Y := Y)).isInducing.closure_eq_preimage_closure_image]
        exact Disjoint.preimage _ (hst.mono_left (closure_mono (image_preimage_subset _ _)))
      · rw [(IsEmbedding.inl (X := X) (Y := Y)).isInducing.closure_eq_preimage_closure_image]
        exact Disjoint.preimage _ (hts.mono_right (closure_mono (image_preimage_subset _ _)))
    have hr : Disjoint (𝓝ˢ (Sum.inr ⁻¹' s : Set Y)) (𝓝ˢ (Sum.inr ⁻¹' t)) := by
      refine completely_normal ?_ ?_
      · rw [(IsEmbedding.inr (X := X) (Y := Y)).isInducing.closure_eq_preimage_closure_image]
        exact Disjoint.preimage _ (hst.mono_left (closure_mono (image_preimage_subset _ _)))
      · rw [(IsEmbedding.inr (X := X) (Y := Y)).isInducing.closure_eq_preimage_closure_image]
        exact Disjoint.preimage _ (hts.mono_right (closure_mono (image_preimage_subset _ _)))
    obtain ⟨U, V, hU, hV, hsU, htV, hd⟩ := separatedNhds_iff_disjoint.2 hl
    obtain ⟨U', V', hU', hV', hsU', htV', hd'⟩ := separatedNhds_iff_disjoint.2 hr
    refine separatedNhds_iff_disjoint.1 ⟨Sum.inl '' U ∪ Sum.inr '' U', Sum.inl '' V ∪ Sum.inr '' V',
      (isOpenMap_inl _ hU).union (isOpenMap_inr _ hU'),
      (isOpenMap_inl _ hV).union (isOpenMap_inr _ hV'), ?_, ?_, ?_⟩
    · rintro (x | y) h
      · exact Or.inl ⟨x, hsU h, rfl⟩
      · exact Or.inr ⟨y, hsU' h, rfl⟩
    · rintro (x | y) h
      · exact Or.inl ⟨x, htV h, rfl⟩
      · exact Or.inr ⟨y, htV' h, rfl⟩
    · refine disjoint_left.2 ?_
      rintro _ (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩) (⟨z, hz, h⟩ | ⟨z, hz, h⟩)
      · exact disjoint_left.1 hd hx (Sum.inl.inj h ▸ hz)
      · exact Sum.inr_ne_inl h
      · exact Sum.inl_ne_inr h
      · exact disjoint_left.1 hd' hy (Sum.inr.inj h ▸ hz)

end Normal

private theorem bing_contractible : ContractibleSpace (OpenExtension BingExampleH.Space) :=
  have : HasFocalPoint (OpenExtension BingExampleH.Space) :=
    ⟨OpenExtension.point, OpenExtension.specializes_point⟩
  HasFocalPoint.contractible

open FrontierMined in
/-- A completely normal space with vanishing Euler characteristic need not be hereditarily
collectionwise normal. -/
theorem op11466 : RankedTriple0854 := by
  have := bing_contractible
  have := FigureEight.compactSpace
  have := FigureEight.cwComplexSpace
  have : MetrizableSpace FigureEight := CWComplexes.cw_compact_metrizable
  have : CompletelyNormalSpace (OpenExtension BingExampleH.Space) := open_completelyNormal
  refine ⟨OpenExtension BingExampleH.Space ⊕ FigureEight, inferInstance, sum_completelyNormal,
    euler_sum, fun h ↦ BingExampleH.not_collectionwiseNormalSpace ?_⟩
  have he : IsEmbedding (Sum.inl ∘ OpenExtension.some :
      BingExampleH.Space → OpenExtension BingExampleH.Space ⊕ FigureEight) :=
    IsEmbedding.inl.comp OpenExtension.isEmbedding_some
  exact (Homeomorph.collectionwiseNormal_iff he.toHomeomorph).2 (h.subspace _)

/-! ### The Menger game -/

section Menger

open CoverGames

variable {X : Type} [TopologicalSpace X]

/-- A Menger space together with a compact set. -/
private theorem menger_of_compact {T : Type} [TopologicalSpace T] {i : X → T} (hi : Continuous i)
    {K : Set T} (hK : IsCompact K) (hc : range i ∪ K = univ) (h : Wins .point .fin .sequence X) :
    Wins .point .fin .sequence T := by
  classical
  obtain ⟨F, -, hF⟩ := h.out
  have key (U : ℕ → Set (Set T)) : ∃ S : ℕ → Set (Set T), (∀ n, Legal .point (U n)) →
      (∀ n, S n ⊆ U n ∧ (S n).Finite) ∧ Covers .point (⋃ n, S n) := by
    by_cases hU : ∀ n, Legal .point (U n)
    swap
    · exact ⟨fun _ ↦ ∅, fun h ↦ (hU h).elim⟩
    have hmem (n : ℕ) (x : T) : ∃ u ∈ U n, x ∈ u := by
      obtain ⟨u, hu, hxu⟩ := (hU n).2.2.2 {x} ⟨x, rfl⟩
      exact ⟨u, hu, hxu rfl⟩
    obtain ⟨hs, hcov⟩ := hF (fun n ↦ preimage i '' U n) fun n ↦
      ⟨(hU n).1.image _, by rintro _ ⟨u, hu, rfl⟩; exact ((hU n).2.1 u hu).preimage hi,
        fun h ↦ (h rfl).elim, by
          rintro _ ⟨x, rfl⟩
          obtain ⟨u, hu, hxu⟩ := hmem n (i x)
          exact ⟨_, ⟨u, hu, rfl⟩, singleton_subset_iff.2 hxu⟩⟩
    have hlift (n : ℕ) := exists_subset_image_finite_and.1 ⟨_, (hs n).1, (hs n).2, rfl⟩
    choose S hSU hSf hSF using hlift
    obtain ⟨t, htU, htf, htK⟩ := hK.elim_finite_subcover_image (b := U 0) (c := id)
      (fun u hu ↦ (hU 0).2.1 u hu) fun x _ ↦ by
        obtain ⟨u, hu, hxu⟩ := hmem 0 x
        exact mem_iUnion₂.2 ⟨u, hu, hxu⟩
    refine ⟨fun n ↦ S n ∪ if n = 0 then t else ∅, fun _ ↦ ⟨fun n ↦ ⟨union_subset (hSU n) ?_,
      (hSf n).union ?_⟩, ?_⟩⟩
    · split_ifs with hn
      · exact hn ▸ htU
      · exact empty_subset _
    · split_ifs
      · exact htf
      · exact finite_empty
    · rintro _ ⟨x, rfl⟩
      rcases hc.symm.subset (mem_univ x) with ⟨y, rfl⟩ | hx
      · obtain ⟨v, hv, hyv⟩ := hcov {y} ⟨y, rfl⟩
        obtain ⟨n, hn⟩ := mem_iUnion.1 hv
        replace hn := (hSF n).symm ▸ hn
        obtain ⟨u, hu, rfl⟩ := hn
        exact ⟨u, mem_iUnion.2 ⟨n, Or.inl hu⟩, singleton_subset_iff.2 (hyv rfl)⟩
      · obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 (htK hx)
        exact ⟨u, mem_iUnion.2 ⟨0, Or.inr (by simpa using hu)⟩, singleton_subset_iff.2 hxu⟩
  choose S hS using key
  exact ⟨⟨S, fun U V n h ↦ by rw [show U = V from funext fun k ↦ h k trivial], hS⟩⟩

private def lift (V : Set X) : Set (ClosedExtension X) :=
  insert ClosedExtension.point (ClosedExtension.some '' V)

private theorem strategy (h : Wins .point .fin .history (ClosedExtension X)) :
    Wins .point .fin .history X := by
  obtain ⟨F, hg, hF⟩ := h.out
  have htrace (V : Set X) : ClosedExtension.some ⁻¹' lift V = V := by
    ext x
    refine ⟨?_, fun h ↦ Or.inr ⟨x, h, rfl⟩⟩
    rintro (h | ⟨y, hy, h⟩)
    · exact (ClosedExtension.point_ne_some x h.symm).elim
    · exact ClosedExtension.some_injective h ▸ hy
  refine ⟨⟨fun U n ↦ preimage ClosedExtension.some '' F (fun k ↦ lift '' U k) n, ?_, ?_⟩⟩
  · intro U V n h
    exact congrArg _ (hg _ _ n fun k hk ↦ congrArg (Set.image lift) (h k hk))
  · intro U hU
    obtain ⟨hs, hc⟩ := hF (fun k ↦ lift '' U k) fun n ↦ by
      refine ⟨(hU n).1.image _, ?_, fun h ↦ (h rfl).elim, ?_⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact ClosedExtension.isOpen_insert_point_image ((hU n).2.1 u hu)
      · rintro _ ⟨x, rfl⟩
        rcases x with _ | x
        · obtain ⟨u, hu⟩ := (hU n).1
          exact ⟨_, ⟨u, hu, rfl⟩, singleton_subset_iff.2 (mem_insert _ _)⟩
        · obtain ⟨u, hu, hxu⟩ := (hU n).2.2.2 {x} ⟨x, rfl⟩
          exact ⟨_, ⟨u, hu, rfl⟩, singleton_subset_iff.2 (Or.inr ⟨x, hxu rfl, rfl⟩)⟩
    refine ⟨fun n ↦ ⟨?_, (hs n).2.image _⟩, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨u, hu, rfl⟩ := (hs n).1 hv
      rw [htrace]
      exact hu
    · rintro _ ⟨x, rfl⟩
      obtain ⟨v, hv, hxv⟩ := hc {ClosedExtension.some x} ⟨_, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.1 hv
      exact ⟨_, mem_iUnion.2 ⟨n, v, hn, rfl⟩, singleton_subset_iff.2 (hxv rfl)⟩

end Menger

open FrontierMined SatSEMengerSet in
/-- A Menger space with vanishing Euler characteristic need not be strategically Menger. -/
theorem op11428 : RankedTriple0688 := by
  have : HasGenericPoint (ClosedExtension MengerSetSpace) :=
    ⟨ClosedExtension.point, ClosedExtension.point_specializes⟩
  have : ContractibleSpace (ClosedExtension MengerSetSpace) := HasGenericPoint.contractible
  have := FigureEight.compactSpace
  refine ⟨ClosedExtension MengerSetSpace ⊕ FigureEight, inferInstance, euler_sum, ?_, fun h ↦ ?_⟩
  · refine menger_of_compact (i := Sum.inl ∘ ClosedExtension.some)
      (continuous_inl.comp ClosedExtension.continuous_some)
      (K := {Sum.inl ClosedExtension.point} ∪ range Sum.inr)
      (isCompact_singleton.union (isCompact_range continuous_inr)) ?_ menger
    refine eq_univ_of_forall ?_
    rintro ((_ | x) | y)
    · exact Or.inr (Or.inl rfl)
    · exact Or.inl ⟨x, rfl⟩
    · exact Or.inr (Or.inr ⟨y, rfl⟩)
  · let := metrizableSpaceMetric MengerSetSpace
    have : GDeltaSpace MengerSetSpace := ⟨fun _ h ↦ h.isGδ⟩
    exact not_sigmaCompact (SatE.sigmaCompact_of_strategicallyMenger
      (strategy (CoverGames.SumCovers.restrict h)))

end TopologyByExample.OpenProblems.Resolved.ExtensionPoints
