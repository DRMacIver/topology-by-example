/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Precaliber.Toolkit
public import TopologyByExample.Forcing.Sequence.Finite
public import TopologyByExample.Theorems.IndependentSplitting.Traces
import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.Principles.Sentences

/-!
# The independent splitting principle in a transitive model

Let `O` be the set of countable ordinals of a transitive model `M`. An *indexing* is a set `e` of
the model which codes injections of the members of `O` into `ω`. A set `h` of pairs `(γ, n)` codes
a set of numbers for each `γ ∈ O`. The covering relation `CoversBy O e h F T β` speaks about all
traces, not only about those in the model. It is absolute, because it has a finite certificate in
the model (`coversBy_iff_exists`).

The principle for the model says that there are an indexing and a set `g` of codes of nodes such
that each branch `(s, r)` of the model has the covering property for all stationary sets of the
model. It is expressed by a closed sentence of set theory.

* `IsIndexing`, `idx`: indexings;
* `CoversBy`, `coversBy_iff_exists`: the covering relation, and its finite certificates;
* `StationaryCoveringIn`: the covering property for all stationary sets of the model;
* `IndependentSplittingIn`, `IndependentSplittingIn.exists_sentence`: the principle.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel
open TopologyByExample.Forcing (rnd_pureDelta0_pairPairMem)
open TopologyByExample.Forcing (isOrdinal_omega)

/-- The set `e` codes injections of the members of `O` into `ω`: the triple `((γ, η), n)` belongs
to `e` if `n` is the number of `η ∈ γ`. -/
structure IsIndexing (O e : ZFSet.{u}) : Prop where
  /-- Each predecessor has exactly one number. -/
  exists_unique : ∀ γ ∈ O, ∀ η ∈ γ, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair γ η) n ∈ e ∧
    ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair γ η) m ∈ e → m = n
  /-- Different predecessors have different numbers. -/
  injective : ∀ γ ∈ O, ∀ η ∈ γ, ∀ ζ ∈ γ, ∀ n ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair γ η) n ∈ e → ZFSet.pair (ZFSet.pair γ ζ) n ∈ e → η = ζ

/-- The number of `η` among the predecessors of `γ`. -/
noncomputable def idx (e γ η : ZFSet.{u}) : ℕ :=
  sInf {n | ZFSet.pair (ZFSet.pair γ η) (zfNat n) ∈ e}

/-- The covering relation for traces in `O`, for the indexing `e` and the sets of numbers coded
by `h`. -/
def CoversBy (O e h F T β : ZFSet.{u}) : Prop :=
  Covers {x | x ∈ O} (· ∈ ·) (idx e) (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h) {x | x ∈ F} {x | x ∈ T}
    β

section Index

variable {O e h F T β γ η : ZFSet.{u}}

theorem IsIndexing.pair_mem_iff (he : IsIndexing O e) (hγ : γ ∈ O) (hη : η ∈ γ) {n : ℕ} :
    ZFSet.pair (ZFSet.pair γ η) (zfNat n) ∈ e ↔ idx e γ η = n := by
  obtain ⟨n', hn', h1, h2⟩ := he.exists_unique γ hγ η hη
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'
  have h3 {m : ℕ} : ZFSet.pair (ZFSet.pair γ η) (zfNat m) ∈ e ↔ m = k :=
    ⟨fun h ↦ zfNat_injective (h2 _ (zfNat_mem_omega m) h), fun h ↦ h ▸ h1⟩
  have h4 : idx e γ η = k := h3.mp (Nat.sInf_mem
    (s := {n | ZFSet.pair (ZFSet.pair γ η) (zfNat n) ∈ e}) ⟨k, h1⟩)
  rw [h3, h4, eq_comm]

theorem IsIndexing.idx_injective (he : IsIndexing O e) (hγ : γ ∈ O) (hη : η ∈ γ)
    {ζ : ZFSet.{u}} (hζ : ζ ∈ γ) (h : idx e γ η = idx e γ ζ) : η = ζ :=
  he.injective γ hγ η hη ζ hζ _ (zfNat_mem_omega _) ((he.pair_mem_iff hγ hη).mpr rfl)
    ((he.pair_mem_iff hγ hζ).mpr h.symm)

