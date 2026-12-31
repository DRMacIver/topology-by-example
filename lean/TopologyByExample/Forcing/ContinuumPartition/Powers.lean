/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Order
public import TopologyByExample.Forcing.ContinuumPartition.WeakCompact
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Powers below the weakly compact cardinal after forcing

A forcing of size at most κ with the κ-chain condition has at most κ
antichains. A name for a subset of α below κ takes at most one antichain
per coordinate. These arguments use only the cardinal arithmetic of
the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ A B : ZFSet.{u}}

namespace IsWeaklyCompactIn

theorem functions_of_bound (w : IsWeaklyCompactIn M κ) (ha : A ∈ κ) (hb : B ∈ M)
    (h : HasInjectionIn M B κ) : HasInjectionIn M (funsIn M A B) κ :=
  have hm := trans w.mem ha
  hasInjectionIn_trans (funsIn_mem hm hb) (funsIn_mem hm w.mem) w.mem
    (hasInjectionIn_funsIn_of_codomain hm hb w.mem h) (w.functions ha)

theorem small_subsets (w : IsWeaklyCompactIn M κ) (ha : A ∈ M) (hb : B ∈ M)
    (hi : HasInjectionIn M B κ) (hsub : ∀ a ∈ A, a ⊆ B)
    (h : ∀ a ∈ A, ∃ μ ∈ κ, HasInjectionIn M a μ) : HasInjectionIn M A κ := by
  have hd : Definable2 M (fun μ a ↦ HasInjectionIn M a μ) := by
    zfdef [definable_hasInjectionIn (V := M)]
  refine hasInjectionIn_of_cover w.mem w.regular.1 w.regular.2.1 ha w.mem
    (hasInjectionIn_refl w.mem) hd h fun μ hμ ↦ ?_
  have hμM := trans w.mem hμ
  have hS : ZFSet.sep (fun a ↦ HasInjectionIn M a μ) A ∈ M :=
    sep_mem_of_definable (by zfdef [definable_hasInjectionIn (V := M)]) ha
  have hX := insert_mem hb hb
  exact hasInjectionIn_trans hS (funsIn_mem hμM hX) w.mem
    (hasInjectionIn_subsets_funsIn hS hb hμM (fun a ha ↦ hsub a (mem_sep.mp ha).1)
      (fun _ ha ↦ (mem_sep.mp ha).2))
    (w.functions_of_bound hμ hX (hasInjectionIn_insert_of_infinite w.mem
      (hasInjectionIn_of_subset omega_mem w.regular.2.1) hb hb hi))

theorem antichains (w : IsWeaklyCompactIn M κ) {P : ForcingPoset M}
    (hc : HasKappaCC M P κ) (hp : HasInjectionIn M P.P κ) :
    HasInjectionIn M (antichainsIn M P) κ :=
  w.small_subsets (antichainsIn_mem P) P.P_mem hp
    (fun _ ha ↦ ((mem_antichainsIn P).mp ha).2.1)
    (fun a ha ↦ hc a ((mem_antichainsIn P).mp ha).1 ((mem_antichainsIn P).mp ha).2)

/-- The upper bound on all the smaller powersets in the extension. -/
theorem extension_powers {V : CTM.{u}} (w : IsWeaklyCompactIn V.carrier κ)
    {P : ForcingPoset V.carrier} (hc : HasKappaCC V.carrier P κ)
    (hp : HasInjectionIn V.carrier P.P κ) {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    (ha : A ∈ κ) :
    HasInjectionIn (V.extend P hg).carrier (powersetIn (V.extend P hg).carrier A) κ := by
  have hm := trans w.mem ha
  have hv : V.carrier ⊆ (V.extend P hg).carrier := subset_genericExtension P hg.one_mem
  exact hasInjectionIn_trans (powersetIn_mem (hv hm)) (hv (funsIn_mem hm (antichainsIn_mem P)))
    (hv w.mem) (ccc_powersetIn_injects_funsIn_antichains V P hg hm)
    ((w.functions_of_bound ha (antichainsIn_mem P) (w.antichains hc hp)).in_larger_model hv)

end IsWeaklyCompactIn

/-- The size bound for the Cohen pseudo-product. -/
theorem CohenPseudoProduct.size (w : IsWeaklyCompactIn M κ) :
    HasInjectionIn M (CohenPseudoProduct.poset w.mem).P κ := by
  open CohenPseudoProduct in
  exact Reflection.countable_partials_size w.mem w.regular.1 w.regular.2.1
    (w.functions w.uncountable) w.mem words_mem (hasInjectionIn_refl w.mem)
    (hasInjectionIn_trans words_mem omega_mem w.mem words_countable
      (hasInjectionIn_of_subset omega_mem w.regular.2.1))

end TopologyByExample.Forcing
