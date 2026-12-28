/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FenceFanProperties
public import TopologyByExample.Theorems.SigmaDiscreteBase
import TopologyByExample.Theorems.BasisMultiplicityDiscrete
import TopologyByExample.Theorems.BasisMultiplicityProducts
import all TopologyByExample.Spaces.FenceFanProperties

/-!
# Discrete families in the fan of fences

At each height the vertex singletons and the edge stars give two
discrete families. One row of edges already contains a closed
discrete copy of the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Spaces.FenceFan

open Space BasisMultiplicity

private theorem discrete_range (n : ℕ) (f : Set ℝ → Set Space)
    (hs : ∀ a, f a ⊆ edgeStar a n) :
    Limited .neighbourhood .one (range f) := by
  intro x
  obtain ⟨U, hu, a, h⟩ := local_arm n x
  refine ⟨U, hu, ?_⟩
  change {V ∈ range f | (V ∩ U).Nonempty}.Subsingleton
  rintro _ ⟨⟨b, rfl⟩, y, hy, hy'⟩ _ ⟨⟨c, rfl⟩, z, hz, hz'⟩
  exact congrArg f ((h b y (hs b hy) hy').trans (h c z (hs c hz) hz').symm)

/-- Separate the two kinds of arm neighbourhoods and the apex neighbourhoods. -/
theorem sigmaDiscreteBase : SigmaDiscreteBase Space := by
  let B : ℕ ⊕ ℕ ⊕ ℕ → Set (Set Space) :=
    Sum.elim (fun n ↦ {tail n}) (Sum.elim
      (fun n ↦ range fun a ↦ {vertex a n}) (fun n ↦ range fun a ↦ edgeStar a n))
  obtain ⟨s, hs⟩ := exists_surjective_nat (ℕ ⊕ ℕ ⊕ ℕ)
  refine sigmaDiscrete.mpr (HasBase.reindex (ι := ℕ ⊕ ℕ ⊕ ℕ) ⟨B, ?_, ?_⟩ hs)
  · convert basis using 1
    ext U
    constructor
    · intro h
      obtain ⟨n | n | n, hu⟩ := mem_iUnion.mp h
      · exact mem_iUnion.mpr ⟨n, .inl hu⟩
      · obtain ⟨a, rfl⟩ := hu
        exact mem_iUnion.mpr ⟨n, .inr ⟨a, .inl rfl⟩⟩
      · obtain ⟨a, rfl⟩ := hu
        exact mem_iUnion.mpr ⟨n, .inr ⟨a, .inr rfl⟩⟩
    intro h
    obtain ⟨n, rfl | ⟨a, rfl | rfl⟩⟩ := mem_iUnion.mp h
    · exact mem_iUnion.mpr ⟨.inl n, rfl⟩
    · exact mem_iUnion.mpr ⟨.inr (.inl n), ⟨a, rfl⟩⟩
    · exact mem_iUnion.mpr ⟨.inr (.inr n), ⟨a, rfl⟩⟩
  rintro (n | n | n)
  · exact fun _ ↦ ⟨univ, Filter.univ_mem, subsingleton_singleton.anti fun _ h ↦ h.1⟩
  · exact discrete_range n (fun a ↦ {vertex a n})
      fun _ ↦ singleton_subset_iff.mpr (.inr (mem_insert _ _))
  exact discrete_range n (fun a ↦ edgeStar a n) fun _ ↦ Subset.rfl

/-- Height-zero edges on singleton-labelled arms form a closed discrete continuum. -/
theorem closedDiscreteContinuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨hc, hd⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr (row_no_accPt 0)
  have hi : Function.Injective (fun a : ℝ ↦ edge {a} 0) := by
    intro a b h
    simpa using h
  refine ⟨row 0, hc, hd, ?_⟩
  rw [row, mk_range_eq _ hi, mk_real]

end TopologyByExample.Spaces.FenceFan
