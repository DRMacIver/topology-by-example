/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTarget.Basic
public import TopologyByExample.Forcing.FreeQSet.Basic
import TopologyByExample.Forcing.FreeQSet.Separation
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Separation on the reference branch

If requests agree on coincident nodes, the trace of the union on the
reference branch consists exactly of the positive requests there. Apply
the separation forcing to this union and read the resulting closed sets
in the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitTarget

open TransitiveModel Orbit OrbitTree

variable {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U]
  {b C z S N H R e ξ : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

/-- Old labels are still distinct reals. -/
theorem labels {M : Set ZFSet.{u}} [TransitiveModel M] (hm : M ⊆ V)
    (hi : IsInjection N (cantorRealsIn M) z) : IsInjection N (cantorRealsIn V) z :=
  isInjection_of_subset hi fun _ hx ↦
    let ⟨hv, hf⟩ := mem_cantorRealsIn.mp hx
    mem_cantorRealsIn.mpr ⟨hm hv, hf⟩

private theorem base_node (hn : ∀ g ∈ Γ, ∀ ξ ∈ W, node (add b g) ξ ∈ N)
    (hξ : ξ ∈ W) : node b ξ ∈ N := by
  have h := hn ∅ (empty_mem_finSubsetsIn (aleph1In_mem (M := V))) ξ hξ
  rwa [add_empty] at h

/-- The union has the correct trace on the nodes of the unshifted branch. -/
theorem mem_target (hi : IsInjection N (cantorRealsIn V) z)
    (hn : ∀ g ∈ Γ, ∀ ξ ∈ W, node (add b g) ξ ∈ N)
    (ha : ∀ g ∈ Γ, g ⊆ C → ∀ ξ ∈ W, node (add b g) ξ = node b ξ →
      (ZFSet.pair ξ ξ ∈ apply S g ↔ ZFSet.pair ξ ξ ∈ apply S ∅))
    (hξ : ξ ∈ W) :
    apply z (node b ξ) ∈ target V b C z S ↔ ZFSet.pair ξ ξ ∈ apply S ∅ := by
  have hv := base_node hn hξ
  rw [target, ZFSet.mem_sep, and_iff_right (apply_mem_ran_of_isFunc hi.1 hv)]
  constructor
  · rintro ⟨g, hg, hgc, η, hη, he, hh⟩
    have h := hi.apply_inj (hn g hg η hη) hv he.symm
    have hηξ : η = ξ := (ZFSet.pair_inj.mp h).1
    subst η
    exact (ha g hg hgc ξ hξ h).mp hh
  intro hh
  exact ⟨∅, empty_mem_finSubsetsIn (aleph1In_mem (M := V)), ZFSet.empty_subset _, ξ, hξ,
    by rw [add_empty], hh⟩

/-- A generic set for the shared promise order realises the prescribed trace. -/
theorem trace (hi : IsInjection N (cantorRealsIn V) z)
    (hn : ∀ g ∈ Γ, ∀ ξ ∈ W, node (add b g) ξ ∈ N)
    (ha : ∀ g ∈ Γ, g ⊆ C → ∀ ξ ∈ W, node (add b g) ξ = node b ξ →
      (ZFSet.pair ξ ξ ∈ apply S g ↔ ZFSet.pair ξ ξ ∈ apply S ∅))
    (ht : target V b C z S ∈ V)
    (he : e ∈ V) (hp : FreeQSet.Copy V (target V b C z S) R e)
    (hv : V ⊆ U) (hm : H ∈ U) (hf : Hechler.IsGenericSet V W R H) :
    ∃ ℱ ∈ U, IsCountableIn U ℱ ∧ ∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ apply S ∅ ↔
      ∃ T ∈ ℱ, InTreeBody (apply z (node b ξ)) T := by
  have hs : target V b C z S ⊆ cantorRealsIn V :=
    fun _ hx ↦ ran_subset_of_isFunc hi.1 (target_subset hx)
  obtain ⟨ℱ, hℱ, hc, h⟩ := hp.closedSets he ht hs hv hm hf.sub hf.zero hf.dir fun D hd hD ↦
    hf.meets _ hd fun i hi ↦ by
      obtain ⟨j, hj, -, hji⟩ := hD i hi
      exact ⟨j, hj, hji⟩
  exact ⟨_, hℱ, hc, fun ξ hξ ↦ (mem_target hi hn ha hξ).symm.trans
    (h _ (apply_mem_codomain hi.1 (base_node hn hξ)))⟩

end TopologyByExample.Forcing.OrbitTarget
