/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch15
import Halbeisen.Glossary.Ch21

/-!
# Halbeisen glossary, Chapter 22: Cohen Forcing Revisited

This file gives the glossary of the notions that Chapter 22 introduces before its results: the basic
open sets `O_s` of the Baire space, open, closed, `G_δ`, `F_σ`, dense, nowhere dense and meagre sets
of the Baire space, the covering number of the meagre sets, Cohen forcing as the poset of finite
sequences, the associated open set `𝒪(D)` and coded dense set `𝒟(𝒪)`, and the coding of `F_σ` sets and
open dense sets by reals.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`, and the Baire space `ω^ω` is `ℕ → ℕ` with Mathlib's product topology (the instance on
  functions `ℕ → ℕ`; the book's topology is that one, see `isBaireOpen_iff_isOpen`).
* `seq(ω)`, the finite sequences of natural numbers, is `List ℕ`. For `s : List ℕ` and `f : ℕ → ℕ`, the
  book's `s ⊆ f` (the function `f` extends `s`, that is `f|_{|s|} = s`) is `InitialSegmentOf s f`. The
  book's basic open set `O_s = {f : f|_k = s}` is `baireBasicOpen s`.
* Open sets: the book's open sets are the unions of families of basic open sets. This is `IsBaireOpen`,
  and it coincides with Mathlib's `IsOpen` on `ℕ → ℕ` (bridge `isBaireOpen_iff_isOpen`). Closed sets are
  the complements of open sets (`IsBaireClosed`, bridge `isBaireClosed_iff_isClosed`).
* `G_δ` is Mathlib's `IsGδ` (countable intersections of open sets). `F_σ` is `IsFSigma` (countable unions of
  closed sets), with the bridge `isFSigma_iff_isGδ_compl` to `G_δ` sets.
* Dense, nowhere dense and meagre sets of the Baire space are Chapter 10's `IsDenseSet`,
  `IsNowhereDenseSet` and `IsMeagreSet`, reused at `ℕ → ℕ`. The book's meagre sets are the subsets of
  countable unions of nowhere dense sets; `IsBaireMeagre` is that form, with the bridge
  `isBaireMeagre_iff_isMeagreSet` to Chapter 10's equality form. The family of meagre sets is `meagreSets`.
* The covering number `cov(M)` is Chapter 14's `covMeagre`, the same definition; the bridge
  `covMeagre_eq_meagreSets` writes it as the book's minimum over subfamilies of `meagreSets`.
* Cohen forcing `ℂ = (⋃_n ⁿω, ⊆)` is the type `CohenSeqForcing` (a synonym of `List ℕ`) with the order
  `p ≤ q ↔ p ⊆ q`. The book's order is `⊆`, so `q` extends `p` and `q` is the stronger condition
  (larger is stronger, the Chapter 14 convention). Dense in this poset is Mathlib's `IsCofinal`, and an open
  subset of `⋃_n ⁿω` (in the forcing sense, as in "`𝒟(𝒪)` is open dense") is Mathlib's `IsUpperSet`. For two
  finite sequences the book's `s ⊆ t` is `s <+: t` (`List.IsPrefix`); `s ⊆ t` gives `O_t ⊆ O_s`
  (`baireBasicOpen_subset_of_prefix`).
* The coding uses two bijections, fixed but arbitrary: `h₁ : ℕ ≃ List ℕ` and `h₂ : ℕ × ℕ ≃ ℕ`. Every
  notion that uses the code `η_r` takes them as arguments.
* `𝒪(D)` and `𝒟(𝒪)` are defined for every set `D` of finite sequences and every set `𝒪` of reals (see
  the dropped conditions in the chapter's dropped list). The book's hypotheses (`D` dense, `𝒪` open dense)
  are restored by the statements that use them.
* The F_σ set `A = ⋃_m ⋂_n (ω^ω \ O_{s(n,m)})` is `fSigmaSet s`, and a real `r` is a code of it when
  `η_r(n,m) = s(n,m)` for all `n, m`; this is `IsCodeOfFSigma`, relative to the representation `s`.
* Countable means `Set.Countable` (finite or countably infinite).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Basic open sets of the Baire space -/

/-- Halbeisen 22.D.basic_open (basic API). The book's `s ⊆ f` for a finite sequence `s` and a function
`f : ℕ → ℕ`: `f` takes the value `s i` at every position `i < |s|`, so `f` extends `s`. new. -/
def InitialSegmentOf (s : List ℕ) (f : ℕ → ℕ) : Prop :=
  ∀ i : ℕ, i < s.length → f i = s.getD i 0

/-- Halbeisen 22.D.basic_open. The basic open set `O_s`: the functions `f : ω → ω` with `f|_k = s`,
where `k` is the length of `s`. In Lean these are the functions that extend `s`. new. -/
def baireBasicOpen (s : List ℕ) : Set (ℕ → ℕ) :=
  {f | InitialSegmentOf s f}

/-- Halbeisen 22.D.basic_open (basic API). Membership in `O_s` is the relation `s ⊆ f`. new. -/
theorem mem_baireBasicOpen_iff (s : List ℕ) (f : ℕ → ℕ) :
    f ∈ baireBasicOpen s ↔ InitialSegmentOf s f :=
  Iff.rfl

/-- Halbeisen 22.D.basic_open (basic API). Each basic open set is open in the product topology of
`ℕ → ℕ` (it is a finite intersection of the sets `{f | f i = c}`). variant: the topology is Mathlib's
instance on `ℕ → ℕ`. -/
theorem isOpen_baireBasicOpen (s : List ℕ) : IsOpen (baireBasicOpen s) := by
  have h : baireBasicOpen s = ⋂ i ∈ Finset.range s.length, {f : ℕ → ℕ | f i = s.getD i 0} := by
    ext f
    simp [baireBasicOpen, InitialSegmentOf]
  rw [h]
  refine isOpen_biInter_finset fun i _ => ?_
  have hc : IsOpen ((fun f : ℕ → ℕ => f i) ⁻¹' {s.getD i 0}) :=
    (isOpen_discrete _).preimage (continuous_apply i)
  exact hc

/-- Halbeisen 22.D.basic_open (basic API). For finite sequences the book's `s ⊆ t` is the initial-segment
relation `s <+: t`; a longer sequence gives a smaller basic open set: `s ⊆ t` implies `O_t ⊆ O_s`. new. -/
theorem baireBasicOpen_subset_of_prefix {s t : List ℕ} (h : s <+: t) :
    baireBasicOpen t ⊆ baireBasicOpen s := by
  obtain ⟨u, rfl⟩ := h
  intro f hf i hi
  have := hf i (by simp; omega)
  simpa [List.getD_eq_getElem?_getD, List.getElem?_append_left hi] using this

/-! ### Open, closed, `G_δ` and `F_σ` sets -/

/-- Halbeisen 22.D.open_set. A set `A` of functions `ω → ω` is open when there is a family `𝒮` of finite
sequences with `A` the union of the basic open sets `O_s`, `s ∈ 𝒮`. The empty set and the whole space
are open. variant: bridge `isBaireOpen_iff_isOpen` to Mathlib's `IsOpen` on `ℕ → ℕ`. -/
def IsBaireOpen (A : Set (ℕ → ℕ)) : Prop :=
  ∃ 𝒮 : Set (List ℕ), A = ⋃ s ∈ 𝒮, baireBasicOpen s

/-- Halbeisen 22.D.open_set (bridge to Mathlib). The book's open subsets of `ω^ω` are exactly the open
sets of the product topology on `ℕ → ℕ`. Forward direction: a union of open basic sets is open. Backward
direction: each point of an open set has a basic open neighbourhood inside it, and the family of all basic
open sets contained in the set has the set as its union. variant. -/
theorem isBaireOpen_iff_isOpen (A : Set (ℕ → ℕ)) : IsBaireOpen A ↔ IsOpen A := by
  constructor
  · rintro ⟨𝒮, rfl⟩
    exact isOpen_biUnion fun s _ => isOpen_baireBasicOpen s
  · intro hA
    refine ⟨{s | baireBasicOpen s ⊆ A}, ?_⟩
    ext f
    constructor
    · intro hf
      obtain ⟨I, u, hu, hsub⟩ := (isOpen_pi_iff.1 hA) f hf
      set N : ℕ := I.sup id + 1 with hN
      refine Set.mem_iUnion₂.2 ⟨List.map f (List.range N), ?_, ?_⟩
      · intro g hg
        apply hsub
        intro a ha
        have haN : a < N := by
          have := Finset.le_sup (f := id) ha
          simp only [id] at this
          omega
        have hga : g a = f a := by
          have h := hg a (by simp [haN])
          simpa [List.getD_eq_getElem?_getD, haN] using h
        rw [hga]
        exact (hu a ha).2
      · intro i hi
        simp only [List.length_map, List.length_range] at hi
        simp [List.getD_eq_getElem?_getD, hi]
    · intro hf
      obtain ⟨s, hs, hfs⟩ := Set.mem_iUnion₂.1 hf
      exact hs hfs

/-- Halbeisen 22.D.closed_set. A set `A` of functions `ω → ω` is closed when its complement is open. variant:
bridge `isBaireClosed_iff_isClosed` to Mathlib's `IsClosed`. -/
def IsBaireClosed (A : Set (ℕ → ℕ)) : Prop :=
  IsBaireOpen Aᶜ

/-- Halbeisen 22.D.closed_set (bridge to Mathlib). The book's closed subsets of `ω^ω` are the closed sets of
the product topology on `ℕ → ℕ`. variant. -/
theorem isBaireClosed_iff_isClosed (A : Set (ℕ → ℕ)) : IsBaireClosed A ↔ IsClosed A := by
  unfold IsBaireClosed
  rw [isBaireOpen_iff_isOpen, isOpen_compl_iff]

/-- Halbeisen 22.D.g_delta_f_sigma (basic API). A `G_δ` set of `ω^ω`, an intersection of countably many open
sets, is Mathlib's `IsGδ`. mathlib (with the open sets of `ℕ → ℕ`, bridge `isBaireOpen_iff_isOpen`). -/
theorem isGδ_of_isBaireOpen {A : Set (ℕ → ℕ)} (hA : IsBaireOpen A) : IsGδ A :=
  ((isBaireOpen_iff_isOpen A).1 hA).isGδ

/-- Halbeisen 22.D.g_delta_f_sigma. An `F_σ` set of `ω^ω` is a union of countably many closed sets. new. -/
def IsFSigma (A : Set (ℕ → ℕ)) : Prop :=
  ∃ T : Set (Set (ℕ → ℕ)), (∀ t ∈ T, IsBaireClosed t) ∧ T.Countable ∧ A = ⋃₀ T

/-- Halbeisen 22.D.g_delta_f_sigma (bridge). A set is `F_σ` exactly when its complement is `G_δ`, which is
the book's De Morgan remark. new. -/
theorem isFSigma_iff_isGδ_compl (A : Set (ℕ → ℕ)) : IsFSigma A ↔ IsGδ Aᶜ := by
  constructor
  · rintro ⟨T, hT, hC, rfl⟩
    refine ⟨compl '' T, ?_, hC.image _, ?_⟩
    · rintro _ ⟨t, ht, rfl⟩
      exact ((isBaireClosed_iff_isClosed t).1 (hT t ht)).isOpen_compl
    · rw [Set.compl_sUnion]
  · rintro ⟨T, hT, hC, hA⟩
    refine ⟨compl '' T, ?_, hC.image _, ?_⟩
    · rintro _ ⟨t, ht, rfl⟩
      exact (isBaireClosed_iff_isClosed _).2 (hT t ht).isClosed_compl
    · rw [← compl_compl A, hA, Set.compl_sInter]

/-! ### Dense, nowhere dense and meagre sets -/

/-- Halbeisen 22.D.dense_set. A set `A` of functions `ω → ω` is dense when it meets every nonempty open subset
of `ω^ω`. This is Chapter 10's `IsDenseSet` at `ℕ → ℕ` (no new name is defined). variant (reuse of
Chapter 10): bridge `isDenseSet_iff` to Mathlib's `Dense`. -/
theorem isBaireDense_iff (A : Set (ℕ → ℕ)) :
    IsDenseSet A ↔ ∀ U : Set (ℕ → ℕ), IsBaireOpen U → U.Nonempty → (A ∩ U).Nonempty := by
  simp only [isBaireOpen_iff_isOpen]
  rfl

/-- Halbeisen 22.D.nowhere_dense. A set `A` of functions `ω → ω` is nowhere dense when its complement contains
an open dense set. This is Chapter 10's `IsNowhereDenseSet` at `ℕ → ℕ`. variant (reuse of Chapter 10):
bridge `isBaireNowhereDense_iff` restates it with the book's open sets. -/
theorem isBaireNowhereDense_iff (A : Set (ℕ → ℕ)) :
    IsNowhereDenseSet A ↔ ∃ O : Set (ℕ → ℕ), IsBaireOpen O ∧ IsDenseSet O ∧ O ⊆ Aᶜ := by
  unfold IsNowhereDenseSet
  simp only [isBaireOpen_iff_isOpen]

/-- Halbeisen 22.D.meagre. A set `A` of functions `ω → ω` is meagre when it is contained in the union of a
countable family of nowhere dense sets. variant: bridge `isBaireMeagre_iff_isMeagreSet` to Chapter 10's
`IsMeagreSet`, which asks for equality rather than containment. -/
def IsBaireMeagre (A : Set (ℕ → ℕ)) : Prop :=
  ∃ S : Set (Set (ℕ → ℕ)), (∀ N ∈ S, IsNowhereDenseSet N) ∧ S.Countable ∧ A ⊆ ⋃₀ S

/-- Halbeisen 22.D.meagre (bridge). The containment form and the equality form of the meagre sets agree: the
pieces `A ∩ N` of a covering family are nowhere dense because they lie inside the nowhere dense sets `N`.
variant. -/
theorem isBaireMeagre_iff_isMeagreSet (A : Set (ℕ → ℕ)) : IsBaireMeagre A ↔ IsMeagreSet A := by
  constructor
  · rintro ⟨S, hN, hC, hA⟩
    refine ⟨(fun N => A ∩ N) '' S, ?_, hC.image _, ?_⟩
    · rintro _ ⟨N, hNS, rfl⟩
      exact (isNowhereDenseSet_iff (A ∩ N)).2
        (IsNowhereDense.mono Set.inter_subset_right ((isNowhereDenseSet_iff N).1 (hN N hNS)))
    · ext x
      constructor
      · intro hx
        obtain ⟨N, hNS, hxN⟩ := hA hx
        exact ⟨A ∩ N, ⟨N, hNS, rfl⟩, hx, hxN⟩
      · rintro ⟨t, ⟨N, _, rfl⟩, hx⟩
        exact hx.1
  · rintro ⟨S, hN, hC, hA⟩
    exact ⟨S, hN, hC, hA.subset⟩

/-- Halbeisen 22.D.meagre. The family `M` of meagre subsets of `ω^ω`. new. -/
def meagreSets : Set (Set (ℕ → ℕ)) :=
  {A | IsBaireMeagre A}

/-! ### Covering number of the meagre sets -/

/-- Halbeisen 22.D.covering_number_meagre (bridge to Chapter 14's `covMeagre`). The covering number
`cov(M)` is the least size of a family of meagre sets whose union is `ω^ω`. Chapter 14's `covMeagre` is
this number, with Mathlib's `IsMeagre` for meagre sets. variant: this bridge writes it with the book's
family `meagreSets`. -/
theorem covMeagre_eq_meagreSets :
    covMeagre = sInf {κ | ∃ C ⊆ meagreSets, ⋃₀ C = Set.univ ∧ Cardinal.mk C = κ} := by
  unfold covMeagre
  congr 1
  ext κ
  constructor
  · rintro ⟨C, hC, hU, hk⟩
    exact ⟨C, fun c hc => (isBaireMeagre_iff_isMeagreSet c).2 ((isMeagreSet_iff c).2 (hC c hc)), hU, hk⟩
  · rintro ⟨C, hC, hU, hk⟩
    exact ⟨C, fun c hc => (isMeagreSet_iff c).1 ((isBaireMeagre_iff_isMeagreSet c).1 (hC hc)), hU, hk⟩

/-! ### Cohen forcing -/

/-- Halbeisen 22.D.cohen_forcing. Cohen forcing `ℂ = (⋃_n ⁿω, ⊆)`: its conditions are the finite sequences of
natural numbers. A synonym of `List ℕ`, so that it carries the forcing order below and no instance is put on
`List ℕ` itself. new. -/
def CohenSeqForcing : Type :=
  List ℕ

/-- Halbeisen 22.D.cohen_forcing. The underlying finite sequence of a Cohen condition. new. -/
def CohenSeqForcing.toList (s : CohenSeqForcing) : List ℕ :=
  s

/-- Halbeisen 22.D.cohen_forcing. The Cohen condition given by a finite sequence. new. -/
def CohenSeqForcing.ofList (l : List ℕ) : CohenSeqForcing :=
  l

/-- Halbeisen 22.D.cohen_forcing. The order of Cohen forcing is inclusion of sequences: `p ≤ q` when `p` is an
initial segment of `q`, that is `q` extends `p` and so is the stronger condition. new. -/
instance : PartialOrder CohenSeqForcing where
  le p q := p.toList <+: q.toList
  le_refl _ := List.prefix_rfl
  le_trans _ _ _ h₁ h₂ := h₁.trans h₂
  lt_iff_le_not_ge _ _ := Iff.rfl
  le_antisymm _ _ h₁ h₂ := h₁.eq_of_length (h₁.length_le.antisymm h₂.length_le)

/-- Halbeisen 22.D.cohen_forcing (basic API). The order of Cohen forcing is the inclusion of the finite
sequences. new. -/
theorem cohen_le_iff (p q : CohenSeqForcing) : p ≤ q ↔ p.toList <+: q.toList :=
  Iff.rfl

/-- Halbeisen 22.D.cohen_forcing (basic API). Cohen forcing is countable, since finite sequences of natural
numbers are. new. -/
instance : Countable CohenSeqForcing :=
  inferInstanceAs (Countable (List ℕ))

/-! ### Associated open set and coded dense set -/

/-- Halbeisen 22.D.associated_open_set. For a set `D` of Cohen conditions (a dense set in the book), the
associated set `𝒪(D)` is the union of the basic open sets `O_s` with `s ∈ D`. The definition is given for
every `D`; the book's hypothesis that `D` is dense in Cohen forcing is not part of it. new. -/
def assocOpen (D : Set CohenSeqForcing) : Set (ℕ → ℕ) :=
  ⋃ s ∈ D, baireBasicOpen s.toList

/-- Halbeisen 22.D.associated_open_set (basic API). The associated set `𝒪(D)` is open in the sense of the
book. new. -/
theorem isBaireOpen_assocOpen (D : Set CohenSeqForcing) : IsBaireOpen (assocOpen D) :=
  ⟨CohenSeqForcing.toList '' D, by rw [assocOpen, Set.biUnion_image]⟩

/-- Halbeisen 22.D.coded_dense_set. For a set `𝒪` of functions, `𝒟(𝒪)` is the set of Cohen conditions `s`
whose basic open set `O_s` lies inside `𝒪`. The book applies it to open dense `𝒪`; the definition is given for
every `𝒪`, and the hypothesis is restored where the book uses it. new. -/
def codedDense (𝒪 : Set (ℕ → ℕ)) : Set CohenSeqForcing :=
  {s | baireBasicOpen s.toList ⊆ 𝒪}

/-- Halbeisen 22.D.coded_dense_set (basic API). A Cohen condition belongs to `𝒟(𝒪)` exactly when its basic
open set lies inside `𝒪`. new. -/
theorem mem_codedDense_iff (𝒪 : Set (ℕ → ℕ)) (s : CohenSeqForcing) :
    s ∈ codedDense 𝒪 ↔ baireBasicOpen s.toList ⊆ 𝒪 :=
  Iff.rfl

/-- Halbeisen 22.D.code_of_open_dense. A dense set `D` of Cohen conditions is a code of the open dense set
`𝒪(D)`: `D` is dense in Cohen forcing (Mathlib's `IsCofinal`) and `𝒪 = 𝒪(D)`. new. -/
def IsCodeOfOpenDense (D : Set CohenSeqForcing) (𝒪 : Set (ℕ → ℕ)) : Prop :=
  IsCofinal D ∧ assocOpen D = 𝒪

/-- Halbeisen 22.D.code_of_open_dense (basic API). A dense set codes its own associated open set. new. -/
theorem isCodeOfOpenDense_assocOpen (D : Set CohenSeqForcing) :
    IsCodeOfOpenDense D (assocOpen D) ↔ IsCofinal D :=
  ⟨fun h => h.1, fun h => ⟨h, rfl⟩⟩

/-! ### Codes of `F_σ` sets and the sets `A_r` -/

/-- Halbeisen 22.D.eta_code. For a real `r : ω → ω` and the two fixed bijections `h₁ : ω → seq(ω)` and
`h₂ : ω × ω → ω`, the map `η_r(n,m) = h₁(r(h₂(n,m)))` from pairs of natural numbers to finite sequences. new. -/
def etaCode (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) : ℕ × ℕ → List ℕ :=
  fun p => h₁ (r (h₂ p))

/-- Halbeisen 22.D.eta_code (basic API). The value of the code at a pair `(n, m)`. new. -/
theorem etaCode_apply (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) (n m : ℕ) :
    etaCode h₁ h₂ r (n, m) = h₁ (r (h₂ (n, m))) :=
  rfl

/-- Halbeisen 22.D.a_r. For a real `r`, the set `A_r` of functions `f` for which some `m` has every `η_r(n,m)`
not contained in `f`. The symbol `⊄` is the negation of `InitialSegmentOf`. new. -/
def aSet (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) : Set (ℕ → ℕ) :=
  {f | ∃ m : ℕ, ∀ n : ℕ, ¬ InitialSegmentOf (etaCode h₁ h₂ r (n, m)) f}

/-- Halbeisen 22.D.a_r (basic API). A function lies in `A_r` exactly when, for some `m`, it lies in no basic
open set `O_{η_r(n,m)}`. new. -/
theorem mem_aSet_iff (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) (f : ℕ → ℕ) :
    f ∈ aSet h₁ h₂ r ↔ ∃ m : ℕ, ∀ n : ℕ, f ∉ baireBasicOpen (etaCode h₁ h₂ r (n, m)) :=
  Iff.rfl

/-- Halbeisen 22.D.code_of_f_sigma. For a family of finite sequences `s(n,m)`, the `F_σ` set
`A = ⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`. new. -/
def fSigmaSet (s : ℕ → ℕ → List ℕ) : Set (ℕ → ℕ) :=
  ⋃ m : ℕ, ⋂ n : ℕ, (baireBasicOpen (s n m))ᶜ

/-- Halbeisen 22.D.code_of_f_sigma. A real `r` is a code of the `F_σ` set built from the representation `s`
when `η_r(n,m) = s(n,m)` for all `n` and `m`. The code is relative to the representation `s`. new. -/
def IsCodeOfFSigma (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (s : ℕ → ℕ → List ℕ) (r : ℕ → ℕ) : Prop :=
  ∀ n m : ℕ, etaCode h₁ h₂ r (n, m) = s n m

/-- Halbeisen 22.D.a_r (basic API). The set `A_r` is the `F_σ` set built from the representation
`s(n,m) = η_r(n,m)`. new. -/
theorem aSet_eq_fSigmaSet (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (r : ℕ → ℕ) :
    aSet h₁ h₂ r = fSigmaSet (fun n m => etaCode h₁ h₂ r (n, m)) := by
  ext f
  simp [aSet, fSigmaSet, baireBasicOpen]

/-- Halbeisen 22.D.code_of_f_sigma (basic API). A code `r` of the representation `s` encodes the set it
represents: `A_r = ⋃_m ⋂_n (ω^ω \ O_{s(n,m)})`. new. -/
theorem IsCodeOfFSigma.aSet_eq {h₁ : ℕ ≃ List ℕ} {h₂ : ℕ × ℕ ≃ ℕ} {s : ℕ → ℕ → List ℕ} {r : ℕ → ℕ}
    (h : IsCodeOfFSigma h₁ h₂ s r) : aSet h₁ h₂ r = fSigmaSet s := by
  rw [aSet_eq_fSigmaSet]
  congr 1
  funext n m
  exact h n m

/-- Halbeisen 22.D.code_of_f_sigma (the book's existence claim, basic API). Every representation of an `F_σ`
set has a code: since `h₁` and `h₂` are bijections, `r(k) = h₁⁻¹(s(h₂⁻¹(k)))` works. new. -/
theorem exists_isCodeOfFSigma (h₁ : ℕ ≃ List ℕ) (h₂ : ℕ × ℕ ≃ ℕ) (s : ℕ → ℕ → List ℕ) :
    ∃ r : ℕ → ℕ, IsCodeOfFSigma h₁ h₂ s r := by
  refine ⟨fun k => h₁.symm (s (h₂.symm k).1 (h₂.symm k).2), fun n m => ?_⟩
  simp [etaCode]

end Halbeisen
