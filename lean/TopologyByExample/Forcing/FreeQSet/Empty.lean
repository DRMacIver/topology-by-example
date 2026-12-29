/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Pair

/-!
# Starting the induction at the empty prefix

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

open Book

private theorem trivial {p : ZFSet.{u}} (hp : p ∈ fsDomain M.carrier ∅) : p = ∅ := by
  ext z
  constructor
  · intro hz
    obtain ⟨x, hx, -⟩ := ZFSet.mem_prod.mp
      (((mem_fsDomain (empty_mem M.carrier)).mp hp).2.1 hz)
    exact (ZFSet.notMem_empty _ hx).elim
  exact fun hz ↦ (ZFSet.notMem_empty _ hz).elim

/-- The empty prefix has the ground model as its only generic extension. -/
theorem ext_zero {h₀ : B.Index ∅} {H : Set ZFSet.{u}} (hh : IsGeneric (B.poset h₀) H) :
    B.ext ∅ H = M.carrier := by
  have he : B.gset ∅ H = {∅} := by
    ext p
    rw [mem_gset h₀ hh, ZFSet.mem_singleton]
    exact ⟨fun hp ↦ trivial (hh.subset hp), fun hp ↦ hp.symm ▸ hh.one_mem⟩
  exact Set.Subset.antisymm (ext_subset h₀ hh (fun _ h ↦ h)
    (by rw [he]; exact singleton_mem (empty_mem _))) (subset_ext h₀ hh)

/-- Even before adding the first coordinate the empty tuples are realisable. -/
theorem Setup.empty (h : Setup B R e T A) (h₀ : B.Index ∅)
    (hp : ∀ i, p i ∈ fsDomain M.carrier ∅) :
    ∃ G, Realises B e T A K ξ m c h₀ p G := by
  obtain ⟨H, hh, -⟩ := exists_generic M (B.poset h₀) (B.poset h₀).one_mem_P
  have hm (i) : p i ∈ H := by rw [trivial (hp i)]; exact hh.one_mem
  refine ⟨fun _ ↦ H, fun _ ↦ hh, hm, fun _ _ _ _ h ↦ h, fun x hx ↦ ?_⟩
  refine ⟨x, hx, fun i ↦ (B.poset h₀).le_refl _ (hh.subset (hx i)), ?_, ?_⟩
  · have hc (i) : apply e (column x ∅ i) = ∅ := by
      rw [column, missing h₀ (hh.subset (hx i)) (ZFSet.notMem_empty _), h.cohen.top]
    constructor
    · intro i j b η n l r hη hi hj
      rw [hc] at hi
      exact (ZFSet.notMem_empty _ hi).elim
    · intro i j n l r hn hi hj
      rw [hc] at hi
      exact (ZFSet.notMem_empty _ hi).elim
  · intro β hβ hpos hk
    refine ⟨∅, fun i G hg _ ↦ ?_⟩
    rw [column, missing h₀ (hh.subset (hx i)) (ZFSet.notMem_empty _)]
    exact ((h.names.entry _ hβ hpos).2.2 G hg).zero

end TopologyByExample.Forcing.FreeQSet
