/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Secure

/-!
# The second countable height

Bound all antichains deciding a protection colour simultaneously.
The possible current conditions lie in the first countable submodel,
and entries lie in the union of the two submodels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Table

variable (D : Table V) {p q t a b z f u x y d g v r i : ZFSet.{u}}

variable {K L h Y Z θ γ : ZFSet.{u}}

/-- A protected cone can be restricted further without changing the colour. -/
theorem secure_mono (ht : D.Secure K L h Z Y p x t) (hty : t ⊆ y) :
    D.Secure K L h Z Y p x y := by
  rcases ht with h | ⟨b, hb, u, hu, f, hf, a, ha, he, hl, z, hz, h⟩
  · exact .inl h
  exact .inr ⟨b, hb, u, hu, f, hf, a, ha, he, hl, z, hz,
    fun r hr hyr ↦ h r hr fun _ hx ↦ hyr (hty hx)⟩

namespace Supply

variable {D} (H : D.Supply θ K L h Z Y)

include H

/-- The predicate of a protected entry on a cone is internal. -/
theorem secure_def : Definable3 V (D.Secure K L h Z Y) := by
  have hk := H.limits.iso.left.1
  have hl := H.limits.iso.right.1
  have hh := H.limits.iso.map_mem
  have hu := union_mem hk hl
  have hy := H.mem
  have hz := H.limits.mem
  have hx := D.points
  have hs := D.toScheme.sets_mem
  have ht := D.tree
  have hv := D.supports
  have hf := D.families_mem
  have hg := D.data
  have hm := D.tests
  have he : Definable2 V (Entry L h) := by unfold Entry; zfdef
  have ha : Definable3 V Avoid := by unfold Avoid; zfdef
  have hle : Definable2 V D.toScheme.Legal := by unfold Scheme.Legal; zfdef
  unfold Secure Colour Permits ticket Scheme.promise
  zfdef [he, ha, hle]

/-- Choose one height for every possible stage of the run. -/
theorem uniform :
    ∃ γ ∈ aleph1In V, ∀ p ∈ side D.forcing K, ∀ x ∈ both h p, ∀ t ∈ D.T,
      γ ⊆ dom t → D.Secure K L h Z Y p x t := by
  have C := H.limits
  have hk := C.iso.left
  have hl := C.iso.right
  have hL := hl.1
  have hh := C.iso.map_mem
  have hb := union_mem hk.1 hl.1
  have hc := isCountableIn_union hk.1 hl.1 hk.2.1 hl.2.1
  have hs := C.frame.side_mem
  have hsc := isCountableIn_of_subset hs hk.1 (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hk.2.1
  let I := ZFSet.sep (fun i ↦ ∃ p ∈ side D.forcing K, ∃ x ∈ K ∪ L,
    i = ZFSet.pair p x ∧ Entry L h x p) (ZFSet.prod (side D.forcing K) (K ∪ L))
  have hi : I ∈ V := by
    have he : Definable2 V (Entry L h) := by unfold Entry; zfdef
    exact sep_mem_of_definable (by zfdef [he]) (prod_mem hs hb)
  have hic := isCountableIn_of_subset hi (prod_mem hs hb) ZFSet.sep_subset
    (isCountableIn_prod hs hb hsc hc)
  let R (i t : ZFSet.{u}) := ∃ p ∈ side D.forcing K, ∃ x ∈ K ∪ L,
    i = ZFSet.pair p x ∧ D.Secure K L h Z Y p x t
  have hr : Definable2 V R := by unfold R; zfdef [H.secure_def]
  have hm (i) (_ : i ∈ I) (s) (_ : s ∈ D.T) (t) (_ : t ∈ D.T) (hst : s ⊆ t) :
      R i s → R i t := by
    rintro ⟨p, hp, x, hx, rfl, ht⟩
    exact ⟨_, hp, _, hx, rfl, D.secure_mono ht hst⟩
  have hd (i) (hi : i ∈ I) (t) (ht : t ∈ D.T) : ∃ y ∈ D.T, t ⊆ y ∧ R i y := by
    obtain ⟨-, p, hp, x, hx, rfl, he⟩ := ZFSet.mem_sep.mp hi
    have hxp : x ∈ both h p := by
      apply ZFSet.mem_union.mpr
      rcases he with he | ⟨v, -, hv, he⟩
      · exact .inl he
      exact .inr ((C.iso.pair_mem_iff.mp hv).2.symm ▸ he)
    obtain ⟨y, hy, hty, hr⟩ := H.dense hp hxp ht
    exact ⟨_, hy, hty, _, hp, _, hx, rfl, hr⟩
  obtain ⟨γ, hγ, huni⟩ := common_level D.tree H.souslin hi hic hr hm hd
  refine ⟨γ, hγ, fun p hp x hx t ht hγt ↦ ?_⟩
  have hk := (ZFSet.mem_inter.mp hp).1
  have hx' := C.frame.within hp hx
  have he : Entry L h x p := (ZFSet.mem_union.mp hx).imp_right fun h ↦
    ⟨_, C.iso.image hk, C.iso.pair_mem hk, h⟩
  have hj : ZFSet.pair p x ∈ I := ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hx'⟩, _, hp, _, hx', rfl, he⟩
  obtain ⟨q, -, y, -, hxy, hs⟩ := huni _ hj _ ht hγt
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxy
  exact hs

end Supply

end Table

end TopologyByExample.Forcing.TreePromises
