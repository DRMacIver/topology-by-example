/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Small families of reals as index sets

Given a fixed enumeration of a set by `ω₁`, in any extension with the same
`ω₁` each new countable subset is included in an old countable subset. No
covering theorem for the whole extension is necessary.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X b c : ZFSet.{u}}

/-- Some set of reals has cardinality the first uncountable cardinal. -/
theorem exists_index (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ X ∈ V, X ⊆ realsIn V ∧ HasBijectionIn V (aleph1In V) X := by
  obtain ⟨e, he, hi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn
    (realsIn_mem (V := V)) not_isCountableIn_powersetIn_omega
  have hr := (isFunction_of_isFunc hi.1).isFunc_dom_ran
  rw [dom_eq_of_isFunc hi.1] at hr
  refine ⟨_, ran_mem he, ran_subset_of_isFunc hi.1, e, he,
    isInjection_of_apply_inj hr (fun _ hx _ hy ↦ hi.apply_inj hx hy), hr, fun y hy ↦ ?_⟩
  obtain ⟨x, h⟩ := mem_ran.mp hy
  exact ⟨x, (ZFSet.pair_mem_prod.mp (hr.1 h)).1, h⟩

/-- A countable subset of `b` extends to a countable subset in the smaller model. -/
theorem exists_old_countable (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V)
    (hi : HasBijectionIn V (aleph1In V) X) (hb : b ∈ V) (hs : b ⊆ X)
    (hc : c ∈ W) (hcs : c ⊆ b) (hcc : IsCountableIn W c) :
    ∃ d ∈ V, c ⊆ d ∧ d ⊆ b ∧ IsCountableIn V d := by
  obtain ⟨e, he, -, h⟩ := hi
  have heW := hVW he
  obtain ⟨α, hα, ha⟩ := exists_countable_bound hc hcc
    (R := fun x i ↦ ZFSet.pair i x ∈ e) (by zfdef) fun x hx ↦ by
      rw [h1]
      exact h.2 _ (hs (hcs hx))
  rw [h1] at hα
  have hαV := trans aleph1In_mem hα
  have hr := restrict_mem he hαV
  have hd := inter_mem hb (ran_mem hr)
  refine ⟨_, hd, fun x hx ↦ ?_, fun _ hx ↦ (ZFSet.mem_inter.mp hx).1,
    isCountableIn_of_subset hd (ran_mem hr) (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2)
      (isCountableIn_ran hαV (isCountableIn_of_mem_aleph1In hα) hr
        (isFunc_restrict_of_subset h.1 (isOrdinal_aleph1In.isTransitive _ hα)))⟩
  obtain ⟨i, hi, hy⟩ := ha x hx
  exact ZFSet.mem_inter.mpr ⟨hcs hx, mem_ran.mpr ⟨i, pair_mem_restrict.mpr ⟨hy, hi⟩⟩⟩

end TopologyByExample.Forcing.ThinSets
