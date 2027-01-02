/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.AtomicTruth
public import TopologyByExample.Forcing.Forces.Witness
public import TopologyByExample.Forcing.Logic.QuotientIso
public import TopologyByExample.Forcing.Logic.Provable

/-!
# The truth lemma

A formula holds in the generic extension `M[G]` if and only if some condition in `G` forces it.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The generalization to a class of names and the reduction to the truth
lemma for the quotient of names were written by Codex (OpenAI's AI model)
working under his direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- The extension obtained by interpreting the names satisfying `H` in `M`. -/
def nameExtension (M : Set ZFSet.{u}) (H : ZFSet.{u} → Prop) (G : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  { x | ∃ τ ∈ M, H τ ∧ val G τ = x }

namespace NameClass

variable {P : ForcingPoset M} {H : ZFSet.{u} → Prop} {G : Set ZFSet.{u}} (D : NameClass P H)

include D in
theorem nonempty (G : Set ZFSet.{u}) : (nameExtension M H G).Nonempty := by
  obtain ⟨x, hx, hh⟩ := D.inhabited
  exact ⟨_, x, hx, hh, rfl⟩

/-- Evaluation into the ordinary extension as a membership structure. -/
def evaluate (G : Set ZFSet.{u}) (x : D.semantics.Name) :
    (MembershipModel.ofClass _ (D.nonempty G)).Domain :=
  ⟨val G x.val, x.val, x.property.1, x.property.2, rfl⟩

/-- The quotient and the transitive-style valuation describe isomorphic structures,
even before checking the set-theoretic closure properties of the class of names. -/
def iso (hg : IsGeneric P G) :
    (D.semantics.extension hg.filter).Iso (MembershipModel.ofClass _ (D.nonempty G)) := by
  apply D.semantics.valuationIso hg.filter (D.evaluate G)
  · rintro ⟨_, x, hx, hh, rfl⟩
    exact ⟨⟨x, hx, hh⟩, rfl⟩
  · intro x y
    let ρ := MembershipModel.cons x fun _ ↦ y
    refine (D.inFilter_iff hg (.eq 0 1) ρ).trans ?_
    exact (truth_eq hg x.property.1 y.property.1
      (D.name _ x.property.1 x.property.2) (D.name _ y.property.1 y.property.2)).symm.trans
        ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg (fun x : nameExtension M H G ↦ x.val) h⟩
  intro x y
  let ρ := MembershipModel.cons x fun _ ↦ y
  exact (D.inFilter_iff hg (.mem 0 1) ρ).trans (truth_mem hg x.property.1 y.property.1
    (D.name _ x.property.1 x.property.2) (D.name _ y.property.1 y.property.2)).symm

theorem truth (hg : IsGeneric P G) (φ : ZFFormula) (ρ : ℕ → D.semantics.Name) :
    Realize (nameExtension M H G) φ (val G ∘ D.raw ρ) ↔
      ∃ p ∈ G, ForcesOver P H φ p (D.raw ρ) := by
  have he := (D.iso hg).eval φ (D.semantics.value hg.filter ∘ ρ)
  exact (MembershipModel.eval_ofClass (D.nonempty G) φ (D.evaluate G ∘ ρ)).symm.trans
    (he.symm.trans (((D.generic hg).truth φ ρ).trans (D.inFilter_iff hg φ ρ)))

end NameClass

/-- The truth lemma for any definable class of names. The only change in the
forcing relation is the domain of the existential quantifier. -/
theorem truth_over {poset : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {H : ZFSet.{u} → Prop} (hd : Definable1 M H) (hn : ∀ τ ∈ M, H τ → IsName poset.P τ)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M) (hρName : ∀ i, H (ρ i)) :
    Realize (nameExtension M H G) φ (val G ∘ ρ) ↔
      ∃ p ∈ G, ForcesOver poset H φ p ρ := by
  let D : NameClass poset H := ⟨⟨ρ 0, hρM 0, hρName 0⟩, hd, hn⟩
  exact D.truth hG φ (fun i ↦ ⟨ρ i, hρM i, hρName i⟩)

/-- **The Forcing Theorem (Truth Lemma):** for every formula `φ : ZFFormula`, `M`-generic `G`,
and assignment `ρ` of `P`-names in `M`, `M[G] ⊨ φ(ρ^G)` iff some `p ∈ G` forces `φ(ρ)`. -/
theorem truth_lemma {poset : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M) (hρName : ∀ i, IsName poset.P (ρ i)) :
    Realize (genericExtension M poset.P G) φ (val G ∘ ρ) ↔
      ∃ p ∈ G, Forces poset φ p ρ :=
  truth_over hG (definable1_isName poset.P_mem) (fun _ _ h => h) φ hρM hρName

end TopologyByExample.Forcing
