/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Spaces.SorgenfreyLine

/-!
# Open Problems from Questions and Answers in General Topology (Part Q, Batch 3)

This module exhaustively formalizes genuinely open pure-topology problems mined from 20 articles
in *Questions and Answers in General Topology* (QAGT), Volumes 39–44 (2021–2026), excluding
problems already present in the existing 744-problem catalogue, problems resolved in the meantime,
applied digital-topology or algorithmic-complexity questions, and non-pure-topology problems:

* **Chatyrko & Karassev** (`qagt-v39n2-p73-chatyrko`): countable dense homogeneity (CDH) of
  Hattori spaces `H(A)`, their compactifications `K(A)`, and powers of `ℝ`, `ℙ`, `S`, and `A`.
* **Ganster & Jafari** (`qagt-v39n2-p89-ganster`): `θ`-open topologies, `θ`-compactness, firm
  `θ`-continuity, and upper `θ`-continuous multifunctions.
* **Bella** (`qagt-v39n2-p99-bella`): minimal character and weight of non-Fréchet sequential
  spaces and compact sequential non-Fréchet spaces (`𝔞` and `𝔟`).
* **Chatyrko** (`qagt-v40n1-p1-chatyrko`): Arhangel'skii's dimension `Dind`, `Ind_m`, and `Ind`.
* **Hart & van Mill** (`qagt-v40n1-p11-hart`): conjugacy classes in `Aut(ℕ*)` under CH.
* **Arhangel'skii & van Mill** (`qagt-v40n2-p107-arhangel-skii`): groupwise and weakly groupwise
  embedded subspaces of Hilbert and Tychonoff cubes `I^τ`, with a follow-up on closed nowhere
  dense subspaces of the Hilbert cube.
* **Banakh & Protasov** (`qagt-v40n2-p67-banakh`): set-theoretic asymptology, coarse cardinal
  invariants `∆`, `Σ`, `∆̂`, `Σ̂`, Higson coronas, `T`-points, `m`-thin partitions, and coarse
  groups.
* **Zhao** (`qagt-v40n2-p91-dongsheng`): `C_σ`-determined dcpos and products of sober dcpos.
* **Yao** (`qagt-v41n1-p21-yao`): Cartesian-closed convergence categories with functorial
  specialization preorder.
* **Hrušák & Shibakov** (`qagt-v41n1-p29-hrusak`): `c_ω`-spaces, `vD`-networks, remotely
  sequential and groomed groups, precompact sequential groups, and analytic/projective groups.
* **Tkachuk** (`qagt-v41n2-p75-tkachuk`): *`C_p`-theory in 2022* (`ψ`-separability, exponential
  separability, exponential domination and cofinality, `ω`-projectivity, discrete selectivity,
  discrete shrinking, selection games `CD` and `CL`, cellular compactness, discrete reflexivity,
  punctured squares, JCM, Banakh property, Polish cofinality, domination, and `C_p^*(X)`).
* **Georgiou, Hattori, Megaritis & Sereti** (`qagt-v42n1-p1-georgiou`): universal spaces and
  dimension gaps for `ind`, `Ind`, `dim`, relative dimensions, `dim_q`, and `Dind` on Alexandroff
  `T₀`-spaces.
* **Bella** (`qagt-v42n2-p65-bella`): Hausdorff strengthening of de Groot's inequality
  `|X| ≤ hL(X)^{F(X) ψ(X)}`.
* **Dikranjan, He & Peng** (`qagt-v42n2-p75-dikranjan`): minimizability modulo compact, products
  and critical powers of minimality `κ(G)` for complete, locally compact, `σ`-compact,
  pseudocompact, countably compact, and locally `q*`-minimal groups.
* **Beshimov, Georgiou, Mamadaliev & Sereti** (`qagt-v44n1-p1-b`): universal normal spaces of
  bounded density and weak density.
* **Arhangel'skii & Buzyakova** (`qagt-v44n2-p63-arhangel-skii`): continuous bijections onto
  first-countable subspaces of ordinals, separable compacta, and compact/paracompact/Čech-complete
  topological groups.
* **Dikranjan** (`qagt-v44n2-p69-dikranjan`): Megrelishvili's locally compact minimal group
  retract, quotient, and subgroup problems.

Every auxiliary predicate is declared as an `abbrev` so that every `def` in this module
corresponds one-to-one with a curated open problem in the metadata catalogue.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. The nowhere-dense follow-up was added
by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.QagtPartQ3

/-! ### Auxiliary Pure-Topology Predicates (`abbrev`) -/

/-- Homeomorphism between two types equipped with explicitly specified topologies. -/
abbrev IsHomeoWith {X Y : Type} (tX : TopologicalSpace X) (tY : TopologicalSpace Y) : Prop :=
  ∃ e : X ≃ Y, @Continuous X Y tX tY e ∧ @Continuous Y X tY tX e.symm

/-- The Hattori topology `τ(A)` on `ℝ` for `A ⊆ ℝ`: Euclidean neighborhoods at points of `A` and
Sorgenfrey half-open intervals `[x, y)` at points of `ℝ \ A`. -/
abbrev hattoriTop (A : Set ℝ) : TopologicalSpace ℝ :=
  TopologicalSpace.generateFrom
    ({U : Set ℝ | IsOpen U} ∪ {U : Set ℝ | ∃ x ∈ Aᶜ, ∃ y : ℝ, x < y ∧ U = Ico x y})

/-- A subset `A ⊆ ℝ` is a *Bernstein set* if every uncountable closed subset of `ℝ` meets both
`A` and `Aᶜ`. -/
abbrev IsBernsteinSetReal (A : Set ℝ) : Prop :=
  ∀ F : Set ℝ, IsClosed F → ¬ F.Countable → (F ∩ A).Nonempty ∧ (F ∩ Aᶜ).Nonempty