/-- Only finitely many predecessors have numbers below a given one. -/
theorem IsIndexing.finite_lt (he : IsIndexing O e) (hγ : γ ∈ O) (n : ℕ) :
    {ζ | ζ ∈ γ ∧ idx e γ ζ < n}.Finite :=
  Set.Finite.of_finite_image (f := idx e γ) ((Set.finite_lt_nat n).subset (by
    rintro _ ⟨ζ, h, rfl⟩
    exact h.2)) fun _ h1 _ h2 h ↦ he.idx_injective hγ h1.1 h2.1 h

theorem IsIndexing.finiteToOne (he : IsIndexing O e) :
    FiniteToOne {x | x ∈ O} (· ∈ ·) (idx e) :=
  fun γ hγ η _ ↦ (he.finite_lt hγ (idx e γ η)).subset fun _ h ↦ h.2

/-- Finitely many members of a set are enough to cover the traces which contain `β`. -/
theorem exists_finite_of_covers {M : Set ZFSet.{u}} [TransitiveModel M] (he : IsIndexing O e)
    (hO : O ∈ M) {S : ZFSet.{u}} (hS : S ⊆ O) (hβ : β ∈ O) (hc : CoversBy O e h F S β) :
    ∃ T ∈ finSubsetsIn M O, T ⊆ S ∧ CoversBy O e h F T β := by
  obtain ⟨T, h1, h2⟩ := Covers.exists_finset he.finiteToOne hc hβ hS
  obtain ⟨T', h3, h4⟩ := CccPrecaliber.exists_finite_mem hO T fun x hx ↦ hS (h1 hx)
  refine ⟨T', h3, fun x hx ↦ h1 ((h4 x).mp hx), ?_⟩
  have h5 : {x | x ∈ T'} = (T : Set ZFSet.{u}) := Set.ext h4
  rwa [CoversBy, h5]

end Index

/-! ### Certificates -/

/-- The finite form of `Hits`, with bounded quantifiers. The set `w` stands for `ω`. -/
def HitsAt (w O e h K A γ : ZFSet.{u}) : Prop :=
  ∃ η ∈ A, η ∈ γ ∧ ∃ n ∈ w, ZFSet.pair (ZFSet.pair γ η) n ∈ e ∧ ZFSet.pair γ n ∈ h ∧
    ∀ ζ ∈ O, ζ ∈ γ → ∀ m ∈ n, ZFSet.pair (ZFSet.pair γ ζ) m ∈ e → ζ ∈ K ∧ ζ ∉ A

/-- The set `K` is a certificate for the covering relation. -/
def Certifies (M : Set ZFSet.{u}) (w O e h F T β K : ZFSet.{u}) : Prop :=
  β ∈ K ∧ ∀ A ∈ M, A ⊆ K → β ∈ A → (∀ γ ∈ K, HitsAt w O e h K A γ → γ ∈ A) →
    (∃ η ∈ F, η ∈ A) ∨ ∃ γ ∈ T, HitsAt w O e h K A γ

section Certificates

variable {M : Set ZFSet.{u}} [TransitiveModel M] {O e h F T β γ K A : ZFSet.{u}}

omit [TransitiveModel M] in
theorem hitsAt_iff (he : IsIndexing O e) (hγ : γ ∈ O) :
    HitsAt ZFSet.omega O e h K A γ ↔ HitsOn {x | x ∈ O} (· ∈ ·) (idx e)
      (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h) {x | x ∈ K} {x | x ∈ A} γ := by
  refine exists_congr fun η ↦ and_congr_right fun _ ↦ and_congr_right fun hη ↦ ?_
  constructor
  · rintro ⟨n, hn, h1, h2, h3⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain rfl := (he.pair_mem_iff hγ hη).mp h1
    exact ⟨h2, fun ζ hζ hr hlt ↦ h3 ζ hζ hr _ (zfNat_mem_iff.mpr hlt)
      ((he.pair_mem_iff hγ hr).mpr rfl)⟩
  · rintro ⟨h2, h3⟩
    refine ⟨_, zfNat_mem_omega _, (he.pair_mem_iff hγ hη).mpr rfl, h2, fun ζ hζ hr m hm h4 ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hm)
    obtain rfl := (he.pair_mem_iff hγ hr).mp h4
    exact h3 ζ hζ hr (zfNat_mem_iff.mp hm)

