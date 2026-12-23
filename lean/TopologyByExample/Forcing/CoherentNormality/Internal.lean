/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# The colouring and separation principles in models of set theory

We state the colouring principle and the separation principle for `ω₁` in a transitive model of
ZFC, and we show that closed sentences of the language of set theory express them.

A relation between `a`, `m` and `b` is a set of codes `((a, m), b)`, and a relation between
`a`, `i`, `b` and `j` is a set of codes `((a, i), (b, j))`. The hypotheses and the conclusion are
stated for a class `T` and two sets `W` and `w`, which stand for `ω₁` and `ω`, so that they are
given by formulas with these parameters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel PureDelta0

/-- The relation `R` holds between `a`, `m` and `b`. -/
@[expose] def Rel (R a m b : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair a m) b ∈ R

/-- The relation `E` holds between `a`, `i`, `b` and `j`. -/
@[expose] def Rel₄ (E a i b j : ZFSet.{u}) : Prop :=
  ZFSet.pair (ZFSet.pair a i) (ZFSet.pair b j) ∈ E

/-- The set `H` is finite in the sense of the class `T`: it injects into a member of `w`. -/
@[expose] def SmallIn (T : Set ZFSet.{u}) (w H : ZFSet.{u}) : Prop := ∃ n ∈ w, HasInjectionIn T H n

/-- Each finite subset `H` of `A` has a pair `(a, m)` related to all its members. -/
@[expose] def CentredIn (T : Set ZFSet.{u}) (W w R A : ZFSet.{u}) : Prop :=
  ∀ H ∈ T, H ⊆ A → SmallIn T w H → ∃ a ∈ W, ∃ m ∈ w, ∀ b ∈ H, Rel R a m b

/-- The hypotheses of the colouring principle on the relation `R`. -/
@[expose] def ColouringHypotheses (T : Set ZFSet.{u}) (W w R : ZFSet.{u}) : Prop :=
  (∀ A ∈ T, A ⊆ W → CentredIn T W w R A → HasInjectionIn T A w) ∧
    ∀ a ∈ W, ∀ H ∈ T, H ⊆ W → SmallIn T w H → a ∉ H → ∀ k ∈ w, ∃ m ∈ w, k ∈ m ∧
      ∀ b ∈ H, ¬ Rel R a m b

/-- The conclusion of the colouring principle for the relation `R`. -/
@[expose] def HasColouring (T : Set ZFSet.{u}) (W w R : ZFSet.{u}) : Prop :=
  ∃ c ∈ T, ZFSet.IsFunc W w c ∧ ∀ a ∈ W, ∀ k ∈ w, ∃ m ∈ w, k ∈ m ∧
    ∀ b ∈ W, b ≠ a → (∃ n ∈ w, ZFSet.pair a n ∈ c ∧ ZFSet.pair b n ∈ c) → ¬ Rel R a m b

/-- The colouring principle in a transitive model. -/
@[expose] def ColouringPrincipleIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ R ∈ M, ColouringHypotheses M (aleph1In M) ZFSet.omega R →
    HasColouring M (aleph1In M) ZFSet.omega R

/-- The relation `E` is preserved by decreasing its arguments in `w`. -/
@[expose] def Monotone₄ (W w E : ZFSet.{u}) : Prop :=
  ∀ a ∈ W, ∀ i ∈ w, ∀ b ∈ W, ∀ j ∈ w, ∀ i' ∈ w, ∀ j' ∈ w, i' ⊆ i → j' ⊆ j →
    Rel₄ E a i b j → Rel₄ E a i' b j'

/-- The function `p` separates `A` from its complement for the relation `E`. -/
@[expose] def Normalises (W w E A p : ZFSet.{u}) : Prop :=
  ∀ a ∈ A, ∀ b ∈ W, b ∉ A → ∀ i ∈ w, ∀ j ∈ w, ZFSet.pair a i ∈ p → ZFSet.pair b j ∈ p →
    ¬ Rel₄ E a i b j ∧ ¬ Rel₄ E b j a i

