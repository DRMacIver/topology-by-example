/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSpreadCompact
public import TopologyByExample.Theorems.AlphaTypeThreeCompact
public import TopologyByExample.Theorems.AlphaTypeThreeFrechet
public import TopologyByExample.Theorems.AlphaOmega
import all TopologyByExample.Theorems.TightAlmostP

/-!
# Countable spread on compact test spaces under Martin's axiom

The compact subsets are first countable under either separation
hypothesis. Apply the selection tests for ω-bounded spaces and for
spaces of pointwise countable type.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.AlphaSpread

variable {X : Type*} [TopologicalSpace X] [CountableSpread X]

/-- The three selection results on ω-bounded spaces of countable spread. -/
theorem omega (hs : R1Space X ∨ CompactTests.KOneHausdorff X)
    (h : SetTheory.MartinsAxiomKappa ℵ₁)
    (hb : ∀ S : Set X, S.Countable → IsCompact (closure S)) :
    Alpha.Space .one X ∧ SeqCompactSpace X ∧ (CountablyTightSpace X → StrictlyFrechetUrysohn X) :=
  Alpha.omega_selection hb fun K hk ↦ (on_compact hs h K hk).2.2

variable [CompactTests.KOneHausdorff X]

/-- The compact witnesses in a k₁-Hausdorff space have Gδ points.
Their outer bases make those points Gδ in the ambient space. -/
theorem points (h : SetTheory.MartinsAxiomKappa ℵ₁) (ht : PointwiseCountableType X)
    (x : X) : IsGδ ({x} : Set X) := by
  have := CompactTests.k1h_kc (X := X)
  have : T1Space X := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  obtain ⟨K, hx, hk, hb⟩ := ht x
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  have he : K = ⋂ n, B n := by
    refine Subset.antisymm (subset_iInter fun n ↦ (ho n).2) ?_
    intro y hy
    by_contra hn
    have hm : ({y} : Set X)ᶜ ∈ 𝓝ˢ K :=
      isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr (subset_compl_singleton_iff.mpr hn)
    obtain ⟨n, hs⟩ := hh.mem_iff.mp hm
    exact hs (mem_iInter.mp hy n) rfl
  have hg : IsGδ K := he.symm ▸ IsGδ.iInter_of_isOpen (fun n ↦ (ho n).1)
  have : FirstCountableTopology K := (on_compact (.inr inferInstance) h K hk).2.2
  simpa only [image_singleton] using
    AlmostPSpace.gdelta_image hg (IsGδ.singleton (⟨x, hx⟩ : K))

/-- The compact α-test needs no ambient Hausdorff assumption. -/
theorem one (h : SetTheory.MartinsAxiomKappa ℵ₁) (ht : PointwiseCountableType X) :
    Alpha.Space .one X := by
  refine Alpha.of_pointwise_compact ht fun K hk ↦ ?_
  have : FirstCountableTopology K := (on_compact (.inr inferInstance) h K hk).2.2
  exact Alpha.firstCountable

/-- With compact coherence the same test gives Fréchet selection. -/
theorem frechet [CompactlyCoherentSpace X] (h : SetTheory.MartinsAxiomKappa ℵ₁)
    (ht : PointwiseCountableType X) : FrechetUrysohnSpace X := by
  refine Alpha.frechet_of_pointwise_compact ht fun K hk ↦ ?_
  have : FirstCountableTopology K := (on_compact (.inr inferInstance) h K hk).2.2
  infer_instance

end TopologyByExample.AlphaSpread
