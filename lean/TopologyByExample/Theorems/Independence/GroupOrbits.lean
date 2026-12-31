/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.GroupPoints
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.CorsonDiagonal
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Operators.KolmogorovQuotient

/-!
# First countability in subspaces of W-groups

Under pointwise countable type, points of countable character meet
every nonempty Gδ set. Open orbits or a small diagonal suffice to
get countable character everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X] [EmbedsInWGroup X]

/-- In any subspace of a W-group of pointwise countable type, the points
of countable character meet every nonempty Gδ subset. -/
theorem wgroup_countable_points (ht : PointwiseCountableType X)
    {s : Set X} (hs : IsGδ s) (hn : s.Nonempty) :
    ∃ x ∈ s, (𝓝 x).IsCountablyGenerated := by
  have : EmbedsInWGroup (SeparationQuotient X) :=
    EmbedsInWGroup.of_embedding KolmogorovQuotient.isEmbedding_mkSection
  obtain ⟨U, hu, rfl⟩ := hs.eq_iInter_nat
  choose V hv he using fun n ↦ SeparationQuotient.isInducing_mk.isOpen_iff.mp (hu n)
  have heq : (⋂ n, U n) = SeparationQuotient.mk ⁻¹' (⋂ n, V n) := by
    rw [preimage_iInter]
    exact congrArg (fun A ↦ ⋂ n, A n) (funext fun n ↦ (he n).symm)
  rw [heq] at hn ⊢
  obtain ⟨q, hq, hb⟩ := wgroup_gdelta_dense
    (KolmogorovQuotient.pointwiseCountableType_iff.mpr ht) (IsGδ.iInter_of_isOpen hv)
    (hn.image _ |>.mono (image_preimage_subset _ _))
  obtain ⟨x, rfl⟩ := SeparationQuotient.surjective_mk q
  refine ⟨x, hq, ?_⟩
  rw [SeparationQuotient.isInducing_mk.nhds_eq_comap]
  infer_instance

/-- Open orbits transfer countable character to all points. -/
theorem wgroup_firstCountable_orbits [OpenOrbitsSpace X] (ht : PointwiseCountableType X) :
    FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨y, ⟨e, rfl⟩, hb⟩ := wgroup_countable_points ht (OpenOrbitsSpace.out x).isGδ
    ⟨x, Homeomorph.refl X, rfl⟩
  rw [← e.symm_apply_apply x, ← e.symm.map_nhds_eq]
  infer_instance

/-- A small diagonal metrizes each compact subspace, so in the T₀ case
every point is a Gδ point. -/
theorem wgroup_gdelta_diagonal [T0Space X] (ht : PointwiseCountableType X)
    (hd : SmallDiagonal X) (x : X) : IsGδ ({x} : Set X) := by
  have := EmbedsInWGroup.completelyRegular (X := X)
  obtain ⟨K, hx, hk, hb⟩ := ht x
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : EmbedsInWGroup K := EmbedsInWGroup.of_embedding IsEmbedding.subtypeVal
  have : CorsonCompactSpace K := CorsonGames.group
  have : SmallDiagonal K := hd.of_injective continuous_subtypeVal Subtype.val_injective
  have : MetrizableSpace K := this.metrizable_of_corson
  exact lift_gdelta_point (x := ⟨x, hx⟩) (gdelta_of_character hb) isClosed_singleton.isGδ

/-- A small diagonal gives first countability without a separation axiom. -/
theorem wgroup_firstCountable_diagonal (ht : PointwiseCountableType X) (hd : SmallDiagonal X) :
    FirstCountableTopology X := by
  have he := KolmogorovQuotient.isEmbedding_mkSection (X := X)
  have : EmbedsInWGroup (SeparationQuotient X) := EmbedsInWGroup.of_embedding he
  have := EmbedsInWGroup.completelyRegular (X := SeparationQuotient X)
  have hp := KolmogorovQuotient.pointwiseCountableType_iff.mpr ht
  exact KolmogorovQuotient.firstCountableTopology_iff.mp
    (hp.firstCountable (wgroup_gdelta_diagonal hp (hd.of_injective he.continuous he.injective)))

end TopologyByExample.Independence
