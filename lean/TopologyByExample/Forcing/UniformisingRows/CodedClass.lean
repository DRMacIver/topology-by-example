/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.QSetIteration.Class
import TopologyByExample.Forcing.Constructible.Condensation
import all TopologyByExample.Forcing.QSetIteration.Class

/-!
# Relations on `ω₁` whose compatibility is coded in an inner model

Let `H` be a set of relations on `ω₁`; in the applications it consists of all relations on `ω₁`
which belong to an inner model. A preorder `R` on `ω₁` is coded by a function `e : ω₁ → ω₁` if there
is `r` in `H` such that `ξ` and `η` are compatible in `R` exactly when `(e ξ, e η) ∈ r`, and if
there is a countable colouring in `H` of the codes such that finite sets of conditions with codes
of one colour have lower bounds.

* `CodedBy`: the coded relations.
* `CodedNice`: bounded preorders which are coded or settle all questions in a set `I`.
* `exists_codedNice_formula`: the class is first-order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The elements `ξ` and `η` of `W` have a common lower bound for the relation `R`. -/
@[expose] def Joined (W R ξ η : ZFSet.{u}) : Prop :=
  ∃ ρ ∈ W, ZFSet.pair ρ ξ ∈ R ∧ ZFSet.pair ρ η ∈ R

