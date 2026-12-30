/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigma
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.CompactGDeltaBounds
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Cardinality of Lindelöf Σ-spaces

In a T₁ Lindelöf Σ-space, compact intersections of subfamilies of
the countable network cover the space. This transfers a bound on
the size of compact subspaces to a bound on the entire space. In
particular, Gδ points force size at most the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.LindelofSigma

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The cardinality of a T₁ Lindelöf Σ-space is bounded by the continuum times
any uniform bound on the cardinalities of its compact subsets. -/
theorem cardinality_of_compact_bound [T1Space X] (h : LindelofSigma X) {κ : Cardinal.{u}}
    (hb : ∀ K : Set X, IsCompact K → #K ≤ κ) : #X ≤ 𝔠 * κ := by
  obtain ⟨N, hn, h⟩ := h
  let meet (A : Set N) : Set X := ⋂ V ∈ A, V.val
  let C := {K ∈ range meet | IsCompact K}
  have hcover : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨K, hx, hk, href⟩ := h x
    refine mem_sUnion.mpr ⟨K, ⟨⟨{V | K ⊆ V.val}, ?_⟩, hk⟩, hx⟩
    refine Subset.antisymm ?_ (subset_iInter₂ fun V hv ↦ hv)
    intro y hy
    by_contra hny
    have hs : K ⊆ ({y}ᶜ : Set X) := fun z hz hzy ↦ hny ((show z = y from hzy) ▸ hz)
    obtain ⟨V, hv, hkv, hvy⟩ := href _ (isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr hs)
    exact hvy (mem_iInter₂.mp hy ⟨V, hv⟩ hkv) rfl
  have hc : #C ≤ 𝔠 := by
    calc
      #C ≤ #(range meet) := mk_le_mk_of_subset fun _ hK ↦ hK.1
      _ ≤ #(Set N) := mk_range_le
      _ = 2 ^ #N := mk_set
      _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero (le_aleph0_iff_set_countable.mpr hn)
      _ = 𝔠 := two_power_aleph0
  rw [← mk_univ, ← hcover]
  exact (mk_sUnion_le C).trans (mul_le_mul' hc (ciSup_le' fun K ↦ hb _ K.property.2))

/-- Every Lindelöf Σ-space with Gδ points has size at most the continuum. -/
theorem cardinality_of_gdeltaPoints (hg : ∀ x : X, IsGδ ({x} : Set X))
    (h : LindelofSigma X) : #X ≤ 𝔠 := by
  have : T1Space X := t1Space_of_gdeltaPoints hg
  rw [← continuum_mul_self]
  apply h.cardinality_of_compact_bound
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  exact CompactGDelta.cardinal_le
    (gdeltaPoints_of_injective continuous_subtypeVal Subtype.val_injective hg)

end TopologyByExample.LindelofSigma
