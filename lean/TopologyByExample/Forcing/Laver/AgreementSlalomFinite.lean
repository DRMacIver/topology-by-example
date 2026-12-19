/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementThinRealise
public import Mathlib.Data.Set.Finite.Powerset

/-!
# Finite lists descend to the ground model

For a list contained in a finite ordinal, any witness to the
width bound yields a ground-model witness, even if the original list
and the injection were given in an extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.AgreementSlalom

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {k b a : ZFSet.{u}}

/-- Possible lists when the next generic entry is `k` and the width
bound is `b`. -/
def lists (M : Set ZFSet.{u}) [TransitiveModel M] (k b : ZFSet.{u}) : Set ZFSet.{u} :=
  {a | a ∈ powersetIn M ZFSet.omega ∧ a ⊆ insert k k ∧ HasInjectionIn M a b}

/-- The family of possible lists is externally finite. -/
theorem finite_lists (hk : k ∈ ZFSet.omega) : (lists M k b).Finite := by
  have hf : Set.Finite {x | x ∈ insert k k} := by
    obtain ⟨n, he⟩ := mem_omega_iff.mp (ZFSet.omega_succ hk)
    rw [he]
    refine ((Set.finite_lt_nat n).image zfNat).subset ?_
    intro x hx
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
    exact ⟨i, zfNat_mem_iff.mp hx, rfl⟩
  let f (a : ZFSet.{u}) := {x | x ∈ a}
  refine hf.powerset.of_injOn (f := f) ?_ ?_
  · intro a ha
    exact Set.mem_powerset (fun _ hx ↦ ha.2.1 hx)
  exact fun _ _ _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he)

/-- Lists bounded by `k` and of width at most `b` descend from any
model containing a witnessing injection into the finite ordinal `b`. -/
theorem mem_lists {N : Set ZFSet.{u}} (hk : k ∈ ZFSet.omega)
    (hb : b ∈ ZFSet.omega) (ha : a ⊆ insert k k) (hi : HasInjectionIn N a b) :
    a ∈ lists M k b := by
  obtain ⟨f, -, hf⟩ := hi
  have hw : a ⊆ ZFSet.omega := fun _ hx ↦
    isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hk) (ha hx)
  have hm : {x | x ∈ a} ⊆ M := fun _ hx ↦ trans omega_mem (hw hx)
  obtain ⟨c, hc, he, hcb⟩ := AgreementThin.realise_bounded hm hb fun _ _ hd ↦
    ⟨apply f, fun _ hx ↦ apply_mem_codomain hf.1 (hd hx),
      fun _ hx _ hy h ↦ hf.apply_inj (hd hx) (hd hy) h⟩
  have hca : c = a := ZFSet.ext he
  subst c
  exact ⟨(mem_powersetIn omega_mem).mpr ⟨hc, hw⟩, ha, hcb⟩

end TopologyByExample.Forcing.AgreementSlalom
