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
import Halbeisen.Glossary.Ch12
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen glossary, Chapter 1: The Setting

This file gives the glossary of Chapter 1, which introduces combinatorics informally: infinite sets,
graphs and trees with König's Lemma, reaping families and the cardinal characteristics attached to
them, homogeneous sets for colourings of pairs, Ramsey ultrafilters, and the partition number. The
notions are either Mathlib's, reused from the glossaries of the chapters that define them, or defined
here with a bridge lemma to the nearest notion Mathlib or an earlier glossary has.

Conventions fixed by the chapter's opening paragraphs and section openings:

* `ω` is `ℕ`. A subset of `ω` is a `Set ℕ`; a number used as a set is `Finset.range n` (or `Set.Iio n`).
* "Infinite" for a set is `Set.Infinite`, and for a type it is Mathlib's `Infinite`. "Countable" is
  `Set.Countable`, which includes the finite sets.
* `[S]^n` is Basic's `finSubsets S n`, a set of `Finset`s. Colourings of `n`-element subsets of `ω` are total
  functions `Finset ℕ → Fin r`; only their values on the `n`-element sets matter.
* Homogeneity is Chapter 4's `IsHomogeneous`, which does not require the set to be infinite (the book
  applies the word to finite sets too). The infiniteness of the set is a separate clause, recorded in the
  dropped-conditions list for this chapter.
* `𝔠` is `Cardinal.continuum`, `ℵ₁` is `Cardinal.aleph 1`, and `CH` is Basic's `CH` (the form `ℵ₁ = 𝔠`); the
  book's form is proved equivalent to it below.
* The reaping number of this chapter, `𝔯`, is defined from the chapter's monochromatic notion of a reaping
  family. Chapter 9's `reapingNumber` is built on the splitting notion instead; the two are related by an
  inequality proved below and are not identified here.
* Ultrafilters on `ω` are Mathlib's `Ultrafilter ℕ`. An ultrafilter is free when its filter is contained in the
  cofinite filter (Mathlib's order on filters is reversed, so `F ≤ Filter.cofinite`), as in Chapter 11.
* Trees are rooted: a tree is a Mathlib `SimpleGraph` that is a tree together with a designated root.
* The homogeneous number and the partition number are Chapter 9's; the homogeneous number is shown equal to
  the least size of an unrestricted family containing an infinite homogeneous set for each colouring of pairs.
* The plane is `EuclideanSpace ℝ (Fin 2)`; a copy of the rationals is an isometric image of the rational
  points of the horizontal axis (`IsCopyOfRationals`). Martin's Axiom is Chapter 14's `MA`.
* The Chapter 1 notions of this file need no forcing order: the chapter's conventions for posets are those
  of Chapter 14 and do not apply here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

universe u

/-! ### Graphs and trees -/

/-- Halbeisen 1.D.tree. A rooted tree is a graph on a vertex type `V`, which is connected and
cycle-free, together with one designated vertex, the root. variant: Mathlib's `SimpleGraph.IsTree` (connected
and acyclic) plus the root; the bridge is `RootedTree.connected_and_acyclic`. -/
structure RootedTree (V : Type u) where
  /-- The underlying simple graph. -/
  graph : SimpleGraph V
  /-- The graph is connected and cycle-free. -/
  isTree : graph.IsTree
  /-- The designated root. -/
  root : V

/-- Halbeisen 1.D.tree (bridge). A rooted tree is connected and cycle-free as a graph, which is the
content of the book's definition apart from the root. variant. -/
theorem RootedTree.connected_and_acyclic {V : Type u} (T : RootedTree V) :
    T.graph.Connected ∧ T.graph.IsAcyclic :=
  ⟨T.isTree.connected, T.isTree.isAcyclic⟩

/-- Halbeisen 1.D.finitely_branching. A rooted tree is finitely branching when every vertex has only
finitely many neighbours. variant: Mathlib's `SimpleGraph.LocallyFinite` is the same condition with data;
the bridge is `RootedTree.isFinitelyBranching_iff`. -/
def RootedTree.IsFinitelyBranching {V : Type u} (T : RootedTree V) : Prop :=
  ∀ v : V, (T.graph.neighborSet v).Finite

