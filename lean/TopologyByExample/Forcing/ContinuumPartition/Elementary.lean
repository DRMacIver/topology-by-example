/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Patch
public import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# Finite changes in an elementary submodel

Every finite change supported in a countable elementary submodel belongs to it.
Overriding a condition using another condition also stays in the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ θ N p q w : ZFSet.{u}} {hk : κ ∈ M}

theorem mem_patch_formula (z p q : ZFSet.{u}) :
    z ∈ patch p q ↔ z ∈ q ∨ (z ∈ p ∧ ∃ i v, z = pair i v ∧ i ∉ dom q) := by
  rw [patch, mem_union, mem_restrict]
  refine or_congr_right (and_congr_right fun hz ↦ ?_)
  exact ⟨fun ⟨i, hi, v, h⟩ ↦ ⟨i, v, h, (mem_sdiff.mp hi).2⟩,
    fun ⟨i, v, h, hi⟩ ↦ ⟨i, mem_sdiff.mpr ⟨mem_dom.mpr ⟨v, h ▸ hz⟩, hi⟩, v, h⟩⟩

theorem pure_mem_patch : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 ∈ patch (ρ 1) (ρ 2)) :=
  ((PureDelta0.mem 0 2).or ((PureDelta0.mem 0 1).and
    (PureDelta0.bex_pair 0 (PureDelta0.mem_dom 1 4).not))).of_iff
      fun _ ↦ (mem_patch_formula _ _ _).symm

theorem patch_definable : Definable3 M fun t p q ↦ t = patch p q :=
  definable3_operation patch
    (fun _ hp _ hq ↦ union_mem hq (restrict_mem hp (sdiff_mem (dom_mem hp) (dom_mem hq))))
    (pure_mem_patch.toDefinable3 [] (by simp))

theorem patch_elem (h : Model M θ N) (hp : p ∈ N) (hq : q ∈ N) : patch p q ∈ N := by
  have hu := elemSubmodel_union_mem h.mem h.regular h.omega h.elem.2.2 hp hq
  have ht := h.sep hu (P := fun z ↦ z ∈ patch p q) pure_mem_patch [p, q]
    (by simp [hp, hq]) fun _ _ ↦ Iff.rfl
  suffices ZFSet.sep (fun z ↦ z ∈ patch p q) (p ∪ q) = patch p q from this ▸ ht
  ext z
  rw [mem_sep, and_iff_right_iff_imp]
  intro hz
  exact mem_union.mpr (((mem_patch_formula _ _ _).mp hz).elim Or.inr (fun hz ↦ .inl hz.1))

theorem word_elem (h : Model M θ N) (hp : p ∈ N) (hw : w ∈ words M) : w ∈ N := by
  obtain ⟨hm, hs, hf, hd⟩ := (mem_finPartialFunsIn omega_mem zfNat_two_mem).mp hw
  have hn := h.countable_subset (h.omega_mem hp) isCountableIn_omega
  refine h.finite_mem hp (isFiniteIn_of_isFunction_dom_finite hm hf hd).finite fun z hz ↦ ?_
  obtain ⟨i, hi, j, hj, rfl⟩ := mem_prod.mp (hs hz)
  exact h.pair (hn hi) (hn (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hj))

theorem patch_supported_elem (hk : κ ∈ M) (h : Model M θ N) (hp : p ∈ N)
    (hq : q ∈ patches M κ) (hd : dom q ⊆ N) : q ∈ N := by
  obtain ⟨hm, hs, hf, hc⟩ := (mem_finPartialFunsIn hk words_mem).mp hq
  refine h.finite_mem hp (isFiniteIn_of_isFunction_dom_finite hm hf hc).finite fun z hz ↦ ?_
  obtain ⟨i, -, j, hj, rfl⟩ := mem_prod.mp (hs hz)
  exact h.pair (hd (mem_dom.mpr ⟨j, hz⟩)) (word_elem h hp hj)

theorem supported_of_elem (h : Model M θ N) (hp : p ∈ (poset hk).P) (hn : p ∈ N) :
    dom p ⊆ N :=
  fun _ hi ↦ (h.unpair (h.countable_subset hn (cond_countable hp)
    (pair_apply_mem (func hp) hi))).1

end TopologyByExample.Forcing.CohenPseudoProduct
