/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Decisions.History

/-!
# Antichains of binary decisions

Whenever two comparable points have answered a question they have given the same
answer. Even counting sequences of answers which only one point gives, antichains
of sequences are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree.SouslinOrder

open TransitiveModel SouslinPair

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X D B r t s i b c x y z α β A : ZFSet.{u}}

/-- Restricting a record only enlarges its fibre. -/
theorem fibre_anti (ht : Bin α t) (hs : Bin β s) (hle : t ⊆ s) :
    fibre X D B s ⊆ fibre X D B t := by
  intro x hx
  obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
  refine ZFSet.mem_sep.mpr ⟨hx, fun i hi ↦ ?_⟩
  rw [ht.dom_eq] at hi
  rw [apply_eq_of_mem (isFunction_of_isFunc hs) (hle (pair_apply_mem_of_isFunc ht hi)) |>.symm]
  exact h _ (hs.dom_eq.symm ▸ ht.dom_subset hs hle hi)

namespace History

variable (H : History V X D r B)
include H

private theorem same_answer (hx : Answer D z x b) (hy : Answer D z y c)
    (h : ¬ Apart D x y) : b = c := by
  have aux {x y} (hx : Apart D z x) (hy : ZFSet.pair z y ∈ D) : Apart D x y :=
    H.above_apart hx.symm hy
  rcases hx with ⟨rfl, hx⟩ | ⟨rfl, hx⟩ <;> rcases hy with ⟨rfl, hy⟩ | ⟨rfl, hy⟩
  exacts [rfl, (h (aux hx hy)).elim, (h (aux hy hx).symm).elim, rfl]

/-- Comparable points give comparable records. -/
theorem comparable (hα : α ∈ aleph1In V) (ht : Bin α t) (hs : Bin β s)
    (hle : α ⊆ β) (hx : x ∈ fibre X D B t) (hy : y ∈ fibre X D B s)
    (h : ¬ Apart D x y) : t ⊆ s := by
  have agree (i) (hi : i ∈ α) : apply t i = apply s i := by
    induction i using ZFSet.inductionOn with
    | h i ih =>
      have hiα := (isOrdinal_aleph1In.mem hα).isTransitive _ hi
      have hi' := isOrdinal_aleph1In.mem_trans hi hα
      have hu : Bin i (restrictBin t i) := restrictBin_isFunc hiα ht
      have hus : restrictBin t i ⊆ s := by
        intro p hp
        obtain ⟨j, hj, b, -, rfl⟩ := hu.cases hp
        have hjt := restrictBin_subset _ _ hp
        rw [← (pair_mem_iff_apply_eq ht (hiα hj)).mp hjt, ih _ hj (hiα hj)]
        exact pair_apply_mem_of_isFunc hs (hle (hiα hj))
      have hix := H.same _ hi' _ hu x (fibre_anti hu ht (restrictBin_subset _ _) hx)
      have hy' := H.same _ hi' _ hu y (fibre_anti hu hs hus hy)
      have hx' := (ZFSet.mem_sep.mp hx).2 i (ht.dom_eq.symm ▸ hi)
      have hy'' := (ZFSet.mem_sep.mp hy).2 i (hs.dom_eq.symm ▸ hle hi)
      rw [hix] at hx'
      rw [hy'] at hy''
      exact H.same_answer hx' hy'' h
  intro p hp
  obtain ⟨i, hi, b, -, rfl⟩ := ht.cases hp
  rw [← (pair_mem_iff_apply_eq ht hi).mp hp, agree i hi]
  exact pair_apply_mem_of_isFunc hs (hle hi)

/-- An antichain of realized decision records is countable. -/
theorem countable_antichain (ha : A ∈ V) (has : A ⊆ binSeqsIn V)
    (he : ∀ t ∈ A, ∃ x, x ∈ fibre X D B t)
    (hap : ∀ t ∈ A, ∀ s ∈ A, t ≠ s → ¬ t ⊆ s) : IsCountableIn V A := by
  obtain ⟨f, hf, hfn, hfx⟩ := exists_selector_of_definable ha H.points H.def_follows
    fun t ht ↦ by
      obtain ⟨x, hx⟩ := he t ht
      exact ⟨_, ZFSet.mem_sep.mp hx⟩
  have hy {t} (ht : t ∈ A) : apply f t ∈ fibre X D B t :=
    ZFSet.mem_sep.mpr ⟨apply_mem_codomain hfn ht, hfx _ ht⟩
  have hxy {t s} (ht : t ∈ A) (hs : s ∈ A) (hh : ¬ Apart D (apply f t) (apply f s)) :
      t = s := by
    obtain ⟨-, α, hα, ht'⟩ := mem_binSeqsIn.mp (has ht)
    obtain ⟨-, β, hβ, hs'⟩ := mem_binSeqsIn.mp (has hs)
    by_contra hn
    rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ) with
      h | rfl | h
    · exact hap _ ht _ hs hn (H.comparable hα ht' hs'
        ((isOrdinal_aleph1In.mem hβ).isTransitive _ h) (hy ht) (hy hs) hh)
    · exact hap _ ht _ hs hn (H.comparable hα ht' hs' (fun _ h ↦ h) (hy ht) (hy hs) hh)
    exact hap _ hs _ ht (fun h ↦ hn h.symm) (H.comparable hβ hs' ht'
      ((isOrdinal_aleph1In.mem hα).isTransitive _ h) (hy hs) (hy ht) (fun h ↦ hh h.symm))
  have hc : IsCountableIn V (ran f) := by
    refine H.ccc _ (ran_mem hf) (ran_subset_of_isFunc hfn) fun x hx y hy hh ↦ ?_
    obtain ⟨t, ht⟩ := mem_ran.mp hx
    obtain ⟨s, hs⟩ := mem_ran.mp hy
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hfn) ht
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hfn) hs
    obtain rfl := hxy (ZFSet.pair_mem_prod.mp (hfn.1 ht)).1
      (ZFSet.pair_mem_prod.mp (hfn.1 hs)).1 (fun h ↦ h.2.1 hh)
    exact H.irrefl _ hh
  exact isCountableIn_of_injective ha (ran_mem hf) hc (R := fun y x ↦ apply f x = y)
    (by zfdef) (fun _ ht ↦ ⟨_, apply_mem_ran_of_isFunc hfn ht, rfl⟩)
    fun _ _ _ ht _ hs h₁ h₂ ↦ hxy ht hs fun h ↦ h.1 (h₁.trans h₂.symm)

end History

end TopologyByExample.Forcing.CoherentTree.SouslinOrder