/-- The ordinals closed under `h` cut the function `p` as in the separation principle. -/
@[expose] def Cuts (W w E p h : ZFSet.{u}) : Prop :=
  ∀ d ∈ W, (∀ b ∈ d, ∀ c ∈ W, ZFSet.pair b c ∈ h → c ∈ d) → ∀ g ∈ W, g ∉ d →
    ∃ j ∈ w, ∀ b ∈ d, ∀ i ∈ w, ZFSet.pair b i ∈ p → ¬ Rel₄ E b i g j

/-- The conclusion of the separation principle for the relation `E`. -/
@[expose] def HasTestSet (T : Set ZFSet.{u}) (W w E : ZFSet.{u}) : Prop :=
  ∃ A ∈ T, A ⊆ W ∧ ∀ p ∈ T, ZFSet.IsFunc W w p → Normalises W w E A p →
    ∃ h ∈ T, ZFSet.IsFunc W W h ∧ Cuts W w E p h

/-- The separation principle in a transitive model. -/
@[expose] def SeparationPrincipleIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ E ∈ M, Monotone₄ (aleph1In M) ZFSet.omega E → HasTestSet M (aleph1In M) ZFSet.omega E

/-! ### Formulas -/

/-- The relation `Rel` is given by a formula with bounded quantifiers. -/
theorem rel_def (R a m b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Rel (ρ R) (ρ a) (ρ m) (ρ b)) := by
  refine PureDelta0.of_iff (P := fun ρ ↦ ∃ z ∈ ρ R, ∃ u ∈ z, ∃ x ∈ u, x = ZFSet.pair (ρ a) (ρ m) ∧
    z = ZFSet.pair x (ρ b)) (bex R (bex 0 (bex 0 ((isPair (a + 3) (m + 3) 0).and
      (isPair 0 (b + 3) 2))))) fun ρ ↦ ?_
  constructor
  · rintro ⟨z, hz, u, -, x, -, rfl, rfl⟩
    exact hz
  · exact fun h ↦ ⟨_, h, {ZFSet.pair (ρ a) (ρ m)}, ZFSet.mem_pair.mpr (.inl rfl), _,
      ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩

/-- The relation `Rel₄` is given by a formula with bounded quantifiers. -/
theorem rel₄_def (E a i b j : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Rel₄ (ρ E) (ρ a) (ρ i) (ρ b) (ρ j)) := by
  refine PureDelta0.of_iff (P := fun ρ ↦ ∃ z ∈ ρ E, ∃ u ∈ z, ∃ y ∈ u,
    y = ZFSet.pair (ρ b) (ρ j) ∧ ∃ x ∈ u, x = ZFSet.pair (ρ a) (ρ i) ∧ z = ZFSet.pair x y)
    (bex E (bex 0 (bex 0 ((isPair (b + 3) (j + 3) 0).and
      (bex 1 ((isPair (a + 4) (i + 4) 0).and (isPair 0 1 3))))))) fun ρ ↦ ?_
  constructor
  · rintro ⟨z, hz, u, -, y, -, rfl, x, -, rfl, rfl⟩
    exact hz
  · exact fun h ↦ ⟨_, h, _, ZFSet.mem_pair.mpr (.inr rfl), _, ZFSet.mem_pair.mpr (.inr rfl), rfl,
      _, ZFSet.mem_pair.mpr (.inl rfl), rfl, rfl⟩

/-- Finiteness is given by a formula. -/
theorem smallIn_def (w H : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ SmallIn T (ρ w) (ρ H)) :=
  PureFormula.bex w (PureFormula.hasInjectionIn (H + 1) 0)

/-- Centred sets are given by a formula. -/
theorem centredIn_def (W w R A : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ CentredIn T (ρ W) (ρ w) (ρ R) (ρ A)) :=
  PureFormula.all ((subset 0 (A + 1)).toPureFormula.imp ((smallIn_def (w + 1) 0).imp
    (bex (W + 1) (bex (w + 2) (ball 2 (rel_def (R + 4) 2 1 0)))).toPureFormula))

