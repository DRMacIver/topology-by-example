/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Orbit
public import TopologyByExample.Forcing.Extension.Closure

/-!
# ZF in a symmetric extension

A common support for the parameters of an instance of Separation needs
only to control the free variables of its formula. In particular, the
infinite assignment need not have a common support. Covering by orbits
then gives both powerset and collection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.System

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {P : ForcingPoset M} {S : System P}
  {x y : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem HS.upair (hx : S.HS x) (hy : S.HS y) : S.HS (upairName P.one x y) := by
  obtain ⟨a, ha, hs⟩ := hx.supported
  obtain ⟨b, hb, ht⟩ := hy.supported
  refine HS.intro (upair_mem (pair_mem hx.mem P.one_mem) (pair_mem hy.mem P.one_mem))
    (supported_of_entries (S.basis.union ha hb)
      (isName_upairName P.one_mem_P hx.name hy.name) ?_) ?_
  · intro π hp hf t p he
    rcases ZFSet.mem_pair.mp he with he | he
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [hs π hp hf.left, π.map_one]
      exact ZFSet.mem_pair.mpr (.inl rfl)
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [ht π hp hf.right, π.map_one]
      exact ZFSet.mem_pair.mpr (.inr rfl)
  · intro z hz
    rcases ZFSet.mem_pair.mp hz with rfl | rfl
    · exact ⟨_, _, rfl, P.one_mem_P, hx⟩
    · exact ⟨_, _, rfl, P.one_mem_P, hy⟩

theorem Supports.union {a : ZFSet.{u}} (hs : S.Supports a x)
    (ha : a ∈ S.basis.sets) (hx : S.HS x) : S.Supports a (unionName P x) := by
  refine supports_of_entries ha (isName_unionName P hx.name) ?_
  intro π hp hf t r he
  obtain ⟨σ, p, q, hσ, ht, hrp, hrq⟩ := entry_unionName.mp he
  have h := π.entry_autName hσ hrp.mem_right
  rw [hs π hp hf] at h
  exact entry_unionName.mpr ⟨_, _, _, h, π.entry_autName ht hrq.mem_right,
    (π.le_iff _ hrp.mem_left _ hrp.mem_right).mp hrp,
    (π.le_iff _ hrq.mem_left _ hrq.mem_right).mp hrq⟩

theorem HS.union (hx : S.HS x) : S.HS (unionName P x) := by
  obtain ⟨a, ha, hs⟩ := hx.supported
  refine HS.intro (unionName_mem P hx.mem)
    ⟨a, ha, hs.union ha hx⟩ ?_
  · intro z hz
    obtain ⟨t, _, p, hp, rfl, _, _, _, _, _, _, hσ, ht, _, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨t, p, rfl, hp, (hx.entry hσ).entry ht⟩

/-- Simultaneously support a finite initial segment of an assignment. -/
theorem support_params {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, S.HS (ρ i)) (n : ℕ) :
    ∃ a ∈ S.basis.sets, ∀ i < n, S.Supports a (ρ i) := by
  induction n with
  | zero => exact ⟨∅, S.basis.empty, by simp⟩
  | succ n ih =>
    obtain ⟨a, ha, h⟩ := ih
    obtain ⟨b, hb, k⟩ := (hρ n).supported
    refine ⟨a ∪ b, S.basis.union ha hb, fun i hi π hp hf ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
    · exact h i hi π hp hf.left
    · exact k π hp hf.right

/-- Symmetry for formulas whose quantifiers range over hereditarily symmetric names. -/
theorem Preserves.forces {π : PosetAutomorphism P} (hp : S.Preserves π)
    {φ : ZFFormula} {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, S.HS (ρ i))
    (h : ForcesOver P S.HS φ p ρ) :
    ForcesOver P S.HS φ (apply π.fn p) (π.autName ∘ ρ) :=
  (π.forcesOver_autName_iff (H := S.HS) (fun _ _ hn ↦ hn.name)
    (fun _ _ hn ↦ hn.rename hp) (fun _ _ hn ↦ hn.rename hp.symm)
    φ h.mem_P (fun i ↦ (hρ i).mem) hρ).mp h

theorem HS.cut (hx : S.HS x) (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, S.HS (ρ i)) : S.HS (sepName P S.HS x φ ρ) := by
  obtain ⟨a, ha, hs⟩ := hx.supported
  obtain ⟨b, hb, ht⟩ := support_params hρ φ.freeBound
  have he : ∀ z ∈ sepName P S.HS x φ ρ, ∃ t p, z = ZFSet.pair t p ∧ p ∈ P.P ∧ S.HS t := by
    intro z hz
    obtain ⟨t, h, p, hp, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨t, p, rfl, hp, hx.child h⟩
  have hn : IsName P.P (sepName P S.HS x φ ρ) := isName_iff.mpr fun z hz ↦ by
    obtain ⟨t, p, rfl, hp, h⟩ := he z hz
    exact ⟨t, p, rfl, hp, h.name⟩
  refine HS.intro (sepName_mem P S.definable_hs hx.mem φ (fun i ↦ (hρ i).mem))
    (supported_of_entries (S.basis.union ha hb) hn ?_) he
  intro π hp hf t p h
  obtain ⟨⟨q, hq, hq', hpq⟩, hF⟩ := entry_sepName.mp h
  have hi := π.entry_autName hq' hq
  rw [hs π hp hf.left] at hi
  have hν : ∀ i, S.HS (envCons t ρ i) := fun | 0 => hx.entry hq' | i+1 => hρ i
  refine entry_sepName.mpr ⟨⟨_, π.apply_mem_P hq, hi,
    (π.le_iff _ hpq.mem_left _ hq).mp hpq⟩, (hp.forces hν hF).congr ?_⟩
  intro i hi'
  cases i with
  | zero => rfl
  | succ i => exact ht i (by omega) π hp hf.right

/-- Hereditarily symmetric names satisfy the common name-domain conditions. -/
theorem domain (S : System P) : IsNameDomain P S.HS where
  definable := S.definable_hs
  name _ _ h := h.name
  child _ _ _ h ht := h.child ht
  ground _ := S.hs_check
  pair _ _ _ hx _ hy := hx.upair hy
  union _ _ hx := hx.union
  cut _ _ hx φ _ _ hρ := hx.cut φ hρ
  cover _ := cover

/-- The intermediate model consisting of values of hereditarily symmetric names. -/
def extension (S : System P) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  nameExtension M S.HS G

theorem mem_extension : x ∈ S.extension G ↔ ∃ τ, S.HS τ ∧ val G τ = x :=
  ⟨fun ⟨τ, _, h, e⟩ ↦ ⟨τ, h, e⟩, fun ⟨τ, h, e⟩ ↦ ⟨τ, h.mem, h, e⟩⟩

theorem HS.val_mem (h : S.HS x) (G : Set ZFSet.{u}) : val G x ∈ S.extension G :=
  mem_extension.mpr ⟨x, h, rfl⟩

theorem subset (S : System P) (hG : IsGeneric P G) : M ⊆ S.extension G :=
  S.domain.subset hG.one_mem

theorem subset_generic (S : System P) (G : Set ZFSet.{u}) :
    S.extension G ⊆ genericExtension M P.P G := S.domain.subset_generic G

/-- The truth lemma for the symmetric extension. -/
theorem truth (S : System P) (hG : IsGeneric P G) (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, S.HS (ρ i)) :
    Realize (S.extension G) φ (val G ∘ ρ) ↔ ∃ p ∈ G, ForcesOver P S.HS φ p ρ :=
  S.domain.truth hG φ (fun i ↦ (hρ i).mem) hρ

/-- The symmetric extension of a ZF ground is a transitive model of ZF. -/
theorem model (S : System P) (hG : IsGeneric P G) : TransitiveZF (S.extension G) :=
  S.domain.model hG

theorem countable (S : System P) (hM : M.Countable) (G : Set ZFSet.{u}) :
    (S.extension G).Countable :=
  (countable_genericExtension hM P.P G).mono (S.subset_generic G)

/-- Bundle the symmetric extension of a countable ground. -/
def extend {Δ : Set ZFSet.{u} → Prop} {M : CTMOf Δ}
    {P : ForcingPoset M.carrier} (S : System P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    CTMOf NoExtra where
  carrier := S.extension G
  model := { toTransitiveZF := S.model hG, holds := trivial }
  countable := S.countable M.countable G

end TopologyByExample.Forcing.Symmetric.System
