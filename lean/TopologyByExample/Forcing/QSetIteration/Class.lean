/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Step
public import TopologyByExample.Forcing.QSetIteration.NoNew

/-!
# The class of relations used by the iteration

The iteration uses preorders on `ω₁` whose antichains are bounded, and which are either centred on
the classes of a countable colouring and linked in the sense of `Linked`, or, optionally, settle all
relations with values in a countable set. The class is given by one formula.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Finite sets of elements of one colour have lower bounds. -/
@[expose] def CentredColours (W Fn R c : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ A ∈ Fn, (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) →
    ∃ ζ ∈ W, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ R

/-- A relation on `ω₁` is a preorder with largest element `∅` and its antichains in `N` are
bounded. -/
structure BoundedPreorder (N : Set ZFSet.{u}) (W R : ZFSet.{u}) : Prop where
  refl : ∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R
  top : ∀ ξ ∈ W, ZFSet.pair ξ ∅ ∈ R
  trans : ∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R
  bounded : ∀ A ∈ N, (∀ p ∈ A, p ∈ W ∧ ∀ q ∈ A, p ≠ q →
    ¬ ∃ ρ ∈ W, ZFSet.pair ρ p ∈ R ∧ ZFSet.pair ρ q ∈ R) → ∃ α ∈ W, ∀ ξ ∈ A, α ∉ ξ

/-- The class of relations, with witnesses `c` and `e`. The parameter `s` says whether relations
which settle all questions in `I` are allowed. -/
@[expose] def NiceBy (d : EscapeData.{u}) (Fn I : ZFSet.{u}) (s : Prop) (N : Set ZFSet.{u})
    (R c e : ZFSet.{u}) : Prop :=
  BoundedPreorder N d.W R ∧
    ((Linked d R c e ∧ CentredColours d.W Fn R c) ∨ (s ∧ Settles N d.W I R))

/-- The class of relations used by the iteration, in the model `N`. -/
@[expose] def Nice (d : EscapeData.{u}) (Fn I : ZFSet.{u}) (s : Prop) (N : Set ZFSet.{u})
    (R : ZFSet.{u}) : Prop :=
  ∃ c ∈ N, ∃ e ∈ N, NiceBy d Fn I s N R c e

/-- The class passes to smaller models. -/
theorem NiceBy.anti {d : EscapeData.{u}} {Fn I : ZFSet.{u}} {s : Prop} {N N' : Set ZFSet.{u}}
    {R c e : ZFSet.{u}} (hN : N ⊆ N') (h : NiceBy d Fn I s N' R c e) : NiceBy d Fn I s N R c e :=
  ⟨⟨h.1.refl, h.1.top, h.1.trans, fun A hA ↦ h.1.bounded A (hN hA)⟩,
    h.2.imp id fun ⟨hs, h⟩ ↦ ⟨hs, fun E hE ↦ h E (hN hE)⟩⟩

private theorem pureDelta0_linked : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.IsFunc (ρ 3) (ρ 8) (ρ 1) ∧ ZFSet.IsFunc (ρ 3) (ρ 4) (ρ 2) ∧
    ∀ ζ ∈ ρ 3, ∀ η ∈ ρ 3, ZFSet.pair ζ η ∈ ρ 0 → ∀ n ∈ ρ 8, ZFSet.pair η n ∈ ρ 1 →
      ∀ z ∈ ρ 4, ZFSet.pair η z ∈ ρ 2 → ∃ O ∈ ρ 5, Avoids O z ∧
        ∀ ξ ∈ ρ 3, ZFSet.pair ξ n ∈ ρ 1 → ∀ z' ∈ ρ 4, ZFSet.pair ξ z' ∈ ρ 2 → Avoids O z' →
          ∃ r ∈ ρ 3, ZFSet.pair r ζ ∈ ρ 0 ∧ ZFSet.pair r ξ ∈ ρ 0) :=
  (PureDelta0.isFunc 3 8 1).and ((PureDelta0.isFunc 3 4 2).and (PureDelta0.ball 3
    (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 2).imp (PureDelta0.ball 10
      ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.ball 7 ((PureDelta0.pair_mem 2 0 6).imp
        (PureDelta0.bex 9 ((PureDelta0.avoids 0 1).and (PureDelta0.ball 8
          ((PureDelta0.pair_mem 0 3 7).imp (PureDelta0.ball 10 ((PureDelta0.pair_mem 1 0 9).imp
            ((PureDelta0.avoids 2 0).imp (PureDelta0.bex 10 ((PureDelta0.pair_mem 0 7 8).and
              (PureDelta0.pair_mem 0 2 8))))))))))))))))))

