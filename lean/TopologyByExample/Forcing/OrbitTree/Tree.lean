/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTree.Flip
import Mathlib.Data.Set.Card

/-!
# The finite flip action on a merging tree

To change one bit, use normality to obtain a second node at the same height with
the desired bit, and use merging to change just this bit of the original node.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTree

open TransitiveModel SouslinPair

/-- A binary Souslin tree closed under merging nodes on each level. -/
structure Merging (V : Set ZFSet.{u}) [TransitiveModel V] (T : ZFSet.{u}) : Prop where
  mem : T ∈ V
  tree : IsBinarySouslinTreeIn V T
  merge : ∀ α ∈ aleph1In V, ∀ x ∈ T, ∀ y ∈ T, ∀ z ∈ V,
    Bin α x → Bin α y → Bin α z → z ⊆ x ∪ y → z ∈ T

namespace Merging

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T t s g ξ : ZFSet.{u}} (h : Merging V T)

include h

theorem level (ht : t ∈ T) : dom t ∈ aleph1In V ∧ Bin (dom t) t := by
  obtain ⟨α, hα, hb⟩ := h.tree.1 t ht
  rw [Bin.dom_eq hb]
  exact ⟨hα, hb⟩

theorem flip_one (ht : t ∈ T) (ξ : ZFSet.{u}) : flip {ξ} t ∈ T := by
  obtain ⟨hd, hb⟩ := h.level ht
  by_cases hξ : ξ ∈ dom t
  · have hξv := trans (trans aleph1In_mem hd) hξ
    obtain ⟨b, hbit⟩ := (bin_flip {ξ} t).total hξ
    obtain ⟨_, -, hcut, hs, he⟩ := (isBinarySouslinTreeIn_iff.mp h.tree).1
    have hc := hcut _ ht ξ hξ
    have hdc := Bin.dom_eq (restrictBin_isFunc
      ((isOrdinal_aleph1In.mem hd).isTransitive _ hξ) hb)
    have hi := hs _ hc b ((bin_flip {ξ} t).digit hbit)
    rw [hdc] at hi
    obtain ⟨u, hu, hdu, hm⟩ := he _ hi _ hd (by
      rw [Bin.dom_eq (insert_bin_isFunc ((isOrdinal_aleph1In.mem hd).mem hξ)
        (restrictBin_isFunc ((isOrdinal_aleph1In.mem hd).isTransitive _ hξ) hb)
        ((bin_flip {ξ} t).digit hbit))]
      exact fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (fun e ↦ e.symm ▸ hξ)
        (fun hh ↦ (isOrdinal_aleph1In.mem hd).isTransitive _ hξ hh))
    refine h.merge _ hd _ ht _ hu _ (flip_mem (singleton_mem hξv) (trans h.mem ht))
      hb (hdu ▸ (h.level hu).2) (bin_flip _ _) ?_
    intro z hz
    obtain ⟨i, -, c, hc, rfl⟩ := (bin_flip {ξ} t).cases hz
    by_cases hi : i = ξ
    · subst i
      obtain rfl := (bin_flip {ξ} t).uniq hz hbit
      exact ZFSet.mem_union.mpr (.inr (hm (ZFSet.mem_insert _ _)))
    exact ZFSet.mem_union.mpr (.inl ((fixed_bit hb
      (fun hh ↦ hi (ZFSet.mem_singleton.mp hh)) hc).mp hz))
  rwa [flip_fixed (g := {ξ}) hb fun i hi h ↦ hξ (ZFSet.mem_singleton.mp h ▸ hi)]

theorem flip_finite (ht : t ∈ T) (hg : {x | x ∈ g}.Finite) : flip g t ∈ T := by
  induction hn : Set.ncard {x | x ∈ g} using Nat.strong_induction_on generalizing g with
  | _ n ih =>
  rcases ZFSet.eq_empty_or_nonempty g with rfl | ⟨ξ, hξ⟩
  · rwa [flip_fixed (h.level ht).2 fun _ _ ↦ ZFSet.notMem_empty _]
  let k := g \ {ξ}
  have hs : {x | x ∈ k} ⊆ {x | x ∈ g} := fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1
  have hlt : Set.ncard {x | x ∈ k} < n := by
    rw [← hn]
    exact Set.ncard_lt_ncard (Set.ssubset_iff_of_subset hs |>.mpr
      ⟨ξ, hξ, fun he ↦ (ZFSet.mem_sdiff.mp he).2 (ZFSet.mem_singleton.mpr rfl)⟩) hg
  have hh := h.flip_one (ih _ hlt (g := k) (hg.subset hs) rfl) ξ
  have he : ({ξ} \ k) ∪ (k \ {ξ}) = g := by
    ext i
    simp only [k, ZFSet.mem_union, ZFSet.mem_sdiff, ZFSet.mem_singleton]
    by_cases hi : i = ξ
    · simp only [hi]
      simp [show ξ ∈ g from hξ]
    simp [hi]
  rwa [flip_flip, he] at hh

end Merging

end TopologyByExample.Forcing.OrbitTree
