/-
Copyright (c) 2026 Deklan Webster, Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Evgenii Pavlov, David R. MacIver
-/
module

import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Spaces.DoubleUltrafilter
import TopologyByExample.Spaces.SpikeSpace
public import TopologyByExample.Theorems.CofiniteHereditarilySeparable
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.NoetherianDispersion
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.RigidEnvelopeProperties
public import TopologyByExample.Theorems.SigmaCompactSubmetrizable
import TopologyByExample.Theorems.SizeTwoGapResolutions
import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin086
import TopologyByExample.Theorems.TriageBatch4Theorems
import TopologyByExample.Theorems.TinyBundle067
public import TopologyByExample.Theorems.WellOrderLowerSet
import TopologyByExample.Theorems.TinyBundle015
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer056`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CantorSpikeSweep.lean
section _Consolidated_001

/-!
# A second countable Hausdorff space that is not countably metacompact: nineteen questions

The Cantor spike space is second countable, so it is Lindelöf, hereditarily Lindelöf and
hereditarily separable, and it has a σ-locally finite base. It is totally separated, so totally
disconnected and Hausdorff, and it is semiregular. It is not regular and not countably
metacompact, hence not metacompact. With no set-theoretic hypothesis this answers positively:

* TBE-OP-11085, which asks for a semiregular, totally separated space that is not regular;
* eighteen questions that ask for a space with one of these countability properties and one of
  these separation properties that is not (countably) metacompact: TBE-OP-7718, 7873, 8067,
  8075, 8269, 8489, 8939, 8959, 9087, 9125, 9126, 9198, 9412, 9482, 9890, 9942, 9958 and 10134.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep

open FrontierMined

/-! ### Not regular -/

/-- TBE-OP-11085. The Cantor spike space is semiregular and totally separated but not
regular. -/
theorem op11085 : Curated100Frontier11085 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_regularSpace⟩

/-! ### Not countably metacompact -/

/-- TBE-OP-7718. The Cantor spike space is second countable and totally separated but not
countably metacompact. -/
theorem op7718 : Curated100Frontier7718 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-8075. The Cantor spike space is second countable and totally disconnected but not
countably metacompact. -/
theorem op8075 : Curated100Frontier8075 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-8269. The Cantor spike space is second countable and semiregular but not countably
metacompact. -/
theorem op8269 : Curated100Frontier8269 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-8959. The Cantor spike space has a σ-locally finite base and is totally disconnected
but not countably metacompact. -/
theorem op8959 : Curated100Frontier8959 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9198. The Cantor spike space has a σ-locally finite base and is totally separated
but not countably metacompact. -/
theorem op9198 : Curated100Frontier9198 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9087. The Cantor spike space is hereditarily separable and semiregular but not
countably metacompact. -/
theorem op9087 : Curated100Frontier9087 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-10134. The Cantor spike space is hereditarily separable and totally separated but
not countably metacompact. -/
theorem op10134 : Curated100Frontier10134 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9890. The Cantor spike space is hereditarily separable and totally disconnected but
not countably metacompact. -/
theorem op9890 : Curated100Frontier9890 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-- TBE-OP-9958. The Cantor spike space is semiregular with a σ-locally finite base but not
countably metacompact. -/
theorem op9958 : Curated100Frontier9958 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance,
    CantorSpike.not_countablyMetacompactSpace⟩

/-! ### Not metacompact -/

/-- TBE-OP-7873. The Cantor spike space is Lindelöf and totally disconnected but not
metacompact. -/
theorem op7873 : Curated100Frontier7873 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-8067. The Cantor spike space is Lindelöf and semiregular but not metacompact. -/
theorem op8067 : Curated100Frontier8067 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-8489. The Cantor spike space is Lindelöf and totally separated but not
metacompact. -/
theorem op8489 : Curated100Frontier8489 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-8939. The Cantor spike space has a σ-locally finite base and is totally disconnected
but not metacompact. -/
theorem op8939 : Curated100Frontier8939 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9125. The Cantor spike space is hereditarily Lindelöf and totally disconnected but
not metacompact. -/
theorem op9125 : Curated100Frontier9125 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9126. The Cantor spike space is hereditarily Lindelöf and totally separated but not
metacompact. -/
theorem op9126 : Curated100Frontier9126 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9412. The Cantor spike space is hereditarily Lindelöf and semiregular but not
metacompact. -/
theorem op9412 : Curated100Frontier9412 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9482. The Cantor spike space has a σ-locally finite base and is totally separated
but not metacompact. -/
theorem op9482 : Curated100Frontier9482 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

/-- TBE-OP-9942. The Cantor spike space is semiregular with a σ-locally finite base but not
metacompact. -/
theorem op9942 : Curated100Frontier9942 :=
  ⟨CantorSpike, inferInstance, inferInstance, inferInstance, CantorSpike.not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.CantorSpikeSweep

end

end _Consolidated_001

-- Source: CorsonCharacter.lean
section _Consolidated_002

/-!
# Homogeneous Corson compacta are first countable

In the Σ-product, order points by extension on the nonzero coordinates.
Compactness gives an upper bound for every chain. At a maximal point
the projection onto its countable support has singleton fibre. Since the
projection is closed, this gives a countable neighbourhood basis there.
Homogeneity transports the basis to every point.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CorsonCharacter

open FrontierMined

variable {X : Type} [TopologicalSpace X]

private theorem maximal {Γ : Type} [CompactSpace X] [Nonempty X]
    {e : X → (Γ → ℝ)} (he : Continuous e) :
    ∃ x : X, ∀ y : X, (∀ i, e x i ≠ 0 → e y i = e x i) → e x = e y := by
  let r := fun x y : X ↦ ∀ i, e x i ≠ 0 → e y i = e x i
  have tr {x y z} (h : r x y) (k : r y z) : r x z :=
    fun i hi ↦ (k i (by rw [h i hi]; exact hi)).trans (h i hi)
  have bound (C : Set X) (hc : IsChain r C) (hn : C.Nonempty) :
      ∃ y, ∀ x ∈ C, r x y := by
    let U := fun x : C ↦ {y | r x.val y}
    have : Nonempty C := ⟨⟨hn.choose,hn.choose_spec⟩⟩
    have hcl (x) : IsClosed (U x) := by
      have h : U x = ⋂ i, ⋂ _ : e x.val i ≠ 0, {y : X | e y i = e x.val i} := by
        ext y
        simp only [U,r,mem_ofPred,mem_iInter]
      rw [h]
      exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
        isClosed_eq ((continuous_apply i).comp he) continuous_const
    have hd : Directed (· ⊇ ·) U := by
      intro x y
      by_cases hxy : x.val = y.val
      · obtain rfl := Subtype.ext hxy
        exact ⟨x,subset_rfl,subset_rfl⟩
      rcases hc x.property y.property hxy with h|h
      · exact ⟨y,fun _ hy ↦ tr h hy,subset_rfl⟩
      · exact ⟨x,subset_rfl,fun _ hx ↦ tr h hx⟩
    obtain ⟨y,hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      U hd (fun x ↦ ⟨x.val,fun _ _ ↦ rfl⟩) (fun i ↦ (hcl i).isCompact) hcl
    exact ⟨y,fun x hx ↦ mem_iInter.mp hy ⟨x,hx⟩⟩
  obtain ⟨x,hx⟩ := exists_maximal_of_nonempty_chains_bounded bound tr
  refine ⟨x,fun y hy ↦ funext fun i ↦ ?_⟩
  by_cases h : e x i = 0
  · by_cases h' : e y i = 0
    · exact h.trans h'.symm
    exact hx y hy i h'
  exact (hy i h).symm

private theorem first [CorsonCompactSpace X] [HomogeneousSpace X] :
    FirstCountableTopology X where
  nhds_generated_countable y := by
    have : Nonempty X := ⟨y⟩
    obtain ⟨hk,_,Γ,e,he,hs⟩ := CorsonCompactSpace.out (X := X)
    obtain ⟨x,hx⟩ := maximal he.continuous
    let S := {i | e x i ≠ 0}
    have : Countable S := hs x
    let f := fun z : X ↦ fun i : S ↦ e z i.val
    have hf : Continuous f := continuous_pi fun _ ↦ (continuous_apply _).comp he.continuous
    have heq : f ⁻¹' {f x} = {x} := by
      ext z
      exact ⟨fun hz ↦ he.injective (hx z (fun i hi ↦ congrFun
        (show f z = f x from hz) ⟨i,hi⟩)).symm, by rintro rfl; rfl⟩
    have hm := hf.isClosedMap.comap_nhds_eq hf (f x)
    rw [heq,nhdsSet_singleton] at hm
    have hg : (𝓝 x).IsCountablyGenerated := by rw [← hm]; infer_instance
    obtain ⟨g,hg'⟩ := HomogeneousSpace.out x y
    rw [← hg',← g.map_nhds_eq]
    infer_instance

private theorem size [CorsonCompactSpace X] [HomogeneousSpace X] : Cardinal.mk X ≤ 𝔠 := by
  obtain ⟨hk,ht,-⟩ := CorsonCompactSpace.out (X := X)
  have : FirstCountableTopology X := first
  exact CompactHausdorff.arhangelskii_firstCountable_compact_t2

/-- TBE-OP-6771. Topological groups are homogeneous. -/
public theorem op6771 : ¬Curated100Frontier6771 := by
  rintro ⟨X,t,hg,hc,hn⟩
  have : BihomogeneousSpace X := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  exact hn first

/-- TBE-OP-7580. First countability follows from a maximal support. -/
public theorem op7580 : ¬Curated100Frontier7580 := by
  rintro ⟨X,t,hc,hh,hn⟩
  exact hn first

/-- TBE-OP-7830. Combine the local bases using Arhangel'skiĭ's cardinal bound. -/
public theorem op7830 : ¬Curated100Frontier7830 := by
  rintro ⟨X,t,hc,hh,hn⟩
  have : FirstCountableTopology X := first
  exact hn (firstCountable_cardAtMostContinuum_weightAtMostContinuum size)

/-- TBE-OP-7956. The cardinality is at most the continuum. -/
public theorem op7956 : ¬Curated100Frontier7956 := by
  rintro ⟨X,t,hc,hh,hn⟩
  exact hn (size.trans (Cardinal.cantor _).le)

end TopologyByExample.OpenProblems.Solutions.CorsonCharacter

end _Consolidated_002

-- Source: HereditaryCovering.lean
section _Consolidated_003

/-!
# Hereditary separability and covering properties: sixteen catalogue questions

Three elementary facts settle sixteen questions of the catalogue, with no set-theoretic
hypothesis.

* A hereditarily separable, hereditarily paracompact space is hereditarily Lindelöf. This
  answers TBE-OP-10640 negatively.
* A σ-compact submetrizable space has a countable network. So it is hereditarily separable and
  hereditarily Lindelöf, it is separable, it has countable tightness and the countable chain
  condition, and its weight is at most the continuum. This answers TBE-OP-10641, 10447, 10461,
  10896, 11050 and 11061 negatively.
* Hereditary separability bounds neither the cardinality nor the weight of a space with weak
  separation. The initial ordinal of a cardinal `κ` with the lower set topology is a
  hereditarily separable, T₀, sober, scattered d-space of cardinality `κ`, and its weight is at
  least `κ`. This answers TBE-OP-8009, 8554, 8592, 9713, 9989, 10774 and 10944 positively. A
  type of cardinality `κ` with the cofinite topology is a hereditarily separable T₁ space,
  which answers TBE-OP-7848 and 9160 positively.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.HereditaryCovering

open FrontierMined

/-! ### Hereditarily separable and hereditarily paracompact spaces -/

/-- TBE-OP-10640. A hereditarily paracompact, hereditarily separable space is hereditarily
Lindelöf. -/
theorem op10640 : ¬Curated100Frontier10640 := by
  rintro ⟨X, _, _, _, h⟩
  exact h hereditarilyLindelofSpace_of_hereditarilySeparableSpace_of_hereditarilyParacompactSpace

/-! ### σ-compact submetrizable spaces -/

/-- TBE-OP-10641. A σ-compact submetrizable space is hereditarily separable. -/
theorem op10641 : ¬Curated100Frontier10641 := by
  rintro ⟨X, _, _, _, h⟩
  exact h hereditarilySeparableSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-10447. A σ-compact submetrizable space has weight at most the continuum. -/
theorem op10447 : ¬Curated100Frontier10447 := by
  rintro ⟨X, _, _, _, h⟩
  exact h weightAtMostContinuum_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-10461. A σ-compact submetrizable space has the countable chain condition. -/
theorem op10461 : ¬Curated100Frontier10461 := by
  rintro ⟨X, _, _, _, h⟩
  exact h fun _ hS hd ↦
    countable_of_pairwiseDisjoint_of_sigmaCompactSpace_of_submetrizableSpace hS hd

/-- TBE-OP-10896. A σ-compact submetrizable space is separable. -/
theorem op10896 : ¬Curated100Frontier10896 := by
  rintro ⟨X, _, _, _, h⟩
  exact h separableSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-11050. A σ-compact submetrizable space has countable tightness. -/
theorem op11050 : ¬Curated100Frontier11050 := by
  rintro ⟨X, _, _, _, h⟩
  exact h countablyTightSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-- TBE-OP-11061. A σ-compact submetrizable space is hereditarily Lindelöf. -/
theorem op11061 : ¬Curated100Frontier11061 := by
  rintro ⟨X, _, _, _, h⟩
  exact h hereditarilyLindelofSpace_of_sigmaCompactSpace_of_submetrizableSpace

/-! ### Large hereditarily separable spaces with the lower set topology -/

/-- TBE-OP-8009. The initial ordinal of `2 ^ 𝔠` with the lower set topology is hereditarily
separable, and its weight is greater than the continuum. -/
theorem op8009 : Curated100Frontier8009 := by
  obtain ⟨X, _, -, hS, -, -, -, -, hW⟩ := exists_wellOrder_lowerSet_space (2 ^ 𝔠 : Cardinal.{0})
  exact ⟨X, inferInstance, hS, hW (cantor 𝔠)⟩

/-- The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology: a hereditarily separable,
T₀, sober, scattered d-space of cardinality greater than `2 ^ 𝔠`. -/
private theorem exists_large_lowerSet_space :
    ∃ (X : Type) (_ : TopologicalSpace X), ¬(#X ≤ 2 ^ 𝔠) ∧ HereditarilySeparableSpace X ∧
      T0Space X ∧ DSpace X ∧ SoberSpace X ∧ ScatteredSpace X := by
  obtain ⟨X, _, hX, hS, hT, hD, hQ, hC, -⟩ :=
    exists_wellOrder_lowerSet_space (2 ^ (2 ^ 𝔠 : Cardinal.{0}))
  exact ⟨X, inferInstance, by rw [hX]; exact (cantor _).not_ge, hS, hT, hD, hQ, hC⟩

/-- TBE-OP-8554. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable T₀ space of cardinality greater than `2 ^ 𝔠`. -/
theorem op8554 : Curated100Frontier8554 := by
  obtain ⟨X, _, hX, hS, hT, -⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hS, hT, hX⟩

/-- TBE-OP-8592. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable d-space of cardinality greater than `2 ^ 𝔠`. -/
theorem op8592 : Curated100Frontier8592 := by
  obtain ⟨X, _, hX, hS, -, hD, -⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hD, hS, hX⟩

/-- TBE-OP-9713. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable sober space of cardinality greater than `2 ^ 𝔠`. -/
theorem op9713 : Curated100Frontier9713 := by
  obtain ⟨X, _, hX, hS, -, -, hQ, -⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hS, hQ, hX⟩

/-- TBE-OP-9989. The initial ordinal of `2 ^ 2 ^ 𝔠` with the lower set topology is a
hereditarily separable scattered space of cardinality greater than `2 ^ 𝔠`. -/
theorem op9989 : Curated100Frontier9989 := by
  obtain ⟨X, _, hX, hS, -, -, -, hC⟩ := exists_large_lowerSet_space
  exact ⟨X, inferInstance, hS, hC, hX⟩

/-- TBE-OP-10774. The initial ordinal of `𝔠` with the lower set topology is a hereditarily
separable scattered space whose cardinality is not less than the continuum. -/
theorem op10774 : Curated100Frontier10774 := by
  obtain ⟨X, _, hX, hS, -, -, -, hC, -⟩ := exists_wellOrder_lowerSet_space (𝔠 : Cardinal.{0})
  exact ⟨X, inferInstance, hS, hC, by rw [hX]; exact lt_irrefl _⟩

/-- TBE-OP-10944. The initial ordinal of `𝔠` with the lower set topology is a hereditarily
separable scattered space of cardinality `𝔠`. -/
theorem op10944 : Curated100Frontier10944 := by
  obtain ⟨X, _, hX, hS, -, -, -, hC, -⟩ := exists_wellOrder_lowerSet_space (𝔠 : Cardinal.{0})
  exact ⟨X, inferInstance, hX, hS, hC⟩

/-! ### Large hereditarily separable T₁ spaces with the cofinite topology -/

/-- A type of cardinality `2 ^ 2 ^ 𝔠` with the cofinite topology: a hereditarily separable T₁
space of cardinality greater than `2 ^ 𝔠`. -/
private theorem exists_large_cofinite_space :
    ∃ (X : Type) (_ : TopologicalSpace X), ¬(#X ≤ 2 ^ 𝔠) ∧ HereditarilySeparableSpace X ∧
      T1Space X ∧ TopologicalSpace.SeparableSpace X := by
  obtain ⟨X, _, hX, hS, hT, hD⟩ := exists_cofinite_space (2 ^ (2 ^ 𝔠 : Cardinal.{0}))
  exact ⟨X, inferInstance, by rw [hX]; exact (cantor _).not_ge, hS, hT, hD⟩

/-- TBE-OP-7848. A type of cardinality `2 ^ 2 ^ 𝔠` with the cofinite topology is a separable T₁
space of cardinality greater than `2 ^ 𝔠`. -/
theorem op7848 : Curated100Frontier7848 := by
  obtain ⟨X, _, hX, -, hT, hD⟩ := exists_large_cofinite_space
  exact ⟨X, inferInstance, hD, hT, hX⟩

/-- TBE-OP-9160. A type of cardinality `2 ^ 2 ^ 𝔠` with the cofinite topology is a hereditarily
separable T₁ space of cardinality greater than `2 ^ 𝔠`. -/
theorem op9160 : Curated100Frontier9160 := by
  obtain ⟨X, _, hX, hS, hT, -⟩ := exists_large_cofinite_space
  exact ⟨X, inferInstance, hS, hT, hX⟩

end TopologyByExample.OpenProblems.Solutions.HereditaryCovering

end

end _Consolidated_003

-- Source: NoetherianDispersion.lean
section _Consolidated_004

/-!
# Size obstructions for Noetherian spaces

Biconnected Noetherian spaces are finite. This also applies when a single point
disperses the space. For a countable dispersion set the complement is finite,
so the whole space is countable.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.NoetherianDispersion

open FrontierMined CompactHausdorff

/-- TBE-OP-7490 — biconnected, Noetherian, not anticompact. -/
public theorem op7490 : ¬ Curated100Frontier7490 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ ↦ s.toFinite⟩)

/-- TBE-OP-7676 — biconnected, Noetherian, not second countable. -/
public theorem op7676 : ¬ Curated100Frontier7676 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7683 — biconnected, Noetherian, not first countable. -/
public theorem op7683 : ¬ Curated100Frontier7683 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7707 — biconnected, Noetherian, not countable. -/
public theorem op7707 : ¬ Curated100Frontier7707 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7737 — has a dispersion point, Noetherian, not second countable. -/
public theorem op7737 : ¬ Curated100Frontier7737 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-7776 — has a dispersion point, Noetherian, not cardinality at most
$2^{\mathfrak{c}}$. -/
public theorem op7776 : ¬ Curated100Frontier7776 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

/-- TBE-OP-7806 — has a dispersion point, Noetherian, not weight at most $\mathfrak{c}$. -/
public theorem op7806 : ¬ Curated100Frontier7806 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_weightAtMostContinuum)

/-- TBE-OP-7861 — has a dispersion point, Noetherian, not anticompact. -/
public theorem op7861 : ¬ Curated100Frontier7861 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ ↦ s.toFinite⟩)

/-- TBE-OP-8120 — has a dispersion point, Noetherian, not countable tightness. -/
public theorem op8120 : ¬ Curated100Frontier8120 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ h ↦ ⟨s, Subset.rfl, s.to_countable, h⟩⟩)

/-- TBE-OP-8157 — has a dispersion point, Noetherian, not cardinality less than $\mathfrak{c}$.
-/
public theorem op8157 : ¬ Curated100Frontier8157 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- TBE-OP-8169 — has a dispersion point, Noetherian, not Fréchet–Urysohn. -/
public theorem op8169 : ¬ Curated100Frontier8169 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8320 — has a dispersion point, Noetherian, not radial. -/
public theorem op8320 : ¬ Curated100Frontier8320 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (frechetUrysohn_radial)

/-- TBE-OP-8332 — has a dispersion point, Noetherian, not sequential. -/
public theorem op8332 : ¬ Curated100Frontier8332 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8343 — has a dispersion point, Noetherian, not hereditarily separable. -/
public theorem op8343 : ¬ Curated100Frontier8343 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_hereditarilySeparable)

/-- TBE-OP-8498 — cardinality equal to $\mathfrak{c}$, has a dispersion point, Noetherian. -/
public theorem op8498 : ¬ Curated100Frontier8498 := by
  rintro ⟨X, _, h, _, _⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact (mk_le_aleph0.trans_lt aleph0_lt_continuum).ne h

/-- TBE-OP-8522 — has a countable dispersion set, Noetherian, not countable. -/
public theorem op8522 : ¬ Curated100Frontier8522 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8647 — biconnected, Noetherian, not cardinality less than $\mathfrak{c}$. -/
public theorem op8647 : ¬ Curated100Frontier8647 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- TBE-OP-8667 — biconnected, Noetherian, not Fréchet–Urysohn. -/
public theorem op8667 : ¬ Curated100Frontier8667 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8708 — biconnected, Noetherian, not separable. -/
public theorem op8708 : ¬ Curated100Frontier8708 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8761 — biconnected, Noetherian, not cardinality at most $2^{\mathfrak{c}}$. -/
public theorem op8761 : ¬ Curated100Frontier8761 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

/-- TBE-OP-8762 — biconnected, Noetherian, not countable tightness. -/
public theorem op8762 : ¬ Curated100Frontier8762 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (⟨fun s _ h ↦ ⟨s, Subset.rfl, s.to_countable, h⟩⟩)

/-- TBE-OP-8852 — biconnected, Noetherian, not weight at most $\mathfrak{c}$. -/
public theorem op8852 : ¬ Curated100Frontier8852 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_weightAtMostContinuum)

/-- TBE-OP-8868 — biconnected, Noetherian, not sequential. -/
public theorem op8868 : ¬ Curated100Frontier8868 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (inferInstance)

/-- TBE-OP-8869 — biconnected, Noetherian, not hereditarily separable. -/
public theorem op8869 : ¬ Curated100Frontier8869 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (countable_hereditarilySeparable)

/-- TBE-OP-9055 — biconnected, cardinality equal to $\mathfrak{c}$, Noetherian. -/
public theorem op9055 : ¬ Curated100Frontier9055 := by
  rintro ⟨X, _, _, h, _⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact (mk_le_aleph0.trans_lt aleph0_lt_continuum).ne h

/-- TBE-OP-9115 — biconnected, Noetherian, not path connected. -/
public theorem op9115 : ¬ Curated100Frontier9115 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (pathPreconnectedSpace_of_locallyPathConnectedSpace)

/-- TBE-OP-9270 — biconnected, Noetherian, not radial. -/
public theorem op9270 : ¬ Curated100Frontier9270 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (frechetUrysohn_radial)

/-- TBE-OP-9376 — biconnected, Noetherian, not P-space. -/
public theorem op9376 : ¬ Curated100Frontier9376 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (alexandrov_pSpace)

/-- TBE-OP-9496 — biconnected, Noetherian, not Baire. -/
public theorem op9496 : ¬ Curated100Frontier9496 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (SizeTwoGapResolutions.baireSpace_of_finite)

/-- TBE-OP-9525 — has a dispersion point, Noetherian, not P-space. -/
public theorem op9525 : ¬ Curated100Frontier9525 := by
  rintro ⟨X, _, _, _, h⟩
  have : Finite X := BiconnectedSpace.finite_of_noetherianSpace
  exact h (alexandrov_pSpace)

/-- TBE-OP-9877 — has a countable dispersion set, Noetherian, not cardinality at most
$2^{\mathfrak{c}}$. -/
public theorem op9877 : ¬ Curated100Frontier9877 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (mk_le_aleph0.trans (aleph0_le_continuum.trans (cantor _).le))

/-- TBE-OP-9881 — has a countable dispersion set, Noetherian, not cardinality less than
$\mathfrak{c}$. -/
public theorem op9881 : ¬ Curated100Frontier9881 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- TBE-OP-10026 — has a countable dispersion set, Noetherian, not hereditarily separable. -/
public theorem op10026 : ¬ Curated100Frontier10026 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (countable_hereditarilySeparable)

/-- TBE-OP-10090 — has a countable dispersion set, Noetherian, not weight at most
$\mathfrak{c}$. -/
public theorem op10090 : ¬ Curated100Frontier10090 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (countable_weightAtMostContinuum)

/-- TBE-OP-10379 — has a countable dispersion set, Noetherian, not countable tightness. -/
public theorem op10379 : ¬ Curated100Frontier10379 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (⟨fun s _ h ↦ ⟨s, Subset.rfl, s.to_countable, h⟩⟩)

/-- TBE-OP-10658 — cardinality equal to $\mathfrak{c}$, has a countable dispersion set,
Noetherian. -/
public theorem op10658 : ¬ Curated100Frontier10658 := by
  rintro ⟨X, _, h, _, _⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact (mk_le_aleph0.trans_lt aleph0_lt_continuum).ne h

/-- TBE-OP-10756 — has a countable dispersion set, Noetherian, not separable. -/
public theorem op10756 : ¬ Curated100Frontier10756 := by
  rintro ⟨X, _, _, _, h⟩
  have : Countable X := HasCountableDispersionSet.countable_of_noetherianSpace
  exact h (inferInstance)

end TopologyByExample.OpenProblems.Solutions.NoetherianDispersion

end _Consolidated_004

-- Source: PuncturedSquare.lean
section _Consolidated_005

/-!
# Failure of well-filteredness without convergent sequences of distinct terms

Delete a point p from the square of βℕ. Give the remainder X the topology
whose nonempty opens are the traces of open neighbourhoods of p.
The traces of closed neighbourhoods of p are compact. Indeed, an
ultrafilter that converges to p in the square converges to every point
of X in the new topology. These traces form a filtered family with
empty intersection.

A sequence converging to x in X can be split using disjoint open
neighbourhoods of p and x. Terms outside the neighbourhood of x
would have to converge to p in the square, so there are only finitely
many of them. The sequence therefore converges to x in the square and
is eventually constant. The same obstruction to well-filteredness
persists in the rigid envelope of X.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Solutions.PuncturedSquare

open FrontierMined DoubleUltrafilter

noncomputable section

private abbrev B := Ultrafilter ℕ
private abbrev K := B × B
private def p : K := (point, point)

private structure X where
  val : K
  ne : val ≠ p

private theorem inj : Function.Injective X.val := fun ⟨_, _⟩ ⟨_, _⟩ h ↦ by
  cases h
  rfl

private instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ V : Set K, IsOpen V ∧ p ∈ V ∧ x.val ∈ V ∧ X.val ⁻¹' V ⊆ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, trivial, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨A, ha, hp, hxA, huA⟩ := hu x hx.1
    obtain ⟨C, hc, hq, hxC, hvC⟩ := hv x hx.2
    exact ⟨A ∩ C, ha.inter hc, ⟨hp, hq⟩, ⟨hxA, hxC⟩, fun _ h ↦ ⟨huA h.1, hvC h.2⟩⟩
  isOpen_sUnion F hf x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨V, hv, hp, hxV, h⟩ := hf U hu x hx
    exact ⟨V, hv, hp, hxV, h.trans (subset_sUnion_of_mem hu)⟩

private theorem trace_open {V : Set K} (hv : IsOpen V) (hp : p ∈ V) :
    IsOpen (X.val ⁻¹' V) :=
  fun _ hx ↦ ⟨V, hv, hp, hx, Subset.rfl⟩

private instance : T1Space X where
  t1 x := by
    apply isOpen_compl_iff.mp
    exact fun _ hy ↦ ⟨{x.val}ᶜ, isClosed_singleton.isOpen_compl, x.ne.symm, inj.ne hy,
      fun _ h e ↦ h (congrArg X.val e)⟩

private theorem principal_ne (n : ℕ) : (pure n : B) ≠ point :=
  fun e ↦ point_notMem_range_pure ⟨n, e⟩

private def grid (a : ℕ × ℕ) : X :=
  ⟨(pure a.1, pure a.2), fun e ↦ principal_ne a.1 (congrArg Prod.fst e)⟩

private theorem nearby {S : Set K} (hs : S ∈ 𝓝 p) : ∃ a, (grid a).val ∈ S := by
  have h : DenseRange (Prod.map (pure : ℕ → B) (pure : ℕ → B)) :=
    denseRange_pure.prodMap denseRange_pure
  obtain ⟨_, hx, a, rfl⟩ := mem_closure_iff_nhds.mp (h p) S hs
  exact ⟨a, hx⟩

private theorem grid_dense : DenseRange grid := by
  apply dense_iff_inter_open.mpr
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hp, -, hs⟩ := hu x hx
  obtain ⟨a, ha⟩ := nearby (hv.mem_nhds hp)
  exact ⟨_, hs ha, mem_range_self a⟩

private instance : SeparableSpace X := ⟨range grid, countable_range _, grid_dense⟩

private theorem compact_trace {F : Set K} (hc : IsClosed F) :
    IsCompact (X.val ⁻¹' F) := by
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun f hf ↦ ?_
  obtain ⟨r, hr, hl⟩ := hc.isCompact.ultrafilter_le_nhds' (f.map X.val) hf
  obtain ⟨x, hx, he⟩ : ∃ x ∈ X.val ⁻¹' F, r = p ∨ r = x.val := by
    by_cases h : r = p
    · obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (show X.val ⁻¹' F ∈ (f : Filter X) from hf)
      exact ⟨x, hx, .inl h⟩
    · exact ⟨⟨r, h⟩, hr, .inr rfl⟩
  refine ⟨x, hx, le_nhds_iff.mpr fun U hxU hu ↦ ?_⟩
  obtain ⟨V, hv, hp, hxV, hs⟩ := hu x hxU
  have hrV : r ∈ V := he.elim (fun e ↦ e.symm ▸ hp) (fun e ↦ e.symm ▸ hxV)
  exact mem_of_superset (show X.val ⁻¹' V ∈ (f : Filter X) from hl (hv.mem_nhds hrV)) hs

private theorem obstruction {Y : Type} [TopologicalSpace Y] [T1Space Y]
    {i : X → Y} (hi : Function.Injective i) (hc : Continuous i) : ¬WellFilteredSpace Y := by
  intro h
  let F := (fun V ↦ i '' (X.val ⁻¹' V)) '' {V : Set K | V ∈ 𝓝 p ∧ IsClosed V}
  have hn : F.Nonempty := ⟨_, univ, ⟨univ_mem, isClosed_univ⟩, rfl⟩
  have hd : DirectedOn (· ⊇ ·) F := by
    rintro _ ⟨U, ⟨hu, hcu⟩, rfl⟩ _ ⟨V, ⟨hv, hcv⟩, rfl⟩
    exact ⟨_, ⟨U ∩ V, ⟨inter_mem hu hv, hcu.inter hcv⟩, rfl⟩,
      image_mono (preimage_mono inter_subset_left), image_mono (preimage_mono inter_subset_right)⟩
  have hk : ∀ A ∈ F, IsCompact A ∧ IsSaturated A := by
    rintro _ ⟨V, ⟨-, hv⟩, rfl⟩
    exact ⟨(compact_trace hv).image hc, SmythPowerdomain.isSaturated_of_t1Space _⟩
  have he : ⋂₀ F ⊆ (∅ : Set Y) := by
    intro y hy
    obtain ⟨x, -, rfl⟩ := hy _ ⟨univ, ⟨univ_mem, isClosed_univ⟩, rfl⟩
    obtain ⟨V, hv, hcv, hs⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_singleton.isOpen_compl.mem_nhds (show p ∈ {x.val}ᶜ from x.ne.symm))
    exact hs (hi.mem_set_image.mp (hy _ ⟨V, ⟨hv, hcv⟩, rfl⟩)) rfl
  obtain ⟨_, ⟨V, ⟨hv, -⟩, rfl⟩, hempty⟩ :=
    h.exists_subset_of_sInter_subset F hn hd hk ∅ isOpen_empty he
  obtain ⟨a, ha⟩ := nearby hv
  exact hempty (mem_image_of_mem i (show grid a ∈ X.val ⁻¹' V from ha))

private theorem bad : ¬WellFilteredSpace X := obstruction Function.injective_id continuous_id

private theorem square_constant {u : ℕ → K} {x : K} (h : Tendsto u atTop (𝓝 x)) :
    ∀ᶠ n in atTop, u n = x := by
  have := StoneCechNaturals.extremallyDisconnected
  have : SequentiallyDiscreteSpace B := SequentiallyDiscreteSpace.of_extremallyDisconnected
  filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuous_fst.tendsto x).comp h),
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuous_snd.tendsto x).comp h)] with n h₁ h₂
  exact Prod.ext h₁ h₂

private instance : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x h := by
    classical
    obtain ⟨U, V, hu, hv, hx, hp, hd⟩ := t2_separation x.ne
    let w (n : ℕ) := if (u n).val ∈ U then p else (u n).val
    have hw : Tendsto w atTop (𝓝 p) := by
      apply tendsto_nhds.mpr
      intro W ho hpW
      filter_upwards [h.eventually ((trace_open (hu.union ho) (.inr hpW)).mem_nhds
        (show x.val ∈ U ∪ W from .inl hx))] with n hn
      change w n ∈ W
      unfold w
      split
      · exact hpW
      · exact Or.resolve_left hn ‹_›
    have ht : Tendsto (X.val ∘ u) atTop (𝓝 x.val) := by
      apply tendsto_nhds.mpr
      intro W ho hxW
      filter_upwards [square_constant hw, h.eventually
        ((trace_open (ho.union hv) (.inr hp)).mem_nhds (show x.val ∈ W ∪ V from .inl hxW))]
        with n hn hmem
      have hU : (u n).val ∈ U := by
        by_contra hnU
        exact (u n).ne (by simpa only [w, ite_eq_right hnU] using hn)
      exact Or.resolve_right hmem (disjoint_left.mp hd hU)
    exact (square_constant ht).mono fun _ hn ↦ inj hn


private instance : WeightAtMostContinuum X := by
  have := StoneCechNaturals.separableSpace
  obtain ⟨A, ha, hn⟩ := (CompactHausdorff.separable_regular_weightAtMostContinuum (X := K)).out
  let g (a : A × A) := X.val ⁻¹' (a.1.val ∪ a.2.val)
  refine ⟨g '' {a | p ∈ a.1.val}, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro _ ⟨⟨u, v⟩, h, rfl⟩
    exact trace_open ((ha.isOpen u.property).union (ha.isOpen v.property)) (.inl h)
  · intro x U hx hu
    obtain ⟨V, hv, hp, hxV, hs⟩ := hu x hx
    obtain ⟨W, hw, hpW, hW⟩ := ha.isOpen_iff.mp hv _ hp
    obtain ⟨T, ht, hxT, hT⟩ := ha.isOpen_iff.mp hv _ hxV
    exact ⟨_, ⟨(⟨W, hw⟩, ⟨T, ht⟩), hpW, rfl⟩, Or.inr hxT,
      (preimage_mono (union_subset hW hT)).trans hs⟩
  · refine mk_image_le.trans ((mk_subtype_le _).trans ?_)
    rw [mk_prod, lift_id]
    exact (mul_le_mul' hn hn).trans_eq (mul_eq_self aleph0_le_continuum)

private def row (b : B) : X :=
  ⟨(b, pure 0), fun e ↦ principal_ne 0 (congrArg Prod.snd e)⟩

private theorem row_continuous : Continuous row := by
  apply continuous_def.mpr
  intro S hs
  apply isOpen_iff_forall_mem_open.mpr
  intro b hb
  obtain ⟨V, hv, -, hx, h⟩ := hs (row b) hb
  exact ⟨_, fun _ hy ↦ h hy, hv.preimage (isEmbedding_prodMkLeft (pure 0 : B)).continuous, hx⟩

private theorem row_embedding : IsEmbedding row := by
  have hc : IsClosedEmbedding row := by
    refine .of_continuous_injective_isClosedMap row_continuous
      (fun _ _ h ↦ congrArg (Prod.fst ∘ X.val) h) ?_
    intro S hs
    let f : B → K := fun b ↦ (b, pure 0)
    have ho := (hs.isCompact.image (show Continuous f from
      (isEmbedding_prodMkLeft (pure 0 : B)).continuous)).isClosed.isOpen_compl
    have hp : p ∉ f '' S := by
      rintro ⟨b, -, e⟩
      exact (row b).ne e
    have he : (row '' S)ᶜ = X.val ⁻¹' (f '' S)ᶜ := by
      ext x
      exact not_congr ⟨fun ⟨b, hb, he⟩ ↦ ⟨b, hb, congrArg X.val he⟩,
        fun ⟨b, hb, he⟩ ↦ ⟨b, hb, inj he⟩⟩
    exact isOpen_compl_iff.mp (he.symm ▸ trace_open ho hp)
  exact hc.isEmbedding

private theorem isolated (n : ℕ) : IsOpen ({pure n} : Set B) := by
  have he : ({pure n} : Set B) = {u | {n} ∈ u} := by
    ext u
    constructor
    · rintro rfl
      exact Ultrafilter.mem_pure.mpr rfl
    · intro h
      obtain ⟨m, hm, hu⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton _) h
      exact (mem_singleton_iff.mp hm) ▸ hu
  rw [he]
  exact ultrafilter_isOpen_basic _

private theorem insert_grid (a : ℕ × ℕ) {U : Set X} (hu : IsOpen U) (hn : U.Nonempty) :
    IsOpen (insert (grid a) U) := by
  obtain ⟨x, hx⟩ := hn
  rintro y (rfl | hy)
  · obtain ⟨V, hv, hp, -, h⟩ := hu x hx
    refine ⟨_, hv.union ((isolated a.1).prod (isolated a.2)), .inl hp,
      .inr ⟨rfl, rfl⟩, ?_⟩
    rintro z (hz | hz)
    · exact .inr (h hz)
    exact .inl (inj (Prod.ext hz.1 hz.2))
  · obtain ⟨V, hv, hp, hyV, hs⟩ := hu y hy
    exact ⟨V, hv, hp, hyV, hs.trans (subset_insert _ _)⟩

private theorem not_cdh : ¬CountableDenseHomogeneousSpace X := by
  intro h
  obtain ⟨e, he⟩ := h.out (range grid) (insert (row point) (range grid)) (countable_range _)
    grid_dense ((countable_range _).insert _)
    (fun x ↦ closure_mono (subset_insert _ _) (grid_dense x))
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ : row point ∈ e '' range grid := he.symm ▸ mem_insert _ _
  let U := X.val ⁻¹' {z : K | z.2 ≠ pure 0}
  have hu : IsOpen U :=
    trace_open (isClosed_singleton.isOpen_compl.preimage continuous_snd) (principal_ne 0).symm
  have hn : (e ⁻¹' U).Nonempty :=
    ⟨e.symm (grid (0, 1)), by
      rw [mem_preimage, e.apply_symm_apply]
      exact Ultrafilter.pure_injective.ne one_ne_zero⟩
  have ho := e.isOpenMap _ (insert_grid a (hu.preimage e.continuous) hn)
  rw [image_insert_eq, ha, e.surjective.image_preimage] at ho
  have hrow : row ⁻¹' (insert (row point) U) = {point} := by
    ext b
    exact ⟨fun h ↦ row_embedding.injective (Or.resolve_right h (fun hn ↦ hn rfl)),
      fun h ↦ Or.inl (congrArg row h)⟩
  have hs := ho.preimage row_continuous
  rw [hrow] at hs
  obtain ⟨n, hn⟩ := denseRange_pure.exists_mem_open hs (singleton_nonempty _)
  exact principal_ne n hn

open Spaces.RigidEnvelope

private abbrev Y := Space X

private instance : Fact (#X ≤ 2 ^ 𝔠) := by
  constructor
  refine (mk_le_of_injective inj).trans ?_
  unfold K B
  rw [mk_prod, lift_id, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0]
  exact (Cardinal.mul_eq_self (aleph0_le_continuum.trans (cantor 𝔠).le)).le

private instance : ContainsBetaNat Y :=
  ⟨Space.base ∘ row, baseEmbedding.isEmbedding.comp row_embedding⟩

private instance : UniqueSequentialLimitsSpace Y :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private instance : UniqueSequentialLimitsSpace X :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem bad_rigid : ¬WellFilteredSpace Y :=
  obstruction baseEmbedding.injective baseEmbedding.continuous

private theorem nonsober : ¬SoberSpace Y := fun _ ↦ bad_rigid wellFilteredSpace_of_soberSpace

private theorem small : ¬¬IsMeagre (univ : Set Y) := fun h ↦ h meagre

end


public section

/-- TBE-OP-7100. Rigid, sequentially discrete, fails well-filteredness. -/
theorem op7100 : Curated100Frontier7100 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-7513. Sequentially discrete, meagre, fails well-filteredness. -/
theorem op7513 : Curated100Frontier7513 :=
  ⟨Y, inferInstance, inferInstance, small, bad_rigid⟩

/-- TBE-OP-7598. Unique sequential limits, meagre, fails well-filteredness. -/
theorem op7598 : Curated100Frontier7598 :=
  ⟨Y, inferInstance, inferInstance, small, bad_rigid⟩

/-- TBE-OP-7757. No nontrivial convergent sequence, meagre, fails well-filteredness. -/
theorem op7757 : Curated100Frontier7757 :=
  ⟨Y, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, small, bad_rigid⟩

/-- TBE-OP-7783. Rigid, unique sequential limits, fails well-filteredness. -/
theorem op7783 : Curated100Frontier7783 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-7791. Rigid, totally path disconnected, fails well-filteredness. -/
theorem op7791 : Curated100Frontier7791 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-8206. Rigid, T₁, fails well-filteredness. -/
theorem op8206 : Curated100Frontier8206 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-8374. Rigid, no nontrivial convergent sequence,
fails well-filteredness. -/
theorem op8374 : Curated100Frontier8374 :=
  ⟨Y, inferInstance, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, bad_rigid⟩

/-- TBE-OP-8738. Contains βℕ, rigid, fails well-filteredness. -/
theorem op8738 : Curated100Frontier8738 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, bad_rigid⟩

/-- TBE-OP-9072. Sequentially discrete, weight at most the continuum, fails well-filteredness. -/
theorem op9072 : Curated100Frontier9072 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9111. Sequentially discrete, non-CDH, fails well-filteredness. -/
theorem op9111 : Curated100Frontier9111 :=
  ⟨X, inferInstance, inferInstance, not_cdh, bad⟩

/-- TBE-OP-9157. Separable, sequentially discrete, fails well-filteredness. -/
theorem op9157 : Curated100Frontier9157 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9281. Separable, unique sequential limits, fails well-filteredness. -/
theorem op9281 : Curated100Frontier9281 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-9325. Contains βℕ, rigid, not sober. -/
theorem op9325 : Curated100Frontier9325 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, nonsober⟩

/-- TBE-OP-9919. Unique sequential limits, non-CDH, fails well-filteredness. -/
theorem op9919 : Curated100Frontier9919 :=
  ⟨X, inferInstance, inferInstance, not_cdh, bad⟩

/-- TBE-OP-10019. D-space, rigid, fails well-filteredness. -/
theorem op10019 : Curated100Frontier10019 :=
  ⟨Y, inferInstance, dSpace_of_t1Space, inferInstance, bad_rigid⟩

/-- TBE-OP-10035. Unique sequential limits, weight at most the continuum,
fails well-filteredness. -/
theorem op10035 : Curated100Frontier10035 :=
  ⟨X, inferInstance, inferInstance, inferInstance, bad⟩

/-- TBE-OP-10389. Weight at most the continuum, no nontrivial convergent sequence,
fails well-filteredness. -/
theorem op10389 : Curated100Frontier10389 :=
  ⟨X, inferInstance, inferInstance,
    CompactHausdorff.sequentiallyDiscrete_not_hasNontrivialConvergentSequence, bad⟩

end

end TopologyByExample.OpenProblems.Solutions.PuncturedSquare

end _Consolidated_005

-- Source: TbeOpExtremallyDisconnectedOrder.lean
section _Consolidated_006

/-!
# Solutions to `TBE-OP-7000`, `7669`, `7755`, `7990`, `7998`, `8099`, `8116`, `8330`, `8543`, `8724`

Every extremally disconnected linearly ordered topological space is discrete
(`TopologyByExample.discreteTopology_of_extremallyDisconnected_orderTopology`), and every discrete
space is locally arc-connected, paracompact, Baire, locally compact, hereditarily paracompact,
metacompact, anticompact, a P-space, scattered, and submetrizable. This refutes all ten frontier
statements in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpExtremallyDisconnectedOrder

private theorem locallyInjectivelyPathConnected_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : LocallyInjectivelyPathConnectedSpace X :=
  ⟨fun x _ _ hxU ↦ ⟨{x}, isOpen_discrete _, rfl, singleton_subset_iff.mpr hxU, inferInstance⟩⟩

private theorem paracompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : ParacompactSpace X := by
  refine ⟨fun α s _ hcov ↦ ?_⟩
  have hmem : ∀ x : X, ∃ a : α, x ∈ s a := fun x ↦ by
    have : x ∈ ⋃ a, s a := hcov ▸ mem_univ x
    exact mem_iUnion.mp this
  let f : X → α := fun x ↦ (hmem x).choose
  refine ⟨α, fun a ↦ {x | f x = a}, fun _ ↦ isOpen_discrete _, ?_, ?_, ?_⟩
  · rw [eq_univ_iff_forall]
    intro x
    exact mem_iUnion.mpr ⟨f x, rfl⟩
  · intro x
    refine ⟨{x}, isOpen_discrete {x} |>.mem_nhds rfl, (Set.finite_singleton (f x)).subset ?_⟩
    rintro a ⟨y, hy1, hy2⟩
    rw [mem_singleton_iff] at hy2
    subst hy2
    exact mem_singleton_iff.mpr hy1.symm
  · intro a
    refine ⟨a, fun x hx ↦ ?_⟩
    rw [← hx]
    exact (hmem x).choose_spec

private theorem hereditarilyParacompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : HereditarilyParacompactSpace X :=
  ⟨fun S ↦ @paracompact_of_discrete S _ inferInstance⟩

private theorem metacompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : MetacompactSpace X := by
  refine ⟨fun U _ hcov ↦ ⟨range (fun x : X ↦ ({x} : Set X)),
    fun _ _ ↦ isOpen_discrete _, ?_, ?_, ?_⟩⟩
  · ext x
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_singleton_iff, mem_univ, iff_true]
    exact ⟨x, rfl⟩
  · intro x
    refine (Set.finite_singleton (⟨{x}, x, rfl⟩ : range (fun y : X ↦ ({y} : Set X)))).subset ?_
    rintro ⟨_, ⟨y, rfl⟩⟩ hy
    have hxy : x = y := mem_singleton_iff.mp hy
    subst hxy
    rfl
  · rintro _ ⟨x, rfl⟩
    have hx : x ∈ ⋃₀ U := by rw [hcov]; trivial
    rcases mem_sUnion.mp hx with ⟨u, huU, hxu⟩
    exact ⟨u, huU, singleton_subset_iff.mpr hxu⟩

private theorem anticompact_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : AnticompactSpace X :=
  ⟨fun _ hs ↦ hs.finite_of_discrete⟩

private theorem pSpace_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : PSpace X :=
  ⟨fun s _ ↦ isOpen_discrete s⟩

private theorem scattered_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : ScatteredSpace X := by
  refine ⟨fun s hs ↦ Set.eq_empty_iff_forall_notMem.mpr fun x hxs ↦ ?_⟩
  have hacc : AccPt x (𝓟 s) := hs x hxs
  have h1 : ({x} : Set X) ∈ 𝓝[≠] x := nhdsWithin_le_nhds ((isOpen_discrete {x}).mem_nhds rfl)
  have h2 : ({x}ᶜ : Set X) ∈ 𝓝[≠] x := self_mem_nhdsWithin
  have hempty : (∅ : Set X) ∈ 𝓝[≠] x ⊓ 𝓟 s := by
    have h3 : ({x} ∩ {x}ᶜ : Set X) ∈ 𝓝[≠] x := inter_mem h1 h2
    rw [inter_compl_self] at h3
    exact mem_inf_of_left h3
  exact @Filter.empty_notMem _ (𝓝[≠] x ⊓ 𝓟 s) hacc hempty

private theorem submetrizable_of_discrete {X : Type*} [τ : TopologicalSpace X]
    [DiscreteTopology X] : SubmetrizableSpace X :=
  ⟨τ, le_rfl, inferInstance⟩

/-- Refutation of `TBE-OP-7000`: every extremally disconnected LOTS is discrete, hence locally
arc-connected. -/
theorem not_curated100Frontier7000 : ¬ Curated100Frontier7000 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  have := locallyInjectivelyPathConnected_of_discrete (X := X)
  exact hnot .of_locallyInjectivelyPathConnectedSpace

/-- Refutation of `TBE-OP-7669`: every extremally disconnected LOTS is discrete, hence
paracompact. -/
theorem not_curated100Frontier7669 : ¬ Curated100Frontier7669 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot paracompact_of_discrete

/-- Refutation of `TBE-OP-7755`: every extremally disconnected LOTS is discrete, hence Baire. -/
theorem not_curated100Frontier7755 : ¬ Curated100Frontier7755 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7990`: every extremally disconnected LOTS is discrete, hence locally
compact. -/
theorem not_curated100Frontier7990 : ¬ Curated100Frontier7990 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7998`: every extremally disconnected LOTS is discrete, hence hereditarily
paracompact. -/
theorem not_curated100Frontier7998 : ¬ Curated100Frontier7998 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot hereditarilyParacompact_of_discrete

/-- Refutation of `TBE-OP-8099`: every extremally disconnected LOTS is discrete, hence
metacompact. -/
theorem not_curated100Frontier8099 : ¬ Curated100Frontier8099 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot metacompact_of_discrete

/-- Refutation of `TBE-OP-8116`: every extremally disconnected LOTS is discrete, hence
anticompact. -/
theorem not_curated100Frontier8116 : ¬ Curated100Frontier8116 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot anticompact_of_discrete

/-- Refutation of `TBE-OP-8330`: every extremally disconnected LOTS is discrete, hence a
P-space. -/
theorem not_curated100Frontier8330 : ¬ Curated100Frontier8330 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot pSpace_of_discrete

/-- Refutation of `TBE-OP-8543`: every extremally disconnected LOTS is discrete, hence
scattered. -/
theorem not_curated100Frontier8543 : ¬ Curated100Frontier8543 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot scattered_of_discrete

/-- Refutation of `TBE-OP-8724`: every extremally disconnected LOTS is discrete, hence
submetrizable. -/
theorem not_curated100Frontier8724 : ¬ Curated100Frontier8724 := by
  rintro ⟨X, _, hED, ⟨o, ho⟩, hnot⟩
  have : DiscreteTopology X :=
    @discreteTopology_of_extremallyDisconnected_orderTopology X _ o ho hED
  exact hnot submetrizable_of_discrete

end TopologyByExample.OpenProblems.Solutions.TbeOpExtremallyDisconnectedOrder

end

end _Consolidated_006

-- Source: TbeOpPseudocompactSubmetrizable.lean
section _Consolidated_007

/-!
# Solutions to 21 pseudocompact submetrizable frontier open problems

This module resolves 21 open problems in `FrontierMined` concerning pseudocompact submetrizable
spaces:

- **Disproved (`TBE-OP-8313`):** Every pseudocompact submetrizable space has cardinality at most
  `𝔠 ≤ 2^𝔠` (via `TopologyByExample.PseudocompactSpace.card_le_continuum_of_submetrizable`).
- **Proved (20 problems: `TBE-OP-6999`, `7385`, `7725`, `7832`, `7837`, `7908`, `7910`, `7953`,
  `7954`, `7981`, `8000`, `8001`, `8101`, `8107`, `8139`, `8156`, `8240`, `8284`, `8323`,
  `9427`):** Witnessed by `CocountableInterval`, the unit interval `[0, 1]` equipped with the
  join of its Euclidean topology and the cocountable topology.

Problems `TBE-OP-6999`, `7385`, `7908`, `7910`, `7981`, `8101`, `8107`, `8139` and `8240` are
credited to the earlier pull request #709; the theorems here for those ids are alternative proofs.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions

namespace PseudocompactSubmetrizableSol

/-- The unit interval `[0, 1]` wrapped for the cocountable-refined Euclidean topology. -/
@[ext]
private structure CocountableInterval where
  /-- Underlying point in `[0, 1]`. -/
  val : Set.Icc (0 : ℝ) 1

/-- The cocountable-refined Euclidean topology on `[0, 1]`: a set is open iff each point has a
Euclidean neighborhood minus a countable set contained in it. -/
private instance instTopCocountableInterval : TopologicalSpace CocountableInterval where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Set.Icc (0 : ℝ) 1), IsOpen V ∧ x.val ∈ V ∧
    ∃ C : Set (Set.Icc (0 : ℝ) 1), C.Countable ∧
      ∀ y : CocountableInterval, y.val ∈ V \ C → y ∈ U
  isOpen_univ x _ := ⟨univ, isOpen_univ, trivial, ∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, C₁, hC₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, C₂, hC₂, hsub₂⟩ := h₂ x hx.2
    refine ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩, C₁ ∪ C₂, hC₁.union hC₂, fun y hy ↦ ?_⟩
    exact ⟨hsub₁ y ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
      hsub₂ y ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨U, hU𝒮, hxU⟩ := hx
    obtain ⟨V, hV, hxV, C, hC, hsub⟩ := h𝒮 U hU𝒮 x hxU
    exact ⟨V, hV, hxV, C, hC, fun y hy ↦ ⟨U, hU𝒮, hsub y hy⟩⟩

private theorem val_injective : Function.Injective CocountableInterval.val := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

private theorem continuous_val : Continuous CocountableInterval.val := by
  rw [continuous_def]
  intro V hV x hx
  exact ⟨V, hV, hx, ∅, countable_empty, fun y hy ↦ hy.1⟩

/-- Every nonempty Euclidean-open subset of `[0, 1]` minus a countable set is nonempty. -/
private theorem exists_mem_diff_countable {V C : Set (Set.Icc (0 : ℝ) 1)}
    (hV : IsOpen V) (hVne : V.Nonempty) (hC : C.Countable) : (V \ C).Nonempty := by
  obtain ⟨x, hxV⟩ := hVne
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV x hxV
  have hsub : ∃ a b : ℝ, ∃ (ha0 : 0 ≤ a) (_ : a < b) (hb1 : b ≤ 1),
      ∀ t, ∀ ht : t ∈ Set.Icc a b,
        (⟨t, le_trans ha0 ht.1, le_trans ht.2 hb1⟩ : Set.Icc (0 : ℝ) 1) ∈ V := by
    by_cases hx1 : x.val < 1
    · refine ⟨x.val, min 1 (x.val + ε / 2), x.property.1, lt_min hx1 (by linarith),
        min_le_left _ _, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, min_le_right 1 (x.val + ε / 2)]
    · have hx_eq : x.val = 1 := le_antisymm x.property.2 (not_lt.1 hx1)
      refine ⟨max 0 (1 - ε / 2), 1, le_max_left _ _, max_lt zero_lt_one (by linarith),
        le_rfl, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, le_max_right 0 (1 - ε / 2)]
  obtain ⟨a, b, ha0, hab, hb1, hmem⟩ := hsub
  have hunc : ¬ (V : Set (Set.Icc (0 : ℝ) 1)).Countable := by
    intro hVc
    let ι : Set.Icc a b → V := fun t ↦
      ⟨⟨t.val, le_trans ha0 t.property.1, le_trans t.property.2 hb1⟩, hmem t.val t.property⟩
    have hinj : Function.Injective ι := fun s t h ↦ by
      ext; exact congrArg (fun p : V ↦ p.val.val) h
    have hcard : #(Set.Icc a b) ≤ #V := Cardinal.mk_le_of_injective hinj
    rw [Cardinal.mk_Icc_real hab] at hcard
    have hle : #V ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hVc
    exact not_lt_of_ge (hcard.trans hle) Cardinal.aleph0_lt_continuum
  by_contra hemp
  rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
  exact hunc (hC.mono hemp)

private theorem submetrizableSpace_ci : SubmetrizableSpace CocountableInterval := by
  let m : MetricSpace CocountableInterval :=
    MetricSpace.induced CocountableInterval.val val_injective inferInstance
  refine ⟨⟨m.toUniformSpace.toTopologicalSpace, ?_, ?_⟩⟩
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := hU
    exact continuous_val.isOpen_preimage V hV
  · let _ : MetricSpace CocountableInterval := m
    infer_instance

private theorem pseudocompactSpace_ci : PseudocompactSpace CocountableInterval := by
  refine ⟨fun f ↦ ?_⟩
  suffices hbd : ∃ M : ℝ, ∀ x : CocountableInterval, |f x| ≤ M by
    obtain ⟨M, hM⟩ := hbd
    exact ⟨⟨M, by rintro _ ⟨x, rfl⟩; exact (le_abs_self _).trans (hM x)⟩,
      ⟨-M, by rintro _ ⟨x, rfl⟩; linarith [(abs_le.1 (hM x)).1]⟩⟩
  by_contra hnot
  push Not at hnot
  have hstep : ∀ n : ℕ, ∃ x : CocountableInterval, (n : ℝ) < |f x| := fun n ↦ hnot n
  choose x hx using hstep
  obtain ⟨y, _, φ, hφ_mono, hφ_tendsto⟩ :=
    isCompact_univ.tendsto_subseq (x := fun n ↦ (x n).val) fun _ ↦ mem_univ _
  have hopen_y : IsOpen (f ⁻¹' Metric.ball (f ⟨y⟩) 1) :=
    f.continuous.isOpen_preimage _ Metric.isOpen_ball
  obtain ⟨V, hV, hyV, C, hC, hsubV⟩ := hopen_y ⟨y⟩ (Metric.mem_ball_self zero_lt_one)
  have hev : ∀ᶠ k in atTop, (x (φ k)).val ∈ V := hφ_tendsto.eventually (hV.mem_nhds hyV)
  rw [Filter.eventually_atTop] at hev
  obtain ⟨K, hK⟩ := hev
  obtain ⟨N, hN⟩ := exists_nat_gt (max (K : ℝ) (|f ⟨y⟩| + 2))
  have hNK : K ≤ N := by
    have : (K : ℝ) < (N : ℝ) := lt_of_le_of_lt (le_max_left _ _) hN
    exact_mod_cast this.le
  have hmemV : (x (φ N)).val ∈ V := hK N hNK
  have hopen_x : IsOpen (f ⁻¹' Metric.ball (f (x (φ N))) 1) :=
    f.continuous.isOpen_preimage _ Metric.isOpen_ball
  obtain ⟨W, hW, hxW, C', hC', hsubW⟩ := hopen_x (x (φ N)) (Metric.mem_ball_self zero_lt_one)
  obtain ⟨w, hwVW, hwCC'⟩ :=
    exists_mem_diff_countable (hV.inter hW) ⟨(x (φ N)).val, hmemV, hxW⟩ (hC.union hC')
  have hw1 : dist (f ⟨w⟩) (f ⟨y⟩) < 1 :=
    hsubV ⟨w⟩ ⟨hwVW.1, fun h ↦ hwCC' (Or.inl h)⟩
  have hw2 : dist (f ⟨w⟩) (f (x (φ N))) < 1 :=
    hsubW ⟨w⟩ ⟨hwVW.2, fun h ↦ hwCC' (Or.inr h)⟩
  have htri : dist (f (x (φ N))) (f ⟨y⟩) < 2 := by
    calc dist (f (x (φ N))) (f ⟨y⟩)
        ≤ dist (f (x (φ N))) (f ⟨w⟩) + dist (f ⟨w⟩) (f ⟨y⟩) := dist_triangle _ _ _
      _ = dist (f ⟨w⟩) (f (x (φ N))) + dist (f ⟨w⟩) (f ⟨y⟩) := by rw [dist_comm]
      _ < 1 + 1 := add_lt_add hw2 hw1
      _ = 2 := by norm_num
  rw [Real.dist_eq] at htri
  have hfx_le : |f (x (φ N))| < |f ⟨y⟩| + 2 := by
    have h1 : |f (x (φ N))| - |f ⟨y⟩| ≤ |f (x (φ N)) - f ⟨y⟩| := abs_sub_abs_le_abs_sub _ _
    linarith
  have hφN : (N : ℝ) ≤ (φ N : ℝ) := by exact_mod_cast hφ_mono.id_le N
  have hNgt : |f ⟨y⟩| + 2 < (N : ℝ) := lt_of_le_of_lt (le_max_right _ _) hN
  linarith [hx (φ N)]

private theorem isClosed_of_countable {S : Set CocountableInterval} (hS : S.Countable) :
    IsClosed S := by
  rw [← isOpen_compl_iff]
  intro x _
  refine ⟨univ, isOpen_univ, trivial, CocountableInterval.val '' S, hS.image _, fun y hy hyS ↦ ?_⟩
  exact hy.2 ⟨y, hyS, rfl⟩

private instance instT1SpaceCI : T1Space CocountableInterval :=
  ⟨fun x ↦ isClosed_of_countable (countable_singleton x)⟩

private theorem uncountable_of_isOpen_nonempty {U : Set CocountableInterval}
    (hU : IsOpen U) (hUne : U.Nonempty) : ¬ U.Countable := by
  intro hUc
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨V, hV, hxV, C, hC, hsub⟩ := hU x hxU
  obtain ⟨w, hwV, hwC⟩ :=
    exists_mem_diff_countable hV ⟨x.val, hxV⟩ (hC.union (hUc.image CocountableInterval.val))
  have hwU : (⟨w⟩ : CocountableInterval) ∈ U := hsub ⟨w⟩ ⟨hwV, fun h ↦ hwC (Or.inl h)⟩
  exact hwC (Or.inr ⟨⟨w⟩, hwU, rfl⟩)

private theorem uncountable_univ_ci : ¬ (Set.univ : Set CocountableInterval).Countable :=
  uncountable_of_isOpen_nonempty isOpen_univ ⟨⟨⟨0, le_rfl, zero_le_one⟩⟩, trivial⟩

private theorem finite_of_isCompact {K : Set CocountableInterval}
    (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  have hInf : K.Infinite := hinf
  let e : ℕ ↪ K := hInf.natEmbedding
  let seq : ℕ → CocountableInterval := fun n ↦ (e n).val
  have hseq_inj : Function.Injective seq := Subtype.val_injective.comp e.injective
  let U : ℕ → Set CocountableInterval := fun n ↦ (range seq \ {seq n})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    (isClosed_of_countable ((countable_range seq).mono sdiff_subset)).isOpen_compl
  have hcov : K ⊆ ⋃ n, U n := by
    intro x _
    by_cases hx : x ∈ range seq
    · obtain ⟨n, rfl⟩ := hx
      exact mem_iUnion.2 ⟨n, fun h ↦ h.2 rfl⟩
    · exact mem_iUnion.2 ⟨0, fun h ↦ hx h.1⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover U hUo hcov
  obtain ⟨N, hN⟩ := Infinite.exists_notMem_finset F
  have hmem : seq N ∈ ⋃ n ∈ F, U n := hF (e N).property
  obtain ⟨n, hnF, hseqN⟩ := mem_iUnion₂.1 hmem
  have hne : seq N ≠ seq n := fun h ↦ hN (hseq_inj h ▸ hnF)
  exact hseqN ⟨⟨N, rfl⟩, hne⟩

private def pt0 : CocountableInterval := ⟨⟨0, le_rfl, zero_le_one⟩⟩

private noncomputable def recipSeq (n : ℕ) : CocountableInterval :=
  ⟨⟨1 / ((n : ℝ) + 2), by positivity, by
    have h : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
    exact (div_le_one (by positivity)).2 h⟩⟩

private theorem recipSeq_ne_zero (n : ℕ) : recipSeq n ≠ pt0 := by
  intro h
  have hval : (1 : ℝ) / ((n : ℝ) + 2) = 0 := congrArg (fun p : CocountableInterval ↦ p.val.val) h
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
  linarith

private theorem recipSeq_injective : Function.Injective recipSeq := by
  intro m n h
  have hval : (1 : ℝ) / ((m : ℝ) + 2) = 1 / ((n : ℝ) + 2) :=
    congrArg (fun p : CocountableInterval ↦ p.val.val) h
  have hmn : (m : ℝ) + 2 = (n : ℝ) + 2 := by
    have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
    have hn : (0 : ℝ) < (n : ℝ) + 2 := by positivity
    rw [div_eq_div_iff hm.ne' hn.ne'] at hval
    linarith
  exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)

private theorem recipSeq_mem_open_of_zero {V : Set (Set.Icc (0 : ℝ) 1)}
    (hV : IsOpen V) (h0 : pt0.val ∈ V) : ∃ n : ℕ, (recipSeq n).val ∈ V := by
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV pt0.val h0
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨n, hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  change |1 / ((n : ℝ) + 2) - 0| < ε
  rw [sub_zero, abs_of_pos (by positivity)]
  have h1 : 1 / ε < (n : ℝ) + 2 := by linarith
  have h2 : 1 < ((n : ℝ) + 2) * ε := (div_lt_iff₀ hε).1 h1
  exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)).2 (by linarith)

private theorem not_regularSpace_ci : ¬ RegularSpace CocountableInterval := by
  intro hreg
  let K : Set CocountableInterval := range recipSeq
  have hKcl : IsClosed K := isClosed_of_countable (countable_range recipSeq)
  have h0K : pt0 ∉ K := by rintro ⟨n, hn⟩; exact recipSeq_ne_zero n hn
  have hdisj : Disjoint (𝓝ˢ K) (𝓝 pt0) := hreg.regular hKcl h0K
  rw [Filter.disjoint_iff] at hdisj
  obtain ⟨A, hAU, B, hB0, hAB⟩ := hdisj
  rw [mem_nhdsSet_iff_exists] at hAU
  obtain ⟨U, hUo, hKU, hUA⟩ := hAU
  rw [mem_nhds_iff] at hB0
  obtain ⟨W, hWB, hWo, h0W⟩ := hB0
  obtain ⟨V, hV, h0V, C, hC, hsubV⟩ := hWo pt0 h0W
  obtain ⟨n, hnV⟩ := recipSeq_mem_open_of_zero hV h0V
  have hnU : recipSeq n ∈ U := hKU ⟨n, rfl⟩
  obtain ⟨V', hV', hnV', C', hC', hsubV'⟩ := hUo (recipSeq n) hnU
  obtain ⟨w, hwVV', hwCC'⟩ :=
    exists_mem_diff_countable (hV.inter hV') ⟨(recipSeq n).val, hnV, hnV'⟩ (hC.union hC')
  have hwW : (⟨w⟩ : CocountableInterval) ∈ W := hsubV ⟨w⟩ ⟨hwVV'.1, fun h ↦ hwCC' (Or.inl h)⟩
  have hwU : (⟨w⟩ : CocountableInterval) ∈ U := hsubV' ⟨w⟩ ⟨hwVV'.2, fun h ↦ hwCC' (Or.inr h)⟩
  exact Set.disjoint_left.1 hAB (hUA hwU) (hWB hwW)

private theorem not_semiregularSpace_ci : ¬ SemiregularSpace CocountableInterval := by
  intro hsr
  let K : Set CocountableInterval := range recipSeq
  have hKo : IsOpen Kᶜ := (isClosed_of_countable (countable_range recipSeq)).isOpen_compl
  have h0K : pt0 ∈ Kᶜ := by rintro ⟨n, hn⟩; exact recipSeq_ne_zero n hn
  obtain ⟨W, hWreg, h0W, hWK⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open h0K hKo
  have hWo : IsOpen W := hWreg ▸ isOpen_interior
  obtain ⟨V, hV, h0V, C, hC, hsubV⟩ := hWo pt0 h0W
  have hV_cl : CocountableInterval.val ⁻¹' V ⊆ closure W := by
    intro y hyV
    rw [mem_closure_iff]
    intro O hOo hyO
    obtain ⟨V', hV', hyV', C', hC', hsubV'⟩ := hOo y hyO
    obtain ⟨w, hwVV', hwCC'⟩ :=
      exists_mem_diff_countable (hV.inter hV') ⟨y.val, hyV, hyV'⟩ (hC.union hC')
    exact ⟨⟨w⟩, hsubV' ⟨w⟩ ⟨hwVV'.2, fun h ↦ hwCC' (Or.inr h)⟩,
      hsubV ⟨w⟩ ⟨hwVV'.1, fun h ↦ hwCC' (Or.inl h)⟩⟩
  have hV_open : IsOpen (CocountableInterval.val ⁻¹' V) := continuous_val.isOpen_preimage V hV
  have hV_int : CocountableInterval.val ⁻¹' V ⊆ interior (closure W) :=
    interior_maximal hV_cl hV_open
  rw [hWreg] at hV_int
  obtain ⟨n, hnV⟩ := recipSeq_mem_open_of_zero hV h0V
  exact hWK (hV_int hnV) ⟨n, rfl⟩

private theorem eventually_eq_of_tendsto {u : ℕ → CocountableInterval} {x : CocountableInterval}
    (hu : Tendsto u atTop (𝓝 x)) : ∀ᶠ n in atTop, u n = x := by
  let S : Set CocountableInterval := {y | ∃ n, u n = y ∧ y ≠ x}
  have hSc : S.Countable := (countable_range u).mono fun y h ↦ by
    obtain ⟨n, hn, _⟩ := h; exact ⟨n, hn⟩
  have hSo : IsOpen Sᶜ := (isClosed_of_countable hSc).isOpen_compl
  have hxS : x ∈ Sᶜ := fun h ↦ by obtain ⟨_, _, hne⟩ := h; exact hne rfl
  filter_upwards [hu.eventually (hSo.mem_nhds hxS)] with n hn
  by_contra hne
  exact hn ⟨n, rfl, hne⟩

private theorem not_sequentialSpace_ci : ¬ SequentialSpace CocountableInterval := by
  intro hseq
  have hseqCl : IsSeqClosed ({pt0}ᶜ : Set CocountableInterval) := by
    intro u x hu htend
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (eventually_eq_of_tendsto htend)
    rw [← hN N le_rfl]
    exact hu N
  have hopen : IsOpen ({pt0} : Set CocountableInterval) := by
    simpa using hseqCl.isClosed.isOpen_compl
  exact uncountable_of_isOpen_nonempty hopen ⟨pt0, rfl⟩ (countable_singleton pt0)

private theorem not_seqCompactSpace_ci : ¬ SeqCompactSpace CocountableInterval := by
  intro hsc
  obtain ⟨x, _, φ, hφ_mono, hφ_tendsto⟩ :=
    (isSeqCompact_univ (X := CocountableInterval)) (x := recipSeq) fun _ ↦ mem_univ _
  have hev := eventually_eq_of_tendsto hφ_tendsto
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  have heq : recipSeq (φ N) = recipSeq (φ (N + 1)) :=
    (hN N le_rfl).trans (hN (N + 1) (by omega)).symm
  have hlt : φ N < φ (N + 1) := hφ_mono (Nat.lt_succ_self N)
  exact hlt.ne (recipSeq_injective heq)

private theorem not_separableSpace_ci : ¬ TopologicalSpace.SeparableSpace CocountableInterval := by
  intro hsep
  obtain ⟨D, hDc, hDd⟩ := hsep.exists_countable_dense
  have hDcl : IsClosed D := isClosed_of_countable hDc
  have hDuniv : D = Set.univ := by rw [← hDcl.closure_eq, hDd.closure_eq]
  exact uncountable_univ_ci (hDuniv ▸ hDc)

private theorem not_sigmaCompactSpace_ci : ¬ SigmaCompactSpace CocountableInterval := by
  intro hsc
  have hcov : (univ : Set CocountableInterval) = ⋃ n, compactCovering CocountableInterval n :=
    (iUnion_compactCovering CocountableInterval).symm
  have hc : (univ : Set CocountableInterval).Countable := by
    rw [hcov]
    exact countable_iUnion fun n ↦ (finite_of_isCompact (isCompact_compactCovering _ n)).countable
  exact uncountable_univ_ci hc

private theorem not_weaklyLocallyCompactSpace_ci :
    ¬ WeaklyLocallyCompactSpace CocountableInterval := by
  intro hwlc
  obtain ⟨K, hKc, hKmem⟩ := hwlc.exists_compact_mem_nhds pt0
  rw [mem_nhds_iff] at hKmem
  obtain ⟨U, hUK, hUo, h0U⟩ := hKmem
  exact uncountable_of_isOpen_nonempty hUo ⟨pt0, h0U⟩ ((finite_of_isCompact hKc).countable.mono hUK)

private theorem not_compactSpace_ci : ¬ CompactSpace CocountableInterval := fun h ↦
  uncountable_univ_ci (finite_of_isCompact h.isCompact_univ).countable

private theorem pt0_mem_closure_compl : pt0 ∈ closure ({pt0}ᶜ : Set CocountableInterval) := by
  rw [mem_closure_iff]
  intro U hUo h0U
  by_contra hnot
  have hsub : U ⊆ {pt0} := fun y hyU ↦ by
    by_contra hne
    exact hnot ⟨y, hyU, hne⟩
  exact uncountable_of_isOpen_nonempty hUo ⟨pt0, h0U⟩ ((countable_singleton pt0).mono hsub)

private theorem not_countablyTightSpace_ci : ¬ CountablyTightSpace CocountableInterval := by
  intro hct
  obtain ⟨C, hCsub, hCc, h0C⟩ := hct.out ({pt0}ᶜ) pt0 pt0_mem_closure_compl
  rw [(isClosed_of_countable hCc).closure_eq] at h0C
  exact hCsub h0C rfl

private theorem not_radialSpace_ci : ¬ RadialSpace CocountableInterval := by
  intro hrad
  obtain ⟨S, hSne, hlin, hwf, hSsub, htend⟩ :=
    hrad.out ({pt0}ᶜ) pt0 pt0_mem_closure_compl
  have hbound : ∀ n : ℕ, ∃ s : S, ∀ t : S, s ≤ t → t.val.val.val < 1 / ((n : ℝ) + 1) := by
    intro n
    let U : Set CocountableInterval := {y | y.val.val < 1 / ((n : ℝ) + 1)}
    have hUo : IsOpen U :=
      (continuous_subtypeVal.comp continuous_val).isOpen_preimage _ isOpen_Iio
    have h0U : pt0 ∈ U := by change (0 : ℝ) < 1 / ((n : ℝ) + 1); positivity
    have hev := htend.eventually (hUo.mem_nhds h0U)
    rw [Filter.eventually_atTop] at hev
    exact hev
  choose s hs using hbound
  let C : Set CocountableInterval := range (fun n : ℕ ↦ (s n).val)
  have hCc : C.Countable := countable_range _
  have h0C : pt0 ∉ C := by
    rintro ⟨n, hn⟩
    exact hSsub (s n).property hn
  have hev := htend.eventually ((isClosed_of_countable hCc).isOpen_compl.mem_nhds h0C)
  rw [Filter.eventually_atTop] at hev
  obtain ⟨t₀, ht₀⟩ := hev
  have hlt_all : ∀ n : ℕ, t₀.val.val.val < 1 / ((n : ℝ) + 1) := by
    intro n
    have hle : s n ≤ t₀ := by
      by_contra hnot
      have hts : t₀ ≤ s n := le_of_not_ge hnot
      exact ht₀ (s n) hts ⟨n, rfl⟩
    exact hs n t₀ hle
  have hle0 : t₀.val.val.val ≤ 0 := by
    by_contra hpos
    push Not at hpos
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / t₀.val.val.val)
    have h1 : 1 / ((n : ℝ) + 1) < t₀.val.val.val := by
      have h2 : 1 / t₀.val.val.val < (n : ℝ) + 1 := by linarith
      have h3 : 1 < ((n : ℝ) + 1) * t₀.val.val.val := (div_lt_iff₀ hpos).1 h2
      exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 1)).2 (by linarith)
    linarith [hlt_all n]
  have heq0 : t₀.val = pt0 := by
    cases t₀ with
    | mk x hx =>
      cases x with
      | mk v =>
        ext; exact le_antisymm hle0 v.property.1
  exact hSsub t₀.property heq0

end PseudocompactSubmetrizableSol

open PseudocompactSubmetrizableSol

/-- `TBE-OP-6999`: `CocountableInterval` is pseudocompact, submetrizable, and not completely
normal. -/
theorem tbe_op_6999 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6999 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7385`: `CocountableInterval` is pseudocompact, submetrizable, and not σ-locally
compact. -/
theorem tbe_op_7385 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7385 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    fun h ↦ not_sigmaCompactSpace_ci h.1⟩

