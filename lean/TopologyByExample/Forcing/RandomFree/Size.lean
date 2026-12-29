/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Order
public import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.FiniteSubsets
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Size of the forcing under the continuum hypothesis

Every approximated relation is countable. Under CH there are at most
continuum many such relations and therefore at most continuum many
finite families of promises.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T θ : ZFSet.{u}}

/-- A bounded set of points and its slots form a countable set in the model. -/
theorem Sparse.countable (ht : Sparse V T) {d : ZFSet.{u}} (hd : Approximated V T d) :
    IsCountableIn V d := by
  obtain ⟨γ, hγ, hb⟩ := ht.bound d hd
  have hv := trans aleph1In_mem hγ
  refine isCountableIn_of_subset hd.1 (prod_mem hv omega_mem) ?_
    (isCountableIn_prod hv omega_mem (isCountableIn_of_mem_aleph1In hγ) isCountableIn_omega)
  intro z hz
  obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hd.2.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hb x hx n hn hz, hn⟩

/-- There are at most `ℵ₁` promises under CH. -/
theorem Sparse.size_promises (ht : Sparse V T) (hc : CHIn V) :
    HasInjectionIn V (promises V T) W := by
  have hw := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have ha := prod_mem hw hω
  have hr := relations_mem ht.mem
  have hf := finSubsetsIn_mem hw
  have hi := hasInjectionIn_refl hw
  have hωi := hasInjectionIn_of_subset hω (omega_subset_aleph1In (M := V))
  have hri : HasInjectionIn V (relations V T) W := by
    refine hasInjectionIn_trans hr (cntSubsetsIn_mem ha) hw (hasInjectionIn_of_subset hr ?_)
      (size_countable_subsets 0 hc ha (size_product 1 hw hω hi hωi))
    intro d hd
    have h := mem_relations.mp hd
    exact (mem_cntSubsetsIn ha).mpr ⟨h.1, h.2.1, ht.countable h⟩
  exact size_product 1 hr (prod_mem hf hω) hri (size_product 1 hf hω
    (hasInjectionIn_finSubsetsIn hw hw isCardinalIn_aleph1In omega_subset_aleph1In hi) hωi)

/-- At a CH stage the forcing can be represented on the first uncountable ordinal. -/
theorem Sparse.size (ht : Sparse V T) (hc : CHIn V) (hθ : θ ∈ W) :
    HasInjectionIn V (conditions V T θ) W := by
  have hw := aleph1In_mem (M := V)
  have hp := promises_mem ht.mem
  have hs := finSubsetsIn_mem hw
  have hf := finSubsetsIn_mem hp
  have h := conditions_mem ht.mem hθ
  refine hasInjectionIn_trans h (prod_mem hs hf) hw (hasInjectionIn_of_subset h ?_)
    (size_product 1 hs hf (hasInjectionIn_finSubsetsIn hw hw isCardinalIn_aleph1In
      omega_subset_aleph1In (hasInjectionIn_refl hw))
      (hasInjectionIn_finSubsetsIn hp hw isCardinalIn_aleph1In omega_subset_aleph1In
        (ht.size_promises hc)))
  intro z hz
  obtain ⟨s, hs, F, hf, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hs, hf⟩

end TopologyByExample.Forcing.RandomFree
