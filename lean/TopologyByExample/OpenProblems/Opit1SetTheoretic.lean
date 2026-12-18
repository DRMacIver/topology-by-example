/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Open Problems in Topology I (1990), Part I: Set-Theoretic Topology

This module exhaustively formalizes the 158 remaining genuinely open pure-topology
problems from Part I (Set-Theoretic Topology, Chapters 1–11) of J. van Mill and G. M. Reed (eds.),
*Open Problems in Topology*, North-Holland, 1990 (`van-mill-reed-1990-open-problems`), excluding
problems already formalized in the existing 744-problem catalogue and landmarks resolved between
1990 and 2026 (such as Moore's ZFC L-space, Balogh's size-`𝔠` Dowker space, Malliaris–Shelah's
`𝔭 = 𝔱`, Dow's nontrivial copy of `ℕ*`, Shelah's no-nowhere-dense-ultrafilter model, and
Hrušák–Ramos-García's solution to Malykhin's problem).

Chapters covered:
1. Alan Dow, *Dow's Questions* (Ch. 1)
2. Juris Steprāns, *Steprāns' Problems* (Ch. 2)
3. Franklin D. Tall, *Tall's Questions* (Ch. 3)
4. Stephen Watson, *Wishes* (Ch. 4)
5. William Weiss, *Weiss's Questions* (Ch. 5)
6. Gary Gruenhage, *Perfectly normal compacta, cosmic spaces, and some partition problems* (Ch. 6)
7. Klaas Pieter Hart and Jan van Mill, *Open Problems on `βω`* (Ch. 7)
8. Peter Nyikos, *On first countable, countably compact spaces III* (Ch. 8)
9. George M. Reed, *Set-Theoretic Problems in Moore Spaces* (Ch. 9)
10. Mary Ellen Rudin, *Some Conjectures* (Ch. 10)
11. Jerry E. Vaughan, *Small Uncountable Cardinals and Topology* (Ch. 11)

Every problem is stated purely as a Lean 4 `Prop` definition with explicit standing separation and
nontriviality hypotheses, without postulates or incomplete proofs.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SetTheory
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Opit1SetTheoretic

/-! ### 1. Dow's Questions (Ch. 1) -/

/-- Embedding compact basically disconnected spaces into extremally disconnected spaces
[van-mill-reed-1990-open-problems, Ch. 1 (Dow), Question 9, p. 8; Type A (ZFC)]. Does every compact
Hausdorff space in which the closure of every cozero set is open embed into an extremally
disconnected Hausdorff space? -/
def DowCompactBasicallyDisconnectedEmbedsEd : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∀ U : Set X, IsCozeroSet U → IsOpen (closure U)) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      T2Space Y ∧ ExtremallyDisconnected Y ∧ IsEmbedding e

