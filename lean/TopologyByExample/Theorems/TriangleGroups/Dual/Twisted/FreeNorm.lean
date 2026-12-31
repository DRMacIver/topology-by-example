/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Permutation

/-!
# The norm on a free cyclic set

A free orbit contributes each coefficient exactly once to the norm.
A fixed chain is therefore obtained by lifting its values on the
orbits and taking the cyclic norm.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open Finset Subgroup

variable {G S : Type} [Group G] [MulAction G S] {g : G} [IsCancelSMul (zpowers g) S]

theorem norm_read_atom (hg : IsOfFinOrder g) (s y : S) :
    norm (permutation G S) g (orderOf g) (atom y) s =
      atCell (zpowers g) s (descend (zpowers g) (atom y)) := by
  classical
  rw [norm_apply, Finsupp.finsetSum_apply, descend, push_atom]
  change _ = atom (orbitOf (zpowers g) y) (orbitOf (zpowers g) s)
  simp only [permute_atom, atom_apply]
  by_cases he : orbitOf (zpowers g) y = orbitOf (zpowers g) s
  · rw [ite_eq_left he]
    obtain ⟨k, hk⟩ := (orbitOf_eq _ s y).mp he.symm
    obtain ⟨i, hi, hik⟩ := mem_image.mp (hg.mem_zpowers_iff_mem_range_orderOf.mp k.property)
    have hv : g ^ i • y = s := by rw [hik]; exact hk
    rw [sum_eq_single_of_mem i hi, ite_eq_left hv]
    intro j hj hji
    refine ite_eq_right fun h ↦ hji ?_
    have hh : (⟨_, npow_mem_zpowers g j⟩ : zpowers g) = ⟨_, npow_mem_zpowers g i⟩ :=
      IsCancelSMul.right_cancel _ _ y (h.trans hv.symm)
    exact pow_injOn_Iio_orderOf (mem_range.mp hj) (mem_range.mp hi) (congrArg Subtype.val hh)
  rw [ite_eq_right he]
  apply sum_eq_zero
  intro i _
  exact ite_eq_right fun h ↦ he ((orbitOf_eq _ s y).mpr ⟨⟨_, npow_mem_zpowers g i⟩, h⟩).symm

theorem norm_read (hg : IsOfFinOrder g) (s : S) (x) :
    norm (permutation G S) g (orderOf g) x s =
      atCell (zpowers g) s (descend (zpowers g) x) := by
  induction x using chain_induction with
  | zero => simp
  | add x y hx hy => simp only [map_add, Finsupp.add_apply, hx, hy]
  | term y k => rw [map_smul, map_smul, map_smul, Finsupp.smul_apply, norm_read_atom hg]

theorem norm_surjective [Finite S] (hg : IsOfFinOrder g)
    (x : Ch S) (h : permutation G S g x = x) :
    ∃ y, norm (permutation G S) g (orderOf g) y = x := by
  have : Finite (Orbits (zpowers g) S) := Finite.of_surjective _ (orbitOf_surjective _)
  have hp (i : ℕ) : permutation G S (g ^ i) x = x := by
    induction i with
    | zero => rw [pow_zero, act_one]
    | succ i ih => rw [pow_succ', act_mul, ih, h]
  have hi (k : zpowers g) (s : S) : x (k • s) = x s := by
    obtain ⟨m, hm⟩ := hg.mem_powers_iff_mem_zpowers.mpr k.property
    change g ^ m = k.val at hm
    have hx : push (k.val • ·) x = x := hm ▸ hp m
    exact (congrArg (fun z : Ch S ↦ z (k.val • s)) hx.symm).trans
      ((push_coeff k.val _ x).trans (congrArg x (inv_smul_smul _ _)))
  obtain ⟨b, hb⟩ := of_invariant x hi
  obtain ⟨y, rfl⟩ := descend_surjective _ b
  exact ⟨y, Finsupp.ext fun s ↦ (norm_read hg s y).trans (hb s)⟩

end TopologyByExample.TriangleGroups.Dual.Twisted
