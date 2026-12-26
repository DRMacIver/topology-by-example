/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Schedule.Bound
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Cardinal bounds for the scheduling domain and its codes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C : Plan V}
variable {i j k f p q r A B T E X Y F Z d e w y z t a b : ZFSet.{u}}

open CapturePatterns CaptureEvents
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- A scheduling domain small enough for all its codes to be repeated cofinally. -/
structure Room (C : Plan V) (T : ZFSet.{u}) : Prop where
  mem : T ∈ V
  small : HasInjectionIn V T (aleph1In V)
  size : HasInjectionIn V (C.catalog T) (aleph2In V)

/-- Reduce the estimate to a power of the second uncountable cardinal. -/
theorem catalog_size (C : Plan V) (hκ : C.κ = aleph2In V) (hCH : CHIn V)
    (hT : T ∈ V) (hX : X ∈ V) (hTX : HasInjectionIn V T X)
    (hp : HasInjectionIn V (funsIn V X (aleph2In V)) (aleph2In V)) :
    HasInjectionIn V (C.catalog T) (aleph2In V) := by
  have hm := C.pool_mem C.sys.coords
  have hs : HasInjectionIn V (C.pool C.κ) (aleph2In V) := by
    rw [hκ]
    exact C.size_full hCH
  have hc := size_countable_subsets 1 hCH hm hs
  exact hasInjectionIn_trans (C.catalog_mem hT) (funsIn_mem hT aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain hT (ctbl_mem hm) aleph2In_mem hc)
    (hasInjectionIn_trans (funsIn_mem hT aleph2In_mem) (funsIn_mem hX aleph2In_mem)
      aleph2In_mem (hasInjectionIn_funsIn_of_domain_inj hT hX aleph2In_mem
        (omega_subset_alephNatIn 2 ZFSet.omega_zero) hTX) hp)

/-- CH suffices for a countable scheduling domain. -/
theorem countable_room (C : Plan V) (hκ : C.κ = aleph2In V) (hCH : CHIn V)
    (hT : T ∈ V) (ht : IsCountableIn V T) : C.Room T :=
  ⟨hT, small_of_countable hT ht, C.catalog_size hκ hCH hT omega_mem ht
    (hasInjectionIn_funsIn_omega_alephNat_of_ch hCH 1)⟩

/-- With the next power fixed as well we can schedule subsets of a larger domain. -/
theorem uncountable_room (C : Plan V) (hκ : C.κ = aleph2In V) (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (hT : T ∈ V) (ht : HasInjectionIn V T (aleph1In V)) : C.Room T :=
  ⟨hT, ht, C.catalog_size hκ hCH hT aleph1In_mem ht
    (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hp)⟩

/-- Every function on the natural numbers is a subset of this domain. -/
def speeds : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega

/-- The domain for function names belongs to every model. -/
theorem speeds_mem : speeds ∈ V := prod_mem omega_mem omega_mem

/-- Only countably many pairs of natural numbers are needed. -/
theorem speeds_countable : IsCountableIn V speeds := by
  have hi : HasInjectionIn V ZFSet.omega ZFSet.omega :=
    hasInjectionIn_of_subset omega_mem fun _ h ↦ h
  exact size_product 0 omega_mem omega_mem hi hi

/-- An enlarged domain for both functions and subsets of the family of graphs. -/
def requests (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} := speeds ∪ aleph1In V

/-- This domain still has size at most the first uncountable cardinal. -/
theorem requests_small : HasInjectionIn V (requests V) (aleph1In V) :=
  hasInjectionIn_union_aleph1 speeds_mem aleph1In_mem
    (small_of_countable speeds_mem speeds_countable)
    (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h)

/-- The enlarged domain includes the domain for function names. -/
theorem speeds_subset : speeds ⊆ requests V := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

/-- The enlarged domain includes the index set of the graphs. -/
theorem indices_subset : aleph1In V ⊆ requests V := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

end Plan

end TopologyByExample.Forcing.CaptureIteration
