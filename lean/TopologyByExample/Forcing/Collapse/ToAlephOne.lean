/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Poset.Superset
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Preservation.PartialFunctions

/-!
# Collapsing a set to `ω₁`

We define the poset of countable partial functions from `ω₁` to a set `B`, ordered by reverse
inclusion. It is countably closed, and for every `y ∈ B` the conditions with `y` in their range are
dense. Hence `B` has size at most `ℵ₁` in the generic extension.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {B p q y : ZFSet.{u}}

/-- The `σ`-closed forcing poset `Col(ω₁, B)` of countable partial functions `ω₁^M ⇀ B`, ordered
by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def collOmega1Poset (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) (hBM : B ∈ M) : ForcingPoset M :=
  supersetPoset (cntPartialFunsIn_mem aleph1In_mem hBM)
    (empty_mem_cntPartialFunsIn aleph1In_mem hBM) fun _ _ ↦ ZFSet.empty_subset _

theorem mem_collOmega1Poset_P (hBM : B ∈ M) :
    p ∈ (collOmega1Poset M B hBM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (aleph1In M) B ∧ IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn aleph1In_mem hBM

theorem collOmega1Poset_le_iff (hBM : B ∈ M) :
    (collOmega1Poset M B hBM).Le p q ↔
      p ∈ (collOmega1Poset M B hBM).P ∧ q ∈ (collOmega1Poset M B hBM).P ∧ q ⊆ p :=
  supersetPoset_le

/-- `collOmega1Poset M B hBM` is `σ`-closed in `M` (hence proper). -/
theorem collOmega1Poset_isSigmaClosed (hBM : B ∈ M) : IsSigmaClosed M (collOmega1Poset M B hBM) :=
  (ClosedBelow.of_partial_functions omega_mem isCardinalIn_omega subset_rfl
    (mem_collOmega1Poset_P hBM) (collOmega1Poset_le_iff hBM)).sigma omega_mem_aleph1In

/-- Every condition of `collOmega1Poset M B hBM` has an extension with the value `y ∈ B`. -/
theorem collOmega1Poset_exists_value (hBM : B ∈ M) (hyB : y ∈ B)
    (hp : p ∈ (collOmega1Poset M B hBM).P) :
    ∃ q, (collOmega1Poset M B hBM).Le q p ∧ ∃ α ∈ aleph1In M, ZFSet.pair α y ∈ q := by
  obtain ⟨hpM, hps, hpf, hpc⟩ := (mem_collOmega1Poset_P hBM).mp hp
  obtain ⟨α, hα, hαp⟩ : ∃ α ∈ aleph1In M, α ∉ dom p := by
    by_contra! hno
    exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem (dom_mem hpM)
      (hasInjectionIn_of_subset aleph1In_mem hno) hpc)
  have hαM := trans aleph1In_mem hα
  refine ⟨insert (ZFSet.pair α y) p, (collOmega1Poset_le_iff hBM).mpr
    ⟨(mem_collOmega1Poset_P hBM).mpr ⟨insert_mem (pair_mem hαM (trans hBM hyB)) hpM, fun z hz ↦ ?_,
      isFunction_insert_pair hpf hαp, dom_insert_pair ▸ isCountableIn_insert hαM (dom_mem hpM) hpc⟩,
      hp, fun _ ↦ ZFSet.mem_insert_of_mem _⟩, α, hα, ZFSet.mem_insert _ _⟩
  obtain rfl | hz := ZFSet.mem_insert_iff.mp hz
  exacts [ZFSet.pair_mem_prod.mpr ⟨hα, hyB⟩, hps hz]

/-- For every `y ∈ B`, the set of conditions in `collOmega1Poset M B hBM` containing `y` in their
range is in `M` and dense. -/
theorem collOmega1Poset_dense_ran (hBM : B ∈ M) (hyB : y ∈ B) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α y ∈ p)
      (collOmega1Poset M B hBM).P
    D ∈ M ∧ (collOmega1Poset M B hBM).IsDense D := by
  have h1 := aleph1In_mem (M := M)
  have hy := trans hBM hyB
  refine ⟨sep_mem_of_definable (by zfdef) (collOmega1Poset M B hBM).P_mem, fun p hp ↦ ?_⟩
  obtain ⟨q, hq, h⟩ := collOmega1Poset_exists_value hBM hyB hp
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hq.mem_left, h⟩, hq⟩

/-- In the generic extension by `collOmega1Poset M B hBM`, the set `B` has size at most `ℵ₁`. -/
theorem collOmega1Poset_hasInjectionIn (M : CTM.{u}) (hBM : B ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (collOmega1Poset M.carrier B hBM) G) :
    HasInjectionIn (M.extend _ hG).carrier B (aleph1In M.carrier) :=
  hasInjectionIn_of_generic_function M aleph1In_mem hBM
    (fun _ hp ↦ ((mem_collOmega1Poset_P hBM).mp hp).2.2.1)
    (fun h ↦ ((collOmega1Poset_le_iff hBM).mp h).2.2)
    (fun _ hp _ ha ↦ collOmega1Poset_exists_value hBM ha hp) hG

end TopologyByExample.Forcing
