/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Root
public import TopologyByExample.Forcing.ContinuumPartition.Patch

/-!
# Finding arbitrarily late compatible rows

Only countably many rows meet a condition outside the common root. In a
row avoiding these exceptions, override the root with the stronger values
of the condition to obtain a common extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U X β : ZFSet.{u}}

/-- A countable set of obstructions, each blocking at most one index, leaves
arbitrarily late indices free. -/
theorem IsWeaklyCompactIn.avoid (w : IsWeaklyCompactIn M κ) (hu : U ∈ M)
    (hco : StrictlyCofinalIn κ U) (hx : X ∈ M) (hc : IsCountableIn M X)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M R)
    (hi : ∀ i ∈ U, ∀ j ∈ U, ∀ x ∈ X, R i x → R j x → i = j) (hb : β ∈ κ) :
    ∃ i ∈ U, β ∈ i ∧ ∀ x ∈ X, ¬ R i x := by
  let T := ZFSet.sep (fun i ↦ ∃ x ∈ X, R i x) U
  have ht : T ∈ M := sep_mem_of_definable (by zfdef [hd]) hu
  have ht' : IsCountableIn M T :=
    isCountableIn_of_hasInjectionIn ht hx
      (hasInjectionIn_of_selector ht hx hd (fun _ h ↦ (mem_sep.mp h).2)
        (fun i h j h' ↦ hi i (mem_sep.mp h).1 j (mem_sep.mp h').1)) hc
  have hsub : insert β T ⊆ κ := by
    intro i h
    rcases mem_insert_iff.mp h with rfl | hi
    · exact hb
    exact hco.1 (mem_sep.mp hi).1
  have hm := trans w.mem hb
  obtain ⟨δ, hδ, h⟩ := w.bound (insert_mem hm ht) hsub (isCountableIn_insert hm ht ht')
  obtain ⟨i, hi, hdi⟩ := hco.2 _ hδ
  refine ⟨i, hi, (w.ord.mem (hco.1 hi)).isTransitive _ hdi (h β (mem_insert _ _)),
    fun x hx he ↦ ?_⟩
  have hit : i ∈ T := mem_sep.mpr ⟨hi, x, hx, he⟩
  exact (rank_lt_of_mem hdi).not_ge (rank_lt_of_mem (h i (mem_insert_iff.mpr (.inr hit)))).le

namespace CohenPseudoProduct.Root

variable {e f E A r p : ZFSet.{u}}

/-- Below the root it is dense to extend an arbitrarily late row intersection. -/
theorem row_dense (w : IsWeaklyCompactIn M κ) (h : Root w.mem U e f E A r)
    (hb : β ∈ κ) (hp : (poset w.mem).Le p r) :
    ∃ q ∈ (poset w.mem).P, (poset w.mem).Le q p ∧
      ∃ i ∈ U, β ∈ i ∧ (poset w.mem).Le q (apply A i) := by
  have ha := h.mem
  have hr := cond_mem h.root_cond
  have ht := hp.mem_left
  have hd : Definable2 M fun i x ↦ x ∈ dom (apply A i) ∧ x ∉ dom r := by zfdef
  obtain ⟨i, hi, hbi, hfree⟩ := w.avoid h.indices h.cof (dom_mem (cond_mem ht)) (cnt ht) hd
    (fun i hi j hj _ _ hx hy ↦ by
      by_contra hne
      exact hx.2 (h.common_dom hi hj hne hx.1 hy.1)) hb
  obtain ⟨-, -, -, h₁, S, hs, h₂⟩ := (le_poset w.mem).mp hp
  have hu := h.row_cond hi
  have he {x} (hx : x ∈ dom (apply A i)) (hx' : x ∈ dom p) :
      x ∈ dom r ∧ apply (apply A i) x = apply r x := by
    have hm : x ∈ dom r := by
      by_contra hn
      exact hfree x hx' ⟨hx, hn⟩
    exact ⟨hm, value_eq hu (h.root_sub hi) (CohenPseudoProduct.func h.root_cond) hm⟩
  have hq := patch_cond hu ht
  refine ⟨_, hq, le_of_pure hq ht (sub_patch _ _), i, hi, hbi,
    patch_le hu ht ?_ hs fun x hx hx' hn ↦ ?_⟩
  · intro x hx hx'
    rw [(he hx hx').2]
    exact h₁ x (he hx hx').1
  exact (h₂ x (he hx hx').1 hn).trans (he hx hx').2.symm

end CohenPseudoProduct.Root

end TopologyByExample.Forcing
