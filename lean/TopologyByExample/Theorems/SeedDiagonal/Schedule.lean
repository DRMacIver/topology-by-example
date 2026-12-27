/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin022
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.Algebra.Group.Subgroup.Basic

/-!
# A schedule for countable codes without regularity of the continuum

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SeedDiagonal

open Cardinal BernsteinRecursion

theorem bounded (p : ℕ → Index) : ∃ a : Index, ∀ n, p n < a := by
  have hc : ℵ₀ < Order.cof Index := by
    change ℵ₀ < Order.cof (𝔠 : Cardinal.{0}).ord.ToType
    rw [Ordinal.cof_toType, ← two_power_aleph0]
    exact lt_cof_ord_power le_rfl one_lt_two
  by_contra! h
  have hco : IsCofinal (range p) := by
    intro a
    obtain ⟨n, hn⟩ := h a
    exact ⟨_, mem_range_self n, hn⟩
  exact hc.not_ge ((Order.cof_le hco).trans (mk_range_le.trans_eq mk_nat))

/-- A request, or a sequence number at a particular stage. -/
abbrev Job := Index ⊕ Index × Index

theorem schedule : ∃ q : Index → Job, ∀ t a, ∃ b, a < b ∧ q b = t := by
  have h : #Index = #(Job × Index) := by
    simp only [Job, mk_prod, mk_sum, lift_id, cardinal_index, continuum_mul_self,
      continuum_add_self]
  obtain ⟨e⟩ := Cardinal.eq.mp h
  refine ⟨fun a ↦ (e a).1, fun t a ↦ ?_⟩
  obtain ⟨b, hb⟩ := bounded fun _ ↦ a
  have hf : ∃ i : Index, b ≤ e.symm (t, i) := by
    by_contra! hn
    let r : Index → Iio b := fun i ↦ ⟨_, hn i⟩
    have hr : Injective r := fun _ _ he ↦ (Prod.mk.inj
      (e.symm.injective (congrArg Subtype.val he))).2
    exact (cardinal_initial b).not_ge (cardinal_index.ge.trans (mk_le_of_injective hr))
  obtain ⟨i, hi⟩ := hf
  exact ⟨e.symm (t, i), (hb 0).trans_le hi, by simp⟩

variable {G : Type} [AddCommGroup G]

theorem codes (H : AddSubgroup G) (h : #H < 𝔠) :
    ∃ f : Index → (ℕ → H), Surjective f := by
  have hc : #(ℕ → H) ≤ #Index := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, cardinal_index]
    exact (power_le_power_right h.le).trans_eq continuum_power_aleph0
  obtain ⟨e⟩ : Nonempty ((ℕ → H) ↪ Index) := hc
  exact ⟨invFun e, invFun_surjective e.injective⟩

/-- Sequence number `k` at the given small subgroup. -/
def sequence (H : AddSubgroup G) (k : Index) : ℕ → G :=
  if h : #H < 𝔠 then fun n ↦ ((codes H h).choose k n).val else 0

theorem sequence_complete (H : AddSubgroup G) (h : #H < 𝔠)
    (u : ℕ → G) (hu : ∀ n, u n ∈ H) : ∃ k, sequence H k = u := by
  obtain ⟨k, hk⟩ := (codes H h).choose_spec (fun n ↦ ⟨u n, hu n⟩)
  exact ⟨k, by simp [sequence, h, hk]⟩

end TopologyByExample.SeedDiagonal
