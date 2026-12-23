/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitTraces
public import TopologyByExample.Forcing.CaptureWideModels.Requests
public import TopologyByExample.Forcing.CaptureIteration.Size
public import TopologyByExample.Forcing.CaptureFrame.Localization
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Wide prefix CH preservation and localization helpers

We provide the wide (`wide := true`) counterparts of the key preservation
lemmas from `CaptureModels/Present.lean`:

1. `wide_prefix_ch`: every proper prefix `J : C.Iter f j` (`j ∈ aleph2In M.carrier`)
   of a wide iteration with `HasCCC M.carrier J.poset` preserves `CHIn`.
2. `wide_localizes_of_lists`: given a ground countable family of ground lists
   `L_i` (from countably many induced-generic models `N_i(x)` as in
   `extensions.md` lines 108–118) covering every `t ∈ tuples V X m`, their
   union forms a single ground list in `M.carrier` (via countable closure /
   `FixedCounts`).
3. `wide_requests_card_aleph1`: confirms that the combined wide request domain
   `requestsWide V` has size at most `ℵ₁` in every `ω₁`-preserving extension.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureIteration
open CaptureIteration.Plan CreatureQSet

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] {G : Set ZFSet.{u}}
  {C : Plan M.carrier true} {f j X : ZFSet.{u}}

/-- Every proper prefix of a wide iteration with the countable chain condition
preserves the continuum hypothesis (`CHIn`). -/
theorem wide_prefix_ch (J : C.Iter f j) (hc : HasCCC M.carrier J.poset)
    (hch : CHIn M.carrier) (hj : j ∈ aleph2In M.carrier) (hg : IsGeneric J.poset G) :
    CHIn (M.extend _ hg).carrier := by
  have h := b3_ch_ccc_powerset_omega_bound M _ hc aleph1In_mem omega_subset_aleph1In
    (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hch) (C.size_stage hch hj) hg
  change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
  rwa [ccc_aleph1In_eq _ _ hc hg]

/-- In any extension preserving `FixedCounts M V`, the countable union of a
ground-indexed countable family of ground lists stays inside `M`, providing
the final step of wide localization (`extensions.md` lines 108–118). -/
theorem wide_union_of_lists {I A : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u}}
    (hfix : FixedCounts M.carrier V)
    (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier I)
    (hA : A ∈ M.carrier)
    (hL_def : Definable2 V fun i y ↦ y = L i)
    (hL_mem : ∀ i ∈ I, L i ∈ V)
    (hL_sub : ∀ i ∈ I, L i ⊆ A)
    (hL_cnt : ∀ i ∈ I, IsCountableIn V (L i)) :
    ∃ U ∈ M.carrier, U ⊆ A ∧ IsCountableIn M.carrier U ∧
      ∀ i ∈ I, L i ⊆ U := by
  obtain ⟨e, heM, heFunc, heDef⟩ := exists_selector_of_definable (hfix.sub hI)
    (powersetIn_mem (hfix.sub hA)) (P := fun i y ↦ y = L i) hL_def
    fun i hi ↦ ⟨L i, (mem_powersetIn (hfix.sub hA)).mpr ⟨hL_mem i hi, hL_sub i hi⟩, rfl⟩
  let U := ZFSet.sUnion (ran e)
  have hUmV : U ∈ V := sUnion_mem (ran_mem heM)
  have hUsub : U ⊆ A := by
    intro x hx
    obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    have hiI := (ZFSet.pair_mem_prod.mp (heFunc.1 hi)).1
    have hyeq : y = L i := by
      rw [← apply_eq_of_mem (isFunction_of_isFunc heFunc) hi]; exact heDef i hiI
    exact hL_sub i hiI (hyeq ▸ hxy)
  have hUcV : IsCountableIn V U :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem heM)
      (countable_range (hfix.sub hI) (hfix.up hIc) heM heFunc)
      fun y hy ↦ by
        obtain ⟨i, hi⟩ := mem_ran.mp hy
        have hiI := (ZFSet.pair_mem_prod.mp (heFunc.1 hi)).1
        have hyeq : y = L i := by
          rw [← apply_eq_of_mem (isFunction_of_isFunc heFunc) hi]; exact heDef i hiI
        exact hyeq ▸ hL_cnt i hiI
  have hUm : U ∈ M.carrier := hfix.old A hA U hUmV hUsub hUcV
  refine ⟨U, hUm, hUsub, hfix.down hUm hUcV, fun i hi x hx ↦ ?_⟩
  exact ZFSet.mem_sUnion.mpr ⟨L i, mem_ran.mpr ⟨i, heDef i hi ▸ graph heFunc hi⟩, hx⟩

/-- Wide request domain cardinality is bounded by `ℵ₁` in every transitive
extension (no extra hypotheses needed). -/
theorem wide_requests_card_aleph1 :
    HasInjectionIn V (requestsWide V) (aleph1In V) :=
  requestsWide_small

end TopologyByExample.Forcing.CaptureWideModels
