/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.Cardinals.RealPairs
import TopologyByExample.Forcing.Cardinals.CountableGeneration

/-!
# Closure of sets admitting real codes in ZF

Binary products, binary unions and countable powers of such sets
still admit real codes. No well-order of the reals is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {A B : ZFSet.{u}}

theorem small_of_countable (ha : A ∈ M) (hc : IsCountableIn M A) : Small M A :=
  hasInjectionIn_trans ha omega_mem (powersetIn_mem omega_mem) hc
    (hasInjectionIn_self_powersetIn omega_mem)

theorem Small.of_injection (h : Small M B) (ha : A ∈ M) (hb : B ∈ M)
    (hi : HasInjectionIn M A B) : Small M A :=
  hasInjectionIn_trans ha hb (powersetIn_mem omega_mem) hi h

theorem Small.of_subset (h : Small M B) (ha : A ∈ M) (hb : B ∈ M) (hs : A ⊆ B) :
    Small M A := h.of_injection ha hb (hasInjectionIn_of_subset ha hs)

theorem Small.prod (h : Small M A) (h' : Small M B) (ha : A ∈ M) (hb : B ∈ M) :
    Small M (ZFSet.prod A B) := by
  have hr := powersetIn_mem (omega_mem (M := M))
  exact hasInjectionIn_trans (prod_mem ha hb) (prod_mem hr hr) hr
    (hasInjectionIn_prod_map ha hb hr hr h h') hasInjectionIn_real_square

theorem Small.union (h : Small M A) (h' : Small M B) (ha : A ∈ M) (hb : B ∈ M) :
    Small M (A ∪ B) := by
  have hw := omega_mem (M := M)
  have hr := powersetIn_mem hw
  have hs : Small M ZFSet.omega := hasInjectionIn_self_powersetIn hw
  exact (hs.prod (hasInjectionIn_refl hr) hw hr).of_injection (union_mem ha hb) (prod_mem hw hr)
    (hasInjectionIn_union_tags ha hb hr h h')

theorem Small.sequences (h : Small M A) (ha : A ∈ M) :
    Small M (funsIn M ZFSet.omega A) := by
  have hw := omega_mem (M := M)
  have hR := powersetIn_mem hw
  have hp := prod_mem hw hw
  have hc := isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  exact hasInjectionIn_trans (funsIn_mem hw ha) (funsIn_mem hw hR) hR
    (hasInjectionIn_funsIn_of_codomain hw ha hR h)
    (hasInjectionIn_trans (funsIn_mem hw hR) (powersetIn_mem hp) hR
      (hasInjectionIn_funsIn_powersetIn hw hw)
      (hasInjectionIn_powersetIn_of_hasInjectionIn hp hw hc))

end TopologyByExample.Forcing.Internal
