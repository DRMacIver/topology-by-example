/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Truth
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Classes of names giving extensions of ZF

Ordinary and symmetric extensions use the same separation, powerset and
collection arguments. The one subtle closure property is covering. Given a
ground set of admissible names we need an admissible name whose value
contains all their values. In a symmetric extension the given set itself
may have no support. Its orbit supplies such a cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M}
  {H : ZFSet.{u} → Prop} {G : Set ZFSet.{u}} {τ σ p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}

/-- Keep an entry of `τ` under every refinement forcing the desired property.
Only immediate subnames of `τ` occur in the new name. -/
def sepName (P : ForcingPoset M) (H : ZFSet.{u} → Prop) (τ : ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun σ p ↦ (∃ q ∈ P.P, ZFSet.pair σ q ∈ τ ∧ P.Le p q) ∧
    ForcesOver P H φ p (envCons σ ρ)) (dom τ) P.P

theorem sepName_mem (P : ForcingPoset M) (hH : Definable1 M H) (hτ : τ ∈ M)
    (φ : ZFFormula) (hρ : ∀ i, ρ i ∈ M) : sepName P H τ φ ρ ∈ M := by
  have hp := P.P_mem
  have hf := definable2_forcesOver P hH φ hρ
  exact pairSep_mem (by zfdef [definable_le P, hf]) (dom_mem hτ) hp

theorem entry_sepName {φ : ZFFormula} :
    ZFSet.pair σ p ∈ sepName P H τ φ ρ ↔
      (∃ q ∈ P.P, ZFSet.pair σ q ∈ τ ∧ P.Le p q) ∧ ForcesOver P H φ p (envCons σ ρ) := by
  constructor
  · intro h
    obtain ⟨_, _, _, _, he, hr⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hr
  · rintro ⟨⟨q, hq, hσ, hpq⟩, hf⟩
    exact ZFSet.mem_pairSep.mpr
      ⟨σ, mem_dom.mpr ⟨q, hσ⟩, p, hf.mem_P, rfl, ⟨q, hq, hσ, hpq⟩, hf⟩

/-- Closure properties sufficient for the interpretations of the names
satisfying `H` to form a model of ZF. -/
structure IsNameDomain (P : ForcingPoset M) (H : ZFSet.{u} → Prop) : Prop where
  /-- Admissibility is definable over the ground. -/
  definable : Definable1 M H
  /-- Admissible objects in the ground are names. -/
  name : ∀ τ ∈ M, H τ → IsName P.P τ
  /-- Heredity gives transitivity of the extension. -/
  child : ∀ ⦃τ σ⦄, τ ∈ M → H τ → σ ∈ dom τ → H σ
  /-- Every ground element has its usual name. -/
  ground : ∀ ⦃x⦄, x ∈ M → H (check P.one x)
  /-- Pairing is admissible. -/
  pair : ∀ ⦃σ τ⦄, σ ∈ M → H σ → τ ∈ M → H τ → H (upairName P.one σ τ)
  /-- Union is admissible. -/
  union : ∀ ⦃τ⦄, τ ∈ M → H τ → H (unionName P τ)
  /-- Closure under definable cuts with admissible parameters. -/
  cut : ∀ ⦃τ⦄, τ ∈ M → H τ → ∀ (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}),
    (∀ i, ρ i ∈ M) → (∀ i, H (ρ i)) → H (sepName P H τ φ ρ)
  /-- Covering, used both for powerset and for collection. -/
  cover : ∀ ⦃B : ZFSet.{u}⦄, B ∈ M → (∀ σ ∈ B, H σ) →
    ∃ τ ∈ M, H τ ∧ ∀ σ ∈ B, ZFSet.pair σ P.one ∈ τ

namespace IsNameDomain