theorem certifies_iff (he : IsIndexing O e) (hO : O ∈ M) (hT : T ⊆ O)
    (hK : K ∈ finSubsetsIn M O) :
    Certifies M ZFSet.omega O e h F T β K ↔ β ∈ K ∧ CoversOn {x | x ∈ O} (· ∈ ·) (idx e)
      (fun γ n ↦ ZFSet.pair γ (zfNat n) ∈ h) {x | x ∈ K} {x | x ∈ F} {x | x ∈ T} β := by
  obtain ⟨hKM, hKO, -⟩ := (mem_finSubsetsIn hO).mp hK
  have hKf := finite_of_mem_finSubsetsIn hO hK
  refine and_congr_right fun _ ↦ ⟨fun h A hA hβA ht ↦ ?_, fun h A _ hA hβA ht ↦ ?_⟩
  · obtain ⟨A', h1, h2⟩ := CccPrecaliber.exists_finite_mem hKM (hKf.subset hA).toFinset
      fun x hx ↦ hA ((Set.Finite.mem_toFinset _).mp hx)
    have h3 : {x | x ∈ A'} = A := Set.ext fun x ↦ (h2 x).trans (Set.Finite.mem_toFinset _)
    subst h3
    obtain ⟨hAM, hAK, -⟩ := (mem_finSubsetsIn hKM).mp h1
    exact (h A' hAM hAK hβA fun γ hγ hh ↦ ht γ hγ ((hitsAt_iff he (hKO hγ)).mp hh)).imp_right
      fun ⟨γ, h4, h5⟩ ↦ ⟨γ, h4, (hitsAt_iff he (hT h4)).mp h5⟩
  · exact (h {x | x ∈ A} hA hβA fun γ hγ hh ↦ ht γ hγ
      ((hitsAt_iff he (hKO hγ)).mpr hh)).imp_right
        fun ⟨γ, h4, h5⟩ ↦ ⟨γ, h4, (hitsAt_iff he (hT h4)).mpr h5⟩

/-- The covering relation holds if and only if it has a finite certificate in the model. -/
theorem coversBy_iff_exists (he : IsIndexing O e) (hO : O ∈ M) (hT : T ⊆ O) (hβ : β ∈ O) :
    CoversBy O e h F T β ↔
      ∃ K ∈ finSubsetsIn M O, Certifies M ZFSet.omega O e h F T β K := by
  refine (covers_iff_exists_finset (T := {x | x ∈ T}) he.finiteToOne hβ hT).trans ?_
  constructor
  · rintro ⟨K, h1, h2⟩
    obtain ⟨K', h3, h4⟩ := CccPrecaliber.exists_finite_mem hO K h1
    have h5 : {x | x ∈ K'} = (K : Set ZFSet.{u}) := Set.ext h4
    exact ⟨K', h3, (certifies_iff he hO hT h3).mpr ⟨(h4 β).mpr h2.1, h5 ▸ h2.2⟩⟩
  · rintro ⟨K, h1, h2⟩
    have hKf := finite_of_mem_finSubsetsIn hO h1
    have h3 := (certifies_iff he hO hT h1).mp h2
    rw [← hKf.coe_toFinset] at h3
    exact ⟨_, fun x hx ↦ ((mem_finSubsetsIn hO).mp h1).2.1 (hKf.mem_toFinset.mp hx),
      hKf.mem_toFinset.mpr (by simpa using h3.1), h3.2⟩

end Certificates

/-! ### The principle -/

section Principle

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- For each stationary set `S` of the model there is a finite set `F` such that for each countable
ordinal `β` the traces which contain `β` meet `F` or hit a member of some finite subset of `S`. -/
def StationaryCoveringIn (e h : ZFSet.{u}) : Prop :=
  ∀ S ∈ M, IsStationaryIn M S → ∃ F ∈ finSubsetsIn M (aleph1In M), ∀ β ∈ aleph1In M,
    ∃ T ∈ finSubsetsIn M (aleph1In M), T ⊆ S ∧ CoversBy (aleph1In M) e h F T β

/-- The set `h` codes the sets of numbers along the branch `(s, r)`: the number `n` belongs to the
set at `γ` if the value of the function at the node of length `γ` at `n`, given by `g`, differs
from the value of `s` at `γ`. -/
def IsBranchSet (O g s r h : ZFSet.{u}) : Prop :=
  ∀ γ ∈ O, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair γ n ∈ h ↔
    ¬(ZFSet.pair (ZFSet.pair γ (ZFSet.pair (s ∩ γ) (r ∩ γ))) n ∈ g ↔ γ ∈ s)

/-- The independent splitting principle in a transitive model. -/
def IndependentSplittingIn : Prop :=
  ∃ e ∈ M, IsIndexing (aleph1In M) e ∧ ∃ g ∈ M, ∀ s ∈ M, s ⊆ aleph1In M → ∀ r ∈ M,
    r ⊆ aleph1In M → ∀ h ∈ M, IsBranchSet (aleph1In M) g s r h → StationaryCoveringIn M e h

end Principle

/-! ### The sentence -/

section Sentence

open PureDelta0 MillerSyntax

/-- The function `e` maps each `γ ∈ O` injectively to the numbers. -/
def IndexAt (w O e : ZFSet.{u}) : Prop :=
  (∀ γ ∈ O, ∀ η ∈ γ, ∃ n ∈ w, ZFSet.pair (ZFSet.pair γ η) n ∈ e ∧
    ∀ m ∈ w, ZFSet.pair (ZFSet.pair γ η) m ∈ e → m = n) ∧
  ∀ γ ∈ O, ∀ η ∈ γ, ∀ ζ ∈ γ, ∀ n ∈ w,
    ZFSet.pair (ZFSet.pair γ η) n ∈ e → ZFSet.pair (ZFSet.pair γ ζ) n ∈ e → η = ζ

theorem indexAt_def (w O e : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IndexAt (ρ w) (ρ O) (ρ e)) :=
  (ball O (ball 0 (bex (w + 2) ((rnd_pureDelta0_pairPairMem 2 1 0 (e + 3)).and
    (ball (w + 3) ((rnd_pureDelta0_pairPairMem 3 2 0 (e + 4)).imp (eq 0 1))))))).and
  (ball O (ball 0 (ball 1 (ball (w + 3)
    ((rnd_pureDelta0_pairPairMem 3 2 0 (e + 4)).imp ((rnd_pureDelta0_pairPairMem 3 1 0 (e + 4)).imp
      (eq 2 1)))))))

/-- `a` is the intersection of `s` and `γ`. -/
def IsMeet (a s γ : ZFSet.{u}) : Prop := (∀ x ∈ a, x ∈ s ∧ x ∈ γ) ∧ ∀ x ∈ s, x ∈ γ → x ∈ a

theorem isMeet_iff {a s γ : ZFSet.{u}} : IsMeet a s γ ↔ a = s ∩ γ := by
  constructor
  · rintro ⟨h1, h2⟩
    ext x
    rw [ZFSet.mem_inter]
    exact ⟨h1 x, fun h ↦ h2 x h.1 h.2⟩
  · rintro rfl
    exact ⟨fun x hx ↦ ZFSet.mem_inter.mp hx, fun x h1 h2 ↦ ZFSet.mem_inter.mpr ⟨h1, h2⟩⟩

private theorem isMeet_def (a s γ : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsMeet (ρ a) (ρ s) (ρ γ)) :=
  (ball a ((mem 0 (s + 1)).and (mem 0 (γ + 1)))).and
    (ball s ((mem 0 (γ + 1)).imp (mem 0 (a + 1))))

/-- The set `h` consists of the pairs `(γ, n)` such that the value of `g` at the traces of `s` and
`r` below `γ` differs at `n` from the membership of `γ` in `s`. -/
def BranchAt (T : Set ZFSet.{u}) (w O g s r h : ZFSet.{u}) : Prop :=
  ∀ γ ∈ O, ∀ a ∈ T, IsMeet a s γ → ∀ b ∈ T, IsMeet b r γ → ∀ c ∈ T, c = ZFSet.pair a b →
    ∀ n ∈ w, ZFSet.pair γ n ∈ h ↔ ¬(ZFSet.pair (ZFSet.pair γ c) n ∈ g ↔ γ ∈ s)

theorem branchAt_def (w O g s r h : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    BranchAt T (ρ w) (ρ O) (ρ g) (ρ s) (ρ r) (ρ h)) :=
  PureFormula.ball O (.all ((isMeet_def 0 (s + 2) 1).toPureFormula.imp
    (.all ((isMeet_def 0 (r + 3) 2).toPureFormula.imp (.all ((isPair 2 1 0).imp
      (ball (w + 4) ((pair_mem 4 0 (h + 5)).iff
        ((rnd_pureDelta0_pairPairMem 4 1 0 (g + 5)).iff (mem 4 (s + 5))).not))).toPureFormula)))))

/-- Stationarity of `S` in `O`, testing the closed unbounded sets of `T`. -/
def StationaryAt (T : Set ZFSet.{u}) (O S : ZFSet.{u}) : Prop :=
  S ⊆ O ∧ ∀ C ∈ T, (C ⊆ O ∧ (∀ α ∈ O, ∃ β ∈ C, α ∈ β) ∧
    ∀ α ∈ O, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C) → ∃ α ∈ S, α ∈ C

theorem stationaryAt_def (O S : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ StationaryAt T (ρ O) (ρ S)) :=
  (subset S O).toPureFormula.and (.all ((((subset 0 (O + 1)).and
    ((ball (O + 1) (bex 1 (mem 1 0))).and (ball (O + 1) ((isEmpty 0).not.imp
      ((ball 0 (bex 2 ((mem 1 0).and (mem 0 2)))).imp (mem 0 1)))))).imp
        (bex (S + 1) (mem 0 1))).toPureFormula))

private def FiniteAt (T : Set ZFSet.{u}) (w O F : ZFSet.{u}) : Prop :=
  F ⊆ O ∧ ∃ n ∈ w, HasInjectionIn T F n

private theorem finiteAt_def (w O F : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ FiniteAt T (ρ w) (ρ O) (ρ F)) :=
  (subset F O).toPureFormula.and (.bex w (TopologyByExample.Forcing.PureFormula.hasInjectionIn (F +
    1) 0))

private theorem finiteAt_iff {M : Set ZFSet.{u}} [TransitiveModel M] {O F : ZFSet.{u}}
    (hO : O ∈ M) (hF : F ∈ M) :
    FiniteAt M ZFSet.omega O F ↔ F ∈ finSubsetsIn M O := by
  rw [mem_finSubsetsIn hO, and_iff_right hF]
  refine and_congr_right fun _ ↦ ⟨fun ⟨n, hn, h⟩ ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨f, hf, hff, hi⟩ := h
    refine isFiniteIn_of_finite hF (Set.Finite.of_injOn (f := fun x ↦ apply f x)
      (t := (fun k ↦ zfNat.{u} k) '' {k | k < n}) (fun x hx ↦ ?_) (fun x hx y hy h ↦ ?_)
      ((Set.finite_lt_nat n).image _))
    · obtain ⟨k, hk, h⟩ := mem_zfNat_nat_iff.mp (apply_mem_codomain hff hx)
      exact ⟨k, hk, h.symm⟩
    · have hfn := isFunction_of_isFunc hff
      have h1 := pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hx)
      have h2 := pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hy)
      have h : apply f x = apply f y := h
      exact hi x hx y hy _ (apply_mem_codomain hff hx) h1 (h ▸ h2)
  · obtain ⟨n, hn⟩ := h
    have hnM : zfNat.{u} n ∈ M := trans omega_mem (zfNat_mem_omega n)
    obtain ⟨f, h1, h2, -⟩ := hasBijectionIn_symm hnM hF hn
    exact ⟨_, zfNat_mem_omega n, f, h1, h2⟩

private theorem hitsAt_def (w O e h K A γ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    HitsAt (ρ w) (ρ O) (ρ e) (ρ h) (ρ K) (ρ A) (ρ γ)) :=
  bex A ((mem 0 (γ + 1)).and (bex (w + 1) ((rnd_pureDelta0_pairPairMem (γ + 2) 1 0 (e + 2)).and
    ((pair_mem (γ + 2) 0 (h + 2)).and (ball (O + 2) ((mem 0 (γ + 3)).imp (ball 1
      ((rnd_pureDelta0_pairPairMem (γ + 4) 1 0 (e + 4)).imp ((mem 1 (K + 4)).and (mem 1 (A +
        4)).not)))))))))

private theorem certifies_def (w O e h F T β K : ℕ) :
    PureFormula (fun M : Set ZFSet.{u} ↦ fun ρ ↦
      Certifies M (ρ w) (ρ O) (ρ e) (ρ h) (ρ F) (ρ T) (ρ β) (ρ K)) :=
  (mem β K).toPureFormula.and (.all ((subset 0 (K + 1)).imp ((mem (β + 1) 0).imp
    ((ball (K + 1) ((hitsAt_def (w + 2) (O + 2) (e + 2) (h + 2) (K + 2) 1 0).imp (mem 0 1))).imp
      ((bex (F + 1) (mem 0 1)).or (bex (T + 1)
        (hitsAt_def (w + 2) (O + 2) (e + 2) (h + 2) (K + 2) 1 0)))))).toPureFormula)

private def CoveringAt (T : Set ZFSet.{u}) (w O e h S : ZFSet.{u}) : Prop :=
  ∃ F ∈ T, FiniteAt T w O F ∧ ∀ β ∈ O, ∃ X ∈ T, FiniteAt T w O X ∧ X ⊆ S ∧
    ∃ K ∈ T, FiniteAt T w O K ∧ Certifies T w O e h F X β K

private theorem coveringAt_def (w O e h S : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    CoveringAt T (ρ w) (ρ O) (ρ e) (ρ h) (ρ S)) :=
  .ex ((finiteAt_def (w + 1) (O + 1) 0).and (.ball (O + 1) (.ex
    ((finiteAt_def (w + 3) (O + 3) 0).and ((subset 0 (S + 3)).toPureFormula.and (.ex
      ((finiteAt_def (w + 4) (O + 4) 0).and
        (certifies_def (w + 4) (O + 4) (e + 4) (h + 4) 3 1 2 0))))))))

private def Statement : Body.{0} := fun T w o _ _ _ _ ↦
  ∃ e ∈ T, IndexAt w o e ∧ ∃ g ∈ T, ∀ s ∈ T, s ⊆ o → ∀ r ∈ T, r ⊆ o → ∀ h ∈ T,
    BranchAt T w o g s r h → ∀ S ∈ T, StationaryAt T o S → CoveringAt T w o e h S

private theorem statement_def : Expressible Statement :=
  .ex ((indexAt_def 6 5 0).toPureFormula.and (.ex (.all ((subset 0 7).toPureFormula.imp
    (.all ((subset 0 8).toPureFormula.imp (.all ((branchAt_def 10 9 3 2 1 0).imp
      (.all ((stationaryAt_def 10 0).imp (coveringAt_def 11 10 5 1 0)))))))))))

private theorem statement_iff (M : Set ZFSet.{0}) [TransitiveModel M] :
    Interpreted Statement M ↔ IndependentSplittingIn M := by
  have hO := aleph1In_mem (M := M)
  refine exists_congr fun e ↦ and_congr_right fun _ ↦ ?_
  have h1 : IndexAt ZFSet.omega (aleph1In M) e ↔ IsIndexing (aleph1In M) e :=
    ⟨fun h ↦ ⟨h.1, h.2⟩, fun h ↦ ⟨h.exists_unique, h.injective⟩⟩
  refine (and_congr_left' h1).trans (and_congr_right fun he ↦ exists_congr fun g ↦
    and_congr_right fun _ ↦ forall₂_congr fun s hs ↦ imp_congr_right fun _ ↦
      forall₂_congr fun r hr ↦ imp_congr_right fun _ ↦ forall₂_congr fun h _ ↦
        imp_congr ?_ (forall₂_congr fun S _ ↦ imp_congr_right fun hS ↦ ?_))
  · refine forall₂_congr fun γ hγ ↦ ?_
    have hγM := trans hO hγ
    have ha := inter_mem hs hγM
    have hb := inter_mem hr hγM
    constructor
    · exact fun h ↦ h _ ha (isMeet_iff.mpr rfl) _ hb (isMeet_iff.mpr rfl) _ (pair_mem ha hb) rfl
    · rintro h a - ha b - hb c - rfl
      rw [isMeet_iff.mp ha, isMeet_iff.mp hb]
      exact h
  · have hfin {F : ZFSet.{0}} {P : Prop} : (F ∈ M ∧ FiniteAt M ZFSet.omega (aleph1In M) F ∧ P) ↔
        F ∈ finSubsetsIn M (aleph1In M) ∧ P := by
      rw [← and_assoc]
      refine and_congr_left' ⟨fun h ↦ (finiteAt_iff hO h.1).mp h.2, fun h ↦ ?_⟩
      have h1 := ((mem_finSubsetsIn hO).mp h).1
      exact ⟨h1, (finiteAt_iff hO h1).mpr h⟩
    refine exists_congr fun F ↦ hfin.trans (and_congr_right fun _ ↦ forall₂_congr fun β hβ ↦
      exists_congr fun X ↦ hfin.trans (and_congr_right fun hX ↦ and_congr_right fun _ ↦ ?_))
    rw [coversBy_iff_exists he hO ((mem_finSubsetsIn hO).mp hX).2.1 hβ]
    exact exists_congr fun K ↦ hfin

/-- A closed sentence for the independent splitting principle. -/
theorem IndependentSplittingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ IndependentSplittingIn M) :=
  MillerSyntax.closed statement_def IndependentSplittingIn statement_iff

end Sentence

end TopologyByExample.IndependentSplitting