/-- `TBE-OP-7725`: `CocountableInterval` is pseudocompact, submetrizable, and not second
countable. -/
theorem tbe_op_7725 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7725 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7832`: `CocountableInterval` is pseudocompact, submetrizable, and not
Fréchet–Urysohn. -/
theorem tbe_op_7832 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7832 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7837`: `CocountableInterval` is pseudocompact, submetrizable, and not first
countable. -/
theorem tbe_op_7837 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7837 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7908`: `CocountableInterval` is pseudocompact, submetrizable, and not Corson
compact. -/
theorem tbe_op_7908 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7908 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    fun h ↦ not_compactSpace_ci h.out.1⟩

/-- `TBE-OP-7910`: `CocountableInterval` is pseudocompact, submetrizable, and not dyadic. -/
theorem tbe_op_7910 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7910 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    fun h ↦ not_compactSpace_ci h.out.1⟩

/-- `TBE-OP-7953`: `CocountableInterval` is pseudocompact, submetrizable, and not radial. -/
theorem tbe_op_7953 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7953 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_radialSpace_ci⟩

/-- `TBE-OP-7954`: `CocountableInterval` is pseudocompact, submetrizable, and not sequential. -/
theorem tbe_op_7954 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7954 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_sequentialSpace_ci⟩

/-- `TBE-OP-7981`: `CocountableInterval` is pseudocompact, submetrizable, and not completely
regular. -/
theorem tbe_op_7981 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7981 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8000`: `CocountableInterval` is pseudocompact, submetrizable, and does not have a
σ-locally finite base. -/
theorem tbe_op_8000 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8000 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8001`: `CocountableInterval` is pseudocompact, submetrizable, and not hereditarily
separable. -/
theorem tbe_op_8001 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8001 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦ by
    have _ := h.out Set.univ
    have hsep : TopologicalSpace.IsSeparable (Set.univ : Set CocountableInterval) := by
      rw [← (Homeomorph.Set.univ CocountableInterval).surjective.range_eq]
      exact TopologicalSpace.isSeparable_range (Homeomorph.Set.univ CocountableInterval).continuous
    exact not_separableSpace_ci (TopologicalSpace.isSeparable_univ_iff.1 hsep)⟩

/-- `TBE-OP-8101`: `CocountableInterval` is pseudocompact, submetrizable, and not completely
metrizable. -/
theorem tbe_op_8101 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8101 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8107`: `CocountableInterval` is pseudocompact, submetrizable, and not sequentially
compact. -/
theorem tbe_op_8107 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8107 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_seqCompactSpace_ci⟩