/-- All names form the domain for ordinary forcing. -/
theorem all (P : ForcingPoset M) : IsNameDomain P (IsName P.P) where
  definable := definable1_isName P.P_mem
  name _ _ h := h
  child _ _ _ h hx := by
    obtain ⟨q, hq⟩ := mem_dom.mp hx
    exact (h.of_pair_mem hq).1
  ground x _ := isName_check P.one_mem_P x
  pair _ _ _ hσ _ hτ := isName_upairName P.one_mem_P hσ hτ
  union _ _ hτ := isName_unionName P hτ
  cut _ _ hτ _ _ _ _ := isName_iff.mpr fun _ hz ↦ by
    obtain ⟨σ, _, p, hp, rfl, ⟨_, _, he, _⟩, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨σ, p, rfl, hp, (hτ.of_pair_mem he).1⟩
  cover B hb h := by
    refine ⟨ZFSet.prod B {P.one}, prod_mem hb (singleton_mem P.one_mem), ?_,
      fun σ hσ ↦ ZFSet.pair_mem_prod.mpr ⟨hσ, ZFSet.mem_singleton.mpr rfl⟩⟩
    refine isName_iff.mpr fun _ hz ↦ ?_
    obtain ⟨σ, hσ, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp hp
    exact ⟨σ, _, rfl, P.one_mem_P, h σ hσ⟩

variable (D : IsNameDomain P H)
include D

theorem transitive (G : Set ZFSet.{u}) : IsTransitiveClass (nameExtension M H G) := by
  rintro _ _ ⟨τ, hm, ht, rfl⟩ hx
  obtain ⟨σ, p, he, _, rfl⟩ := mem_val.mp hx
  have hs := mem_dom.mpr ⟨p, he⟩
  exact ⟨σ, trans (dom_mem hm) hs, D.child hm ht hs, rfl⟩

theorem subset (hone : P.one ∈ G) : M ⊆ nameExtension M H G :=
  fun x hx ↦ ⟨_, check_mem P.one_mem hx, D.ground hx, val_check hone x⟩

theorem subset_generic (G : Set ZFSet.{u}) :
    nameExtension M H G ⊆ genericExtension M P.P G := by
  rintro _ ⟨τ, hm, ht, rfl⟩
  exact ⟨τ, hm, D.name τ hm ht, rfl⟩

theorem truth (hG : IsGeneric P G) (φ : ZFFormula)
    (hρ : ∀ i, ρ i ∈ M) (hH : ∀ i, H (ρ i)) :
    Realize (nameExtension M H G) φ (val G ∘ ρ) ↔ ∃ p ∈ G, ForcesOver P H φ p ρ :=
  truth_over hG D.definable D.name φ hρ hH

theorem mem_sep (hG : IsGeneric P G) (hm : τ ∈ M) (ht : H τ) (φ : ZFFormula)
    (hρ : ∀ i, ρ i ∈ M) (hH : ∀ i, H (ρ i)) {x : ZFSet.{u}} :
    x ∈ val G (sepName P H τ φ ρ) ↔
      x ∈ val G τ ∧ Realize (nameExtension M H G) φ (envCons x (val G ∘ ρ)) := by
  have hiff : ∀ σ ∈ dom τ, Realize (nameExtension M H G) φ (envCons (val G σ) (val G ∘ ρ)) ↔
      ∃ p ∈ G, ForcesOver P H φ p (envCons σ ρ) := by
    intro σ hσ
    rw [show envCons (val G σ) (val G ∘ ρ) = val G ∘ envCons σ ρ from
      funext fun i ↦ by cases i <;> rfl]
    exact D.truth hG φ (fun | 0 => trans (dom_mem hm) hσ | i+1 => hρ i)
      (fun | 0 => D.child hm ht hσ | i+1 => hH i)
  constructor
  · intro hx
    obtain ⟨σ, p, he, hp, rfl⟩ := mem_val.mp hx
    obtain ⟨⟨q, hq, he', hpq⟩, hf⟩ := entry_sepName.mp he
    exact ⟨mem_val.mpr ⟨σ, q, he', hG.upward hp hq hpq, rfl⟩,
      (hiff σ (mem_dom.mpr ⟨q, he'⟩)).mpr ⟨p, hp, hf⟩⟩
  · rintro ⟨hx, hf⟩
    obtain ⟨σ, q, he, hq, rfl⟩ := mem_val.mp hx
    obtain ⟨p, hp, hf⟩ := (hiff σ (mem_dom.mpr ⟨q, he⟩)).mp hf
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact mem_val.mpr ⟨σ, r, entry_sepName.mpr ⟨⟨q, hG.subset hq, he, hrq⟩, hf.mono hrp⟩,
      hr, rfl⟩

end IsNameDomain

end TopologyByExample.Forcing