/-- Compact spaces of weight `ℵ₁` as remainders of `Ψ`-spaces [van-mill-reed-1990-open-problems, Ch.
1 (Dow), Question 13, p. 9; Type A (ZFC)]. Is every nonempty compact Hausdorff space of weight at
most `ℵ₁` homeomorphic to the Stone-Cech remainder of the `Ψ`-space of some MAD family on `ℕ`? -/
def DowCompactWeightAlephOnePsiRemainder : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    Nonempty K → CompactSpace K → T2Space K → topWeight K ≤ (ℵ₁ : Cardinal.{0}) →
    ∃ (𝒜 : Set (Set ℕ)) (Ψ : Type) (_ : TopologicalSpace Ψ)
      (e : ℕ ⊕ {A : Set ℕ // A ∈ 𝒜} ≃ Ψ),
      CardinalCharacteristics.IsMADFamily 𝒜 ∧
      (∀ U : Set Ψ, IsOpen U ↔
        ∀ A : {A : Set ℕ // A ∈ 𝒜}, e (Sum.inr A) ∈ U →
          ∃ F : Finset ℕ,
            e '' ((Sum.inl : ℕ → ℕ ⊕ {A : Set ℕ // A ∈ 𝒜}) '' (A.val \ (F : Set ℕ))) ⊆ U) ∧
      Nonempty ({p : StoneCech Ψ // p ∉ range (stoneCechUnit : Ψ → StoneCech Ψ)} ≃ₜ K)

/-- Blaszczyk's question on compact ccc spaces of weight and density `𝔠`
[van-mill-reed-1990-open-problems, Ch. 1 (Dow), Question 14, p. 9; Type A (ZFC)]. Does there exist
in ZFC a compact Hausdorff ccc space of weight `𝔠` whose density is not strictly less than `𝔠`? -/
def DowCompactCccWeightContinuumDensityContinuum : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ topCellularity X ≤ (ℵ₀ : Cardinal.{0}) ∧
    topWeight X = (𝔠 : Cardinal.{0}) ∧ ¬ topDensity X < (𝔠 : Cardinal.{0})

/-- Fleissner-Levy problem on countably compact subsets of countably tight spaces
[van-mill-reed-1990-open-problems, Ch. 1 (Dow), Question 15, p. 9; Type C (Consistency)]. Is it
consistent with ZFC that every countably compact subspace of a countably tight regular `T₁` space is
closed? -/
def DowCountablyTightCountablyCompactClosed : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → CountablyTightSpace X →
    ∀ K : Set X, CountablyCompactSpace K → IsClosed K

/-- Hereditary `α`-realcompactness of compact sequential spaces of character `≤ ℵ₁`
[van-mill-reed-1990-open-problems, Ch. 1 (Dow), Question 17, p. 10; Type A (ZFC)]. In every subspace
of a compact Hausdorff sequential space of character at most `ℵ₁`, must every countably complete
ultrafilter of closed sets be fixed? -/
def DowCompactSequentialCharAlephOneHereditarilyAlphaRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → SequentialSpace X →
    topCharacter X ≤ (ℵ₁ : Cardinal.{0}) →
    ∀ (Y : Set X) (ℱ : Set (Set Y)),
      (∀ F ∈ ℱ, IsClosed F) →
      (∀ C : ℕ → Set Y, (∀ n, C n ∈ ℱ) → (⋂ n, C n).Nonempty) →
      (∀ A : Set Y, IsClosed A → (∀ F ∈ ℱ, (A ∩ F).Nonempty) → A ∈ ℱ) →
      (⋂₀ ℱ).Nonempty

/-! ### 2. Steprāns's Problems (Ch. 2) -/

/-- The Toronto problem for spaces of size `ℵ₁` [van-mill-reed-1990-open-problems, Ch. 2 (Steprāns),
Question 1.1, p. 15; Type C (Consistency)]. Can there exist a non-discrete Hausdorff space of
cardinality `ℵ₁` homeomorphic to each of its subspaces of cardinality `ℵ₁`? -/
def StepransTorontoSpaceAlephOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ ¬ DiscreteTopology X ∧ #X = (ℵ₁ : Cardinal.{0}) ∧
    ∀ S : Set X, #S = (ℵ₁ : Cardinal.{0}) → Nonempty (S ≃ₜ X)

/-- Existence of an `ω`-Toronto space [van-mill-reed-1990-open-problems, Ch. 2 (Steprāns), Question
1.2, p. 15; Type A (ZFC)]. Does there exist a scattered Hausdorff space of Cantor-Bendixson derived
length `ω` homeomorphic to every subspace of derived length `ω`? -/
def StepransOmegaTorontoSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    (∀ n : ℕ, ((fun S : Set X => {x ∈ S | x ∈ closure (S \ {x})})^[n] univ).Nonempty) ∧
    (⋂ n : ℕ, (fun S : Set X => {x ∈ S | x ∈ closure (S \ {x})})^[n] univ) = ∅ ∧
    ∀ Y : Set X,
      (∀ n : ℕ, ((fun S : Set X => {x ∈ S | x ∈ closure (S \ {x})})^[n] Y).Nonempty) →
      (⋂ n : ℕ, (fun S : Set X => {x ∈ S | x ∈ closure (S \ {x})})^[n] Y) = ∅ →
      Nonempty (Y ≃ₜ X)

/-- Existence of an idempotent homogeneous filter on `ℕ` [van-mill-reed-1990-open-problems, Ch. 2
(Steprāns), Question 1.3, p. 16; Type A (ZFC)]. Does there exist a proper free filter `ℱ` on `ℕ`
isomorphic both to its Fubini square `ℱ²` and to `ℱ | A` for every `A ∉ ℱ`? -/
def StepransIdempotentHomogeneousFilter : Prop :=
  ∃ ℱ : Filter ℕ, ℱ ≠ ⊥ ∧ ℱ ≤ cofinite ∧
    (∃ e : ℕ ≃ ℕ × ℕ, ∀ S : Set ℕ,
      S ∈ ℱ ↔ {a : ℕ | {b : ℕ | (a, b) ∈ e '' S} ∈ ℱ} ∈ ℱ) ∧
    ∀ A : Set ℕ, A ∉ ℱ →
      ∃ e : ℕ ≃ {n : ℕ // n ∉ A}, ∀ S : Set ℕ,
        S ∈ ℱ ↔ (((Subtype.val : {n : ℕ // n ∉ A} → ℕ) '' (e '' S)) ∪ A) ∈ ℱ

/-- Non-discrete Hausdorff Toronto space of arbitrary cardinality [van-mill-reed-1990-open-problems,
Ch. 2 (Steprāns), Question 1.4, p. 16; Type A (ZFC)]. Does there exist a non-discrete Hausdorff
space homeomorphic to every subspace of the same cardinality? -/
def StepransAnyNonDiscreteHausdorffTorontoSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ ¬ DiscreteTopology X ∧
    ∀ S : Set X, #S = #X → Nonempty (S ≃ₜ X)

/-- Regular Toronto spaces of size `ℵ₁` [van-mill-reed-1990-open-problems, Ch. 2 (Steprāns),
Question 1.5, p. 16; Type C (Consistency)]. Can there exist a non-discrete regular `T₁` space of
cardinality `ℵ₁` homeomorphic to each of its subspaces of cardinality `ℵ₁`? -/
def StepransRegularTorontoSpaceAlephOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ ¬ DiscreteTopology X ∧ #X = (ℵ₁ : Cardinal.{0}) ∧
    ∀ S : Set X, #S = (ℵ₁ : Cardinal.{0}) → Nonempty (S ≃ₜ X)

/-- Clopen 3-colorability of bipartite closed graphs on compact scattered spaces
[van-mill-reed-1990-open-problems, Ch. 2 (Steprāns), Question 2.1, p. 17; Type A (ZFC)]. If `X` is
compact Hausdorff scattered, does every abstractly 2-colorable closed graph `G ⊆ X × X` admit a
continuous 3-coloring into a discrete 3-point space? -/
def StepransCompactScatteredClosedGraphThreeClopenColoring : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → ScatteredSpace X →
    ∀ G : Set (X × X), IsClosed G →
      (∃ c : X → Bool, ∀ x y, (x, y) ∈ G → c x ≠ c y) →
      ∃ U₀ U₁ U₂ : Set X,
        IsOpen U₀ ∧ IsOpen U₁ ∧ IsOpen U₂ ∧
        Disjoint U₀ U₁ ∧ Disjoint U₀ U₂ ∧ Disjoint U₁ U₂ ∧
        U₀ ∪ U₁ ∪ U₂ = univ ∧
        (∀ x ∈ U₀, ∀ y ∈ U₀, (x, y) ∉ G) ∧
        (∀ x ∈ U₁, ∀ y ∈ U₁, (x, y) ∉ G) ∧
        (∀ x ∈ U₂, ∀ y ∈ U₂, (x, y) ∉ G)

/-- Sierpiński coloring of closed bipartite graphs on `[0, 1]` [van-mill-reed-1990-open-problems,
Ch. 2 (Steprāns), Question 2.4, p. 17; Type A (ZFC)]. Does every abstractly 2-colorable closed graph
on `[0, 1]` admit a continuous coloring into the Sierpiński space `A(2)` (i.e., an open independent
set whose complement is also independent)? -/
def StepransClosedGraphSierpinskiColoringUnitInterval : Prop :=
  ∀ G : Set (Set.Icc (0 : ℝ) 1 × Set.Icc (0 : ℝ) 1),
    IsClosed G →
    (∃ c : Set.Icc (0 : ℝ) 1 → Bool, ∀ x y, (x, y) ∈ G → c x ≠ c y) →
    ∃ U : Set (Set.Icc (0 : ℝ) 1), IsOpen U ∧
      (∀ x ∈ U, ∀ y ∈ U, (x, y) ∉ G) ∧
      (∀ x ∈ Uᶜ, ∀ y ∈ Uᶜ, (x, y) ∉ G)

/-- Somewhere-trivial autohomeomorphisms of `ℕ*` [van-mill-reed-1990-open-problems, Ch. 2
(Steprāns), Question 3.3, p. 18; Ch. 7 (Hart-van Mill), Question 6, p. 104; Type A (ZFC)]. If every
autohomeomorphism of `ℕ*` is trivial on some infinite subset of `ℕ`, must every autohomeomorphism of
`ℕ*` be trivial? -/
def StepransSomewhereTrivialImpliesAllTrivial : Prop :=
  (∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder,
    ∃ A : Set ℕ, A.Infinite ∧ ∃ φ : ℕ → ℕ, InjOn φ A ∧
      ∀ U : BetaNatRemainder, A ∈ U.val → (h U).val = U.val.map φ) →
  ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h

/-- Downward monotonicity of `RH(κ)` [van-mill-reed-1990-open-problems, Ch. 2 (Steprāns), Question
3.4, p. 19; Type A (ZFC)]. If `μ ≤ κ` and any two `κ`-sized sets of P-points in `ℕ*` are equivalent
under `Aut(ℕ*)`, does the same hold for `μ`-sized sets of P-points? -/
def StepransRudinHomogeneityMonotonicity : Prop :=
  ∀ κ μ : Cardinal.{0}, μ ≤ κ →
    (∀ A B : Set BetaNatRemainder,
      (∀ p ∈ A, IsPPointUltrafilter p.val) → (∀ q ∈ B, IsPPointUltrafilter q.val) →
      #A = κ → #B = κ → ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, h '' A = B) →
    ∀ A B : Set BetaNatRemainder,
      (∀ p ∈ A, IsPPointUltrafilter p.val) → (∀ q ∈ B, IsPPointUltrafilter q.val) →
      #A = μ → #B = μ → ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, h '' A = B

/-- Does `RT(1)` imply `RT(ω)` for P-points in `ℕ*`? [van-mill-reed-1990-open-problems, Ch. 2
(Steprāns), Question 3.5, p. 19; Type A (ZFC)]. If every two P-points of `ℕ*` are mapped to each
other by an autohomeomorphism, does the same hold pointwise for every two injective `ℕ`-sequences of
P-points? -/
def StepransRudinTransitivityOneImpliesOmega : Prop :=
  (∀ p q : BetaNatRemainder, IsPPointUltrafilter p.val → IsPPointUltrafilter q.val →
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, h p = q) →
  ∀ a b : ℕ → BetaNatRemainder,
    Injective a → Injective b →
    (∀ n, IsPPointUltrafilter (a n).val) → (∀ n, IsPPointUltrafilter (b n).val) →
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ∀ n, h (a n) = b n

/-- Does `RH(κ)` imply `RT(κ)`? [van-mill-reed-1990-open-problems, Ch. 2 (Steprāns), Question 3.6,
p. 19; Type A (ZFC)]. If `Aut(ℕ*)` acts transitively on `κ`-sized sets of P-points, must it also act
transitively on injective `κ`-indexed sequences of P-points? -/
def StepransRudinHomogeneityImpliesTransitivity : Prop :=
  ∀ ι : Type,
    (∀ A B : Set BetaNatRemainder,
      (∀ p ∈ A, IsPPointUltrafilter p.val) → (∀ q ∈ B, IsPPointUltrafilter q.val) →
      #A = #ι → #B = #ι → ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, h '' A = B) →
    ∀ a b : ι → BetaNatRemainder,
      Injective a → Injective b →
      (∀ i, IsPPointUltrafilter (a i).val) → (∀ i, IsPPointUltrafilter (b i).val) →
      ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ∀ i, h (a i) = b i

/-! ### 3. Tall's Questions (Ch. 3) -/

/-- Para-Lindelöfness of normal Moore spaces under GCH [van-mill-reed-1990-open-problems, Ch. 3
(Tall), Question A2, p. 23; Type C (Consistency)]. Is GCH consistent with every normal Moore space
being para-Lindelöf? -/
def TallGchNormalMooreParaLindelof : Prop :=
  (∀ κ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ) ∧
    ∀ (X : Type) [TopologicalSpace X], IsMooreSpace X → NormalSpace X → IsParaLindelof X

/-- Reflection of metrizability for `ℵ₁`-collectionwise normal Moore spaces
[van-mill-reed-1990-open-problems, Ch. 3 (Tall), Question A6, p. 24; Type C (Consistency)]. Is it
consistent that every `ℵ₁`-collectionwise normal Moore space is metrizable? -/
def TallAlephOneCwnMooreMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMooreSpace X →
    (∀ (ι : Type) (F : ι → Set X), #ι = (ℵ₁ : Cardinal.{0}) →
      (∀ i, IsClosed (F i)) → OpenProblems.IsDiscreteFamily F →
      ∃ U : ι → Set X, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧
        Pairwise (fun i j => Disjoint (U i) (U j))) →
    MetrizableSpace X

/-- Collectionwise normality of normal `k`-spaces [van-mill-reed-1990-open-problems, Ch. 3 (Tall),
Question B4, p. 25; Type C (Consistency)]. Is it consistent that every normal Hausdorff `k`-space is
collectionwise normal? -/
def TallNormalKSpacesCollectionwiseNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → NormalSpace X → IsKSpace X → IsCollectionwiseNormal X

/-- Collectionwise Hausdorff reflection at singular strong limit cardinals
[van-mill-reed-1990-open-problems, Ch. 3 (Tall), Question C2, p. 25; Ch. 4 (Watson), Problem 9, p.
42; Type A (ZFC)]. If `κ` is a singular strong limit cardinal and `X` is normal `T₁` of character `<
κ` and `< κ`-CWH, must `X` be `κ`-CWH? -/
def TallSingularStrongLimitNormalCwh : Prop :=
  ∀ (κ : Cardinal.{0}),
    (ℵ₀ : Cardinal.{0}) < κ → (Cardinal.ord κ).cof < κ →
    (∀ μ : Cardinal.{0}, μ < κ → (2 : Cardinal.{0}) ^ μ < κ) →
    ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X → topCharacter X < κ →
      (∀ D : Set X, IsClosed D → IsDiscrete D → #D < κ →
        ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
          Pairwise (fun x y => Disjoint (U x) (U y))) →
      ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ κ →
        ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
          Pairwise (fun x y => Disjoint (U x) (U y))

/-- Reflection of weak collectionwise Hausdorffness [van-mill-reed-1990-open-problems, Ch. 3 (Tall),
Question D1, p. 26; Type C (Consistency)]. Is it consistent that every first-countable Hausdorff
weakly `ℵ₁`-CWH space is weakly CWH? -/
def TallFirstCountableWeaklyAlephOneCwhReflection : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → FirstCountableTopology X →
    (∀ D : Set X, IsClosed D → IsDiscrete D → #D = (ℵ₁ : Cardinal.{0}) →
      ∃ E ⊆ D, #E = (ℵ₁ : Cardinal.{0}) ∧
        ∃ U : E → Set X, (∀ x : E, IsOpen (U x) ∧ x.val ∈ U x) ∧
          Pairwise (fun x y => Disjoint (U x) (U y))) →
    ∀ D : Set X, IsClosed D → IsDiscrete D → D.Infinite →
      ∃ E ⊆ D, #E = #D ∧
        ∃ U : E → Set X, (∀ x : E, IsOpen (U x) ∧ x.val ∈ U x) ∧
          Pairwise (fun x y => Disjoint (U x) (U y))

/-- Weak versus full collectionwise normality in first-countable normal spaces
[van-mill-reed-1990-open-problems, Ch. 3 (Tall), Question D2, p. 26; Type C (Consistency)]. Is it
consistent that every normal first-countable Hausdorff space is weakly collectionwise normal while
some such space is not collectionwise normal? -/
def TallNormalFirstCountableWeaklyCwnNotCwn : Prop :=
  (∀ (X : Type) [TopologicalSpace X], T2Space X → NormalSpace X → FirstCountableTopology X →
    ∀ (ι : Type) (F : ι → Set X), Infinite ι → (∀ i, IsClosed (F i)) →
      OpenProblems.IsDiscreteFamily F →
      ∃ (J : Set ι) (U : J → Set X), #J = #ι ∧
        (∀ j : J, IsOpen (U j) ∧ F j.val ⊆ U j) ∧
        Pairwise (fun j₁ j₂ => Disjoint (U j₁) (U j₂))) ∧
  (∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ NormalSpace X ∧ FirstCountableTopology X ∧ ¬ IsCollectionwiseNormal X)

/-- Witnessing normality with fewer than `2^{ℵ₁}` basic functions [van-mill-reed-1990-open-problems,
Ch. 3 (Tall), Question D3, p. 27; Type C (Consistency)]. Can a normal `T₁` space contain an
unseparated closed discrete subset `Y` of size `ℵ₁` whose normality is witnessed by fewer than
`2^{ℵ₁}` basic functions? -/
def TallSmallWitnessNormalityUnseparated : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (Y : Set X),
    NormalSpace X ∧ T1Space X ∧ IsClosed Y ∧ IsDiscrete Y ∧ #Y = (ℵ₁ : Cardinal.{0}) ∧
    (∃ ℱ : Set (Y → Set X), #ℱ < (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ∧
      (∀ f ∈ ℱ, ∀ y : Y, IsOpen (f y) ∧ f y ∩ Y = {y.val}) ∧
      ∀ Z : Set Y, ∃ f ∈ ℱ, Disjoint (⋃ y ∈ Z, f y) (⋃ y ∈ Zᶜ, f y)) ∧
    ¬ ∃ U : Y → Set X, (∀ y : Y, IsOpen (U y) ∧ y.val ∈ U y) ∧
      Pairwise (fun y₁ y₂ => Disjoint (U y₁) (U y₂))

/-- Equivalence of CH with separation from `< 2^{ℵ₀}` normality witnesses
[van-mill-reed-1990-open-problems, Ch. 3 (Tall), Question D4, p. 27; Type A (ZFC)]. Does the
assertion that every `ℵ₁`-sized closed discrete set witnessed by fewer than `𝔠` basic functions is
separated imply CH? -/
def TallSmallWitnessNormalityEquivCh : Prop :=
  (∀ (X : Type) [TopologicalSpace X] (Y : Set X),
    NormalSpace X → T1Space X → IsClosed Y → IsDiscrete Y → #Y = (ℵ₁ : Cardinal.{0}) →
    (∃ ℱ : Set (Y → Set X), #ℱ < (𝔠 : Cardinal.{0}) ∧
      (∀ f ∈ ℱ, ∀ y : Y, IsOpen (f y) ∧ f y ∩ Y = {y.val}) ∧
      ∀ Z : Set Y, ∃ f ∈ ℱ, Disjoint (⋃ y ∈ Z, f y) (⋃ y ∈ Zᶜ, f y)) →
    ∃ U : Y → Set X, (∀ y : Y, IsOpen (U y) ∧ y.val ∈ U y) ∧
      Pairwise (fun y₁ y₂ => Disjoint (U y₁) (U y₂))) →
  Cardinal.continuum.{0} = (ℵ₁ : Cardinal.{0})

/-- Normality witnesses under `2^{ℵ₀} < 2^{ℵ₁}` [van-mill-reed-1990-open-problems, Ch. 3 (Tall),
Question D5, p. 27; Type B (Conditional)]. Does `2^{ℵ₀} < 2^{ℵ₁}` imply that every `ℵ₁`-sized closed
discrete set witnessed by fewer than `𝔠` basic functions is separated? -/
def TallCardinalInequalityWitnessNormalitySeparated : Prop :=
  (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) < (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) →
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X),
    NormalSpace X → T1Space X → IsClosed Y → IsDiscrete Y → #Y = (ℵ₁ : Cardinal.{0}) →
    (∃ ℱ : Set (Y → Set X), #ℱ < (𝔠 : Cardinal.{0}) ∧
      (∀ f ∈ ℱ, ∀ y : Y, IsOpen (f y) ∧ f y ∩ Y = {y.val}) ∧
      ∀ Z : Set Y, ∃ f ∈ ℱ, Disjoint (⋃ y ∈ Z, f y) (⋃ y ∈ Zᶜ, f y)) →
    ∃ U : Y → Set X, (∀ y : Y, IsOpen (U y) ∧ y.val ∈ U y) ∧
      Pairwise (fun y₁ y₂ => Disjoint (U y₁) (U y₂))

/-- Jones's lemma for separable first-countable countably paracompact spaces
[van-mill-reed-1990-open-problems, Ch. 3 (Tall), Question D6, p. 27; Ch. 4 (Watson), Problem 26, p.
47; Type C (Consistency)]. Does `2^{ℵ₀} < 2^{ℵ₁}` imply that every separable, first-countable,
countably paracompact Hausdorff space is collectionwise Hausdorff? The source asks this under 2^ℵ₀ <
2^ℵ₁; the statement here drops that hypothesis, so a proof from it shows the statement consistent.
-/
def TallSeparableCountablyParacompactCwn : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → SeparableSpace X → FirstCountableTopology X → CountablyParacompactSpace X →
    IsCollectionwiseHausdorff X

/-- Jones's lemma for separable first-countable countably paracompact spaces
[van-mill-reed-1990-open-problems, Ch. 3 (Tall), Question D6, p. 27; Ch. 4 (Watson), Problem 26, p.
47; Type B (Conditional)]. Does `2^{ℵ₀} < 2^{ℵ₁}` imply that every separable, first-countable,
countably paracompact Hausdorff space is collectionwise Hausdorff? This is the question as the
source poses it, under 2^ℵ₀ < 2^ℵ₁; TBE-OP-1700 states the conclusion alone. It is a model question:
a model of 2^ℵ₀ < 2^ℵ₁ in which the conclusion fails answers it. -/
def TallSeparableCountablyParacompactCwnConditional : Prop :=
  (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) < (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) →
    TallSeparableCountablyParacompactCwn

/-- Laver-Comfort dominating family problem on `ℕ^{ω₁}` [van-mill-reed-1990-open-problems, Ch. 3
(Tall), Question D7, p. 27; Ch. 11 (Vaughan), Problem 2.16, p. 201; Type C (Consistency)]. Is it
consistent that some family of fewer than `2^{ℵ₁}` functions dominates every function `ω₁ → ℕ`? -/
def TallDominatingFamilyOmegaOneToOmegaSmall : Prop :=
  ∃ F : Set (TopologyByExample.OmegaOne → ℕ),
    #F < (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ∧
    ∀ g : TopologyByExample.OmegaOne → ℕ, ∃ f ∈ F, ∀ α, g α ≤ f α

/-- Normal space with a `σ`-disjoint base failing collectionwise normality
[van-mill-reed-1990-open-problems, Ch. 3 (Tall), Question E2, p. 28; Type C (Consistency)]. Can
there exist a normal `T₁` space with a `σ`-disjoint base that fails to be collectionwise normal? -/
def TallNormalSigmaDisjointBaseNonCwn : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ HasSigmaDisjointBase X ∧ ¬ IsCollectionwiseNormal X

/-- ZFC first-countable para-Lindelöf regular non-paracompact space
[van-mill-reed-1990-open-problems, Ch. 3 (Tall), Question E3(a), p. 28; Type A (ZFC)]. Does there
exist in ZFC a first-countable, para-Lindelöf, regular `T₁` space that is not paracompact? -/
def TallZfcFirstCountableParaLindelofRegularNonParacompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ FirstCountableTopology X ∧
    IsParaLindelof X ∧ ¬ ParacompactSpace X

/-- ZFC first-countable para-Lindelöf normal non-paracompact space
[van-mill-reed-1990-open-problems, Ch. 3 (Tall), Question E3(b), p. 28; Type A (ZFC)]. Does there
exist in ZFC a first-countable, para-Lindelöf, normal `T₁` space that is not paracompact? -/
def TallZfcFirstCountableParaLindelofNormalNonParacompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ FirstCountableTopology X ∧
    IsParaLindelof X ∧ ¬ ParacompactSpace X

/-- Separability of first-countable Hausdorff spaces with the Šanin condition
[van-mill-reed-1990-open-problems, Ch. 3 (Tall), Question G2, p. 30; Type A (ZFC)]. Must every
first-countable Hausdorff space having caliber `κ` for every regular uncountable cardinal `κ` be
separable? -/
def TallFirstCountableShaninSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → FirstCountableTopology X →
    (∀ κ : Type, (ℵ₀ : Cardinal.{0}) < #κ → (Cardinal.ord #κ).cof = #κ → HasCaliber X κ) →
    SeparableSpace X

/-! ### 4. Watson's Wishes (Ch. 4) -/

/-- Normal non-CWH space of character `ℵ₂` under CH [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 1, p. 40; Type B (Conditional)]. Does CH imply the existence of a normal `T₁`
space of character `ℵ₂` that is not collectionwise Hausdorff? -/
def WatsonChNormalNonCwhCharAlephTwo : Prop :=
  Cardinal.continuum.{0} = (ℵ₁ : Cardinal.{0}) →
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ topCharacter X = (Cardinal.aleph 2 : Cardinal.{0}) ∧
    ¬ IsCollectionwiseHausdorff X

/-- Normal non-CWH space of character `𝔠` under `¬CH` [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 2, p. 38; Type B (Conditional)]. Does `¬CH` imply the existence of a normal `T₁`
space of character `𝔠` that is not collectionwise Hausdorff? -/
def WatsonNotChNormalNonCwhCharContinuum : Prop :=
  Cardinal.continuum.{0} ≠ (ℵ₁ : Cardinal.{0}) →
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ topCharacter X = (𝔠 : Cardinal.{0}) ∧
    ¬ IsCollectionwiseHausdorff X

/-- Generating `P(ω₁)` under countable unions [van-mill-reed-1990-open-problems, Ch. 4 (Watson),
Problem 3, p. 38; Type B (Conditional)]. Does `2^{ℵ₀} < 2^{ℵ₁}` rule out a family of `< 2^{ℵ₁}`
subsets of `ω₁` generating all subsets of `ω₁` by countable unions? -/
def WatsonPowerSetOmegaOneCountableUnionsGen : Prop :=
  (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) < (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) →
  ¬ ∃ ℱ : Set (Set TopologyByExample.OmegaOne),
      #ℱ < (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ∧
      ∀ A : Set TopologyByExample.OmegaOne,
        ∃ C : ℕ → Set TopologyByExample.OmegaOne, (∀ n, C n ∈ ℱ) ∧ ⋃ n, C n = A

/-- Countable-union generator of `P(ω₁)` of size `ℵ₂` with `2^{ℵ₀} = 2^{ℵ₁} = ℵ₃`
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 4, p. 38; Type C (Consistency)]. Is
`2^{ℵ₀} = 2^{ℵ₁} = ℵ₃` consistent with a family of `ℵ₂` subsets of `ω₁` generating `P(ω₁)` via
countable unions? -/
def WatsonPowerSetOmegaOneGenSizeAlephTwo : Prop :=
  (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) = (Cardinal.aleph 3 : Cardinal.{0}) ∧
  (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) = (Cardinal.aleph 3 : Cardinal.{0}) ∧
  ∃ ℱ : Set (Set TopologyByExample.OmegaOne),
    #ℱ = (Cardinal.aleph 2 : Cardinal.{0}) ∧
    ∀ A : Set TopologyByExample.OmegaOne,
      ∃ C : ℕ → Set TopologyByExample.OmegaOne, (∀ n, C n ∈ ℱ) ∧ ⋃ n, C n = A

/-- Does `◇_S` for all stationary `S ⊆ ω₁` imply `ℵ₁`-CWH for normal first-countable spaces?
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 6, p. 39; Type C (Consistency)]. The
source asks this under ◇_S for every stationary S ⊆ ω₁; the statement here drops that hypothesis, so
a proof from it shows the statement consistent. -/
def WatsonDiamondAllStationaryNormalFcAlephOneCwh : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X → FirstCountableTopology X →
    ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ (ℵ₁ : Cardinal.{0}) →
      ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
        Pairwise (fun x y => Disjoint (U x) (U y))

/-- Does `◇_S` for all stationary `S ⊆ ω₁` imply `ℵ₁`-CWH for normal first-countable spaces?
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 6, p. 39; Type B (Conditional)]. This is
the question as the source poses it, under ◇_S for every stationary S ⊆ ω₁; TBE-OP-3688 states the
conclusion alone. It is a model question: a model of ◇_S for every stationary S ⊆ ω₁ in which the
conclusion fails answers it. -/
def WatsonDiamondAllStationaryNormalFcAlephOneCwhConditional : Prop :=
  (∀ S : Set TopologyByExample.OmegaOne,
    (∀ C : Set TopologyByExample.OmegaOne, IsClosed C → (∀ α, ∃ β ∈ C, α ≤ β) → (S ∩ C).Nonempty) →
    ∃ A : TopologyByExample.OmegaOne → Set TopologyByExample.OmegaOne,
      (∀ α, A α ⊆ Iio α) ∧
      ∀ X : Set TopologyByExample.OmegaOne,
        ∀ C : Set TopologyByExample.OmegaOne, IsClosed C → (∀ α, ∃ β ∈ C, α ≤ β) →
          ∃ α ∈ S ∩ C, A α = X ∩ Iio α) →
    WatsonDiamondAllStationaryNormalFcAlephOneCwh

/-- Fleissner's GCH reflection question for normal first-countable spaces
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 8, p. 40; Type C (Consistency)]. Does GCH
imply that every normal, first-countable, `T₁`, `ℵ₁`-collectionwise Hausdorff space is
collectionwise Hausdorff? The source asks this under GCH; the statement here drops that hypothesis,
so a proof from it shows the statement consistent. -/
def WatsonGchNormalFcAlephOneCwhImpliesCwh : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X → FirstCountableTopology X →
    (∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ (ℵ₁ : Cardinal.{0}) →
      ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
        Pairwise (fun x y => Disjoint (U x) (U y))) →
    IsCollectionwiseHausdorff X

/-- Fleissner's GCH reflection question for normal first-countable spaces
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 8, p. 40; Type B (Conditional)]. Does GCH
imply that every normal, first-countable, `T₁`, `ℵ₁`-collectionwise Hausdorff space is
collectionwise Hausdorff? This is the question as the source poses it, under GCH; TBE-OP-2571 states
the conclusion alone. It is a model question: a model of GCH in which the conclusion fails answers
it. -/
def WatsonGchNormalFcAlephOneCwhImpliesCwhConditional : Prop :=
  (∀ κ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) ≤ κ → (2 : Cardinal.{0}) ^ κ = Order.succ κ) →
    WatsonGchNormalFcAlephOneCwhImpliesCwh

/-- Weak `ℵ₂`-collectionwise Hausdorffness under CH [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 10, p. 40; Type B (Conditional)]. Does CH imply that every normal first-countable
`T₁` space is weakly `ℵ₂`-CWH? -/
def WatsonChNormalFcWeaklyAlephTwoCwh : Prop :=
  Cardinal.continuum.{0} = (ℵ₁ : Cardinal.{0}) →
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X → FirstCountableTopology X →
    ∀ D : Set X, IsClosed D → IsDiscrete D → #D = (Cardinal.aleph 2 : Cardinal.{0}) →
      ∃ E ⊆ D, #E = (Cardinal.aleph 2 : Cardinal.{0}) ∧
        ∃ U : E → Set X, (∀ x : E, IsOpen (U x) ∧ x.val ∈ U x) ∧
          Pairwise (fun x y => Disjoint (U x) (U y))

/-- Reduction of normal Moore spaces to non-CWN wrt metrizable closed sets
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 13, p. 41; Type A (ZFC)]. Does a
non-metrizable normal Moore space yield a normal Moore space with an unseparated discrete family of
metrizable closed sets? -/
def WatsonNormalMooreImpliesNotCwnMetrizable : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    IsMooreSpace X ∧ NormalSpace X ∧ ¬ MetrizableSpace X) →
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    IsMooreSpace Y ∧ NormalSpace Y ∧
    ∃ (ι : Type) (F : ι → Set Y),
      (∀ i, IsClosed (F i) ∧ MetrizableSpace (F i)) ∧ OpenProblems.IsDiscreteFamily F ∧
      ¬ ∃ U : ι → Set Y, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧
        Pairwise (fun i j => Disjoint (U i) (U j))

/-- Para-Lindelöf reduction for normal Moore spaces [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 14, p. 41; Type A (ZFC)]. Does the existence of a non-metrizable normal Moore
space imply the existence of a para-Lindelöf one? -/
def WatsonNormalMooreImpliesParaLindelofNormalMoore : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    IsMooreSpace X ∧ NormalSpace X ∧ ¬ MetrizableSpace X) →
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    IsMooreSpace Y ∧ NormalSpace Y ∧ IsParaLindelof Y ∧ ¬ MetrizableSpace Y

/-- Čech-complete locally connected normal Moore spaces [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 15, p. 42; Type A (ZFC)]. Is every Čech-complete, locally connected, normal Moore
space metrizable? -/
def WatsonCechCompleteLocallyConnectedNormalMooreMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace X → NormalSpace X → LocallyConnectedSpace X →
    IsGδ (range (stoneCechUnit : X → StoneCech X)) → MetrizableSpace X

/-- Countably paracompact locally compact metacompact spaces [van-mill-reed-1990-open-problems, Ch.
4 (Watson), Problem 18, p. 43; Type A (ZFC)]. Must every countably paracompact, locally compact,
metacompact Hausdorff space be paracompact? -/
def WatsonCountablyParacompactLcMetacompactParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → LocallyCompactSpace X → CountablyParacompactSpace X →
    MetacompactSpace X → ParacompactSpace X

/-- Normal locally compact meta-Lindelöf spaces under `MA(ℵ₁)` [van-mill-reed-1990-open-problems,
Ch. 4 (Watson), Problem 19, p. 43; Type B (Conditional)]. Does `MA(ℵ₁)` imply that every normal,
locally compact, meta-Lindelöf Hausdorff space is paracompact? -/
def WatsonMaAlephOneNormalLcMetaLindelofParacompact : Prop :=
  MartinsAxiomKappa (ℵ₁ : Cardinal.{0}) →
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → LocallyCompactSpace X → NormalSpace X → IsMetaLindelof X → ParacompactSpace X

/-- Locally compact normal non-CWH to first-countable normal non-CWH
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 21, p. 44; Type A (ZFC)]. Does a locally
compact normal Hausdorff non-CWH space imply a first-countable normal `T₁` non-CWH space? -/
def WatsonLcNormalNonCwhImpliesFcNormalNonCwh : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ LocallyCompactSpace X ∧ NormalSpace X ∧ ¬ IsCollectionwiseHausdorff X) →
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    NormalSpace Y ∧ T1Space Y ∧ FirstCountableTopology Y ∧ ¬ IsCollectionwiseHausdorff Y

/-- Rudin's Conjecture 1 on collectionwise Hausdorffness of normal manifolds
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 23, p. 44; Ch. 10 (Rudin), Conjecture 1,
p. 185; Type A (ZFC)]. Is every normal connected Hausdorff `n`-manifold collectionwise Hausdorff? -/
def WatsonRudinNormalManifoldCwh : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X],
    T2Space X → ConnectedSpace X → NormalSpace X →
    (∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ))) →
    IsCollectionwiseHausdorff X

/-- Non-countable-paracompactness of special Aronszajn trees under `2^{ℵ₀} < 2^{ℵ₁}`
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 27, p. 46; Type C (Consistency)]. Does
`2^{ℵ₀} < 2^{ℵ₁}` imply that no special Aronszajn tree with the tree topology is countably
paracompact? The source asks this under 2^ℵ₀ < 2^ℵ₁; the statement here drops that hypothesis, so a
proof from it shows the statement consistent. -/
def WatsonSpecialAronszajnTreeNotCountablyParacompact : Prop :=
  ∀ (T : Type) [PartialOrder T] [TopologicalSpace T] (ht : T → TopologyByExample.OmegaOne),
    (∀ s t : T, s < t → ht s < ht t) →
    (∀ (t : T) (β : TopologyByExample.OmegaOne), β < ht t → ∃ s < t, ht s = β) →
    (∀ t a b : T, a < t → b < t → a ≤ b ∨ b ≤ a) →
    (∀ α : TopologyByExample.OmegaOne, (ht ⁻¹' {α}).Countable ∧ (ht ⁻¹' {α}).Nonempty) →
    (∃ A : ℕ → Set T, (⋃ n, A n = univ) ∧ ∀ n, ∀ x ∈ A n, ∀ y ∈ A n, x ≤ y → x = y) →
    (∀ U : Set T, IsOpen U ↔ ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x : T | s < x ∧ x ≤ t} ⊆ U) →
    ¬ CountablyParacompactSpace T

