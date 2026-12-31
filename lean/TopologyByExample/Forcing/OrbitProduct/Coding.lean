/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Cardinals.FiniteMaps
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Capture.Steps.Branch.Bijection
import TopologyByExample.Forcing.Definability.Choice

/-!
# Labels for a finite support product

The coordinates are the finite subsets of the first uncountable ordinal. Number the finite
partial functions from the coordinates to this ordinal bijectively, giving the empty function
the label zero. A missing coordinate evaluates to zero. Explicit zero entries are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitProduct

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {e i d a : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "Γ" => finSubsetsIn V W

/-- A labelling of the product with the weakest condition first. -/
structure Codes (V : Set ZFSet.{u}) [TransitiveModel V] (e : ZFSet.{u}) : Prop where
  /-- The labelling belongs to the model. -/
  mem : e ∈ V
  /-- Each condition has a unique label. -/
  bij : IsBijection (aleph1In V)
    (finPartialFunsIn V (finSubsetsIn V (aleph1In V)) (aleph1In V)) e
  /-- Zero names the empty partial function. -/
  zero : apply e ∅ = ∅

/-- The labelling is unchanged if the first uncountable ordinal is unchanged. -/
theorem Codes.up (he : Codes V e) {V' : Set ZFSet.{u}} [TransitiveModel V']
    (hs : V ⊆ V') (ho : aleph1In V' = W) : Codes V' e := by
  refine ⟨hs he.mem, ?_, he.zero⟩
  have hw := aleph1In_mem (M := V)
  rw [ho, finSubsetsIn_eq_of_subset hs hw, finPartialFunsIn_eq_of_subset hs
    (finSubsetsIn_mem hw) hw]
  exact he.bij

private theorem pointed {A B : ZFSet.{u}} (ha : A ∈ V) (hb : B ∈ V)
    (h0 : ∅ ∈ A) (h1 : ∅ ∈ B) (h : HasBijectionIn V A B) :
    ∃ e ∈ V, IsBijection A B e ∧ apply e ∅ = ∅ := by
  classical
  obtain ⟨f, hf, hinj, _, hs⟩ := h
  obtain ⟨t, ht, htf⟩ := hs ∅ h1
  have htv := trans ha ht
  let σ := Equiv.swap (∅ : ZFSet.{u}) t
  have hm {x} (hx : x ∈ A) : σ x ∈ A := by
    simp only [σ, Equiv.swap_apply_def]
    split_ifs <;> assumption
  have hp : Definable2 V (fun x y ↦ y = apply f (σ x)) := by
    suffices h : Definable2 V (fun x y ↦ (x = ∅ ∧ y = apply f t) ∨
        (x ≠ ∅ ∧ x = t ∧ y = apply f ∅) ∨ (x ≠ ∅ ∧ x ≠ t ∧ y = apply f x)) from
      h.of_iff fun ρ _ ↦ by
        simp only [σ, Equiv.swap_apply_def]
        split_ifs <;> tauto
    zfdef
  obtain ⟨e, he, hfun, hval⟩ := exists_selector_of_definable ha hb hp fun x hx ↦
    ⟨_, apply_mem_codomain hinj.1 (hm hx), rfl⟩
  refine ⟨e, he, ⟨isInjection_of_apply_inj hfun ?_, hfun, ?_⟩, ?_⟩
  · intro x hx y hy heq
    rw [hval _ hx, hval _ hy] at heq
    exact σ.injective (hinj.apply_inj (hm hx) (hm hy) heq)
  · intro b hb'
    obtain ⟨a, ha', hab⟩ := hs b hb'
    refine ⟨_, hm ha', (pair_mem_iff_apply_eq hfun (hm ha')).mpr ?_⟩
    rw [hval _ (hm ha'), show σ (σ a) = a by simp [σ]]
    exact apply_eq_of_mem (isFunction_of_isFunc hinj.1) hab
  · rw [hval _ h0, show σ ∅ = t from Equiv.swap_apply_left _ _]
    exact apply_eq_of_mem (isFunction_of_isFunc hinj.1) htf

/-- Such a numbering exists in every model. -/
theorem exists_codes (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ e, Codes V e := by
  have hw := aleph1In_mem (M := V)
  have hg := finSubsetsIn_mem hw
  have hp := finPartialFunsIn_mem hg hw
  have h0 := empty_mem_finSubsetsIn hw
  have hl : HasInjectionIn V (aleph1In V) (finPartialFunsIn V
      (finSubsetsIn V (aleph1In V)) (aleph1In V)) := by
    refine hasInjectionIn_of_selector (P := fun i p ↦ ZFSet.pair ∅ i ∈ p) hw hp
      (by zfdef) (fun i hi ↦ ?_) ?_
    · refine ⟨{ZFSet.pair ∅ i}, (mem_finPartialFunsIn_iff hg hw).mpr
        ⟨singleton_mem_finSubsetsIn (prod_mem hg hw) (ZFSet.pair_mem_prod.mpr ⟨h0, hi⟩),
          fun z hz ↦ ⟨_, _, ZFSet.mem_singleton.mp hz⟩, ?_⟩, ZFSet.mem_singleton.mpr rfl⟩
      intro _ _ _ h h'
      exact (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp h).trans
        (ZFSet.mem_singleton.mp h').symm)).2
    · intro i _ j _ p h h1 h2
      exact ((mem_finPartialFunsIn_iff hg hw).mp h).2.2 _ _ _ h1 h2
  have hi := hasInjectionIn_refl hw
  have hr := hasInjectionIn_finPartialFunsIn hg hw hw isCardinalIn_aleph1In
    omega_subset_aleph1In (hasInjectionIn_finSubsetsIn hw hw isCardinalIn_aleph1In
      omega_subset_aleph1In hi) hi
  obtain ⟨e, he, hb, hzero⟩ := pointed hw hp (omega_subset_aleph1In ZFSet.omega_zero)
    (empty_mem_finPartialFunsIn hg hw) (CaptureBranch.bijection_of_injections hw hp hl hr)
  exact ⟨e, he, hb, hzero⟩

namespace Codes

variable (he : Codes V e)
include he

theorem cond (hi : i ∈ W) : apply e i ∈ finPartialFunsIn V Γ W :=
  apply_mem_codomain he.bij.1.1 hi

theorem sub (hi : i ∈ W) : apply e i ⊆ ZFSet.prod Γ W :=
  ((mem_finPartialFunsIn (finSubsetsIn_mem aleph1In_mem) aleph1In_mem).mp (he.cond hi)).2.1

theorem fn (hi : i ∈ W) : IsFunction (apply e i) :=
  ((mem_finPartialFunsIn (finSubsetsIn_mem aleph1In_mem) aleph1In_mem).mp (he.cond hi)).2.2.1

theorem finite (hi : i ∈ W) : {x | x ∈ dom (apply e i)}.Finite :=
  ((mem_finPartialFunsIn (finSubsetsIn_mem aleph1In_mem) aleph1In_mem).mp
    (he.cond hi)).2.2.2.finite

theorem dom_sub (hi : i ∈ W) : dom (apply e i) ⊆ Γ := fun _ hd ↦
  (ZFSet.pair_mem_prod.mp (he.sub hi (pair_apply_mem (he.fn hi) hd))).1

theorem value (hi : i ∈ W) (d : ZFSet.{u}) : apply (apply e i) d ∈ W := by
  by_cases h : d ∈ dom (apply e i)
  · exact (ZFSet.pair_mem_prod.mp (he.sub hi (pair_apply_mem (he.fn hi) h))).2
  rw [apply_eq_empty_of_notMem_dom h]
  exact omega_subset_aleph1In ZFSet.omega_zero

/-- Prescribe the values and the exact finite domain, without a definability hypothesis. -/
theorem realize {s : Set ZFSet.{u}} (hs : s.Finite) (hsg : ∀ d ∈ s, d ∈ Γ)
    (f : ZFSet.{u} → ZFSet.{u}) (hf : ∀ d ∈ s, f d ∈ W) :
    ∃ i ∈ W, ∀ d a, ZFSet.pair d a ∈ apply e i ↔ d ∈ s ∧ f d = a := by
  obtain ⟨p, hp, hp'⟩ := exists_mem_finSubsetsIn
    (prod_mem (finSubsetsIn_mem (aleph1In_mem (M := V))) aleph1In_mem)
    (hs.image fun d ↦ ZFSet.pair d (f d)) fun z hz ↦ by
      obtain ⟨d, hd, rfl⟩ := hz
      exact ZFSet.pair_mem_prod.mpr ⟨hsg d hd, hf d hd⟩
  have hm (d a) : ZFSet.pair d a ∈ p ↔ d ∈ s ∧ f d = a := by
    rw [hp']
    exact ⟨fun ⟨b, hb, heq⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hb, rfl⟩, fun h ↦ ⟨d, h.1, h.2 ▸ rfl⟩⟩
  have hfn : IsFunction p := by
    refine ⟨fun z hz ↦ ?_, fun _ _ _ hx hy ↦
      ((hm _ _).mp hx).2.symm.trans ((hm _ _).mp hy).2⟩
    obtain ⟨d, _, heq⟩ := (hp' z).mp hz
    exact ⟨_, _, heq.symm⟩
  obtain ⟨i, hi, h⟩ := he.bij.2.2 p
    ((mem_finPartialFunsIn_iff (finSubsetsIn_mem aleph1In_mem) aleph1In_mem).mpr ⟨hp, hfn⟩)
  exact ⟨i, hi, by rwa [apply_eq_of_mem (isFunction_of_isFunc he.bij.1.1) h]⟩

end Codes

end TopologyByExample.Forcing.OrbitProduct