/-- Halbeisen 1.D.finitely_branching (bridge). A rooted tree is finitely branching exactly when its graph is
locally finite in Mathlib's sense, that is when it has a `Fintype` structure on each neighbour set. variant. -/
theorem RootedTree.isFinitelyBranching_iff {V : Type u} (T : RootedTree V) :
    T.IsFinitelyBranching ↔ Nonempty T.graph.LocallyFinite := by
  unfold RootedTree.IsFinitelyBranching
  rw [Classical.nonempty_pi]
  exact forall_congr' fun v => Set.finite_def

/-! ### Branches -/

/-- Halbeisen 1.D.branch. A finite edge-path from the vertex `r` of the graph `G` is a list of vertices
`l` beginning with `r`, consecutive vertices adjacent, and no edge occurring twice. new. -/
def IsEdgePathFrom {V : Type u} (G : SimpleGraph V) (r : V) (l : List V) : Prop :=
  l.head? = some r ∧ (∀ p ∈ l.zip l.tail, G.Adj p.1 p.2) ∧
    ((l.zip l.tail).map fun p => Sym2.mk (p.1, p.2)).Nodup

/-- Halbeisen 1.D.branch. A finite branch through `G` from `r` is a finite edge-path from `r` that cannot be
extended to a longer edge-path from `r`, that is, a maximal one. new. -/
def IsFiniteBranch {V : Type u} (G : SimpleGraph V) (r : V) (l : List V) : Prop :=
  IsEdgePathFrom G r l ∧ ∀ w : V, ¬ IsEdgePathFrom G r (l ++ [w])

/-- Halbeisen 1.D.branch. An infinite branch through `G` from `r` is a sequence `b` of vertices with
`b 0 = r`, consecutive vertices adjacent, and no edge occurring twice. Such a sequence is maximal
automatically, since it has no end. new. -/
def IsInfiniteBranch {V : Type u} (G : SimpleGraph V) (r : V) (b : ℕ → V) : Prop :=
  b 0 = r ∧ (∀ n : ℕ, G.Adj (b n) (b (n + 1))) ∧
    Function.Injective (fun n : ℕ => Sym2.mk (b n, b (n + 1)))

/-- Halbeisen 1.D.branch. A branch through `G` from `r` is either a finite branch or an infinite branch;
the input is a finite list or an infinite sequence of vertices. new. -/
def IsBranch {V : Type u} (G : SimpleGraph V) (r : V) : List V ⊕ (ℕ → V) → Prop :=
  Sum.elim (IsFiniteBranch G r) (IsInfiniteBranch G r)

/-! ### Reaping families and the reaping number -/

/-- Halbeisen 1.D.reaping_family. A reaping family is a family `R` of infinite subsets of `ω` such that
every colouring of `ω` with two colours makes some member of `R` monochromatic. new (the monochromatic
notion of Chapter 1; Chapter 9's `IsReapingFamily` is the splitting notion, related by
`isReapingFamily_of_isMonochromaticReapingFamily`). -/
def IsMonochromaticReapingFamily (R : Set (Set ℕ)) : Prop :=
  (∀ x ∈ R, x.Infinite) ∧ ∀ c : ℕ → Fin 2, ∃ y ∈ R, ∃ i : Fin 2, ∀ n ∈ y, c n = i

/-- Halbeisen 1.D.reaping_family (basic API). The family `[ω]^ω` of all infinite subsets of `ω` is a reaping
family: every two-colouring has an infinite colour class. new. -/
theorem isMonochromaticReapingFamily_infSubsets :
    IsMonochromaticReapingFamily (infSubsets (Set.univ : Set ℕ)) := by
  refine ⟨fun x hx => ((mem_infSubsets_nat _ _).1 hx).2, fun c => ?_⟩
  obtain ⟨i, hi⟩ := Finite.exists_infinite_fiber c
  exact ⟨c ⁻¹' {i}, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.infinite_coe_iff.1 hi⟩, i,
    fun n hn => by simpa using hn⟩

