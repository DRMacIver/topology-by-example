/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveRankTest
public import TopologyByExample.Theorems.DispersionSupport
import TopologyByExample.Theorems.CompactHomologySupport
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.DendriteDetection

/-!
# Detecting homology on a compact test space

A class killed by an injective map is killed in a compact Hausdorff
factor containing a copy of its domain. A homotopy left inverse there
suffices to recover the original class.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace CategoryTheory

namespace TopologyByExample.GraphRecognition

open PolishSpaces

universe u

variable {X A : Type u} [TopologicalSpace X] [TopologicalSpace A]
  [CompactSpace A] [T2Space A] [FirstCountableTopology A]

/-- A compact domain that is a homotopy retract whenever it embeds in a compact
Hausdorff curve injects on homology even for a continuous injection into the target. -/
theorem homology_injective_of_retract (ht : CurveRank.Test X) (e : C(A, X)) (he : Injective e)
    (hr : ∀ {K : Type u} [TopologicalSpace K] [CompactSpace K] [T2Space K]
      [DimAtMostOneSpace K] (i : C(A, K)), Injective i →
        ∃ g : C(K, A), (g.comp i).Homotopic (ContinuousMap.id A))
    (R : Type) [CommRing R] (n : ℕ) : Injective (singularHomologyMap R e n) := by
  have detect {K : Type u} [TopologicalSpace K] [CompactSpace K] [T2Space K]
      [DimAtMostOneSpace K] (i : C(A, K)) (hi : Injective i) (v : SingularHomology R A n)
      (h : singularHomologyMap R i n v = 0) : v = 0 := by
    obtain ⟨g, hg⟩ := hr i hi
    have h' : singularHomologyMap R g n (singularHomologyMap R i n v) = 0 := by
      rw [h, map_zero]
    rwa [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
      singularHomologyMap_congr_homotopic R hg, singularHomologyMap_id, ModuleCat.id_apply] at h'
  intro a b hab
  have hz : singularHomologyMap R e n (a - b) = 0 := by rw [map_sub, hab, sub_self]
  apply sub_eq_zero.mp
  rcases ht with ⟨_, hd⟩ | ⟨_, _⟩
  · obtain ⟨K, hk, hc, hT, i, hi, hz'⟩ := compact_homology_support e n _ hz
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have : DimAtMostOneSpace K :=
      ⟨coveringDimLe_of_isClosedEmbedding hc.isClosedEmbedding_subtypeVal hd.out⟩
    exact detect i (fun x y h ↦ he ((hi x).symm.trans
      ((congrArg Subtype.val h).trans (hi y)))) _ hz'
  · obtain ⟨K, t, hk, hT, hd, i, j, -, hji, hz'⟩ := DispersionCompact.homology_support e n _ hz
    exact detect i (fun x y h ↦ he ((DFunLike.congr_fun hji x).symm.trans
      ((congrArg j h).trans (DFunLike.congr_fun hji y)))) _ hz'

end TopologyByExample.GraphRecognition
