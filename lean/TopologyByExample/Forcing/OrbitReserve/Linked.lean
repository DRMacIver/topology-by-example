/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitProduct.Centred
public import TopologyByExample.Forcing.Preservation.PropertyK
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.FormulaMeta.Apply

/-!
# Testing a product of preorders

For two relations on the first uncountable ordinal this test is equivalent
to the countable chain condition of their product. Its first-order form
will be used to choose the free stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel OrbitProduct

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I R S T X w i j : ZFSet.{u}} {P Q U : ForcingPoset V}

local notation "W" => aleph1In V

open TreePoset

/-- Every family with one pair for each index has a compatible pair at
two different indices. -/
@[expose] def Linked (V : Set ZFSet.{u}) (I R S : ZFSet.{u}) : Prop :=
  ∀ f ∈ V, (∀ i ∈ I, ∃ a ∈ I, ∃ b ∈ I, ZFSet.pair i (ZFSet.pair a b) ∈ f) →
    ∃ i ∈ I, ∃ j ∈ I, i ≠ j ∧ ∃ a ∈ I, ∃ b ∈ I, ∃ x ∈ I, ∃ y ∈ I,
      ZFSet.pair i (ZFSet.pair a b) ∈ f ∧ ZFSet.pair j (ZFSet.pair x y) ∈ f ∧
        Meet I R a x ∧ Meet I S b y

theorem uniform_linked : Uniform.{u} fun V _ ρ ↦ Linked V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Linked Meet
  uform_auto

theorem Linked.ccc (h : Linked V W P.le Q.le) (hp : P.P = W) (hq : Q.P = W) :
    HasCCC V (prodPoset P Q) := by
  intro A ha hA
  by_contra hu
  obtain ⟨f, hf, hff, hfi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn ha hu
  have hall (i) (hi : i ∈ W) : ∃ a ∈ W, ∃ b ∈ W, ZFSet.pair i (ZFSet.pair a b) ∈ f := by
    obtain ⟨v, hv, -⟩ := hff.2 _ hi
    have hmem : v ∈ ZFSet.prod P.P Q.P := hA.1 (ZFSet.pair_mem_prod.mp (hff.1 hv)).2
    rw [hp, hq] at hmem
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hmem
    exact ⟨_, ha, _, hb, hv⟩
  obtain ⟨i, hi, j, hj, hn, a, ha, b, hb, x, hx, y, hy, h₁, h₂, h₃, h₄⟩ := h f hf hall
  have hab := (ZFSet.pair_mem_prod.mp (hff.1 h₁)).2
  have hxy := (ZFSet.pair_mem_prod.mp (hff.1 h₂)).2
  apply hA.2 _ hab _ hxy (fun he ↦ hn (hfi _ hi _ hj _ hab h₁ (he.symm ▸ h₂)))
  rw [← hp] at ha hx h₃
  rw [← hq] at hb hy h₄
  exact (prodPoset_compat_iff ha hb hx hy).mpr ⟨h₃, h₄⟩

theorem linked_of_ccc (h : HasCCC V (prodPoset P Q)) (hp : P.P = W) (hq : Q.P = W) :
    Linked V W P.le Q.le := by
  intro f hf hall
  by_contra hbad
  apply not_isCountableIn_aleph1In (M := V)
  refine h.countable_of_incompatible aleph1In_mem (R := fun i p ↦ ZFSet.pair i p ∈ f)
    (by zfdef) (fun i hi ↦ ?_) ?_
  · obtain ⟨a, ha, b, hb, h⟩ := hall i hi
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp.symm ▸ ha, hq.symm ▸ hb⟩, h⟩
  intro i hi j hj p hh q hk h₁ h₂ h₃
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hh
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hk
  obtain ⟨hu, hv⟩ := (prodPoset_compat_iff ha hb hx hy).mp h₃
  by_contra hn
  exact hbad ⟨i, hi, j, hj, hn, _, hp ▸ ha, _, hq ▸ hb, _, hp ▸ hx, _, hq ▸ hy, h₁, h₂,
    show Meet W P.le a x from hp ▸ (show Meet P.P P.le a x from hu),
    show Meet W Q.le b y from hq ▸ (show Meet Q.P Q.le b y from hv)⟩

end TopologyByExample.Forcing.OrbitReserve