private theorem pureDelta0_centred : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ n ∈ ρ 8, ∀ A ∈ ρ 6, (∀ ξ ∈ A, ZFSet.pair ξ n ∈ ρ 1) →
      ∃ ζ ∈ ρ 3, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ ρ 0) :=
  PureDelta0.ball 8 (PureDelta0.ball 7 ((PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 4)).imp
    (PureDelta0.bex 5 (PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 4)))))

private theorem pureFormula_settles : PureFormula (fun (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
    ∀ E ∈ T, E ⊆ ρ 10 → (∀ ζ ∈ ρ 3, ∀ η ∈ ρ 3, ZFSet.pair ζ η ∈ ρ 0 →
      ∀ i ∈ ρ 7, ZFSet.pair η i ∈ E → ZFSet.pair ζ i ∈ E) →
      ∀ ζ ∈ ρ 3, ∃ ζ' ∈ ρ 3, ZFSet.pair ζ' ζ ∈ ρ 0 ∧ ∀ i ∈ ρ 7,
        ZFSet.pair ζ' i ∈ E ∨ ∀ η ∈ ρ 3, ZFSet.pair η ζ' ∈ ρ 0 → ZFSet.pair η i ∉ E) :=
  PureFormula.all ((PureDelta0.subset 0 11).imp ((PureDelta0.ball 4 (PureDelta0.ball 5
    ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.ball 10 ((PureDelta0.pair_mem 1 0 3).imp
      (PureDelta0.pair_mem 2 0 3)))))).imp (PureDelta0.ball 4 (PureDelta0.bex 5
    ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.ball 10 ((PureDelta0.pair_mem 1 0 3).or
      (PureDelta0.ball 7 ((PureDelta0.pair_mem 0 2 5).imp
        (PureDelta0.pair_mem 0 1 4).not))))))))).toPureFormula

private theorem pureFormula_preorder : PureFormula (fun (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦
    (∀ ξ ∈ ρ 3, ZFSet.pair ξ ξ ∈ ρ 0) ∧ (∀ ξ ∈ ρ 3, ZFSet.pair ξ (ρ 9) ∈ ρ 0) ∧
    (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3, ZFSet.pair ξ η ∈ ρ 0 → ZFSet.pair η ζ ∈ ρ 0 →
      ZFSet.pair ξ ζ ∈ ρ 0) ∧
    ∀ A ∈ T, (∀ p ∈ A, p ∈ ρ 3 ∧ ∀ q ∈ A, p ≠ q →
      ¬ ∃ r ∈ ρ 3, ZFSet.pair r p ∈ ρ 0 ∧ ZFSet.pair r q ∈ ρ 0) → ∃ α ∈ ρ 3, ∀ ξ ∈ A, α ∉ ξ) :=
  (PureDelta0.ball 3 (PureDelta0.pair_mem 0 0 1)).toPureFormula.and
    ((PureDelta0.ball 3 (PureDelta0.pair_mem 0 10 1)).toPureFormula.and
      ((PureDelta0.ball 3 (PureDelta0.ball 4 (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 1 3).imp
        ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 2 0 3)))))).toPureFormula.and
      (PureFormula.all ((PureDelta0.ball 0 ((PureDelta0.mem 0 5).and (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 2 4).and
          (PureDelta0.pair_mem 0 1 4))).not)))).imp
            (PureDelta0.bex 4 (PureDelta0.ball 1 (PureDelta0.mem 1 0).not))).toPureFormula)))

private theorem pureFormula_prop (s : Prop) :
    PureFormula (fun (_ : Set ZFSet.{u}) (_ : ℕ → ZFSet.{u}) ↦ s) := by
  by_cases h : s
  · exact (PureDelta0.eq 0 0).toPureFormula.of_iff fun _ _ ρ _ ↦ ⟨fun _ ↦ h, fun _ ↦ rfl⟩
  · exact (PureDelta0.eq 0 0).not.toPureFormula.of_iff fun _ _ ρ _ ↦
      ⟨fun h' ↦ (h' rfl).elim, fun h' ↦ (h h').elim⟩

