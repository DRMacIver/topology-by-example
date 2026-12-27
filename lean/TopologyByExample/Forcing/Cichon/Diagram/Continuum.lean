/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Cardinals
public import TopologyByExample.Forcing.Boolean.Matrix
public import TopologyByExample.Forcing.Boolean.Subalgebra
public import TopologyByExample.Forcing.Cichon.Preparation.Descent
public import TopologyByExample.Forcing.Cichon.Preparation.Extensional

/-!
# The continuum in a restricted forcing algebra

The retained names include a long sequence of forced distinct reals. A
ccc argument ensures that no shorter sequence can name all of them. The
other inequality follows because every name belongs to the small domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Preparation Thinning

namespace Cichon

variable {B : Type u} [CompleteBooleanAlgebra B]

open BooleanRelation

/-- A ccc algebra with at most κ names for reals and κ forced distinct
ones forces the continuum to equal κ. -/
theorem continuum {κ : Cardinal.{u}} (hκ : ℵ₀ < κ) (hc : BooleanCCC B)
    (hsize : #(RealName B) ≤ κ) (f : κ.ord.ToType → RealName B)
    (h : Pairwise fun i j => realEq (f i) (f j) = ⊥) :
    Minimum (@realEq B _) κ := by
  refine ⟨⟨Set.univ, by rwa [mk_univ],
    covers_eq_top fun x => ⟨x, Set.mem_univ _, realEq_refl x⟩⟩, ?_⟩
  intro s hs
  have hd (x : s) : Pairwise fun i j => Disjoint (realEq (f i) x.val) (realEq (f j) x.val) := by
    intro i j hij
    rw [realEq_symm (f j), disjoint_iff_inf_le]
    exact (realEq_trans _ _ _).trans (h hij).le
  obtain ⟨j, hj⟩ := hc.missed _ hd (by rwa [mk_ord_toType]) (by rwa [mk_ord_toType])
  exact covers_eq_bot ⟨f j, fun y hy => hj ⟨y, hy⟩⟩

/-- Pass the continuum calculation to the name domain of a complete subalgebra. -/
theorem continuum_subalgebra {κ : Cardinal.{u}} (hκ : ℵ₀ < κ) (A : CompleteSubalgebra B)
    (hc : BooleanCCC B) (hsize : #(Set.range (mapReal A.incl)) ≤ κ)
    (f : κ.ord.ToType → RealName B) (hf : ∀ i, f i ∈ Set.range (mapReal A.incl))
    (h : Pairwise fun i j => realEq (f i) (f j) = ⊥) :
    Minimum (@realEq A _) κ := by
  choose g hg using hf
  rw [← mk_congr (Equiv.ofInjective _ (mapReal_injective A.incl_injective))] at hsize
  refine continuum hκ (A.ccc hc) hsize g fun i j hij => A.incl_injective ?_
  rw [map_realEq, hg, hg, h hij, map_bot]

end Cichon

end TopologyByExample.Forcing