/-- Underlying set of the Chatyrko–Karassev compactification `K(A)` of the Hattori space `H(A)`,
where `none` is the left endpoint, `some none` is the right endpoint, and `some (some p)` is an
interior point. -/
abbrev HattoriCompCarrier (A : Set ℝ) : Type :=
  Option (Option {p : ℝ × Bool // p.1 ∈ A → p.2 = true})

/-- Strict lexicographic order on `HattoriCompCarrier A`. -/
abbrev hattoriCompLt (A : Set ℝ) (u v : HattoriCompCarrier A) : Prop :=
  match u, v with
  | none, none => False
  | none, some _ => True
  | some _, none => False
  | some none, some _ => False
  | some (some _), some none => True
  | some (some p), some (some q) =>
      p.val.1 < q.val.1 ∨ (p.val.1 = q.val.1 ∧ p.val.2 = false ∧ q.val.2 = true)

/-- The order topology on `K(A)` generated by open rays of `hattoriCompLt A`. -/
abbrev hattoriCompTop (A : Set ℝ) : TopologicalSpace (HattoriCompCarrier A) :=
  TopologicalSpace.generateFrom
    ({U | ∃ y : HattoriCompCarrier A, U = {z | hattoriCompLt A z y}} ∪
     {U | ∃ y : HattoriCompCarrier A, U = {z | hattoriCompLt A y z}})

/-- The `θ`-closure of `A ⊆ X`: all points whose closed neighborhoods all meet `A`. -/
abbrev thetaClosure {X : Type} [TopologicalSpace X] (A : Set X) : Set X :=
  {x : X | ∀ U : Set X, IsOpen U → x ∈ U → (A ∩ closure U).Nonempty}

/-- A subset `A ⊆ X` is *`θ`-closed* if `thetaClosure A = A`. -/
abbrev IsThetaClosed {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  thetaClosure A = A

/-- A subset `U ⊆ X` is *`θ`-open* if its complement is `θ`-closed. -/
abbrev IsThetaOpen {X : Type} [TopologicalSpace X] (U : Set X) : Prop :=
  IsThetaClosed Uᶜ

/-- The `θ`-topology `τ_θ` on `X`, whose open sets are the `θ`-open sets of `X`. -/
abbrev thetaTop (X : Type) [TopologicalSpace X] : TopologicalSpace X :=
  TopologicalSpace.generateFrom {U : Set X | IsThetaOpen U}

/-- A space `X` is *`θ`-compact* if `(X, τ_θ)` is compact. -/
abbrev IsThetaCompact (X : Type) [TopologicalSpace X] : Prop :=
  @CompactSpace X (thetaTop X)

/-- A map `f : X → Y` is *firmly `θ`-continuous* if every `θ`-open cover of `Y` is refined by
the image of some finite `θ`-open cover of `X`. -/
abbrev IsFirmlyThetaCont {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  ∀ 𝒰 : Set (Set Y), (∀ V ∈ 𝒰, IsThetaOpen V) → ⋃₀ 𝒰 = univ →
    ∃ ℱ : Finset (Set X), (∀ U ∈ ℱ, IsThetaOpen U ∧ ∃ V ∈ 𝒰, f '' U ⊆ V) ∧
      (⋃ U ∈ ℱ, U) = univ

/-- A map `f : X → Y` is *`θ`-irresolute* if preimages of `θ`-open sets are `θ`-open. -/
abbrev IsThetaIrresolute {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  @Continuous X Y (thetaTop X) (thetaTop Y) f

/-- A multifunction `F : X → Set Y` is *upper `θ`-continuous* if `F⁺(V)` is `θ`-open for every
open `V ⊆ Y`. -/
abbrev IsUpperThetaContMulti {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (F : X → Set Y) : Prop :=
  ∀ V : Set Y, IsOpen V → IsThetaOpen {x : X | F x ⊆ V}

/-- Arhangel'skii's dimension `Dind(X) ≤ n` (for `n : ℕ`), encoded by an inductive ranking
relation on subsets of `X`. -/
abbrev DindLe (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S →
      ∀ (r : ℕ) (U : Fin r → Set X), (∀ i, IsOpen (U i)) → S ⊆ ⋃ i, U i →
        ∃ (s : ℕ) (V : Fin s → Set X),
          (∀ j, IsOpen (V j) ∧ ∃ i, S ∩ V j ⊆ U i) ∧
          Pairwise (fun j₁ j₂ => Disjoint (S ∩ V j₁) (S ∩ V j₂)) ∧
          R k (S \ ⋃ j, V j)

/-- Fedorchuk–Chatyrko dimension `Ind_m(X) ≤ n` (`m ≥ 2`), restricting `Dind` to covers of
cardinality at most `m`. -/
abbrev IndMLe (m n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S →
      ∀ (r : ℕ) (U : Fin r → Set X), r ≤ m → (∀ i, IsOpen (U i)) → S ⊆ ⋃ i, U i →
        ∃ (s : ℕ) (V : Fin s → Set X),
          (∀ j, IsOpen (V j) ∧ ∃ i, S ∩ V j ⊆ U i) ∧
          Pairwise (fun j₁ j₂ => Disjoint (S ∩ V j₁) (S ∩ V j₂)) ∧
          R k (S \ ⋃ j, V j)

/-- Exact finite dimension predicates (`= n`) for `SmallInductiveDimLe`, `LargeInductiveDimLe`,
`CoveringDimLe`, and `DindLe`. -/
abbrev ExactSmallInd (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  Nonempty X ∧ SmallInductiveDimLe n X ∧ (n = 0 ∨ ¬ SmallInductiveDimLe (n - 1) X)

/-- Exact large inductive dimension `Ind(X) = n`. -/
abbrev ExactLargeInd (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  Nonempty X ∧ LargeInductiveDimLe n X ∧ (n = 0 ∨ ¬ LargeInductiveDimLe (n - 1) X)

/-- Exact covering dimension `dim(X) = n`. -/
abbrev ExactCoveringDim (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  Nonempty X ∧ CoveringDimLe n X ∧ (n = 0 ∨ ¬ CoveringDimLe (n - 1) X)

/-- Exact `Dind(X) = n`. -/
abbrev ExactDind (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  Nonempty X ∧ DindLe n X ∧ (n = 0 ∨ ¬ DindLe (n - 1) X)

/-- An autohomeomorphism `h` of `ℕ*` is induced by a permutation `π` of `ℕ`. -/
abbrev IsInducedByPerm (π : Equiv.Perm ℕ) (h : BetaNatRemainder ≃ₜ BetaNatRemainder) : Prop :=
  ∀ U : BetaNatRemainder, (h U).val = U.val.map π

/-- A permutation `π` of `ℕ` decomposes `ℕ` into finite cycles with exactly one cycle of length
`n` for each `n ∈ S`, and no other cycles. -/
abbrev HasExactCycleSpectrum (π : Equiv.Perm ℕ) (S : Set ℕ) : Prop :=
  let f : ℕ → ℕ := π
  (∀ x : ℕ, ∃ k : ℕ, 0 < k ∧ (f^[k]) x = x) ∧
  (∀ x : ℕ, {y : ℕ | ∃ k : ℕ, (f^[k]) x = y}.ncard ∈ S) ∧
  ∀ n ∈ S, ∃ x : ℕ, {y : ℕ | ∃ k : ℕ, (f^[k]) x = y}.ncard = n ∧
    ∀ z : ℕ, {y : ℕ | ∃ k : ℕ, (f^[k]) z = y}.ncard = n → ∃ k : ℕ, (f^[k]) x = z

/-- A homeomorphism `h` of `X` has exact finite order `n` (`n ≥ 1`). -/
abbrev HasExactOrderHomeo {X : Type} [TopologicalSpace X] (n : ℕ) (h : X ≃ₜ X) : Prop :=
  let f : X → X := h
  0 < n ∧ (∀ x : X, (f^[n]) x = x) ∧ ∀ k : ℕ, 0 < k → k < n → ∃ x : X, (f^[k]) x ≠ x

/-- A subspace `Y ⊆ X` is *groupwise embedded* in `X` if `Y ⊆ Z` for some `Z ⊆ X` admitting a
topological group structure compatible with its subspace topology. -/
abbrev IsGroupwiseEmbedded {X : Type} [TopologicalSpace X] (Y : Set X) : Prop :=
  ∃ Z : Set X, Y ⊆ Z ∧ ∃ (_ : Group Z), IsTopologicalGroup Z

/-- A subspace `Y ⊆ X` is *weakly groupwise embedded* in `X` if `Y` is covered by countably many
subspaces of `X` each homeomorphic to a topological group. -/
abbrev IsWeaklyGroupwiseEmbedded {X : Type} [TopologicalSpace X] (Y : Set X) : Prop :=
  ∃ Z : ℕ → Set X, Y ⊆ ⋃ n, Z n ∧ ∀ n, ∃ (_ : Group (Z n)), IsTopologicalGroup (Z n)

/-- A closed subset of the cube of weight `#ι` is a `Z_τ`-set if it contains no nonempty
intersection of fewer than `#ι` open sets (Arhangel’skii–van Mill, §2.2). -/
abbrev IsZTauSetInCube {ι : Type} (X : Set (ι → Set.Icc (0 : ℝ) 1)) : Prop :=
  IsClosed X ∧ ∀ U : Set (Set (ι → Set.Icc (0 : ℝ) 1)), #U < #ι →
    (∀ V ∈ U, IsOpen V) → (⋂₀ U).Nonempty → ¬ ⋂₀ U ⊆ X

/-- A subset `N ⊆ ℝ` has Lebesgue outer measure zero. -/
abbrev IsLebesgueNullReal (N : Set ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, Ioo (a n) (b n) ∧
    ∀ k : ℕ, (Finset.range k).sum (fun n => b n - a n) < ε

/-- Covering number `cov(𝒩)` of the Lebesgue null ideal on `ℝ`. -/
noncomputable abbrev covNullCardinal : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ ℱ : Set (Set ℝ),
    (∀ N ∈ ℱ, IsLebesgueNullReal N) ∧ ⋃₀ ℱ = univ ∧ #ℱ = κ}

/-- Uniformity number `non(𝒩)` of the Lebesgue null ideal on `ℝ`. -/
noncomputable abbrev nonNullCardinal : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ A : Set ℝ, ¬ IsLebesgueNullReal A ∧ #A = κ}

/-- An entourage `E ⊆ X × X` on a type `X` is *finitary* if its horizontal and vertical sections
have uniformly bounded finite cardinality. -/
abbrev IsFinitaryEntourage {X : Type} (E : Set (X × X)) : Prop :=
  ∃ n : ℕ, ∀ x : X,
    {y : X | (x, y) ∈ E}.Finite ∧ {y : X | (x, y) ∈ E}.ncard ≤ n ∧
    {y : X | (y, x) ∈ E}.Finite ∧ {y : X | (y, x) ∈ E}.ncard ≤ n

/-- An entourage `E ⊆ X × X` is *cellular* if it is an equivalence relation on `X`. -/
abbrev IsCellularEntourage {X : Type} (E : Set (X × X)) : Prop :=
  (∀ x : X, (x, x) ∈ E) ∧ (∀ x y : X, (x, y) ∈ E → (y, x) ∈ E) ∧
  ∀ x y z : X, (x, y) ∈ E → (y, z) ∈ E → (x, z) ∈ E

/-- An entourage `E ⊆ X × X` is *locally finite* if every section `E[x]` and `E⁻¹[x]` is finite. -/
abbrev IsLocallyFiniteEntourage {X : Type} (E : Set (X × X)) : Prop :=
  ∀ x : X, {y : X | (x, y) ∈ E}.Finite ∧ {y : X | (y, x) ∈ E}.Finite

/-- A family `ℰ` of subsets of `X × X` is a (connected) *coarse structure* on `X`. -/
abbrev IsCoarseStructureOn (X : Type) (ℰ : Set (Set (X × X))) : Prop :=
  {p : X × X | p.1 = p.2} ∈ ℰ ∧
  (∀ E ∈ ℰ, ∀ F : Set (X × X), F ⊆ E → F ∈ ℰ) ∧
  (∀ E ∈ ℰ, ∀ F ∈ ℰ, E ∪ F ∈ ℰ) ∧
  (∀ E ∈ ℰ, {p : X × X | (p.2, p.1) ∈ E} ∈ ℰ) ∧
  (∀ E ∈ ℰ, ∀ F ∈ ℰ, {p : X × X | ∃ z : X, (p.1, z) ∈ E ∧ (z, p.2) ∈ F} ∈ ℰ) ∧
  ∀ x y : X, ({(x, y)} : Set (X × X)) ∈ ℰ

/-- A coarse structure `ℰ` on `ℕ` is *finitary* if every entourage in `ℰ` is finitary. -/
abbrev IsFinitaryCoarseNat (ℰ : Set (Set (ℕ × ℕ))) : Prop :=
  IsCoarseStructureOn ℕ ℰ ∧ ∀ E ∈ ℰ, IsFinitaryEntourage E

/-- A coarse structure `ℰ` on `ℕ` is *cellular* if every entourage lies in a cellular one. -/
abbrev IsCellularCoarseNat (ℰ : Set (Set (ℕ × ℕ))) : Prop :=
  ∀ E ∈ ℰ, ∃ F ∈ ℰ, E ⊆ F ∧ IsCellularEntourage F

/-- A subset `A ⊆ ℕ` is *`E`-discrete* if `{x ∈ A | ∃ y ∈ A, y ≠ x ∧ (x, y) ∈ E}` is finite. -/
abbrev IsEDiscreteNat (E : Set (ℕ × ℕ)) (A : Set ℕ) : Prop :=
  {x ∈ A | ∃ y ∈ A, y ≠ x ∧ (x, y) ∈ E}.Finite

/-- Two subsets `A, B ⊆ ℕ` are *`E`-separated* if `{x ∈ A | ∃ y ∈ B, (x, y) ∈ E}` is finite. -/
abbrev IsESeparatedNat (E : Set (ℕ × ℕ)) (A B : Set ℕ) : Prop :=
  {x ∈ A | ∃ y ∈ B, (x, y) ∈ E}.Finite ∧ {y ∈ B | ∃ x ∈ A, (x, y) ∈ E}.Finite

/-- A coarse structure `ℰ` on `ℕ` is *indiscrete* if no infinite subset is `ℰ`-discrete. -/
abbrev IsIndiscreteCoarseNat (ℰ : Set (Set (ℕ × ℕ))) : Prop :=
  ∀ A : Set ℕ, A.Infinite → ∃ E ∈ ℰ, ¬ IsEDiscreteNat E A

/-- A coarse structure `ℰ` on `ℕ` is *inseparated* if no two infinite subsets are
`ℰ`-separated. -/
abbrev IsInseparatedCoarseNat (ℰ : Set (Set (ℕ × ℕ))) : Prop :=
  ∀ A B : Set ℕ, A.Infinite → B.Infinite → ∃ E ∈ ℰ, ¬ IsESeparatedNat E A B

/-- The weight of a coarse structure `ℰ` on `ℕ`: least cardinality of a base of entourages. -/
noncomputable abbrev coarseWeightNat (ℰ : Set (Set (ℕ × ℕ))) : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ ℬ ⊆ ℰ, #ℬ = κ ∧ ∀ E ∈ ℰ, ∃ B ∈ ℬ, E ⊆ B}

/-- The Banakh–Protasov cardinal `∆`: least weight of an indiscrete finitary coarse structure
on `ℕ`. -/
noncomputable abbrev deltaCoarseCard : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ ℰ, IsFinitaryCoarseNat ℰ ∧ IsIndiscreteCoarseNat ℰ ∧
    coarseWeightNat ℰ = κ}

/-- The Banakh–Protasov cardinal `Σ`: least weight of an inseparated finitary coarse structure
on `ℕ`. -/
noncomputable abbrev sigmaCoarseCard : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ ℰ, IsFinitaryCoarseNat ℰ ∧ IsInseparatedCoarseNat ℰ ∧
    coarseWeightNat ℰ = κ}

/-- The dual Banakh–Protasov cardinal `∆̂`. -/
noncomputable abbrev deltaHatCoarseCard : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ 𝒜 : Set (Set ℕ), #𝒜 = κ ∧ (∀ A ∈ 𝒜, A.Infinite) ∧
    ∀ E : Set (ℕ × ℕ), IsFinitaryEntourage E → ∃ A ∈ 𝒜, IsEDiscreteNat E A}

/-- The dual Banakh–Protasov cardinal `Σ̂`. -/
noncomputable abbrev sigmaHatCoarseCard : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ 𝒜 : Set (Set ℕ), #𝒜 = κ ∧ (∀ A ∈ 𝒜, A.Infinite) ∧
    ∀ E : Set (ℕ × ℕ), IsFinitaryEntourage E → ∃ A ∈ 𝒜, ∃ B ∈ 𝒜, IsESeparatedNat E A B}

/-- The cellular indiscrete coarse cardinal `∆^∘_{<ω}` on `ℕ`. -/
noncomputable abbrev deltaCircCoarseCard : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ ℰ, IsFinitaryCoarseNat ℰ ∧ IsCellularCoarseNat ℰ ∧
    IsIndiscreteCoarseNat ℰ ∧ coarseWeightNat ℰ = κ}

/-- Nontrivial cellular finitary entourages `ℰ^•_{<ω}` on `ℕ`: cellular finitary entourages with
infinitely many non-singleton classes. -/
abbrev IsNontrivialCellFinEnt (E : Set (ℕ × ℕ)) : Prop :=
  IsFinitaryEntourage E ∧ IsCellularEntourage E ∧ {x : ℕ | ∃ y : ℕ, y ≠ x ∧ (x, y) ∈ E}.Infinite

/-- The Banakh–Protasov cardinal `↑↓(ℰ^•_{<ω})`. -/
noncomputable abbrev upDownCellCard : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ 𝒜 : Set (Set (ℕ × ℕ)), #𝒜 = κ ∧
    (∀ A ∈ 𝒜, IsNontrivialCellFinEnt A) ∧
    ∀ E : Set (ℕ × ℕ), IsNontrivialCellFinEnt E →
      ∃ E' : Set (ℕ × ℕ), IsNontrivialCellFinEnt E' ∧ ∃ A ∈ 𝒜, E' ⊆ E ∩ A}

/-- The Banakh–Protasov cardinal `↓↑(ℰ^•_{<ω})`. -/
noncomputable abbrev downUpCellCard : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ 𝒜 : Set (Set (ℕ × ℕ)), #𝒜 = κ ∧
    (∀ A ∈ 𝒜, IsNontrivialCellFinEnt A) ∧
    ∀ E : Set (ℕ × ℕ), IsNontrivialCellFinEnt E →
      ∃ E' : Set (ℕ × ℕ), IsNontrivialCellFinEnt E' ∧ ∃ A ∈ 𝒜, E ∪ A ⊆ E'}

/-- Two coarse structures on `ℕ` are *`δ`-equivalent* if they have the same separated pairs of
subsets. -/
abbrev AreDeltaEquivCoarseNat (ℰ₁ ℰ₂ : Set (Set (ℕ × ℕ))) : Prop :=
  let closePairs (ℰ : Set (Set (ℕ × ℕ))) (A B : Set ℕ) : Prop :=
    ∃ E ∈ ℰ, (∀ a ∈ A, ∃ b ∈ B, (b, a) ∈ E) ∧ (∀ b ∈ B, ∃ a ∈ A, (a, b) ∈ E)
  ∀ A B : Set ℕ, closePairs ℰ₁ A B ↔ closePairs ℰ₂ A B

/-- A coarse structure on `ℕ` is *metrizable* if it has a countable base of entourages. -/
abbrev IsMetrizableCoarseNat (ℰ : Set (Set (ℕ × ℕ))) : Prop :=
  ∃ ℬ ⊆ ℰ, ℬ.Countable ∧ ∀ E ∈ ℰ, ∃ B ∈ ℬ, E ⊆ B

/-- A bounded real-valued function `f : ℕ → ℝ` is *slowly oscillating* with respect to a finitary
coarse structure `ℰ` on `ℕ`. -/
abbrev IsSlowlyOscillatingNat (ℰ : Set (Set (ℕ × ℕ))) (f : ℕ → ℝ) : Prop :=
  (∃ M : ℝ, ∀ n : ℕ, |f n| ≤ M) ∧
  ∀ ε : ℝ, 0 < ε → ∀ E ∈ ℰ, ∃ B : Finset ℕ,
    ∀ x : ℕ, x ∉ B → ∀ y z : ℕ, (x, y) ∈ E → (x, z) ∈ E → |f y - f z| < ε

/-- The Higson corona quotient relation on `ℕ*` for a finitary coarse structure `ℰ`: `q` maps
`ℕ*` continuously onto compact Hausdorff `K` identifying precisely pairs of ultrafilters
inseparable by bounded slowly oscillating functions. -/
abbrev IsHigsonCoronaMap (ℰ : Set (Set (ℕ × ℕ))) (K : Type) [TopologicalSpace K]
    (q : BetaNatRemainder → K) : Prop :=
  CompactSpace K ∧ T2Space K ∧ Continuous q ∧ Surjective q ∧
    ∀ p₁ p₂ : BetaNatRemainder, q p₁ = q p₂ ↔
      ∀ f : ℕ → ℝ, IsSlowlyOscillatingNat ℰ f →
        ∀ r₁ r₂ : ℝ, Tendsto f (p₁.val : Filter ℕ) (𝓝 r₁) →
          Tendsto f (p₂.val : Filter ℕ) (𝓝 r₂) → r₁ = r₂

/-- Two finitary coarse structures `ℰ₁, ℰ₂` on `ℕ` are *coarsely equivalent* via a pair of
macro-uniform maps `f, g : ℕ → ℕ` whose compositions are close to `id`. -/
abbrev AreCoarselyEquivNat (ℰ₁ ℰ₂ : Set (Set (ℕ × ℕ))) : Prop :=
  ∃ f g : ℕ → ℕ,
    (∀ E ∈ ℰ₁, {p : ℕ × ℕ | ∃ x y, (x, y) ∈ E ∧ p = (f x, f y)} ∈ ℰ₂) ∧
    (∀ F ∈ ℰ₂, {p : ℕ × ℕ | ∃ x y, (x, y) ∈ F ∧ p = (g x, g y)} ∈ ℰ₁) ∧
    ({p : ℕ × ℕ | ∃ x : ℕ, p = (g (f x), x)} ∈ ℰ₁) ∧
    ({p : ℕ × ℕ | ∃ y : ℕ, p = (f (g y), y)} ∈ ℰ₂)

/-- A free ultrafilter `U` on `ℕ` is a *`T`-point* (Protasov) if every increasing sequence of
finitary entourages admits a member `A ∈ U` that is `E_n`-discrete for all `n`. -/
abbrev IsTPointUltrafilter (U : Ultrafilter ℕ) : Prop :=
  SetTheory.IsFreeUltrafilter U ∧
    ∀ E : ℕ → Set (ℕ × ℕ), (∀ n, IsFinitaryEntourage (E n)) → Monotone E →
      ∃ A ∈ U, ∀ n, IsEDiscreteNat (E n) A

/-- A free ultrafilter `U` on `ℕ` is a *cellular `T`-point* if the `T`-point condition holds for
all increasing sequences of cellular finitary entourages. -/
abbrev IsCellularTPointUltrafilter (U : Ultrafilter ℕ) : Prop :=
  SetTheory.IsFreeUltrafilter U ∧
    ∀ E : ℕ → Set (ℕ × ℕ), (∀ n, IsFinitaryEntourage (E n) ∧ IsCellularEntourage (E n)) →
      Monotone E → ∃ A ∈ U, ∀ n, IsEDiscreteNat (E n) A

/-- A free ultrafilter `U` on `ℕ` is an *`OK_𝔠`-point* (Kunen): for every sequence `(A n)` of
members of `U` there are `𝔠` members `V i` of `U` such that, for every `n ≥ 1`, the intersection
of any `n` distinct `V i` is almost contained in `A n`. -/
abbrev IsOKContinuumPoint (U : Ultrafilter ℕ) : Prop :=
  SetTheory.IsFreeUltrafilter U ∧
    ∀ A : ℕ → Set ℕ, (∀ n, A n ∈ U) →
      ∃ (ι : Type) (V : ι → Set ℕ), #ι = Cardinal.continuum.{0} ∧ (∀ i, V i ∈ U) ∧
        ∀ (n : ℕ), 1 ≤ n → ∀ f : Fin n → ι, Injective f →
          ((⋂ j : Fin n, V (f j)) \ A n).Finite

/-- A free ultrafilter `U` on `ℕ` is *discrete* if every injection `ℕ → ℝ` maps some member of
`U` onto a discrete subspace of `ℝ`. -/
abbrev IsDiscreteUltrafilter (U : Ultrafilter ℕ) : Prop :=
  SetTheory.IsFreeUltrafilter U ∧
    ∀ φ : ℕ → ℝ, Injective φ → ∃ A ∈ U, IsDiscrete (φ '' A)

/-- The finitary coarse structure `E_G` on `ℕ` induced by a subgroup `G ≤ Equiv.Perm ℕ`. -/
abbrev permGroupCoarse (G : Subgroup (Equiv.Perm ℕ)) : Set (Set (ℕ × ℕ)) :=
  {E : Set (ℕ × ℕ) | ∃ F : Finset G,
    E ⊆ {p : ℕ × ℕ | p.1 = p.2 ∨ ∃ g ∈ F, g.val p.1 = p.2}}

/-- The finitary coarse group structure `E_G` on a group `G`, generated by finite subsets `F`. -/
abbrev finitaryGroupCoarse (G : Type) [Group G] : Set (Set (G × G)) :=
  {E : Set (G × G) | ∃ F : Finset G, E ⊆ {p : G × G | ∃ f ∈ F, p.2 = f * p.1}}

/-- A subset `T ⊆ X` is *`m`-thin* in a coarse space `(X, ℰ)` (for finitary `ℰ`, bounded =
finite). -/
abbrev IsMThinFinitary {X : Type} (ℰ : Set (Set (X × X))) (m : ℕ) (T : Set X) : Prop :=
  ∀ E ∈ ℰ, ∃ B : Finset X, ∀ x ∈ T, x ∉ B →
    {y ∈ T | (x, y) ∈ E}.Finite ∧ {y ∈ T | (x, y) ∈ E}.ncard ≤ m

/-- A family `ℐ` of subsets of a group `G` is a *group ideal*. -/
abbrev IsGroupIdeal {G : Type} [Group G] (ℐ : Set (Set G)) : Prop :=
  (⋃₀ ℐ = univ) ∧ (∀ A ∈ ℐ, ∀ B : Set G, B ⊆ A → B ∈ ℐ) ∧
  (∀ A ∈ ℐ, ∀ B ∈ ℐ, A ∪ B ∈ ℐ) ∧
  (∀ A ∈ ℐ, (fun g => g⁻¹) '' A ∈ ℐ) ∧
  ∀ A ∈ ℐ, ∀ B ∈ ℐ, {z : G | ∃ a ∈ A, ∃ b ∈ B, z = a * b} ∈ ℐ

/-- The coarse structure on a group `G` determined by a group ideal `ℐ`. -/
abbrev groupIdealCoarse {G : Type} [Group G] (ℐ : Set (Set G)) : Set (Set (G × G)) :=
  {E : Set (G × G) | ∃ F ∈ ℐ, (1 : G) ∈ F ∧ E ⊆ {p : G × G | ∃ f ∈ F, p.2 = f * p.1}}

/-- A coarse space `(X, ℰ)` is *unbounded* if `X × X ∉ ℰ`. -/
abbrev IsUnboundedCoarse {X : Type} (ℰ : Set (Set (X × X))) : Prop :=
  (univ : Set (X × X)) ∉ ℰ

/-- A directed complete partial order (dcpo): every nonempty directed subset has a supremum. -/
abbrev IsDcpo (P : Type) [PartialOrder P] : Prop :=
  ∀ D : Set P, D.Nonempty → (∀ a ∈ D, ∀ b ∈ D, ∃ c ∈ D, a ≤ c ∧ b ≤ c) →
    ∃ s : P, (∀ a ∈ D, a ≤ s) ∧ ∀ u : P, (∀ a ∈ D, a ≤ u) → s ≤ u

/-- The Scott topology `σ(P)` on a poset `P`. -/
abbrev scottTop (P : Type) [PartialOrder P] : TopologicalSpace P :=
  TopologicalSpace.generateFrom
    {U : Set P | (∀ a ∈ U, ∀ b : P, a ≤ b → b ∈ U) ∧
      ∀ D : Set P, D.Nonempty → (∀ a ∈ D, ∀ b ∈ D, ∃ c ∈ D, a ≤ c ∧ b ≤ c) →
        ∀ s : P, (∀ a ∈ D, a ≤ s) → (∀ u : P, (∀ a ∈ D, a ≤ u) → s ≤ u) →
          s ∈ U → (D ∩ U).Nonempty}

/-- Order isomorphism between the Scott-closed set lattices `C_σ(P)` and `C_σ(Q)`. -/
abbrev AreScottClosedIso (P Q : Type) [PartialOrder P] [PartialOrder Q] : Prop :=
  ∃ e : {F : Set P // @IsClosed P (scottTop P) F} ≃ {F : Set Q // @IsClosed Q (scottTop Q) F},
    ∀ F₁ F₂, F₁.val ⊆ F₂.val ↔ (e F₁).val ⊆ (e F₂).val

/-- Order isomorphism between two partial orders `P` and `Q`. -/
abbrev ArePosetIso (P Q : Type) [PartialOrder P] [PartialOrder Q] : Prop :=
  ∃ e : P ≃ Q, ∀ x y : P, x ≤ y ↔ e x ≤ e y

/-- A dcpo `P` is *`C_σ`-determined* if any dcpo with isomorphic Scott-closed lattice is
order-isomorphic to `P`. -/
abbrev IsCSigmaDetermined (P : Type) [PartialOrder P] : Prop :=
  IsDcpo P ∧ ∀ (Q : Type) [PartialOrder Q], IsDcpo Q → AreScottClosedIso P Q → ArePosetIso P Q

/-- Underlying carrier of Johnstone's non-sober dcpo `J = ℕ × (ℕ ∪ {∞})`. -/
abbrev JohnstoneCarrier : Type := ℕ × Option ℕ

/-- The partial order on Johnstone's dcpo `J` (where `none` denotes `∞`):
`(m, n) ≤ (m', n')` iff either `m = m'` and `n ≤ n'`, or `n' = ∞` and `n ≤ m'`. -/
abbrev johnstoneLe (a b : JohnstoneCarrier) : Prop :=
  match a.2, b.2 with
  | some n, some n' => a.1 = b.1 ∧ n ≤ n'
  | some n, none => a.1 = b.1 ∨ n ≤ b.1
  | none, some _ => False
  | none, none => a.1 = b.1

/-- A filter convergence structure `(X, lim)` (a Kent-free convergence space in `Conv`). -/
abbrev IsConvStruct (X : Type) (lim : Filter X → Set X) : Prop :=
  (∀ x : X, x ∈ lim (pure x)) ∧ ∀ ℱ 𝒢 : Filter X, ℱ ≤ 𝒢 → lim 𝒢 ⊆ lim ℱ

/-- Continuity of `f : X → Y` between two convergence spaces. -/
abbrev IsConvCont {X Y : Type} (limX : Filter X → Set X) (limY : Filter Y → Set Y)
    (f : X → Y) : Prop :=
  ∀ ℱ : Filter X, ∀ x ∈ limX ℱ, f x ∈ limY (Filter.map f ℱ)

/-- The specialization preorder of a convergence space `(X, lim)`. -/
abbrev convSpecLe {X : Type} (lim : Filter X → Set X) (x y : X) : Prop :=
  ∀ ℱ : Filter X, x ∈ lim ℱ → y ∈ lim ℱ

/-- A space `X` is a *`k_ω`-space* if it is determined by a countable compact cover. -/
abbrev IsKOmegaSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ (⋃ n, K n = univ) ∧
    ∀ F : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' F)) → IsClosed F

/-- A space `X` is a *`c_ω`-space* if it is determined by a countable cover of countably compact
subspaces. -/
abbrev IsCOmegaSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ K : ℕ → Set X, (∀ n, CountablyCompactSpace (K n)) ∧ (⋃ n, K n = univ) ∧
    ∀ F : Set X, (∀ n, IsClosed ((Subtype.val : K n → X) ⁻¹' F)) → IsClosed F

/-- A countable family `𝒟` of infinite closed discrete subsets of `X` is a *`vD`-network* at
`x ∈ X`. -/
abbrev IsVDNetworkAt {X : Type} [TopologicalSpace X] (x : X) (𝒟 : Set (Set X)) : Prop :=
  𝒟.Countable ∧ (∀ D ∈ 𝒟, D.Infinite ∧ IsClosed D ∧ IsDiscrete D) ∧
    ∀ U : Set X, IsOpen U → x ∈ U → ∃ D ∈ 𝒟, (D ∩ U).Infinite

/-- A countable family `𝒟` of infinite closed discrete subsets of `X` is a *strict `vD`-network*
at `x ∈ X`. -/
abbrev IsStrictVDNetworkAt {X : Type} [TopologicalSpace X] (x : X) (𝒟 : Set (Set X)) : Prop :=
  𝒟.Countable ∧ (∀ D ∈ 𝒟, D.Infinite ∧ IsClosed D ∧ IsDiscrete D) ∧
    ∀ U : Set X, IsOpen U → x ∈ U → ∃ D ∈ 𝒟, (D \ U).Finite

/-- A countable space `X` is *groomed* (Hrušák–Shibakov, Lemma 27). -/
abbrev IsGroomedSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ D : Set X, Dense D → ∀ x : X,
    (∃ s : ℕ → X, Injective s ∧ (∀ n, s n ∈ D) ∧ Tendsto s atTop (𝓝 x)) ∨
    ∃ 𝒟 : Set (Set X), (∀ A ∈ 𝒟, A ⊆ D) ∧ IsStrictVDNetworkAt x 𝒟

/-- A space `X` is *strongly groomed* if every dense subset contains an infinite convergent
sequence. -/
abbrev IsStronglyGroomedSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ D : Set X, Dense D →
    ∃ (s : ℕ → X) (x : X), Injective s ∧ (∀ n, s n ∈ D) ∧ Tendsto s atTop (𝓝 x)

/-- A space `X` is *remotely sequential* if every non-closed subset contains an infinite sequence
converging to some point of `X`. -/
abbrev IsRemotelySequentialSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, ¬ IsClosed A →
    ∃ (s : ℕ → X) (x : X), Injective s ∧ (∀ n, s n ∈ A) ∧ Tendsto s atTop (𝓝 x)

/-- The sequential coreflection `[τ]` of a topology `τ` on `X`. -/
abbrev seqCoreflectionTop (X : Type) [TopologicalSpace X] : TopologicalSpace X :=
  TopologicalSpace.generateFrom
    {U : Set X | ∀ (s : ℕ → X) (x : X), (∀ n, s n ∉ U) → Tendsto s atTop (𝓝 x) → x ∉ U}

/-- The sequential fan topology `S(ω)` on `Option (ℕ × ℕ)`. -/
abbrev seqFanNatTop : TopologicalSpace (Option (ℕ × ℕ)) :=
  TopologicalSpace.generateFrom
    ({S | ∃ p : ℕ × ℕ, S = {some p}} ∪
     {S | ∃ f : ℕ → ℕ, S = {none} ∪ {x | ∃ i n, f i ≤ n ∧ x = some (i, n)}})

/-- A topology `t` on `ℕ` is *analytic* if `{f : ℕ → Bool | {n | f n = true} is t-open}` is a
continuous image of the Baire space `ℕ → ℕ` (or empty). -/
abbrev IsAnalyticTopNat (t : TopologicalSpace ℕ) : Prop :=
  let E : Set (ℕ → Bool) := {f : ℕ → Bool | @IsOpen ℕ t {n : ℕ | f n = true}}
  E = ∅ ∨ ∃ φ : (ℕ → ℕ) → (ℕ → Bool), Continuous φ ∧ range φ = E

/-- A topology `t` on `ℕ` is *projective* if its pull-back to `ℕ → ℕ` lies in the projective
hierarchy (smallest class containing closed sets and closed under complements and continuous
images under self-maps of `ℕ → ℕ`). -/
abbrev IsProjectiveTopNat (t : TopologicalSpace ℕ) : Prop :=
  let E : Set (ℕ → ℕ) := {f : ℕ → ℕ | @IsOpen ℕ t {n : ℕ | f n = 0}}
  ∀ 𝒞 : Set (Set (ℕ → ℕ)),
    (∀ F : Set (ℕ → ℕ), IsClosed F → F ∈ 𝒞) →
    (∀ A ∈ 𝒞, Aᶜ ∈ 𝒞) →
    (∀ A ∈ 𝒞, ∀ φ : (ℕ → ℕ) → (ℕ → ℕ), Continuous φ → φ '' A ∈ 𝒞) →
    E ∈ 𝒞

/-- The Definable Ideal Axiom of Hrušák and Shibakov. At each point of a countably infinite
projective space, every ideal admits a countable sequence-capturing family or a countable
almost π-network of positive sets. -/
def DefinableIdealAxiom : Prop :=
  ∀ (t : TopologicalSpace ℕ), IsProjectiveTopNat t →
    ∀ I : Set (Set ℕ), ∅ ∈ I →
      (∀ A ∈ I, ∀ B ⊆ A, B ∈ I) →
      (∀ A ∈ I, ∀ B ∈ I, A ∪ B ∈ I) →
      ∀ x : ℕ,
        (∃ S : Set (Set ℕ), S.Countable ∧ S ⊆ I ∧
          ∀ c : ℕ → ℕ, Injective c → Tendsto c atTop (@nhds ℕ t x) →
            ∃ A ∈ S, (range c ∩ A).Infinite) ∨
        (∃ H : Set (Set ℕ), H.Countable ∧ (∀ A ∈ H, A ∉ I) ∧
          ∀ U : Set ℕ, @IsOpen ℕ t U → x ∈ U → ∃ A ∈ H, A \ U ∈ I)

/-- The space `C_p(X, [0, 1])` with the pointwise topology. -/
abbrev CpUnitInterval (X : Type) [TopologicalSpace X] : Type :=
  {f : X → Set.Icc (0 : ℝ) 1 // Continuous f}

/-- The space `C_p^*(X)` of bounded continuous real-valued functions with the pointwise topology. -/
abbrev CpBounded (X : Type) [TopologicalSpace X] : Type :=
  {f : CpSpace X // ∃ M : ℝ, ∀ x : X, |f.val x| ≤ M}

/-- A subset `A ⊆ C_p(X)` is *uniformly dense* in `C_p(X)`. -/
abbrev IsUniformlyDenseInCp {X : Type} [TopologicalSpace X] (A : Set (CpSpace X)) : Prop :=
  ∀ (f : CpSpace X) (ε : ℝ), 0 < ε → ∃ g ∈ A, ∀ x : X, |g.val x - f.val x| < ε

/-- A space `X` is *`ψ`-separable* (Amirdzhanov) if it has a dense subspace of countable
pseudocharacter. -/
abbrev IsPsiSeparable (X : Type) [TopologicalSpace X] : Prop :=
  ∃ D : Set X, Dense D ∧ topPseudocharacter D ≤ ℵ₀

/-- `C_p(X)` is *uniformly `ψ`-separable* if it has a uniformly dense subspace of countable
pseudocharacter. -/
abbrev IsUniformlyPsiSeparable (X : Type) [TopologicalSpace X] : Prop :=
  ∃ D : Set (CpSpace X), IsUniformlyDenseInCp D ∧ topPseudocharacter D ≤ ℵ₀

/-- A space `X` is *functionally countable* if every continuous real-valued function on `X` has
countable range. -/
abbrev IsFunctionallyCountable (X : Type) [TopologicalSpace X] : Prop :=
  ∀ f : C(X, ℝ), (range f).Countable

/-- A subset `S ⊆ X` is *strongly dense* in a family `ℱ` of subsets of `X`. -/
abbrev IsStronglyDenseIn {X : Type} (S : Set X) (ℱ : Set (Set X)) : Prop :=
  ∀ ℱ' ⊆ ℱ, (⋂₀ ℱ').Nonempty → (S ∩ ⋂₀ ℱ').Nonempty

/-- A space `X` is *exponentially separable* (Tkachuk) if every countable family of closed
subsets admits a countable strongly dense subset. -/
abbrev IsExponentiallySeparable (X : Type) [TopologicalSpace X] : Prop :=
  ∀ ℱ : Set (Set X), ℱ.Countable → (∀ F ∈ ℱ, IsClosed F) →
    ∃ A : Set X, A.Countable ∧ IsStronglyDenseIn A ℱ

/-- A space `X` is *weakly exponentially separable* (Tkachuk) if every countable family of closed
subsets admits a countable set whose closure is strongly dense in the family. -/
abbrev IsWeaklyExponentiallySeparable (X : Type) [TopologicalSpace X] : Prop :=
  ∀ ℱ : Set (Set X), ℱ.Countable → (∀ F ∈ ℱ, IsClosed F) →
    ∃ A : Set X, A.Countable ∧ IsStronglyDenseIn (closure A) ℱ

/-- A space `X` has *exponential `ω`-domination* if every subset of cardinality at most `𝔠` lies
in the closure of a countable subset. -/
abbrev HasExpOmegaDomination (X : Type) [TopologicalSpace X] : Prop :=
  ∀ B : Set X, #B ≤ Cardinal.continuum.{0} → ∃ A : Set X, A.Countable ∧ B ⊆ closure A

/-- A space `X` is *exponentially `ω`-cofinal* (characterized by `C_p(X)` having exponential
`ω`-domination, Theorem 4.43). -/
abbrev IsExpOmegaCofinal (X : Type) [TopologicalSpace X] : Prop :=
  HasExpOmegaDomination (CpSpace X)

/-- A space `X` has *exponential `ω`-density* if every family of at most `𝔠` nonempty open sets
is met by a single countable subset. -/
abbrev HasExpOmegaDensity (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) → #𝒰 ≤ Cardinal.continuum.{0} →
    ∃ A : Set X, A.Countable ∧ ∀ U ∈ 𝒰, (A ∩ U).Nonempty

/-- A space `X` is *`ω`-projective* (Tkachuk) if every subset of size at most `𝔠` is mapped
injectively by some continuous map into a second-countable space. -/
abbrev IsOmegaProjective (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, #A ≤ Cardinal.continuum.{0} →
    ∃ (M : Type) (_ : TopologicalSpace M) (f : X → M),
      T35Space M ∧ SecondCountableTopology M ∧ Continuous f ∧ InjOn f A

/-- A Tychonoff space `X` has *countable `i`-weight* (`iw(X) ≤ ℵ₀`) if it condenses onto a
second-countable Tychonoff space. -/
abbrev HasCountableIWeight (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M) (f : X → M),
    T35Space M ∧ SecondCountableTopology M ∧ Continuous f ∧ Bijective f

/-- A space `X` is *discretely selective* if every sequence of nonempty open sets admits a closed
discrete point selection. -/
abbrev IsDiscretelySelective (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
    ∃ x : ℕ → X, (∀ n, x n ∈ U n) ∧ IsClosed (range x) ∧ IsDiscrete (range x)

/-- A space `X` has the *discrete shrinking property* if every sequence of nonempty open sets
contains a discrete sequence of nonempty open subsets. -/
abbrev HasDiscreteShrinkingProp (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ (V n).Nonempty ∧ V n ⊆ U n) ∧ IsDiscreteFamily V

/-- A space `X` has the *disjoint shrinking property* if every sequence of nonempty open sets
contains a pairwise disjoint sequence of nonempty open subsets. -/
abbrev HasDisjointShrinkingProp (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ (V n).Nonempty ∧ V n ⊆ U n) ∧
      Pairwise (fun i j => Disjoint (V i) (V j))

/-- A Hausdorff locally convex real topological vector space. -/
abbrev IsLocallyConvexTVS (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V] : Prop :=
  T2Space V ∧ Continuous (fun p : V × V => p.1 + p.2) ∧ Continuous (fun v : V => -v) ∧
  Continuous (fun p : ℝ × V => p.1 • p.2) ∧
  ∀ U : Set V, IsOpen U → (0 : V) ∈ U →
    ∃ W : Set V, IsOpen W ∧ (0 : V) ∈ W ∧ W ⊆ U ∧
      ∀ x ∈ W, ∀ y ∈ W, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • x + (1 - t) • y ∈ W

/-- The weak topology `L_w` on a real topological vector space `L`, generated by all continuous
linear functionals `L → ℝ`. -/
abbrev weakTopTVS (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V] :
    TopologicalSpace V :=
  TopologicalSpace.generateFrom
    {U : Set V | ∃ φ : V → ℝ, Continuous φ ∧ (∀ x y, φ (x + y) = φ x + φ y) ∧
      (∀ (c : ℝ) x, φ (c • x) = c * φ x) ∧ ∃ W : Set ℝ, IsOpen W ∧ U = φ ⁻¹' W}

/-- Player `P` has a winning strategy in the discrete selection game `CD(X)` (i.e., `X` is
*discretely `g`-selective*). -/
abbrev IsDiscretelyGSelective (X : Type) [TopologicalSpace X] : Prop :=
  ∃ σ : (n : ℕ) → (Fin (n + 1) → {U : Set X // IsOpen U ∧ U.Nonempty}) → X,
    (∀ n h, σ n h ∈ (h (Fin.last n)).val) ∧
    ∀ U : ℕ → {V : Set X // IsOpen V ∧ V.Nonempty},
      let S : Set X := range (fun n => σ n (fun i => U i.val))
      IsClosed S ∧ IsDiscrete S

/-- Player `O` has a winning strategy in the cluster-point game `CL(X, p)`. -/
abbrev HasWinStratOInCL (X : Type) [TopologicalSpace X] (p : X) : Prop :=
  ∃ σ : (n : ℕ) → (Fin n → X) → {U : Set X // IsOpen U ∧ U.Nonempty},
    ∀ x : ℕ → X, (∀ n, x n ∈ (σ n (fun i => x i.val)).val) → p ∈ closure (range x)

/-- A space `X` is *cellular-compact* (Tkachuk–Wilson) if every pairwise disjoint family of
nonempty open sets is met by a single compact subset. -/
abbrev IsCellularCompact (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) → 𝒰.PairwiseDisjoint id →
    ∃ K : Set X, IsCompact K ∧ ∀ U ∈ 𝒰, (K ∩ U).Nonempty

/-- A space `X` is *`ω`-bounded* if every countable subset has compact closure. -/
abbrev IsOmegaBounded (X : Type) [TopologicalSpace X] : Prop :=
  ∀ C : Set X, C.Countable → IsCompact (closure C)

/-- A space `X` is *jointly metrizable on compacta* (JCM) if there is a metric topology on `X`
agreeing with the subspace topology on every compact subset of `X`. -/
abbrev IsJCMSpace (X : Type) [t : TopologicalSpace X] : Prop :=
  ∃ m : TopologicalSpace X, @MetrizableSpace X m ∧
    ∀ K : Set X, @IsCompact X t K →
      @Continuous K X (@instTopologicalSpaceSubtype X (· ∈ K) t) m Subtype.val ∧
      @Continuous K X (@instTopologicalSpaceSubtype X (· ∈ K) m) t Subtype.val

/-- A space `X` has the *Banakh property* if some sequence of closed nowhere dense subsets
swallows every compact subset of `X`. -/
abbrev HasBanakhProp (X : Type) [TopologicalSpace X] : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ IsNowhereDense (F n)) ∧
    ∀ K : Set X, IsCompact K → ∃ n, K ⊆ F n

/-- A space `X` is *cofinally Polish* if every continuous map onto a second-countable Tychonoff
space factors continuously through a Polish space. -/
abbrev IsCofinallyPolish (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (M : Type) [TopologicalSpace M] (f : X → M),
    T35Space M → SecondCountableTopology M → Continuous f → Surjective f →
    ∃ (P : Type) (_ : TopologicalSpace P) (g : X → P) (h : P → M),
      PolishSpace P ∧ Continuous g ∧ Surjective g ∧ Continuous h ∧ Surjective h ∧
      ∀ x : X, h (g x) = f x

/-- A space `Z` is *dominated* by a space `Y` (ordered compact cover indexed by compacta of `Y`). -/
abbrev IsDominatedBy (Z Y : Type) [TopologicalSpace Z] [TopologicalSpace Y] : Prop :=
  ∃ D : {K : Set Y // IsCompact K} → Set Z,
    (∀ K, IsCompact (D K)) ∧ (⋃ K, D K = univ) ∧
    ∀ K L, K.val ⊆ L.val → D K ⊆ D L

/-- A space `Z` is *strongly dominated* by `Y` if the compact cover swallows all compact subsets
of `Z`. -/
abbrev IsStronglyDominatedBy (Z Y : Type) [TopologicalSpace Z] [TopologicalSpace Y] : Prop :=
  ∃ D : {K : Set Y // IsCompact K} → Set Z,
    (∀ K, IsCompact (D K)) ∧ (⋃ K, D K = univ) ∧
    (∀ K L, K.val ⊆ L.val → D K ⊆ D L) ∧
    ∀ F : Set Z, IsCompact F → ∃ K, F ⊆ D K

/-- A space `Z` is *`K`-analytic* if it is an upper semicontinuous compact-valued image of
`ℕ → ℕ`. -/
abbrev IsKAnalytic (Z : Type) [TopologicalSpace Z] : Prop :=
  ∃ F : (ℕ → ℕ) → Set Z, (∀ α, IsCompact (F α)) ∧ (⋃ α, F α = univ) ∧
    ∀ U : Set Z, IsOpen U → IsOpen {α : ℕ → ℕ | F α ⊆ U}

/-- A space `X` is *`κ`-Fréchet–Urysohn* (Arhangel'skii) if every point in the closure of an
open set is the limit of a sequence in that open set. -/
abbrev IsKappaFrechetUrysohn (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (U : Set X) (x : X), IsOpen U → x ∈ closure U →
    ∃ s : ℕ → X, (∀ n, s n ∈ U) ∧ Tendsto s atTop (𝓝 x)

/-- Pointwise uniform continuity between `C_p^*(X)` and `C_p^*(Y)`. -/
abbrev IsCpBoundedUnifCont {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (h : CpBounded X → CpBounded Y) : Prop :=
  ∀ (F : Finset Y) (ε : ℝ), 0 < ε →
    ∃ (E : Finset X) (δ : ℝ), 0 < δ ∧
      ∀ f g : CpBounded X, (∀ x ∈ E, |f.val.val x - g.val.val x| < δ) →
        ∀ y ∈ F, |(h f).val.val y - (h g).val.val y| < ε

/-- Two spaces `X, Y` have uniformly homeomorphic `C_p^*(X)` and `C_p^*(Y)`. -/
abbrev AreCpBoundedUnifHomeo (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∃ h : CpBounded X ≃ CpBounded Y, IsCpBoundedUnifCont h ∧ IsCpBoundedUnifCont h.symm

/-- Two spaces `X, Y` have linearly homeomorphic `C_p^*(X)` and `C_p^*(Y)`. -/
abbrev AreCpBoundedLinHomeo (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∃ h : CpBounded X ≃ₜ CpBounded Y,
    (∀ f g : CpBounded X, ∀ y : Y,
      ∀ hsum : ∃ M : ℝ, ∀ x : X, |f.val.val x + g.val.val x| ≤ M,
      (h ⟨⟨fun x => f.val.val x + g.val.val x, f.val.property.add g.val.property⟩, hsum⟩).val.val y
        = (h f).val.val y + (h g).val.val y) ∧
    (∀ (c : ℝ) (f : CpBounded X) (y : Y),
      ∀ hmul : ∃ M : ℝ, ∀ x : X, |c * f.val.val x| ≤ M,
      (h ⟨⟨fun x => c * f.val.val x,
        (continuous_const : Continuous fun _ : X => c).mul f.val.property⟩, hmul⟩).val.val y
        = c * (h f).val.val y)

/-- A space `X` is *Alexandroff* if arbitrary intersections of open sets are open. -/
abbrev IsAlexandroffSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → IsOpen (⋂₀ 𝒰)

/-- Small inductive dimension at a point `x ∈ X`: `ind_x(X) ≤ k`. -/
abbrev SmallIndAtLe (k : ℕ) (X : Type) [TopologicalSpace X] (x : X) : Prop :=
  ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      (k = 0 ∧ frontier V = ∅ ∨ 0 < k ∧ SmallInductiveDimLe (k - 1) (frontier V))

/-- Large inductive dimension at a closed subset `F ⊆ X`: `Ind_F(X) ≤ k`. -/
abbrev LargeIndAtClosedLe (k : ℕ) (X : Type) [TopologicalSpace X] (F : Set X) : Prop :=
  ∀ U : Set X, IsOpen U → F ⊆ U →
    ∃ V : Set X, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧
      (k = 0 ∧ frontier V = ∅ ∨ 0 < k ∧ LargeInductiveDimLe (k - 1) (frontier V))

/-- Relative covering dimension `dim(Q, X) ≤ k` (Georgiou et al., Def. 5.14). -/
abbrev RelDimLe (k : ℕ) {X : Type} [TopologicalSpace X] (Q : Set X) : Prop :=
  ∀ (r : ℕ) (U : Fin r → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
    ∃ (m : ℕ) (V : Fin m → Set X),
      (∀ j, IsOpen (V j) ∧ ∃ i, Q ∩ V j ⊆ U i) ∧ Q ⊆ ⋃ j, V j ∧
      ∀ x ∈ Q, {j : Fin m | x ∈ V j}.ncard ≤ k + 1

/-- Relative covering dimension `dim*(Q, X) ≤ k` (Georgiou et al., Def. 5.15). -/
abbrev RelDimStarLe (k : ℕ) {X : Type} [TopologicalSpace X] (Q : Set X) : Prop :=
  ∀ (r : ℕ) (U : Fin r → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
    ∃ (m : ℕ) (V : Fin m → Set X),
      (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ Q ⊆ ⋃ j, V j ∧
      ∀ x : X, {j : Fin m | x ∈ V j}.ncard ≤ k + 1

/-- Relative covering dimension `r-dim(Q, X) ≤ k` (Georgiou et al., Def. 5.1). -/
abbrev RelRDimLe (k : ℕ) {X : Type} [TopologicalSpace X] (Q : Set X) : Prop :=
  ∀ (r : ℕ) (U : Fin r → Set X), (∀ i, IsOpen (U i)) → Q ⊆ ⋃ i, U i →
    ∃ (m : ℕ) (V : Fin m → Set X),
      (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ Q ⊆ ⋃ j, V j ∧
      ∀ x : X, {j : Fin m | x ∈ V j}.ncard ≤ k + 1

/-- Quasi covering dimension `dim_q(X) ≤ k` (Georgiou et al., Section 6): every finite open
quasi-cover admits a similar finite open quasi-cover refinement of order `≤ k`. -/
abbrev QuasiCoveringDimLe (k : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (r : ℕ) (U : Fin r → Set X), (∀ i, IsOpen (U i)) → Dense (⋃ i, U i) →
    ∃ (m : ℕ) (V : Fin m → Set X),
      (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (⋃ j, V j = ⋃ i, U i) ∧
      ∀ x : X, {j : Fin m | x ∈ V j}.ncard ≤ k + 1

/-- The *free sequence number* `F(X)`: supremum of cardinalities of free sequences in `X`. -/
noncomputable abbrev freeSeqNumber (X : Type) [TopologicalSpace X] : Cardinal.{0} :=
  sSup {κ : Cardinal.{0} | ∃ (α : Type) (_ : LinearOrder α) (_ : WellFoundedLT α) (f : α → X),
    #α = κ ∧ ∀ β : α, Disjoint (closure (f '' {ξ : α | ξ < β}))
      (closure (f '' {ξ : α | β ≤ ξ}))}

/-- Primality of a natural number `p` (stated directly without extra number-theory imports). -/
abbrev IsPrimeNat (p : ℕ) : Prop :=
  1 < p ∧ ∀ a b : ℕ, p ∣ a * b → p ∣ a ∨ p ∣ b

/-- An abelian group `G` is *minimizable modulo compact* if `G` is algebraically isomorphic to
`H / K` for a minimal abelian Hausdorff group `H` and a compact subgroup `K ≤ H`. -/
abbrev IsMinimizableModuloCompact (G : Type) [CommGroup G] : Prop :=
  ∃ (H : Type) (_ : CommGroup H) (_ : TopologicalSpace H) (K : Subgroup H) (φ : H →* G),
    IsMinimalGroup H ∧ IsCompact (K : Set H) ∧ Surjective φ ∧ ∀ x : H, φ x = 1 ↔ x ∈ K

/-- An abelian group `G` is isomorphic to the Prüfer `p`-group `ℤ(p^∞)`. -/
abbrev IsPruferGroup (p : ℕ) (G : Type) [CommGroup G] : Prop :=
  IsPrimeNat p ∧ (∀ g : G, ∃ k : ℕ, g ^ (p ^ k) = 1) ∧
  (∀ g : G, ∀ n : ℕ, 0 < n → ∃ h : G, h ^ n = g) ∧
  #{g : G | g ^ p = 1} = (p : Cardinal.{0})

/-- The critical power of minimality `κ(G)` of a minimal topological group `G`: `1` if all
powers are minimal, else the least cardinal `κ` for which `G^κ` is not minimal. -/
noncomputable abbrev critPowerMinimality (G : Type) [Group G] [TopologicalSpace G] :
    Cardinal.{0} :=
  sInf ({κ : Cardinal.{0} | ∃ I : Type, #I = κ ∧ ¬ IsMinimalGroup (I → G)} ∪
    {κ : Cardinal.{0} | κ = 1 ∧ ∀ I : Type, IsMinimalGroup (I → G)})

/-- A topological group `G` is *strongly pseudocompact* (Dikranjan–He–Peng) if it contains a
dense countably compact subgroup. -/
abbrev IsStronglyPseudocompactGroup (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
    ∃ H : Subgroup G, Dense (H : Set G) ∧ CountablyCompactSpace (H : Set G)

/-- A Hausdorff topological group `G` is *locally `q*`-minimal* (Dikranjan–Peng, Def. A.4). -/
abbrev IsLocallyQStarMinimalGroup (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
    ∃ V : Set G, V ∈ 𝓝 (1 : G) ∧
      ∀ (H : Type) [Group H] [TopologicalSpace H] (φ : G →* H),
        IsTopologicalGroup H → T2Space H → Continuous φ → Surjective φ →
        φ '' V ∈ 𝓝 (1 : H) → (∀ x : G, φ x = 1 → x ∈ V) → IsOpenMap φ

/-- The `p`-adic group topology `τ_p` on `ℤ` (additive group written multiplicatively via
`Multiplicative ℤ` or directly on `ℤ`). -/
abbrev pAdicIntTop (p : ℕ) : TopologicalSpace ℤ :=
  TopologicalSpace.generateFrom
    {U : Set ℤ | ∃ (x : ℤ) (n : ℕ), U = {y : ℤ | ∃ k : ℤ, y - x = ((p : ℤ) ^ n) * k}}

/-- A space `X` has *weak density at most `τ`* if it has a `π`-base partitioned into at most `τ`
centered families of open sets. -/
abbrev HasWeakDensityLe (X : Type) [TopologicalSpace X] (τ : Cardinal.{0}) : Prop :=
  ∃ (ι : Type) (ℬ : ι → Set (Set X)), #ι ≤ τ ∧
    (∀ i, (∀ U ∈ ℬ i, IsOpen U ∧ U.Nonempty) ∧
      ∀ F : Finset (Set X), (↑F : Set (Set X)) ⊆ ℬ i → (⋂ U ∈ F, U).Nonempty) ∧
    ∀ V : Set X, IsOpen V → V.Nonempty → ∃ i, ∃ U ∈ ℬ i, U ⊆ V

/-- A space `X` is homeomorphic to a subspace of some ordinal (with its order topology). -/
abbrev IsSubspaceOfOrdinal (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (α : Type) (o : LinearOrder α) (_ : WellFoundedLT α) (t : TopologicalSpace α) (e : X → α),
    @OrderTopology α t o.toPreorder ∧ @IsEmbedding X α _ t e

/-- A Tychonoff space `X` is *Čech-complete* if it is a `G_δ` subset of its Stone–Čech
compactification. -/
abbrev IsCechComplete (X : Type) [TopologicalSpace X] : Prop :=
  T35Space X ∧ IsGδ (range (stoneCechUnit : X → StoneCech X))

/-! ### 1. Countable Dense Homogeneity and Hattori Spaces (Chatyrko–Karassev, QAGT 39(2)) -/

/-- Classification of CDH Hattori spaces [qagt-v39n2-p73-chatyrko, Question 2.13, p. 6;
Type A (ZFC)]. Is every countably dense homogeneous Hattori space `H(A)` (`A ⊆ ℝ`) homeomorphic
to one of the seven spaces `ℝ`, `ℙ`, `S`, `ℝ ⊕ S`, `ℝ ⊕ ℙ`, `S ⊕ ℙ`, or `ℝ ⊕ S ⊕ ℙ`? -/
def ChatyrkoKarassevOnlySevenCdhHattoriSpaces : Prop :=
  ∀ A : Set ℝ, @IsCountablyDenseHomogeneous ℝ (hattoriTop A) →
    IsHomeoWith (hattoriTop A) (inferInstance : TopologicalSpace ℝ) ∨
    IsHomeoWith (hattoriTop A) (inferInstance : TopologicalSpace (ℕ → ℕ)) ∨
    IsHomeoWith (hattoriTop A) (inferInstance : TopologicalSpace TopologyByExample.SorgenfreyLine) ∨
    IsHomeoWith (hattoriTop A)
      (inferInstance : TopologicalSpace (ℝ ⊕ TopologyByExample.SorgenfreyLine)) ∨
    IsHomeoWith (hattoriTop A) (inferInstance : TopologicalSpace (ℝ ⊕ (ℕ → ℕ))) ∨
    IsHomeoWith (hattoriTop A)
      (inferInstance : TopologicalSpace (TopologyByExample.SorgenfreyLine ⊕ (ℕ → ℕ))) ∨
    IsHomeoWith (hattoriTop A)
      (inferInstance : TopologicalSpace (ℝ ⊕ TopologyByExample.SorgenfreyLine ⊕ (ℕ → ℕ)))

/-- Conjecture on CDH Hattori spaces with dense uncountable complement
[qagt-v39n2-p73-chatyrko, Conjecture 2.22, p. 9; Type A (ZFC)]. If `A ⊆ ℝ` satisfies `#A = 𝔠`,
`ℵ₀ < #Aᶜ`, `Aᶜ` is dense in `ℝ`, and `H(A)` is CDH, must `H(A)` be homeomorphic to `S ⊕ ℙ`? -/
def ChatyrkoKarassevDenseComplementCdhHattoriIsSum : Prop :=
  ∀ A : Set ℝ, #A = Cardinal.continuum.{0} → ℵ₀ < #((Aᶜ : Set ℝ)) → Dense Aᶜ →
    @IsCountablyDenseHomogeneous ℝ (hattoriTop A) →
    IsHomeoWith (hattoriTop A)
      (inferInstance : TopologicalSpace (TopologyByExample.SorgenfreyLine ⊕ (ℕ → ℕ)))

/-- Uniqueness of the Cantor set among CDH compactifications `K(A)` [qagt-v39n2-p73-chatyrko,
Question 3.5, p. 10; Type A (ZFC)]. Is the Cantor set `ℕ → Bool` the only CDH space of the form
`K(A)` for `A ⊆ ℝ`? -/
def ChatyrkoKarassevOnlyCantorCdhHattoriCompactification : Prop :=
  ∀ A : Set ℝ, @IsCountablyDenseHomogeneous (HattoriCompCarrier A) (hattoriCompTop A) →
    IsHomeoWith (hattoriCompTop A) (inferInstance : TopologicalSpace (ℕ → Bool))

/-- CDH for uncountable powers of `ℝ` below `𝔠` [qagt-v39n2-p73-chatyrko, Question 4.8, p. 12;
Type A (ZFC)]. For every index type `ι` with `ℵ₀ < #ι < 𝔠`, is `ℝ^ι` countably dense
homogeneous? -/
def ChatyrkoKarassevRealPowerBelowContinuumCdh : Prop :=
  ∀ ι : Type, ℵ₀ < #ι → #ι < Cardinal.continuum.{0} →
    IsCountablyDenseHomogeneous (ι → ℝ)

/-- CDH for powers `S^α` of the Sorgenfrey line (`2 ≤ α < 𝔠`, `α ≠ ℵ₀`)
[qagt-v39n2-p73-chatyrko, Question 4.13, p. 13; Type A (ZFC)]. Is `S^ι` countably dense
homogeneous whenever `2 ≤ #ι < 𝔠` and `#ι ≠ ℵ₀` (in particular, for finite powers `S^n`,
`n ≥ 2`)? -/
def ChatyrkoKarassevSorgenfreyPowersBelowContinuumCdh : Prop :=
  ∀ ι : Type, 2 ≤ #ι → #ι < Cardinal.continuum.{0} → #ι ≠ ℵ₀ →
    IsCountablyDenseHomogeneous (ι → TopologyByExample.SorgenfreyLine)

/-- CDH for powers of Hattori spaces `H(A)` with `#A < 𝔠` or Bernstein `A`
[qagt-v39n2-p73-chatyrko, Question 4.13, p. 13; Type A (ZFC)]. If `A ⊆ ℝ` satisfies `#A < 𝔠` or
is a Bernstein set, and `2 ≤ #ι < 𝔠` with `#ι ≠ ℵ₀`, is `H(A)^ι` countably dense homogeneous? -/
def ChatyrkoKarassevSmallOrBernsteinHattoriPowersCdh : Prop :=
  ∀ (A : Set ℝ) (ι X : Type) [t : TopologicalSpace X],
    IsHomeoWith (hattoriTop A) t →
    (#A < Cardinal.continuum.{0} ∨ IsBernsteinSetReal A) →
    2 ≤ #ι → #ι < Cardinal.continuum.{0} → #ι ≠ ℵ₀ →
    IsCountablyDenseHomogeneous (ι → X)

/-- CDH for powers of Hattori spaces with dense complement of intermediate size
[qagt-v39n2-p73-chatyrko, Question 4.14, p. 13; Type A (ZFC)]. If `A ⊆ ℝ` has `Aᶜ` dense in `ℝ`
and `ℵ₀ < #Aᶜ < 𝔠`, is `H(A)^ι` CDH for every `2 ≤ #ι < 𝔠`? -/
def ChatyrkoKarassevIntermediateDenseComplementHattoriPowersCdh : Prop :=
  ∀ (A : Set ℝ) (ι X : Type) [t : TopologicalSpace X],
    IsHomeoWith (hattoriTop A) t → Dense Aᶜ → ℵ₀ < #((Aᶜ : Set ℝ)) →
    #((Aᶜ : Set ℝ)) < Cardinal.continuum.{0} → 2 ≤ #ι → #ι < Cardinal.continuum.{0} →
    IsCountablyDenseHomogeneous (ι → X)

/-- CDH for uncountable powers of the irrationals below `𝔠` [qagt-v39n2-p73-chatyrko,
Question 4.15, p. 13; Type A (ZFC)]. For every `ι` with `ℵ₀ < #ι < 𝔠`, is `(ℕ → ℕ)^ι` CDH? -/
def ChatyrkoKarassevIrrationalsPowerBelowContinuumCdh : Prop :=
  ∀ ι : Type, ℵ₀ < #ι → #ι < Cardinal.continuum.{0} →
    IsCountablyDenseHomogeneous (ι → (ℕ → ℕ))

/-- CDH for infinite powers of `S ⊕ ℙ` below `𝔠` [qagt-v39n2-p73-chatyrko, Question 4.17,
p. 13; Type A (ZFC)]. For every `ι` with `ℵ₀ ≤ #ι < 𝔠`, is `(S ⊕ ℙ)^ι` countably dense
homogeneous? -/
def ChatyrkoKarassevSorgenfreyPlusIrrationalsPowerCdh : Prop :=
  ∀ ι : Type, ℵ₀ ≤ #ι → #ι < Cardinal.continuum.{0} →
    IsCountablyDenseHomogeneous (ι → (TopologyByExample.SorgenfreyLine ⊕ (ℕ → ℕ)))

/-- CDH for uncountable powers of the Alexandroff double arrow below `𝔠`
[qagt-v39n2-p73-chatyrko, Question 4.20, p. 14; Type A (ZFC)]. For every `ι` with
`ℵ₀ < #ι < 𝔠`, is `DoubleArrow^ι` countably dense homogeneous? -/
def ChatyrkoKarassevDoubleArrowPowerBelowContinuumCdh : Prop :=
  ∀ ι : Type, ℵ₀ < #ι → #ι < Cardinal.continuum.{0} →
    IsCountablyDenseHomogeneous (ι → TopologyByExample.DoubleArrow)

/-- CDH for infinite powers of `DoubleArrow ⊕ Cantor` below `𝔠` [qagt-v39n2-p73-chatyrko,
Question 4.22, p. 14; Type A (ZFC)]. For every `ι` with `ℵ₀ ≤ #ι < 𝔠`, is
`(DoubleArrow ⊕ 2^ℕ)^ι` countably dense homogeneous? -/
def ChatyrkoKarassevDoubleArrowPlusCantorPowerCdh : Prop :=
  ∀ ι : Type, ℵ₀ ≤ #ι → #ι < Cardinal.continuum.{0} →
    IsCountablyDenseHomogeneous (ι → (TopologyByExample.DoubleArrow ⊕ (ℕ → Bool)))

/-! ### 2. Questions Concerning `θ`-Open Sets (Ganster–Jafari, QAGT 39(2)) -/

/-- Existence of a space whose `θ`-topology is `T₀` but not `T₁` [qagt-v39n2-p89-ganster,
Question 2.2, p. 2; Type A (ZFC)]. Does there exist a topological space `(X, τ)` such that
`(X, τ_θ)` is `T₀` yet fails to be `T₁`? -/
def GansterJafariThetaTopologyT0NotT1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    @T0Space X (thetaTop X) ∧ ¬ @T1Space X (thetaTop X)

/-- Does constancy of all `θ`-irresolute maps into `θ`-`T₂` spaces force `θ`-compactness?
[qagt-v39n2-p89-ganster, Question 3.6, p. 4; Type A (ZFC)]. If every `θ`-irresolute map from `X`
into any `θ`-`T₂` space `Y` is constant, must `X` be `θ`-compact? -/
def GansterJafariConstantThetaIrresoluteImpliesThetaCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    (∀ (Y : Type) [TopologicalSpace Y] (f : X → Y),
      @T2Space Y (thetaTop Y) → IsThetaIrresolute f → ∀ x₁ x₂ : X, f x₁ = f x₂) →
    IsThetaCompact X

/-- Characterization of firm `θ`-continuity into `θ`-regular `θ`-`T₁` spaces
[qagt-v39n2-p89-ganster, Question 3.7, p. 4; Type A (ZFC)]. For every space `X`, every space `Y`
whose `θ`-topology is regular and `T₁`, and every `f : X → Y`, is `f` firmly `θ`-continuous if
and only if `f` is `θ`-irresolute and `thetaClosure (range f)` is `θ`-compact as a subspace? -/
def GansterJafariFirmlyThetaContCharacterization : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    @RegularSpace Y (thetaTop Y) → @T1Space Y (thetaTop Y) →
    (IsFirmlyThetaCont f ↔
      IsThetaIrresolute f ∧ @IsCompact Y (thetaTop Y) (thetaClosure (range f)))

/-- Multifunction maximality characterization of `θ`-compactness [qagt-v39n2-p89-ganster,
Question 6.4, p. 7; Type A (ZFC)]. Is a space `X` `θ`-compact if and only if every upper
`θ`-continuous multifunction from `X` into nonempty subsets of a `T₁`-space attains a maximal
value under set inclusion? -/
def GansterJafariThetaCompactViaUpperThetaContMultifunction : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X →
    (IsThetaCompact X ↔
      ∀ (Y : Type) [TopologicalSpace Y] (F : X → Set Y),
        T1Space Y → (∀ x, (F x).Nonempty) → IsUpperThetaContMulti F →
        ∃ x₀ : X, ∀ x : X, F x₀ ⊆ F x → F x = F x₀)

/-! ### 3. Minimal Character of Non-Fréchet Sequential Spaces (Bella, QAGT 39(2)) -/

/-- Least character of a compact Hausdorff sequential non-Fréchet space [qagt-v39n2-p99-bella,
Question 8 (character), p. 4; Type A (ZFC)]. Is the almost disjointness number `𝔞` equal to the
least character of a compact Hausdorff sequential space that is not Fréchet–Urysohn? -/
def BellaLeastCharCompactSequentialNonFrechetEqA : Prop :=
  sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ¬ FrechetUrysohnSpace X ∧
    topCharacter X = κ} = CardinalCharacteristics.almostDisjointNumber

/-- Least weight of a compact Hausdorff sequential non-Fréchet space [qagt-v39n2-p99-bella,
Question 8 (weight), p. 4; Type A (ZFC)]. Is the almost disjointness number `𝔞` equal to the
least weight of a compact Hausdorff sequential space that is not Fréchet–Urysohn? -/
def BellaLeastWeightCompactSequentialNonFrechetEqA : Prop :=
  sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ¬ FrechetUrysohnSpace X ∧
    topWeight X = κ} = CardinalCharacteristics.almostDisjointNumber

/-- Least character of a regular sequential non-Fréchet space [qagt-v39n2-p99-bella,
Question 9, p. 4; Type A (ZFC)]. Is the bounding number `𝔟` equal to the least character of a
regular `T₁` sequential space that is not Fréchet–Urysohn? -/
def BellaLeastCharSequentialNonFrechetEqB : Prop :=
  sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ SequentialSpace X ∧ ¬ FrechetUrysohnSpace X ∧
    topCharacter X = κ} = boundingNumber

/-! ### 4. Dimension `Dind`, `Ind_m`, and `Ind` (Chatyrko, QAGT 40(1)) -/

/-- Normal `T₁`-space with `Ind(X) < Dind(X)` [qagt-v40n1-p1-chatyrko, Question 1.1, p. 2;
Type A (ZFC)]. Does there exist a normal `T₁`-space `X` and `n : ℕ` with `Ind(X) ≤ n` yet
`¬ (Dind(X) ≤ n)`? -/
def ChatyrkoNormalT1SpaceLargeIndLtDind : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    NormalSpace X ∧ T1Space X ∧ LargeInductiveDimLe n X ∧ ¬ DindLe n X

/-- Strict jump in the `Ind_m` dimension hierarchy on `T₀`-spaces [qagt-v40n1-p1-chatyrko,
Question 2.5(a), p. 3; Type A (ZFC)]. Do there exist a `T₀`-space `X`, `m ≥ 2`, and `n : ℕ`
such that `Ind_m(X) ≤ n` yet `¬ (Ind_{m+1}(X) ≤ n)`? -/
def ChatyrkoT0SpaceStrictIndMHierarchy : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (m n : ℕ),
    T0Space X ∧ 2 ≤ m ∧ IndMLe m n X ∧ ¬ IndMLe (m + 1) n X

/-- `T₀`-space with `Ind_m(X) < Dind(X)` for every `m ≥ 2` [qagt-v40n1-p1-chatyrko,
Question 2.5(b), p. 3; Type A (ZFC)]. Does there exist a `T₀`-space `X` such that for every
`m ≥ 2` there is `n : ℕ` with `Ind_m(X) ≤ n` and `¬ (Dind(X) ≤ n)`? -/
def ChatyrkoT0SpaceAllIndMLtDind : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T0Space X ∧ ∀ m : ℕ, 2 ≤ m → ∃ n : ℕ, IndMLe m n X ∧ ¬ DindLe n X

/-- Comparison `Ind_m(X) ≤ Ind(X)` for `m > 2` on `T₀`-spaces [qagt-v40n1-p1-chatyrko,
Question 2.7(a), p. 3; Type A (ZFC)]. For some `m > 2`, does `Ind(X) ≤ n` imply `Ind_m(X) ≤ n`
for every `T₀`-space `X` and every `n : ℕ`? -/
def ChatyrkoT0SpaceIndMLeLargeInd : Prop :=
  ∃ m : ℕ, 2 < m ∧ ∀ (X : Type) [TopologicalSpace X] (n : ℕ),
    T0Space X → LargeInductiveDimLe n X → IndMLe m n X

/-- `T₁`-space with `Dind(X) < Ind(X)` [qagt-v40n1-p1-chatyrko, Question 2.20 (`T₁`), p. 5;
Type A (ZFC)]. Does there exist a `T₁`-space `X` with `Dind(X) ≤ n` and `¬ (Ind(X) ≤ n)` for
some `n : ℕ`? -/
def ChatyrkoT1SpaceDindLtLargeInd : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    T1Space X ∧ DindLe n X ∧ ¬ LargeInductiveDimLe n X

/-- Regular `T₁`-space with `Dind(X) < Ind(X)` [qagt-v40n1-p1-chatyrko, Question 2.20 (`T₃`),
p. 5; Type A (ZFC)]. Does there exist a regular `T₁`-space `X` with `Dind(X) ≤ n` and
`¬ (Ind(X) ≤ n)` for some `n : ℕ`? -/
def ChatyrkoRegularT1SpaceDindLtLargeInd : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    RegularSpace X ∧ T1Space X ∧ DindLe n X ∧ ¬ LargeInductiveDimLe n X

/-- Improving the Chatyrko–Pasynkov bound `Dind(X) ≤ p(Ind(X))` at `Ind = 2`
[qagt-v40n1-p1-chatyrko, Question 2.25, p. 5; Type A (ZFC)]. Does every normal `T₁`-space with
`Ind(X) ≤ 2` satisfy `Dind(X) ≤ 3` (improving the known upper bound `p(2) = 4`)? -/
def ChatyrkoImproveNormalDindBoundByLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    LargeInductiveDimLe 2 X → DindLe 3 X

/-- Improving the Chatyrko–Pasynkov product bound `Dind(X × Y) ≤ q(Dind X, Dind Y)` at `(2, 2)`
[qagt-v40n1-p1-chatyrko, Question 4.2, p. 7; Type A (ZFC)]. Do all compact Hausdorff spaces
`X, Y` with `Dind(X) ≤ 2` and `Dind(Y) ≤ 2` satisfy `Dind(X × Y) ≤ 6` (improving `q(2, 2) = 7`)? -/
def ChatyrkoImproveCompactProductDindBound : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    DindLe 2 X → DindLe 2 Y → DindLe 6 (X × Y)

/-! ### 5. Conjugacy Classes in `Aut(ℕ*)` (Hart–van Mill, QAGT 40(1)) -/

/-- Conjugacy of `π_{2ℕ}^*` and `π_{3ℕ}^*` in `Aut(ℕ*)` under CH [qagt-v40n1-p11-hart,
Question 2, p. 5; Type C (Consistency)]. Assuming CH, if `π₁, π₂ ∈ S_ℕ` have exact cycle-length
sets `{2n | n ≥ 1}` and `{3n | n ≥ 1}`, are their induced autohomeomorphisms of `ℕ*` conjugate in
`Aut(ℕ*)`? The source asks this under CH; the statement here drops that hypothesis, so a proof from
it shows the statement consistent. -/
def HartVanMillEvenAndTripleCyclePermsConjugateCh : Prop :=
  ∀ (π₁ π₂ : Equiv.Perm ℕ) (h₁ h₂ : BetaNatRemainder ≃ₜ BetaNatRemainder),
    HasExactCycleSpectrum π₁ {k : ℕ | ∃ n : ℕ, 0 < n ∧ k = 2 * n} →
    HasExactCycleSpectrum π₂ {k : ℕ | ∃ n : ℕ, 0 < n ∧ k = 3 * n} →
    IsInducedByPerm π₁ h₁ → IsInducedByPerm π₂ h₂ →
    ∃ g : BetaNatRemainder ≃ₜ BetaNatRemainder, g.symm.trans (h₁.trans g) = h₂

/-- Conjugacy of `π_{2ℕ}^*` and `π_{3ℕ}^*` in `Aut(ℕ*)` under CH [qagt-v40n1-p11-hart, Question 2,
p. 5; Type B (Conditional)]. Assuming CH, if `π₁, π₂ ∈ S_ℕ` have exact cycle-length sets `{2n | n ≥
1}` and `{3n | n ≥ 1}`, are their induced autohomeomorphisms of `ℕ*` conjugate in `Aut(ℕ*)`? This is
the question as the source poses it, under CH; TBE-OP-1745 states the conclusion alone. It is a
model question: a model of CH in which the conclusion fails answers it. -/
def HartVanMillEvenAndTripleCyclePermsConjugateChConditional : Prop :=
  Cardinal.continuum.{0} = ℵ₁ →
    HartVanMillEvenAndTripleCyclePermsConjugateCh

/-- Conjugacy of finite-order autohomeomorphisms of `ℕ*` with the same fixed-point set under CH
[qagt-v40n1-p11-hart, Question 4, p. 6; Type C (Consistency)]. Assuming CH, if `h, g ∈ Aut(ℕ*)`
have the same finite order `n ≥ 1` and the same fixed-point set, must `h` and `g` be conjugate in
`Aut(ℕ*)`? The source asks this under CH; the statement here drops that hypothesis, so a proof from
it shows the statement consistent. -/
def HartVanMillSameFixedSetFiniteOrderConjugateCh : Prop :=
  ∀ (n : ℕ) (h g : BetaNatRemainder ≃ₜ BetaNatRemainder),
    HasExactOrderHomeo n h → HasExactOrderHomeo n g →
    {p : BetaNatRemainder | h p = p} = {p : BetaNatRemainder | g p = p} →
    ∃ k : BetaNatRemainder ≃ₜ BetaNatRemainder, k.symm.trans (h.trans k) = g

/-- Conjugacy of finite-order autohomeomorphisms of `ℕ*` with the same fixed-point set under CH
[qagt-v40n1-p11-hart, Question 4, p. 6; Type B (Conditional)]. Assuming CH, if `h, g ∈ Aut(ℕ*)` have
the same finite order `n ≥ 1` and the same fixed-point set, must `h` and `g` be conjugate in
`Aut(ℕ*)`? This is the question as the source poses it, under CH; TBE-OP-0989 states the conclusion
alone. It is a model question: a model of CH in which the conclusion fails answers it. -/
def HartVanMillSameFixedSetFiniteOrderConjugateChConditional : Prop :=
  Cardinal.continuum.{0} = ℵ₁ →
    HartVanMillSameFixedSetFiniteOrderConjugateCh

/-! ### 6. Groupwise Embedded Subspaces of Tychonoff Cubes (Arhangel'skii–van Mill, QAGT 40(2)) -/

/-- Covering `I^τ` by fewer than `2^τ` subspaces homeomorphic to topological groups
[qagt-v40n2-p107-arhangel-skii, Question 4.1, p. 5; Type A (ZFC)]. For every uncountable index
type `τ`, can `I^τ` be covered by fewer than `2^#τ` subspaces each homeomorphic to a topological
group? -/
def ArhangelskiiVanMillTychonoffCubeGroupCoverCard : Prop :=
  ∀ (τ : Type) (𝒜 : Set (Set (τ → Set.Icc (0 : ℝ) 1))),
    ℵ₀ < #τ → #𝒜 < (2 : Cardinal.{0}) ^ #τ → ⋃₀ 𝒜 = univ →
    ∃ A ∈ 𝒜, ¬ ∃ (_ : Group A), IsTopologicalGroup A

/-- Proper closed subspaces of the Hilbert cube are groupwise embedded
[qagt-v40n2-p107-arhangel-skii, Question 4.2, p. 5; Type A (ZFC)]. Is every proper closed
subspace `X` of the Hilbert cube `[0, 1]^ℕ` groupwise embedded in `[0, 1]^ℕ`? -/
def ArhangelskiiVanMillHilbertCubeProperClosedGroupwise : Prop :=
  ∀ X : Set (ℕ → Set.Icc (0 : ℝ) 1), IsClosed X → X ≠ univ → IsGroupwiseEmbedded X

/-- Topological group subspace of the Hilbert cube not contained in any copy of `ℝ^ℕ`
[qagt-v40n2-p107-arhangel-skii, Question 4.3 (`τ = ω`), p. 5; Type A (ZFC)]. Does there exist a
subspace `X ⊆ [0, 1]^ℕ` homeomorphic to a topological group that is not contained in any subspace
`Y ⊆ [0, 1]^ℕ` homeomorphic to `ℝ^ℕ`? -/
def ArhangelskiiVanMillHilbertCubeGroupNotInRealOmega : Prop :=
  ∃ X : Set (ℕ → Set.Icc (0 : ℝ) 1),
    (∃ (_ : Group X), IsTopologicalGroup X) ∧
    ¬ ∃ Y : Set (ℕ → Set.Icc (0 : ℝ) 1), X ⊆ Y ∧ Nonempty (Y ≃ₜ (ℕ → ℝ))

/-- Topological group subspace of `I^τ` not contained in any copy of `ℝ^τ`
[qagt-v40n2-p107-arhangel-skii, Question 4.3 (general `τ`), p. 5; Type A (ZFC)]. For every
infinite index type `τ`, does there exist a subspace `X ⊆ I^τ` homeomorphic to a topological
group that is not contained in any subspace `Y ⊆ I^τ` homeomorphic to `ℝ^τ`? -/
def ArhangelskiiVanMillTychonoffCubeGroupNotInRealPower : Prop :=
  ∀ τ : Type, Infinite τ →
    ∃ X : Set (τ → Set.Icc (0 : ℝ) 1),
      (∃ (_ : Group X), IsTopologicalGroup X) ∧
      ¬ ∃ Y : Set (τ → Set.Icc (0 : ℝ) 1), X ⊆ Y ∧ Nonempty (Y ≃ₜ (τ → ℝ))

/-- Finite union of compact groupwise embedded subspaces of `I^τ`
[qagt-v40n2-p107-arhangel-skii, Question 4.4, p. 5; Type A (ZFC)]. For every infinite `τ`, if
`X, Y ⊆ I^τ` are compact groupwise embedded subspaces, must `X ∪ Y` be groupwise embedded in
`I^τ`? -/
def ArhangelskiiVanMillGroupwiseEmbeddedUnion : Prop :=
  ∀ (τ : Type) (X Y : Set (τ → Set.Icc (0 : ℝ) 1)),
    Infinite τ → IsCompact X → IsCompact Y →
    IsGroupwiseEmbedded X → IsGroupwiseEmbedded Y → IsGroupwiseEmbedded (X ∪ Y)

/-- Characterization of compact groupwise embedded subspaces of `I^τ` (`τ > ω`) as `Z_τ`-sets
[qagt-v40n2-p107-arhangel-skii, Question 4.5, p. 5; Type A (ZFC)]. For uncountable `τ` and
compact `X ⊆ I^τ`, is `X` groupwise embedded in `I^τ` if and only if `X` is a `Z_τ`-set in
`I^τ`? -/
def ArhangelskiiVanMillCompactGroupwiseIffZTauSet : Prop :=
  ∀ (τ : Type) (X : Set (τ → Set.Icc (0 : ℝ) 1)),
    ℵ₀ < #τ → IsCompact X → (IsGroupwiseEmbedded X ↔ IsZTauSetInCube X)

/-- Equivalence of weak groupwise embedding and groupwise embedding for compacta in `I^τ`
[qagt-v40n2-p107-arhangel-skii, Question 4.6, p. 5; Type A (ZFC)]. For uncountable `τ`, is every
compact weakly groupwise embedded subspace of `I^τ` groupwise embedded in `I^τ`? -/
def ArhangelskiiVanMillWeaklyGroupwiseImpliesGroupwise : Prop :=
  ∀ (τ : Type) (X : Set (τ → Set.Icc (0 : ℝ) 1)),
    ℵ₀ < #τ → IsCompact X → IsWeaklyGroupwiseEmbedded X → IsGroupwiseEmbedded X

/-! ### 7. Set-Theoretical Problems in Asymptology (Banakh–Protasov, QAGT 40(2)) -/

/-- Strict inequalities `max{𝔟, 𝔰, cov(𝒩)} < ∆ < Σ < non(ℳ)` [qagt-v40n2-p67-banakh,
Problem 2.3, p. 6; Type C (Consistency)]. Is it consistent with ZFC that
`max(𝔟, max(𝔰, cov(𝒩))) < ∆ < Σ < non(ℳ)`? -/
def BanakhProtasovStrictInequalitiesDeltaSigma : Prop :=
  max boundingNumber (max splittingNumber covNullCardinal) < deltaCoarseCard ∧
  deltaCoarseCard < sigmaCoarseCard ∧ sigmaCoarseCard < nonMeagre

/-- Strict inequalities `cov(ℳ) < Σ̂ < ∆̂ ≤ min{𝔡, 𝔯, non(𝒩)}` [qagt-v40n2-p67-banakh,
Problem 2.5, p. 6; Type C (Consistency)]. Is it consistent with ZFC that
`cov(ℳ) < Σ̂ < ∆̂ ≤ min(𝔡, min(𝔯, non(𝒩)))`? -/
def BanakhProtasovStrictInequalitiesDualSigmaHatDeltaHat : Prop :=
  covMeagre < sigmaHatCoarseCard ∧ sigmaHatCoarseCard < deltaHatCoarseCard ∧
  deltaHatCoarseCard ≤ min dominatingNumber (min CardinalCharacteristics.reapingNumber
    nonNullCardinal)

/-- Existence of an inseparated cellular finitary coarse structure on `ℕ` in ZFC
[qagt-v40n2-p67-banakh, Problem 2.7, p. 7; Type A (ZFC)]. Does there exist in ZFC an inseparated
cellular finitary coarse structure on `ℕ`? -/
def BanakhProtasovInseparatedCellularFinitaryCoarseZfc : Prop :=
  ∃ ℰ : Set (Set (ℕ × ℕ)),
    IsFinitaryCoarseNat ℰ ∧ IsCellularCoarseNat ℰ ∧ IsInseparatedCoarseNat ℰ

/-- Consistency of `∆^∘_{<ω} < 𝔠` [qagt-v40n2-p67-banakh, Problem 2.8, p. 8;
Type C (Consistency)]. Is it consistent with ZFC that `∆^∘_{<ω} < 𝔠`? -/
def BanakhProtasovDeltaCircStrictlyBelowContinuum : Prop :=
  deltaCircCoarseCard < Cardinal.continuum.{0}

/-- Smallest weight of an indiscrete cellular locally finite coarse structure on `ℕ`
[qagt-v40n2-p67-banakh, Problem 2.10, p. 8; Type A (ZFC)]. Is `𝔟` equal to the smallest weight
of an indiscrete cellular locally finite coarse structure on `ℕ`? -/
def BanakhProtasovIndiscreteCellularLocFinWeightEqB : Prop :=
  sInf {κ : Cardinal.{0} | ∃ ℰ : Set (Set (ℕ × ℕ)),
    IsCoarseStructureOn ℕ ℰ ∧ (∀ E ∈ ℰ, IsLocallyFiniteEntourage E) ∧
    IsCellularCoarseNat ℰ ∧ IsIndiscreteCoarseNat ℰ ∧ coarseWeightNat ℰ = κ} = boundingNumber

/-- ZFC existence of distinct `δ`-equivalent finitary coarse structures on `ℕ`
[qagt-v40n2-p67-banakh, Problem 2.11 & Remark 2.12, p. 8; Type A (ZFC)]. Do there exist in ZFC
two distinct `δ`-equivalent finitary coarse structures on `ℕ`? -/
def BanakhProtasovDistinctDeltaEquivFinitaryCoarseZfc : Prop :=
  ∃ ℰ₁ ℰ₂ : Set (Set (ℕ × ℕ)),
    IsFinitaryCoarseNat ℰ₁ ∧ IsFinitaryCoarseNat ℰ₂ ∧
    AreDeltaEquivCoarseNat ℰ₁ ℰ₂ ∧ ℰ₁ ≠ ℰ₂

/-- `δ`-equivalence preserves metrizability for finitary coarse structures on `ℕ`
[qagt-v40n2-p67-banakh, Problem 2.14, p. 8; Type A (ZFC)]. If `ℰ` and `ℰ'` are `δ`-equivalent
finitary coarse structures on `ℕ` and `ℰ'` is metrizable, must `ℰ` be metrizable? -/
def BanakhProtasovDeltaEquivPreservesMetrizability : Prop :=
  ∀ ℰ ℰ' : Set (Set (ℕ × ℕ)),
    IsFinitaryCoarseNat ℰ → IsFinitaryCoarseNat ℰ' →
    AreDeltaEquivCoarseNat ℰ ℰ' → IsMetrizableCoarseNat ℰ' → IsMetrizableCoarseNat ℰ

/-- ZFC inequality `↓↑(ℰ^•_{<ω}) ≤ Σ̂` [qagt-v40n2-p67-banakh, Problem 2.16, p. 9;
Type A (ZFC)]. Does `↓↑(ℰ^•_{<ω}) ≤ Σ̂` hold in ZFC? -/
def BanakhProtasovDownUpCellLeSigmaHat : Prop :=
  downUpCellCard ≤ sigmaHatCoarseCard

/-- Consistency of `Σ < ↑↓(ℰ^•_{<ω})` [qagt-v40n2-p67-banakh, Problem 2.17(1), p. 9;
Type C (Consistency)]. Is the strict inequality `Σ < ↑↓(ℰ^•_{<ω})` consistent with ZFC? -/
def BanakhProtasovSigmaLtUpDownCell : Prop :=
  sigmaCoarseCard < upDownCellCard

/-- Consistency of `↑↓(ℰ^•_{<ω}) < non(ℳ)` [qagt-v40n2-p67-banakh, Problem 2.17(2), p. 9;
Type C (Consistency)]. Is the strict inequality `↑↓(ℰ^•_{<ω}) < non(ℳ)` consistent with ZFC? -/
def BanakhProtasovUpDownCellLtNonMeagre : Prop :=
  upDownCellCard < nonMeagre

/-- Consistency of `cov(ℳ) < ↓↑(ℰ^•_{<ω})` [qagt-v40n2-p67-banakh, Problem 2.17(3), p. 9;
Type C (Consistency)]. Is the strict inequality `cov(ℳ) < ↓↑(ℰ^•_{<ω})` consistent with ZFC? -/
def BanakhProtasovCovMeagreLtDownUpCell : Prop :=
  covMeagre < downUpCellCard

/-- Consistency of `↓↑(ℰ^•_{<ω}) < Σ̂` [qagt-v40n2-p67-banakh, Problem 2.17(4), p. 9;
Type C (Consistency)]. Is the strict inequality `↓↑(ℰ^•_{<ω}) < Σ̂` consistent with ZFC? -/
def BanakhProtasovDownUpCellLtSigmaHatStrict : Prop :=
  downUpCellCard < sigmaHatCoarseCard

/-- Compacta of weight `≤ ℵ₁` as Higson coronas of finitary coarse structures on `ℕ`
[qagt-v40n2-p67-banakh, Problem 3.2, p. 10; Type A (ZFC)]. Is every nonempty compact Hausdorff
space of weight at most `ℵ₁` homeomorphic to the Higson corona of some finitary coarse structure
on `ℕ`? -/
def BanakhProtasovCompactWeightAlephOneHigsonCorona : Prop :=
  ∀ (K : Type) [TopologicalSpace K], Nonempty K → CompactSpace K → T2Space K →
    topWeight K ≤ ℵ₁ →
    ∃ (ℰ : Set (Set (ℕ × ℕ))) (q : BetaNatRemainder → K),
      IsFinitaryCoarseNat ℰ ∧ IsHigsonCoronaMap ℰ K q

/-- Compact metrizable spaces as Higson coronas of cellular finitary coarse structures on `ℕ`
[qagt-v40n2-p67-banakh, Problem 3.3, p. 10; Type A (ZFC)]. Is every nonempty compact metrizable
space homeomorphic to the Higson corona of some cellular finitary coarse structure on `ℕ`? -/
def BanakhProtasovCompactMetrizableCellularHigsonCorona : Prop :=
  ∀ (K : Type) [TopologicalSpace K], Nonempty K → CompactSpace K → MetrizableSpace K →
    ∃ (ℰ : Set (Set (ℕ × ℕ))) (q : BetaNatRemainder → K),
      IsFinitaryCoarseNat ℰ ∧ IsCellularCoarseNat ℰ ∧ IsHigsonCoronaMap ℰ K q

/-- Rigidity of metrizable finitary coarse structures from homeomorphic Higson coronas (under PFA)
[qagt-v40n2-p67-banakh, Problem 3.7(1), p. 11; Type C (Consistency)]. Is it consistent (in
particular, does PFA imply) that two metrizable finitary coarse structures on `ℕ` with
homeomorphic Higson coronas must be coarsely equivalent? -/
def BanakhProtasovHomeoHigsonCoronasCoarseEquivConsistent : Prop :=
  ∀ (ℰ₁ ℰ₂ : Set (Set (ℕ × ℕ))) (K₁ K₂ : Type) [TopologicalSpace K₁] [TopologicalSpace K₂]
    (q₁ : BetaNatRemainder → K₁) (q₂ : BetaNatRemainder → K₂),
    IsFinitaryCoarseNat ℰ₁ → IsMetrizableCoarseNat ℰ₁ →
    IsFinitaryCoarseNat ℰ₂ → IsMetrizableCoarseNat ℰ₂ →
    IsHigsonCoronaMap ℰ₁ K₁ q₁ → IsHigsonCoronaMap ℰ₂ K₂ q₂ →
    Nonempty (K₁ ≃ₜ K₂) → AreCoarselyEquivNat ℰ₁ ℰ₂

/-- Induction of Higson corona homeomorphisms by coarse equivalences (under PFA)
[qagt-v40n2-p67-banakh, Problem 3.7(2), p. 11; Type C (Consistency)]. Is it consistent (in
particular, does PFA imply) that every homeomorphism between Higson coronas of metrizable
finitary coarse structures on `ℕ` is induced by a coarse equivalence? -/
def BanakhProtasovHigsonCoronaHomeoInducedByCoarseEquiv : Prop :=
  ∀ (ℰ₁ ℰ₂ : Set (Set (ℕ × ℕ))) (K₁ K₂ : Type) [TopologicalSpace K₁] [TopologicalSpace K₂]
    (q₁ : BetaNatRemainder → K₁) (q₂ : BetaNatRemainder → K₂) (h : K₁ ≃ₜ K₂),
    IsFinitaryCoarseNat ℰ₁ → IsMetrizableCoarseNat ℰ₁ →
    IsFinitaryCoarseNat ℰ₂ → IsMetrizableCoarseNat ℰ₂ →
    IsHigsonCoronaMap ℰ₁ K₁ q₁ → IsHigsonCoronaMap ℰ₂ K₂ q₂ →
    ∃ f g : ℕ → ℕ,
      (∀ E ∈ ℰ₁, {p : ℕ × ℕ | ∃ x y, (x, y) ∈ E ∧ p = (f x, f y)} ∈ ℰ₂) ∧
      (∀ F ∈ ℰ₂, {p : ℕ × ℕ | ∃ x y, (x, y) ∈ F ∧ p = (g x, g y)} ∈ ℰ₁) ∧
      ({p : ℕ × ℕ | ∃ x : ℕ, p = (g (f x), x)} ∈ ℰ₁) ∧
      ({p : ℕ × ℕ | ∃ y : ℕ, p = (f (g y), y)} ∈ ℰ₂) ∧
      ∀ p₁ p₂ : BetaNatRemainder, p₂.val = p₁.val.map f → h (q₁ p₁) = q₂ p₂

/-- Existence of `T`-points in `ℕ*` in ZFC [qagt-v40n2-p67-banakh, Problem 4.1, p. 12;
Type A (ZFC)]. Does there exist a `T`-point ultrafilter on `ℕ` in ZFC? -/
def BanakhProtasovExistsTPointUltrafilterZfc : Prop :=
  ∃ U : Ultrafilter ℕ, IsTPointUltrafilter U

/-- Is every weak `P`-point a `T`-point? [qagt-v40n2-p67-banakh, Problem 4.2 (weak `P`-point),
p. 12; Type A (ZFC)]. Must every weak `P`-point in `ℕ*` be a `T`-point? -/
def BanakhProtasovWeakPPointIsTPoint : Prop :=
  ∀ p : BetaNatRemainder, IsWeakPPoint p → IsTPointUltrafilter p.val

/-- Is every `OK_𝔠`-point a `T`-point? [qagt-v40n2-p67-banakh, Problem 4.2 (`OK_𝔠`-point),
p. 12; Type A (ZFC)]. Must every `OK_𝔠`-point ultrafilter on `ℕ` be a `T`-point? -/
def BanakhProtasovOKContinuumPointIsTPoint : Prop :=
  ∀ U : Ultrafilter ℕ, IsOKContinuumPoint U → IsTPointUltrafilter U

/-- Is every discrete ultrafilter a `T`-point? [qagt-v40n2-p67-banakh, Problem 4.3, p. 12;
Type A (ZFC)]. Must every discrete ultrafilter on `ℕ` be a `T`-point? -/
def BanakhProtasovDiscreteUltrafilterIsTPoint : Prop :=
  ∀ U : Ultrafilter ℕ, IsDiscreteUltrafilter U → IsTPointUltrafilter U

/-- Is every cellular `T`-point a `T`-point? [qagt-v40n2-p67-banakh, Problem 4.4, p. 12;
Type A (ZFC)]. Must every cellular `T`-point ultrafilter on `ℕ` be a `T`-point? -/
def BanakhProtasovCellularTPointIsTPoint : Prop :=
  ∀ U : Ultrafilter ℕ, IsCellularTPointUltrafilter U → IsTPointUltrafilter U

/-- Image of a weak `P`-point in a metrizable Higson corona [qagt-v40n2-p67-banakh,
Problem 5.10(i), p. 17; Type A (ZFC)]. For a metrizable finitary coarse structure `ℰ` on `ℕ` and
a weak `P`-point `p ∈ ℕ*`, must `δ̄(p)` be a weak `P`-point in the Higson corona `ℏ(ℕ, ℰ)`? -/
def BanakhProtasovHigsonImageOfWeakPPointIsWeakPPoint : Prop :=
  ∀ (ℰ : Set (Set (ℕ × ℕ))) (K : Type) [TopologicalSpace K] (q : BetaNatRemainder → K)
    (p : BetaNatRemainder),
    IsFinitaryCoarseNat ℰ → IsMetrizableCoarseNat ℰ → IsHigsonCoronaMap ℰ K q →
    IsWeakPPoint p → IsWeakPPoint (q p)

/-- Lifting weak `P`-points from a metrizable Higson corona [qagt-v40n2-p67-banakh,
Problem 5.10(ii), p. 17; Type A (ZFC)]. For a metrizable finitary coarse structure `ℰ` on `ℕ` and
`p ∈ ℕ*`, if `δ̄(p)` is a weak `P`-point in `ℏ(ℕ, ℰ)`, must `δ̄⁻¹(δ̄(p))` contain a weak `P`-point
of `ℕ*`? -/
def BanakhProtasovHigsonFiberOfWeakPPointHasWeakPPoint : Prop :=
  ∀ (ℰ : Set (Set (ℕ × ℕ))) (K : Type) [TopologicalSpace K] (q : BetaNatRemainder → K)
    (p : BetaNatRemainder),
    IsFinitaryCoarseNat ℰ → IsMetrizableCoarseNat ℰ → IsHigsonCoronaMap ℰ K q →
    IsWeakPPoint (q p) → ∃ p' : BetaNatRemainder, q p' = q p ∧ IsWeakPPoint p'

/-- Characterization of `P`-points via Higson fibers for countable permutation groups
[qagt-v40n2-p67-banakh, Problem 5.11, p. 17; Type A (ZFC)]. If `p ∈ ℕ*` has Higson fiber `p̌`
equal to the orbit closure `closure (G • p)` for every countable subgroup `G ≤ S_ℕ`, must `p` be
a `P`-point? -/
def BanakhProtasovOrbitClosureFiberImpliesPPoint : Prop :=
  ∀ p : BetaNatRemainder,
    (∀ (G : Subgroup (Equiv.Perm ℕ)) (K : Type) [TopologicalSpace K] (q : BetaNatRemainder → K),
      (G : Set (Equiv.Perm ℕ)).Countable → IsHigsonCoronaMap (permGroupCoarse G) K q →
      {u : BetaNatRemainder | q u = q p} =
        closure {u : BetaNatRemainder | ∃ g ∈ G, u.val = p.val.map (g : ℕ → ℕ)}) →
    SetTheory.IsPPointUltrafilter p.val

/-- ZFC existence of an ultrafilter whose Higson fiber equals `closure (G • p)` for all countable
`G ≤ S_ℕ` [qagt-v40n2-p67-banakh, Problem 5.12, p. 18; Type A (ZFC)]. Does there exist in ZFC a
free ultrafilter `p ∈ ℕ*` whose Higson fiber for `(ℕ, E_G)` equals `closure (G • p)` for every
countable subgroup `G ≤ S_ℕ`? -/
def BanakhProtasovExistsOrbitClosureFiberUltrafilterZfc : Prop :=
  ∃ p : BetaNatRemainder,
    ∀ (G : Subgroup (Equiv.Perm ℕ)) (K : Type) [TopologicalSpace K] (q : BetaNatRemainder → K),
      (G : Set (Equiv.Perm ℕ)).Countable → IsHigsonCoronaMap (permGroupCoarse G) K q →
      {u : BetaNatRemainder | q u = q p} =
        closure {u : BetaNatRemainder | ∃ g ∈ G, u.val = p.val.map (g : ℕ → ℕ)}

/-- Subgroup of `S_ℕ` of size `ℵ₁` making `(ℕ, E_G)` `2`-thin but not finitely thin-coverable
[qagt-v40n2-p67-banakh, Problem 6.7, p. 20; Type A (ZFC)]. Does there exist in ZFC a subgroup
`G ≤ S_ℕ` with `#G = ℵ₁` such that `(ℕ, E_G)` is `2`-thin yet `ℕ` cannot be covered by finitely
many `1`-thin subsets? -/
def BanakhProtasovSubgroupSizeAlephOneTwoThinNotFiniteThin : Prop :=
  ∃ G : Subgroup (Equiv.Perm ℕ), #(G : Set (Equiv.Perm ℕ)) = ℵ₁ ∧
    IsMThinFinitary (permGroupCoarse G) 2 univ ∧
    ¬ ∃ (k : ℕ) (T : Fin k → Set ℕ),
      (⋃ i, T i = univ) ∧ ∀ i, IsMThinFinitary (permGroupCoarse G) 1 (T i)

/-- Partitioning `n`-thin subsets of a group of cardinality `ℵ₁` into `n` thin subsets
[qagt-v40n2-p67-banakh, Problem 6.10, p. 21; Type A (ZFC)]. In every group `G` of cardinality
`ℵ₁` with its finitary coarse structure `E_G`, can every `n`-thin subset be covered by `n`
`1`-thin subsets? -/
def BanakhProtasovGroupSizeAlephOneNThinPartition : Prop :=
  ∀ (G : Type) [Group G] (n : ℕ) (T : Set G), #G = ℵ₁ → 0 < n →
    IsMThinFinitary (finitaryGroupCoarse G) n T →
    ∃ P : Fin n → Set G, T ⊆ ⋃ i, P i ∧ ∀ i, IsMThinFinitary (finitaryGroupCoarse G) 1 (P i)

/-- Existence of a maximal coarse group in ZFC [qagt-v40n2-p67-banakh, Problem 7.1, p. 21;
Type A (ZFC)]. Does there exist in ZFC a coarse group `(G, ℰ)` that is unbounded yet every
strictly larger coarse structure on `G` makes `G` bounded? -/
def BanakhProtasovExistsMaximalCoarseGroupZfc : Prop :=
  ∃ (G : Type) (_ : Group G) (ℐ : Set (Set G)),
    IsGroupIdeal ℐ ∧ IsUnboundedCoarse (groupIdealCoarse ℐ) ∧
    ∀ ℰ' : Set (Set (G × G)), IsCoarseStructureOn G ℰ' →
      groupIdealCoarse ℐ ⊂ ℰ' → ¬ IsUnboundedCoarse ℰ'

/-- Existence of an indiscrete coarse group in ZFC [qagt-v40n2-p67-banakh, Problem 7.2, p. 21;
Type A (ZFC)]. Does there exist in ZFC an unbounded coarse group `(G, ℰ)` containing no unbounded
`ℰ`-discrete subset? -/
def BanakhProtasovExistsIndiscreteCoarseGroupZfc : Prop :=
  ∃ (G : Type) (_ : Group G) (ℐ : Set (Set G)),
    IsGroupIdeal ℐ ∧ IsUnboundedCoarse (groupIdealCoarse ℐ) ∧
    ∀ A : Set G, (A ∉ ℐ) →
      ∃ E ∈ groupIdealCoarse ℐ, ∀ B ∈ ℐ,
        ∃ x ∈ A, x ∉ B ∧ ∃ y ∈ A, y ≠ x ∧ (x, y) ∈ E

/-- Countable non-discrete group in which every `E_G`-discrete subset is closed
[qagt-v40n2-p67-banakh, Problem 7.3, p. 22; Type A (ZFC)]. Does there exist in ZFC a countable
non-discrete Hausdorff topological group `G` in which every `E_G`-discrete subset (for the finitary
coarse group structure `E_G`) is closed? -/
def BanakhProtasovCountableNondiscreteGroupEGDiscreteClosed : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    Countable G ∧ IsTopologicalGroup G ∧ T2Space G ∧ ¬ DiscreteTopology G ∧
    ∀ A : Set G, IsMThinFinitary (finitaryGroupCoarse G) 1 A → IsClosed A

/-! ### 8. `C_σ`-Determined Posets and Sober Dcpos (Zhao, QAGT 40(2)) -/

/-- Every complete lattice is `C_σ`-determined [qagt-v40n2-p91-dongsheng, Problem 5, p. 14;
Type A (ZFC)]. Is every complete lattice `L` determined up to poset isomorphism among all dcpos
by its lattice `C_σ(L)` of Scott-closed subsets? -/
def ZhaoCompleteLatticeCSigmaDetermined : Prop :=
  ∀ (L : Type) [CompleteLattice L], IsCSigmaDetermined L

/-- Every sober countable complete lattice is `C_σ`-determined [qagt-v40n2-p91-dongsheng,
Problem 6, p. 14; Type A (ZFC)]. Is every countable complete lattice whose Scott space is sober
`C_σ`-determined among all dcpos? -/
def ZhaoSoberCountableCompleteLatticeCSigmaDetermined : Prop :=
  ∀ (L : Type) [CompleteLattice L], Countable L → @IsSoberSpace L (scottTop L) →
    IsCSigmaDetermined L

/-- Finite productivity of `C_σ`-determined dcpos [qagt-v40n2-p91-dongsheng, Problem 8, p. 14;
Type A (ZFC)]. Is the product `P × Q` (with coordinatewise order) of any two `C_σ`-determined
dcpos also `C_σ`-determined? -/
def ZhaoProductOfCSigmaDeterminedDcpos : Prop :=
  ∀ (P Q : Type) [PartialOrder P] [PartialOrder Q],
    IsCSigmaDetermined P → IsCSigmaDetermined Q → IsCSigmaDetermined (P × Q)

/-- Countable power `J^ℕ` of Johnstone's dcpo is `C_σ`-determined [qagt-v40n2-p91-dongsheng,
Problem 9, p. 14; Type A (ZFC)]. Is the countable product `ℕ → J` of Johnstone's non-sober dcpo
`J` `C_σ`-determined? -/
def ZhaoCountablePowerJohnstoneDcpoCSigmaDetermined : Prop :=
  ∀ (J : Type) [PartialOrder J] (e : J ≃ JohnstoneCarrier),
    (∀ a b : J, a ≤ b ↔ johnstoneLe (e a) (e b)) → IsCSigmaDetermined (ℕ → J)

/-- Binary productivity of sober dcpos [qagt-v40n2-p91-dongsheng, Problem 10, p. 14;
Type A (ZFC)]. If `P` and `Q` are dcpos whose Scott spaces `ΣP` and `ΣQ` are sober, must the
Scott space `Σ(P × Q)` of the product dcpo `P × Q` be sober? -/
def ZhaoProductOfSoberDcposIsSober : Prop :=
  ∀ (P Q : Type) [PartialOrder P] [PartialOrder Q],
    IsDcpo P → IsDcpo Q →
    @IsSoberSpace P (scottTop P) → @IsSoberSpace Q (scottTop Q) →
    @IsSoberSpace (P × Q) (scottTop (P × Q))

/-- Sober-product multipliers among dcpos are core-compact [qagt-v40n2-p91-dongsheng,
Problem 11, p. 15; Type A (ZFC)]. If `P` is a sober dcpo such that `Σ(P × Q)` is sober for every
sober dcpo `Q`, must the Scott space `ΣP` be core-compact? -/
def ZhaoSoberProductMultiplierImpliesCoreCompactScott : Prop :=
  ∀ (P : Type) [PartialOrder P], IsDcpo P → @IsSoberSpace P (scottTop P) →
    (∀ (Q : Type) [PartialOrder Q], IsDcpo Q → @IsSoberSpace Q (scottTop Q) →
      @IsSoberSpace (P × Q) (scottTop (P × Q))) →
    @IsCoreCompactSpace P (scottTop P)

/-! ### 9. Specialization Preorder of Convergence Spaces (Yao, QAGT 41(1)) -/

/-- Cartesian-closed subcategory of `Conv` containing `Top` reflectively with functorial
specialization preorder [qagt-v41n1-p21-yao, Question, p. 5; Type A (ZFC)]. Does there exist a
full subcategory `𝒞` of convergence spaces containing all topological spaces as a reflective
subcategory, closed under binary products and admitting continuous-evaluation exponential objects,
on which every continuous map preserves the specialization preorder `≤_lim`? -/
def YaoCartesianClosedConvSubcatFunctorialSpec : Prop :=
  ∃ 𝒞 : ∀ (X : Type), (Filter X → Set X) → Prop,
    (∀ X lim, 𝒞 X lim → IsConvStruct X lim) ∧
    (∀ (X : Type) [TopologicalSpace X], 𝒞 X (fun ℱ => {x : X | ℱ ≤ 𝓝 x})) ∧
    (∀ X limX Y limY, 𝒞 X limX → 𝒞 Y limY →
      ∀ f : X → Y, IsConvCont limX limY f →
        ∀ x₁ x₂ : X, convSpecLe limX x₁ x₂ → convSpecLe limY (f x₁) (f x₂)) ∧
    (∀ X limX Y limY, 𝒞 X limX → 𝒞 Y limY →
      𝒞 (X × Y) (fun ℱ =>
        {p : X × Y | p.1 ∈ limX (Filter.map Prod.fst ℱ) ∧
          p.2 ∈ limY (Filter.map Prod.snd ℱ)})) ∧
    (∀ X limX Y limY, 𝒞 X limX → 𝒞 Y limY →
      let Exp := {f : X → Y // IsConvCont limX limY f}
      ∃ limExp : Filter Exp → Set Exp,
        𝒞 Exp limExp ∧
        IsConvCont
          (fun ℱ => {p : Exp × X | p.1 ∈ limExp (Filter.map Prod.fst ℱ) ∧
            p.2 ∈ limX (Filter.map Prod.snd ℱ)})
          limY (fun p : Exp × X => p.1.val p.2) ∧
        ∀ Z limZ, 𝒞 Z limZ → ∀ g : Z × X → Y,
          IsConvCont (fun ℱ => {p : Z × X | p.1 ∈ limZ (Filter.map Prod.fst ℱ) ∧
            p.2 ∈ limX (Filter.map Prod.snd ℱ)}) limY g →
          ∃ h : Z → Exp, IsConvCont limZ limExp h ∧ ∀ z x, (h z).val x = g (z, x))

/-! ### 10. Convergent Sequences in Groups and Ideals (Hrušák–Shibakov, QAGT 41(1)) -/

/-- Finite productivity of sequential `c_ω`-spaces [qagt-v41n1-p29-hrusak, Question 1, p. 4;
Type A (ZFC)]. Is the product `X × Y` of any two Hausdorff sequential `c_ω`-spaces a sequential
`c_ω`-space? -/
def HrusakShibakovSequentialCOmegaFiniteProducts : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T2Space X → T2Space Y → SequentialSpace X → SequentialSpace Y →
    IsCOmegaSpace X → IsCOmegaSpace Y →
    SequentialSpace (X × Y) ∧ IsCOmegaSpace (X × Y)

/-- Consistency of IIA for countable groomed topological groups and all invariant ideals
[qagt-v41n1-p29-hrusak, Question 4, p. 8; Type C (Consistency)]. Can the "weakly closed" and
"tame" hypotheses be dropped from IIA on countable groomed Hausdorff topological groups (yielding
IIA for all translation-invariant ideals)? -/
def HrusakShibakovIiaGroomedGroupsAllInvariantIdeals : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (ℐ : Set (Set G)),
    Countable G → IsTopologicalGroup G → T2Space G → IsGroomedSpace G →
    (∅ ∈ ℐ) → (∀ A ∈ ℐ, ∀ B : Set G, B ⊆ A → B ∈ ℐ) →
    (∀ A ∈ ℐ, ∀ B ∈ ℐ, A ∪ B ∈ ℐ) →
    (∀ g : G, ∀ A ∈ ℐ, (fun x => g * x) '' A ∈ ℐ) →
    (∃ 𝒮 ⊆ ℐ, 𝒮.Countable ∧ ∀ s : ℕ → G, Injective s → Tendsto s atTop (𝓝 (1 : G)) →
      ∃ I ∈ 𝒮, {n : ℕ | s n ∈ I}.Infinite) ∨
    ∃ ℋ : Set (Set G), ℋ.Countable ∧ (∀ H ∈ ℋ, H ∉ ℐ) ∧
      ∀ U : Set G, IsOpen U → (1 : G) ∈ U → ∃ H ∈ ℋ, H \ U ∈ ℐ

/-- Existence of a `vD`-network at `1` in a countable non-Fréchet sequential group
[qagt-v41n1-p29-hrusak, Question 6 (non-strict), p. 9; Type C (Consistency)]. Is it consistent
with ZFC that there exists a countable non-Fréchet sequential Hausdorff topological group
admitting a `vD`-network at `1`? -/
def HrusakShibakovCountableNonFrechetSeqGroupVDNetwork : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (𝒟 : Set (Set G)),
    Countable G ∧ IsTopologicalGroup G ∧ T2Space G ∧
    SequentialSpace G ∧ ¬ FrechetUrysohnSpace G ∧ IsVDNetworkAt (1 : G) 𝒟

/-- Existence of a strict `vD`-network at `1` in a countable non-Fréchet sequential group
[qagt-v41n1-p29-hrusak, Question 6 (strict), p. 9; Type C (Consistency)]. Is it consistent with
ZFC that there exists a countable non-Fréchet sequential Hausdorff topological group admitting a
strict `vD`-network at `1`? -/
def HrusakShibakovCountableNonFrechetSeqGroupStrictVDNetwork : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (𝒟 : Set (Set G)),
    Countable G ∧ IsTopologicalGroup G ∧ T2Space G ∧
    SequentialSpace G ∧ ¬ FrechetUrysohnSpace G ∧ IsStrictVDNetworkAt (1 : G) 𝒟

/-- Countable non-Fréchet sequential group with non-sequential square [qagt-v41n1-p29-hrusak,
Question 7, p. 9; Type C (Consistency)]. Does there exist (even consistently) a countable
non-Fréchet sequential Hausdorff topological group `G` whose square `G × G` is not sequential? -/
def HrusakShibakovCountableNonFrechetSeqGroupNonSeqSquare : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    Countable G ∧ IsTopologicalGroup G ∧ T2Space G ∧
    SequentialSpace G ∧ ¬ FrechetUrysohnSpace G ∧ ¬ SequentialSpace (G × G)

/-- ZFC countable remotely sequential non-sequential group with `k_ω` sequential coreflection
[qagt-v41n1-p29-hrusak, Question 13, p. 11; Type A (ZFC)]. Does there exist in ZFC a countable
remotely sequential non-sequential Hausdorff topological group whose sequential coreflection is a
`k_ω`-space? -/
def HrusakShibakovRemotelySeqNonSeqGroupKOmegaCoreflectionZfc : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    Countable G ∧ IsTopologicalGroup G ∧ T2Space G ∧
    IsRemotelySequentialSpace G ∧ ¬ SequentialSpace G ∧
    @IsKOmegaSpace G (seqCoreflectionTop G)

/-- ZFC countable remotely sequential non-sequential regular space [qagt-v41n1-p29-hrusak,
Question 14, p. 11; Type A (ZFC)]. Does there exist in ZFC a countable regular `T₁` remotely
sequential space that is not sequential? -/
def HrusakShibakovCountableRemotelySeqNonSeqSpaceZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧ RegularSpace X ∧ T1Space X ∧
    IsRemotelySequentialSpace X ∧ ¬ SequentialSpace X

/-- Consistency that every countable strongly groomed group is first-countable or `k_ω`
[qagt-v41n1-p29-hrusak, Question 15, p. 11; Type C (Consistency)]. Is it consistent with ZFC that
every countable strongly groomed Hausdorff topological group is either first-countable or
`k_ω`? -/
def HrusakShibakovEveryCountableStronglyGroomedGroupC1OrKOmega : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    Countable G → IsTopologicalGroup G → T2Space G → IsStronglyGroomedSpace G →
    FirstCountableTopology G ∨ IsKOmegaSpace G

/-- ZFC countable precompact sequential group containing `S(ω)` [qagt-v41n1-p29-hrusak,
Question 18, p. 12; Type A (ZFC)]. Does there exist in ZFC a countable precompact sequential
Hausdorff topological group containing a copy of the sequential fan `S(ω)`? -/
def HrusakShibakovPrecompactSeqGroupContainsSeqFanZfc : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    Countable G ∧ IsPrecompactGroup G ∧ T2Space G ∧ SequentialSpace G ∧
    ∃ e : Option (ℕ × ℕ) → G, @IsEmbedding (Option (ℕ × ℕ)) G seqFanNatTop _ e

/-- Every countable precompact sequential group is Fréchet–Urysohn in ZFC
[qagt-v41n1-p29-hrusak, Question 19 (general), p. 13; Type A (ZFC)]. Must every countable
precompact sequential Hausdorff topological group be Fréchet–Urysohn in ZFC? -/
def HrusakShibakovCountablePrecompactSeqGroupFrechetZfc : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    Countable G → IsPrecompactGroup G ∧ T2Space G → SequentialSpace G → FrechetUrysohnSpace G

/-- Every precompact sequential group topology on `ℤ` is Fréchet–Urysohn in ZFC
[qagt-v41n1-p29-hrusak, Question 19 (`ℤ`), p. 13; Type A (ZFC)]. Must every precompact
sequential Hausdorff group topology on the group of integers be Fréchet–Urysohn in ZFC? -/
def HrusakShibakovPrecompactSeqGroupOnIntFrechetZfc : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    (∃ e : ℤ ≃ G, ∀ a b : ℤ, e (a + b) = e a * e b) →
    IsPrecompactGroup G → T2Space G → SequentialSpace G → FrechetUrysohnSpace G

/-- Countable regular space not embeddable in any sequential group [qagt-v41n1-p29-hrusak,
Question 20(a), p. 41; Type A (ZFC)]. Does there exist in ZFC a countable regular `T₁` space that
does not embed into any sequential Hausdorff topological group? -/
def HrusakShibakovCountableRegularNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧ RegularSpace X ∧ T1Space X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

/-- Normal space not embeddable in any sequential group [qagt-v41n1-p29-hrusak, Question 20(b),
p. 41; Type A (ZFC)]. Does there exist in ZFC a normal `T₁` space that does not embed into any
sequential Hausdorff topological group? -/
def HrusakShibakovNormalNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

/-- First-countable regular space not embeddable in any sequential group [qagt-v41n1-p29-hrusak,
Question 20(c), p. 41; Type A (ZFC)]. Does there exist in ZFC a first-countable regular `T₁`
space that does not embed into any sequential Hausdorff topological group? -/
def HrusakShibakovFirstCountableRegularNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    FirstCountableTopology X ∧ RegularSpace X ∧ T1Space X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

/-- Embedding a compactum of sequential order `> 1` into a countably compact sequential group
[qagt-v41n1-p29-hrusak, Question 21(a), p. 13; Type C (Consistency)]. Is it consistent with ZFC
that a compact Hausdorff sequential space of sequential order strictly greater than `1` embeds
into a countably compact sequential Hausdorff topological group? -/
def HrusakShibakovCompactSeqOrderGtOneInCountablyCompactSeqGroup : Prop :=
  ∃ (K G : Type) (_ : TopologicalSpace K) (_ : Group G) (_ : TopologicalSpace G) (e : K → G),
    CompactSpace K ∧ T2Space K ∧ SequentialSpace K ∧ ¬ HasFiniteSequentialOrderLe K 1 ∧
    IsTopologicalGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧ SequentialSpace G ∧
    IsEmbedding e

/-- Embedding a compactum of sequential order `> 1` into a pseudocompact sequential group
[qagt-v41n1-p29-hrusak, Question 21(b), p. 13; Type C (Consistency)]. Is it consistent with ZFC
that a compact Hausdorff sequential space of sequential order strictly greater than `1` embeds
into a pseudocompact sequential Hausdorff topological group? -/
def HrusakShibakovCompactSeqOrderGtOneInPseudocompactSeqGroup : Prop :=
  ∃ (K G : Type) (_ : TopologicalSpace K) (_ : Group G) (_ : TopologicalSpace G) (e : K → G),
    CompactSpace K ∧ T2Space K ∧ SequentialSpace K ∧ ¬ HasFiniteSequentialOrderLe K 1 ∧
    IsTopologicalGroup G ∧ T2Space G ∧ PseudocompactSpace G ∧ SequentialSpace G ∧
    IsEmbedding e

/-- Projective remotely sequential countable groups are first-countable or `k_ω`
[qagt-v41n1-p29-hrusak, Question 22(a), p. 14; Type B (Conditional)]. Under large cardinals (or
DIA), is every projective countable remotely sequential Hausdorff topological group either
first-countable or `k_ω`? -/
def HrusakShibakovProjectiveRemotelySeqGroupC1OrKOmega : Prop :=
  DefinableIdealAxiom → ∀ (_ : Group ℕ) (t : TopologicalSpace ℕ),
    @IsTopologicalGroup ℕ t _ → @T2Space ℕ t → IsProjectiveTopNat t →
    @IsRemotelySequentialSpace ℕ t →
    @FirstCountableTopology ℕ t ∨ @IsKOmegaSpace ℕ t

/-- Projective strongly groomed countable groups have first-countable or `k_ω` coreflection
[qagt-v41n1-p29-hrusak, Question 22(b), p. 14; Type B (Conditional)]. Under large cardinals (or
DIA), is every projective countable strongly groomed Hausdorff topological group either
first-countable or such that its sequential coreflection is `k_ω`? -/
def HrusakShibakovProjectiveStronglyGroomedGroupCoreflection : Prop :=
  DefinableIdealAxiom → ∀ (_ : Group ℕ) (t : TopologicalSpace ℕ),
    @IsTopologicalGroup ℕ t _ → @T2Space ℕ t → IsProjectiveTopNat t →
    @IsStronglyGroomedSpace ℕ t →
    @FirstCountableTopology ℕ t ∨ @IsKOmegaSpace ℕ (@seqCoreflectionTop ℕ t)

/-- Analytic remotely sequential countable groups in ZFC [qagt-v41n1-p29-hrusak, Question 23,
p. 14; Type A (ZFC)]. In ZFC, is every analytic countable remotely sequential Hausdorff
topological group either first-countable or such that its sequential coreflection is `k_ω`? -/
def HrusakShibakovAnalyticRemotelySeqGroupCoreflectionZfc : Prop :=
  ∀ (_ : Group ℕ) (t : TopologicalSpace ℕ),
    @IsTopologicalGroup ℕ t _ → @T2Space ℕ t → IsAnalyticTopNat t →
    @IsRemotelySequentialSpace ℕ t →
    @FirstCountableTopology ℕ t ∨ @IsKOmegaSpace ℕ (@seqCoreflectionTop ℕ t)

/-! ### 11. `C_p`-Theory in 2022 (Tkachuk, QAGT 41(2)) -/

/-- Dense subspace of countable tightness in every `C_p(X)` [qagt-v41n2-p75-tkachuk, Problem 1,
p. 4; Type A (ZFC)]. Does `C_p(X)` have a dense subspace of countable tightness for every
Tychonoff space `X`? -/
def TkachukCpHasDenseCountablyTightSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    ∃ D : Set (CpSpace X), Dense D ∧ CountablyTightSpace D

/-- Dense meta-Lindelöf subspace in every `C_p(X)` [qagt-v41n2-p75-tkachuk, Problem 4, p. 5;
Type A (ZFC)]. Does `C_p(X)` have a dense meta-Lindelöf subspace for every Tychonoff space `X`? -/
def TkachukCpHasDenseMetaLindelofSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    ∃ D : Set (CpSpace X), Dense D ∧ IsMetaLindelof D

/-- Every `C_p(X)` is `ψ`-separable [qagt-v41n2-p75-tkachuk, Problem 6, p. 7; Type A (ZFC)].
Does `C_p(X)` have a dense subspace of countable pseudocharacter for every Tychonoff space `X`? -/
def TkachukCpPsiSeparableGeneral : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsPsiSeparable (CpSpace X)

/-- `C_p(K)` is `ψ`-separable for every compact Hausdorff `K` [qagt-v41n2-p75-tkachuk, Problem 7,
p. 7; Type A (ZFC)]. Does `C_p(K)` have a dense subspace of countable pseudocharacter for every
compact Hausdorff space `K`? -/
def TkachukCpCompactPsiSeparable : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K → IsPsiSeparable (CpSpace K)

/-- Every `C_p(C_p(X))` is `ψ`-separable [qagt-v41n2-p75-tkachuk, Problem 8, p. 7;
Type A (ZFC)]. Does `C_p(C_p(X))` have a dense subspace of countable pseudocharacter for every
Tychonoff space `X`? -/
def TkachukCpCpPsiSeparableGeneral : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsPsiSeparable (CpSpace (CpSpace X))

/-- `C_p(K)` is uniformly `ψ`-separable for every compact Hausdorff `K` [qagt-v41n2-p75-tkachuk,
Problem 9, p. 7; Type A (ZFC)]. Does `C_p(K)` have a uniformly dense subspace of countable
pseudocharacter for every compact Hausdorff space `K`? -/
def TkachukCpCompactUniformlyPsiSeparable : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K → IsUniformlyPsiSeparable K

/-- `C_p(K)` is uniformly `ψ`-separable for every scattered compactum `K`
[qagt-v41n2-p75-tkachuk, Problem 10, p. 7; Type A (ZFC)]. Does `C_p(K)` have a uniformly dense
subspace of countable pseudocharacter for every scattered compact Hausdorff space `K`? -/
def TkachukCpScatteredCompactUniformlyPsiSeparable : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K → ScatteredSpace K →
    IsUniformlyPsiSeparable K

/-- Uniform `ψ`-separability of `C_p(X)` when both `X` and `C_p(X)` are Lindelöf `Σ`-spaces
[qagt-v41n2-p75-tkachuk, Problem 11, p. 7; Type A (ZFC)]. If both `X` and `C_p(X)` are Lindelöf
`Σ`-spaces, must `C_p(X)` be uniformly `ψ`-separable? -/
def TkachukBothLindelofSigmaCpUniformlyPsiSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsLindelofSigmaSpace X → IsLindelofSigmaSpace (CpSpace X) →
    IsUniformlyPsiSeparable X

/-- Uniform `ψ`-separability of `C_p(X)` for Lindelöf `Σ`-spaces `X` [qagt-v41n2-p75-tkachuk,
Problem 12, p. 7; Type A (ZFC)]. If `X` is a Lindelöf `Σ`-space, must `C_p(X)` be uniformly
`ψ`-separable? -/
def TkachukLindelofSigmaCpUniformlyPsiSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsLindelofSigmaSpace X → IsUniformlyPsiSeparable X

/-- Uniform `ψ`-separability of `C_p(X)` for `σ`-compact spaces `X` [qagt-v41n2-p75-tkachuk,
Problem 13, p. 7; Type A (ZFC)]. If `X` is a `σ`-compact Tychonoff space, must `C_p(X)` be
uniformly `ψ`-separable? -/
def TkachukSigmaCompactCpUniformlyPsiSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → SigmaCompactSpace X →
    IsUniformlyPsiSeparable X

/-- `ψ`-separability of `X` when both `X` and `C_p(X)` are Lindelöf `Σ`-spaces
[qagt-v41n2-p75-tkachuk, Problem 14, p. 7; Type A (ZFC)]. If both `X` and `C_p(X)` are Lindelöf
`Σ`-spaces, must `X` be `ψ`-separable? -/
def TkachukBothLindelofSigmaBasePsiSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsLindelofSigmaSpace X → IsLindelofSigmaSpace (CpSpace X) →
    IsPsiSeparable X

/-- `ψ`-separability of `C_p(X)` under GCH [qagt-v41n2-p75-tkachuk, Problem 15, p. 8;
Type C (Consistency)]. Under GCH, is `C_p(X)` `ψ`-separable for every Tychonoff space `X`? The
source asks this under GCH; the statement here drops that hypothesis, so a proof from it shows the
statement consistent. -/
def TkachukGchCpPsiSeparableGeneral : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsPsiSeparable (CpSpace X)

/-- `ψ`-separability of `C_p(K)` for compact `K` under GCH [qagt-v41n2-p75-tkachuk, Problem 16,
p. 8; Type C (Consistency)]. Under GCH, is `C_p(K)` `ψ`-separable for every compact Hausdorff
space `K`? The source asks this under GCH; the statement here drops that hypothesis, so a proof from
it shows the statement consistent. -/
def TkachukGchCpCompactPsiSeparable : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K → IsPsiSeparable (CpSpace K)

/-- `ψ`-separability of the 2022-fold iterated function space `C_{p,2022}(X)`
[qagt-v41n2-p75-tkachuk, Problem 17, p. 8; Type A (ZFC)]. For every Tychonoff space `X`, is the
2022-th iterated function space `C_{p,2022}(X)` `ψ`-separable? -/
def TkachukCp2022PsiSeparable : Prop :=
  ∀ (F : Fin 2023 → Type) [∀ i, TopologicalSpace (F i)],
    T35Space (F 0) →
    (∀ i : Fin 2022, Nonempty (F i.succ ≃ₜ CpSpace (F i.castSucc))) →
    IsPsiSeparable (F (Fin.last 2022))

/-- Separability of all uniformly dense subspaces of `C_p(X)` implies countable tightness
[qagt-v41n2-p75-tkachuk, Problem 18, p. 10; Type A (ZFC)]. If every uniformly dense subspace of
`C_p(X)` is separable, must `C_p(X)` have countable tightness? -/
def TkachukAllUniformlyDenseSeparableImpliesCountableTightness : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ D : Set (CpSpace X), IsUniformlyDenseInCp D → SeparableSpace D) →
    CountablyTightSpace (CpSpace X)

/-- Functionally countable countably compact spaces are exponentially separable
[qagt-v41n2-p75-tkachuk, Problem 19, p. 12; Type A (ZFC)]. Must every functionally countable
countably compact Tychonoff space be exponentially separable? -/
def TkachukCountablyCompactFuncCountableIsExpSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → CountablyCompactSpace X →
    IsFunctionallyCountable X → IsExponentiallySeparable X

/-- `P`-spaces of countable extent are exponentially separable [qagt-v41n2-p75-tkachuk,
Problem 20, p. 12; Type A (ZFC)]. Must every Tychonoff `P`-space of countable extent be
exponentially separable? -/
def TkachukPSpaceCountableExtentIsExpSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsPSpace X → topExtent X ≤ ℵ₀ →
    IsExponentiallySeparable X

/-- Every `C_p(X)` has a dense functionally countable subspace [qagt-v41n2-p75-tkachuk,
Problem 21, p. 13; Type A (ZFC)]. Does `C_p(X)` have a dense functionally countable subspace for
every Tychonoff space `X`? -/
def TkachukCpHasDenseFuncCountableSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    ∃ D : Set (CpSpace X), Dense D ∧ IsFunctionallyCountable D

/-- Every `C_p(K)` for compact `K` has a dense functionally countable subspace
[qagt-v41n2-p75-tkachuk, Problem 22, p. 13; Type A (ZFC)]. Does `C_p(K)` have a dense
functionally countable subspace for every compact Hausdorff space `K`? -/
def TkachukCpCompactHasDenseFuncCountableSubspace : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K →
    ∃ D : Set (CpSpace K), Dense D ∧ IsFunctionallyCountable D

/-- Preservation of exponential separability under `t`-equivalence [qagt-v41n2-p75-tkachuk,
Problem 23, p. 14; Type A (ZFC)]. If `X` is exponentially separable and `C_p(X) ≃ₜ C_p(Y)`, must
`Y` be exponentially separable? -/
def TkachukTEquivPreservesExpSeparable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    IsExponentiallySeparable X → IsExponentiallySeparable Y

/-- Lindelöf functionally countable spaces are weakly exponentially separable
[qagt-v41n2-p75-tkachuk, Problem 24, p. 15; Type A (ZFC)]. Must every Lindelöf functionally
countable Tychonoff space be weakly exponentially separable? -/
def TkachukLindelofFuncCountableIsWeaklyExpSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → LindelofSpace X →
    IsFunctionallyCountable X → IsWeaklyExponentiallySeparable X

/-- Dichotomy for weakly exponentially separable `C_p(X, [0, 1])` on metrizable `X` in ZFC
[qagt-v41n2-p75-tkachuk, Problem 25, p. 16; Type A (ZFC)]. If `X` is metrizable and
`C_p(X, [0, 1])` is weakly exponentially separable, must `C_p(X, [0, 1])` be either separable or
a Lindelöf `Σ`-space in ZFC? -/
def TkachukMetricCpIWeaklyExpSeparableDichotomyZfc : Prop :=
  ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X →
    IsWeaklyExponentiallySeparable (CpUnitInterval X) →
    SeparableSpace (CpUnitInterval X) ∨ IsLindelofSigmaSpace (CpUnitInterval X)

/-- Weak exponential separability of spaces `t`-equivalent to exponentially separable spaces
[qagt-v41n2-p75-tkachuk, Problem 26, p. 16; Type A (ZFC)]. If `X` is exponentially separable and
`C_p(X) ≃ₜ C_p(Y)`, must `Y` be weakly exponentially separable? -/
def TkachukTEquivFromExpSeparableIsWeaklyExpSeparable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreTEquivalent X Y →
    IsExponentiallySeparable X → IsWeaklyExponentiallySeparable Y

/-- Separability of `σ`-compact spaces with exponential `ω`-domination [qagt-v41n2-p75-tkachuk,
Problem 27, p. 18; Type A (ZFC)]. Must every `σ`-compact Tychonoff space with exponential
`ω`-domination be separable? -/
def TkachukSigmaCompactExpOmegaDominationSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → SigmaCompactSpace X →
    HasExpOmegaDomination X → SeparableSpace X

/-- Countable `i`-weight for Lindelöf exponentially `ω`-cofinal spaces [qagt-v41n2-p75-tkachuk,
Problem 28, p. 20; Type A (ZFC)]. Must every Lindelöf exponentially `ω`-cofinal Tychonoff space
have countable `i`-weight? -/
def TkachukLindelofExpOmegaCofinalCountableIWeight : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → LindelofSpace X →
    IsExpOmegaCofinal X → HasCountableIWeight X

/-- Countable `i`-weight for first-countable Lindelöf exponentially `ω`-cofinal spaces
[qagt-v41n2-p75-tkachuk, Problem 29, p. 20; Type A (ZFC)]. Must every first-countable Lindelöf
exponentially `ω`-cofinal Tychonoff space have countable `i`-weight? -/
def TkachukFirstCountableLindelofExpOmegaCofinalCountableIWeight : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → FirstCountableTopology X → LindelofSpace X →
    IsExpOmegaCofinal X → HasCountableIWeight X

/-- Separability of Fréchet–Urysohn `C_p(X)` with exponential `ω`-domination
[qagt-v41n2-p75-tkachuk, Problem 30, p. 20; Type A (ZFC)]. If `C_p(X)` is Fréchet–Urysohn and has
exponential `ω`-domination, must `C_p(X)` be separable? -/
def TkachukFrechetCpExpOmegaDominationSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → FrechetUrysohnSpace (CpSpace X) →
    HasExpOmegaDomination (CpSpace X) → SeparableSpace (CpSpace X)

/-- Separability of countably tight `σ`-compact spaces with exponential `ω`-density in ZFC
[qagt-v41n2-p75-tkachuk, Problem 31, p. 22; Type A (ZFC)]. In ZFC, must every `σ`-compact
Tychonoff space of countable tightness with exponential `ω`-density be separable? -/
def TkachukSigmaCompactCountablyTightExpOmegaDensitySeparableZfc : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → SigmaCompactSpace X → CountablyTightSpace X →
    HasExpOmegaDensity X → SeparableSpace X

/-- Countable `i`-weight for Lindelöf `ω`-projective spaces [qagt-v41n2-p75-tkachuk, Problem 32,
p. 23; Type A (ZFC)]. Must every Lindelöf `ω`-projective Tychonoff space have countable
`i`-weight? -/
def TkachukLindelofOmegaProjectiveCountableIWeight : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → LindelofSpace X →
    IsOmegaProjective X → HasCountableIWeight X

/-- Separability of `X` when `C_p(X)` is Lindelöf and `ω`-projective [qagt-v41n2-p75-tkachuk,
Problem 33, p. 23; Type A (ZFC)]. If `C_p(X)` is Lindelöf and `ω`-projective, must `X` be
separable? -/
def TkachukCpLindelofOmegaProjectiveImpliesSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    LindelofSpace (CpSpace X) → IsOmegaProjective (CpSpace X) → SeparableSpace X

/-- Cardinality bound `|X| ≤ 2^𝔠` when `C_p(X)` is Lindelöf and `ω`-projective
[qagt-v41n2-p75-tkachuk, Problem 34, p. 24; Type A (ZFC)]. If `C_p(X)` is Lindelöf and
`ω`-projective, must `#X ≤ 2^𝔠`? -/
def TkachukCpLindelofOmegaProjectiveCardLeTwoPowC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    LindelofSpace (CpSpace X) → IsOmegaProjective (CpSpace X) →
    #X ≤ (2 : Cardinal.{0}) ^ Cardinal.continuum.{0}

/-- Countable `i`-weight for `ω`-projective spaces of weight `≤ 𝔠` [qagt-v41n2-p75-tkachuk,
Problem 35, p. 24; Type A (ZFC)]. If `X` is an `ω`-projective Tychonoff space with `w(X) ≤ 𝔠`,
must `X` have countable `i`-weight? -/
def TkachukOmegaProjectiveWeightLeCCountableIWeight : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsOmegaProjective X →
    topWeight X ≤ Cardinal.continuum.{0} → HasCountableIWeight X

/-- Discrete selectivity of `C_p(X, [0, 1])` when `X` is uncountable and `C_p(X)` is Lindelöf
[qagt-v41n2-p75-tkachuk, Problem 36, p. 27; Type A (ZFC)]. If `X` is an uncountable Tychonoff
space and `C_p(X)` is Lindelöf, must `C_p(X, [0, 1])` be discretely selective? -/
def TkachukUncountableLindelofCpImpliesCpIDiscretelySelective : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → ¬ Countable X →
    LindelofSpace (CpSpace X) → IsDiscretelySelective (CpUnitInterval X)

/-- Upward monotonicity of discrete selectivity of `C_p(Y, [0, 1])` from subspaces
[qagt-v41n2-p75-tkachuk, Problem 37, p. 28; Type A (ZFC)]. If `Y ⊆ X` and `C_p(Y, [0, 1])` is
discretely selective, must `C_p(X, [0, 1])` be discretely selective? -/
def TkachukCpIDiscretelySelectiveUpwardSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X), T35Space X → Y.Nonempty →
    IsDiscretelySelective (CpUnitInterval Y) → IsDiscretelySelective (CpUnitInterval X)

/-- Discrete shrinking property for non-metrizable locally convex spaces [qagt-v41n2-p75-tkachuk,
Problem 38, p. 29; Type A (ZFC)]. Must every non-metrizable Hausdorff locally convex real
topological vector space have the discrete shrinking property? -/
def TkachukNonmetrizableLocallyConvexDiscreteShrinking : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V],
    IsLocallyConvexTVS V → ¬ MetrizableSpace V → HasDiscreteShrinkingProp V

/-- Disjoint shrinking property for non-metrizable locally convex spaces [qagt-v41n2-p75-tkachuk,
Problem 39, p. 29; Type A (ZFC)]. Must every non-metrizable Hausdorff locally convex real
topological vector space have the disjoint shrinking property? -/
def TkachukNonmetrizableLocallyConvexDisjointShrinking : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V],
    IsLocallyConvexTVS V → ¬ MetrizableSpace V → HasDisjointShrinkingProp V

/-- Discrete selectivity for non-metrizable locally convex spaces [qagt-v41n2-p75-tkachuk,
Problem 40, p. 29; Type A (ZFC)]. Must every non-metrizable Hausdorff locally convex real
topological vector space be discretely selective? -/
def TkachukNonmetrizableLocallyConvexDiscretelySelective : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V],
    IsLocallyConvexTVS V → ¬ MetrizableSpace V → IsDiscretelySelective V

/-- Upward monotonicity of discrete selectivity of `C_p(Y, [0, 1])` from dense subspaces
[qagt-v41n2-p75-tkachuk, Problem 41, p. 30; Type A (ZFC)]. If `Y` is a dense subspace of a
Tychonoff space `X` and `C_p(Y, [0, 1])` is discretely selective, must `C_p(X, [0, 1])` be
discretely selective? -/
def TkachukCpIDiscretelySelectiveUpwardDense : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X), T35Space X → Dense Y →
    IsDiscretelySelective (CpUnitInterval Y) → IsDiscretelySelective (CpUnitInterval X)

/-- Discrete selectivity of `C_p(X, [0, 1])` for spaces with one non-isolated point
[qagt-v41n2-p75-tkachuk, Problem 42, p. 31; Type A (ZFC)]. If a Tychonoff space `X` has a unique
non-isolated point, is `C_p(X, [0, 1])` discretely selective if and only if `X` is not a
`P`-space? -/
def TkachukSimpleSpaceCpIDiscretelySelectiveIffNotPSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃! p : X, ¬ IsOpen ({p} : Set X)) →
    (IsDiscretelySelective (CpUnitInterval X) ↔ ¬ IsPSpace X)

/-- Winning strategy for `O` in `CL(X, p)` implies countable `π`-character at `p` in compacta
[qagt-v41n2-p75-tkachuk, Problem 43, p. 33; Type A (ZFC)]. If `X` is compact Hausdorff and Player
`O` has a winning strategy in `CL(X, p)`, must `πχ(p, X) ≤ ℵ₀`? -/
def TkachukCompactWinStratCLAtPointImpliesCountablePiChar : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (p : X), CompactSpace X → T2Space X →
    HasWinStratOInCL X p → topPiCharacterAt X p ≤ ℵ₀

/-- Winning strategy for `O` in `CL(X, p)` for all `p` implies countable `π`-character in compacta
[qagt-v41n2-p75-tkachuk, Problem 44, p. 33; Type A (ZFC)]. If `X` is compact Hausdorff and Player
`O` has a winning strategy in `CL(X, p)` for every `p ∈ X`, must `πχ(X) ≤ ℵ₀`? -/
def TkachukCompactWinStratCLAllPointsImpliesCountablePiChar : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (∀ p : X, HasWinStratOInCL X p) → topPiCharacter X ≤ ℵ₀

/-- Discrete `g`-selectivity of `L_w` when `t(L_w) > ω` [qagt-v41n2-p75-tkachuk, Problem 45,
p. 34; Type A (ZFC)]. If `L` is a Hausdorff locally convex real TVS whose weak topology `L_w` has
uncountable tightness, must `L_w` be discretely `g`-selective? -/
def TkachukLocallyConvexWeakTopUncountableTightnessCD : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V],
    IsLocallyConvexTVS V → ℵ₀ < @topTightness V (weakTopTVS V) →
    @IsDiscretelyGSelective V (weakTopTVS V)

/-- Discrete `g`-selectivity of a locally convex TVS with `t(L) > ω` [qagt-v41n2-p75-tkachuk,
Problem 46, p. 34; Type A (ZFC)]. If `L` is a Hausdorff locally convex real TVS of uncountable
tightness, must `L` be discretely `g`-selective? -/
def TkachukLocallyConvexUncountableTightnessCD : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V],
    IsLocallyConvexTVS V → ℵ₀ < topTightness V → IsDiscretelyGSelective V

/-- Can a Fréchet–Urysohn `C_p(X)` be discretely `g`-selective? [qagt-v41n2-p75-tkachuk,
Problem 47, p. 34; Type A (ZFC)]. Does there exist a Tychonoff space `X` such that `C_p(X)` is
Fréchet–Urysohn and discretely `g`-selective? -/
def TkachukFrechetCpDiscretelyGSelective : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nonempty X ∧ T35Space X ∧
    FrechetUrysohnSpace (CpSpace X) ∧ IsDiscretelyGSelective (CpSpace X)

/-- Can a Fréchet–Urysohn `C_p(X)` for second-countable `X` be discretely `g`-selective?
[qagt-v41n2-p75-tkachuk, Problem 48, p. 34; Type A (ZFC)]. Does there exist a second-countable
Tychonoff space `X` such that `C_p(X)` is Fréchet–Urysohn and discretely `g`-selective? -/
def TkachukSecondCountableFrechetCpDiscretelyGSelective : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nonempty X ∧ T35Space X ∧ SecondCountableTopology X ∧
    FrechetUrysohnSpace (CpSpace X) ∧ IsDiscretelyGSelective (CpSpace X)

/-- Discrete `g`-selectivity of `C_p(X, [0, 1])` for uncountable first-countable compacta
[qagt-v41n2-p75-tkachuk, Problem 49, p. 36; Type A (ZFC)]. If `X` is an uncountable
first-countable compact Hausdorff space, must `C_p(X, [0, 1])` be discretely `g`-selective? -/
def TkachukUncountableFirstCountableCompactCpIDiscretelyGSelective : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    ¬ Countable X → FirstCountableTopology X → IsDiscretelyGSelective (CpUnitInterval X)

/-- Discrete `g`-selectivity of `C_p(X, [0, 1])` for non-scattered compacta
[qagt-v41n2-p75-tkachuk, Problem 50, p. 36; Type A (ZFC)]. If `X` is a non-scattered compact
Hausdorff space, must `C_p(X, [0, 1])` be discretely `g`-selective? -/
def TkachukNonScatteredCompactCpIDiscretelyGSelective : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → ¬ ScatteredSpace X →
    IsDiscretelyGSelective (CpUnitInterval X)

/-- Discrete `g`-selectivity of `C_p(ℕ*, [0, 1])` [qagt-v41n2-p75-tkachuk, Problem 51, p. 36;
Type A (ZFC)]. Is `C_p(ℕ*, [0, 1])` discretely `g`-selective? -/
def TkachukBetaNatRemainderCpIDiscretelyGSelective : Prop :=
  IsDiscretelyGSelective (CpUnitInterval BetaNatRemainder)

/-- Non-cellular-compactness of punctured compacta of countable tightness
[qagt-v41n2-p75-tkachuk, Problem 52, p. 37 (= p. 111); Type A (ZFC)]. If `X` is a compact
Hausdorff space of countable tightness, must `X \ {p}` fail to be cellular-compact for every
non-isolated point `p ∈ X`? (The printed text of Theorem 5.54 and Problems 52–54 in Tkachuk's
2023 survey drops "not" and "non-isolated"; by Theorem 5.53(f) on the same page, non-cellular-
compactness of `X \ {p}` for non-isolated `p` is equivalent to the existence of a disjoint local
`π`-base at `p`.) -/
def TkachukCompactCountablyTightPuncturedCellularCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (p : X), CompactSpace X → T2Space X → CountablyTightSpace X →
    ¬ IsOpen ({p} : Set X) → ¬ IsCellularCompact ({p}ᶜ : Set X)

/-- Non-cellular-compactness of punctured compact sequential spaces in ZFC
[qagt-v41n2-p75-tkachuk, Problem 53, p. 37 (= p. 111); Type A (ZFC)]. In ZFC, if `X` is a compact
Hausdorff sequential space, must `X \ {p}` fail to be cellular-compact for every non-isolated
point `p ∈ X`? (Restores the omitted "not" and "non-isolated" in Tkachuk's 2023 survey, matching
Theorem 5.53(f) and Theorem 5.54 under `2^ω < 2^{ω₁}`.) -/
def TkachukCompactSequentialPuncturedCellularCompactZfc : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (p : X), CompactSpace X → T2Space X → SequentialSpace X →
    ¬ IsOpen ({p} : Set X) → ¬ IsCellularCompact ({p}ᶜ : Set X)

/-- Non-cellular-compactness of punctured compact Fréchet–Urysohn spaces in ZFC
[qagt-v41n2-p75-tkachuk, Problem 54, p. 37 (= p. 111); Type A (ZFC)]. In ZFC, if `X` is a compact
Hausdorff Fréchet–Urysohn space, must `X \ {p}` fail to be cellular-compact for every
non-isolated point `p ∈ X`? (Restores the omitted "not" and "non-isolated" in Tkachuk's 2023
survey, matching Theorem 5.53(f).) -/
def TkachukCompactFrechetPuncturedCellularCompactZfc : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (p : X), CompactSpace X → T2Space X → FrechetUrysohnSpace X →
    ¬ IsOpen ({p} : Set X) → ¬ IsCellularCompact ({p}ᶜ : Set X)

/-- Dense countably compact subspace in `C_p(X, [0, 1])` implies cellular compactness
[qagt-v41n2-p75-tkachuk, Problem 55, p. 39; Type A (ZFC)]. If `C_p(X, [0, 1])` has a dense
countably compact subspace, must `C_p(X, [0, 1])` be cellular-compact? -/
def TkachukCpIDenseCountablyCompactImpliesCellularCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ D : Set (CpUnitInterval X), Dense D ∧ CountablyCompactSpace D) →
    IsCellularCompact (CpUnitInterval X)

/-- Dense countably compact subspace in `C_p(X, [0, 1])` implies condensation onto a `P`-space
[qagt-v41n2-p75-tkachuk, Problem 56, p. 39; Type A (ZFC)]. If `C_p(X, [0, 1])` has a dense
countably compact subspace, must `X` admit a continuous bijection onto a Tychonoff `P`-space? -/
def TkachukCpIDenseCountablyCompactImpliesCondensesPSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ D : Set (CpUnitInterval X), Dense D ∧ CountablyCompactSpace D) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      T35Space Y ∧ IsPSpace Y ∧ Continuous f ∧ Bijective f

/-- Dense `ω`-bounded subspace in `C_p(X, [0, 1])` implies condensation onto a `P`-space
[qagt-v41n2-p75-tkachuk, Problem 57, p. 39; Type A (ZFC)]. If `C_p(X, [0, 1])` has a dense
`ω`-bounded subspace, must `X` admit a continuous bijection onto a Tychonoff `P`-space? -/
def TkachukCpIDenseOmegaBoundedImpliesCondensesPSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ D : Set (CpUnitInterval X), Dense D ∧ IsOmegaBounded D) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      T35Space Y ∧ IsPSpace Y ∧ Continuous f ∧ Bijective f

/-- Discrete reflexivity of realcompactness in `C_p(X)` [qagt-v41n2-p75-tkachuk, Problem 61,
p. 42; Type A (ZFC)]. If `closure D` is realcompact for every discrete subspace `D ⊆ C_p(X)`,
must `C_p(X)` be realcompact? -/
def TkachukCpDiscretelyRealcompactImpliesRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → IsRealcompactSpace (closure D)) →
    IsRealcompactSpace (CpSpace X)

/-- Discrete reflexivity of countable pseudocharacter in `C_p(X)` [qagt-v41n2-p75-tkachuk,
Problem 63, p. 42; Type A (ZFC)]. If `ψ(closure D) ≤ ℵ₀` for every discrete subspace
`D ⊆ C_p(X)`, must `ψ(C_p(X)) ≤ ℵ₀`? -/
def TkachukCpDiscretelyCountablePseudocharImpliesCountablePseudochar : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → topPseudocharacter (closure D) ≤ ℵ₀) →
    topPseudocharacter (CpSpace X) ≤ ℵ₀

/-- Discrete reflexivity of countable pseudocharacter in `C_p(K)` for compact `K`
[qagt-v41n2-p75-tkachuk, Problem 64, p. 42; Type A (ZFC)]. If `X` is compact Hausdorff and
`ψ(closure D) ≤ ℵ₀` for every discrete subspace `D ⊆ C_p(X)`, must `ψ(C_p(X)) ≤ ℵ₀`? -/
def TkachukCpCompactDiscretelyCountablePseudocharImpliesCountablePseudochar : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → topPseudocharacter (closure D) ≤ ℵ₀) →
    topPseudocharacter (CpSpace X) ≤ ℵ₀

/-- Discrete reflexivity of countable pseudocharacter in Lindelöf `Σ`-spaces in ZFC
[qagt-v41n2-p75-tkachuk, Problem 65, p. 43; Type A (ZFC)]. In ZFC, if `X` is a Lindelöf
`Σ`-space with `ψ(closure D) ≤ ℵ₀` for every discrete `D ⊆ X`, must `ψ(X) ≤ ℵ₀`? -/
def TkachukLindelofSigmaDiscretelyCountablePseudocharZfc : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsLindelofSigmaSpace X →
    (∀ D : Set X, IsDiscrete D → topPseudocharacter (closure D) ≤ ℵ₀) →
    topPseudocharacter X ≤ ℵ₀

/-- Cardinality bound `≤ 𝔠` for Lindelöf spaces discretely having a `G_δ`-diagonal
[qagt-v41n2-p75-tkachuk, Problem 66, p. 43; Type A (ZFC)]. If `X` is a Lindelöf Tychonoff space
and `closure D` has a `G_δ`-diagonal for every discrete `D ⊆ X`, must `#X ≤ 𝔠`? -/
def TkachukLindelofDiscretelyGDeltaDiagCardLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → LindelofSpace X →
    (∀ D : Set X, IsDiscrete D → HasGDeltaDiagonal (closure D)) →
    #X ≤ Cardinal.continuum.{0}

/-- Countable pseudocharacter of `C_p(K)` when closures of discrete sets have `G_δ`-diagonals
[qagt-v41n2-p75-tkachuk, Problem 67, p. 43; Type A (ZFC)]. If `X` is compact Hausdorff and
`closure D` has a `G_δ`-diagonal for every discrete `D ⊆ C_p(X)`, must `ψ(C_p(X)) ≤ ℵ₀`? -/
def TkachukCpCompactDiscretelyGDeltaDiagCountablePseudochar : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → HasGDeltaDiagonal (closure D)) →
    topPseudocharacter (CpSpace X) ≤ ℵ₀

/-- Countably compact `X` with dense Fréchet–Urysohn subspace in `C_p(X)` is scattered
[qagt-v41n2-p75-tkachuk, Problem 68, p. 44; Type A (ZFC)]. If `X` is countably compact Tychonoff
and `C_p(X)` has a dense Fréchet–Urysohn subspace, must `X` be scattered? -/
def TkachukCountablyCompactCpDenseFrechetImpliesScattered : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → CountablyCompactSpace X →
    (∃ D : Set (CpSpace X), Dense D ∧ FrechetUrysohnSpace D) → ScatteredSpace X

/-- Pseudocompact `X` with dense Fréchet–Urysohn subspace in `C_p(X)` is scattered
[qagt-v41n2-p75-tkachuk, Problem 69, p. 44; Type A (ZFC)]. If `X` is pseudocompact Tychonoff and
`C_p(X)` has a dense Fréchet–Urysohn subspace, must `X` be scattered? -/
def TkachukPseudocompactCpDenseFrechetImpliesScattered : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → PseudocompactSpace X →
    (∃ D : Set (CpSpace X), Dense D ∧ FrechetUrysohnSpace D) → ScatteredSpace X

/-- Dense subspace without nontrivial convergent sequences in `C_p(X)` for non-scattered compacta
[qagt-v41n2-p75-tkachuk, Problem 70, p. 45; Type A (ZFC)]. If `X` is a non-scattered compact
Hausdorff space, must `C_p(X)` have a dense subspace with no nontrivial convergent sequences? -/
def TkachukNonScatteredCompactCpDenseNoConvSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → ¬ ScatteredSpace X →
    ∃ D : Set (CpSpace X), Dense D ∧ ¬ HasNontrivialConvergentSequence D

/-- Dense subspace without nontrivial convergent sequences for non-scattered first-countable
compacta [qagt-v41n2-p75-tkachuk, Problem 71, p. 45; Type A (ZFC)]. If `X` is a non-scattered
first-countable compact Hausdorff space, must `C_p(X)` have a dense subspace with no nontrivial
convergent sequences? -/
def TkachukNonScatteredFirstCountableCompactCpDenseNoConvSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    FirstCountableTopology X → ¬ ScatteredSpace X →
    ∃ D : Set (CpSpace X), Dense D ∧ ¬ HasNontrivialConvergentSequence D

/-- Dense Fréchet–Urysohn subspace in `C_p(X)` for scattered spaces [qagt-v41n2-p75-tkachuk,
Problem 72, p. 45; Type A (ZFC)]. If `X` is a scattered Tychonoff space, must `C_p(X)` have a
dense Fréchet–Urysohn subspace? -/
def TkachukScatteredCpDenseFrechet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → ScatteredSpace X →
    ∃ D : Set (CpSpace X), Dense D ∧ FrechetUrysohnSpace D

/-- Dense Fréchet–Urysohn subspace in `C_p(X)` for pseudocompact scattered spaces
[qagt-v41n2-p75-tkachuk, Problem 73, p. 45; Type A (ZFC)]. If `X` is a pseudocompact scattered
Tychonoff space, must `C_p(X)` have a dense Fréchet–Urysohn subspace? -/
def TkachukPseudocompactScatteredCpDenseFrechet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → PseudocompactSpace X → ScatteredSpace X →
    ∃ D : Set (CpSpace X), Dense D ∧ FrechetUrysohnSpace D

/-- Dense Fréchet–Urysohn subspace in `C_p(X)` for countably compact scattered spaces
[qagt-v41n2-p75-tkachuk, Problem 74, p. 45; Type A (ZFC)]. If `X` is a countably compact
scattered Tychonoff space, must `C_p(X)` have a dense Fréchet–Urysohn subspace? -/
def TkachukCountablyCompactScatteredCpDenseFrechet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → CountablyCompactSpace X → ScatteredSpace X →
    ∃ D : Set (CpSpace X), Dense D ∧ FrechetUrysohnSpace D

/-- ZFC non-metrizable compactum with functionally countable punctured square
[qagt-v41n2-p75-tkachuk, Problem 75, p. 46; Type A (ZFC)]. Does there exist in ZFC a
non-metrizable compact Hausdorff space `X` whose punctured square `(X × X) \ Δ_X` is functionally
countable? -/
def TkachukZfcNonmetrizableCompactPuncturedSquareFuncCountable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ ¬ MetrizableSpace X ∧
    IsFunctionallyCountable {p : X × X | p.1 ≠ p.2}

/-- Separability of compacta with functionally countable punctured square
[qagt-v41n2-p75-tkachuk, Problem 76, p. 46; Type A (ZFC)]. If `X` is a compact Hausdorff space
such that `(X × X) \ Δ_X` is functionally countable, must `X` be separable? -/
def TkachukCompactPuncturedSquareFuncCountableSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    IsFunctionallyCountable {p : X × X | p.1 ≠ p.2} → SeparableSpace X

/-- Countable cellularity of `σ`-compact spaces with functionally countable punctured square
[qagt-v41n2-p75-tkachuk, Problem 77, p. 46; Type A (ZFC)]. If `X` is a `σ`-compact Tychonoff
space such that `(X × X) \ Δ_X` is functionally countable, must `c(X) ≤ ℵ₀`? -/
def TkachukSigmaCompactPuncturedSquareFuncCountableCcc : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → SigmaCompactSpace X →
    IsFunctionallyCountable {p : X × X | p.1 ≠ p.2} → topCellularity X ≤ ℵ₀

/-- Separability of LOTS with functionally countable punctured square [qagt-v41n2-p75-tkachuk,
Problem 78, p. 46; Type A (ZFC)]. If `X` is a linearly orderable topological space such that
`(X × X) \ Δ_X` is functionally countable, must `X` be separable? -/
def TkachukLotsPuncturedSquareFuncCountableSeparable : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X],
    (∃ o : LinearOrder X, @OrderTopology X t o.toPreorder) →
    IsFunctionallyCountable {p : X × X | p.1 ≠ p.2} → SeparableSpace X

/-- Caliber `ω₁` in a compactum implies `C_p(X)` is JCM [qagt-v41n2-p75-tkachuk, Problem 79,
p. 47; Type A (ZFC)]. If `X` is a compact Hausdorff space with caliber `ℵ₁`, must `C_p(X)` be
jointly metrizable on compacta? -/
def TkachukCompactCaliberAlephOneImpliesCpJcm : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    HasCaliber X OrdinalCombinatorics.OmegaOne → IsJCMSpace (CpSpace X)

/-- ZFC `σ`-compact space with JCM `C_p(X)` lacking caliber `ω₁` [qagt-v41n2-p75-tkachuk,
Problem 80, p. 48; Type A (ZFC)]. Does there exist in ZFC a `σ`-compact Tychonoff space `X` such
that `C_p(X)` is JCM yet `ℵ₁` is not a caliber of `X`? -/
def TkachukZfcSigmaCompactCpJcmNotCaliberAlephOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ SigmaCompactSpace X ∧ IsJCMSpace (CpSpace X) ∧
    ¬ HasCaliber X OrdinalCombinatorics.OmegaOne

/-- Double `C_p` preserves the JCM property [qagt-v41n2-p75-tkachuk, Problem 81, p. 48;
Type A (ZFC)]. If a Tychonoff space `X` is jointly metrizable on compacta, must `C_p(C_p(X))`
also be jointly metrizable on compacta? -/
def TkachukJcmImpliesCpCpJcm : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsJCMSpace X →
    IsJCMSpace (CpSpace (CpSpace X))

/-- Separation of the Banakh property between `C_p(X)` and `C_p(X, [0, 1])`
[qagt-v41n2-p75-tkachuk, Problem 82, p. 49; Type A (ZFC)]. Does there exist a Tychonoff space
`X` such that `C_p(X)` has the Banakh property while `C_p(X, [0, 1])` does not? -/
def TkachukCpBanakhNotCpIBanakh : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ HasBanakhProp (CpSpace X) ∧ ¬ HasBanakhProp (CpUnitInterval X)

/-- Does `C_p([0, 1], [0, 1])` have the Banakh property? [qagt-v41n2-p75-tkachuk, Problem 83,
p. 49; Type A (ZFC)]. Does the pointwise space `C_p([0, 1], [0, 1])` have the Banakh property? -/
def TkachukCpIntervalIntervalHasBanakhProp : Prop :=
  HasBanakhProp (CpUnitInterval (Set.Icc (0 : ℝ) 1))

/-- Banakh property of `C_p(X)` for first-countable pseudocompact non-scattered spaces
[qagt-v41n2-p75-tkachuk, Problem 84, p. 49; Type A (ZFC)]. If `X` is a first-countable
pseudocompact non-scattered Tychonoff space, must `C_p(X)` have the Banakh property? -/
def TkachukFirstCountablePseudocompactNonScatteredCpBanakh : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → FirstCountableTopology X →
    PseudocompactSpace X → ¬ ScatteredSpace X → HasBanakhProp (CpSpace X)

/-- Banakh property of `C_p(X)` for crowded countably compact spaces [qagt-v41n2-p75-tkachuk,
Problem 85, p. 49; Type A (ZFC)]. If `X` is a nonempty crowded countably compact Tychonoff space,
must `C_p(X)` have the Banakh property? -/
def TkachukCrowdedCountablyCompactCpBanakh : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → Nonempty X →
    (∀ x : X, ¬ IsOpen ({x} : Set X)) → CountablyCompactSpace X → HasBanakhProp (CpSpace X)

/-- Banakh property of `C_p(X, [0, 1])` for crowded countably compact spaces
[qagt-v41n2-p75-tkachuk, Problem 86, p. 49; Type A (ZFC)]. If `X` is a nonempty crowded
countably compact Tychonoff space, must `C_p(X, [0, 1])` have the Banakh property? -/
def TkachukCrowdedCountablyCompactCpIBanakh : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → Nonempty X →
    (∀ x : X, ¬ IsOpen ({x} : Set X)) → CountablyCompactSpace X → HasBanakhProp (CpUnitInterval X)

/-- Cofinally Polish `C_p(X, [0, 1])` is pseudocompact [qagt-v41n2-p75-tkachuk, Problem 87,
p. 52; Type A (ZFC)]. If `C_p(X, [0, 1])` is cofinally Polish, must it be pseudocompact? -/
def TkachukCpICofinallyPolishImpliesPseudocompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    IsCofinallyPolish (CpUnitInterval X) → PseudocompactSpace (CpUnitInterval X)

/-- Dense cofinally Polish subspace in `C_p(X, [0, 1])` implies pseudocompactness
[qagt-v41n2-p75-tkachuk, Problem 88, p. 52; Type A (ZFC)]. If `C_p(X, [0, 1])` has a dense
cofinally Polish subspace, must `C_p(X, [0, 1])` be pseudocompact? -/
def TkachukCpIDenseCofinallyPolishImpliesPseudocompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ D : Set (CpUnitInterval X), Dense D ∧ IsCofinallyPolish D) →
    PseudocompactSpace (CpUnitInterval X)

/-- Closedness of countable subsets implies `C_p(X, [0, 1])` is cofinally Polish
[qagt-v41n2-p75-tkachuk, Problem 89, p. 52; Type A (ZFC)]. If every countable subset of a
Tychonoff space `X` is closed, must `C_p(X, [0, 1])` be cofinally Polish? -/
def TkachukAllCountableClosedImpliesCpICofinallyPolish : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ C : Set X, C.Countable → IsClosed C) → IsCofinallyPolish (CpUnitInterval X)

/-- Closedness of countable subsets implies `C_p(X, [0, 1])` has a dense cofinally Polish
subspace [qagt-v41n2-p75-tkachuk, Problem 90, p. 52; Type A (ZFC)]. If every countable subset
of a Tychonoff space `X` is closed, must `C_p(X, [0, 1])` have a dense cofinally Polish
subspace? -/
def TkachukAllCountableClosedImpliesCpIDenseCofinallyPolish : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ C : Set X, C.Countable → IsClosed C) →
    ∃ D : Set (CpUnitInterval X), Dense D ∧ IsCofinallyPolish D

/-- `ℙ`-dominated `C_p(X, [0, 1])` is `K`-analytic [qagt-v41n2-p75-tkachuk, Problem 91, p. 52;
Type A (ZFC)]. If `C_p(X, [0, 1])` is dominated by the irrationals `ℕ → ℕ`, must `C_p(X, [0, 1])`
be `K`-analytic? -/
def TkachukCpIIrrationalsDominatedImpliesKAnalytic : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    IsDominatedBy (CpUnitInterval X) (ℕ → ℕ) → IsKAnalytic (CpUnitInterval X)

/-- `ℙ`-strongly-dominated `C_p(X, [0, 1])` forces `X` to be discrete [qagt-v41n2-p75-tkachuk,
Problem 92, p. 53; Type A (ZFC)]. If `C_p(X, [0, 1])` is strongly dominated by the irrationals
`ℕ → ℕ`, must `X` be discrete? -/
def TkachukCpIStronglyIrrationalsDominatedImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    IsStronglyDominatedBy (CpUnitInterval X) (ℕ → ℕ) → DiscreteTopology X

/-- `C_p(X, [0, 1])` dominated by a second-countable space is Lindelöf `Σ`
[qagt-v41n2-p75-tkachuk, Problem 93, p. 53; Type A (ZFC)]. If `C_p(X, [0, 1])` is dominated by a
second-countable space, must `C_p(X, [0, 1])` be a Lindelöf `Σ`-space? -/
def TkachukCpISecondCountableDominatedImpliesLindelofSigma : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ (Y : Type) (_ : TopologicalSpace Y),
      SecondCountableTopology Y ∧ IsDominatedBy (CpUnitInterval X) Y) →
    IsLindelofSigmaSpace (CpUnitInterval X)

/-- For Lindelöf `X`, `C_p(X, [0, 1])` dominated by a second-countable space is Lindelöf `Σ`
[qagt-v41n2-p75-tkachuk, Problem 94, p. 54; Type A (ZFC)]. If `X` is Lindelöf Tychonoff and
`C_p(X, [0, 1])` is dominated by a second-countable space, must `C_p(X, [0, 1])` be a Lindelöf
`Σ`-space? -/
def TkachukLindelofCpISecondCountableDominatedImpliesLindelofSigma : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → LindelofSpace X →
    (∃ (Y : Type) (_ : TopologicalSpace Y),
      SecondCountableTopology Y ∧ IsDominatedBy (CpUnitInterval X) Y) →
    IsLindelofSigmaSpace (CpUnitInterval X)

/-- `C_p(X, [0, 1])` strongly dominated by a second-countable space is Lindelöf `Σ`
[qagt-v41n2-p75-tkachuk, Problem 95, p. 54; Type A (ZFC)]. If `C_p(X, [0, 1])` is strongly
dominated by a second-countable space, must `C_p(X, [0, 1])` be a Lindelöf `Σ`-space? -/
def TkachukCpIStronglySecondCountableDominatedImpliesLindelofSigma : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ (Y : Type) (_ : TopologicalSpace Y),
      SecondCountableTopology Y ∧ IsStronglyDominatedBy (CpUnitInterval X) Y) →
    IsLindelofSigmaSpace (CpUnitInterval X)

/-- Countably compact `X` with `κ`-Fréchet–Urysohn `C_p(X)` has all countable subsets scattered
[qagt-v41n2-p75-tkachuk, Problem 96, p. 54; Type A (ZFC)]. If `X` is countably compact Tychonoff
and `C_p(X)` is `κ`-Fréchet–Urysohn, must every countable subset of `X` be scattered? -/
def TkachukCountablyCompactCpKappaFrechetImpliesCountableScattered : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → CountablyCompactSpace X →
    IsKappaFrechetUrysohn (CpSpace X) → ∀ C : Set X, C.Countable → ScatteredSpace C

/-- Star-countable `C_p(K)` for compact `K` is Lindelöf in ZFC [qagt-v41n2-p75-tkachuk,
Problem 97, p. 54; Type A (ZFC)]. In ZFC, if `X` is compact Hausdorff and `C_p(X)` is
star-countable (star-Lindelöf), must `C_p(X)` be Lindelöf? -/
def TkachukCompactCpStarCountableImpliesLindelofZfc : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    StarLindelofSpace (CpSpace X) → LindelofSpace (CpSpace X)

/-- Uniform homeomorphism of `C_p^*(X)` preserves pseudocompactness [qagt-v41n2-p75-tkachuk,
Problem 98, p. 54; Type A (ZFC)]. If `C_p^*(X)` and `C_p^*(Y)` are uniformly homeomorphic (in
the pointwise uniformity), must `X` be pseudocompact if and only if `Y` is pseudocompact? -/
def TkachukCpBoundedUnifHomeoPreservesPseudocompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreCpBoundedUnifHomeo X Y →
    (PseudocompactSpace X ↔ PseudocompactSpace Y)

/-- Linear homeomorphism of `C_p^*(X)` preserves countable compactness [qagt-v41n2-p75-tkachuk,
Problem 99, p. 55; Type A (ZFC)]. If `C_p^*(X)` and `C_p^*(Y)` are linearly homeomorphic and `X`
is countably compact, must `Y` be countably compact? -/
def TkachukCpBoundedLinHomeoPreservesCountablyCompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → AreCpBoundedLinHomeo X Y →
    CountablyCompactSpace X → CountablyCompactSpace Y

/-- Lindelöf scattered subspaces of Eberlein compacta are `σ`-compact [qagt-v41n2-p75-tkachuk,
Problem 100, p. 55; Type A (ZFC)]. If `X` is an Eberlein compact space and `Y ⊆ X` is a Lindelöf
scattered subspace, must `Y` be `σ`-compact? -/
def TkachukEberleinCompactLindelofScatteredSubspaceSigmaCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X),
    EberleinCompactSpace X → LindelofSpace Y → ScatteredSpace Y → SigmaCompactSpace Y

/-! ### 12. Dimension Theory of Alexandroff Spaces (Georgiou–Hattori–Megaritis–Sereti, QAGT 42) -/

/-- Universal Alexandroff `T₀`-space of weight `≤ τ` and `ind ≤ k` [qagt-v42n1-p1-georgiou,
Question 2.63, p. 14; Type A (ZFC)]. For every `k : ℕ` and infinite cardinal `τ`, does there
exist a universal space in the class of Alexandroff `T₀`-spaces of weight `≤ τ` with
`ind(X) ≤ k`? -/
def GeorgiouUniversalAlexandroffT0SmallIndLeK : Prop :=
  ∀ (k : ℕ) (τ : Cardinal.{0}), ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      IsAlexandroffSpace T ∧ T0Space T ∧ topWeight T ≤ τ ∧ SmallInductiveDimLe k T ∧
      ∀ (X : Type) [TopologicalSpace X],
        IsAlexandroffSpace X → T0Space X → topWeight X ≤ τ → SmallInductiveDimLe k X →
        ∃ e : X → T, IsEmbedding e

/-- Universal Alexandroff `T₀`-space of weight `≤ τ`, `ind ≤ k`, and full dimensional kernel
[qagt-v42n1-p1-georgiou, Question 2.64, p. 14; Type A (ZFC)]. For every `k : ℕ` and infinite
cardinal `τ`, does there exist a universal space in the class of Alexandroff `T₀`-spaces of
weight `≤ τ` with `ind(X) ≤ k` and `ind_x(X) = ind(X)` for all `x ∈ X`? -/
def GeorgiouUniversalAlexandroffT0SmallIndFullKernel : Prop :=
  ∀ (k : ℕ) (τ : Cardinal.{0}), ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      IsAlexandroffSpace T ∧ T0Space T ∧ topWeight T ≤ τ ∧ SmallInductiveDimLe k T ∧
      (∀ n : ℕ, ExactSmallInd n T → ∀ x : T, SmallIndAtLe n T x ∧
        (n = 0 ∨ ¬ SmallIndAtLe (n - 1) T x)) ∧
      ∀ (X : Type) [TopologicalSpace X],
        IsAlexandroffSpace X → T0Space X → topWeight X ≤ τ → SmallInductiveDimLe k X →
        (∀ n : ℕ, ExactSmallInd n X → ∀ x : X, SmallIndAtLe n X x ∧
          (n = 0 ∨ ¬ SmallIndAtLe (n - 1) X x)) →
        ∃ e : X → T, IsEmbedding e

/-- Universal Alexandroff `T₀`-space of weight `≤ τ`, `ind ≤ k`, and dense dimensional kernel
[qagt-v42n1-p1-georgiou, Question 2.65, p. 14; Type A (ZFC)]. For every `k : ℕ` and infinite
cardinal `τ`, does there exist a universal space in the class of Alexandroff `T₀`-spaces of
weight `≤ τ` with `ind(X) ≤ k` whose dimensional kernel `K(X)` is dense in `X`? -/
def GeorgiouUniversalAlexandroffT0SmallIndDenseKernel : Prop :=
  ∀ (k : ℕ) (τ : Cardinal.{0}), ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      IsAlexandroffSpace T ∧ T0Space T ∧ topWeight T ≤ τ ∧ SmallInductiveDimLe k T ∧
      (∀ n : ℕ, ExactSmallInd n T → Dense {x : T | SmallIndAtLe n T x ∧
        (n = 0 ∨ ¬ SmallIndAtLe (n - 1) T x)}) ∧
      ∀ (X : Type) [TopologicalSpace X],
        IsAlexandroffSpace X → T0Space X → topWeight X ≤ τ → SmallInductiveDimLe k X →
        (∀ n : ℕ, ExactSmallInd n X → Dense {x : X | SmallIndAtLe n X x ∧
          (n = 0 ∨ ¬ SmallIndAtLe (n - 1) X x)}) →
        ∃ e : X → T, IsEmbedding e

/-- Realizing all pairs `Ind = m ≤ n = ind` by Alexandroff `T₀`-spaces [qagt-v42n1-p1-georgiou,
Question 3.9, p. 15; Type A (ZFC)]. For all positive integers `m ≤ n`, does there exist an
Alexandroff `T₀`-space `X` with `Ind(X) = m` and `ind(X) = n`? -/
def GeorgiouAlexandroffT0ExactLargeAndSmallInd : Prop :=
  ∀ m n : ℕ, 0 < m → m ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactLargeInd m X ∧ ExactSmallInd n X

/-- Realizing `Ind(X) = m` with exact cardinality `n` of maximal-`Ind` closed sets
[qagt-v42n1-p1-georgiou, Question 3.38, p. 20; Type A (ZFC)]. For all positive integers `m, n`,
does there exist an Alexandroff `T₀`-space `X` with `Ind(X) = m` and exactly `n` closed subsets
`F` satisfying `Ind_F(X) = m`? -/
def GeorgiouAlexandroffT0LargeIndExactKernelCard : Prop :=
  ∀ m n : ℕ, 0 < m → 0 < n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactLargeInd m X ∧
      #{F : Set X | IsClosed F ∧ LargeIndAtClosedLe m X F ∧
        ¬ LargeIndAtClosedLe (m - 1) X F} = (n : Cardinal.{0})

/-- Universal Alexandroff `T₀`-space of weight `≤ τ` and `Ind ≤ k` [qagt-v42n1-p1-georgiou,
Question 3.40, p. 21; Type A (ZFC)]. For every `k : ℕ` and infinite cardinal `τ`, does there
exist a universal space in the class of Alexandroff `T₀`-spaces of weight `≤ τ` with
`Ind(X) ≤ k`? -/
def GeorgiouUniversalAlexandroffT0LargeIndLeK : Prop :=
  ∀ (k : ℕ) (τ : Cardinal.{0}), ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      IsAlexandroffSpace T ∧ T0Space T ∧ topWeight T ≤ τ ∧ LargeInductiveDimLe k T ∧
      ∀ (X : Type) [TopologicalSpace X],
        IsAlexandroffSpace X → T0Space X → topWeight X ≤ τ → LargeInductiveDimLe k X →
        ∃ e : X → T, IsEmbedding e

/-- Realizing all pairs `Ind = m ≤ n = dim` by Alexandroff `T₀`-spaces [qagt-v42n1-p1-georgiou,
Question 4.32, p. 26; Type A (ZFC)]. For all positive integers `m ≤ n`, does there exist an
Alexandroff `T₀`-space `X` with `Ind(X) = m` and `dim(X) = n`? -/
def GeorgiouAlexandroffT0ExactLargeIndAndCoveringDim : Prop :=
  ∀ m n : ℕ, 0 < m → m ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactLargeInd m X ∧ ExactCoveringDim n X

/-- Realizing all pairs `(ind, dim) = (m, n)` by Alexandroff `T₀`-spaces
[qagt-v42n1-p1-georgiou, Question 4.35, p. 26; Type A (ZFC)]. For all positive integers `m, n`,
does there exist an Alexandroff `T₀`-space `X` with `ind(X) = m` and `dim(X) = n`? -/
def GeorgiouAlexandroffT0ExactSmallIndAndCoveringDim : Prop :=
  ∀ m n : ℕ, 0 < m → 0 < n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactSmallInd m X ∧ ExactCoveringDim n X

/-- Universal Alexandroff `T₀`-space of weight `≤ τ` and `dim ≤ k` [qagt-v42n1-p1-georgiou,
Question 4.45, p. 28; Type A (ZFC)]. For every `k : ℕ` and infinite cardinal `τ`, does there
exist a universal space in the class of Alexandroff `T₀`-spaces of weight `≤ τ` with
`dim(X) ≤ k`? -/
def GeorgiouUniversalAlexandroffT0CoveringDimLeK : Prop :=
  ∀ (k : ℕ) (τ : Cardinal.{0}), ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      IsAlexandroffSpace T ∧ T0Space T ∧ topWeight T ≤ τ ∧ CoveringDimLe k T ∧
      ∀ (X : Type) [TopologicalSpace X],
        IsAlexandroffSpace X → T0Space X → topWeight X ≤ τ → CoveringDimLe k X →
        ∃ e : X → T, IsEmbedding e

/-- Realizing triples `dim(Q, X) = m ≤ dim*(Q, X) = n ≤ r-dim(Q, X) = k`
[qagt-v42n1-p1-georgiou, Question 5.17, p. 31; Type A (ZFC)]. For all positive integers
`m ≤ n ≤ k`, do there exist an Alexandroff `T₀`-space `X` and `Q ⊆ X` with `dim(Q, X) = m`,
`dim*(Q, X) = n`, and `r-dim(Q, X) = k`? -/
def GeorgiouAlexandroffT0ExactRelativeCoveringDims : Prop :=
  ∀ m n k : ℕ, 0 < m → m ≤ n → n ≤ k →
    ∃ (X : Type) (_ : TopologicalSpace X) (Q : Set X),
      IsAlexandroffSpace X ∧ T0Space X ∧
      RelDimLe m Q ∧ ¬ RelDimLe (m - 1) Q ∧
      RelDimStarLe n Q ∧ ¬ RelDimStarLe (n - 1) Q ∧
      RelRDimLe k Q ∧ ¬ RelRDimLe (k - 1) Q

/-- Universal pair `(Q_T, T)` for Alexandroff `T₀`-spaces of weight `≤ τ` with `r-dim(Q, X) ≤ k`
[qagt-v42n1-p1-georgiou, Question 5.29, p. 32; Type A (ZFC)]. For every `k : ℕ` and infinite
cardinal `τ`, does there exist a universal pair `(Q_T, T)` among subsets of Alexandroff
`T₀`-spaces of weight `≤ τ` with `r-dim(Q, X) ≤ k`? -/
def GeorgiouUniversalAlexandroffT0PairRelRDimLeK : Prop :=
  ∀ (k : ℕ) (τ : Cardinal.{0}), ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T) (QT : Set T),
      IsAlexandroffSpace T ∧ T0Space T ∧ topWeight T ≤ τ ∧ RelRDimLe k QT ∧
      ∀ (X : Type) [TopologicalSpace X] (QX : Set X),
        IsAlexandroffSpace X → T0Space X → topWeight X ≤ τ → RelRDimLe k QX →
        ∃ e : X → T, IsEmbedding e ∧ QX ⊆ e ⁻¹' QT

/-- Realizing all pairs `dim = m < n = dim_q` by Alexandroff `T₀`-spaces
[qagt-v42n1-p1-georgiou, Question 6.11, p. 36; Type A (ZFC)]. For all positive integers `m < n`,
does there exist an Alexandroff `T₀`-space `X` with `dim(X) = m` and `dim_q(X) = n`? -/
def GeorgiouAlexandroffT0ExactCoveringAndQuasiDim : Prop :=
  ∀ m n : ℕ, 0 < m → m < n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactCoveringDim m X ∧
      QuasiCoveringDimLe n X ∧ ¬ QuasiCoveringDimLe (n - 1) X

/-- Realizing all pairs `(ind, dim_q) = (m, n)` by Alexandroff `T₀`-spaces
[qagt-v42n1-p1-georgiou, Question 6.12, p. 36; Type A (ZFC)]. For all positive integers `m, n`,
does there exist an Alexandroff `T₀`-space `X` with `ind(X) = m` and `dim_q(X) = n`? -/
def GeorgiouAlexandroffT0ExactSmallIndAndQuasiDim : Prop :=
  ∀ m n : ℕ, 0 < m → 0 < n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactSmallInd m X ∧
      QuasiCoveringDimLe n X ∧ ¬ QuasiCoveringDimLe (n - 1) X

/-- Universal Alexandroff `T₀`-space of weight `≤ τ` and `dim_q ≤ k` [qagt-v42n1-p1-georgiou,
Question 6.18, p. 37; Type A (ZFC)]. For every `k : ℕ` and infinite cardinal `τ`, does there
exist a universal space in the class of Alexandroff `T₀`-spaces of weight `≤ τ` with
`dim_q(X) ≤ k`? -/
def GeorgiouUniversalAlexandroffT0QuasiDimLeK : Prop :=
  ∀ (k : ℕ) (τ : Cardinal.{0}), ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      IsAlexandroffSpace T ∧ T0Space T ∧ topWeight T ≤ τ ∧ QuasiCoveringDimLe k T ∧
      ∀ (X : Type) [TopologicalSpace X],
        IsAlexandroffSpace X → T0Space X → topWeight X ≤ τ → QuasiCoveringDimLe k X →
        ∃ e : X → T, IsEmbedding e

/-- Universal Alexandroff `T₀`-space of weight `≤ τ` and `Dind ≤ k` [qagt-v42n1-p1-georgiou,
Question 7.34, p. 41; Type A (ZFC)]. For every `k : ℕ` and infinite cardinal `τ`, does there
exist a universal space in the class of Alexandroff `T₀`-spaces of weight `≤ τ` with
`Dind(X) ≤ k`? -/
def GeorgiouUniversalAlexandroffT0DindLeK : Prop :=
  ∀ (k : ℕ) (τ : Cardinal.{0}), ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      IsAlexandroffSpace T ∧ T0Space T ∧ topWeight T ≤ τ ∧ DindLe k T ∧
      ∀ (X : Type) [TopologicalSpace X],
        IsAlexandroffSpace X → T0Space X → topWeight X ≤ τ → DindLe k X →
        ∃ e : X → T, IsEmbedding e

/-! ### 13. Strengthening of De Groot's Inequality (Bella, QAGT 42(2)) -/

/-- Bella's Hausdorff strengthening of de Groot's inequality [qagt-v42n2-p65-bella, Question 0.1,
p. 3; Type A (ZFC)]. Does every Hausdorff space `X` satisfy `|X| ≤ hL(X)^{F(X) ψ(X)}` (with
cardinal functions floored at `ℵ₀`)? -/
def BellaHausdorffStrengthenedDeGrootInequality : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X →
    #X ≤ (max ℵ₀ (topHereditaryLindelof X)) ^
      (max ℵ₀ (freeSeqNumber X) * max ℵ₀ (topPseudocharacter X))

/-! ### 14. Products of Minimal Groups (Dikranjan–He–Peng, QAGT 42(2)) -/

/-- Every abelian group is minimizable modulo compact [qagt-v42n2-p75-dikranjan, Question 2.3,
p. 9; Type A (ZFC)]. Is every abelian group algebraically isomorphic to `H / K` for some minimal
abelian Hausdorff topological group `H` and compact subgroup `K ≤ H`? -/
def DikranjanHePengEveryAbelianMinimizableModCompact : Prop :=
  ∀ (G : Type) [CommGroup G], IsMinimizableModuloCompact G

/-- Minimizability modulo compact of the Prüfer groups `ℤ(p^∞)` [qagt-v42n2-p75-dikranjan,
Question 2.4, p. 9; Type A (ZFC)]. Does there exist a prime `p` for which the Prüfer `p`-group
`ℤ(p^∞)` is minimizable modulo compact? -/
def DikranjanHePengPruferGroupMinimizableModCompact : Prop :=
  ∃ (p : ℕ) (G : Type) (_ : CommGroup G), IsPruferGroup p G ∧ IsMinimizableModuloCompact G

/-- Arbitrary powers of complete minimal groups are minimal [qagt-v42n2-p75-dikranjan,
Question 3.19(i), p. 15; Type A (ZFC)]. Is every power `I → G` of a Raĭkov-complete minimal
Hausdorff topological group `G` minimal? -/
def DikranjanHePengArbitraryPowersCompleteMinimalGroups : Prop :=
  ∀ (G I : Type) [Group G] [TopologicalSpace G],
    IsMinimalGroup G → IsRaikovCompleteGroup G → IsMinimalGroup (I → G)

/-- Arbitrary products of locally compact minimal groups are minimal [qagt-v42n2-p75-dikranjan,
Question 3.19(ii), p. 15; Type A (ZFC)]. Is every direct product `∏ i, G_i` of locally compact
minimal Hausdorff topological groups minimal? -/
def DikranjanHePengArbitraryProductsLocallyCompactMinimalGroups : Prop :=
  ∀ (I : Type) (G : I → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)],
    (∀ i, IsMinimalGroup (G i) ∧ LocallyCompactSpace (G i)) →
    IsMinimalGroup (∀ i, G i)

/-- Non-attainment of the supremum `κ = sup{κ(G) | G minimal abelian}` [qagt-v42n2-p75-dikranjan,
Question 4.20(e), p. 21; Type C (Consistency)]. Is it consistent with ZFC that the supremum
`κ` of critical powers of minimality of minimal abelian groups is strictly greater than `κ(G)`
for every minimal abelian group `G`? -/
def DikranjanHePengCritPowerMinimalitySupNotAttained : Prop :=
  let κ : Cardinal.{0} := sSup {c : Cardinal.{0} | ∃ (G : Type) (_ : CommGroup G)
    (_ : TopologicalSpace G), IsMinimalGroup G ∧ critPowerMinimality G = c}
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G], IsMinimalGroup G →
    critPowerMinimality G < κ

/-- Critical power of minimality for `σ`-compact abelian groups is countable
[qagt-v42n2-p75-dikranjan, Problem 4.21, p. 21; Type A (ZFC)]. Does every `σ`-compact minimal
abelian Hausdorff topological group satisfy `κ(G) ≤ ℵ₀`? -/
def DikranjanHePengSigmaCompactAbelianCritPowerCountable : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsMinimalGroup G → SigmaCompactSpace G → critPowerMinimality G ≤ ℵ₀

/-- Minimal pseudocompact abelian group with `1 < κ(G) < 𝔠 ≤ w(G)` [qagt-v42n2-p75-dikranjan,
Question 5.6(c), p. 22; Type A (ZFC)]. Does there exist a minimal pseudocompact abelian Hausdorff
topological group `G` satisfying `1 < κ(G) < 𝔠 ≤ w(G)`? -/
def DikranjanHePengPseudocompactMinimalCritPowerBetweenOneAndCWeightGeC : Prop :=
  ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsMinimalGroup G ∧ PseudocompactSpace G ∧
    1 < critPowerMinimality G ∧ critPowerMinimality G < Cardinal.continuum.{0} ∧
    Cardinal.continuum.{0} ≤ topWeight G

/-- ZFC realization of every finite `κ(G) = n + 1` by pseudocompact abelian groups
[qagt-v42n2-p75-dikranjan, Question 5.7(A), p. 22; Type A (ZFC)]. Does there exist in ZFC, for
every `n ≥ 1`, a minimal pseudocompact abelian Hausdorff group `G` with `κ(G) = n + 1`? -/
def DikranjanHePengZfcPseudocompactAbelianFiniteCritPower : Prop :=
  ∀ n : ℕ, 0 < n →
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsMinimalGroup G ∧ PseudocompactSpace G ∧
      critPowerMinimality G = ((n + 1 : ℕ) : Cardinal.{0})

/-- Realizing `κ(G) = n + 1` by strongly pseudocompact abelian groups under `2^{ℵ₁} = 𝔠`
[qagt-v42n2-p75-dikranjan, Question 5.7(B), p. 22; Type C (Consistency)]. Assuming `2^{ℵ₁} = 𝔠`,
for every `n ≥ 1`, does there exist a strongly pseudocompact abelian group `G` such that
`G^n` is totally minimal while `G^{n+1}` is not minimal? The source asks this under 2^ℵ₁ = 𝔠; the
statement here drops that hypothesis, so a proof from it shows the statement consistent. -/
def DikranjanHePengStronglyPseudocompactFiniteCritPowerUnderTwoPowAleph1EqC : Prop :=
  ∀ n : ℕ, 0 < n →
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsStronglyPseudocompactGroup G ∧
      IsTotallyMinimalGroup (Fin n → G) ∧ ¬ IsMinimalGroup (Fin (n + 1) → G)

/-- Equality `ϱ_s = 𝔠` for strongly pseudocompact abelian groups in ZFC
[qagt-v42n2-p75-dikranjan, Question 5.7(C), p. 22; Type A (ZFC)]. Does the supremum `ϱ_s` of
`κ(G)` over strongly pseudocompact minimal abelian groups equal `𝔠` in ZFC? -/
def DikranjanHePengStronglyPseudocompactCritPowerSupEqCZfc : Prop :=
  sSup {c : Cardinal.{0} | ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsMinimalGroup G ∧ IsStronglyPseudocompactGroup G ∧ critPowerMinimality G = c} =
    Cardinal.continuum.{0}

/-- Non-abelian quotient `G / c(G)` of a countably compact minimal group is minimal
[qagt-v42n2-p75-dikranjan, Question 5.10, p. 24; Type A (ZFC)]. If `G` is a (not necessarily
abelian) countably compact minimal Hausdorff topological group, must the quotient `G / c(G)` by
the connected component of `1` be minimal? -/
def DikranjanHePengNonAbelianCountablyCompactMinimalQuotientByComponent : Prop :=
  ∀ (G Q : Type) [Group G] [TopologicalSpace G] [Group Q] [TopologicalSpace Q] (φ : G →* Q),
    IsMinimalGroup G → CountablyCompactSpace G →
    IsTopologicalGroup Q → T2Space Q → Continuous φ → IsOpenMap φ → Surjective φ →
    (∀ x : G, φ x = 1 ↔ ∃ C : Set G, IsConnected C ∧ (1 : G) ∈ C ∧ x ∈ C) →
    IsMinimalGroup Q

/-- Criterion for perfect local `q*`-minimality via individual `p`-adic factors `(ℤ, τ_p)`
[qagt-v42n2-p75-dikranjan, Question 6.16, p. 31; Type A (ZFC)]. For an abelian Hausdorff
topological group `G`, is local `q*`-minimality of `G × ∏_p (ℤ, τ_p)` equivalent to local
`q*`-minimality of `G × (ℤ, τ_p)` for every prime `p`? -/
def DikranjanHePengLocallyQStarMinimalProductWithAllPAdicIntegers : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G]
    (Z : {p : ℕ // IsPrimeNat p} → Type)
    [∀ p, CommGroup (Z p)] [∀ p, TopologicalSpace (Z p)],
    IsTopologicalGroup G → T2Space G →
    (∀ p, ∃ e : ℤ ≃ Z p, (∀ a b : ℤ, e (a + b) = e a * e b) ∧
      @Continuous ℤ (Z p) (pAdicIntTop p.val) _ e ∧
      @Continuous (Z p) ℤ _ (pAdicIntTop p.val) e.symm) →
    (IsLocallyQStarMinimalGroup (G × ∀ p, Z p) ↔
      ∀ p, IsLocallyQStarMinimalGroup (G × Z p))

/-! ### 15. Universal Normal Spaces by Density and Weak Density (Beshimov et al., QAGT 44(1)) -/

/-- Universal normal `T₁`-space of density `≤ τ` [qagt-v44n1-p1-b, Problem 2.21, p. 9;
Type A (ZFC)]. For every infinite cardinal `τ`, does there exist a universal space in the class
of all normal `T₁`-spaces of density at most `τ`? -/
def BeshimovUniversalNormalSpaceBoundedDensity : Prop :=
  ∀ τ : Cardinal.{0}, ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      NormalSpace T ∧ T1Space T ∧ topDensity T ≤ τ ∧
      ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X → topDensity X ≤ τ →
        ∃ e : X → T, IsEmbedding e

/-- Universal normal `T₁`-space of weak density `≤ τ` [qagt-v44n1-p1-b, Problem 2.29, p. 10;
Type A (ZFC)]. For every infinite cardinal `τ`, does there exist a universal space in the class
of all normal `T₁`-spaces of weak density at most `τ`? -/
def BeshimovUniversalNormalSpaceBoundedWeakDensity : Prop :=
  ∀ τ : Cardinal.{0}, ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      NormalSpace T ∧ T1Space T ∧ HasWeakDensityLe T τ ∧
      ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X → HasWeakDensityLe X τ →
        ∃ e : X → T, IsEmbedding e

/-! ### 16. Better Subtopologies (Arhangel'skii–Buzyakova, QAGT 44(2)) -/

/-- Countable pseudocharacter space condensing onto an ordinal subspace but not a first-countable
one [qagt-v44n2-p63-arhangel-skii, Questions 2.4 & 2.6, pp. 4–5; Type A (ZFC)]. Does there exist
a Tychonoff space `X` of countable pseudocharacter that admits a continuous bijection onto a
subspace of an ordinal, yet admits no continuous bijection onto any first-countable subspace of
an ordinal? -/
def ArhangelskiiBuzyakovaCountablePseudocharOrdinalSubspaceNotC1 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ topPseudocharacter X ≤ ℵ₀ ∧
    (∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      IsSubspaceOfOrdinal Y ∧ Continuous f ∧ Bijective f) ∧
    ¬ ∃ (Z : Type) (_ : TopologicalSpace Z) (g : X → Z),
      IsSubspaceOfOrdinal Z ∧ FirstCountableTopology Z ∧ Continuous g ∧ Bijective g

/-- Zero-dimensional countable pseudocharacter space condensing onto an ordinal subspace
[qagt-v44n2-p63-arhangel-skii, Question 2.6 (`ind = 0`), p. 5; Type A (ZFC)]. If a Tychonoff
space `X` with `ψ(X) ≤ ℵ₀` and `ind(X) = 0` admits a continuous bijection onto a subspace of an
ordinal, must it admit a continuous bijection onto a first-countable subspace of an ordinal? -/
def ArhangelskiiBuzyakovaZeroDimCountablePseudocharOrdinalSubspaceC1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → topPseudocharacter X ≤ ℵ₀ →
    SmallInductiveDimLe 0 X →
    (∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      IsSubspaceOfOrdinal Y ∧ Continuous f ∧ Bijective f) →
    ∃ (Z : Type) (_ : TopologicalSpace Z) (g : X → Z),
      IsSubspaceOfOrdinal Z ∧ FirstCountableTopology Z ∧ Continuous g ∧ Bijective g

/-- Locally compact space condensing onto a separable space condenses onto a separable compactum
[qagt-v44n2-p63-arhangel-skii, Question 2.7, p. 5; Type A (ZFC)]. If a locally compact Hausdorff
space `X` admits a continuous bijection onto a separable Hausdorff space, must `X` admit a
continuous bijection onto a separable compact Hausdorff space? -/
def ArhangelskiiBuzyakovaLocallyCompactOntoSeparableOntoSeparableCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], LocallyCompactSpace X → T2Space X →
    (∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      T2Space Y ∧ SeparableSpace Y ∧ Continuous f ∧ Bijective f) →
    ∃ (K : Type) (_ : TopologicalSpace K) (g : X → K),
      CompactSpace K ∧ T2Space K ∧ SeparableSpace K ∧ Continuous g ∧ Bijective g

/-- Topological group condensing onto a compactum condenses onto a compact group
[qagt-v44n2-p63-arhangel-skii, Question 2.8 (compact), p. 5; Type A (ZFC)]. If a Hausdorff
topological group `G` admits a continuous bijection onto a compact Hausdorff space, must `G`
admit a continuous bijection onto a compact Hausdorff topological group? -/
def ArhangelskiiBuzyakovaGroupOntoCompactOntoCompactGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    (∃ (K : Type) (_ : TopologicalSpace K) (f : G → K),
      CompactSpace K ∧ T2Space K ∧ Continuous f ∧ Bijective f) →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (g : G → H),
      IsTopologicalGroup H ∧ CompactSpace H ∧ T2Space H ∧ Continuous g ∧ Bijective g

/-- Topological group condensing onto a paracompact space condenses onto a paracompact group
[qagt-v44n2-p63-arhangel-skii, Question 2.8 (paracompact), p. 5; Type A (ZFC)]. If a Hausdorff
topological group `G` admits a continuous bijection onto a paracompact Hausdorff space, must `G`
admit a continuous bijection onto a paracompact Hausdorff topological group? -/
def ArhangelskiiBuzyakovaGroupOntoParacompactOntoParacompactGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    (∃ (Y : Type) (_ : TopologicalSpace Y) (f : G → Y),
      ParacompactSpace Y ∧ T2Space Y ∧ Continuous f ∧ Bijective f) →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (g : G → H),
      IsTopologicalGroup H ∧ ParacompactSpace H ∧ T2Space H ∧ Continuous g ∧ Bijective g

/-- Topological group condensing onto a Čech-complete space condenses onto a Čech-complete group
[qagt-v44n2-p63-arhangel-skii, Question 2.8 (Čech-complete), p. 5; Type A (ZFC)]. If a Hausdorff
topological group `G` admits a continuous bijection onto a Čech-complete space, must `G` admit a
continuous bijection onto a Čech-complete Hausdorff topological group? -/
def ArhangelskiiBuzyakovaGroupOntoCechCompleteOntoCechCompleteGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    (∃ (Y : Type) (_ : TopologicalSpace Y) (f : G → Y),
      IsCechComplete Y ∧ Continuous f ∧ Bijective f) →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (g : G → H),
      IsTopologicalGroup H ∧ IsCechComplete H ∧ Continuous g ∧ Bijective g

/-- Topological group condensing onto a compactum is itself paracompact
[qagt-v44n2-p63-arhangel-skii, Question 2.8 (paracompactness of `G`), p. 5; Type A (ZFC)]. If a
Hausdorff topological group `G` admits a continuous bijection onto a compact Hausdorff space,
must `G` itself be paracompact? -/
def ArhangelskiiBuzyakovaGroupOntoCompactIsParacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    (∃ (K : Type) (_ : TopologicalSpace K) (f : G → K),
      CompactSpace K ∧ T2Space K ∧ Continuous f ∧ Bijective f) →
    ParacompactSpace G

/-! ### 17. Locally Compact Minimal Group Embeddings (Dikranjan, QAGT 44(2)) -/

/-- Every locally compact group is a group retract of a locally compact minimal group
[qagt-v44n2-p69-dikranjan, Section A.3, p. 24; Type A (ZFC)]. Is every locally compact Hausdorff
topological group a topological group retract of some locally compact minimal Hausdorff
topological group? -/
def DikranjanLocallyCompactGroupRetractOfLocallyCompactMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LocallyCompactSpace G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M) (ι : G →* M) (r : M →* G),
      IsMinimalGroup M ∧ LocallyCompactSpace M ∧
      IsEmbedding (ι : G → M) ∧ Continuous r ∧ ∀ g : G, r (ι g) = g

/-- Every locally compact group is a quotient of a locally compact minimal group
[qagt-v44n2-p69-dikranjan, Section A.3, p. 24; Type A (ZFC)]. Is every locally compact Hausdorff
topological group a topological quotient of some locally compact minimal Hausdorff topological
group? -/
def DikranjanLocallyCompactGroupQuotientOfLocallyCompactMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LocallyCompactSpace G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M) (q : M →* G),
      IsMinimalGroup M ∧ LocallyCompactSpace M ∧
      Continuous q ∧ IsOpenMap q ∧ Surjective q

/-- Every locally compact group is a topological subgroup of a locally compact minimal group
[qagt-v44n2-p69-dikranjan, Section A.3, p. 24; Type A (ZFC)]. Does every locally compact
Hausdorff topological group embed as a topological subgroup of some locally compact minimal
Hausdorff topological group? -/
def DikranjanLocallyCompactGroupSubgroupOfLocallyCompactMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LocallyCompactSpace G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M) (ι : G →* M),
      IsMinimalGroup M ∧ LocallyCompactSpace M ∧ IsEmbedding (ι : G → M)

/-! ### Follow-up formulations for faithful-as-printed statements -/

/-- Realizing `Ind(X) = m` with exact cardinality `n ≥ 2` of maximal-`Ind` closed sets
(follow-up to `TBE-OP-4780`, excluding the `m = 1, n = 1` clopen-complement obstruction)
[qagt-v42n1-p1-georgiou, Question 3.38, p. 20; Type A (ZFC)]. For all positive integers `m ≥ 1`
and `n ≥ 2`, does there exist an Alexandroff `T₀`-space `X` with `Ind(X) = m` and exactly `n`
closed subsets `F` satisfying `Ind_F(X) = m`? -/
def GeorgiouAlexandroffT0LargeIndExactKernelCardGeTwo : Prop :=
  ∀ m n : ℕ, 0 < m → 2 ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactLargeInd m X ∧
      #{F : Set X | IsClosed F ∧ LargeIndAtClosedLe m X F ∧
        ¬ LargeIndAtClosedLe (m - 1) X F} = (n : Cardinal.{0})

/-- Realizing `Ind(X) = m ≥ 2` with exact cardinality `n ≥ 1` of maximal-`Ind` closed sets
(follow-up to `TBE-OP-4780`, excluding the `m = 1, n = 1` clopen-complement obstruction)
[qagt-v42n1-p1-georgiou, Question 3.38, p. 20; Type A (ZFC)]. For all integers `m ≥ 2` and
`n ≥ 1`, does there exist an Alexandroff `T₀`-space `X` with `Ind(X) = m` and exactly `n` closed
subsets `F` satisfying `Ind_F(X) = m`? -/
def GeorgiouAlexandroffT0LargeIndGeTwoExactKernelCard : Prop :=
  ∀ m n : ℕ, 2 ≤ m → 0 < n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsAlexandroffSpace X ∧ T0Space X ∧ ExactLargeInd m X ∧
      #{F : Set X | IsClosed F ∧ LargeIndAtClosedLe m X F ∧
        ¬ LargeIndAtClosedLe (m - 1) X F} = (n : Cardinal.{0})

/-! ### Follow-up: nowhere dense closed subspaces of the Hilbert cube -/

/-- Closed nowhere dense subspaces of the Hilbert cube are groupwise embedded
[qagt-v40n2-p107-arhangel-skii, Question 4.2 restricted to sets with empty interior, p. 5;
Type A (ZFC)]. Is every closed subset `X` of the Hilbert cube `[0, 1]^ℕ` with empty interior
groupwise embedded in `[0, 1]^ℕ`? -/
def ArhangelskiiVanMillHilbertCubeNowhereDenseClosedGroupwise : Prop :=
  ∀ X : Set (ℕ → Set.Icc (0 : ℝ) 1), IsClosed X → interior X = ∅ → IsGroupwiseEmbedded X

/-! ### Follow-up: Fréchet–Urysohn and sequential spaces not embeddable in sequential groups -/

/-- Countable regular Fréchet–Urysohn space not embeddable in any sequential group
[qagt-v41n1-p29-hrusak, Question 20(a) for Fréchet–Urysohn spaces, p. 41; Type A (ZFC)]. Does
there exist in ZFC a countable regular `T₁` Fréchet–Urysohn space that does not embed into any
sequential Hausdorff topological group? -/
def HrusakShibakovCountableRegularFrechetNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧ RegularSpace X ∧ T1Space X ∧ FrechetUrysohnSpace X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

/-- Countable regular sequential space not embeddable in any sequential group
[qagt-v41n1-p29-hrusak, Question 20(a) for sequential spaces, p. 41; Type A (ZFC)]. Does there
exist in ZFC a countable regular `T₁` sequential space that does not embed into any sequential
Hausdorff topological group? -/
def HrusakShibakovCountableRegularSequentialNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧ RegularSpace X ∧ T1Space X ∧ SequentialSpace X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

/-- Normal Fréchet–Urysohn space not embeddable in any sequential group [qagt-v41n1-p29-hrusak,
Question 20(b) for Fréchet–Urysohn spaces, p. 41; Type A (ZFC)]. Does there exist in ZFC a
normal `T₁` Fréchet–Urysohn space that does not embed into any sequential Hausdorff topological
group? -/
def HrusakShibakovNormalFrechetNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ FrechetUrysohnSpace X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

/-- Normal sequential space not embeddable in any sequential group [qagt-v41n1-p29-hrusak,
Question 20(b) for sequential spaces, p. 41; Type A (ZFC)]. Does there exist in ZFC a normal
`T₁` sequential space that does not embed into any sequential Hausdorff topological group? -/
def HrusakShibakovNormalSequentialNotEmbedInSeqGroupZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ SequentialSpace X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ SequentialSpace G ∧ IsEmbedding e

end TopologyByExample.OpenProblems.QagtPartQ3
