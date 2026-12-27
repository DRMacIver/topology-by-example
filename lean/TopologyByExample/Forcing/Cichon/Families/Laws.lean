/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Covers
public import TopologyByExample.Forcing.Cichon.Families.Regions

/-!
# Sigma-ideal laws from the cardinal bounds

An uncountable lower bound on uniformity puts every countable subset in
the ideal. An uncountable lower bound on additivity puts every countable
union of members in the ideal. Countability, sets of points and families
are all internal to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet Cardinal

/-- Laws of an internal proper σ-ideal containing all countable sets. -/
structure SigmaIdealIn (N : Set ZFSet.{u}) (X : ZFSet.{u}) (J : ZFSet.{u} → Prop) : Prop where
  /-- The point space is internal. -/
  space : X ∈ N
  /-- All members are subsets of the point space. -/
  subset : ∀ {S}, J S → S ⊆ X
  /-- Downward closure. -/
  mono : ∀ {A S}, A ⊆ S → J S → J A
  /-- The entire space is outside the ideal. -/
  proper : ¬ J X
  /-- All internal countable subsets belong to the ideal. -/
  countable : ∀ {S}, S ∈ N → S ⊆ X → IsCountableIn N S → J S
  /-- Countable unions of internal families of members belong to the ideal. -/
  union : ∀ {F}, F ∈ N → IsCountableIn N F → (∀ S ∈ F, J S) → J (sUnion F)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X : ZFSet.{u}} {J : ZFSet.{u} → Prop}

theorem SigmaIdealIn.singleton (h : SigmaIdealIn N X J) {x : ZFSet.{u}} (hx : x ∈ X) :
    J {x} := by
  have hm := TransitiveModel.trans h.space hx
  exact h.countable (TransitiveModel.singleton_mem hm)
    (fun _ hy => (mem_singleton.mp hy).symm ▸ hx) (isCountableIn_singleton hm)

omit [TransitiveModel N] in
theorem SigmaIdealIn.union_iff (h : SigmaIdealIn N X J) {F : ZFSet.{u}} (hf : F ∈ N)
    (hc : IsCountableIn N F) : J (sUnion F) ↔ ∀ S ∈ F, J S :=
  ⟨fun hu S hs => h.mono (fun _ hx => mem_sUnion.mpr ⟨S, hs, hx⟩) hu, h.union hf hc⟩

theorem Presentation.sigmaIdeal {r : (ℕ → ℕ) → (ℕ → ℕ) → Prop} {p a b : ZFSet.{u}}
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (h : Presentation N r X p R J)
    (ha : LeastSizeIn N (AdditiveIn N J) a) (hn : LeastSizeIn N (NonIn X J) b)
    (haω : omega ∈ a) (hbω : omega ∈ b) : SigmaIdealIn N X J := by
  have mono {A S : ZFSet.{u}} (hs : A ⊆ S) (hj : J S) : J A := by
    obtain ⟨c, hc, he⟩ := (h.basis_region S).mp hj
    exact (h.basis_region A).mpr ⟨c, hc, fun _ hx => he (hs hx)⟩
  refine ⟨h.space, fun {_} hs => ((h.basis _).mp hs).1, mono, ?_, ?_, ?_⟩
  · obtain ⟨S, _, _, hs, he⟩ := hn.2.2.1
    exact fun hj => he (mono hs hj)
  · intro S hs hsub hc
    by_contra hj
    exact hn.2.2.2 omega hbω ⟨S, hs, hc, hsub, hj⟩
  · intro F hf hc hj
    by_contra hu
    refine ha.2.2.2 omega haω ⟨F, hf, hc, hj, fun A _ hA => ?_⟩
    by_contra! he
    refine hu (mono ?_ hA)
    intro z hz
    obtain ⟨S, hs, hm⟩ := mem_sUnion.mp hz
    exact he S hs hm

theorem Hull.omega_below (s : Hull.{u}) {κ : Cardinal.{u}} (h : ℵ₀ < κ) :
    ZFSet.omega ∈ s.π κ.ord.toZFSet := by
  rw [← s.omega, s.mem_iff s.omega_mem]
  refine Ordinal.mem_toZFSet_iff.mpr ⟨rank ZFSet.omega, Cardinal.lt_ord.mpr ?_,
    isOrdinal_omega.toZFSet_rank_eq⟩
  have he := Ordinal.card_toZFSet (rank (ZFSet.omega : ZFSet.{u}))
  rw [isOrdinal_omega.toZFSet_rank_eq, card_omega] at he
  exact he ▸ h

end TopologyByExample.Forcing.Reflection