/-- The class with its parameters written out. -/
private def NiceRaw (s : Prop) (N : Set ZFSet.{u}) (R c e W Z F Fn I w z WI : ZFSet.{u}) : Prop :=
  ((∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R) ∧ (∀ ξ ∈ W, ZFSet.pair ξ z ∈ R) ∧
    (∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) ∧
    ∀ A ∈ N, (∀ p ∈ A, p ∈ W ∧ ∀ q ∈ A, p ≠ q →
      ¬ ∃ r ∈ W, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R) → ∃ α ∈ W, ∀ ξ ∈ A, α ∉ ξ) ∧
  (((ZFSet.IsFunc W w c ∧ ZFSet.IsFunc W Z e ∧
    ∀ ζ ∈ W, ∀ η ∈ W, ZFSet.pair ζ η ∈ R → ∀ n ∈ w, ZFSet.pair η n ∈ c →
      ∀ z ∈ Z, ZFSet.pair η z ∈ e → ∃ O ∈ F, Avoids O z ∧
        ∀ ξ ∈ W, ZFSet.pair ξ n ∈ c → ∀ z' ∈ Z, ZFSet.pair ξ z' ∈ e → Avoids O z' →
          ∃ r ∈ W, ZFSet.pair r ζ ∈ R ∧ ZFSet.pair r ξ ∈ R) ∧
    ∀ n ∈ w, ∀ A ∈ Fn, (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) → ∃ ζ ∈ W, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ R) ∨
  (s ∧ ∀ E ∈ N, E ⊆ WI → (∀ ζ ∈ W, ∀ η ∈ W, ZFSet.pair ζ η ∈ R →
      ∀ i ∈ I, ZFSet.pair η i ∈ E → ZFSet.pair ζ i ∈ E) → ∀ ζ ∈ W, ∃ ζ' ∈ W, ZFSet.pair ζ' ζ ∈ R ∧
      ∀ i ∈ I, ZFSet.pair ζ' i ∈ E ∨ ∀ η ∈ W, ZFSet.pair η ζ' ∈ R → ZFSet.pair η i ∉ E))

private theorem pureFormula_niceRaw (s : Prop) :
    PureFormula (fun (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) ↦ NiceRaw s T (ρ 0) (ρ 1) (ρ 2) (ρ 3)
      (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10)) :=
  pureFormula_preorder.and
    ((pureDelta0_linked.toPureFormula.and pureDelta0_centred.toPureFormula).or
      ((pureFormula_prop s).and pureFormula_settles))

private theorem niceBy_iff {d : EscapeData.{u}} {Fn I : ZFSet.{u}} {s : Prop} {N : Set ZFSet.{u}}
    {R c e : ZFSet.{u}} : NiceBy d Fn I s N R c e ↔
      NiceRaw s N R c e d.W d.Z d.F Fn I ZFSet.omega ∅ (ZFSet.prod d.W I) :=
  and_congr ⟨fun h ↦ ⟨h.refl, h.top, h.trans, h.bounded⟩, fun h ↦ ⟨h.1, h.2.1, h.2.2.1, h.2.2.2⟩⟩
    (or_congr (and_congr_left fun _ ↦
      ⟨fun h ↦ ⟨h.colour, h.label, h.compat⟩, fun h ↦ ⟨h.1, h.2.1, h.2.2⟩⟩) Iff.rfl)

/-- The parameters in the definition of the class. -/
@[expose] def niceParams (d : EscapeData.{u}) (Fn I : ZFSet.{u}) : List ZFSet.{u} :=
  [d.W, d.Z, d.F, Fn, I, ZFSet.omega, ∅, ZFSet.prod d.W I]

/-- The class is given by a formula. The witnesses are free variables. -/
theorem exists_niceBy_formula (s : Prop) (R c e k : ℕ) :
    ∃ T : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula T ∧
      ∀ (d : EscapeData.{u}) (Fn I : ZFSet.{u}) (N : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ (i + k) = envOfList (niceParams d Fn I) i) →
        (T N ρ ↔ NiceBy d Fn I s N (ρ R) (ρ c) (ρ e)) := by
  refine ⟨_, (pureFormula_niceRaw s).reindex (fun | 0 => R | 1 => c | 2 => e | i + 3 => i + k),
    fun d Fn I N ρ h ↦ ?_⟩
  rw [niceBy_iff]
  have h' (i : ℕ) := h i
  change NiceRaw s N (ρ R) (ρ c) (ρ e) (ρ (0 + k)) (ρ (1 + k)) (ρ (2 + k)) (ρ (3 + k)) (ρ (4 + k))
    (ρ (5 + k)) (ρ (6 + k)) (ρ (7 + k)) ↔ _
  rw [h 0, h 1, h 2, h 3, h 4, h 5, h 6, h 7]
  exact Iff.rfl

end TopologyByExample.Forcing