/-- The hypotheses of the colouring principle are given by a formula. -/
theorem colouringHypotheses_def (W w R : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ ColouringHypotheses T (ρ W) (ρ w) (ρ R)) :=
  (PureFormula.all ((subset 0 (W + 1)).toPureFormula.imp
    ((centredIn_def (W + 1) (w + 1) (R + 1) 0).imp (PureFormula.hasInjectionIn 0 (w + 1))))).and
  (PureFormula.ball W (PureFormula.all ((subset 0 (W + 2)).toPureFormula.imp
    ((smallIn_def (w + 2) 0).imp ((mem 1 0).not.toPureFormula.imp
      (ball (w + 2) (bex (w + 3) ((mem 1 0).and
        (ball 2 (rel_def (R + 5) 4 1 0).not)))).toPureFormula)))))

private theorem hasColouring_def (W w R : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasColouring T (ρ W) (ρ w) (ρ R)) :=
  PureFormula.ex ((isFunc (W + 1) (w + 1) 0).and (ball (W + 1) (ball (w + 2) (bex (w + 3)
    ((mem 1 0).and (ball (W + 4) ((eq 0 3).not.imp
      ((bex (w + 5) ((pair_mem 4 0 5).and (pair_mem 1 0 5))).imp
        (rel_def (R + 5) 3 1 0).not))))))) ).toPureFormula

private theorem monotone₄_def (W w E : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Monotone₄ (ρ W) (ρ w) (ρ E)) :=
  ball W (ball (w + 1) (ball (W + 2) (ball (w + 3) (ball (w + 4) (ball (w + 5)
    ((subset 1 4).imp ((subset 0 2).imp ((rel₄_def (E + 6) 5 4 3 2).imp
      (rel₄_def (E + 6) 5 1 3 0)))))))))

/-- Normalising functions are given by a formula with bounded quantifiers. -/
theorem normalises_def (W w E A p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Normalises (ρ W) (ρ w) (ρ E) (ρ A) (ρ p)) :=
  ball A (ball (W + 1) ((mem 0 (A + 2)).not.imp (ball (w + 2) (ball (w + 3)
    ((pair_mem 3 1 (p + 4)).imp ((pair_mem 2 0 (p + 4)).imp
      ((rel₄_def (E + 4) 3 1 2 0).not.and (rel₄_def (E + 4) 2 0 3 1).not)))))))

private theorem cuts_def (W w E p h : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Cuts (ρ W) (ρ w) (ρ E) (ρ p) (ρ h)) :=
  ball W ((ball 0 (ball (W + 2) ((pair_mem 1 0 (h + 3)).imp (mem 0 2)))).imp
    (ball (W + 1) ((mem 0 1).not.imp (bex (w + 2) (ball 2 (ball (w + 4)
      ((pair_mem 1 0 (p + 5)).imp (rel₄_def (E + 5) 1 0 3 2).not)))))))

private theorem hasTestSet_def (W w E : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasTestSet T (ρ W) (ρ w) (ρ E)) :=
  PureFormula.ex ((subset 0 (W + 1)).toPureFormula.and (PureFormula.all
    ((isFunc (W + 2) (w + 2) 0).toPureFormula.imp
      ((normalises_def (W + 2) (w + 2) (E + 2) 1 0).toPureFormula.imp (PureFormula.ex
        ((isFunc (W + 3) (W + 3) 0).and
          (cuts_def (W + 3) (w + 3) (E + 3) 1 0)).toPureFormula)))))

/-- A closed sentence expresses the colouring principle in each transitive model. -/
theorem ColouringPrincipleIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ ColouringPrincipleIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1
    (P := fun T W w ↦ ∀ R ∈ T, ColouringHypotheses T W w R → HasColouring T W w R)
    (PureFormula.all ((colouringHypotheses_def 1 2 0).imp (hasColouring_def 1 2 0)))
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

/-- A closed sentence expresses the separation principle in each transitive model. -/
theorem SeparationPrincipleIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ SeparationPrincipleIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1
    (P := fun T W w ↦ ∀ E ∈ T, Monotone₄ W w E → HasTestSet T W w E)
    (PureFormula.all ((monotone₄_def 1 2 0).toPureFormula.imp (hasTestSet_def 1 2 0)))
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end TopologyByExample.Forcing.CoherentNormality
