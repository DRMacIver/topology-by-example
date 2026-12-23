/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Matrix
public import TopologyByExample.Wip.BooleanCichon.NameClosure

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

theorem realEq_refl (x : RealName B) : realEq x x = ⊤ := by
  simp only [realEq, inf_idem, NatName.total, iInf_const]

theorem realEq_symm (x y : RealName B) : realEq x y = realEq y x := by
  simp only [realEq, inf_comm]

theorem realEq_trans (x y z : RealName B) : realEq x y ⊓ realEq y z ≤ realEq x z := by
  refine le_iInf fun n => ?_
  refine (inf_le_inf (iInf_le _ n) (iInf_le _ n)).trans ?_
  rw [iSup_inf_eq]
  refine iSup_le fun i => ?_
  rw [inf_iSup_eq]
  refine iSup_le fun j => ?_
  rcases eq_or_ne i j with rfl | hij
  · exact le_iSup_of_le i (inf_le_inf inf_le_left inf_le_right)
  · exact le_trans (inf_le_inf inf_le_right inf_le_left)
      (((y n).disjoint hij).le_bot.trans bot_le)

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
