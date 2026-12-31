/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Translation
public import TopologyByExample.Forcing.FilledTowers.Coding
import TopologyByExample.Forcing.Cardinals.CountableSubsets
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closure of the tower promises under a change of branch

Renaming the conditions leaves a countable name countable. Preservation of
supports ensures the new name still belongs to each stage where the original
promise was required to be available.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Tower MixedTower

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A C T g ν ζ L : ZFSet.{u}}
  {u : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

theorem name_iff : ν ∈ names V ↔
    ν ∈ V ∧ ν ⊆ ZFSet.prod ZFSet.omega (fsDomain V (aleph2In V)) ∧ IsCountableIn V ν :=
  mem_cntSubsetsIn (prod_mem omega_mem (fsDomain_mem aleph2In_mem))

theorem finite_translate (f : ZFSet.{u}) (hl : {x | x ∈ L}.Finite) :
    {y | y ∈ translate f L}.Finite := by
  have hp := hl.preimage (f := fun z : ZFSet.{u} × ZFSet.{u} ↦ ZFSet.pair z.1 z.2)
    fun _ _ _ _ he ↦ Prod.ext (ZFSet.pair_inj.mp he).1 (ZFSet.pair_inj.mp he).2
  refine (hp.image fun z ↦ ZFSet.pair z.1 (rename f z.2)).subset fun y hy ↦ ?_
  obtain ⟨ζ, ν, hx, rfl⟩ := mem_translate.mp hy
  exact ⟨(ζ, ν), hx, rfl⟩

namespace Shifts

variable (hs : Shifts V A C u)
include hs

theorem rename_mem (hg : g ∈ finSubsetsIn V (aleph1In V)) (hn : ν ∈ names V) :
    rename (apply A g) ν ∈ names V := by
  obtain ⟨hv, hsub, hc⟩ := name_iff.mp hn
  have hf := apply_mem hs.mem (mem_of_mem_finSubsetsIn aleph1In_mem hg)
  have hp := fsDomain_mem (aleph2In_mem (M := V))
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  let R (y z : ZFSet.{u}) := ∃ i ∈ ZFSet.omega.{u}, ∃ t ∈ fsDomain V (aleph2In V),
    z = ZFSet.pair i t ∧ y = ZFSet.pair i (apply (apply A g) t)
  have hR : Definable2 V R := by unfold R; zfdef
  have hz : ∀ y ∈ rename (apply A g) ν, ∃ z ∈ ν, R y z := by
    intro y hy
    obtain ⟨i, t, hx, rfl⟩ := mem_rename.mp hy
    obtain ⟨hi, ht⟩ := ZFSet.pair_mem_prod.mp (hsub hx)
    exact ⟨_, hx, i, hi, t, ht, rfl, rfl⟩
  have hm : rename (apply A g) ν ⊆ ZFSet.prod ZFSet.omega (fsDomain V (aleph2In V)) := by
    intro y hy
    obtain ⟨_, -, i, hi, t, ht, -, rfl⟩ := hz y hy
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hs.point g hg t ht⟩
  have ha : rename (apply A g) ν ∈ V := by
    have he : rename (apply A g) ν = ZFSet.sep (fun y ↦ ∃ z ∈ ν, R y z)
        (ZFSet.prod ZFSet.omega (fsDomain V (aleph2In V))) := by
      refine ZFSet.ext fun y ↦ Iff.trans ?_ ZFSet.mem_sep.symm
      refine ⟨fun hy ↦ ⟨hm hy, hz y hy⟩, ?_⟩
      rintro ⟨-, z, hx, i, -, t, -, rfl, rfl⟩
      exact mem_rename.mpr ⟨i, t, hx, rfl⟩
    exact he ▸ sep_mem_of_definable (by zfdef [hR]) (prod_mem hw hp)
  refine name_iff.mpr ⟨ha, hm, SouslinPair.countable_of_relation ha hv hc hR hz ?_⟩
  rintro _ - _ - _ - ⟨i, -, t, -, rfl, rfl⟩ ⟨i', -, t', -, he, rfl⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rfl

theorem rename_at (hg : g ∈ finSubsetsIn V (aleph1In V)) (h : At V T ζ ν) :
    At V T ζ (rename (apply A g) ν) := by
  intro γ hγ hζ y hy
  obtain ⟨i, t, hx, rfl⟩ := mem_rename.mp hy
  obtain ⟨i', hi, t', ht, he, hb⟩ := h γ hγ hζ _ hx
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hu := hs.point g hg t ht
  refine ⟨i, hi, _, hu, rfl, fun z hz ↦ ?_⟩
  obtain ⟨β, -, a, ha, rfl⟩ := ZFSet.mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hu).2.1 hz)
  have hd : β ∈ dom t := (hs.support g hg t ht) ▸ mem_dom.mpr ⟨a, hz⟩
  obtain ⟨b, htb⟩ := mem_dom.mp hd
  obtain ⟨β', hβ, b', -, he⟩ := hb _ htb
  exact ⟨β, (ZFSet.pair_inj.mp he).1 ▸ hβ, a, ha, rfl⟩

theorem translate_mem (hT : T ∈ V) (hg : g ∈ finSubsetsIn V (aleph1In V))
    (hl : L ∈ finSubsetsIn V (promises V T)) :
    translate (apply A g) L ∈ finSubsetsIn V (promises V T) := by
  obtain ⟨hsub, hfin⟩ := (mem_finSubsetsIn_iff (promises_mem hT)).mp hl
  refine mem_finSubsetsIn_of_finite (promises_mem hT) (finite_translate _ hfin) fun y hy ↦ ?_
  obtain ⟨ζ, ν, hx, rfl⟩ := mem_translate.mp hy
  obtain ⟨hζ, hn, ha⟩ := pair_mem_promises.mp (hsub hx)
  exact pair_mem_promises.mpr ⟨hζ, hs.rename_mem hg hn, hs.rename_at hg ha⟩

end Shifts

end TopologyByExample.Forcing.OrbitTower