/-- Non-countable-paracompactness of special Aronszajn trees under `2^{ℵ₀} < 2^{ℵ₁}`
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 27, p. 46; Type B (Conditional)]. Does
`2^{ℵ₀} < 2^{ℵ₁}` imply that no special Aronszajn tree with the tree topology is countably
paracompact? This is the question as the source poses it, under 2^ℵ₀ < 2^ℵ₁; TBE-OP-2576 states the
conclusion alone. It is a model question: a model of 2^ℵ₀ < 2^ℵ₁ in which the conclusion fails
answers it. -/
def WatsonSpecialAronszajnTreeNotCountablyParacompactConditional : Prop :=
  (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) < (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) →
    WatsonSpecialAronszajnTreeNotCountablyParacompact

/-- Shapirovskii-Tall extent bound for countably paracompact first-countable spaces
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 28, p. 46; Type C (Consistency)]. If `κ ↦
2^κ` is injective on infinite cardinals, does every countably paracompact first-countable `T₁` space
satisfy `e(X) ≤ c(X)`? The source asks this under the injectivity of κ ↦ 2^κ on infinite cardinals;
the statement here drops that hypothesis, so a proof from it shows the statement consistent. -/
def WatsonInjectiveContinuumCountablyParacompactFcExtentLeCellularity : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → FirstCountableTopology X → CountablyParacompactSpace X →
    max ℵ₀ (topExtent X) ≤ max ℵ₀ (topCellularity X)

/-- Does `◇*` imply `ℵ₁`-CWH for countably paracompact first-countable spaces?
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 29, p. 47; Type C (Consistency)]. The
source asks this under ◇*; the statement here drops that hypothesis, so a proof from it shows the
statement consistent. -/
def WatsonDiamondStarCountablyParacompactFcAlephOneCwh : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → FirstCountableTopology X → CountablyParacompactSpace X →
    ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ (ℵ₁ : Cardinal.{0}) →
      ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
        Pairwise (fun x y => Disjoint (U x) (U y))

/-- Wage's problem on countably paracompact versus normal Moore spaces
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 30, p. 47; Type A (ZFC)]. Does the
existence of a countably paracompact non-normal Moore space imply the existence of a normal
non-metrizable Moore space? -/
def WatsonCountablyParacompactNonNormalMooreImpliesNormalNonMetrizable : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    IsMooreSpace X ∧ CountablyParacompactSpace X ∧ ¬ NormalSpace X) →
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    IsMooreSpace Y ∧ NormalSpace Y ∧ ¬ MetrizableSpace Y

/-- Countable paracompactness of collectionwise Hausdorff `ω₁`-trees
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 31, p. 47; Type A (ZFC)]. Must every
collectionwise Hausdorff `ω₁`-tree with the tree topology be countably paracompact? -/
def WatsonCwhOmegaOneTreeCountablyParacompact : Prop :=
  ∀ (T : Type) [PartialOrder T] [TopologicalSpace T] (ht : T → TopologyByExample.OmegaOne),
    (∀ s t : T, s < t → ht s < ht t) →
    (∀ (t : T) (β : TopologyByExample.OmegaOne), β < ht t → ∃ s < t, ht s = β) →
    (∀ t a b : T, a < t → b < t → a ≤ b ∨ b ≤ a) →
    (∀ α : TopologyByExample.OmegaOne, (ht ⁻¹' {α}).Countable ∧ (ht ⁻¹' {α}).Nonempty) →
    (∀ U : Set T, IsOpen U ↔ ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x : T | s < x ∧ x ≤ t} ⊆ U) →
    IsCollectionwiseHausdorff T → CountablyParacompactSpace T

/-- Normal non-CWN space that is CWN wrt CWN closed sets [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 32, p. 48; Type A (ZFC)]. Does there exist a normal `T₁` space that is not
collectionwise normal, yet separates every discrete family of collectionwise normal closed subsets?
-/
def WatsonNormalNotCwnYetCwnWrtCwnSets : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ ¬ IsCollectionwiseNormal X ∧
    ∀ (ι : Type) (F : ι → Set X),
      (∀ i, IsClosed (F i) ∧ IsCollectionwiseNormal (F i)) →
      OpenProblems.IsDiscreteFamily F →
      ∃ U : ι → Set X, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧
        Pairwise (fun i j => Disjoint (U i) (U j))

/-- ZFC CWH Moore space not CWN wrt compact sets [van-mill-reed-1990-open-problems, Ch. 4 (Watson),
Problem 33, p. 48; Ch. 9 (Reed), Problem 4.2, p. 172; Type A (ZFC)]. Does there exist in ZFC a
collectionwise Hausdorff Moore space with an unseparated discrete family of compact subsets? -/
def WatsonReedCwhMooreNotCwnCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMooreSpace X ∧ IsCollectionwiseHausdorff X ∧
    ∃ (ι : Type) (K : ι → Set X),
      (∀ i, IsCompact (K i)) ∧ OpenProblems.IsDiscreteFamily K ∧
      ¬ ∃ U : ι → Set X, (∀ i, IsOpen (U i) ∧ K i ⊆ U i) ∧
        Pairwise (fun i j => Disjoint (U i) (U j))

/-- Normal CWH space not CWN wrt `ℵ₁` compact sets [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 34, p. 48; Type A (ZFC)]. Does there exist a normal `T₁` CWH space with an
unseparated discrete family of `ℵ₁` compact subsets? -/
def WatsonNormalCwhNotCwnAlephOneCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ IsCollectionwiseHausdorff X ∧
    ∃ K : TopologyByExample.OmegaOne → Set X,
      (∀ α, IsCompact (K α)) ∧ OpenProblems.IsDiscreteFamily K ∧
      ¬ ∃ U : TopologyByExample.OmegaOne → Set X,
        (∀ α, IsOpen (U α) ∧ K α ⊆ U α) ∧
        Pairwise (fun α β => Disjoint (U α) (U β))

/-- First-countable normal CWH space not CWN wrt compact sets [van-mill-reed-1990-open-problems, Ch.
4 (Watson), Problem 35, p. 48; Type C (Consistency)]. Can there exist a normal, first-countable,
`T₁` CWH space with an unseparated discrete family of compact subsets? -/
def WatsonNormalFcCwhNotCwnCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ FirstCountableTopology X ∧ IsCollectionwiseHausdorff X ∧
    ∃ (ι : Type) (K : ι → Set X),
      (∀ i, IsCompact (K i)) ∧ OpenProblems.IsDiscreteFamily K ∧
      ¬ ∃ U : ι → Set X, (∀ i, IsOpen (U i) ∧ K i ⊆ U i) ∧
        Pairwise (fun i j => Disjoint (U i) (U j))

/-- Paracompactness of meta-Lindelöf collectionwise normal spaces [van-mill-reed-1990-open-problems,
Ch. 4 (Watson), Problem 42, p. 51; Type C (Consistency)]. Is it consistent that every meta-Lindelöf,
collectionwise normal `T₁` space is paracompact? -/
def WatsonMetaLindelofCwnParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → NormalSpace X → IsCollectionwiseNormal X → IsMetaLindelof X → ParacompactSpace X

/-- Paracompactness of para-Lindelöf screenable normal spaces [van-mill-reed-1990-open-problems, Ch.
4 (Watson), Problem 43, p. 51; Type A (ZFC)]. Is every para-Lindelöf, screenable, normal `T₁` space
paracompact? -/
def WatsonParaLindelofScreenableNormalParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    NormalSpace X → T1Space X → IsParaLindelof X → IsScreenable X → ParacompactSpace X

/-- Normality of para-Lindelöf screenable regular spaces [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 44, p. 52; Type A (ZFC)]. Is every para-Lindelöf, screenable, regular `T₁` space
normal? -/
def WatsonParaLindelofScreenableRegularNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsParaLindelof X → IsScreenable X → NormalSpace X

/-- ZFC Dowker space of cardinality `< ℵ_ω` [van-mill-reed-1990-open-problems, Ch. 4 (Watson),
Problem 48, p. 52; Type A (ZFC)]. Does there exist in ZFC a Dowker space of cardinality strictly
less than `ℵ_ω`? -/
def WatsonDowkerCardLtAlephOmega : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsDowkerSpace X ∧ #X < (Cardinal.aleph Ordinal.omega0 : Cardinal.{0})

/-- Collectionwise normal reduction for screenable Dowker spaces [van-mill-reed-1990-open-problems,
Ch. 4 (Watson), Problem 53, p. 53; Type A (ZFC)]. Does a screenable normal `T₁` non-paracompact
space yield a screenable collectionwise normal `T₁` non-paracompact space? -/
def WatsonScreenableNormalNonParacompactImpliesCwn : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ IsScreenable X ∧ ¬ ParacompactSpace X) →
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    NormalSpace Y ∧ T1Space Y ∧ IsCollectionwiseNormal Y ∧
    IsScreenable Y ∧ ¬ ParacompactSpace Y

