/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Closure
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# A height bound for the changes fixing a finite set of promises

At a tower stage the names in a condition use only countably many previous
conditions in total. Thus a single height witnesses that all the required
singleton flips fix all these conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Tower MixedTower

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A C T g h L β ξ : ZFSet.{u}}
  {u : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}

/-- Conditions appearing in any of the names in the promises. -/
@[expose] def used (L : ZFSet.{u}) : ZFSet.{u} := ran (ZFSet.sUnion (ran L))

theorem mem_used {p : ZFSet.{u}} :
    p ∈ used L ↔ ∃ ζ ν i, ZFSet.pair ζ ν ∈ L ∧ ZFSet.pair i p ∈ ν := by
  rw [used, mem_ran]
  constructor
  · rintro ⟨i, hi⟩
    obtain ⟨ν, hν, hp⟩ := ZFSet.mem_sUnion.mp hi
    obtain ⟨ζ, hx⟩ := mem_ran.mp hν
    exact ⟨ζ, ν, i, hx, hp⟩
  rintro ⟨ζ, ν, i, hx, hp⟩
  exact ⟨i, ZFSet.mem_sUnion.mpr ⟨ν, mem_ran.mpr ⟨ζ, hx⟩, hp⟩⟩

/-- Every late singleton flip at this stage fixes all conditions used by the promises. -/
@[expose] def Clear (A C β ξ L : ZFSet.{u}) : Prop :=
  ∀ δ ∈ apply C β, ξ ∈ δ → ∀ p ∈ used L, apply (apply A {δ}) p = p

theorem used_countable (hT : T ∈ V) (hl : L ∈ finSubsetsIn V (promises V T)) :
    used L ∈ V ∧ IsCountableIn V (used L) := by
  obtain ⟨hv, hsub, hf⟩ := (mem_finSubsetsIn (promises_mem hT)).mp hl
  have hc := isCountableIn_ran_of_isCountableIn hv (isCountableIn_of_isFiniteIn hv hf)
  have hm := sUnion_mem (ran_mem hv)
  refine ⟨ran_mem hm, isCountableIn_ran_of_isCountableIn hm
    (isCountableIn_sUnion_of_isCountableIn (ran_mem hv) hc ?_)⟩
  intro ν hn
  obtain ⟨ζ, hx⟩ := mem_ran.mp hn
  exact (name_iff.mp (pair_mem_promises.mp (hsub hx)).2.1).2.2

theorem Shifts.exists_clear (hs : Shifts V A C u) (hT : T ∈ V) (ht : T ⊆ aleph2In V)
    (hβ : β ∈ T) (hl : L ∈ finSubsetsIn V (promises V T)) (hb : low L β = L) :
    ∃ ξ ∈ aleph1In V, Clear A C β ξ L := by
  obtain ⟨hv, hc⟩ := used_countable hT hl
  refine hs.prefix β (ht hβ) _ hv ?_ hc
  intro p hp
  obtain ⟨ζ, ν, i, hx, hi⟩ := mem_used.mp hp
  have hζ := (pair_mem_low.mp (show ZFSet.pair ζ ν ∈ low L β by rwa [hb])).2
  have hsub := subset_of_mem_finSubsetsIn (promises_mem hT) hl
  exact ((pair_mem_promises.mp (hsub hx)).2.2.mem ht hβ hζ hi).2

private theorem mapRight_fix {F : ZFSet.{u} → ZFSet.{u}}
    (hp : ∀ x ∈ L, ∃ i t, x = ZFSet.pair i t)
    (hf : ∀ i t, ZFSet.pair i t ∈ L → F t = t) : mapRight F L = L := by
  ext y
  constructor
  · intro hy
    obtain ⟨i, t, hx, rfl⟩ := mem_mapRight.mp hy
    rwa [hf i t hx]
  intro hy
  obtain ⟨i, t, rfl⟩ := hp y hy
  exact mem_mapRight.mpr ⟨i, t, hy, by rw [hf i t hy]⟩

theorem translate_fix {f : ZFSet.{u}} (hl : L ⊆ promises V T)
    (hf : ∀ p ∈ used L, apply f p = p) : translate f L = L := by
  refine mapRight_fix (fun x hx ↦ ?_) (fun ζ ν hx ↦ ?_)
  · obtain ⟨ζ, -, ν, -, rfl, -⟩ := mem_promises (hl hx)
    exact ⟨ζ, ν, rfl⟩
  have hν := name_iff.mp (pair_mem_promises.mp (hl hx)).2.1
  refine mapRight_fix (fun x hy ↦ ?_) (fun i p hi ↦
    hf p (mem_used.mpr ⟨ζ, ν, i, hx, hi⟩))
  obtain ⟨i, -, t, -, rfl⟩ := ZFSet.mem_prod.mp (hν.2.1 hy)
  exact ⟨i, t, rfl⟩

private theorem mapRight_comp {F G H : ZFSet.{u} → ZFSet.{u}}
    (hf : ∀ i t, ZFSet.pair i t ∈ L → F (G t) = H t) :
    mapRight F (mapRight G L) = mapRight H L := by
  ext y
  constructor
  · intro hy
    obtain ⟨i, s, hx, rfl⟩ := mem_mapRight.mp hy
    obtain ⟨j, t, ht, he⟩ := mem_mapRight.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact mem_mapRight.mpr ⟨i, t, ht, by rw [hf i t ht]⟩
  intro hy
  obtain ⟨i, t, ht, rfl⟩ := mem_mapRight.mp hy
  exact mem_mapRight.mpr ⟨i, _, mem_mapRight.mpr ⟨i, t, ht, rfl⟩, by rw [hf i t ht]⟩

theorem Shifts.translate_mul (hs : Shifts V A C u)
    (hg : g ∈ finSubsetsIn V (aleph1In V)) (hh : h ∈ finSubsetsIn V (aleph1In V))
    (hl : L ⊆ promises V T) :
    translate (apply A g) (translate (apply A h) L) = translate (apply A (Orbit.add g h)) L := by
  refine mapRight_comp fun ζ ν hx ↦ ?_
  have hν := name_iff.mp (pair_mem_promises.mp (hl hx)).2.1
  exact mapRight_comp fun _ _ hi ↦ hs.mul g hg h hh _ (ZFSet.pair_mem_prod.mp (hν.2.1 hi)).2

theorem Shifts.translate_id (hs : Shifts V A C u) (hl : L ⊆ promises V T) :
    translate (apply A ∅) L = L := by
  refine translate_fix hl fun p hp ↦ ?_
  obtain ⟨ζ, ν, i, hx, hi⟩ := mem_used.mp hp
  have hν := name_iff.mp (pair_mem_promises.mp (hl hx)).2.1
  exact hs.id p (ZFSet.pair_mem_prod.mp (hν.2.1 hi)).2

end TopologyByExample.Forcing.OrbitTower