/-- `TBE-OP-8139`: `CocountableInterval` is pseudocompact, submetrizable, and not regular. -/
theorem tbe_op_8139 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8139 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_regularSpace_ci⟩

/-- `TBE-OP-8156`: `CocountableInterval` is pseudocompact, submetrizable, and not separable. -/
theorem tbe_op_8156 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8156 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_separableSpace_ci⟩

/-- `TBE-OP-8240`: `CocountableInterval` is pseudocompact, submetrizable, and not weakly locally
compact. -/
theorem tbe_op_8240 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8240 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_weaklyLocallyCompactSpace_ci⟩

/-- `TBE-OP-8284`: `CocountableInterval` is pseudocompact, submetrizable, and does not have
countable tightness. -/
theorem tbe_op_8284 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8284 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_countablyTightSpace_ci⟩

/-- `TBE-OP-8313`: Disproved — every pseudocompact submetrizable space has cardinality at most
`𝔠 ≤ 2^𝔠`. -/
theorem tbe_op_8313 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8313 := by
  rintro ⟨X, _, hp, hs, hnot⟩
  have hle : #X ≤ 𝔠 := @PseudocompactSpace.card_le_continuum_of_submetrizable X _ hp hs
  exact hnot (hle.trans (Cardinal.cantor 𝔠).le)

/-- `TBE-OP-8323`: `CocountableInterval` is pseudocompact, submetrizable, and not semiregular. -/
theorem tbe_op_8323 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8323 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_semiregularSpace_ci⟩

/-- `TBE-OP-9427`: `CocountableInterval` is pseudocompact, submetrizable, and not σ-compact. -/
theorem tbe_op_9427 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9427 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_sigmaCompactSpace_ci⟩

end TopologyByExample.OpenProblems.Solutions

end

end _Consolidated_007