/-- Open subspace of a connected compact Hausdorff CDH space [van-mill-reed-1990-open-problems, Ch.
4 (Watson), Problem 64, p. 56; Type A (ZFC)]. Does there exist a connected compact Hausdorff CDH
space having a nonempty open subspace that is not CDH? -/
def WatsonConnectedCompactCdhOpenSubspaceNotCdh : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (U : Set X),
    CompactSpace X ∧ T2Space X ∧ ConnectedSpace X ∧ IsCountablyDenseHomogeneous X ∧
    IsOpen U ∧ U.Nonempty ∧ ¬ IsCountablyDenseHomogeneous U

/-- Connected homogeneous non-CDH open subset of a connected CDH space
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 65, p. 57; Type A (ZFC)]. Does there
exist a connected Hausdorff CDH space with a connected homogeneous open subspace that is not CDH? -/
def WatsonConnectedCdhOpenConnectedHomogeneousNotCdh : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (U : Set X),
    T2Space X ∧ ConnectedSpace X ∧ IsCountablyDenseHomogeneous X ∧
    IsOpen U ∧ U.Nonempty ∧ ConnectedSpace U ∧ IsHomogeneousSpace U ∧
    ¬ IsCountablyDenseHomogeneous U

/-- Strong local homogeneity of connected compact Hausdorff CDH spaces
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 66, p. 57; Type A (ZFC)]. Must every
connected compact Hausdorff CDH space be strongly locally homogeneous? -/
def WatsonConnectedCompactCdhSlh : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → ConnectedSpace X → IsCountablyDenseHomogeneous X →
    ∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧
      ∀ U ∈ ℬ, ∀ x ∈ U, ∀ y ∈ U,
        ∃ h : X ≃ₜ X, h x = y ∧ ∀ z ∉ U, h z = z

/-- Strong 2-homogeneity of connected Hausdorff CDH spaces [van-mill-reed-1990-open-problems,
Ch. 4 (Watson), Problem 68, p. 60]. Can a homeomorphism carry any ordered pair of distinct points
to any other such pair? -/
def WatsonConnectedCdhTwoHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → ConnectedSpace X → IsCountablyDenseHomogeneous X →
    ∀ a₁ a₂ b₁ b₂ : X, a₁ ≠ a₂ → b₁ ≠ b₂ →
      ∃ h : X ≃ₜ X, h a₁ = b₁ ∧ h a₂ = b₂

