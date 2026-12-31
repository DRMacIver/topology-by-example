/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Family
public import TopologyByExample.Forcing.FreeQSet.Common
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Blockers avoiding the shared rows

The ground model supplies a numbering of the low indices. It numbers the corresponding
rows in both extensions. A finite blocker avoiding these rows can be chosen in both
models and hence cannot contain a high row private to one of them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {O I U U' j : ZFSet.{u}}

private def numbering (I F j : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x n ↦ ∃ i ∈ I, ZFSet.pair i x ∈ F ∧ ZFSet.pair i n ∈ j)
    (ran F) ZFSet.omega

private theorem numbering_mem {F : ZFSet.{u}} (hi : I ∈ V) (hf : F ∈ V) (hj : j ∈ V) :
    numbering I F j ∈ V :=
  pairSep_mem (by zfdef) (ran_mem hf) omega_mem

private theorem numbering_inj {F X : ZFSet.{u}} (hf : IsInjection I X F)
    (hj : IsInjection I ZFSet.omega j) :
    IsInjection (ran F) ZFSet.omega (numbering I F j) := by
  refine ⟨⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩, fun x _ y _ n _ hx hy ↦ ?_⟩
  · obtain ⟨x, hx, n, hn, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
  · obtain ⟨i, hi⟩ := mem_ran.mp hx
    have h := (ZFSet.pair_mem_prod.mp (hf.1.1 hi)).1
    refine ⟨apply j i, pair_mem_pairSep.mpr ⟨hx, apply_mem_codomain hj.1 h, i, h, hi,
      pair_apply_mem_of_isFunc hj.1 h⟩, fun n hn ↦ ?_⟩
    obtain ⟨-, -, k, -, hk, hk'⟩ := pair_mem_pairSep.mp hn
    obtain rfl := hf.eq_of_pair_mem hk hi
    exact (apply_eq_of_mem (isFunction_of_isFunc hj.1) hk').symm
  obtain ⟨-, -, i, -, hix, hin⟩ := pair_mem_pairSep.mp hx
  obtain ⟨-, -, k, -, hky, hkn⟩ := pair_mem_pairSep.mp hy
  obtain rfl := hj.eq_of_pair_mem hin hkn
  exact (isFunction_of_isFunc hf.1).2 _ _ _ hix hky

private theorem shared (hi : I ∈ V) (hi' : I ∈ W) (hs : I ⊆ O)
    (hj : j ∈ V) (hj' : j ∈ W) (hc : IsInjection I ZFSet.omega j)
    (hu : U ∈ V) (hu' : U' ∈ W) (hf : IsInjection O (cantorRealsIn V) U)
    (hf' : IsInjection O (cantorRealsIn W) U')
    (h : ∀ i ∈ I, apply U i = apply U' i) :
    ∃ Z ∈ V, Z ∈ W ∧ (∀ i ∈ I, apply U i ∈ Z) ∧
      ∃ e ∈ V, e ∈ W ∧ IsInjection Z ZFSet.omega e := by
  have hr := isFunc_restrict_of_subset hf.1 hs
  have he : restrict U I = restrict U' I := by
    apply isFunc_ext hr (isFunc_restrict_of_subset hf'.1 hs)
    intro i hi
    rw [apply_restrict (isFunction_of_isFunc hf.1) (dom_eq_of_isFunc hf.1 ▸ hs hi) hi,
      apply_restrict (isFunction_of_isFunc hf'.1) (dom_eq_of_isFunc hf'.1 ▸ hs hi) hi, h i hi]
  have hm := restrict_mem hu hi
  have hm' : restrict U I ∈ W := he.symm ▸ restrict_mem hu' hi'
  refine ⟨_, ran_mem hm, ran_mem hm', fun i h ↦ ?_,
    _, numbering_mem hi hm hj, numbering_mem hi' hm' hj', numbering_inj ⟨hr, ?_⟩ hc⟩
  · exact mem_ran.mpr ⟨i, pair_mem_restrict.mpr ⟨pair_apply_mem_of_isFunc hf.1 (hs h), h⟩⟩
  exact fun _ _ _ _ _ _ h₁ h₂ ↦ hf.eq_of_pair_mem (pair_mem_restrict.mp h₁).1
    (pair_mem_restrict.mp h₂).1

/-- A finite list of promises outside `Z` respecting the stem `a` and blocking
every stem of `D`. -/
@[expose] def Blocked (V : Set ZFSet.{u}) [TransitiveModel V] (Z D a : ZFSet.{u}) : Prop :=
  ∃ E ∈ sepB V (cantorRealsIn V \ Z), NoConflict a E ∧ ∀ d ∈ D, ¬ NoConflict d E

/-- An obstruction avoiding all shared rows can be replaced by one avoiding every
row of the first family. -/
theorem blocked_shared {D a : ZFSet.{u}} (hd : D ∈ V) (hd' : D ∈ W)
    (hD : D ⊆ sepA V) (ha : a ∈ sepA V)
    (hi : I ∈ V) (hi' : I ∈ W) (hs : I ⊆ O)
    (hj : j ∈ V) (hj' : j ∈ W) (hc : IsInjection I ZFSet.omega j)
    (hu : U ∈ V) (hu' : U' ∈ W) (hf : IsInjection O (cantorRealsIn V) U)
    (hf' : IsInjection O (cantorRealsIn W) U') (h : ∀ i ∈ I, apply U i = apply U' i)
    (hout : ∀ i ∈ O, i ∉ I → apply U i ∉ W)
    (hb : ∀ Z ∈ V, IsCountableIn V Z → Blocked V Z D a) :
    Blocked V (ran U) D a := by
  obtain ⟨Z, hz, hz', hlow, e, he, he', hinj⟩ := shared hi hi' hs hj hj' hc hu hu' hf hf' h
  obtain ⟨E, hE, he₁, he₂⟩ := hb Z hz ⟨e, he, hinj⟩
  have hY := sdiff_mem cantorRealsIn_mem hz
  obtain ⟨hsub, hfin⟩ := (mem_finSubsetsIn_iff (prod_mem omega_mem hY)).mp hE
  obtain ⟨F, hv, hw, ha', hD'⟩ := common hD hd hd' ha hz hz' he he' hinj hfin
    (fun p hp ↦ by
      obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hsub hp)
      obtain ⟨hx, hnz⟩ := ZFSet.mem_sdiff.mp hx
      exact ⟨n, hn, x, (mem_cantorRealsIn.mp hx).2, hnz, rfl⟩) he₁ he₂
  obtain ⟨hs, hfin'⟩ := (mem_finSubsetsIn_iff (prod_mem omega_mem hY)).mp hv
  have hfw := trans (sepB_mem (sdiff_mem cantorRealsIn_mem hz')) hw
  refine ⟨F, (mem_finSubsetsIn_iff
    (prod_mem omega_mem (sdiff_mem cantorRealsIn_mem (ran_mem hu)))).mpr
      ⟨fun p hp ↦ ?_, hfin'⟩, ha', hD'⟩
  obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
  obtain ⟨hx, hnz⟩ := ZFSet.mem_sdiff.mp hx
  refine ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_sdiff.mpr ⟨hx, fun hx' ↦ ?_⟩⟩
  obtain ⟨i, hi⟩ := mem_ran.mp hx'
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hf.1) hi
  exact hout i (ZFSet.pair_mem_prod.mp (hf.1.1 hi)).1 (fun h ↦ hnz (hlow i h))
    (trans (ran_mem hfw) (mem_ran.mpr ⟨n, hp⟩))

end TopologyByExample.Forcing.FreeQSet
