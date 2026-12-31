/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Avoid

/-!
# Realising a countable family of rows in one column

Fix a countable set of rows. A condition meets some row of a column
outside the row intersection for only countably many columns. In a later
column, add all the remaining parts of those rows at once. They agree on
overlaps and are supported outside the original condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct.Rows

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U e f E A D p j : ZFSet.{u}}
  {hk : κ ∈ M}

theorem free_column (w : IsWeaklyCompactIn M κ) (h : Rows w.mem U e f E A)
    (hd : D ∈ M) (hs : D ⊆ U) (hc : IsCountableIn M D) (hp : p ∈ (poset w.mem).P) :
    ∃ j ∈ U, (∀ i ∈ D, i ∈ j) ∧
      ∀ i ∈ D, ∀ x ∈ dom p, x ∈ dom (entry f i j) → x ∈ dom (apply A i) := by
  have hm := dom_mem (cond_mem hp)
  have hf := h.matrix
  have ha := h.mem
  let R (j t : ZFSet.{u}) := ∃ i ∈ D, ∃ x ∈ dom p, t = pair i x ∧ i ∈ j ∧
    x ∈ dom (entry f i j) ∧ x ∉ dom (apply A i)
  have hR : Definable2 M R := by unfold R entry; zfdef
  obtain ⟨β, hb, hβ⟩ := w.bound hd (fun _ hi ↦ h.cof.1 (hs hi)) hc
  obtain ⟨j, hj, hbj, hfree⟩ := w.avoid h.indices h.cof (prod_mem hd hm)
    (isCountableIn_prod hd hm hc (cnt hp)) hR (fun j hj k hk' t _ ht ht' ↦ by
      obtain ⟨i, hi, x, -, rfl, hij, hx, hn⟩ := ht
      obtain ⟨_, -, _, -, he, hik, hx', -⟩ := ht'
      obtain ⟨rfl, rfl⟩ := pair_inj.mp he
      rcases h.trichotomy hj hk' with hjk | rfl | hkj
      · exact (hn (h.dom_of_two ⟨hs hi, hj, hk', hij, hjk⟩ hx hx')).elim
      · rfl
      exact (hn (h.dom_of_two ⟨hs hi, hk', hj, hik, hkj⟩ hx' hx)).elim) hb
  have ht (i) (hi : i ∈ D) : i ∈ j := h.lt_trans hj hbj (hβ i hi)
  refine ⟨j, hj, ht, fun i hi x hx hx' ↦ ?_⟩
  by_contra hn
  exact hfree (pair i x) (pair_mem_prod.mpr ⟨hi, hx⟩) ⟨i, hi, x, hx, rfl, ht i hi, hx', hn⟩

theorem difference_definable : Definable3 M fun z p q : ZFSet.{u} ↦ z = p \ q := by
  refine definable3_operation (· \ ·) (fun _ h _ h' ↦ sdiff_mem h h') ?_
  have h : Definable3 M fun z p q ↦ z ∈ p ∧ z ∉ q := by zfdef
  exact h.of_iff fun _ _ ↦ mem_sdiff.symm

theorem column_family (h : Rows hk U e f E A) (hd : D ∈ M) (hs : D ⊆ U)
    (hc : IsCountableIn M D) (hj : j ∈ U) :
    ∃ B ∈ M, IsCountableIn M B ∧
      ∀ b, b ∈ B ↔ ∃ i ∈ D, b = entry f i j \ apply A i := by
  have hf := h.matrix
  have ha := h.mem
  have hjM := trans h.indices hj
  have he : Definable2 M fun i b ↦ b = entry f i j \ apply A i := by
    unfold entry
    zfdef [difference_definable (M := M)]
  obtain ⟨F, hF, hff, hsel⟩ := exists_selector_of_definable hd (poset hk).P_mem he fun i hi ↦ by
    have hp := h.cond (hs hi) hj
    have hu := cond_mem (h.row_cond (hs hi))
    exact ⟨_, cond_of_subset hp (sdiff_mem (cond_mem hp) hu) (fun _ hz ↦ (mem_sdiff.mp hz).1),
      rfl⟩
  have hr := ran_mem hF
  refine ⟨_, hr, isCountableIn_of_hasInjectionIn hr hd
    (hasInjectionIn_ran_of_func hd hF hff) hc, fun b ↦ ?_⟩
  rw [mem_ran_iff (isFunction_of_isFunc hff), dom_eq_of_isFunc hff]
  exact exists_congr fun i ↦ and_congr_right fun hi ↦ by rw [hsel i hi]

/-- Every condition has an extension covering all the missing pieces of
a single column over the prescribed rows. -/
theorem column_dense (w : IsWeaklyCompactIn M κ) (h : Rows w.mem U e f E A)
    (hd : D ∈ M) (hs : D ⊆ U) (hc : IsCountableIn M D) (hp : p ∈ (poset w.mem).P) :
    ∃ q ∈ (poset w.mem).P, (poset w.mem).Le q p ∧
      ∃ j ∈ U, ∀ i ∈ D, i ∈ j ∧ entry f i j ⊆ q ∪ apply A i := by
  obtain ⟨j, hj, hlt, hfree⟩ := free_column w h hd hs hc hp
  obtain ⟨B, hb, hbc, hB⟩ := h.column_family hd hs hc hj
  have hcond : B ⊆ (poset w.mem).P := by
    intro b h'
    obtain ⟨i, hi, rfl⟩ := (hB _).mp h'
    exact cond_of_subset (h.cond (hs hi) hj) (trans hb h') fun _ hz ↦ (mem_sdiff.mp hz).1
  have hu := sUnion_cond hb hbc hcond fun b hb' c hc' ↦ by
    obtain ⟨i, hi, rfl⟩ := (hB _).mp hb'
    obtain ⟨k, hk, rfl⟩ := (hB _).mp hc'
    exact Agree.mono (h.cond (hs hi) hj) (h.cond (hs hk) hj) (hcond hb') (hcond hc')
      (h.agree_column ⟨hs hi, hj, hlt i hi⟩ ⟨hs hk, hj, hlt k hk⟩)
      (fun _ hz ↦ (mem_sdiff.mp hz).1) fun _ hz ↦ (mem_sdiff.mp hz).1
  have hag : Agree p (sUnion B) := by
    intro x hx hxb
    obtain ⟨v, hv⟩ := mem_dom.mp hxb
    obtain ⟨b, h', hv⟩ := mem_sUnion.mp hv
    obtain ⟨i, hi, rfl⟩ := (hB _).mp h'
    obtain ⟨hv, hn⟩ := mem_sdiff.mp hv
    obtain ⟨y, hy⟩ := mem_dom.mp (hfree i hi x hx (mem_dom.mpr ⟨v, hv⟩))
    have he := (CohenPseudoProduct.func (h.cond (hs hi) hj)).2 x v y hv
      (h.sub ⟨hs hi, hj, hlt i hi⟩ hy)
    exact (hn (he.symm ▸ hy)).elim
  refine ⟨_, union_cond hp hu hag, (union_le hp hu hag).1, j, hj, fun i hi ↦
    ⟨hlt i hi, fun z hz ↦ ?_⟩⟩
  by_cases h' : z ∈ apply A i
  · exact mem_union.mpr (.inr h')
  exact mem_union.mpr (.inl (mem_union.mpr (.inr (mem_sUnion.mpr
    ⟨_, (hB _).mpr ⟨i, hi, rfl⟩, mem_sdiff.mpr ⟨hz, h'⟩⟩))))

end TopologyByExample.Forcing.CohenPseudoProduct.Rows
