/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitUT.Basic
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Numbering intervals inside a gap

At the right endpoint of a gap we have only countably many pairs of levels through
that endpoint. Number them injectively. This allows the same countable list of
separators to do the work in every gap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitGap

open TransitiveModel OrbitUT

/-- At each level an injection from pairs of levels up to and including it. -/
def Slots (W e : ZFSet.{u}) : Prop :=
  ∀ δ ∈ W, IsInjection (ZFSet.prod (insert δ δ) (insert δ δ)) ZFSet.omega (apply e δ)

/-- The interval `(a,d]` is inside this gap and numbered `n` there. -/
def Uses (D e n γ δ a d : ZFSet.{u}) : Prop :=
  Gap D γ δ ∧ γ ⊆ a ∧ a ∈ d ∧ d ⊆ δ ∧ apply (apply e δ) (ZFSet.pair a d) = n

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {D e n γ δ γ' δ' a d a' d' : ZFSet.{u}}

local notation "W" => aleph1In V

theorem exists_slots (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ e ∈ V, Slots (aleph1In V) e := by
  have hw := aleph1In_mem (M := V)
  have hn := omega_mem (M := V)
  have hp := prod_mem (prod_mem hw hw) hn
  obtain ⟨e, he, -, hh⟩ := exists_selector_of_definable hw (powersetIn_mem hp)
    (P := fun δ f ↦ IsInjection (ZFSet.prod (insert δ δ) (insert δ δ)) ZFSet.omega f)
    (by unfold IsInjection; zfdef) (by
      intro δ hδ
      have h := isLimitOrdinal_aleph1In.2.2 _ hδ
      have hm := trans hw h
      have hc := isCountableIn_of_mem_aleph1In h
      have hs := isOrdinal_aleph1In.isTransitive _ h
      obtain ⟨f, hf, hi⟩ := isCountableIn_prod hm hm hc hc
      refine ⟨f, (mem_powersetIn hp).mpr ⟨hf, ?_⟩, hi⟩
      intro x hx
      obtain ⟨p, hpp, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hx)
      obtain ⟨a, ha, d, hd, rfl⟩ := ZFSet.mem_prod.mp hpp
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs ha, hs hd⟩, hk⟩)
  exact ⟨e, he, hh⟩

private theorem indices (hδ : δ ∈ W) (hd : d ∈ W) (ha : a ∈ d) (hu : d ⊆ δ) :
    ZFSet.pair a d ∈ ZFSet.prod (insert δ δ) (insert δ δ) := by
  refine ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ (hu ha), ?_⟩
  rcases (isOrdinal_aleph1In.mem hd).mem_trichotomous (isOrdinal_aleph1In.mem hδ)
      with h | rfl | h
  · exact ZFSet.mem_insert_of_mem _ h
  · exact ZFSet.mem_insert _ _
  exact (ZFSet.mem_irrefl _ (hu h)).elim

theorem Slots.value (h : Slots W e) (hδ : δ ∈ W) (hd : d ∈ W) (ha : a ∈ d) (hu : d ⊆ δ) :
    apply (apply e δ) (ZFSet.pair a d) ∈ ZFSet.omega :=
  apply_mem_codomain (h _ hδ).1 (indices hδ hd ha hu)

private theorem gaps (hs : D ⊆ W) (h : Gap D γ δ) (h' : Gap D γ' δ') :
    δ ⊆ γ' ∨ δ' ⊆ γ ∨ γ = γ' ∧ δ = δ' := by
  have hγ := isOrdinal_aleph1In.mem (hs h.1)
  have hγ' := isOrdinal_aleph1In.mem (hs h'.1)
  have hδ := isOrdinal_aleph1In.mem (hs h.2.1)
  have hδ' := isOrdinal_aleph1In.mem (hs h'.2.1)
  rcases hγ.mem_trichotomous hγ' with hl | rfl | hg
  · rcases hδ.mem_trichotomous hγ' with hm | rfl | hm
    · exact .inl (hγ'.isTransitive _ hm)
    · exact .inl subset_rfl
    exact (h.2.2.2 _ h'.1 hl hm).elim
  · rcases hδ.mem_trichotomous hδ' with hm | rfl | hm
    · exact (h'.2.2.2 _ h.2.1 h.2.2.1 hm).elim
    · exact .inr (.inr ⟨rfl, rfl⟩)
    exact (h.2.2.2 _ h'.2.1 h'.2.2.1 hm).elim
  rcases hδ'.mem_trichotomous hγ with hm | rfl | hm
  · exact .inr (.inl (hγ.isTransitive _ hm))
  · exact .inr (.inl subset_rfl)
  exact (h'.2.2.2 _ h.1 hg hm).elim

theorem gaps_equal_or_separate (hs : D ⊆ W) (h : Gap D γ δ) (h' : Gap D γ' δ') :
    δ ⊆ γ' ∨ δ' ⊆ γ ∨ γ = γ' := by
  rcases gaps hs h h' with hc | hc | ⟨hc, -⟩
  exacts [.inl hc, .inr (.inl hc), .inr (.inr hc)]

/-- An interval with number `n` is disjoint from both parts outside the interval
with the same number in any other gap, and also in its own gap. -/
theorem Uses.disjoint (hs : D ⊆ W) (he : Slots W e) (hd : d ∈ W) (hd' : d' ∈ W)
    (h : Uses D e n γ δ a d) (h' : Uses D e n γ' δ' a' d') :
    (d ⊆ γ' ∨ a' ⊆ a) ∧ (d ⊆ d' ∨ δ' ⊆ a) := by
  rcases gaps hs h.1 h'.1 with hl | hg | ⟨rfl, rfl⟩
  · have hu := h.2.2.2.1.trans hl
    exact ⟨.inl hu, .inl (hu.trans (h'.2.1.trans
      ((isOrdinal_aleph1In.mem hd').isTransitive _ h'.2.2.1)))⟩
  · have hu := hg.trans h.2.1
    exact ⟨.inr (((isOrdinal_aleph1In.mem hd').isTransitive _ h'.2.2.1).trans
      (h'.2.2.2.1.trans hu)), .inr hu⟩
  have hm := hs h.1.2.1
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((he _ hm).apply_inj
    (indices hm hd h.2.2.1 h.2.2.2.1) (indices hm hd' h'.2.2.1 h'.2.2.2.1)
    (h.2.2.2.2.trans h'.2.2.2.2.symm))
  exact ⟨.inr subset_rfl, .inl subset_rfl⟩

end TopologyByExample.Forcing.OrbitGap
