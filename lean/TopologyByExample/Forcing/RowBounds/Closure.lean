/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Lists
import TopologyByExample.Forcing.Cardinals.CountableSubsets
import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# A row closed under countable sets of labels

Each input consisting of a natural number and a finite set of labels determines
a countable set of further labels. Intersecting a countable elementary submodel
with `ω₂` gives a set closed under all these requirements. The repetition of
each sequence cofinally often lets us choose a row listing this set whose index
lies above it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Some row lists a set containing the base and closed under all the countable
sections of `R` indexed by its finite subsets, while omitting its own index. -/
theorem closed_index {e : ZFSet.{u}} (h : ExactIn V (aleph2In V) e)
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (hR : Definable2 V R)
    (hc : ∀ t ∈ ZFSet.prod ZFSet.omega (finSubsetsIn V (aleph2In V)),
      IsCountableIn V (ZFSet.sep (R t) (aleph2In V))) :
    ∃ i ∈ aleph2In V, ∃ M ∈ V, M ⊆ aleph2In V ∧ ZFSet.omega ⊆ M ∧ i ∉ M ∧
      (∀ s, s ∈ M ↔ ∃ j ∈ ZFSet.omega, apply e (ZFSet.pair i j) = s) ∧
      ∀ n ∈ ZFSet.omega, ∀ A ∈ finSubsetsIn V M, ∀ s ∈ aleph2In V,
        R (ZFSet.pair n A) s → s ∈ M := by
  let κ := aleph2In V
  let D := ZFSet.prod ZFSet.omega (finSubsetsIn V κ)
  let T := ZFSet.pairSep R D κ
  have hκ : κ ∈ V := aleph2In_mem
  have hT : T ∈ V := pairSep_mem hR (prod_mem omega_mem (finSubsetsIn_mem hκ)) hκ
  obtain ⟨θ, K, hK, hparams⟩ :=
    PPointLimit.exists_model (upair_mem hκ hT) (isCountableIn_upair hκ hT)
  have hκK : κ ∈ K := hparams (ZFSet.mem_insert _ _)
  have hTK : T ∈ K := hparams (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  have hωK := hK.countable_subset (hK.omega_mem hκK) isCountableIn_omega
  let M := K ∩ κ
  have hM : M ∈ V := inter_mem hK.elem.1 hκ
  have hMK : M ⊆ K := fun _ hx ↦ (ZFSet.mem_inter.mp hx).1
  have hMκ : M ⊆ κ := fun _ hx ↦ (ZFSet.mem_inter.mp hx).2
  have hωM : ZFSet.omega ⊆ M := fun _ hn ↦
    ZFSet.mem_inter.mpr ⟨hωK hn, omega_subset_alephNatIn 2 hn⟩
  have hcnt := isCountableIn_of_subset hM hK.elem.1 hMK hK.elem.2.1
  obtain ⟨hreg, hωκ⟩ := isRegularCardinalIn_alephNatIn (M := V) 1
  obtain ⟨β, hβ, hb⟩ := exists_bound_lt_of_regular hκ hreg hωκ hM hMκ ⟨_, hωκ, hcnt⟩
  obtain ⟨u, hu, hru⟩ := exists_funsIn_ran_eq_of_isCountableIn hM hκ hMκ hcnt
    (hωM ZFSet.omega_zero)
  obtain ⟨i, hi, hβi, he⟩ := h u hu β hβ
  refine ⟨i, hi, M, hM, hMκ, hωM, fun him ↦ ZFSet.mem_asymm hβi (hb i him), ?_, ?_⟩
  · intro s
    have hf := ((mem_funsIn omega_mem hκ).mp hu).2
    have hr := mem_ran_iff (y := s) (isFunction_of_isFunc hf)
    rw [hru, dom_eq_of_isFunc hf] at hr
    exact hr.trans ⟨fun ⟨j, hj, hsj⟩ ↦ ⟨j, hj, (he j hj).trans hsj.symm⟩,
      fun ⟨j, hj, hjs⟩ ↦ ⟨j, hj, hjs.symm.trans (he j hj)⟩⟩
  intro n hn A hA s hs hrs
  obtain ⟨hAV, hAM, hfin⟩ := (mem_finSubsetsIn hM).mp hA
  have hAK : A ∈ K := hK.finite_mem hκK hfin.finite fun _ hx ↦ hMK (hAM hx)
  let t := ZFSet.pair n A
  have ht : t ∈ D := ZFSet.pair_mem_prod.mpr ⟨hn, (mem_finSubsetsIn hκ).mpr
    ⟨hAV, fun _ hx ↦ hMκ (hAM hx), hfin⟩⟩
  have htK : t ∈ K := hK.pair (hωK hn) hAK
  have hsec := hK.section_mem hκK hTK htK
  have heq : ZFSet.sep (fun y ↦ ZFSet.pair t y ∈ T) κ = ZFSet.sep (R t) κ := by
    ext y
    rw [ZFSet.mem_sep, ZFSet.mem_sep, pair_mem_pairSep]
    exact ⟨fun hy ↦ ⟨hy.1, hy.2.2.2⟩, fun hy ↦ ⟨hy.1, ht, hy⟩⟩
  rw [heq] at hsec
  exact ZFSet.mem_inter.mpr ⟨hK.countable_subset hsec (hc t ht) (ZFSet.mem_sep.mpr ⟨hs, hrs⟩), hs⟩

end TopologyByExample.Forcing.RowBounds
