/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.Theorems.FreeOrBounded.Separable
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.PartitionPromise.Fusion
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.LindelofCones.Syntax
import all TopologyByExample.Forcing.LindelofCones.Sentences
import all TopologyByExample.Forcing.SplittingCompacta.Bridge
import TopologyByExample.Forcing.InternalForms.Alephs

/-!
# Free and bounded sets of countable ordinals in models of set theory

The statement `FreeOrBounded` about relations on `ω₁` is stated here for transitive models of ZFC
and expressed by a closed sentence of the language of set theory.

* `BoundedSetIn`: all finite subsets of a set have an upper bound for a relation.
* `FreeOrBoundedIn`: the statement in a transitive model.
* `FreeOrBoundedIn.exists_sentence`: a closed sentence which expresses the statement.
* `FreeOrBoundedIn.freeOrBounded`: in the universe of all sets the statement implies
  `FreeOrBounded`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PureDelta0

/-- Every finite subset of `A` in the class `T` has a strict upper bound in `a` for the relation
`R`. -/
@[expose] def BoundedSetIn (T : Set ZFSet.{u}) (a R A : ZFSet.{u}) : Prop :=
  ∀ c ∈ T, FinitePartIn T A c → ∃ β ∈ a, ∀ α ∈ c, α ∈ β ∧ ZFSet.pair α β ∈ R

/-- For each relation on `ω₁` in the transitive model `M` there is an uncountable set in `M` which
is free for the relation, or all of whose finite subsets have strict upper bounds for the
relation. -/
@[expose] def FreeOrBoundedIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ R ∈ M, ∃ A ∈ M, A ⊆ aleph1In M ∧ ¬IsCountableIn M A ∧
    ((∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ R) ∨ BoundedSetIn M (aleph1In M) R A)

/-- Having bounds for all finite subsets is given by a formula. -/
theorem BoundedSetIn.pureFormula (a w R A : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ ρ w = ZFSet.omega →
      BoundedSetIn T (ρ a) (ρ R) (ρ A)) := by
  refine ((isOmega w).toPureFormula.imp (PureFormula.all ((PureFormula.finitePart 0 (A + 1) (w +
    1)).imp
    (bex (a + 1) (ball 1 ((mem 0 1).and (pair_mem 0 1 (R + 3))))).toPureFormula))).of_iff
      fun T _ ρ _ ↦ imp_congr_right fun hw ↦ ?_
  simp only [envCons_zero, envCons_succ, hw]
  rfl

/-- A closed sentence expresses the principle in each transitive model. -/
theorem FreeOrBoundedIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ FreeOrBoundedIn M := by
  let P (T : Set ZFSet.{0}) (a w : ZFSet.{0}) : Prop :=
    ∀ R ∈ T, ∃ A ∈ T, A ⊆ a ∧ ¬HasInjectionIn T A w ∧
      ((∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ R) ∨
        (w = ZFSet.omega → BoundedSetIn T a R A))
  have hP : PureFormula fun T ρ ↦ P T (ρ 0) (ρ 1) :=
    PureFormula.all (PureFormula.ex ((subset 0 2).toPureFormula.and
      ((PureFormula.hasInjectionIn 0 3).not.and ((ball 0 (ball 1 ((mem 1 0).imp
        (pair_mem 1 0 3).not))).toPureFormula.or (BoundedSetIn.pureFormula 2 3 1 0)))))
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 hP
  refine ⟨φ, h, fun M _ ↦ (hφ M).trans ?_⟩
  simp only [P, FreeOrBoundedIn, IsCountableIn, forall_const]

/-- Finite subsets in a transitive model. -/
theorem finitePartIn_iff {M : Set ZFSet.{u}} [TransitiveModel M] {A c : ZFSet.{u}} (hc : c ∈ M) :
    FinitePartIn M A c ↔ c ⊆ A ∧ {x | x ∈ c}.Finite := by
  refine and_congr_right fun _ ↦ (isFiniteIn_iff_exists_hasInjectionIn_omega hc).symm.trans
    ⟨CohenSymmetry.finite_out, PartitionPromise.isFiniteIn_of_finite hc⟩

/-- **The principle in the universe.** If the internal form holds in the universe of all sets, then
the principle holds. -/
theorem FreeOrBoundedIn.freeOrBounded (h : FreeOrBoundedIn (Set.univ : Set ZFSet.{0})) :
    OrdinalCombinatorics.FreeOrBounded := by
  intro r
  let v := SplittingCompacta.val
  have hv := SplittingCompacta.val_injective
  let R : ZFSet.{0} := ZFSet.range fun p : {p : _ × _ // r p.1 p.2} ↦
    ZFSet.pair (v p.val.1) (v p.val.2)
  have hR {a b} : ZFSet.pair (v a) (v b) ∈ R ↔ r a b := by
    refine ZFSet.mem_range.trans ⟨fun ⟨⟨⟨a', b'⟩, h⟩, he⟩ ↦ ?_, fun h ↦ ⟨⟨(a, b), h⟩, rfl⟩⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    exact hv h1 ▸ hv h2 ▸ h
  obtain ⟨A, -, hA, hu, h⟩ := h R (Set.mem_univ _)
  have hA' : SplittingCompacta.enc v {a | v a ∈ A} = A :=
    SplittingCompacta.enc_read fun x hx ↦ (SplittingCompacta.mem_aleph1 x).mp (hA hx)
  refine ⟨{a | v a ∈ A}, fun hc ↦ hu (hA' ▸ (SplittingCompacta.countable_enc hv).mpr hc),
    h.imp (fun h a ha b hb hab hr ↦ h _ ha _ hb (SplittingCompacta.val_mem_val.mpr hab)
      (hR.mpr hr)) fun h c hc hcA ↦ ?_⟩
  obtain ⟨β, hβ, hb⟩ := h (SplittingCompacta.enc v c) (Set.mem_univ _)
    ((finitePartIn_iff (Set.mem_univ _)).mpr ⟨fun x hx ↦ by
      obtain ⟨a, ha, rfl⟩ := SplittingCompacta.mem_enc.mp hx
      exact hcA ha, (hc.image v).subset fun x hx ↦ SplittingCompacta.mem_enc.mp hx⟩)
  obtain ⟨b, rfl⟩ := (SplittingCompacta.mem_aleph1 β).mp hβ
  refine ⟨b, fun a ha ↦ ?_⟩
  obtain ⟨h1, h2⟩ := hb _ ((SplittingCompacta.code_mem_enc hv).mpr ha)
  exact ⟨SplittingCompacta.val_mem_val.mp h1, hR.mp h2⟩

end TopologyByExample.Forcing
