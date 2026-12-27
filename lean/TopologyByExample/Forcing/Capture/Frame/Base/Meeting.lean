/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Meeting a family of dense requirements

A preorder with bounds for countable chains admits a chain meeting each
member of a given family of at most ℵ₁ dense sets. All the data and the
resulting chain belong to the same transitive model. Requirements with
no dense set of solutions may be included in the list.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A I p₀ : ZFSet.{u}}
  {L D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The members of a set are pairwise comparable. -/
def Comparable (L : ZFSet.{u} → ZFSet.{u} → Prop) (U : ZFSet.{u}) : Prop :=
  ∀ p ∈ U, ∀ q ∈ U, L p q ∨ L q p

/-- Dense requirements indexed by a set of size at most ℵ₁ can be met on a chain.
The relation `L p q` means that `p` is at least as strong as `q`. -/
theorem meeting (hA : A ∈ V) (hp₀ : p₀ ∈ A) (hL : Definable2 V L)
    (hrefl : ∀ p ∈ A, L p p) (htrans : ∀ p ∈ A, ∀ q ∈ A, ∀ r ∈ A, L p q → L q r → L p r)
    (hclose : ∀ U ∈ V, U ⊆ A → IsCountableIn V U → Comparable L U → ∃ p ∈ A, ∀ q ∈ U, L p q)
    (hI : I ∈ V) (hi : HasInjectionIn V I (aleph1In V)) (hD : Definable2 V D) :
    ∃ C ∈ V, C ⊆ A ∧ Comparable L C ∧ (∃ p, p ∈ C) ∧
      ∀ i ∈ I, (∀ p ∈ A, ∃ q ∈ A, L q p ∧ D i q) → ∃ q ∈ C, D i q := by
  obtain ⟨f, hf, hff, hfi⟩ := hi
  have h₁ := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  let Step (α r p : ZFSet.{u}) := (∀ β ∈ α, ∀ q ∈ A, ZFSet.pair β q ∈ r → L p q) ∧
    ∀ i ∈ I, ZFSet.pair i α ∈ f → (∀ a ∈ A, ∃ b ∈ A, L b a ∧ D i b) → D i p
  have hstep : Definable3 V Step := by unfold Step; zfdef [hL, hD]
  have hchain {α r} (hα : ZFSet.IsOrdinal α) (hr : ZFSet.IsFunc α A r)
      (hs : ∀ β ∈ α, Step β (restrict r β) (apply r β)) : Comparable L (ran r) := by
    intro p hp q hq
    obtain ⟨β, hβp⟩ := mem_ran.mp hp
    obtain ⟨γ, hγq⟩ := mem_ran.mp hq
    obtain ⟨hβ, hp⟩ := ZFSet.pair_mem_prod.mp (hr.1 hβp)
    obtain ⟨hγ, hq⟩ := ZFSet.pair_mem_prod.mp (hr.1 hγq)
    have hu := isFunction_of_isFunc hr
    rcases (hα.mem hβ).mem_trichotomous (hα.mem hγ) with he | rfl | he
    · right
      rw [← apply_eq_of_mem hu hγq]
      exact (hs γ hγ).1 _ he _ hp (mem_restrict.mpr ⟨hβp, _, he, _, rfl⟩)
    · obtain rfl := hu.2 _ _ _ hβp hγq
      exact .inl (hrefl _ hq)
    · left
      rw [← apply_eq_of_mem hu hβp]
      exact (hs β hβ).1 _ he _ hq (mem_restrict.mpr ⟨hγq, _, he, _, rfl⟩)
  have hsub {α r} (hr : ZFSet.IsFunc α A r) : ran r ⊆ A := by
    intro p hp
    obtain ⟨i, hi⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hr.1 hi)).2
  obtain ⟨g, hg, hs⟩ := exists_ord_seq_of_step h₁ ho hA hp₀ hstep (by
    intro α hα r hr hr' hs
    have hc := hasInjectionIn_trans (ran_mem hr) (trans h₁ hα) omega_mem
      (hasInjectionIn_ran_of_func (trans h₁ hα) hr hr') (isCountableIn_of_mem_aleph1In hα)
    obtain ⟨p, hp, he⟩ := hclose _ (ran_mem hr) (hsub hr') hc (hchain (ho.mem hα) hr' hs)
    by_cases h : ∃ i ∈ I, ZFSet.pair i α ∈ f ∧ ∀ a ∈ A, ∃ b ∈ A, L b a ∧ D i b
    · obtain ⟨i, hi, hiα, hd⟩ := h
      obtain ⟨q, hq, hqp, hqi⟩ := hd p hp
      refine ⟨q, hq, fun β _ b hb hβ ↦ htrans _ hq _ hp _ hb hqp (he _ (mem_ran.mpr
        ⟨β, hβ⟩)), ?_⟩
      intro j hj hjα _
      exact hfi _ hi _ hj _ hα hiα hjα ▸ hqi
    · exact ⟨_, hp, fun β _ b _ hβ ↦ he _ (mem_ran.mpr ⟨β, hβ⟩),
        fun i hi hiα hd ↦ (h ⟨i, hi, hiα, hd⟩).elim⟩)
  obtain ⟨hg, hgf⟩ := (mem_funsIn h₁ hA).mp hg
  have hmem {α} (hα : α ∈ aleph1In V) : apply g α ∈ ran g :=
    mem_ran.mpr ⟨α, pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hα)⟩
  refine ⟨_, ran_mem hg, hsub hgf, hchain ho hgf hs,
    ⟨_, hmem (omega_subset_aleph1In ZFSet.omega_zero)⟩, ?_⟩
  intro i hi hd
  obtain ⟨α, hiα, -⟩ := hff.2 i hi
  have hα := (ZFSet.pair_mem_prod.mp (hff.1 hiα)).2
  exact ⟨_, hmem hα, (hs α hα).2 i hi hiα hd⟩

end TopologyByExample.Forcing.Capture
