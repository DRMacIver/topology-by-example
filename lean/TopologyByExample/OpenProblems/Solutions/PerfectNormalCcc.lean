/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Nonseparable
import TopologyByExample.Theorems.CountablyCompactGDelta
import TopologyByExample.Theorems.CountablyCompactPerfectlyNormalWeight
import TopologyByExample.Theorems.HereditarySeparability

/-!
# Countably compact and σ-compact perfectly normal spaces

Two questions are settled outright. A countably compact perfectly normal space has the
countable chain condition (TBE-OP-6987) and a base of cardinality at most the continuum
(TBE-OP-8877). Neither argument uses a separation axiom.

Five questions are equivalent to one of two sentences already known to be independent of
ZFC. In a perfectly normal space that is compact, σ-compact or σ-compact and weakly locally
compact, hereditary separability fails exactly when some compact subspace is not separable.
This identifies TBE-OP-7852, 8096, 8140 and 7440 with the existence of a compact
nonseparable perfectly normal space (TBE-OP-4829). In the countably compact case a closed
subspace fails to be separable, which identifies TBE-OP-7646 with the existence of a
countably compact nonseparable perfectly normal space (TBE-OP-4827).

The equivalences hold in the ambient universe, and the independence certificates are
transferred along them with `IndependentOfZFC.congr`. The models are those of
`PerfectNormal.models4829` and `PerfectNormal.models4827`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc

open Set Topology TopologicalSpace FrontierMined Forcing

/-- Every countably compact perfectly normal space has the countable chain condition. -/
theorem op6987 : ¬Curated100Frontier6987 := by
  rintro ⟨X, _, _, _, h⟩
  exact h fun _ hS hd ↦ countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace hS hd

/-- Every countably compact perfectly normal space has weight at most the continuum. -/
theorem op8877 : ¬Curated100Frontier8877 := by
  rintro ⟨X, _, _, _, h⟩
  exact h weightAtMostContinuum_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- A compact nonseparable subspace of a perfectly normal space witnesses TBE-OP-4829. -/
private theorem compact_witness {X : Type} [TopologicalSpace X] [PerfectlyNormalSpace X]
    {C : Set X} (hC : IsCompact C) (hn : ¬SeparableSpace C) :
    OtherPropsFrontier23T6AndNotSeparableAndCompact :=
  ⟨C, inferInstance, inferInstance, hn, isCompact_iff_compactSpace.mp hC⟩

/-- A compact perfectly normal space that is not hereditarily separable has a compact
nonseparable subspace, and conversely. -/
theorem iff7852 :
    Curated100Frontier7852 ↔ OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨X, _, _, _, hn⟩
    obtain ⟨C, hC, hs⟩ := exists_isCompact_not_separableSpace hn
    exact compact_witness hC hs
  · rintro ⟨X, _, hp, hn, hc⟩
    exact ⟨X, inferInstance, hc, hp, fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable⟩

/-- A σ-compact perfectly normal space that is not hereditarily separable has a compact
nonseparable subspace. -/
theorem iff8096 :
    Curated100Frontier8096 ↔ OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨X, _, _, _, hn⟩
    obtain ⟨C, hC, hs⟩ := exists_isCompact_not_separableSpace hn
    exact compact_witness hC hs
  · rintro ⟨X, _, hp, hn, _⟩
    exact ⟨X, inferInstance, hp, inferInstance,
      fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable⟩

/-- Weak local compactness does not change the σ-compact hereditary separability question. -/
theorem iff8140 :
    Curated100Frontier8140 ↔ OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨X, _, _, ⟨_, _⟩, hn⟩
    obtain ⟨C, hC, hs⟩ := exists_isCompact_not_separableSpace hn
    exact compact_witness hC hs
  · rintro ⟨X, _, hp, hn, _⟩
    exact ⟨X, inferInstance, hp, ⟨inferInstance, inferInstance⟩,
      fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable⟩

/-- Weak local compactness does not change the σ-compact separability question. -/
theorem iff7440 :
    Curated100Frontier7440 ↔ OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  constructor
  · rintro ⟨X, _, hp, ⟨hs, _⟩, hn⟩
    exact PerfectNormal.op4826.mp ⟨X, inferInstance, hp, hn, hs⟩
  · rintro ⟨X, _, hp, hn, _⟩
    exact ⟨X, inferInstance, hp, ⟨inferInstance, inferInstance⟩, hn⟩

/-- A countably compact perfectly normal space that is not hereditarily separable has a
closed nonseparable subspace, and conversely. -/
theorem iff7646 :
    Curated100Frontier7646 ↔ OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  constructor
  · rintro ⟨X, _, _, _, hn⟩
    obtain ⟨C, hC, hs⟩ := exists_isClosed_not_separableSpace hn
    exact ⟨C, inferInstance, inferInstance, hs,
      isCountablyCompact_iff_countablyCompactSpace.mp hC.isCountablyCompact⟩
  · rintro ⟨X, _, hp, hn, hc⟩
    exact ⟨X, inferInstance, hc, hp, fun _ ↦ hn CompactHausdorff.hereditarilySeparable_separable⟩

/-- Independence of TBE-OP-7440, transferred from the compact nonseparability sentence. -/
def op7440 : IndependentOfZFC Curated100Frontier7440 :=
  PerfectNormal.independent4829.congr iff7440.symm

/-- Independence of TBE-OP-7646, transferred from the countably compact nonseparability
sentence. -/
def op7646 : IndependentOfZFC Curated100Frontier7646 :=
  PerfectNormal.independent4827.congr iff7646.symm

/-- Independence of TBE-OP-7852, transferred from the compact nonseparability sentence. -/
def op7852 : IndependentOfZFC Curated100Frontier7852 :=
  PerfectNormal.independent4829.congr iff7852.symm

/-- Independence of TBE-OP-8096, transferred from the compact nonseparability sentence. -/
def op8096 : IndependentOfZFC Curated100Frontier8096 :=
  PerfectNormal.independent4829.congr iff8096.symm

/-- Independence of TBE-OP-8140, transferred from the compact nonseparability sentence. -/
def op8140 : IndependentOfZFC Curated100Frontier8140 :=
  PerfectNormal.independent4829.congr iff8140.symm

end TopologyByExample.OpenProblems.Solutions.PerfectNormalCcc
