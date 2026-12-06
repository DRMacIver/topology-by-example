/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen glossary, Chapter 29: Suite

This file gives the glossary of Chapter 29. It defines the cardinal characteristic `𝔩` through the
functions `λ(F)` of families of functions in the Baire space, the Banach–Kuratowski matrices, the
compact subsets of the Baire space, Lusin and K-Lusin sets, the concentrated sets, and the measure
notions that the chapter's opening paragraphs use. It also proves the bounds on `λ(F)` and `𝔩` that
the chapter asserts when it introduces them.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. The Baire space `ω^ω` is `ℕ → ℕ` with Mathlib's product topology (`ℕ` discrete); no
  topology is added to any existing type.
* The pointwise order on `ω^ω` (`f ≤ g` iff `f n ≤ g n` for all `n`) is Lean's `≤` on `ℕ → ℕ`
  (Mathlib's `Pi.le_def`).
* `λ(F)` and `𝔩` are cardinals, of type `Cardinal.{0}`. "The least cardinal" is `sInf`; the set is
  nonempty (every family has `𝔠⁺` as a bound), so the `sInf` is not a junk value.
* `𝔠` is `Cardinal.continuum` and `ω₁` is `Cardinal.aleph 1`.
* "Countable" means `Set.Countable` (finite or countably infinite). "Uncountable" means not countable.
* The finite sequences `seq(ω)` are `List ℕ`. The basic open set `O_s` (Chapter 22's notation) is
  `baireCylinder s`: the functions that extend `s`.
* "Open", "closed", "dense" and "meagre" refer to Chapter 22: open is `IsOpen`, dense is `Dense`,
  and meagre is Chapter 10's `IsMeagreSet`, which is bridged to Mathlib's `IsMeagre`.
* "Compact" for a subset of `ω^ω` is the book's definition by covers with basic open sets
  (`IsBaireCompact`), bridged to Mathlib's `IsCompact`. The book's own wording, "every open cover has
  a finite subcover", is the bridge.
* Measures in this chapter are functions `Set ℝ → ENNReal` defined on all subsets of `ℝ`. "Finite"
  means the total mass is not `⊤`. "σ-additive" is required for every countable family of pairwise
  disjoint sets, with `ℕ`-indexed families as the special case (`IsSigmaAdditive`); such a function is
  the same thing as a Mathlib measure on `ℝ` for the σ-algebra `⊤` of all subsets
  (`isSigmaAdditive_iff_exists_measure`). The empty family gives `μ ∅ = 0`.
* The chapter's `[0,1]` is `Set.Icc 0 1` in `ℝ`.
* The notion `IsConcentratedOn` (concentrated on a set `Q`) does not require `Q` to be countable and
  dense; the book uses it only for a countable dense `Q`. The dropped-conditions list records this.

Each Lean name below is `Halbeisen.` followed by the name shown. The Lean names of the book's
standing notions come from the glossaries this file imports (`Halbeisen.CH`, `Halbeisen.IsMeagreSet`,
`Halbeisen.boundingNumber`, `Halbeisen.dominatingNumber`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 29.D.sigma_additive. A measure `μ` on all subsets of `ℝ` is σ-additive when, for every
countable index type `ι` and every family of pairwise disjoint sets indexed by `ι`, the measure of the union
is the sum of the measures. variant: Mathlib's measures live on a σ-algebra, so this is a predicate on
`Set ℝ → ENNReal`; `isSigmaAdditive_iff_exists_measure` identifies it with Mathlib measures for the σ-algebra
of all subsets. -/
def IsSigmaAdditive (μ : Set ℝ → ENNReal) : Prop :=
  ∀ (ι : Type) [Countable ι] (X : ι → Set ℝ), Pairwise (fun i j => Disjoint (X i) (X j)) →
    μ (⋃ i, X i) = ∑' i, μ (X i)

/-- Halbeisen 29.D.sigma_additive (basic API). A σ-additive `μ` gives the empty set measure zero (apply
σ-additivity to the empty family). new. -/
theorem IsSigmaAdditive.empty {μ : Set ℝ → ENNReal} (hμ : IsSigmaAdditive μ) : μ ∅ = 0 := by
  have h := hμ PEmpty (fun _ => ∅) (fun i => i.elim)
  simpa using h

/-- Halbeisen 29.D.sigma_additive (bridge to Mathlib). A function `μ : Set ℝ → ENNReal` is σ-additive exactly
when it is the value function of a Mathlib measure on `ℝ` for the σ-algebra `⊤` of all subsets. The book's
measures are defined on every subset of `ℝ`, which is why the σ-algebra is `⊤` and not the Borel one. new. -/
theorem isSigmaAdditive_iff_exists_measure (μ : Set ℝ → ENNReal) :
    IsSigmaAdditive μ ↔ ∃ ν : @MeasureTheory.Measure ℝ ⊤,
      ∀ X : Set ℝ, @DFunLike.coe _ _ _ (@MeasureTheory.Measure.instFunLike ℝ ⊤) ν X = μ X := by
  let _ : MeasurableSpace ℝ := ⊤
  constructor
  · intro hμ
    refine ⟨MeasureTheory.Measure.ofMeasurable (fun s _ => μ s) hμ.empty
      (fun f _ hd => hμ ℕ f hd), fun X => ?_⟩
    exact MeasureTheory.Measure.ofMeasurable_apply X trivial
  · rintro ⟨ν, hν⟩ ι _ X hX
    simp only [← hν]
    exact MeasureTheory.measure_iUnion hX fun _ => trivial

/-- Halbeisen 29 (opening paragraph; not a numbered item). A finite measure on all subsets of `ℝ`: it is
σ-additive and its value on the whole line is not infinite. new. -/
def IsFiniteSigmaMeasure (μ : Set ℝ → ENNReal) : Prop :=
  IsSigmaAdditive μ ∧ μ univ ≠ ⊤

/-- Halbeisen 29 (opening paragraph; not a numbered item). A measure on the subsets of `ℝ` is zero for points
when every singleton has measure zero. new. -/
def IsZeroForPoints (μ : Set ℝ → ENNReal) : Prop :=
  ∀ x : ℝ, μ {x} = 0

/-- Halbeisen 29 (opening paragraph; not a numbered item). A measure on the subsets of `ℝ` vanishes identically
when it is zero on every set. A measure is non-vanishing when it does not vanish identically, that is,
`¬ VanishesIdentically μ`. new. -/
def VanishesIdentically (μ : Set ℝ → ENNReal) : Prop :=
  ∀ X : Set ℝ, μ X = 0

/-- Halbeisen 29 (opening paragraph; sanity check of the measure vocabulary). The zero function is a finite
σ-additive measure on all subsets of `ℝ` that is zero for points; it vanishes identically. new. -/
theorem isFiniteSigmaMeasure_zero :
    IsFiniteSigmaMeasure (fun _ => 0) ∧ IsZeroForPoints (fun _ => 0) ∧
      VanishesIdentically (fun _ => 0) :=
  ⟨⟨fun _ _ _ _ => by simp, by simp⟩, fun _ => rfl, fun _ => rfl⟩

/-- Halbeisen 29.D.bk_matrix. A BK-Matrix is an infinite matrix `A i k` of subsets of `[0,1]`, indexed by
`i, k ∈ ω`, with three clauses: each set lies in `[0,1]`; for each `i` the sets `A i k` over `k` cover `[0,1]`;
for each `i` distinct columns are disjoint; and for every `f : ω → ω` the intersection over `i` of the
unions of `A i j` for `j ≤ f i` is countable. new. -/
def IsBKMatrix (A : ℕ → ℕ → Set ℝ) : Prop :=
  (∀ i k, A i k ⊆ Icc (0 : ℝ) 1) ∧
  (∀ i, ⋃ k, A i k = Icc (0 : ℝ) 1) ∧
  (∀ i k k', k ≠ k' → Disjoint (A i k) (A i k')) ∧
  (∀ f : ℕ → ℕ, (⋂ i, ⋃ j ∈ Iic (f i), A i j).Countable)

/-- Halbeisen 29.D.pointwise_order (bridge to Mathlib). For `f g : ω → ω`, `f ≤ g` in the pointwise sense
means `f n ≤ g n` for all `n`. mathlib: the order on `ℕ → ℕ` is Mathlib's pointwise order. -/
theorem pointwise_le_iff (f g : ℕ → ℕ) : f ≤ g ↔ ∀ n, f n ≤ g n :=
  Pi.le_def

/-- Halbeisen 29.D.lambda_f. For a family `F` of functions in `ω^ω`, the set of cardinals `κ` such that for
every `g` the members of `F` that lie pointwise below `g` form a family of size less than `κ`. The book's
`λ(F)` is the least element of this set. new. -/
def lambdaSet (F : Set (ℕ → ℕ)) : Set Cardinal.{0} :=
  {κ | ∀ g : ℕ → ℕ, Cardinal.mk ↥({f ∈ F | f ≤ g} : Set (ℕ → ℕ)) < κ}

/-- Halbeisen 29.D.lambda_f. The book's `λ(F)`: the least cardinal of `lambdaSet F`. new (the set is nonempty,
see `lambdaSet_nonempty`, so the `sInf` is the least element and not a junk value). -/
noncomputable def lambdaF (F : Set (ℕ → ℕ)) : Cardinal.{0} :=
  sInf (lambdaSet F)

/-- Halbeisen 29.D.lambda_f (basic API). The successor of `𝔠` lies in `lambdaSet F` for every family `F`, so
the set is nonempty. new. -/
theorem succ_continuum_mem_lambdaSet (F : Set (ℕ → ℕ)) :
    Order.succ Cardinal.continuum ∈ lambdaSet F := by
  intro g
  calc Cardinal.mk ↥({f ∈ F | f ≤ g} : Set (ℕ → ℕ)) ≤ Cardinal.mk (ℕ → ℕ) := Cardinal.mk_set_le _
    _ = Cardinal.continuum := mk_baire_space
    _ < Order.succ Cardinal.continuum := Order.lt_succ _

/-- Halbeisen 29.D.lambda_f (basic API). The set `lambdaSet F` is nonempty. new. -/
theorem lambdaSet_nonempty (F : Set (ℕ → ℕ)) : (lambdaSet F).Nonempty :=
  ⟨_, succ_continuum_mem_lambdaSet F⟩

/-- Halbeisen 29.S.lambda_bounds (the upper bound the book asserts with the definition). For every family
`F ⊆ ω^ω`, `λ(F) ≤ 𝔠⁺`. new. -/
theorem lambdaF_le_succ_continuum (F : Set (ℕ → ℕ)) :
    lambdaF F ≤ Order.succ Cardinal.continuum :=
  csInf_le' (succ_continuum_mem_lambdaSet F)

/-- Halbeisen 29.D.compact_set (the basic open set `O_s`, the book's Chapter 22 notation). For a finite
sequence `s`, the set of functions in `ω^ω` that extend `s`. new: stated here because the definition of
compactness uses it; Chapter 22 should reuse this name. -/
def baireCylinder (s : List ℕ) : Set (ℕ → ℕ) :=
  {f | ∀ (i : ℕ) (h : i < s.length), f i = s[i]'h}

/-- Halbeisen 29.D.compact_set (bridge to Mathlib). The basic open set of the first `n` values of `x` is
Mathlib's cylinder `PiNat.cylinder x n`. new. -/
theorem baireCylinder_ofFn (x : ℕ → ℕ) (n : ℕ) :
    baireCylinder (List.ofFn fun i : Fin n => x i) = PiNat.cylinder x n := by
  ext y
  simp only [baireCylinder, List.length_ofFn, List.getElem_ofFn, mem_ofPred_eq, PiNat.mem_cylinder_iff]

/-- Halbeisen 29.S.lambda_bounds (the lower bound the book asserts). If `F` is uncountable, then `ω₁ ≤ λ(F)`.
The witness is an infinite set of members of `F` lying pointwise below one function, found from a point
of `F` outside every countable basic open set. new. -/
theorem aleph_one_le_lambdaF {F : Set (ℕ → ℕ)} (hF : ¬ F.Countable) :
    Cardinal.aleph 1 ≤ lambdaF F := by
  classical
  -- A point of `F` outside every basic open set that meets `F` in a countable set.
  obtain ⟨x, hxF, hxB⟩ : ∃ x ∈ F, ∀ s : List ℕ, (F ∩ baireCylinder s).Countable →
      x ∉ baireCylinder s := by
    by_contra hcon
    apply hF
    have hsub : F ⊆ ⋃ s : {s : List ℕ // (F ∩ baireCylinder s).Countable},
        F ∩ baireCylinder s.1 := by
      intro y hy
      have hex : ∃ s : List ℕ, (F ∩ baireCylinder s).Countable ∧ y ∈ baireCylinder s := by
        by_contra h'
        exact hcon ⟨y, hy, fun s hs hys => h' ⟨s, hs, hys⟩⟩
      obtain ⟨s, hs, hys⟩ := hex
      exact mem_iUnion.2 ⟨⟨s, hs⟩, hy, hys⟩
    exact Set.Countable.mono hsub (Set.countable_iUnion fun s => s.2)
  have hxcyl : ∀ n : ℕ, x ∈ baireCylinder (List.ofFn fun i : Fin n => x i) := by
    intro n i hi
    simp
  have hnc : ∀ n : ℕ, ∀ T : Finset (ℕ → ℕ), ∃ f, f ∈ F ∩ baireCylinder (List.ofFn fun i : Fin n => x i)
      ∧ f ∉ T := by
    intro n T
    by_contra hcon
    have hsub : F ∩ baireCylinder (List.ofFn fun i : Fin n => x i) ⊆ T := by
      intro f hf
      by_contra hfT
      exact hcon ⟨f, hf, hfT⟩
    apply hxB (List.ofFn fun i : Fin n => x i)
    · exact (T.finite_toSet.countable).mono hsub
    · exact hxcyl n
  choose φ hφ using hnc
  -- a sequence of distinct members of `F`, the n-th lying in the n-th basic open set around `x`
  let P : ℕ → Finset (ℕ → ℕ) := fun n =>
    Nat.rec (motive := fun _ => Finset (ℕ → ℕ)) ∅ (fun k T => insert (φ k T) T) n
  have hPsucc : ∀ n, P (n + 1) = insert (φ n (P n)) (P n) := fun n => rfl
  have hmono : Monotone P := monotone_nat_of_le_succ fun n => by
    rw [hPsucc]
    exact Finset.subset_insert _ _
  obtain ⟨f, hf⟩ : ∃ f : ℕ → ℕ → ℕ, ∀ n, f n = φ n (P n) := ⟨fun n => φ n (P n), fun n => rfl⟩
  have hfP : ∀ n, f n ∈ P (n + 1) := fun n => by
    rw [hf, hPsucc]
    exact Finset.mem_insert_self _ _
  have hinj : Function.Injective f := by
    have key : ∀ n m, n < m → f n ≠ f m := by
      intro n m hnm heq
      have h1 : f n ∈ P m := hmono (Nat.succ_le_of_lt hnm) (hfP n)
      have h2 : f m ∉ P m := by
        rw [hf]
        exact (hφ m (P m)).2
      exact h2 (heq ▸ h1)
    intro a b hab
    by_contra hne
    rcases Nat.lt_or_gt_of_ne hne with h | h
    · exact key a b h hab
    · exact key b a h hab.symm
  -- the bound: `f n k = x k` for `k < n`, and the finitely many earlier values bound the rest
  obtain ⟨g, hg⟩ : ∃ g : ℕ → ℕ, ∀ k, g k = x k + ∑ j ∈ Finset.range (k + 1), f j k :=
    ⟨fun k => x k + ∑ j ∈ Finset.range (k + 1), f j k, fun k => rfl⟩
  have hbound : ∀ n, f n ≤ g := by
    intro n
    refine Pi.le_def.2 fun k => ?_
    rw [hg k]
    rcases lt_or_ge k n with hkn | hnk
    · have hc : φ n (P n) ∈ baireCylinder (List.ofFn fun i : Fin n => x i) := (hφ n (P n)).1.2
      have hk : φ n (P n) k = (List.ofFn fun i : Fin n => x i)[k]'(by simpa using hkn) :=
        hc k (by simpa using hkn)
      have hfk : f n k = x k := by
        rw [hf, hk]
        simp
      omega
    · have hmem : n ∈ Finset.range (k + 1) := Finset.mem_range.2 (Nat.lt_succ_of_le hnk)
      have hle : f n k ≤ ∑ j ∈ Finset.range (k + 1), f j k :=
        Finset.single_le_sum (f := fun j => f j k) (fun j _ => Nat.zero_le _) hmem
      omega
  have hinf : ({h ∈ F | h ≤ g} : Set (ℕ → ℕ)).Infinite := by
    refine Set.Infinite.mono ?_ (Set.infinite_range_of_injective hinj)
    rintro _ ⟨n, rfl⟩
    exact ⟨by rw [hf]; exact (hφ n (P n)).1.1, hbound n⟩
  apply le_csInf (lambdaSet_nonempty F)
  intro κ hκ
  have hlt : Cardinal.mk ↥({h ∈ F | h ≤ g} : Set (ℕ → ℕ)) < κ := hκ g
  have hge : Cardinal.aleph0 ≤ Cardinal.mk ↥({h ∈ F | h ≤ g} : Set (ℕ → ℕ)) :=
    Cardinal.infinite_iff.1 (Set.infinite_coe_iff.2 hinf)
  rw [← Cardinal.succ_aleph0]
  exact Order.succ_le_of_lt (lt_of_le_of_lt hge hlt)

/-- Halbeisen 29.S.lambda_bounds (the lower bound the book asserts). A family `F ⊆ ω^ω` of size `𝔠` has
`ω₁ ≤ λ(F) ≤ 𝔠⁺`. new. -/
theorem aleph_one_le_lambdaF_of_card {F : Set (ℕ → ℕ)} (hF : Cardinal.mk ↥F = Cardinal.continuum) :
    Cardinal.aleph 1 ≤ lambdaF F := by
  apply aleph_one_le_lambdaF
  intro hc
  have hct : Countable ↥F := Set.countable_coe_iff.2 hc
  have h1 : Cardinal.mk ↥F ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [hF] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)

/-- Halbeisen 29.D.l_cardinal. The cardinal `𝔩`: the least value of `λ(F)` over families `F ⊆ ω^ω` of
cardinality `𝔠`. new. -/
noncomputable def lCardinal : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), Cardinal.mk ↥F = Cardinal.continuum ∧ lambdaF F = κ}

/-- Halbeisen 29.D.l_cardinal (basic API: the minimum is attained). Some family of size `𝔠` has
`λ(F) = 𝔩`. new. -/
theorem exists_lambdaF_eq_lCardinal :
    ∃ F : Set (ℕ → ℕ), Cardinal.mk ↥F = Cardinal.continuum ∧ lambdaF F = lCardinal := by
  have hne : ({κ : Cardinal.{0} | ∃ F : Set (ℕ → ℕ), Cardinal.mk ↥F = Cardinal.continuum ∧ lambdaF F = κ}).Nonempty :=
    ⟨lambdaF univ, univ, by rw [Cardinal.mk_univ, mk_baire_space], rfl⟩
  exact csInf_mem hne

/-- Halbeisen 29.D.l_cardinal (the minimum is below every value). For a family of size `𝔠`, `𝔩 ≤ λ(F)`. new. -/
theorem lCardinal_le_lambdaF {F : Set (ℕ → ℕ)} (hF : Cardinal.mk ↥F = Cardinal.continuum) :
    lCardinal ≤ lambdaF F :=
  csInf_le' ⟨F, hF, rfl⟩

/-- Halbeisen 29.S.lambda_bounds, applied to 29.D.l_cardinal: `𝔩 ≤ 𝔠⁺`. new. -/
theorem lCardinal_le_succ_continuum : lCardinal ≤ Order.succ Cardinal.continuum := by
  obtain ⟨F, -, hF⟩ := exists_lambdaF_eq_lCardinal
  rw [← hF]
  exact lambdaF_le_succ_continuum F

/-- Halbeisen 29.D.l_cardinal, with the lower bound of 29.S.lambda_bounds: `ω₁ ≤ 𝔩`. new. -/
theorem aleph_one_le_lCardinal : Cardinal.aleph 1 ≤ lCardinal := by
  obtain ⟨F, hF, hlam⟩ := exists_lambdaF_eq_lCardinal
  rw [← hlam]
  exact aleph_one_le_lambdaF_of_card hF

/-- Halbeisen 29.D.compact_set. A set `X ⊆ ω^ω` is compact when, for every set `S` of finite sequences
whose basic open sets cover `X`, finitely many members of `S` already cover `X`. variant: bridged to
Mathlib's `IsCompact` by `isBaireCompact_iff_isCompact`. -/
def IsBaireCompact (X : Set (ℕ → ℕ)) : Prop :=
  ∀ S : Set (List ℕ), X ⊆ ⋃ s ∈ S, baireCylinder s →
    ∃ T : Finset (List ℕ), (↑T : Set (List ℕ)) ⊆ S ∧ X ⊆ ⋃ s ∈ T, baireCylinder s

/-- Halbeisen 29.D.compact_set (basic API). Each basic open set `O_s` is open in `ω^ω`. new. -/
theorem isOpen_baireCylinder (s : List ℕ) : IsOpen (baireCylinder s) := by
  have h : baireCylinder s = ⋂ i : Fin s.length, (fun f : ℕ → ℕ => f i.1) ⁻¹' {s.get i} := by
    ext f
    simp only [baireCylinder, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
    constructor
    · intro hf i
      exact hf i.1 i.2
    · intro hf i hi
      exact hf ⟨i, hi⟩
  rw [h]
  exact isOpen_iInter_of_finite fun i => (isOpen_discrete _).preimage (continuous_apply _)

/-- Halbeisen 29.D.compact_set (basic API). Every open set `U` of `ω^ω` and every point of `U` lie in a
basic open set `O_s` contained in `U`. new. -/
theorem exists_baireCylinder_subset {U : Set (ℕ → ℕ)} (hU : IsOpen U) {f : ℕ → ℕ} (hf : f ∈ U) :
    ∃ s : List ℕ, f ∈ baireCylinder s ∧ baireCylinder s ⊆ U := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU f hf
  set N := I.sup id + 1 with hN
  refine ⟨List.ofFn fun i : Fin N => f i, ?_, ?_⟩
  · intro i hi
    simp only [List.getElem_ofFn]
  · intro g hg
    apply hsub
    rw [Set.mem_pi]
    intro a ha
    have h1 : a ≤ I.sup id := Finset.le_sup (f := id) ha
    have haN : a < (List.ofFn fun i : Fin N => f i).length := by
      simp only [List.length_ofFn]
      omega
    have hga : g a = f a := by
      rw [hg a haN]
      simp only [List.getElem_ofFn]
    rw [hga]
    exact (hu a ha).2

/-- Halbeisen 29.D.compact_set (bridge to Mathlib, one direction). A compact set in the book's sense is
compact in Mathlib's sense. variant. -/
theorem isCompact_of_isBaireCompact {X : Set (ℕ → ℕ)} (hX : IsBaireCompact X) : IsCompact X := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hXU => ?_
  have hcov : ∀ x ∈ X, ∃ s : List ℕ, x ∈ baireCylinder s ∧ ∃ i, baireCylinder s ⊆ U i := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hXU hx)
    obtain ⟨s, hxs, hsub⟩ := exists_baireCylinder_subset (hU i) hi
    exact ⟨s, hxs, i, hsub⟩
  set S : Set (List ℕ) := {s | ∃ i, baireCylinder s ⊆ U i} with hSdef
  have hkey : ∀ s ∈ S, ∃ i, baireCylinder s ⊆ U i := fun s hs => hs
  obtain ⟨T, hTS, hTX⟩ := hX S (fun x hx => by
    obtain ⟨s, hxs, hs⟩ := hcov x hx
    exact mem_iUnion₂.2 ⟨s, hs, hxs⟩)
  have hφT : ∀ s ∈ T, ∃ i, baireCylinder s ⊆ U i := fun s hs => hkey s (hTS (Finset.mem_coe.2 hs))
  choose φ hφ using hφT
  refine ⟨T.attach.image (fun s => φ s.1 s.2), fun x hx => ?_⟩
  obtain ⟨s, hsT, hxs⟩ := mem_iUnion₂.1 (hTX hx)
  exact mem_iUnion₂.2 ⟨φ s hsT, Finset.mem_image.2 ⟨⟨s, hsT⟩, Finset.mem_attach _ _, rfl⟩, hφ s hsT hxs⟩

/-- Halbeisen 29.D.compact_set (bridge to Mathlib, other direction). A set compact in Mathlib's sense is compact
in the book's sense. variant. -/
theorem isBaireCompact_of_isCompact {X : Set (ℕ → ℕ)} (hX : IsCompact X) : IsBaireCompact X := by
  intro S hS
  obtain ⟨t, ht⟩ := hX.elim_finite_subcover (fun s : S => baireCylinder s.1)
    (fun s => isOpen_baireCylinder _) (by
      intro x hx
      obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 (hS hx)
      exact mem_iUnion.2 ⟨⟨s, hs⟩, hxs⟩)
  refine ⟨t.image Subtype.val, ?_, ?_⟩
  · intro s hs
    obtain ⟨a, -, rfl⟩ := Finset.mem_image.1 hs
    exact a.2
  · intro x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
    exact mem_iUnion₂.2 ⟨i.1, Finset.mem_image_of_mem _ hi, hxi⟩

/-- Halbeisen 29.D.compact_set (bridge to Mathlib). A set `X ⊆ ω^ω` is compact in the book's sense exactly
when Mathlib's `IsCompact` holds of it. variant. -/
theorem isBaireCompact_iff_isCompact (X : Set (ℕ → ℕ)) : IsBaireCompact X ↔ IsCompact X :=
  ⟨isCompact_of_isBaireCompact, isBaireCompact_of_isCompact⟩

/-- Halbeisen 29.D.lusin_set. Lusin sets are the uncountable subsets `X` of `ω^ω` such that every meagre subset
`M` meets `X` in a countable set. Meagre means Chapter 10's `IsMeagreSet`. new. -/
def IsLusinSet (X : Set (ℕ → ℕ)) : Prop :=
  ¬ X.Countable ∧ ∀ M : Set (ℕ → ℕ), IsMeagreSet M → (X ∩ M).Countable

/-- Halbeisen 29.D.k_lusin_set. K-Lusin sets are the uncountable `X ⊆ ω^ω` for which every compact `K`
(in the sense of `IsBaireCompact`) meets `X` in a countable set. new. -/
def IsKLusinSet (X : Set (ℕ → ℕ)) : Prop :=
  ¬ X.Countable ∧ ∀ K : Set (ℕ → ℕ), IsBaireCompact K → (X ∩ K).Countable

/-- Halbeisen 29.D.concentrated_on_q. `X ⊆ ω^ω` is concentrated on `Q` when each open `U` containing `Q` leaves
only countably many points of `X` outside it, that is, `X \ U` is countable. The countable dense hypothesis on
`Q` is not built in here (see the dropped-conditions list). new. -/
def IsConcentratedOn (X Q : Set (ℕ → ℕ)) : Prop :=
  ∀ U : Set (ℕ → ℕ), IsOpen U → Q ⊆ U → (X \ U).Countable

/-- Halbeisen 29.D.concentrated. `X ⊆ ω^ω` is concentrated when there is a countable dense `Q ⊆ ω^ω` on which
`X` is concentrated. new. -/
def IsConcentrated (X : Set (ℕ → ℕ)) : Prop :=
  ∃ Q : Set (ℕ → ℕ), Q.Countable ∧ Dense Q ∧ IsConcentratedOn X Q

end Halbeisen
