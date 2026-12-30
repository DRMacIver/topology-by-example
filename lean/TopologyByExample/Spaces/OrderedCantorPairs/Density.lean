/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedCantorPairs.LargeOpen
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.Subspaces.Traces

/-!
# Countable subsets of the layer are nowhere dense

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

universe u v

namespace Layer

variable {I : Type u} {K : Type v} [TopologicalSpace K] {d : K} {P : Set K}

/-- For a dense layer of a power of a separable factor, disjoint
nonempty open families are countable. -/
theorem ccc [Uncountable I] [SeparableSpace K] (hp : P.Nonempty) :
    ∀ S : Set (Set (layer I d P)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  refine Subspaces.ccc_dense IsEmbedding.subtypeVal ?_ (ccc_pi_of_separable (Y := fun _ ↦ K))
  change Dense (range (Subtype.val : layer I d P → (I → K)))
  rw [Subtype.range_coe]
  exact (changes I d P).dense (nonempty d hp)

variable [Uncountable I] [T1Space K] [Nontrivial K]

/-- Every countable set of tuples is fixed at the base point outside
a countable set of coordinates. Its closure obeys the same restrictions. -/
theorem nowhere_countable {D : Set (layer I d P)} (hd : D.Countable) : IsNowhereDense D := by
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨F, hf⟩ := directions (mem_interior_iff_mem_nhds.mp hx)
  obtain ⟨i, hi⟩ := fresh (F.finite_toSet.countable.union
    (hd.biUnion fun y _ ↦ (show (support d y.val).Countable from y.property.1)))
  let g := fun y : layer I d P ↦ y.val i
  have hg : Continuous g := (continuous_apply i).comp continuous_subtypeVal
  have he : D ⊆ g ⁻¹' {d} := by
    intro y hy
    by_contra hn
    exact hi (Or.inr (mem_iUnion₂.mpr ⟨y, hy, hn⟩))
  obtain ⟨a, ha⟩ := exists_ne d
  have hm : g (line x i a) = d := closure_minimal he (isClosed_singleton.preimage hg)
    (hf i (fun hm ↦ hi (Or.inl hm)) a)
  exact ha ((line_apply x i a).symm.trans hm)

/-- There is no countable dense set. -/
theorem not_separable (d : K) (hp : P.Nonempty) : ¬SeparableSpace (layer I d P) := by
  rintro ⟨D, hc, hd⟩
  have he : interior (closure D) = ∅ := nowhere_countable hc
  rw [hd.closure_eq, interior_univ] at he
  obtain ⟨x, hx⟩ := nonempty (I := I) d hp
  exact (show (univ : Set (layer I d P)).Nonempty from ⟨⟨x, hx⟩, trivial⟩).ne_empty he

/-- Removing any countable subset still leaves an entire copy of
the factor, ruling out a countable dispersion set for connected factors. -/
theorem not_dispersion [PreconnectedSpace K] (d : K) (hp : P.Nonempty) :
    ¬HasCountableDispersionSet (layer I d P) := by
  intro h
  obtain ⟨D, hc, hd⟩ := h.exists_set
  obtain ⟨x, hx⟩ : ∃ x, x ∉ closure D := by
    by_contra! hn
    exact not_separable d hp (show SeparableSpace (layer I d P) from ⟨D, hc, hn⟩)
  obtain ⟨f, g, hf, -, hgf, hsub⟩ := retract (isClosed_closure.isOpen_compl.mem_nhds hx)
  have hs := hd _ (hsub.trans (compl_subset_compl.mpr subset_closure)) (isPreconnected_range hf)
  obtain ⟨a, b, hab⟩ := exists_pair_ne K
  exact hab (hgf.injective (hs (mem_range_self a) (mem_range_self b)))

end Layer

end TopologyByExample.OrderedCantorPairs
