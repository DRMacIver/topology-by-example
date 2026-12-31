/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoUpgradeDyadic
public import TopologyByExample.Theorems.AlphaTwoDyadic
public import TopologyByExample.Theorems.AlphaSeparable
import TopologyByExample.Theorems.TinyBundle071
import TopologyByExample.Cardinals.MetricDensity
import Mathlib.Topology.Algebra.SeparationQuotient.Basic
import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# The α-properties of compact and ω-bounded groups

The Hausdorff reflection of a compact group is dyadic and embeds back into
the original space by any section. In an ω-bounded group every separable
subspace lies in a compact subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.CompactGroup

open Cardinals CardinalCharacteristics

universe u

variable {G : Type u} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- The Kolmogorov quotient of a compact group is dyadic, has the same
weight and embeds back as a dense subspace by a section. -/
theorem dyadic_reflection [CompactSpace G] :
    DyadicSpace (SeparationQuotient G) ∧ weight G = weight (SeparationQuotient G) ∧
      ∃ s : SeparationQuotient G → G, Function.RightInverse s SeparationQuotient.mk ∧
        IsEmbedding s ∧ DenseRange s := by
  obtain ⟨s, hs⟩ := (SeparationQuotient.surjective_mk (X := G)).hasRightInverse
  have hi : IsInducing s := SeparationQuotient.isInducing_mk.of_comp_iff.mp
    (hs.comp_eq_id.symm ▸ IsInducing.id)
  have hw : weight G ≤ weight (SeparationQuotient G) :=
    lift_le.mp (lift_weight_le_of_isInducing SeparationQuotient.isInducing_mk)
  have hw' : weight (SeparationQuotient G) ≤ weight G :=
    lift_le.mp (lift_weight_le_of_isInducing hi)
  exact ⟨dyadic, le_antisymm hw hw', s, hs, hi.isEmbedding, fun x ↦ closure_mono
    (singleton_subset_iff.mpr (mem_range_self (f := s) (SeparationQuotient.mk x)))
    (SeparationQuotient.mk_eq_mk.mp (hs _)).specializes.mem_closure⟩

/-- The weight bound holds even if the compact group is not Hausdorff. -/
theorem small_weight [CompactSpace G] [Space .four G] :
    weight G < Cardinal.lift.{u} boundingNumber := by
  obtain ⟨hd, hw, s, -, hs, -⟩ := dyadic_reflection (G := G)
  rw [hw]
  exact (CompactHausdorff.dyadic_alpha_iff .four).mp (of_embedding hs)

/-- Each separable subset of an ω-bounded group lies in a compact subgroup. -/
theorem compact_hull
    (hb : ∀ S : Set G, S.Countable → IsCompact (closure S))
    (C : Set G) [SeparableSpace C] :
    ∃ K : Subgroup G, IsCompact (K : Set G) ∧ C ⊆ (K : Set G) := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense C
  let H := Subgroup.closure (Subtype.val '' D)
  let K := H.topologicalClosure
  have hK : IsCompact (K : Set G) :=
    hb _ (SatD.countable_closure_subgroup (hd.image Subtype.val))
  refine ⟨K, hK, fun x hx ↦ ?_⟩
  have hs : Subtype.val '' D ⊆ (H : Set G) := Subgroup.subset_closure
  exact closure_mono hs (closure_subtype.mp (hdense ⟨x, hx⟩))

/-- In an ω-bounded group with α₄ every separable subspace has small weight. -/
theorem small_subspace [Space .four G]
    (hb : ∀ S : Set G, S.Countable → IsCompact (closure S))
    (C : Set G) [SeparableSpace C] : weight C < Cardinal.lift.{u} boundingNumber := by
  obtain ⟨K, hK, hCK⟩ := compact_hull hb C
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : Space .four K := of_embedding IsEmbedding.subtypeVal
  have hw : weight C ≤ weight K :=
    lift_le.mp (lift_weight_le_of_isInducing (IsEmbedding.inclusion hCK).isInducing)
  exact hw.trans_lt small_weight

variable {X : Type u} [TopologicalSpace X] [AdmitsTopologicalGroupStructure X] [Space .four X]

/-- Every ω-bounded space admitting a topological group structure upgrades
the weakest α-property to the strongest. -/
theorem one_of_omega (hb : ∀ S : Set X, S.Countable → IsCompact (closure S)) :
    Space .one X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  apply closed_separable_iff.mpr
  intro C _ _
  exact one_of_small_weight (small_subspace hb C)

end TopologyByExample.Alpha.CompactGroup
