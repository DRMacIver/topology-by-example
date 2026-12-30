/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.DiscreteTrace
public import TopologyByExample.Spaces.SmallFedorchuk
import TopologyByExample.Theorems.HereditaryCovering
import TopologyByExample.Theorems.CompactClosedTree

/-!
# An anticompact countably compact subspace with dense isolated points

Inside Fedorchuk's compactum choose a small subspace with the same
Stone–Čech compactification as the closure of a discrete seed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open OrdinalCombinatorics

/-- Every subspace of the small Fedorchuk space is separable. -/
theorem small_hereditarilySeparable (d : Diamond) :
    HereditarilySeparableSpace (SmallFedorchuk.Space d) :=
  HereditarilySeparableSpace.subtype _

namespace DenseFedorchuk

variable (d : Diamond)

/-- A countably compact trace in the diamond compactum. -/
theorem exists_space :
    ∃ S : Set (Fedorchuk.Space d), S.Infinite ∧ #S ≤ 𝔠 ∧ CountablyCompactSpace S ∧
      DenseIsolatedPoints S ∧ UltranormalSpace S ∧
      ∃ e : StoneCech S ≃ₜ closure S, ∀ x : S, (e (stoneCechUnit x)).val = x.val := by
  have : Infinite (Fedorchuk.Space d) := not_finite_iff_infinite.mp (Fedorchuk.not_finite d)
  have := Fedorchuk.countablyTightSpace d
  obtain ⟨S, hi, hc, hcc, hd, hu, he⟩ := exists_discrete_trace (X := Fedorchuk.Space d)
  exact ⟨S, hi, hc, hcc, hd, hu inferInstance, he⟩

/-- The chosen subspace as a subset of Fedorchuk's compactum. -/
def carrier : Set (Fedorchuk.Space d) := (exists_space d).choose

/-- A countably compact subspace with dense isolated points. -/
abbrev Space := ↥(carrier d)

/-- The trace contains the infinite discrete seed. -/
instance : Infinite (Space d) := (exists_space d).choose_spec.1.to_subtype

/-- The cluster-point choices give countable compactness. -/
theorem countablyCompact : CountablyCompactSpace (Space d) :=
  (exists_space d).choose_spec.2.2.1

/-- The discrete seed remains dense and its points are isolated. -/
theorem denseIsolated : DenseIsolatedPoints (Space d) :=
  (exists_space d).choose_spec.2.2.2.1

/-- Clopen separators are obtained in the ambient compactum. -/
theorem ultranormal : UltranormalSpace (Space d) :=
  (exists_space d).choose_spec.2.2.2.2.1

/-- The ambient closure realizes the Stone–Čech compactification. -/
theorem compactification :
    ∃ e : StoneCech (Space d) ≃ₜ closure (carrier d),
      ∀ x : Space d, (e (stoneCechUnit x)).val = x.val :=
  (exists_space d).choose_spec.2.2.2.2.2

/-- Complete normality passes to subspaces. -/
theorem completelyNormal : CompletelyNormalSpace (Space d) :=
  IsInducing.subtypeVal.completelyNormalSpace

/-- Hereditary separability passes to subspaces. -/
theorem hereditarilySeparable : HereditarilySeparableSpace (Space d) :=
  HereditarilySeparableSpace.subtype _

private theorem card_le : #(Space d) ≤ ℵ₁ :=
  (exists_space d).choose_spec.2.1.trans_eq (Diamond.continuum_hypothesis d)

/-- There is no room for an infinite compact set without a convergent sequence. -/
theorem anticompact : AnticompactSpace (Space d) := by
  have h : ¬ HasNontrivialConvergentSequence (Space d) := by
    rintro ⟨⟨f, x, hf, ht⟩⟩
    exact Fedorchuk.not_hasNontrivialConvergentSequence
      ⟨⟨Subtype.val ∘ f, x.val, Subtype.val_injective.comp hf,
        (continuous_subtypeVal.tendsto x).comp ht⟩⟩
  exact ⟨fun _ ↦ ClosedTree.finite_of_isCompact ((card_le d).trans_lt (cantor _)) h⟩

/-- The trace cannot be countable, since then it would be compact. -/
theorem cardinality : #(Space d) = ℵ₁ := by
  refine (card_le d).eq_of_not_lt ?_
  intro hl
  have : Countable (Space d) := mk_le_aleph0_iff.mp
    (Order.le_of_lt_succ (by simpa using hl))
  have := countablyCompact d
  have : CompactSpace (Space d) := LindelofSpace.compactSpace
  exact infinite_univ ((anticompact d).finite_of_isCompact _ isCompact_univ)

end DenseFedorchuk

end TopologyByExample.Independence