/-- The function `e` codes compatibility in the relation `R` on `W` by a member of `H`, and
a member of `H` colours the codes, so that sets in `Fn` with codes of one colour have lower bounds.
-/
structure CodedBy (H Fn W R e : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc W W e
  compat : ∃ r ∈ H, ∀ ξ ∈ W, ∀ η ∈ W, Joined W R ξ η ↔
    ∃ a ∈ W, ∃ b ∈ W, ZFSet.pair ξ a ∈ e ∧ ZFSet.pair η b ∈ e ∧ ZFSet.pair a b ∈ r
  centred : ∃ g ∈ H, (∀ a ∈ W, ∃ n ∈ ZFSet.omega, ZFSet.pair a n ∈ g) ∧
    ∀ n ∈ ZFSet.omega, ∀ A ∈ Fn, (∀ ξ ∈ A, ∃ a ∈ W, ZFSet.pair ξ a ∈ e ∧ ZFSet.pair a n ∈ g) →
      ∃ ζ ∈ W, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ R

/-- The class of relations `R` with witness `e`. The parameter `s` says whether relations which
settle all questions in `I` are allowed. -/
@[expose] def CodedNice (H Fn I : ZFSet.{u}) (s : Prop) (N : Set ZFSet.{u}) (W R e : ZFSet.{u}) :
    Prop :=
  BoundedPreorder N W R ∧ (CodedBy H Fn W R e ∨ (s ∧ Settles N W I R))

/-- The class passes to smaller models. -/
theorem CodedNice.anti {H Fn I W R e : ZFSet.{u}} {s : Prop} {N N' : Set ZFSet.{u}} (hN : N ⊆ N')
    (h : CodedNice H Fn I s N' W R e) : CodedNice H Fn I s N W R e :=
  ⟨⟨h.1.refl, h.1.top, h.1.trans, fun A hA ↦ h.1.bounded A (hN hA)⟩,
    h.2.imp id fun ⟨hs, h⟩ ↦ ⟨hs, fun E hE ↦ h E (hN hE)⟩⟩

/-- The full relation on `W` belongs to the class. -/
theorem codedNice_full {H Fn I W : ZFSet.{u}} (s : Prop) (N : Set ZFSet.{u}) (h0 : ∅ ∈ W)
    (hFn : ∀ A ∈ Fn, A ⊆ W) (hH : ZFSet.prod W W ∈ H) (hg : ZFSet.prod W ZFSet.omega ∈ H) :
    CodedNice H Fn I s N W (ZFSet.prod W W) (ZFSet.prod W {∅}) := by
  have hm {ξ η : ZFSet.{u}} (hξ : ξ ∈ W) (hη : η ∈ W) : ZFSet.pair ξ η ∈ ZFSet.prod W W :=
    ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
  have he {ξ : ZFSet.{u}} (hξ : ξ ∈ W) : ZFSet.pair ξ ∅ ∈ ZFSet.prod W {∅} :=
    ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩
  refine ⟨⟨fun ξ hξ ↦ hm hξ hξ, fun ξ hξ ↦ hm hξ h0, fun ξ hξ _ _ ζ hζ _ _ ↦ hm hξ hζ,
    fun A _ hA ↦ ?_⟩, .inl ⟨⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨∅, he hξ, fun η hη ↦
      ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hη).2⟩⟩, ⟨_, hH, fun ξ hξ η hη ↦
        iff_of_true ⟨∅, h0, hm h0 hξ, hm h0 hη⟩ ⟨∅, h0, ∅, h0, he hξ, he hη, hm h0 h0⟩⟩,
          ⟨_, hg, fun a ha ↦ ⟨∅, ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr
            ⟨ha, ZFSet.omega_zero⟩⟩, fun n _ A hA _ ↦ ⟨∅, h0, fun ξ hξ ↦ hm h0 (hFn A hA hξ)⟩⟩⟩⟩
  · by_cases h : ∃ p, p ∈ A
    · obtain ⟨p, hp⟩ := h
      refine ⟨p, (hA p hp).1, fun ξ hξ hpξ ↦ ?_⟩
      by_cases hne : p = ξ
      · exact ZFSet.mem_irrefl p (by rwa [← hne] at hpξ)
      · exact (hA p hp).2 ξ hξ hne ⟨∅, h0, hm h0 (hA p hp).1, hm h0 (hA ξ hξ).1⟩
    · exact ⟨∅, h0, fun ξ hξ ↦ (h ⟨ξ, hξ⟩).elim⟩
  · obtain ⟨ξ, hξ, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mp ha ▸ h0⟩

/-- The parameters of the class as one set. -/
noncomputable def codedParam (H Fn I W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair H (ZFSet.pair Fn (ZFSet.pair I (ZFSet.pair (ZFSet.prod W I)
    (ZFSet.pair ZFSet.omega ∅))))

/-- The parameters belong to a model if they do so one by one. -/
theorem codedParam_mem {N : Set ZFSet.{u}} [TransitiveModel N] {H Fn I W : ZFSet.{u}} (hH : H ∈ N)
    (hFn : Fn ∈ N) (hI : I ∈ N) (hW : W ∈ N) : codedParam H Fn I W ∈ N :=
  pair_mem hH (pair_mem hFn (pair_mem hI (pair_mem (prod_mem hW hI)
    (pair_mem omega_mem (empty_mem N)))))

private theorem pureDelta0_coded : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.IsFunc (ρ 2) (ρ 2) (ρ 0) ∧
    (∃ r ∈ ρ 3, ∀ ξ ∈ ρ 2, ∀ η ∈ ρ 2, (∃ ζ ∈ ρ 2, ZFSet.pair ζ ξ ∈ ρ 1 ∧ ZFSet.pair ζ η ∈ ρ 1) ↔
      ∃ a ∈ ρ 2, ∃ b ∈ ρ 2, ZFSet.pair ξ a ∈ ρ 0 ∧ ZFSet.pair η b ∈ ρ 0 ∧ ZFSet.pair a b ∈ r) ∧
    ∃ g ∈ ρ 3, (∀ a ∈ ρ 2, ∃ n ∈ ρ 5, ZFSet.pair a n ∈ g) ∧
      ∀ n ∈ ρ 5, ∀ A ∈ ρ 4, (∀ ξ ∈ A, ∃ a ∈ ρ 2, ZFSet.pair ξ a ∈ ρ 0 ∧ ZFSet.pair a n ∈ g) →
        ∃ ζ ∈ ρ 2, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ ρ 1) :=
  (PureDelta0.isFunc 2 2 0).and ((PureDelta0.bex 3 (PureDelta0.ball 3 (PureDelta0.ball 4
    ((PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 5).and (PureDelta0.pair_mem 0 1 5))).iff
      (PureDelta0.bex 5 (PureDelta0.bex 6 ((PureDelta0.pair_mem 3 1 5).and
        ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.pair_mem 1 0 4))))))))).and
    (PureDelta0.bex 3 ((PureDelta0.ball 3 (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 2))).and
      (PureDelta0.ball 6 (PureDelta0.ball 6 ((PureDelta0.ball 0 (PureDelta0.bex 6
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 0 3 4)))).imp
          (PureDelta0.bex 5 (PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 6)))))))))

