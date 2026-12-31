/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.Partitions
public import TopologyByExample.Theorems.CountableDispersionSet
import all TopologyByExample.Theorems.PolishSpacesCompactDim

/-!
# Normal spaces with a small set meeting their nontrivial continua

Separate the first pair of closed sets by a level avoiding the given
small set. The level is punctiform, so the next separation problem can
be solved there by clopen sets and extended to the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.DispersionNetwork

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]


private theorem avoid {A B : Set X} (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B)
    {D : Set X} (hs : #D < 𝔠) :
    ∃ L, IsPartitionBetween L A B ∧ Disjoint L D := by
  obtain ⟨f, hf, hg, -⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  have hex : ¬ Ioo (0 : ℝ) 1 ⊆ f '' D := by
    intro h
    have he := (lift_le.mpr (mk_le_mk_of_subset h)).trans mk_image_le_lift
    rw [mk_Ioo_real zero_lt_one, lift_continuum, lift_id'] at he
    exact hs.not_ge he
  obtain ⟨t, ht, hn⟩ := not_subset.mp hex
  refine ⟨f ⁻¹' {t}, ⟨isClosed_singleton.preimage f.continuous,
    f ⁻¹' Iio t, f ⁻¹' Ioi t, isOpen_Iio.preimage f.continuous,
    isOpen_Ioi.preimage f.continuous,
    disjoint_left.mpr (fun _ h₁ h₂ ↦ lt_asymm h₁ h₂), ?_, ?_, ?_⟩, ?_⟩
  · intro x hx
    change f x < t
    rw [hf hx]
    exact ht.1
  · intro x hx
    change t < f x
    rw [hg hx]
    exact ht.2
  · ext x
    exact ⟨fun h ↦ h.elim ne_of_lt ne_of_gt, lt_or_gt_of_ne⟩
  exact disjoint_left.mpr fun x hx hy ↦ hn ⟨x, hy, hx⟩

private theorem separate_level {A B L : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) (hl : IsClosed L) [SigmaCompactSpace L] [PunctiformSpace L] :
    ∃ M, IsPartitionBetween M A B ∧ Disjoint L M := by
  have : NormalSpace L := hl.isClosedEmbedding_subtypeVal.normalSpace
  have hp : TotallyPathDisconnectedSpace L := PolishSpaces.punctiform_totallyPathDisconnected
  have : T1Space L := by
    refine ⟨fun {x} ↦ isClosed_of_closure_subset fun y hy ↦ ?_⟩
    exact (hp.eq_of_joined _ _ ((specializes_iff_mem_closure.mpr hy).joinedIn
      (mem_univ _) (mem_univ _)).joined).symm
  have : T4Space L := ⟨⟩
  obtain ⟨U, hu, hU, hB⟩ :=
    PolishSpaces.exists_isClopen_separator_of_sigmaCompact_punctiform
      (ha.preimage (continuous_subtypeVal (p := (· ∈ L)))) (hb.preimage continuous_subtypeVal)
      (hd.preimage _)
  let C := Subtype.val '' U
  let E := Subtype.val '' Uᶜ
  have hc : IsClosed C := hl.isClosedEmbedding_subtypeVal.isClosedMap _ hu.isClosed
  have he : IsClosed E := hl.isClosedEmbedding_subtypeVal.isClosedMap _ hu.compl.isClosed
  have hj : Disjoint (A ∪ C) (B ∪ E) := by
    refine disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨hd, ?_⟩,
      disjoint_union_right.mpr ⟨?_, disjoint_image_of_injective Subtype.val_injective
        disjoint_compl_right⟩⟩
    · refine disjoint_left.mpr ?_
      rintro _ h ⟨x, hx, rfl⟩
      exact hx (hU h)
    exact disjoint_left.mpr (by rintro _ ⟨x, hx, rfl⟩ h; exact disjoint_left.mp hB hx h)
  obtain ⟨V, W, hv, hw, hV, hW, hVW⟩ := normal_separation (ha.union hc) (hb.union he) hj
  refine ⟨(V ∪ W)ᶜ, ⟨(hv.union hw).isClosed_compl, V, W, hv, hw, hVW,
    subset_union_left.trans hV, subset_union_left.trans hW, (compl_compl _).symm⟩, ?_⟩
  refine disjoint_compl_right.mono_left fun x hx ↦ ?_
  by_cases h : (⟨x, hx⟩ : L) ∈ U
  · exact Or.inl (hV (Or.inr ⟨⟨x, hx⟩, h, rfl⟩))
  exact Or.inr (hW (Or.inr ⟨⟨x, hx⟩, h, rfl⟩))

variable [SigmaCompactSpace X]

/-- It suffices to hit every nontrivial compact connected subset in fewer
than continuum many points altogether. -/
theorem small {D : Set X} (hs : #D < 𝔠)
    (ht : ∀ K : Set X, K ⊆ Dᶜ → IsCompact K → IsPreconnected K → K.Subsingleton) :
    DimAtMostOneSpace X := by
  refine ⟨ChartDimension.Partitions.coveringDimLe ?_⟩
  intro A B h
  obtain ⟨L, hl, hd⟩ := avoid (h 0).1 (h 0).2.1 (h 0).2.2 hs
  have : SigmaCompactSpace L := hl.1.sigmaCompactSpace
  have : PunctiformSpace L := by
    refine ⟨fun K hc hp a ha b hb ↦ Subtype.ext ?_⟩
    refine ht _ ?_ (hc.image continuous_subtypeVal)
      (hp.image _ continuous_subtypeVal.continuousOn) (mem_image_of_mem _ ha)
      (mem_image_of_mem _ hb)
    rintro _ ⟨x, _, rfl⟩
    exact disjoint_left.mp hd x.property
  obtain ⟨M, hm, hj⟩ := separate_level (h 1).1 (h 1).2.1 (h 1).2.2 hl.1
  refine ⟨fun i ↦ if i = 0 then L else M, ?_, ?_⟩
  · intro i
    fin_cases i
    · exact hl
    exact hm
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  exact disjoint_left.mp hj (mem_iInter.mp hx 0) (mem_iInter.mp hx 1)

/-- The normal σ-compact dispersion theorem needs no separation axiom on points. -/
theorem dimension [HasCountableDispersionSet X] : DimAtMostOneSpace X := by
  obtain ⟨D, hc, hd⟩ := HasCountableDispersionSet.exists_set (X := X)
  exact small (hc.le_aleph0.trans_lt aleph0_lt_continuum) fun K h _ ↦ hd K h

end TopologyByExample.DispersionNetwork
