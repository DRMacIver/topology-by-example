/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AxiomA
public import TopologyByExample.Forcing.Laver.Fusion
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Sequence.Append

/-!
# Forcings whose conditions have stems

We isolate the properties of Laver forcing which are used in the proof that it preserves good
submodels for tests with values. Each condition has a stem, which is a finite sequence of natural
numbers. There are extensions whose stems are arbitrarily late immediate successors, properties of
which finitely many suffice are decided along the successors by extensions with the same stem, dense
sets are met on fronts, and definable steps can be iterated. The immediate successors
of a stem in a condition need not contain all sets of large numbers: it is only required that there
are infinite sets of immediate successors such that each set of natural numbers which meets
all of them in infinite sets contains the immediate successors for an extension with the
same stem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomKept

/-- A state with node `v`, condition `C` and data `z`. -/
abbrev lstate (v C z : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair v (ZFSet.pair C z)

/-- The components of two equal states are equal. -/
theorem lstate_inj {v C z v' C' z' : ZFSet.{u}} (h : lstate v C z = lstate v' C' z') :
    v = v' ∧ C = C' ∧ z = z' := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  exact ⟨h1, ZFSet.pair_inj.mp h2⟩

end TopologyByExample.Forcing.RandomKept

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Properties of the conditions below `T` which pass to stronger conditions, hold if they hold
densely, and of which finitely many suffice for each first index. -/
structure Decidable (ℙ : ForcingPoset M) (T : ZFSet.{u})
    (Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  definable : Definable3 M Φ
  mono : ∀ j i p q, ℙ.Le q p → Φ j i p → Φ j i q
  closed : ∀ j i p, p ∈ ℙ.P → (∀ q, ℙ.Le q p → ∃ r, ℙ.Le r q ∧ Φ j i r) → Φ j i p
  finite : ∀ j ∈ ZFSet.omega, ∃ n : ℕ, ∀ q, ℙ.Le q T → ∃ r, ℙ.Le r q ∧ ∃ i < n, Φ j (zfNat i) r

/-- For each `j` one of the properties holds for the conditions below `V` whose stem is one of
almost all immediate successors of `t`. -/
def ReadsAt (ℙ : ForcingPoset M) (St : ZFSet.{u} → ZFSet.{u} → Prop)
    (Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (V t : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, b ∈ k → ∀ X,
    ℙ.Le X V → St X (snoc t k) → Φ j i X

/-- The condition `Y` is a largest extension of `X` with the stem `t`. -/
def IsCut (ℙ : ForcingPoset M) (St : ZFSet.{u} → ZFSet.{u} → Prop) (X t Y : ZFSet.{u}) : Prop :=
  ℙ.Le Y X ∧ St Y t ∧ ∀ Z ∈ ℙ.P, ℙ.Le Z X → St Z t → ℙ.Le Z Y

/-- Each extension of `X` is compatible with a largest extension of `X` with a given stem which
lies below a member of `D`. -/
def Fronted (ℙ : ForcingPoset M) (St : ZFSet.{u} → ZFSet.{u} → Prop) (D X : ZFSet.{u}) : Prop :=
  ∀ R, ℙ.Le R X → ∃ t ∈ finSeqs ZFSet.omega, ∃ Y, IsCut ℙ St X t Y ∧ ∃ d ∈ D, ℙ.Le Y d ∧
    ∃ R', ℙ.Le R' R ∧ ℙ.Le R' Y

/-- The sections of `E` are infinite sets of immediate successors of `t` in `X`. Each set of
numbers which meets all of them in infinite sets contains the immediate successors of `t` in an
extension of `X` with the stem `t`. -/
structure IsRich (ℙ : ForcingPoset M) (St : ZFSet.{u} → ZFSet.{u} → Prop) (X t E : ZFSet.{u}) :
    Prop where
  sub : E ⊆ ZFSet.prod ZFSet.omega ZFSet.omega
  large : ∀ j ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ∈ k ∧ ZFSet.pair j k ∈ E
  succ : ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ZFSet.pair j k ∈ E →
    ∃ Y ∈ ℙ.P, ℙ.Le Y X ∧ St Y (snoc t k)
  meets : ∀ B ∈ powersetIn M ZFSet.omega, (∀ j ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
    ∃ k ∈ B, n ∈ k ∧ ZFSet.pair j k ∈ E) → ∃ W ∈ ℙ.P, ℙ.Le W X ∧ St W t ∧
      ∀ k ∈ ZFSet.omega, ∀ Y ∈ ℙ.P, ℙ.Le Y W → St Y (snoc t k) → k ∈ B

/-- The set `L` consists of states whose conditions have the node as their stem. -/
structure Labels (ℙ : ForcingPoset M) (St : ZFSet.{u} → ZFSet.{u} → Prop) (L Z : ZFSet.{u}) :
    Prop where
  mem : L ∈ M
  data : Z ∈ M
  sub : L ⊆ ZFSet.prod (finSeqs ZFSet.omega) (ZFSet.prod ℙ.P Z)
  stem : ∀ {v C z}, lstate v C z ∈ L → St C v

/-- The conditions have stems with the properties described above. -/
structure Stemmed (ℙ : ForcingPoset M) (St : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- Stems are definable. -/
  definable : Definable2 M St
  /-- Only conditions have stems. -/
  mem : ∀ {X t}, St X t → X ∈ ℙ.P
  /-- Stems are finite sequences. -/
  seq : ∀ {X t}, St X t → t ∈ finSeqs ZFSet.omega
  /-- Each condition has a stem. -/
  exists_stem : ∀ X ∈ ℙ.P, ∃ t, St X t
  /-- The stem is unique. -/
  unique : ∀ {X t t'}, St X t → St X t' → t = t'
  /-- There are extensions at late immediate successors. -/
  exists_succ : ∀ {X t}, St X t → ∀ b : ℕ, ∃ k > b, ∃ Y, ℙ.Le Y X ∧ St Y (snoc t (zfNat k))
  /-- Properties are decided along the immediate successors. -/
  reads : ∀ {T U t} {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}, Decidable ℙ T Φ → ℙ.Le U T →
    St U t → ∃ V, ℙ.Le V U ∧ St V t ∧ ReadsAt ℙ St Φ V t
  /-- Dense sets are met on a front. -/
  front : ∀ {X t D}, St X t → D ∈ M → ℙ.IsDense D → ∃ V, ℙ.Le V X ∧ St V t ∧ Fronted ℙ St D V
  /-- There are rich sequences of sets of immediate successors. -/
  rich : ∀ {X t}, St X t → ∃ E ∈ M, IsRich ℙ St X t E
  /-- Definable steps can be iterated. -/
  run : ∀ {L Z : ZFSet.{u}}, Labels ℙ St L Z → ∀ {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop},
    Definable3 M R → (∀ k ∈ ZFSet.omega, ∀ v C z, lstate v C z ∈ L → ∃ W, ℙ.Le W C ∧ St W v ∧
      ∀ j ∈ ZFSet.omega, (∃ Y, ℙ.Le Y W ∧ St Y (snoc v j)) → ∃ C' z', lstate (snoc v j) C' z' ∈ L ∧
        ℙ.Le C' C ∧ R k (lstate v C z) (lstate (snoc v j) C' z')) →
    ∀ {v₀ C₀ z₀}, lstate v₀ C₀ z₀ ∈ L → ∃ q, ℙ.Le q C₀ ∧ St q v₀ ∧ ∀ G, IsGeneric ℙ G → q ∈ G →
      ∃ s : ℕ → ZFSet.{u}, s 0 = lstate v₀ C₀ z₀ ∧ ∀ k, s k ∈ L ∧
        (∃ v C z, s k = lstate v C z ∧ C ∈ G) ∧ R (zfNat k) (s k) (s (k + 1)) ∧
          ∀ p ∈ G, ∃ n ≥ k, ∃ v C z, s n = lstate v C z ∧ ∃ p' ∈ G, St p' v ∧
            ℙ.Le p' p ∧ ℙ.Le p' C

end TopologyByExample.Forcing.RandomKept.Stem