/-- The class with its parameters written out. -/
private def CodedRaw (s : Prop) (N : Set ZFSet.{u}) (R e W H Fn I w z WI : ZFSet.{u}) : Prop :=
  ((∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ W, ZFSet.pair ξ z ∈ R) ∧
    (∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) ∧
    ∀ A ∈ N, (∀ p ∈ A, p ∈ W ∧ ∀ q ∈ A, p ≠ q →
      ¬ ∃ r ∈ W, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R) → ∃ α ∈ W, ∀ ξ ∈ A, α ∉ ξ) ∧
  ((ZFSet.IsFunc W W e ∧
    (∃ r ∈ H, ∀ ξ ∈ W, ∀ η ∈ W, (∃ ζ ∈ W, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) ↔
      ∃ a ∈ W, ∃ b ∈ W, ZFSet.pair ξ a ∈ e ∧ ZFSet.pair η b ∈ e ∧ ZFSet.pair a b ∈ r) ∧
    ∃ g ∈ H, (∀ a ∈ W, ∃ n ∈ w, ZFSet.pair a n ∈ g) ∧
      ∀ n ∈ w, ∀ A ∈ Fn, (∀ ξ ∈ A, ∃ a ∈ W, ZFSet.pair ξ a ∈ e ∧ ZFSet.pair a n ∈ g) →
        ∃ ζ ∈ W, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ R) ∨
  (s ∧ ∀ E ∈ N, E ⊆ WI → (∀ ζ ∈ W, ∀ η ∈ W, ZFSet.pair ζ η ∈ R →
      ∀ i ∈ I, ZFSet.pair η i ∈ E → ZFSet.pair ζ i ∈ E) → ∀ ζ ∈ W, ∃ ζ' ∈ W, ZFSet.pair ζ' ζ ∈ R ∧
      ∀ i ∈ I, ZFSet.pair ζ' i ∈ E ∨ ∀ η ∈ W, ZFSet.pair η ζ' ∈ R → ZFSet.pair η i ∉ E))

private theorem codedNice_iff {H Fn I W R e : ZFSet.{u}} {s : Prop} {N : Set ZFSet.{u}} :
    CodedNice H Fn I s N W R e ↔
      CodedRaw s N R e W H Fn I ZFSet.omega ∅ (ZFSet.prod W I) :=
  and_congr ⟨fun h ↦ ⟨h.refl, h.top, h.trans, h.bounded⟩, fun h ↦ ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩⟩
    (or_congr ⟨fun h ↦ ⟨h.func, h.compat, h.centred⟩, fun h ↦ ⟨h.1, h.2.1, h.2.2⟩⟩ Iff.rfl)

/-- The class is given by a formula. -/
theorem exists_codedNice_formula (s : Prop) :
    ∃ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Ψ ∧
      ∀ (H Fn I W R e : ZFSet.{u}) (N : Set ZFSet.{u}),
        Ψ N (envCons e (FSBook.env R W (codedParam H Fn I W))) ↔ CodedNice H Fn I s N W R e := by
  -- `R, _, _, W, _, _, _, I, _, ∅, W × I` and `e, R, W, H, Fn, ω`
  have h1 := pureFormula_preorder.{u}.reindex
    (fun | 0 => 11 | 3 => 12 | _ => 0)
  have h2 := pureDelta0_coded.{u}.toPureFormula.reindex
    (fun | 0 => 10 | 1 => 11 | 2 => 12 | 3 => 9 | 4 => 7 | _ => 1)
  have h3 := (pureFormula_prop.{u} s).and (pureFormula_settles.{u}.reindex
    (fun | 0 => 11 | 3 => 12 | 7 => 5 | 10 => 3 | _ => 0))
  refine ⟨_, .bex_pair 3 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0 (.bex_pair 0
    (h1.and (h2.or h3)))))), fun H Fn I W R e N ↦ ?_⟩
  constructor
  · rintro ⟨_, _, h1, _, _, h2, _, _, h3, _, _, h4, _, _, h5, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h4
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h5
    exact codedNice_iff.mpr h
  · intro h
    exact ⟨_, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, _, _, rfl, codedNice_iff.mp h⟩

end TopologyByExample.Forcing
