/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaMinimalTransversals
public import TopologyByExample.Theorems.PfaFilterLimits

/-!
# Sequential compactness of compact subsets in bounded dimension

Minimal transversals turn a failure of sequential compactness in a compact
subspace into conditions for its inclusion. The proper forcing argument
for these conditions uses only compactness of the source and countable
tightness of the target. Either a countable cover by zero-dimensional
subspaces or the finite bound on disjoint point closures rules them out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter Cardinal

universe u

namespace TopologyByExample.PfaPseudoradial

open SetTheory CardinalCharacteristics

variable {X : Type u} [TopologicalSpace X]

private theorem compact_subsequence (hPFA : PFA) {K : Set X} (hk : IsCompact K)
    (avoid : ∀ C : Conditions.{u, u} (Subtype.val : K → X), Nonempty C.P → False) :
    IsSeqCompact K := by
  have := isCompact_iff_compactSpace.mp hk
  intro f hf
  by_contra! hn
  obtain ⟨C, hC⟩ := conditions_of_no_subsequence (fun n ↦ (⟨f n, hf n⟩ : K)) hPFA
    continuous_subtypeVal (fun x φ hφ ↦ hn x.val x.property φ hφ)
  exact avoid C hC

variable [CountablyTightSpace X]

/-- Under PFA and the continuum bound, compact subsets of countably tight
countable-dimensional spaces are sequentially compact. -/
theorem compact_subsequence_dimensional [h : CountableDimensionalSpace X]
    (hPFA : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (K : Set X) (hk : IsCompact K) :
    IsSeqCompact K := by
  have := isCompact_iff_compactSpace.mp hk
  refine compact_subsequence hPFA hk fun C hC ↦ ?_
  obtain ⟨A, hA, hA0⟩ := h.out
  obtain ⟨n, p₀, hp₀⟩ := C.exists_piece hA
  have := hA0 n
  exact C.false_of_piece hPFA hc continuous_subtypeVal hp₀

/-- Under PFA and the continuum bound, compact subsets of countably tight
finite-dimensional T₁ spaces are sequentially compact. -/
theorem compact_subsequence_finite [FiniteDimensionalSpace X] [T1Space X]
    (hPFA : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) (K : Set X) (hk : IsCompact K) :
    IsSeqCompact K := by
  have := isCompact_iff_compactSpace.mp hk
  refine compact_subsequence hPFA hk fun C hC ↦ ?_
  obtain ⟨F, hF, x, hx, hsep⟩ := C.simultaneous_limits hPFA hc continuous_subtypeVal
  have hi : Function.Injective x := by
    apply Function.Injective.of_lt_imp_ne
    intro i j hij
    obtain ⟨U, _, hu, hv⟩ := hsep i
    exact fun he ↦ hv j hij (he ▸ hu)
  have hd : Function.Injective (fun i ↦ ({x i} : Set X)) :=
    fun _ _ h ↦ hi (singleton_injective h)
  apply infinite_range_of_injective hd
  apply TailDimension.disjoint_finite (F := F)
  · rintro _ ⟨i, rfl⟩
    exact ⟨x i, hx i, isClosed_singleton.closure_eq.symm⟩
  · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hij
    exact disjoint_singleton.mpr fun h ↦ hij (congrArg singleton h)

end TopologyByExample.PfaPseudoradial