/-- Halbeisen 1.D.reaping_number. The reaping number `𝔯` is the least cardinality of a monochromatic reaping
family (Chapter 1's notion). new (an `sInf`). -/
noncomputable def monochromaticReapingNumber : Cardinal.{0} :=
  sInf {κ | ∃ R : Set (Set ℕ), IsMonochromaticReapingFamily R ∧ Cardinal.mk R = κ}

/-- Halbeisen 1.D.reaping_number (basic API). Every monochromatic reaping family has cardinality at least
`𝔯`. new. -/
theorem monochromaticReapingNumber_le_of_witness {R : Set (Set ℕ)}
    (hR : IsMonochromaticReapingFamily R) : monochromaticReapingNumber ≤ Cardinal.mk R := by
  unfold monochromaticReapingNumber
  exact csInf_le' ⟨R, hR, rfl⟩

/-- Halbeisen 1.D.reaping_number (sanity check). The least cardinality is attained by some monochromatic
reaping family; the set of cardinalities is nonempty (it contains that of `[ω]^ω`), so the value is not the
junk value of an empty infimum. new. -/
theorem monochromaticReapingNumber_exists_witness :
    ∃ R : Set (Set ℕ), IsMonochromaticReapingFamily R ∧ Cardinal.mk R = monochromaticReapingNumber := by
  unfold monochromaticReapingNumber
  have hne : Set.Nonempty
      {κ : Cardinal.{0} | ∃ R : Set (Set ℕ), IsMonochromaticReapingFamily R ∧ Cardinal.mk R = κ} :=
    ⟨_, infSubsets (Set.univ : Set ℕ), isMonochromaticReapingFamily_infSubsets, rfl⟩
  exact csInf_mem hne

/-- Halbeisen 1.D.reaping_number (basic API). `𝔯 ≤ 𝔠`, witnessed by `[ω]^ω`. new. -/
theorem monochromaticReapingNumber_le_continuum :
    monochromaticReapingNumber ≤ Cardinal.continuum :=
  (monochromaticReapingNumber_le_of_witness isMonochromaticReapingFamily_infSubsets).trans
    mk_infSubsets_le_continuum

/-- Halbeisen 1.D.reaping_family (bridge). A monochromatic reaping family is a reaping family in the sense of
Chapter 9: no infinite set splits every member of it. Given an infinite `x`, colour `n` by whether it lies in
`x`; a monochromatic member `y` is then not split by `x`. new. -/
theorem isReapingFamily_of_isMonochromaticReapingFamily {R : Set (Set ℕ)}
    (hR : IsMonochromaticReapingFamily R) : IsReapingFamily R := by
  classical
  refine ⟨fun x hx => (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hR.1 x hx⟩, ?_⟩
  rintro ⟨x, hx, h⟩
  let c : ℕ → Fin 2 := fun n => if n ∈ x then 0 else 1
  obtain ⟨y, hy, i, hi⟩ := hR.2 c
  obtain ⟨h1, h2⟩ := h y hy
  have key : ∀ n ∈ y, (n ∈ x ↔ i = 0) := by
    intro n hn
    have hcn := hi n hn
    by_cases hnx : n ∈ x <;> fin_cases i <;> simp_all [c]
  by_cases hi0 : i = 0
  · have hempty : y \ x = ∅ := by
      ext n
      constructor
      · rintro ⟨hn, hnx⟩
        exact absurd ((key n hn).2 hi0) hnx
      · intro hn
        exact hn.elim
    exact h2 (by rw [hempty]; exact Set.finite_empty)
  · have hempty : y ∩ x = ∅ := by
      ext n
      constructor
      · rintro ⟨hn, hnx⟩
        exact absurd ((key n hn).1 hnx) hi0
      · intro hn
        exact hn.elim
    exact h1 (by rw [hempty]; exact Set.finite_empty)

/-- Halbeisen 1.D.reaping_number (bridge to Chapter 9). Every monochromatic reaping family is a reaping family
of Chapter 9, so Chapter 9's reaping number is at most `𝔯`. The family `[ω]^ω` witnesses that the set of
cardinalities is nonempty. new. -/
theorem reapingNumber_le_monochromaticReapingNumber :
    reapingNumber ≤ monochromaticReapingNumber := by
  unfold reapingNumber monochromaticReapingNumber
  refine csInf_le_csInf' ⟨_, infSubsets (Set.univ : Set ℕ), isMonochromaticReapingFamily_infSubsets, rfl⟩ ?_
  rintro κ ⟨R, hR, rfl⟩
  exact ⟨R, isReapingFamily_of_isMonochromaticReapingFamily hR, rfl⟩

/-! ### The continuum hypothesis -/

/-- Halbeisen 1.D.continuum_hypothesis (bridge). The Continuum Hypothesis `CH` (Basic's `ℵ₁ = 𝔠`) holds exactly
when every subset of the reals is countable or has cardinality `𝔠`. new (`CH` is Basic's). -/
theorem ch_iff_forall_subset_countable_or_continuum :
    CH ↔ ∀ A : Set ℝ, A.Countable ∨ Cardinal.mk A = Cardinal.continuum := by
  constructor
  · intro h A
    by_cases hA : A.Countable
    · exact Or.inl hA
    · right
      have hlt : Cardinal.aleph0 < Cardinal.mk A :=
        not_le.mp fun hle => hA (Cardinal.le_aleph0_iff_set_countable.1 hle)
      have hA1 : Cardinal.aleph 1 ≤ Cardinal.mk A := by
        rw [← Cardinal.succ_aleph0]
        exact Order.succ_le_of_lt hlt
      have hle : Cardinal.mk A ≤ Cardinal.continuum := by
        rw [← Cardinal.mk_real]
        exact Cardinal.mk_set_le A
      unfold CH at h
      rw [h] at hA1
      exact le_antisymm hle hA1
  · intro h
    unfold CH
    have h1 : Cardinal.aleph 1 ≤ Cardinal.continuum := Cardinal.aleph_one_le_continuum
    rcases h1.lt_or_eq with hlt | heq
    swap
    · exact heq
    exfalso
    have hbig : Cardinal.aleph 1 ≤ Cardinal.mk (Set.univ : Set ℝ) := by
      rw [Cardinal.mk_univ, Cardinal.mk_real]
      exact h1
    obtain ⟨A, _, hAcard⟩ := Cardinal.le_mk_iff_exists_subset.1 hbig
    have hnc : ¬ A.Countable := fun hc => by
      have := Cardinal.le_aleph0_iff_set_countable.2 hc
      rw [hAcard] at this
      exact absurd this (not_le.mpr Cardinal.aleph0_lt_aleph_one)
    rcases h A with hc | hc
    · exact hnc hc
    · rw [hAcard] at hc
      exact hlt.ne hc

/-! ### Homogeneous sets, Ramsey ultrafilters and the partition number -/

/-- Halbeisen 1.D.ramsey_ultrafilter. A free ultrafilter `U` on `ω` is a Ramsey ultrafilter in the general
sense when, for every `n` and every colouring of the `n`-element subsets of `ω` with finitely many colours,
some member of `U` is homogeneous for the colouring. new. -/
def IsRamseyUltrafilterGeneral (U : Ultrafilter ℕ) : Prop :=
  IsFreeUltrafilter U ∧ ∀ (n r : ℕ) (π : Finset ℕ → Fin r), ∃ x ∈ U, IsHomogeneous π n x

/-- Halbeisen 1.D.ramsey_ultrafilter (bridge to Chapter 11). A general Ramsey ultrafilter is a Ramsey ultrafilter
of Chapter 11, which uses colourings of pairs with two colours. The converse is the book's Proposition 11.7,
not proved here. variant. -/
theorem isRamseyUltrafilter_of_general {U : Ultrafilter ℕ} (h : IsRamseyUltrafilterGeneral U) :
    IsRamseyUltrafilter U :=
  ⟨h.1, fun π => h.2 2 2 π⟩

/-!
The homogeneous number `𝔥𝔬𝔪` (Halbeisen 1.D.homogeneous_number) and the partition number `𝔭𝔞𝔯`
(Halbeisen 1.D.partition_number) are Chapter 9's `homogeneityNumber` and `partitionNumber`, reused unchanged.
Chapter 9's `homogeneityNumber` takes families inside `[ω]^ω`; the bridge below shows that this does not change
the least cardinality. Chapter 4's `IsAlmostHomogeneous` (Halbeisen 1.D.almost_homogeneous) is reused unchanged.
-/

/-- Halbeisen 1.D.homogeneous_number (bridge to Chapter 9). Chapter 9's `homogeneityNumber`, defined over
families of infinite sets, equals the least cardinality of an arbitrary family that contains, for every
two-colouring of pairs, an infinite homogeneous set (Chapter 1's form: the homogeneous sets are infinite, the
family itself is unrestricted). new. -/
theorem homogeneityNumber_eq_sInf_infinite_homogeneous :
    homogeneityNumber = sInf {κ : Cardinal.{0} | ∃ F : Set (Set ℕ),
      (∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, x.Infinite ∧ IsHomogeneous π 2 x) ∧ Cardinal.mk F = κ} := by
  unfold homogeneityNumber
  set A := {κ : Cardinal.{0} | ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧
    (∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) ∧ Cardinal.mk F = κ} with hA
  set B := {κ : Cardinal.{0} | ∃ F : Set (Set ℕ),
      (∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, x.Infinite ∧ IsHomogeneous π 2 x) ∧ Cardinal.mk F = κ} with hB
  have hAB : A ⊆ B := by
    rintro κ ⟨F, hF, hH, rfl⟩
    refine ⟨F, fun π => ?_, rfl⟩
    obtain ⟨x, hx, h⟩ := hH π
    exact ⟨x, hx, ((mem_infSubsets_nat _ _).1 (hF hx)).2, h⟩
  have hBA : ∀ κ ∈ B, ∃ κ' ∈ A, κ' ≤ κ := by
    rintro κ ⟨F, hH, rfl⟩
    refine ⟨Cardinal.mk ↥(F ∩ infSubsets (Set.univ : Set ℕ)),
      ⟨_, Set.inter_subset_right, fun π => ?_, rfl⟩,
      Cardinal.mk_le_mk_of_subset Set.inter_subset_left⟩
    obtain ⟨x, hx, hinf, h⟩ := hH π
    exact ⟨x, ⟨hx, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hinf⟩⟩, h⟩
  rcases B.eq_empty_or_nonempty with hBe | hBne
  · have hAe : A = ∅ := Set.eq_empty_of_subset_empty (hBe ▸ hAB)
    rw [hAe, hBe]
  · obtain ⟨κ', hκ'A, hle⟩ := hBA _ (csInf_mem hBne)
    exact le_antisymm ((csInf_le' hκ'A).trans hle) (csInf_le_csInf' ⟨κ', hκ'A⟩ hAB)

/-! ### Copies of the rationals in the plane -/

/-- Halbeisen 1 (glossary for the unnumbered plane-colouring remark; the notion is made precise in the
book's Chapter 4, Related Result 4). A subset of the Euclidean plane is a copy of the rationals when it is
the image, under an isometry of the plane, of the rational points `(q, 0)` of the horizontal axis. Rigid
motions are taken to be all isometries; the reflection in the horizontal axis fixes those points, so the
family of copies is the same as with orientation-preserving motions only. new. -/
def IsCopyOfRationals (A : Set (EuclideanSpace ℝ (Fin 2))) : Prop :=
  ∃ σ : EuclideanSpace ℝ (Fin 2) ≃ᵢ EuclideanSpace ℝ (Fin 2),
    A = σ '' Set.range fun q : ℚ => !₂[(q : ℝ), 0]

/-- Halbeisen 1 (glossary, sanity check). The rational points of the horizontal axis form a copy of the
rationals (take the identity). new. -/
theorem isCopyOfRationals_rationalPoints :
    IsCopyOfRationals (Set.range fun q : ℚ => !₂[(q : ℝ), 0]) :=
  ⟨IsometryEquiv.refl _, (Set.image_id _).symm⟩

end Halbeisen
