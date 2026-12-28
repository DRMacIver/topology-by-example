/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Mandate
public import TopologyByExample.OpenProblems.Resolved.TightModel.PicSyntax
import TopologyByExample.Forcing.Boolean.Minimality

/-!
# Choosing an order by its forced effect

The length of the iteration is supplied by a separate ground
parameter. If there is no suitable forcing of that size the answer
is a one-element order.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel TreePoset StageChoice ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H K N α β θ x y z A B f : ZFSet.{u}}
  {t s r w : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}


variable {C L κ p : ZFSet.{u}} {M : CTM.{u}}

/-- The trivial order, with the same convention for the top. -/
def idleOrder (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V where
  P := {∅}
  le := ZFSet.prod {∅} {∅}
  one := ∅
  P_mem := singleton_mem (empty_mem _)
  le_mem := prod_mem (singleton_mem (empty_mem _)) (singleton_mem (empty_mem _))
  one_mem := empty_mem _
  one_mem_P := ZFSet.mem_singleton.mpr rfl
  le_subset := fun _ h ↦ h
  le_refl := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h⟩
  le_trans := fun _ _ _ h h' ↦ ZFSet.pair_mem_prod.mpr
    ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩
  le_one := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, ZFSet.mem_singleton.mpr rfl⟩

/-- Every condition is the empty set. -/
def Idle (C : ZFSet.{u}) := ∀ p ∈ C, p = ∅

/-- The idle order is proper and satisfies PIC. -/
theorem idle_pic : IsPicIn V (idleOrder V) := by
  have h : Idle (idleOrder V).P := fun _ hp ↦ ZFSet.mem_singleton.mp hp
  apply isPicIn_of_countable
  · intro θ _ _ _ _ K _ _ _ p hp hpk
    refine ⟨p, hp, .refl hp, hp, fun D _ hs hd r hr ↦ ?_⟩
    obtain ⟨q, hq, _⟩ := hd p hp
    have he : q = p := (h q (hs hq)).trans (h p hp).symm
    subst q
    exact ⟨p, ZFSet.mem_inter.mpr ⟨hq, hpk⟩, r, hr.mem_left, .refl hr.mem_left, hr⟩
  intro p hp
  rw [h _ hp]
  exact empty_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In omega_mem_aleph1In

/-- A generic extension by a one-element order has exactly the old sets. -/
theorem idle_extension {Q : ForcingPoset M.carrier} (hi : Idle Q.P) {G : Set ZFSet.{u}}
    (hg : IsGeneric Q G) : (M.extend _ hg).carrier = M.carrier := by
  have he : genericSet Q G = Q.P := by
    refine ZFSet.ext fun p ↦ (mem_genericSet hg.subset).trans ⟨fun h ↦ hg.subset h, fun hp ↦ ?_⟩
    rw [(hi p hp).trans (hi _ Q.one_mem_P).symm]
    exact hg.one_mem
  exact Set.Subset.antisymm
    (genericExtension_subset_of_mem Q hg.subset (Set.Subset.refl _) (he.symm ▸ Q.P_mem))
    (subset_genericExtension Q hg.one_mem)

/-- An eligible response to an argument. -/
def Eligible (φ : ZFFormula) (V : Set ZFSet.{u}) [TransitiveModel V] (κ x C L : ZFSet.{u}) :=
  OrderAt C L ∧ PicAt V C L ∧ HasInjectionIn V C κ ∧ Mandate φ V C L x

/-- Eligibility has a single defining formula. -/
theorem eligible (φ : ZFFormula) (ht : Term t) (hs : Term s) (hr : Term r) (hw : Term w) :
    Uniform fun V _ ρ ↦ Eligible φ V (t V ρ) (s V ρ) (r V ρ) (w V ρ) := by
  apply quaternary (F := fun V _ ↦ Eligible φ V) _ ht hs hr hw
  unfold Eligible
  udef [orderAt, picAt, embeds, mandate φ]

/-- The selected order realizes the demand if it can be met. -/
def Chosen (φ : ZFFormula) (V : Set ZFSet.{u}) [TransitiveModel V] (κ x C L : ZFSet.{u}) :=
  OrderAt C L ∧ PicAt V C L ∧ HasInjectionIn V C κ ∧
    (Mandate φ V C L x ∨ Idle C ∧ ¬ ∃ A ∈ V, ∃ B ∈ V, Eligible φ V κ x A B)

/-- The selection formula, in the variable order used by the maximum principle. -/
theorem chosen (φ : ZFFormula) :
    Uniform.{u} fun V _ ρ ↦ Chosen φ V (ρ 3) (ρ 2) (ρ 1) (ρ 0) := by
  unfold Chosen Idle
  udef [orderAt, picAt, embeds, mandate φ, eligible φ]

/-- Every argument has a response. -/
theorem available (φ : ZFFormula) (V : Set ZFSet.{u}) [TransitiveModel V]
    (hk : ∅ ∈ κ) (x : ZFSet.{u}) :
    ∃ C ∈ V, ∃ L ∈ V, Chosen φ V κ x C L := by
  by_cases h : ∃ C ∈ V, ∃ L ∈ V, Eligible φ V κ x C L
  · obtain ⟨C, hc, L, hl, ho, hp, hs, hd⟩ := h
    exact ⟨C, hc, L, hl, ho, hp, hs, .inl hd⟩
  let Q := idleOrder V
  have hi : Idle Q.P := fun _ hp ↦ ZFSet.mem_singleton.mp hp
  exact ⟨_, Q.P_mem, _, Q.le_mem, order_of Q rfl, (pic_iff Q).mpr idle_pic,
    hasInjectionIn_of_subset Q.P_mem (fun _ hp ↦ (hi _ hp).symm ▸ hk), .inr ⟨hi, h⟩⟩

/-- Any actual solution makes the mandate obligatory. -/
theorem demanded {φ : ZFFormula} {Q : ForcingPoset V}
    (h : Chosen φ V κ x C L) (ho : Q.one = ∅) (hp : IsPicIn V Q)
    (hs : HasInjectionIn V Q.P κ) (hd : Mandate φ V Q.P Q.le x) : Mandate φ V C L x :=
  h.2.2.2.resolve_right fun h' ↦ h'.2
    ⟨_, Q.P_mem, _, Q.le_mem, order_of Q ho, (pic_iff Q).mpr hp, hs, hd⟩

end TopologyByExample.Forcing.TightIteration