/-- Dimension transfer for `BA(ℝ^m, ℵ₁)` (`m, n ≥ 2`) [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 69, p. 58; Type A (ZFC)]. Does `BA(ℝ^m, ℵ₁)` imply `BA(ℝ^n, ℵ₁)` whenever `m, n ≥
2`? -/
def WatsonBaEuclideanDimensionTransfer : Prop :=
  ∀ m n : ℕ, 2 ≤ m → 2 ≤ n →
    (∀ A B : Set (Fin m → ℝ),
      (∀ U : Set (Fin m → ℝ), IsOpen U → U.Nonempty →
        #((A ∩ U : Set (Fin m → ℝ))) = (ℵ₁ : Cardinal.{0})) →
      (∀ U : Set (Fin m → ℝ), IsOpen U → U.Nonempty →
        #((B ∩ U : Set (Fin m → ℝ))) = (ℵ₁ : Cardinal.{0})) →
      ∃ h : (Fin m → ℝ) ≃ₜ (Fin m → ℝ), h '' A = B) →
    ∀ A B : Set (Fin n → ℝ),
      (∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty →
        #((A ∩ U : Set (Fin n → ℝ))) = (ℵ₁ : Cardinal.{0})) →
      (∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty →
        #((B ∩ U : Set (Fin n → ℝ))) = (ℵ₁ : Cardinal.{0})) →
      ∃ h : (Fin n → ℝ) ≃ₜ (Fin n → ℝ), h '' A = B

/-- Does `BA(ℝ, ℵ₁)` imply `BA(ℝ^n, ℵ₁)`? [van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem
70, p. 58; Type A (ZFC)]. Does `BA(ℝ, ℵ₁)` imply `BA(ℝ^n, ℵ₁)` for every `n ≥ 2`? -/
def WatsonBaRealImpliesBaEuclidean : Prop :=
  (∀ A B : Set ℝ,
    (∀ U : Set ℝ, IsOpen U → U.Nonempty → #((A ∩ U : Set ℝ)) = (ℵ₁ : Cardinal.{0})) →
    (∀ U : Set ℝ, IsOpen U → U.Nonempty → #((B ∩ U : Set ℝ)) = (ℵ₁ : Cardinal.{0})) →
    ∃ h : ℝ ≃ₜ ℝ, h '' A = B) →
  ∀ n : ℕ, 2 ≤ n →
    ∀ A B : Set (Fin n → ℝ),
      (∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty →
        #((A ∩ U : Set (Fin n → ℝ))) = (ℵ₁ : Cardinal.{0})) →
      (∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty →
        #((B ∩ U : Set (Fin n → ℝ))) = (ℵ₁ : Cardinal.{0})) →
      ∃ h : (Fin n → ℝ) ≃ₜ (Fin n → ℝ), h '' A = B

/-- Downward cardinal monotonicity of `BA(ℝ^n, κ)` [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 71, p. 58; Type A (ZFC)]. If `n ≥ 1` and `ℵ₁ ≤ κ < μ ≤ 𝔠`, does `BA(ℝ^n, μ)` imply
`BA(ℝ^n, κ)`? -/
def WatsonBaEuclideanCardinalMonotonicity : Prop :=
  ∀ (n : ℕ) (κ μ : Cardinal.{0}),
    1 ≤ n → (ℵ₁ : Cardinal.{0}) ≤ κ → κ < μ → μ ≤ (𝔠 : Cardinal.{0}) →
    (∀ A B : Set (Fin n → ℝ),
      (∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty → #((A ∩ U : Set (Fin n → ℝ))) = μ) →
      (∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty → #((B ∩ U : Set (Fin n → ℝ))) = μ) →
      ∃ h : (Fin n → ℝ) ≃ₜ (Fin n → ℝ), h '' A = B) →
    ∀ A B : Set (Fin n → ℝ),
      (∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty → #((A ∩ U : Set (Fin n → ℝ))) = κ) →
      (∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty → #((B ∩ U : Set (Fin n → ℝ))) = κ) →
      ∃ h : (Fin n → ℝ) ≃ₜ (Fin n → ℝ), h '' A = B

/-- Baumgartner's problem `BA(ℝ, ℵ₂)` [van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 72,
p. 58; Type C (Consistency)]. Is it consistent with `ℵ₂ ≤ 𝔠` that any two `ℵ₂`-dense subsets of `ℝ`
are equivalent under an autohomeomorphism of `ℝ`? -/
def WatsonBaumgartnerBaRealAlephTwo : Prop :=
  (Cardinal.aleph 2 : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}) ∧
  ∀ A B : Set ℝ,
    (∀ U : Set ℝ, IsOpen U → U.Nonempty → #((A ∩ U : Set ℝ)) = (Cardinal.aleph 2 : Cardinal.{0})) →
    (∀ U : Set ℝ, IsOpen U → U.Nonempty → #((B ∩ U : Set ℝ)) = (Cardinal.aleph 2 : Cardinal.{0})) →
    ∃ h : ℝ ≃ₜ ℝ, h '' A = B

/-- Does `BA(ℝ^n, κ)` imply `BA⁺(ℝ^n, κ)` for `n ≥ 2`? [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 73, p. 61; Type A (ZFC)]. -/
def WatsonBaImpliesBaPlusEuclidean : Prop :=
  ∀ (n : ℕ) (ι : Type), 2 ≤ n → (ℵ₁ : Cardinal.{0}) ≤ #ι → #ι ≤ (𝔠 : Cardinal.{0}) →
    (∀ A B : Set (Fin n → ℝ),
      (∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty → #((A ∩ U : Set (Fin n → ℝ))) = #ι) →
      (∀ U : Set (Fin n → ℝ), IsOpen U → U.Nonempty → #((B ∩ U : Set (Fin n → ℝ))) = #ι) →
      ∃ h : (Fin n → ℝ) ≃ₜ (Fin n → ℝ), h '' A = B) →
    ∀ A B : ι → Set (Fin n → ℝ),
      (∀ i, (A i).Countable ∧ Dense (A i)) → Pairwise (fun i j => Disjoint (A i) (A j)) →
      (∀ i, (B i).Countable ∧ Dense (B i)) → Pairwise (fun i j => Disjoint (B i) (B j)) →
      ∃ h : (Fin n → ℝ) ≃ₜ (Fin n → ℝ), ∀ i, h '' (A i) = B i

/-- Spectrum of complement counts in the lattice of topologies [van-mill-reed-1990-open-problems,
Ch. 4 (Watson), Problem 89, p. 64; Type A (ZFC)]. For every infinite `X` of size `κ`, is the set of
possible numbers of lattice complements of topologies on `X` given by Watson's cardinal formula? -/
def WatsonLatticeComplementsCardinalitySpectrum : Prop :=
  ∀ (X : Type), Infinite X →
    ∀ ν : Cardinal.{0},
      (∃ t : TopologicalSpace X,
        #{s : TopologicalSpace X | s ⊓ t = ⊥ ∧ s ⊔ t = ⊤} = ν) ↔
      (ν = 1 ∨
        (∃ μ : Cardinal.{0}, 0 < μ ∧ μ ≤ Order.succ #X ∧
          ν = (sSup {ρ : Cardinal.{0} |
            ∃ α : Cardinal.{0}, α < μ ∧ ρ = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ α)}) ^ #X) ∨
        (∃ μ : Cardinal.{0}, μ ≤ #X ∧ ν = (#X) ^ μ))

/-- Minimum cardinality of a self-`T₁`-complementary Hausdorff space
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 92, p. 65; Type C (Consistency)]. Is it
consistent that every Hausdorff space homeomorphic to a `T₁`-complement of itself has cardinality at
least `𝔠⁺`? -/
def WatsonSelfT1ComplementHausdorffCardAboveContinuum : Prop :=
  ∀ (X : Type) (t t' : TopologicalSpace X), Infinite X →
    @T2Space X t → @T1Space X t' →
    Nonempty (@Homeomorph X X t t') →
    @DiscreteTopology X (t ⊓ t') →
    (∀ U : Set X, (@IsOpen X t U ∧ @IsOpen X t' U) ↔ (U = ∅ ∨ Uᶜ.Finite)) →
    Order.succ (𝔠 : Cardinal.{0}) ≤ #X

/-- Homeomorphic `T₁`-complementary compact Hausdorff spaces [van-mill-reed-1990-open-problems, Ch.
4 (Watson), Problem 93, p. 63; Type A (ZFC)]. Can a set carry two homeomorphic, `T₁`-complementary
compact Hausdorff topologies? -/
def WatsonHomeomorphicCompactHausdorffT1Complementary : Prop :=
  ∃ (X : Type) (t t' : TopologicalSpace X),
    Infinite X ∧
    @CompactSpace X t ∧ @T2Space X t ∧
    @CompactSpace X t' ∧ @T2Space X t' ∧
    Nonempty (@Homeomorph X X t t') ∧
    @DiscreteTopology X (t ⊓ t') ∧
    ∀ U : Set X, (@IsOpen X t U ∧ @IsOpen X t' U) ↔ (U = ∅ ∨ Uᶜ.Finite)

/-- `T₁`-complements of Tychonoff topologies [van-mill-reed-1990-open-problems, Ch. 4 (Watson),
Problem 94, p. 63; Type A (ZFC)]. Does every Tychonoff topology on a set `X` admit a
`T₁`-complement? -/
def WatsonT1ComplementTychonoff : Prop :=
  ∀ (X : Type) (t : TopologicalSpace X), @T35Space X t →
    ∃ t' : TopologicalSpace X, @T1Space X t' ∧ @DiscreteTopology X (t ⊓ t') ∧
      ∀ U : Set X, (@IsOpen X t U ∧ @IsOpen X t' U) ↔ (U = ∅ ∨ Uᶜ.Finite)

/-- Complementary width exceeding `κ` on a set of size `κ` [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 95, p. 64; Type A (ZFC)]. Does there exist in ZFC an infinite set `X` carrying
`(#X)⁺` mutually `T₁`-complementary topologies? -/
def WatsonMutuallyT1ComplementarySuccCard : Prop :=
  ∃ (X : Type) (ℱ : Set (TopologicalSpace X)),
    Infinite X ∧ #ℱ = Order.succ #X ∧
    (∀ t ∈ ℱ, @T1Space X t) ∧
    ∀ t₁ ∈ ℱ, ∀ t₂ ∈ ℱ, t₁ ≠ t₂ →
      @DiscreteTopology X (t₁ ⊓ t₂) ∧
      ∀ U : Set X, (@IsOpen X t₁ U ∧ @IsOpen X t₂ U) ↔ (U = ∅ ∨ Uᶜ.Finite)

/-- Maximal triple of mutually complementary topologies [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 97, p. 64; Type A (ZFC)]. Is there a set `X` with three mutually complementary
topologies admitting no fourth topology complementary to all three? -/
def WatsonMaximalTripleMutuallyComplementaryTopologies : Prop :=
  ∃ (X : Type) (t₁ t₂ t₃ : TopologicalSpace X),
    t₁ ≠ t₂ ∧ t₁ ≠ t₃ ∧ t₂ ≠ t₃ ∧
    t₁ ⊓ t₂ = ⊥ ∧ t₁ ⊔ t₂ = ⊤ ∧
    t₁ ⊓ t₃ = ⊥ ∧ t₁ ⊔ t₃ = ⊤ ∧
    t₂ ⊓ t₃ = ⊥ ∧ t₂ ⊔ t₃ = ⊤ ∧
    ¬ ∃ t₄ : TopologicalSpace X,
      t₄ ⊓ t₁ = ⊥ ∧ t₄ ⊔ t₁ = ⊤ ∧
      t₄ ⊓ t₂ = ⊥ ∧ t₄ ⊔ t₂ = ⊤ ∧
      t₄ ⊓ t₃ = ⊥ ∧ t₄ ⊔ t₃ = ⊤

/-- Small infinite maximal family of mutually complementary topologies
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 98, p. 64; Type A (ZFC)]. Can a set `X`
of cardinality `κ` admit an infinite maximal family of fewer than `κ` mutually complementary
topologies? -/
def WatsonSmallInfiniteMaximalMutuallyComplementary : Prop :=
  ∃ (X : Type) (ℱ : Set (TopologicalSpace X)),
    ℱ.Infinite ∧ #ℱ < #X ∧
    (∀ t₁ ∈ ℱ, ∀ t₂ ∈ ℱ, t₁ ≠ t₂ → t₁ ⊓ t₂ = ⊥ ∧ t₁ ⊔ t₂ = ⊤) ∧
    ¬ ∃ s : TopologicalSpace X, s ∉ ℱ ∧ ∀ t ∈ ℱ, s ⊓ t = ⊥ ∧ s ⊔ t = ⊤

/-- Countable graph universality of the complementation graph on `ℕ`
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 101, p. 67; Type A (ZFC)]. Does the
complementation graph of topologies on `ℕ` embed every countable simple graph as an induced
subgraph? -/
def WatsonComplementationGraphUniversalCountable : Prop :=
  ∀ (V : Type) (E : V → V → Prop),
    Countable V → (∀ u, ¬ E u u) → (∀ u v, E u v → E v u) →
    ∃ f : V → TopologicalSpace ℕ, Injective f ∧
      ∀ u v, E u v ↔ (f u ⊓ f v = ⊥ ∧ f u ⊔ f v = ⊤)

/-- Embedding bounded lattices into topology lattices [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 104, p. 67; Type A (ZFC)]. Does every bounded lattice embed into the lattice of
topologies on some set `X`, sending `0` to the indiscrete topology and `1` to the discrete topology?
-/
def WatsonBoundedLatticeEmbedsTopologyLattice : Prop :=
  ∀ (L : Type) [Lattice L] [BoundedOrder L],
    ∃ (X : Type) (φ : L → TopologicalSpace X),
      Injective φ ∧ φ ⊥ = ⊤ ∧ φ ⊤ = ⊥ ∧
      (∀ a b : L, φ (a ⊓ b) = φ a ⊔ φ b) ∧
      ∀ a b : L, φ (a ⊔ b) = φ a ⊓ φ b

/-- Watson's LARGE/SMALL families on `[ω₁]^ω` under CH [van-mill-reed-1990-open-problems, Ch. 4
(Watson), Problem 106, p. 66; Type B (Conditional)]. Does CH yield families `LARGE, SMALL` of
countably infinite subsets of `ω₁` satisfying Ostaszewski-type separation axioms? -/
def WatsonChLargeSmallFamiliesOmegaOne : Prop :=
  Cardinal.continuum.{0} = (ℵ₁ : Cardinal.{0}) →
  ∃ L S : Set (Set TopologyByExample.OmegaOne),
    (∀ A ∈ L, A.Countable ∧ A.Infinite) ∧
    (∀ A ∈ S, A.Countable ∧ A.Infinite) ∧
    (∀ A ∈ L, ∀ B ∈ S, ∃ C ∈ S, C ⊆ A \ B) ∧
    (∀ A : ℕ → Set TopologyByExample.OmegaOne, (∀ n, A n ∈ S) →
      ∃ F : ℕ → Finset TopologyByExample.OmegaOne,
        (⋃ n, A n \ (F n : Set TopologyByExample.OmegaOne)) ∈ S) ∧
    (∀ A : Set TopologyByExample.OmegaOne, ¬ A.Countable → ∃ B ∈ L, B ⊆ A) ∧
    (∀ A ∈ S, ∀ B ⊆ A, B.Infinite → B ∈ S)

/-- Watson's LARGE/SMALL families on `[ω₁]^ω` under CH, with `SMALL` nonempty (follow-up to
`WatsonChLargeSmallFamiliesOmegaOne`) [van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem
106, p. 66; Type B (Conditional)]. The printed conditions hold trivially when `SMALL` is empty and
`LARGE` consists of all countably infinite sets; this version asks for a nonempty `SMALL`, so that
by the first condition every member of `LARGE` contains a member of `SMALL`. -/
def WatsonChLargeSmallFamiliesOmegaOneNonemptySmall : Prop :=
  Cardinal.continuum.{0} = (ℵ₁ : Cardinal.{0}) →
  ∃ L S : Set (Set TopologyByExample.OmegaOne),
    S.Nonempty ∧
    (∀ A ∈ L, A.Countable ∧ A.Infinite) ∧
    (∀ A ∈ S, A.Countable ∧ A.Infinite) ∧
    (∀ A ∈ L, ∀ B ∈ S, ∃ C ∈ S, C ⊆ A \ B) ∧
    (∀ A : ℕ → Set TopologyByExample.OmegaOne, (∀ n, A n ∈ S) →
      ∃ F : ℕ → Finset TopologyByExample.OmegaOne,
        (⋃ n, A n \ (F n : Set TopologyByExample.OmegaOne)) ∈ S) ∧
    (∀ A : Set TopologyByExample.OmegaOne, ¬ A.Countable → ∃ B ∈ L, B ⊆ A) ∧
    (∀ A ∈ S, ∀ B ⊆ A, B.Infinite → B ∈ S)

/-- LOTS with `σ`-discrete cellularity and no `σ`-closed-discrete dense subset
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 107, p. 66; Type A (ZFC)]. Does there
exist in ZFC a LOTS whose every disjoint open family is `σ`-discrete, yet having no
`σ`-closed-discrete dense subset? -/
def WatsonLotsSigmaDiscreteOpenNoSigmaDiscreteDense : Prop :=
  ∃ (X : Type) (_ : LinearOrder X) (_ : TopologicalSpace X),
    OrderTopology X ∧
    (∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) → 𝒰.PairwiseDisjoint id →
      ∃ 𝒱 : ℕ → Set (Set X), (⋃ n, 𝒱 n = 𝒰) ∧
        ∀ n, OpenProblems.IsDiscreteFamily (fun U : 𝒱 n => U.val)) ∧
    ¬ ∃ D : ℕ → Set X, (∀ n, IsClosed (D n) ∧ IsDiscrete (D n)) ∧ Dense (⋃ n, D n)

/-- Space whose nondegenerate connected subsets are exactly the cofinite sets
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 108, p. 69; Type A (ZFC)]. Does there
exist an infinite topological space `X` where a subset with at least two points is connected iff it
is cofinite? -/
def WatsonConnectedSubsetsExactlyCofinite : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ ∀ S : Set X, S.Nontrivial → (IsConnected S ↔ Sᶜ.Finite)

/-- Tychonoff space whose nondegenerate connected subsets are the cofinite sets
[van-mill-reed-1990-open-problems, Ch. 4 (Watson), Problem 108, p. 69; Type A (ZFC)]. Does there
exist an infinite Tychonoff space where a subset with at least two points is connected iff it is
cofinite? -/
def WatsonTychonoffConnectedSubsetsExactlyCofinite : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ T35Space X ∧ ∀ S : Set X, S.Nontrivial → (IsConnected S ↔ Sᶜ.Finite)

/-! ### 5. Weiss's Questions (Ch. 5) -/

/-- Blumberg property of uncountable Tychonoff cubes `[0, 1]^κ` [van-mill-reed-1990-open-problems,
Ch. 5 (Weiss), Question A1, p. 79; Type A (ZFC)]. Does `[0, 1]^κ` have the Blumberg property for
every uncountable `κ`? -/
def WeissUnitIntervalUncountablePowerBlumberg : Prop :=
  ∀ κ : Type, ¬ Countable κ →
    ∀ f : (κ → Set.Icc (0 : ℝ) 1) → ℝ,
      ∃ D : Set (κ → Set.Icc (0 : ℝ) 1), Dense D ∧ Continuous (fun x : D => f x.val)

/-- Blumberg property of uncountable Cantor cubes `{0, 1}^κ` [van-mill-reed-1990-open-problems, Ch.
5 (Weiss), Question A2, p. 79; Type A (ZFC)]. Does `{0, 1}^κ` have the Blumberg property for every
uncountable `κ`? -/
def WeissCantorCubeUncountablePowerBlumberg : Prop :=
  ∀ κ : Type, ¬ Countable κ →
    ∀ f : (κ → Bool) → ℝ,
      ∃ D : Set (κ → Bool), Dense D ∧ Continuous (fun x : D => f x.val)

/-- Complete invariance property of `[0, 1]^{ω₁}` [van-mill-reed-1990-open-problems, Ch. 5 (Weiss),
Question A3, p. 80; Type A (ZFC)]. Is every nonempty closed subset of `[0, 1]^{ω₁}` the exact
fixed-point set of a continuous self-map? -/
def WeissUnitIntervalAlephOnePowerCip : Prop :=
  ∀ F : Set (TopologyByExample.OmegaOne → Set.Icc (0 : ℝ) 1),
    IsClosed F → F.Nonempty →
    ∃ f : (TopologyByExample.OmegaOne → Set.Icc (0 : ℝ) 1) →
      (TopologyByExample.OmegaOne → Set.Icc (0 : ℝ) 1),
      Continuous f ∧ {x | f x = x} = F

/-- van de Vel-van Douwen problem on `π_d(X) < π_0(X)` [van-mill-reed-1990-open-problems, Ch. 5
(Weiss), Question B3, p. 80; Type A (ZFC)]. Does there exist in ZFC a nonempty regular `T₁` space
`X` with `π_d(X) < π_0(X)`? -/
def WeissRegularPiDenseLtPiZero : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nonempty X ∧ RegularSpace X ∧ T1Space X ∧
    sInf {κ : Cardinal.{0} | ∃ ℬ : Set (Set X),
      (∀ B ∈ ℬ, IsOpen B ∧ B.Nonempty) ∧
      (∀ D : Set X, IsOpen D → Dense D → ∃ B ∈ ℬ, B ⊆ D) ∧ #ℬ = κ} <
    sInf {κ : Cardinal.{0} | ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ topPiWeight U = κ}

/-- Partition arrow for all countable regular spaces [van-mill-reed-1990-open-problems, Ch. 5
(Weiss), Question C4, p. 82; Type A (ZFC)]. Does every countable regular `T₁` space `Y` admit a
regular `T₁` space `X` satisfying `X → (Y)¹_ω`? -/
def WeissPartitionArrowAllCountableRegular : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], Countable Y → RegularSpace Y → T1Space Y →
    ∃ (X : Type) (_ : TopologicalSpace X),
      RegularSpace X ∧ T1Space X ∧
      ∀ c : X → ℕ, ∃ (n : ℕ) (f : Y → X), IsEmbedding f ∧ ∀ y, c (f y) = n

/-- Partition arrow for arbitrary regular spaces [van-mill-reed-1990-open-problems, Ch. 5 (Weiss),
Question C4, p. 82; Type A (ZFC)]. Does every regular `T₁` space `Y` admit a regular `T₁` space `X`
satisfying `X → (Y)¹_ω`? -/
def WeissPartitionArrowAllRegular : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], RegularSpace Y → T1Space Y →
    ∃ (X : Type) (_ : TopologicalSpace X),
      RegularSpace X ∧ T1Space X ∧
      ∀ c : X → ℕ, ∃ (n : ℕ) (f : Y → X), IsEmbedding f ∧ ∀ y, c (f y) = n

/-- Triple partition arrow for non-discrete regular spaces [van-mill-reed-1990-open-problems, Ch. 5
(Weiss), Question C7, p. 82; Type A (ZFC)]. Do there exist non-discrete regular `T₁` spaces `X` and
`Y` satisfying `X → (Y)³_ω`? -/
def WeissPartitionArrowTriplesNonDiscrete : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    RegularSpace X ∧ T1Space X ∧ ¬ DiscreteTopology X ∧
    RegularSpace Y ∧ T1Space Y ∧ ¬ DiscreteTopology Y ∧
    ∀ c : {s : Finset X // s.card = 3} → ℕ,
      ∃ (k : ℕ) (f : Y → X), IsEmbedding f ∧
        ∀ s : {s : Finset X // s.card = 3}, (↑s.val : Set X) ⊆ range f → c s = k

/-! ### 6. Gruenhage's Problems (Ch. 6) -/

/-- Statement `(δ)` for first-countable regular spaces [van-mill-reed-1990-open-problems, Ch. 6
(Gruenhage), §1, p. 89; Type C (Consistency)]. Is it consistent that every uncountable
first-countable regular `T₁` space contains an uncountable cometrizable subspace? -/
def GruenhageFirstCountableCometrizableSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ¬ Countable X → FirstCountableTopology X → RegularSpace X → T1Space X →
    ∃ Y : Set X,
      let subspace : TopologicalSpace Y := inferInstance
      ∃ tm : TopologicalSpace Y,
        @MetrizableSpace Y tm ∧ subspace ≤ tm ∧
        (∀ (y : Y) (U : Set Y), subspace.IsOpen U → y ∈ U →
          ∃ V : Set Y, V ∈ @nhds Y subspace y ∧ @IsClosed Y tm V ∧ V ⊆ U) ∧
        ¬ Y.Countable

/-- Statement `(β)` for hereditarily separable, hereditarily Lindelöf spaces
[van-mill-reed-1990-open-problems, Ch. 6 (Gruenhage), §1, pp. 88-89; Type C (Consistency)]. Is it
consistent that every uncountable regular `T₁` hereditarily separable and hereditarily Lindelöf
space contains an uncountable GO-subspace? -/
def GruenhageHsHlSuborderableSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ¬ Countable X → RegularSpace X → T1Space X →
    HereditarilySeparableSpace X → HereditarilyLindelofSpace X →
    ∃ Y : Set X, ¬ Y.Countable ∧ IsGOSpace Y

/-! ### 7. Hart and van Mill's Problems on βℕ (Ch. 7) -/

/-- Totally nontrivial autohomeomorphism of `ℕ*` under `MA + ¬CH` [van-mill-reed-1990-open-problems,
Ch. 7 (Hart-van Mill), Question 2, p. 103; Type C (Consistency)]. Is `MA + ¬CH` consistent with an
autohomeomorphism of `ℕ*` that is trivial on no infinite subset of `ℕ`? -/
def HartVanMillMaNotChTotallyNontrivialAutohomeo : Prop :=
  MartinsAxiom ∧ Cardinal.continuum.{0} ≠ (ℵ₁ : Cardinal.{0}) ∧
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder,
      ∀ A : Set ℕ, A.Infinite →
        ¬ ∃ φ : ℕ → ℕ, InjOn φ A ∧
          ∀ U : BetaNatRemainder, A ∈ U.val → (h U).val = U.val.map φ

/-- Simplicity of `Aut(ℕ*)` from a totally nontrivial autohomeomorphism
[van-mill-reed-1990-open-problems, Ch. 7 (Hart-van Mill), Question 4, p. 103; Type A (ZFC)]. Does
the existence of a totally nontrivial autohomeomorphism of `ℕ*` imply that `Aut(ℕ*)` is simple? -/
def HartVanMillTotallyNontrivialImpliesAutSimple : Prop :=
  (∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder,
    ∀ A : Set ℕ, A.Infinite →
      ¬ ∃ φ : ℕ → ℕ, InjOn φ A ∧
        ∀ U : BetaNatRemainder, A ∈ U.val → (h U).val = U.val.map φ) →
  ∀ N : Set (BetaNatRemainder ≃ₜ BetaNatRemainder),
    Homeomorph.refl BetaNatRemainder ∈ N →
    (∀ f ∈ N, f.symm ∈ N) →
    (∀ f ∈ N, ∀ g ∈ N, f.trans g ∈ N) →
    (∀ f ∈ N, ∀ g : BetaNatRemainder ≃ₜ BetaNatRemainder, g.symm.trans (f.trans g) ∈ N) →
    N = {Homeomorph.refl BetaNatRemainder} ∨ N = univ

/-- Nontrivial `Aut(ℕ*)` with every element `κ`-weakly trivial [van-mill-reed-1990-open-problems,
Ch. 7 (Hart-van Mill), Question 8, p. 104; Type C (Consistency)]. Can `ℕ*` admit a nontrivial
autohomeomorphism while some `κ ≤ 𝔠` bounds the number of points moved out of their RK-class by any
`h ∈ Aut(ℕ*)`? -/
def HartVanMillAllAutohomeosKappaWeaklyTrivial : Prop :=
  (∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬ IsTrivialBetaNatAutohomeo h) ∧
  ∃ κ : Cardinal.{0}, κ ≤ (𝔠 : Cardinal.{0}) ∧
    ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder,
      #{p : BetaNatRemainder |
        ¬ (IsRudinKeislerBelow p.val (h p).val ∧ IsRudinKeislerBelow (h p).val p.val)} < κ

/-- Nontrivial `Aut(ℕ*)` with every element `κ`-quasi-trivial [van-mill-reed-1990-open-problems, Ch.
7 (Hart-van Mill), Question 9, p. 104; Type C (Consistency)]. Can `ℕ*` have a nontrivial
autohomeomorphism while every autohomeomorphism is `κ`-quasi-trivial for some `κ ≤ 𝔠`? -/
def HartVanMillAllAutohomeosKappaQuasiTrivial : Prop :=
  let rkClass (p : BetaNatRemainder) : Set BetaNatRemainder :=
    {q : BetaNatRemainder |
      IsRudinKeislerBelow p.val q.val ∧ IsRudinKeislerBelow q.val p.val}
  (∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, ¬ IsTrivialBetaNatAutohomeo h) ∧
  ∃ κ : Cardinal.{0}, κ ≤ (𝔠 : Cardinal.{0}) ∧
    ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder,
      ∃ S : Set BetaNatRemainder → Set BetaNatRemainder,
        #{C : Set BetaNatRemainder | (∃ p : BetaNatRemainder, C = rkClass p) ∧
          (S C).Nonempty} < κ ∧
        ∀ p : BetaNatRemainder, #(S (rkClass p)) < κ ∧
          ∀ q ∈ rkClass p, ∀ q' ∈ rkClass p,
            q ∉ S (rkClass p) → q' ∉ S (rkClass p) →
            IsRudinKeislerBelow (h q).val (h q').val ∧
            IsRudinKeislerBelow (h q').val (h q).val

/-- Proper containment `W_κ ⊂ Q_κ = Aut(ℕ*)` [van-mill-reed-1990-open-problems, Ch. 7 (Hart-van
Mill), Question 10, p. 104; Type C (Consistency)]. Is it consistent that for some regular `κ ≤ 𝔠`,
every autohomeomorphism of `ℕ*` is `κ`-quasi-trivial yet not every one is `κ`-weakly trivial? -/
def HartVanMillWeaklyTrivialProperInQuasiTrivial : Prop :=
  let rkClass (p : BetaNatRemainder) : Set BetaNatRemainder :=
    {q : BetaNatRemainder |
      IsRudinKeislerBelow p.val q.val ∧ IsRudinKeislerBelow q.val p.val}
  ∃ κ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) ≤ κ ∧ κ ≤ (𝔠 : Cardinal.{0}) ∧
    (Cardinal.ord κ).cof = κ ∧
    (∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder,
      ∃ S : Set BetaNatRemainder → Set BetaNatRemainder,
        #{C : Set BetaNatRemainder | (∃ p : BetaNatRemainder, C = rkClass p) ∧
          (S C).Nonempty} < κ ∧
        ∀ p : BetaNatRemainder, #(S (rkClass p)) < κ ∧
          ∀ q ∈ rkClass p, ∀ q' ∈ rkClass p,
            q ∉ S (rkClass p) → q' ∉ S (rkClass p) →
            IsRudinKeislerBelow (h q).val (h q').val ∧
            IsRudinKeislerBelow (h q').val (h q).val) ∧
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder,
      κ ≤ #{p : BetaNatRemainder |
        ¬ (IsRudinKeislerBelow p.val (h p).val ∧ IsRudinKeislerBelow (h p).val p.val)}

/-- Transitivity of `Aut(ℕ*)` on `P_𝔠`-points under `MA + ¬CH` [van-mill-reed-1990-open-problems,
Ch. 7 (Hart-van Mill), Question 11, p. 104; Type C (Consistency)]. Does `MA + ¬CH` imply that any
two `P_𝔠`-points of `ℕ*` can be mapped to each other by an autohomeomorphism of `ℕ*`? The source
asks this under MA + ¬CH; the statement here drops that hypothesis, so a proof from it shows the
statement consistent. -/
def HartVanMillMaNotChPcPointsAutohomeo : Prop :=
  ∀ p q : BetaNatRemainder,
    (∀ 𝒰 : Set (Set BetaNatRemainder), #𝒰 < (𝔠 : Cardinal.{0}) →
      (∀ U ∈ 𝒰, IsOpen U ∧ p ∈ U) → p ∈ interior (⋂₀ 𝒰)) →
    (∀ 𝒰 : Set (Set BetaNatRemainder), #𝒰 < (𝔠 : Cardinal.{0}) →
      (∀ U ∈ 𝒰, IsOpen U ∧ q ∈ U) → q ∈ interior (⋂₀ 𝒰)) →
    ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, h p = q

/-- Non-embeddable basically disconnected compactum of weight `𝔠` in `ℕ*`
[van-mill-reed-1990-open-problems, Ch. 7 (Hart-van Mill), Question 18, p. 106; Type C
(Consistency)]. Can there exist a compact Hausdorff basically disconnected space of weight `𝔠` that
does not embed into `ℕ*`? -/
def HartVanMillBasicallyDisconnectedWeightCNotInBetaNatRemainder : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ topWeight X = (𝔠 : Cardinal.{0}) ∧
    (∀ U : Set X, IsCozeroSet U → IsOpen (closure U)) ∧
    ¬ ∃ e : X → BetaNatRemainder, IsEmbedding e

/-- Maximal nowhere dense subset of `ℕ*` [van-mill-reed-1990-open-problems, Ch. 7 (Hart-van Mill),
Question 23, p. 107; Type A (ZFC)]. Does `ℕ*` contain a nowhere dense subset `A` that is not nowhere
dense in any larger nowhere dense subset of `ℕ*`? -/
def HartVanMillMaximalNowhereDenseBetaNatRemainder : Prop :=
  ∃ A : Set BetaNatRemainder, IsNowhereDense A ∧
    ∀ B : Set BetaNatRemainder, IsNowhereDense B → A ⊆ B →
      ¬ IsNowhereDense ((Subtype.val : B → BetaNatRemainder) ⁻¹' A)

/-- Absolute retracts of `βℕ` versus absolutes of dyadic spaces [van-mill-reed-1990-open-problems,
Ch. 7 (Hart-van Mill), Question 24, p. 107; Type A (ZFC)]. Does there exist a nonempty closed
subspace of `βℕ` whose every embedded copy in `βℕ` is a retract of `βℕ`, yet which is not the
absolute of any dyadic compactum? -/
def HartVanMillAbsoluteRetractBetaNatNotAbsoluteDyadic : Prop :=
  ∃ X : Set (Ultrafilter ℕ), IsClosed X ∧ X.Nonempty ∧
    (∀ e : X → Ultrafilter ℕ, IsEmbedding e →
      ∃ r : Ultrafilter ℕ → X, Continuous r ∧ ∀ x : X, r (e x) = x) ∧
    ¬ ∃ (Y : Type) (_ : TopologicalSpace Y),
      CompactSpace Y ∧ T2Space Y ∧ DyadicSpace Y ∧ IsAbsoluteOf X Y

/-- Point `p ∈ ℕ*` forcing `βℕ` into every compactification of `ℕ ∪ {p}`
[van-mill-reed-1990-open-problems, Ch. 7 (Hart-van Mill), Question 29, p. 108; Type A (ZFC)]. Does
there exist in ZFC a free ultrafilter `p ∈ ℕ*` such that every Hausdorff compactification of `ℕ ∪
{p}` contains a copy of `βℕ`? -/
def HartVanMillPointEveryCompactificationContainsBetaNat : Prop :=
  ∃ p : BetaNatRemainder,
    ∀ (K : Type) [TopologicalSpace K]
      (e : {u : Ultrafilter ℕ // (∃ n : ℕ, u = pure n) ∨ u = p.val} → K),
      CompactSpace K → T2Space K → IsEmbedding e → Dense (range e) → ContainsBetaNat K

/-- Selective ultrafilter positive for a Hausdorff gap ideal under `MA + ¬CH`
[van-mill-reed-1990-open-problems, Ch. 7 (Hart-van Mill), Question 32, p. 109; Type B
(Conditional)]. Under `MA + ¬CH`, do there exist a Hausdorff gap `(f_α, g_α)` in `ℕ^ℕ` and a
selective ultrafilter `p` with `p ⊆ I_G⁺`? -/
def HartVanMillMaNotChGapSelectiveUltrafilter : Prop :=
  MartinsAxiom ∧ Cardinal.continuum.{0} ≠ (ℵ₁ : Cardinal.{0}) →
  ∃ (f g : TopologyByExample.OmegaOne → ℕ → ℕ) (p : Ultrafilter ℕ),
    IsSelectiveUltrafilter p ∧
    (∀ α β, α < β →
      (∃ N, ∀ n ≥ N, f α n < f β n) ∧ (∃ N, ∀ n ≥ N, g β n < g α n)) ∧
    (∀ α, ∃ N, ∀ n ≥ N, f α n < g α n) ∧
    (¬ ∃ h : ℕ → ℕ, ∀ α, (∃ N, ∀ n ≥ N, f α n < h n) ∧ (∃ N, ∀ n ≥ N, h n < g α n)) ∧
    ∀ M ∈ p, ¬ ∃ h : ℕ → ℕ, ∀ α,
      ({n ∈ M | h n ≤ f α n}.Finite ∧ {n ∈ M | g α n ≤ h n}.Finite)

/-- Strictly increasing sequence of shift orbit closures in `ℤ*` [van-mill-reed-1990-open-problems,
Ch. 7 (Hart-van Mill), Question 34, p. 109; Type A (ZFC)]. Does `ℤ*` admit an infinite strictly
increasing chain of orbit closures under the shift `z ↦ z + 1`? -/
def HartVanMillStrictlyIncreasingShiftOrbitClosures : Prop :=
  ∃ p : ℕ → BetaDiscreteRemainder ℤ, ∀ n : ℕ,
    closure {w : BetaDiscreteRemainder ℤ | ∃ k : ℤ, w.val = (p n).val.map (fun z => z + k)} ⊂
    closure {w : BetaDiscreteRemainder ℤ | ∃ k : ℤ, w.val = (p (n + 1)).val.map (fun z => z + k)}

/-- Covering `ℕ*` by `Aut(ℕ*)`-images of the density-1 P-set [van-mill-reed-1990-open-problems, Ch.
7 (Hart-van Mill), Question 37, pp. 110-111; Type A (ZFC)]. Do the `Aut(ℕ*)`-images of the density-1
P-set cover all of `ℕ*`? -/
def HartVanMillDensityOnePsetAutohomeoCover : Prop :=
  ∀ V : BetaNatRemainder, ∃ (h : BetaNatRemainder ≃ₜ BetaNatRemainder)
    (U : BetaNatRemainder), h U = V ∧
      ∀ X : Set ℕ,
        (∀ ε : ℝ, 0 < ε → ∃ N : ℕ, 1 ≤ N ∧ ∀ n ≥ N,
          (1 - ε) * (n : ℝ) < ({k : ℕ | k < n ∧ k ∈ X}.ncard : ℝ)) →
        X ∈ U.val

/-- Hindman's `p + q = r × s` problem in `ℕ*` [van-mill-reed-1990-open-problems, Ch. 7 (Hart-van
Mill), Question 39, p. 111; Type A (ZFC)]. Do there exist `p, q, r, s ∈ ℕ*` such that `p + q = r ×
s` in the Stone-Čech semigroup extensions? -/
def HartVanMillBetaNatPlusEqualsTimes : Prop :=
  ∃ p q r s : BetaNatRemainder, ∀ A : Set ℕ,
    ({n : ℕ | {m : ℕ | m + n ∈ A} ∈ p.val} ∈ q.val) ↔
    ({n : ℕ | {m : ℕ | m * n ∈ A} ∈ r.val} ∈ s.val)

/-- van Douwen's prime-mapping problem for autohomeomorphisms of `(ℕ*)²`
[van-mill-reed-1990-open-problems, Ch. 7 (Hart-van Mill), Question 41, p. 111; Type A (ZFC)]. Must
every autohomeomorphism of `ℕ* × ℕ*` be locally elementary on some clopen partition? -/
def HartVanMillBetaNatRemainderSquareHomeoElementary : Prop :=
  ∀ h : (BetaNatRemainder × BetaNatRemainder) ≃ₜ (BetaNatRemainder × BetaNatRemainder),
    ∃ 𝒰 : Set (Set BetaNatRemainder),
      (∀ U ∈ 𝒰, IsOpen U) ∧ 𝒰.PairwiseDisjoint id ∧ ⋃₀ 𝒰 = univ ∧
      ∀ U ∈ 𝒰, ∀ V ∈ 𝒰,
        (∃ f g : BetaNatRemainder → BetaNatRemainder,
          ∀ x ∈ U, ∀ y ∈ V, h (x, y) = (f x, g y)) ∨
        (∃ f g : BetaNatRemainder → BetaNatRemainder,
          ∀ x ∈ U, ∀ y ∈ V, h (x, y) = (f y, g x))

/-- van Douwen's one-coordinate dependence problem on `ℕ* × ℕ*` [van-mill-reed-1990-open-problems,
Ch. 7 (Hart-van Mill), Question 42, p. 111; Type A (ZFC)]. Must every continuous `φ : ℕ* × ℕ* → ℕ*`
depend on at most one coordinate on each block of some clopen partition? -/
def HartVanMillBetaNatRemainderSquareMapOneCoord : Prop :=
  ∀ φ : BetaNatRemainder × BetaNatRemainder → BetaNatRemainder, Continuous φ →
    ∃ 𝒰 : Set (Set BetaNatRemainder),
      (∀ U ∈ 𝒰, IsOpen U) ∧ 𝒰.PairwiseDisjoint id ∧ ⋃₀ 𝒰 = univ ∧
      ∀ U ∈ 𝒰, ∀ V ∈ 𝒰,
        (∀ x ∈ U, ∀ y₁ ∈ V, ∀ y₂ ∈ V, φ (x, y₁) = φ (x, y₂)) ∨
        (∀ x₁ ∈ U, ∀ x₂ ∈ U, ∀ y ∈ V, φ (x₁, y) = φ (x₂, y))

/-- Strict drop of the weak Novák number from `ℕ*` to `ℕ* × ℕ*` [van-mill-reed-1990-open-problems,
Ch. 7 (Hart-van Mill), Question 46, p. 112; Type C (Consistency)]. Can `wn(ℕ* × ℕ*) < wn(ℕ*)` hold?
-/
def HartVanMillWeakNovakNumberPowersStrictDrop : Prop :=
  sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set (BetaNatRemainder × BetaNatRemainder)),
      (∀ A ∈ ℱ, IsNowhereDense A) ∧ Dense (⋃₀ ℱ) ∧ #ℱ = κ} <
  sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set BetaNatRemainder),
      (∀ A ∈ ℱ, IsNowhereDense A) ∧ Dense (⋃₀ ℱ) ∧ #ℱ = κ}

/-- Hereditarily ccc compacta as continuous images of `ℕ*` [van-mill-reed-1990-open-problems, Ch. 7
(Hart-van Mill), Question 53, p. 113; Type A (ZFC)]. Is every nonempty compact Hausdorff space whose
every subspace is ccc a continuous image of `ℕ*`? -/
def HartVanMillHereditarilyCccCompactImageBetaNatRemainder : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → CompactSpace X → T2Space X →
    (∀ Y : Set X, topCellularity Y ≤ (ℵ₀ : Cardinal.{0})) →
    ∃ f : BetaNatRemainder → X, Continuous f ∧ Surjective f

/-- Small-character ultrafilter with no P-point below it [van-mill-reed-1990-open-problems, Ch. 7
(Hart-van Mill), Question 60, p. 115; Type C (Consistency)]. Can there exist `p ∈ ℕ*` of character
`< 𝔠` having no P-point Rudin-Keisler below `p`? -/
def HartVanMillSmallCharUltrafilterNoPPointBelow : Prop :=
  ∃ p : BetaNatRemainder,
    topCharacterAt BetaNatRemainder p < (𝔠 : Cardinal.{0}) ∧
    ∀ q : Ultrafilter ℕ, IsPPointUltrafilter q → ¬ IsRudinKeislerBelow q p.val

/-- Intersection of a strictly decreasing chain of copies of `βℕ` [van-mill-reed-1990-open-problems,
Ch. 7 (Hart-van Mill), Question 74, p. 118; Type A (ZFC)]. If `κ ≤ 𝔠` has uncountable cofinality and
`(X_α)` is a strictly decreasing `κ`-chain of copies of `βℕ` in `ℕ*`, must `K = ⋂_α X_α` contain a
point not accumulating any countable discrete subset of `K`? The index set has order type `κ`. -/
def HartVanMillDecreasingBetaNatChainWeakPPointInIntersection : Prop :=
  ∀ (I : Type) [LinearOrder I] [WellFoundedLT I] (X : I → Set BetaNatRemainder),
    #I ≤ (𝔠 : Cardinal.{0}) → Ordinal.type (α := I) (· < ·) = (Cardinal.ord #I) →
    (ℵ₀ : Cardinal.{0}) < (Cardinal.ord #I).cof →
    (∀ i, Nonempty (X i ≃ₜ Ultrafilter ℕ)) →
    (∀ i j, i < j → X j ⊂ X i) →
    ∃ p ∈ ⋂ i, X i, ∀ D : Set BetaNatRemainder,
      D ⊆ ⋂ i, X i → D.Countable → IsDiscrete D → p ∉ D → p ∉ closure D

/-- Uniform ultrafilter on `ω₁` of character `< 2^{ℵ₁}` [van-mill-reed-1990-open-problems, Ch. 7
(Hart-van Mill), Question 77, p. 118; Type C (Consistency)]. Can there exist a uniform ultrafilter
on `ω₁` of character strictly less than `2^{ℵ₁}`? -/
def HartVanMillUniformUltrafilterOmegaOneSmallChar : Prop :=
  ∃ p : Ultrafilter TopologyByExample.OmegaOne,
    (∀ A : Set TopologyByExample.OmegaOne, A ∈ p → #A = (ℵ₁ : Cardinal.{0})) ∧
    topCharacterAt (Ultrafilter TopologyByExample.OmegaOne) p <
      (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0})

/-- Uniform ultrafilters extending a countably complete filter on `κ⁺`
[van-mill-reed-1990-open-problems, Ch. 7 (Hart-van Mill), Question 79, p. 119; Type A (ZFC)]. If `κ
≥ ℵ₀` is non-measurable and `ℱ` is a countably complete uniform filter on `κ⁺`, must `2^{2^{κ⁺}}`
uniform ultrafilters extend `ℱ`? -/
def HartVanMillCountablyCompleteFilterUltrafilterCount : Prop :=
  ∀ (κ μ : Type) (ℱ : Filter μ),
    Infinite κ →
    (¬ (ℵ₀ < #κ ∧ ∃ U : Ultrafilter κ, (∀ x : κ, U ≠ pure x) ∧
      ∀ (ι : Type) (A : ι → Set κ), #ι < #κ → (∀ i, A i ∈ U) → (⋂ i, A i) ∈ U)) →
    #μ = Order.succ #κ →
    ℱ ≠ ⊥ →
    (∀ A ∈ ℱ, #A = #μ) →
    (∀ A : ℕ → Set μ, (∀ n, A n ∈ ℱ) → (⋂ n, A n) ∈ ℱ) →
    #{u : Ultrafilter μ | (∀ A ∈ u, #A = #μ) ∧ ∀ A ∈ ℱ, A ∈ u} =
      (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ #μ)

/-! ### 8. Nyikos's Problems on Countably Compact Spaces (Ch. 8) -/

/-- Separable countably compact noncompact manifold in ZFC [van-mill-reed-1990-open-problems, Ch. 8
(Nyikos), Problem 1, p. 129; Type A (ZFC)]. Does there exist in ZFC a separable, countably compact,
noncompact connected Hausdorff `n`-manifold? -/
def NyikosSeparableCountablyCompactNoncompactManifold : Prop :=
  ∃ (n : ℕ) (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ ConnectedSpace X ∧ SeparableSpace X ∧
    CountablyCompactSpace X ∧ ¬ CompactSpace X ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ))

/-- Countably compact manifold of weight `> ℵ₁` [van-mill-reed-1990-open-problems, Ch. 8 (Nyikos),
Problem 2, p. 129; Type C (Consistency)]. Can there exist a connected Hausdorff countably compact
`n`-manifold of weight strictly exceeding `ℵ₁`? -/
def NyikosManifoldCountablyCompactWeightGtAlephOne : Prop :=
  ∃ (n : ℕ) (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ ConnectedSpace X ∧ CountablyCompactSpace X ∧
    (ℵ₁ : Cardinal.{0}) < topWeight X ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ))

/-- Productivity of countable compactness for first-countable spaces
[van-mill-reed-1990-open-problems, Ch. 8 (Nyikos), Problem 3, p. 130; Type C (Consistency)]. Is it
consistent that every product of first-countable, countably compact Hausdorff spaces is countably
compact? -/
def NyikosFirstCountableCountablyCompactProductive : Prop :=
  ∀ (ι : Type) (X : ι → Type) [∀ i, TopologicalSpace (X i)],
    (∀ i, T2Space (X i) ∧ FirstCountableTopology (X i) ∧ CountablyCompactSpace (X i)) →
    CountablyCompactSpace (∀ i, X i)

/-- Strong `ω`-boundedness of first-countable countably compact spaces
[van-mill-reed-1990-open-problems, Ch. 8 (Nyikos), Problem 6, p. 131; Type C (Consistency)]. Is it
consistent that in every first-countable countably compact Hausdorff space, every `σ`-compact subset
has compact closure? -/
def NyikosFirstCountableCountablyCompactStronglyOmegaBounded : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → FirstCountableTopology X → CountablyCompactSpace X →
    ∀ S : Set X, IsSigmaCompact S → IsCompact (closure S)

/-- `ω`-bounded versus strongly `ω`-bounded first-countable spaces
[van-mill-reed-1990-open-problems, Ch. 8 (Nyikos), Problem 7, p. 131; Type A (ZFC)]. In every
first-countable Hausdorff space where every countable set has compact closure, must every
`σ`-compact set also have compact closure? -/
def NyikosOmegaBoundedFirstCountableStronglyOmegaBounded : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → FirstCountableTopology X →
    (∀ C : Set X, C.Countable → IsCompact (closure C)) →
    ∀ S : Set X, IsSigmaCompact S → IsCompact (closure S)

/-- Existence of an Ostaszewski-van Douwen space from `𝔟 = 𝔡` [van-mill-reed-1990-open-problems, Ch.
8 (Nyikos), Problem 8, p. 144; Type B (Conditional)]. Does `𝔟 = 𝔡` imply the existence of a locally
countable, regular `T₁`, separable, countably compact, noncompact space? -/
def NyikosBEqDOstaszewskiVanDouwen : Prop :=
  CardinalCharacteristics.boundingNumber = CardinalCharacteristics.dominatingNumber →
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ SeparableSpace X ∧
    CountablyCompactSpace X ∧ ¬ CompactSpace X ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U.Countable

/-- Pseudonormal `Ψ`-like space of cardinality `𝔡` [van-mill-reed-1990-open-problems, Ch. 8
(Nyikos), Problem 9, p. 145; Type A (ZFC)]. Does there exist in ZFC a pseudonormal `Ψ`-like
Hausdorff space of cardinality `𝔡`? -/
def NyikosPseudonormalPsiLikeCardD : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (D : Set X),
    T2Space X ∧ LocallyCompactSpace X ∧ FirstCountableTopology X ∧
    D.Countable ∧ Dense D ∧ (∀ x ∈ D, IsOpen ({x} : Set X)) ∧ IsDiscrete Dᶜ ∧
    (∀ F K : Set X, IsClosed F → IsClosed K → Disjoint F K → F.Countable →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ F ⊆ U ∧ K ⊆ V) ∧
    #X = CardinalCharacteristics.dominatingNumber

/-- Tight `(ω₁, ω₂*)`-gaps under `𝔱 = ℵ₂` [van-mill-reed-1990-open-problems, Ch. 8 (Nyikos), Problem
10, pp. 148-149; Type C (Consistency)]. Is `𝔱 = ℵ₂` consistent with every `⊂*`-ascending
`ω₁`-sequence in `P(ℕ)` being the bottom half of a tight `(ω₁, ω₂*)`-gap? -/
def NyikosTowerAlephTwoAscendingOmegaOneTightGap : Prop :=
  TopologyByExample.towerNumber = (Cardinal.aleph 2 : Cardinal.{0}) ∧
  ∀ A : TopologyByExample.OmegaOne → Set ℕ,
    (∀ α, (A α).Infinite) →
    (∀ α β, α < β → (A α \ A β).Finite ∧ (A β \ A α).Infinite) →
    ∃ B : (Cardinal.ord (Cardinal.aleph 2 : Cardinal.{0})).ToType → Set ℕ,
      (∀ γ δ, γ < δ → (B δ \ B γ).Finite ∧ (B γ \ B δ).Infinite) ∧
      (∀ α γ, (A α \ B γ).Finite ∧ (B γ \ A α).Infinite) ∧
      ∀ D : Set ℕ, D.Infinite → (∀ α, (D ∩ A α).Finite) →
        ∃ γ, (D \ B γ).Infinite

/-- Pseudocompact manifold of weight `> ℵ₁` [van-mill-reed-1990-open-problems, Ch. 8 (Nyikos),
Problem 11, p. 150; Type C (Consistency)]. Can there exist a connected Hausdorff pseudocompact
`n`-manifold of weight strictly greater than `ℵ₁`? -/
def NyikosPseudocompactManifoldWeightGtAlephOne : Prop :=
  ∃ (n : ℕ) (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ ConnectedSpace X ∧ PseudocompactSpace X ∧
    (ℵ₁ : Cardinal.{0}) < topWeight X ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ))

/-- ZFC pseudocompact non-countably-compact manifold [van-mill-reed-1990-open-problems, Ch. 8
(Nyikos), Problem 12, p. 150; Type A (ZFC)]. Does there exist in ZFC a connected Hausdorff
pseudocompact `n`-manifold that is not countably compact? -/
def NyikosZfcPseudocompactNonCountablyCompactManifold : Prop :=
  ∃ (n : ℕ) (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ ConnectedSpace X ∧ PseudocompactSpace X ∧ ¬ CountablyCompactSpace X ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ))

/-- Proper extension of an `n`-manifold of weight `< 𝔟` with a closed ray
[van-mill-reed-1990-open-problems, Ch. 8 (Nyikos), Problem 13, p. 153; Type A (ZFC)]. Does every
connected Hausdorff `n`-manifold of weight `< 𝔟` containing a closed copy of `[0, 1)` embed properly
into another `n`-manifold? -/
def NyikosManifoldWeightLtBClosedRayExtends : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X],
    T2Space X → ConnectedSpace X →
    topWeight X < CardinalCharacteristics.boundingNumber →
    (∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ))) →
    (∃ e : Set.Ico (0 : ℝ) 1 → X, IsClosedEmbedding e) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (j : X → Y),
      T2Space Y ∧ ConnectedSpace Y ∧
      (∀ y : Y, ∃ U : Set Y, IsOpen U ∧ y ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ))) ∧
      IsEmbedding j ∧ range j ≠ univ

/-- Tight `(ω₁, ω₁*)`-gap in `ℕ^ℕ` from `𝔟 = ℵ₁` [van-mill-reed-1990-open-problems, Ch. 8 (Nyikos),
Problem 14, p. 155; Type B (Conditional)]. Does `𝔟 = ℵ₁` imply a tight `(ω₁, ω₁*)`-gap `(f_α, g_α)`
in `ℕ^ℕ`? -/
def NyikosBoundingAlephOneImpliesTightGapNatNat : Prop :=
  CardinalCharacteristics.boundingNumber = (ℵ₁ : Cardinal.{0}) →
  ∃ f g : TopologyByExample.OmegaOne → ℕ → ℕ,
    (∀ α β, α < β →
      ({p : ℕ × ℕ | p.2 ≤ f α p.1 ∧ f β p.1 < p.2}.Finite ∧
       {p : ℕ × ℕ | p.2 ≤ f β p.1 ∧ f α p.1 < p.2}.Infinite) ∧
      ({p : ℕ × ℕ | g α p.1 ≤ p.2 ∧ p.2 < g β p.1}.Finite ∧
       {p : ℕ × ℕ | g β p.1 ≤ p.2 ∧ p.2 < g α p.1}.Infinite)) ∧
    (∀ α β, {p : ℕ × ℕ | p.2 ≤ f α p.1 ∧ g β p.1 ≤ p.2}.Finite) ∧
    ∀ D : Set (ℕ × ℕ), D.Infinite →
      (∀ α, {p ∈ D | p.2 ≤ f α p.1}.Finite) →
      ∃ β, {p ∈ D | g β p.1 ≤ p.2}.Infinite

/-! ### 9. Reed's Problems on Moore Spaces (Ch. 9) -/

/-- Square of a normal locally compact Moore space [van-mill-reed-1990-open-problems, Ch. 9 (Reed),
Problem 2.3, p. 167; Type A (ZFC)]. If `X` is a normal locally compact Moore space, must `X × X` be
normal? -/
def ReedNormalLocallyCompactMooreSquareNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace X → NormalSpace X → LocallyCompactSpace X → NormalSpace (X × X)

/-- Submetrizability when `X × X` is a normal Moore space [van-mill-reed-1990-open-problems, Ch. 9
(Reed), Problem 2.4, p. 167; Type A (ZFC)]. If `X × X` is a normal Moore space, must `X` be
submetrizable? -/
def ReedSquareNormalMooreSubmetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace (X × X) → NormalSpace (X × X) → SubmetrizableSpace X

/-- Dense embedding of Moore spaces into Baire Moore spaces [van-mill-reed-1990-open-problems, Ch. 9
(Reed), Problem 2.6, p. 169; Type A (ZFC)]. Does a Moore space densely embed in a Baire Moore space
iff it admits a `σ`-discrete `π`-base? -/
def ReedMooreDenseInBaireMooreIffSigmaDiscretePiBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMooreSpace X →
    ((∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
        IsMooreSpace Y ∧ BaireSpace Y ∧ IsEmbedding e ∧ Dense (range e)) ↔
      ∃ (ι : ℕ → Type) (B : ∀ n, ι n → Set X),
        (∀ n, OpenProblems.IsDiscreteFamily (B n) ∧ ∀ i, IsOpen (B n i) ∧ (B n i).Nonempty) ∧
        ∀ U : Set X, IsOpen U → U.Nonempty → ∃ n i, B n i ⊆ U)

/-- Embedding normal Moore spaces of weight `≤ 𝔠` in separable Moore spaces
[van-mill-reed-1990-open-problems, Ch. 9 (Reed), Problem 2.7, p. 169; Type A (ZFC)]. Does every
normal Moore space of weight at most `𝔠` embed into a separable Moore space? -/
def ReedNormalMooreWeightCEmbedsInSeparableMoore : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace X → NormalSpace X → topWeight X ≤ (𝔠 : Cardinal.{0}) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      IsMooreSpace Y ∧ SeparableSpace Y ∧ IsEmbedding e

/-- Non-productivity of caliber `(ω₁, ω)` in Moore spaces in ZFC [van-mill-reed-1990-open-problems,
Ch. 9 (Reed), Problem 3.2, p. 171; Type A (ZFC)]. Does there exist in ZFC a Moore space `X` where
every point-finite family of nonempty open sets is countable, while `X × X` has an uncountable such
family? -/
def ReedZfcMooreCaliberOmegaOneOmegaNonProductive : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsMooreSpace X ∧
    (∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) →
      (∀ x : X, {U ∈ 𝒰 | x ∈ U}.Finite) → 𝒰.Countable) ∧
    ∃ 𝒱 : Set (Set (X × X)), (∀ V ∈ 𝒱, IsOpen V ∧ V.Nonempty) ∧
      (∀ p : X × X, {V ∈ 𝒱 | p ∈ V}.Finite) ∧ ¬ 𝒱.Countable

/-- ZFC `σ`-discrete CWH non-normal Moore space [van-mill-reed-1990-open-problems, Ch. 9 (Reed),
Problem 4.1, p. 172; Type A (ZFC)]. Does there exist in ZFC a `σ`-discrete, collectionwise
Hausdorff, non-normal Moore space? -/
def ReedZfcSigmaDiscreteCwhNonNormalMoore : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMooreSpace X ∧ IsCollectionwiseHausdorff X ∧ ¬ NormalSpace X ∧
    ∃ D : ℕ → Set X, (∀ n, IsDiscrete (D n)) ∧ ⋃ n, D n = univ

/-- Embedding separable complete Moore spaces into DFCC Moore spaces
[van-mill-reed-1990-open-problems, Ch. 9 (Reed), Problem 5.1, p. 172; Type A (ZFC)]. Does every
separable complete Moore space embed into a DFCC Moore space? -/
def ReedSeparableCompleteMooreEmbedsDfccMoore : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → SeparableSpace X →
    (∃ 𝒢 : ℕ → Set (Set X),
      (∀ n, (∀ U ∈ 𝒢 n, IsOpen U) ∧ ⋃₀ 𝒢 n = univ) ∧
      (∀ x U, IsOpen U → x ∈ U → ∃ n, starPoint x (𝒢 n) ⊆ U) ∧
      ∀ M : ℕ → Set X, Antitone M → (∀ n, IsClosed (M n) ∧ (M n).Nonempty) →
        (∀ n, ∃ U ∈ 𝒢 n, M n ⊆ U) → (⋂ n, M n).Nonempty) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      IsMooreSpace Y ∧ IsEmbedding e ∧
      ∀ (ι : Type) (U : ι → Set Y),
        (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → OpenProblems.IsDiscreteFamily U → Finite ι

/-- Dense embedding of locally compact separable Moore spaces in pseudocompact Moore spaces
[van-mill-reed-1990-open-problems, Ch. 9 (Reed), Problem 5.2, p. 173; Type A (ZFC)]. Can every
locally compact separable Moore space be densely embedded in a pseudocompact Moore space? -/
def ReedLocallyCompactSeparableMooreDenseInPseudocompactMoore : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace X → LocallyCompactSpace X → SeparableSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      IsMooreSpace Y ∧ PseudocompactSpace Y ∧ IsEmbedding e ∧ Dense (range e)

/-- ZFC first-countable perfect regular space without a dense Moore subspace
[van-mill-reed-1990-open-problems, Ch. 9 (Reed), Problem 5.3, p. 173; Type A (ZFC)]. Does there
exist in ZFC a first-countable regular `T₁` space where every closed set is `G_δ`, yet having no
dense Moore subspace? -/
def ReedZfcFirstCountablePerfectRegularNoDenseMoore : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ FirstCountableTopology X ∧
    (∀ F : Set X, IsClosed F → IsGδ F) ∧
    ¬ ∃ D : Set X, Dense D ∧ IsMooreSpace D

/-- Covering Moore spaces by fewer than `𝔠` metrizable subspaces under `MA + ¬CH`
[van-mill-reed-1990-open-problems, Ch. 9 (Reed), Problem 5.4, p. 173; Type C (Consistency)]. Does
`MA + ¬CH` yield a Moore space not covered by fewer than `𝔠` metrizable subspaces? The source asks
this under MA + ¬CH; the statement here drops that hypothesis, so a proof from it shows the
statement consistent. -/
def ReedMaNotChMooreNotUnionFewMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsMooreSpace X ∧
    ¬ ∃ ℱ : Set (Set X), #ℱ < (𝔠 : Cardinal.{0}) ∧
      (∀ M ∈ ℱ, MetrizableSpace M) ∧ ⋃₀ ℱ = univ

/-- Covering Moore spaces by fewer than `𝔠` metrizable subspaces under `MA + ¬CH`
[van-mill-reed-1990-open-problems, Ch. 9 (Reed), Problem 5.4, p. 173; Type B (Conditional)]. Does
`MA + ¬CH` yield a Moore space not covered by fewer than `𝔠` metrizable subspaces? This is the
question as the source poses it, under MA + ¬CH; TBE-OP-4074 states the conclusion alone. It is a
model question: a model of MA + ¬CH in which the conclusion fails answers it. -/
def ReedMaNotChMooreNotUnionFewMetrizableConditional : Prop :=
  MartinsAxiom ∧ Cardinal.continuum.{0} ≠ (ℵ₁ : Cardinal.{0}) →
    ReedMaNotChMooreNotUnionFewMetrizable

/-- Point-countable bases in Moore spaces with a weakly uniform base
[van-mill-reed-1990-open-problems, Ch. 9 (Reed), Problem 6.1, p. 174; Type C (Consistency)]. Is it
consistent that every Moore space with a weakly uniform base has a point-countable base? -/
def ReedMooreWeaklyUniformBaseImpliesPointCountableBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMooreSpace X →
    (∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧
      ∀ (x : X) (ℋ : Set (Set X)), ℋ ⊆ ℬ → ℋ.Infinite → (∀ U ∈ ℋ, x ∈ U) → ⋂₀ ℋ = {x}) →
    HasPointCountableBase X

/-- Locally compact, locally connected, pseudonormal Moore spaces [van-mill-reed-1990-open-problems,
Ch. 9 (Reed), §7, p. 175; Type A (ZFC)]. Is every locally compact, locally connected, pseudonormal
Moore space metrizable? -/
def ReedLocallyCompactLocallyConnectedPseudonormalMoore : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace X → LocallyCompactSpace X → LocallyConnectedSpace X →
    (∀ F K : Set X, IsClosed F → IsClosed K → Disjoint F K → F.Countable →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ F ⊆ U ∧ K ⊆ V) →
    MetrizableSpace X

/-- Metrizability of sr-paracompact Moore spaces [van-mill-reed-1990-open-problems, Ch. 9 (Reed),
Problem 7.2, p. 175; Type C (Consistency)]. Is it consistent that every sr-paracompact Moore space
is metrizable? -/
def ReedSrParacompactMooreMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMooreSpace X →
    (∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ (ι : Type) (V : ι → Set X),
        LocallyFinite V ∧ (∀ i, IsOpen (V i) ∧ ∃ x : X, V i ⊆ starPoint x 𝒰) ∧
        ⋃ i, V i = univ) →
    MetrizableSpace X

/-- sr-paracompact versus sr-strongly screenable Moore spaces [van-mill-reed-1990-open-problems, Ch.
9 (Reed), §7, p. 175; Type A (ZFC)]. Must every sr-paracompact Moore space be sr-strongly
screenable? -/
def ReedSrParacompactMooreSrStronglyScreenable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMooreSpace X →
    (∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ (ι : Type) (V : ι → Set X),
        LocallyFinite V ∧ (∀ i, IsOpen (V i) ∧ ∃ x : X, V i ⊆ starPoint x 𝒰) ∧
        ⋃ i, V i = univ) →
    ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ (ι : ℕ → Type) (V : ∀ n, ι n → Set X),
        (∀ n, OpenProblems.IsDiscreteFamily (V n) ∧
          ∀ i, IsOpen (V n i) ∧ ∃ x : X, V n i ⊆ starPoint x 𝒰) ∧
        ⋃ n, ⋃ i, V n i = univ

/-- Non-Q-set `Δ`-set of reals with `2^{ℵ₀} < 2^{ℵ₁}` [van-mill-reed-1990-open-problems, Ch. 9
(Reed), §8, p. 176; Type C (Consistency)]. Is `2^{ℵ₀} < 2^{ℵ₁}` consistent with an uncountable `D ⊆
ℝ` that is a `Δ`-set yet not a Q-set? -/
def ReedDeltaSetNotQSetWithCardinalInequality : Prop :=
  (2 : Cardinal.{0}) ^ (ℵ₀ : Cardinal.{0}) < (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) ∧
  ∃ D : Set ℝ, ¬ D.Countable ∧ ¬ IsQSet D ∧
    ∀ H : ℕ → Set D, Antitone H → (⋂ n, H n = ∅) →
      ∃ V : ℕ → Set D, (∀ n, IsOpen (V n) ∧ H n ⊆ V n) ∧ ⋂ n, V n = ∅

/-! ### 10. Rudin's Conjectures (Ch. 10) -/

/-- Rudin's Conjecture 2 on normal nonmetrizable manifolds with countable point-separating open
covers [van-mill-reed-1990-open-problems, Ch. 10 (Rudin), Conjecture 2, p. 185; Type A (ZFC)]. -/
def RudinZfcNormalNonmetrizableManifoldCountablePointSepCover : Prop :=
  ∃ (n : ℕ) (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ ConnectedSpace X ∧ NormalSpace X ∧ ¬ MetrizableSpace X ∧
    (∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (Fin n → ℝ))) ∧
    ∃ 𝒰 : Set (Set X), 𝒰.Countable ∧ (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ ∧
      ∀ p q : X, p ≠ q → ∃ U ∈ 𝒰, p ∈ U ∧ q ∉ U

/-- Dowker's 1952 filter conjecture (Rudin's Conjecture 3) [van-mill-reed-1990-open-problems, Ch. 10
(Rudin), Conjecture 3, p. 186; Type A (ZFC)]. Does there exist a set `S` and a proper filter `ℱ` on
`S` satisfying Dowker's non-separation and binary-separation conditions? -/
def RudinDowkerFilterConjecture : Prop :=
  ∃ (S : Type) (ℱ : Filter S), ℱ ≠ ⊥ ∧
    (∀ f : S → Set S, (∀ x, f x ∈ ℱ) → ∃ x y : S, x ≠ y ∧ y ∈ f x ∧ x ∈ f y) ∧
    ∀ X : Set S, ∃ f : S → Set S, (∀ x, f x ∈ ℱ) ∧
      ∀ x ∈ X, ∀ y ∈ Xᶜ, y ∉ f x ∨ x ∉ f y

/-- Rudin's Conjecture 16 (paracompactness of `□(ω+1)^{ω₁}`) [van-mill-reed-1990-open-problems, Ch.
10 (Rudin), Conjecture 16, p. 191; Type A (ZFC)]. Is the box product of `ω₁` copies of `ω + 1`
paracompact? -/
def RudinBoxOmegaPlusOneOmegaOneParacompact : Prop :=
  @ParacompactSpace (TopologyByExample.OmegaOne → OnePoint ℕ)
    (generateFrom {S : Set (TopologyByExample.OmegaOne → OnePoint ℕ) |
      ∃ U : TopologyByExample.OmegaOne → Set (OnePoint ℕ),
        (∀ α, IsOpen (U α)) ∧ S = Set.pi univ U})

/-- Normality of the countable box product `□(ω+1)^ω` [van-mill-reed-1990-open-problems, Ch. 10
(Rudin), Conjecture 17, p. 191; Ch. 11 (Vaughan), Problem 2.14, p. 200; Type A (ZFC)]. Is the
countable box product of copies of `ω + 1` normal? -/
def RudinVaughanBoxOmegaPlusOneOmegaNormal : Prop :=
  @NormalSpace (ℕ → OnePoint ℕ)
    (generateFrom {S : Set (ℕ → OnePoint ℕ) |
      ∃ U : ℕ → Set (OnePoint ℕ), (∀ n, IsOpen (U n)) ∧ S = Set.pi univ U})

/-! ### 11. Vaughan's Problems on Small Cardinals and Topology (Ch. 11) -/

/-- Comfort's cardinal threshold below `2^𝔠` for countably compact powers
[van-mill-reed-1990-open-problems, Ch. 11 (Vaughan), Problem 2.3, p. 199; Type C (Consistency)]. Can
there exist `κ < 2^𝔠` such that `X^κ` countably compact forces all powers of a Tychonoff space `X`
to be countably compact? -/
def VaughanComfortPowerCountableCompactnessThreshold : Prop :=
  ∃ ι : Type, #ι < (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ∧
    ∀ (X : Type) [TopologicalSpace X], T35Space X → CountablyCompactSpace (ι → X) →
      ∀ J : Type, CountablyCompactSpace (J → X)

/-- Countable compactness of `𝔥`-indexed products of sequentially compact spaces
[van-mill-reed-1990-open-problems, Ch. 11 (Vaughan), Problem 2.4, p. 199; Type A (ZFC)]. Is every
product of `𝔥 = wn(ℕ*)` sequentially compact Tychonoff spaces countably compact? -/
def VaughanProductOfDistributivityManySeqCompactCountablyCompact : Prop :=
  ∀ (ι : Type) (X : ι → Type) [∀ i, TopologicalSpace (X i)],
    #ι = sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set BetaNatRemainder),
      (∀ A ∈ ℱ, IsNowhereDense A) ∧ Dense (⋃₀ ℱ) ∧ #ℱ = κ} →
    (∀ i, T35Space (X i) ∧ SeqCompactSpace (X i)) →
    CountablyCompactSpace (∀ i, X i)

/-- Nyikos's problem on compacta mapping onto `[0, 1]^𝔰` [van-mill-reed-1990-open-problems, Ch. 11
(Vaughan), Problem 2.5, p. 199; Type A (ZFC)]. Does there exist a compact Hausdorff space `X`
mapping onto `[0, 1]^𝔰` with a countable dense set `D` whose every sequence has a convergent
subsequence in `X`? -/
def VaughanCompactOntoSplittingCubeSequentialDense : Prop :=
  ∃ (X ι : Type) (_ : TopologicalSpace X) (f : X → (ι → Set.Icc (0 : ℝ) 1)) (D : Set X),
    CompactSpace X ∧ T2Space X ∧ #ι = CardinalCharacteristics.splittingNumber ∧
    Continuous f ∧ Surjective f ∧ D.Countable ∧ Dense D ∧
    ∀ u : ℕ → X, (∀ n, u n ∈ D) →
      ∃ (x : X) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 x)

/-- Compactum without convergent sequences of cardinality `< 2^𝔰` [van-mill-reed-1990-open-problems,
Ch. 11 (Vaughan), Problem 2.6, p. 199; Type A (ZFC)]. Does there exist an infinite compact Hausdorff
space without nontrivial convergent sequences of cardinality strictly below `2^𝔰`? -/
def VaughanCompactNoConvSeqCardLtTwoPowSplitting : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ CompactSpace X ∧ T2Space X ∧ ¬ HasNontrivialConvergentSequence X ∧
    #X < (2 : Cardinal.{0}) ^ CardinalCharacteristics.splittingNumber

/-- Separable first-countable countably compact non-normal almost compact space
[van-mill-reed-1990-open-problems, Ch. 11 (Vaughan), Problem 2.10, p. 200; Type A (ZFC)]. Does there
exist a separable, first-countable, countably compact, non-normal Tychonoff space `X` with `|βX \ X|
= 1`? -/
def VaughanSeparableFcCcNonNormalAlmostCompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ SeparableSpace X ∧ FirstCountableTopology X ∧
    CountablyCompactSpace X ∧ ¬ NormalSpace X ∧
    #{p : StoneCech X | p ∉ range (stoneCechUnit : X → StoneCech X)} = 1

/-- Minimum cardinality `μ_cc = 𝔭` for separable crowded countably compact `T₂` spaces
[van-mill-reed-1990-open-problems, Ch. 11 (Vaughan), Problem 2.12, p. 200; Type A (ZFC)]. -/
def VaughanSmallestSeparableCrowdedCcEqualsP : Prop :=
  sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ CountablyCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} =
    CardinalCharacteristics.pseudoIntersectionNumber

/-- Strict inequality `μ_cc < μ_sc` [van-mill-reed-1990-open-problems, Ch. 11 (Vaughan), Problem
2.12, p. 200; Type C (Consistency)]. Can the smallest separable crowded countably compact `T₂` space
be strictly smaller than the smallest separable crowded sequentially compact `T₂` space? -/
def VaughanSmallestSeparableCrowdedCcLtSc : Prop :=
  sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ CountablyCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ} <
  sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T2Space X ∧ SeparableSpace X ∧ SeqCompactSpace X ∧
      (∀ x : X, ¬ IsOpen ({x} : Set X)) ∧ #X = κ}

/-- Paracompactness of the countable box product `□ℚ^ω` [van-mill-reed-1990-open-problems, Ch. 11
(Vaughan), Problem 2.13, p. 200; Type A (ZFC)]. Is the countable box product of copies of `ℚ`
paracompact? -/
def VaughanBoxRatOmegaParacompact : Prop :=
  @ParacompactSpace (ℕ → ℚ)
    (generateFrom {S : Set (ℕ → ℚ) |
      ∃ U : ℕ → Set ℚ, (∀ n, IsOpen (U n)) ∧ S = Set.pi univ U})

/-- Normality of the countable box product `□ℚ^ω` [van-mill-reed-1990-open-problems, Ch. 11
(Vaughan), Problem 2.13, p. 200; Type A (ZFC)]. Is the countable box product of copies of `ℚ`
normal? -/
def VaughanBoxRatOmegaNormal : Prop :=
  @NormalSpace (ℕ → ℚ)
    (generateFrom {S : Set (ℕ → ℚ) |
      ∃ U : ℕ → Set ℚ, (∀ n, IsOpen (U n)) ∧ S = Set.pi univ U})

/-- Dow's problem on first-countable initially `ℵ₁`-compact noncompact spaces
[van-mill-reed-1990-open-problems, Ch. 11 (Vaughan), Problem 2.15, p. 201; Type C (Consistency)].
Can there exist a first-countable Hausdorff space that is initially `ℵ₁`-compact yet not compact? -/
def VaughanDowFirstCountableInitiallyAlephOneCompactNoncompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ FirstCountableTopology X ∧ ¬ CompactSpace X ∧
    ∀ 𝒰 : Set (Set X), #𝒰 ≤ (ℵ₁ : Cardinal.{0}) → (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 ⊆ 𝒰, 𝒱.Finite ∧ ⋃₀ 𝒱 = univ

/-- van Douwen's Problem 6.7 on compact C-closed spaces [van-mill-reed-1990-open-problems, Ch. 11
(Vaughan), §3, Problem 6.7, p. 202; Type A (ZFC)]. Must every compact Hausdorff space in which every
countably compact subspace is closed be sequential? -/
def VaughanVanDouwenCompactCClosedSequential : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∀ K : Set X, CountablyCompactSpace K → IsClosed K) →
    SequentialSpace X

/-- van Douwen's Problem 8.17 comparing `Exp_ℝ(X)` and `Exp_ℕ(X)` [van-mill-reed-1990-open-problems,
Ch. 11 (Vaughan), §3, Problem 8.17, p. 203; Type A (ZFC)]. Does there exist a non-locally-compact
`ℕ`-compact space `X` with `Exp_ℝ(X) < Exp_ℕ(X)`? -/
def VaughanVanDouwenExpRealLtExpNat : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ ¬ LocallyCompactSpace X ∧
    (∃ (ι : Type) (e : X → (ι → ℕ)), IsClosedEmbedding e) ∧
    sInf {κ : Cardinal.{0} | ∃ (ι : Type) (e : X → (ι → ℝ)), #ι = κ ∧ IsClosedEmbedding e} <
    sInf {κ : Cardinal.{0} | ∃ (ι : Type) (e : X → (ι → ℕ)), #ι = κ ∧ IsClosedEmbedding e}

/-- van Douwen's Problem 12.6 on pseudocompact spaces of countable extent
[van-mill-reed-1990-open-problems, Ch. 11 (Vaughan), §3, Problem 12.6, p. 203; Type A (ZFC)]. Does
there exist in ZFC a first-countable, separable, locally compact Hausdorff pseudocompact space that
is not countably compact and has no uncountable closed discrete subset? -/
def VaughanVanDouwenFcPseudocompactNotCcCountableExtent : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ FirstCountableTopology X ∧ SeparableSpace X ∧ LocallyCompactSpace X ∧
    PseudocompactSpace X ∧ ¬ CountablyCompactSpace X ∧
    ∀ D : Set X, IsClosed D → IsDiscrete D → D.Countable

/-- van Douwen's Problem 13.4 on quasi-perfect preimages of first-countable spaces
[van-mill-reed-1990-open-problems, Ch. 11 (Vaughan), §3, Problem 13.4, pp. 203-204; Type A (ZFC)].
Is every first-countable regular `T₁` space of size at most `𝔠` a quasi-perfect image of some
locally compact Hausdorff space? -/
def VaughanVanDouwenFirstCountableCardCQuasiPerfectImageLc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → FirstCountableTopology X → #X ≤ (𝔠 : Cardinal.{0}) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → X),
      T2Space Y ∧ LocallyCompactSpace Y ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f ∧
      ∀ x : X, CountablyCompactSpace (f ⁻¹' {x} : Set Y)

end TopologyByExample.OpenProblems.Opit1SetTheoretic
