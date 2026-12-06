/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch22
import Halbeisen.Ch04
import Halbeisen.Ch09.Part1

/-!
# `Halbeisen.Ch09.Part2` (part 2 of 2)

This module consolidates 23 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch09.S_ten_cardinals_uncountable_le_c`: Halbeisen 9.S.ten_cardinals_uncountable_le_c: the cardinal characteristics lie between aleph one and the continuum
* `Halbeisen.Ch09.S_ramsey_homogeneous_set`: Halbeisen 9.S.ramsey_homogeneous_set: an infinite homogeneous set for every two-colouring of pairs
* `Halbeisen.Ch09.I9_11`: Halbeisen 9.11: the larger of the reaping and dominating numbers is at most the homogeneity number
* `Halbeisen.Ch09.S_par_uncountable`: Halbeisen 9.S.par_uncountable: the partition number is uncountable
* `Halbeisen.Ch09.I9_14`: Halbeisen 9.14: a mad family of size continuum whose members are homogeneous for a given colouring
* `Halbeisen.Ch09.I9_15`: Halbeisen 9.15: the shattering number is at most the partition number
* `Halbeisen.Ch09.I9_16`: Halbeisen 9.16: a mad family refining a small family of mad families
* `Halbeisen.Ch09.I9_17`: Halbeisen 9.17: refining a shattering family of size 𝔥
* `Halbeisen.Ch09.I9_18`: Halbeisen 9.18: the pseudo-intersection number is at most the shattering number
* `Halbeisen.Ch09.S_summary_relations_diagram`: Halbeisen 9.S.summary_relations_diagram: the relations between the thirteen cardinals
* `Halbeisen.Ch09.RR061`: Halbeisen, Related Result 61: the Continuum Hypothesis
* `Halbeisen.Ch09.RR062`: Halbeisen, Related Result 62: the shattering number
* `Halbeisen.Ch09.S_base_matrix_lemma`: Halbeisen 9.S.base_matrix_lemma: the Base Matrix Lemma
* `Halbeisen.Ch09.RR063`: Halbeisen, Related Result 63: the tower number
* `Halbeisen.Ch09.RR064`: Halbeisen, Related Result 64: a chain of continuum many infinite sets of naturals
* `Halbeisen.Ch09.RR065`: Halbeisen, Related Result 65: the σ-reaping number
* `Halbeisen.Ch09.RR066`: Halbeisen, Related Result 66: the independence number and the homogeneity number
* `Halbeisen.Ch09.RR067`: Halbeisen, Related Result 67: Combinatorial properties of maximal almost disjoint families
* `Halbeisen.Ch09.RR069`: Halbeisen, Related Result 69: partitions into closed sets
* `Halbeisen.Ch09.RR070`: Halbeisen, Related Result 70: eventually different families and their relatives
* `Halbeisen.Ch09.RR071`: Halbeisen, Related Result 71: spectra of maximal families
* `Halbeisen.Ch09.RR072`: Halbeisen, Related Result 72: generalised cardinal characteristics
* `Halbeisen.Ch09.RR073`: Halbeisen, Related Result 73: Banach space consequences of independent and almost disjoint families

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_ten_cardinals_uncountable_le_c

/-!
## Halbeisen 9.S.ten_cardinals_uncountable_le_c: the cardinal characteristics lie between aleph one and the continuum

The item claims that every one of the listed cardinal characteristics lies above aleph zero and does not exceed
the continuum, so that under CH all of them equal the continuum. Each characteristic is its glossary definition, a
least cardinal of the glossary's kind, and "uncountable" is rendered as `Cardinal.aleph0 < κ`. The chapter defines
eleven such characteristics (pseudo-intersection, dominating, bounding, splitting, reaping, almost disjoint,
ultrafilter, independence, homogeneity, partition and shattering numbers); with `ω₁` and the continuum they are the
thirteen cardinals of the chapter's title and summary diagram. The book's statement speaks of ten characteristics;
we read it as covering all eleven, and the statements below cover all eleven (a miscount in the book).

Each characteristic is proved directly from its glossary definition, using only the glossary and earlier chapters
(Chapter 4 for the Ramsey-type results). The lower bound for each is the same argument: the least cardinal of a
family is attained, and no countable family has the defining property, because a countable family can be
diagonalised against. The upper bound is a witness of size at most the continuum. The shattering number's lower
bound is proved from the defining property alone. For the upper bound and non-emptiness, a shattering family is built
directly: for each infinite `x`, two disjoint pieces of `x` and a family of `𝔠` almost disjoint sets inside a third
piece are extended to a mad family of size `𝔠`, and the family of these mad families over all infinite `x` shatters
every infinite set. The construction uses a coding of the initial segments of binary sequences and Zorn's lemma; no
transfinite recursion is needed.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Helper lemmas -/

/-- An uncountable set has cardinality above `ℵ₀`. -/
private lemma tc_aleph0_lt_of_not_countable {X : Type} {F : Set X} (h : ¬ F.Countable) :
    Cardinal.aleph0 < #F :=
  not_le.1 (fun hle => h (Cardinal.le_aleph0_iff_set_countable.1 hle))

/-- A nonempty set of cardinals with all members above `ℵ₀` has least member above `ℵ₀`. -/
private lemma tc_aleph0_lt_sInf_of_mem {S : Set Cardinal.{0}} (hne : S.Nonempty)
    (h : ∀ κ ∈ S, Cardinal.aleph0 < κ) : Cardinal.aleph0 < sInf S :=
  h _ (csInf_mem hne)

/-- A countable family of elements of a nonempty type is an enumeration by `ℕ`. -/
private lemma tc_exists_enum {α : Type} [Nonempty α] {S : Set α} (hc : S.Countable) :
    ∃ e : ℕ → α, ∀ x ∈ S, ∃ n, e n = x := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ => Classical.arbitrary α, fun x hx => by simp at hx⟩
  · obtain ⟨f, hf⟩ := hc.exists_eq_range hne
    exact ⟨f, fun x hx => by rw [hf] at hx; exact hx⟩

/-- A countable family of infinite subsets of `ω` has an enumeration by infinite sets. -/
private lemma tc_exists_enum_infinite {S : Set (Set ℕ)} (hS : S ⊆ infSubsets (Set.univ : Set ℕ))
    (hc : S.Countable) : ∃ e : ℕ → Set ℕ, (∀ n, (e n).Infinite) ∧ ∀ x ∈ S, ∃ n, e n = x := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ => univ, fun _ => Set.infinite_univ, fun x hx => by simp at hx⟩
  · obtain ⟨f, hf⟩ := hc.exists_eq_range hne
    refine ⟨f, fun n => ?_, fun x hx => by rw [hf] at hx; exact hx⟩
    have hmem : f n ∈ S := by rw [hf]; exact ⟨n, rfl⟩
    exact ((mem_infSubsets_nat _ _).1 (hS hmem)).2

/-- The diagonal sequence through a decreasing-or-not family of infinite sets: each term lies in the
corresponding set and the sequence is strictly increasing. -/
private noncomputable def tc_diagSeq (z : ℕ → Set ℕ) (hz : ∀ n, (z n).Infinite) : ℕ → ℕ
  | 0 => (hz 0).nonempty.some
  | n + 1 => ((hz (n + 1)).exists_gt (tc_diagSeq z hz n)).choose

private lemma tc_diagSeq_mem (z : ℕ → Set ℕ) (hz : ∀ n, (z n).Infinite) (n : ℕ) :
    tc_diagSeq z hz n ∈ z n := by
  cases n with
  | zero => exact (hz 0).nonempty.some_mem
  | succ n => exact ((hz (n + 1)).exists_gt (tc_diagSeq z hz n)).choose_spec.1

private lemma tc_diagSeq_lt (z : ℕ → Set ℕ) (hz : ∀ n, (z n).Infinite) (n : ℕ) :
    tc_diagSeq z hz n < tc_diagSeq z hz (n + 1) :=
  ((hz (n + 1)).exists_gt (tc_diagSeq z hz n)).choose_spec.2

/-- A decreasing sequence of infinite sets has an infinite almost-pseudo-intersection. -/
private lemma tc_exists_infinite_almostSubset (z : ℕ → Set ℕ) (hz : ∀ n, (z n).Infinite)
    (hanti : Antitone z) : ∃ y : Set ℕ, y.Infinite ∧ ∀ n, AlmostSubset y (z n) := by
  have hmono : StrictMono (tc_diagSeq z hz) := strictMono_nat_of_lt_succ (tc_diagSeq_lt z hz)
  refine ⟨range (tc_diagSeq z hz), Set.infinite_range_of_injective hmono.injective, fun n => ?_⟩
  show (range (tc_diagSeq z hz) \ z n).Finite
  apply ((Set.finite_Iio n).image (tc_diagSeq z hz)).subset
  rintro a ⟨⟨m, rfl⟩, ham⟩
  by_cases hm : m < n
  · exact ⟨m, hm, rfl⟩
  · exact absurd (hanti (not_lt.1 hm) (tc_diagSeq_mem z hz m)) ham

/-- A countable family with the strong finite intersection property has a pseudo-intersection. -/
private lemma tc_hasPseudoIntersection_of_countable {F : Set (Set ℕ)} (hc : F.Countable)
    (hs : HasSFIP F) : HasPseudoIntersection F := by
  rcases F.eq_empty_or_nonempty with rfl | hne
  · refine ⟨univ, Set.infinite_univ, ?_⟩
    intro x hx
    simp at hx
  obtain ⟨e, rfl⟩ := hc.exists_eq_range hne
  obtain ⟨z, hz⟩ : ∃ z : ℕ → Set ℕ, ∀ n, z n = ⋂ k ∈ Finset.range (n + 1), e k := ⟨_, fun n => rfl⟩
  have hzinf : ∀ n, (z n).Infinite := by
    intro n
    have hG : (((Finset.range (n + 1)).image e : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ range e := by
      intro x hx
      obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hx)
      exact ⟨k, rfl⟩
    have h := hs _ hG
    rw [hz n]
    convert h using 1
    ext m
    simp
  have hanti : Antitone z := by
    apply antitone_nat_of_succ_le
    intro n x hx
    simp only [hz, Set.mem_iInter, Finset.mem_range] at hx ⊢
    intro k hk
    exact hx k (by omega)
  obtain ⟨y, hyinf, hyal⟩ := tc_exists_infinite_almostSubset z hzinf hanti
  unfold HasPseudoIntersection IsPseudoIntersection
  refine ⟨y, hyinf, ?_⟩
  rintro _ ⟨k, rfl⟩
  have hzk : z k ⊆ e k := by
    intro x hx
    rw [hz k] at hx
    simp only [Set.mem_iInter, Finset.mem_range] at hx
    exact hx k (Nat.lt_succ_self k)
  show (y \ e k).Finite
  exact (hyal k).subset (fun a ha => ⟨ha.1, fun hza => ha.2 (hzk hza)⟩)

/-- The splitting sequence along an enumeration by infinite sets. -/
private lemma tc_splitter_of_enum {e : ℕ → Set ℕ} (hinf : ∀ n, (e n).Infinite) :
    ∃ x ∈ infSubsets (Set.univ : Set ℕ), ∀ n, Splits x (e n) := by
  obtain ⟨c, hcmono, hcmem⟩ : ∃ c : ℕ → ℕ, StrictMono c ∧
      ∀ k, c k ∈ e (Nat.unpair (k / 2)).1 :=
    ⟨tc_diagSeq (fun k => e (Nat.unpair (k / 2)).1) (fun k => hinf _),
      strictMono_nat_of_lt_succ (tc_diagSeq_lt _ _), tc_diagSeq_mem _ _⟩
  refine ⟨{m | ∃ s, c (2 * s) = m}, ?_, ?_⟩
  · rw [mem_infSubsets_nat]
    refine ⟨Set.subset_univ _, Set.infinite_of_forall_exists_gt ?_⟩
    intro a
    have h1 : 2 * (a + 1) ≤ c (2 * (a + 1)) := hcmono.id_le _
    refine ⟨c (2 * (a + 1)), ⟨a + 1, rfl⟩, ?_⟩
    omega
  · intro n
    constructor
    · apply Set.infinite_of_forall_exists_gt
      intro a
      have hs : (2 * Nat.pair n (a + 1)) / 2 = Nat.pair n (a + 1) := by omega
      have hmem := hcmem (2 * Nat.pair n (a + 1))
      simp only [hs, Nat.unpair_pair] at hmem
      have h1 : 2 * Nat.pair n (a + 1) ≤ c (2 * Nat.pair n (a + 1)) := hcmono.id_le _
      have h2 := Nat.right_le_pair n (a + 1)
      refine ⟨c (2 * Nat.pair n (a + 1)), ⟨hmem, ⟨Nat.pair n (a + 1), rfl⟩⟩, ?_⟩
      omega
    · apply Set.infinite_of_forall_exists_gt
      intro a
      have hs : (2 * Nat.pair n (a + 1) + 1) / 2 = Nat.pair n (a + 1) := by omega
      have hmem := hcmem (2 * Nat.pair n (a + 1) + 1)
      simp only [hs, Nat.unpair_pair] at hmem
      have h1 : 2 * Nat.pair n (a + 1) + 1 ≤ c (2 * Nat.pair n (a + 1) + 1) := hcmono.id_le _
      have h2 := Nat.right_le_pair n (a + 1)
      refine ⟨c (2 * Nat.pair n (a + 1) + 1), ⟨hmem, ?_⟩, ?_⟩
      swap
      · omega
      rintro ⟨t, ht⟩
      have : 2 * t = 2 * Nat.pair n (a + 1) + 1 := hcmono.injective ht
      omega

/-- For a countable family of infinite subsets of `ω`, some infinite set splits every member. -/
private lemma tc_exists_splitter_of_countable {R : Set (Set ℕ)}
    (hR : R ⊆ infSubsets (Set.univ : Set ℕ)) (hc : R.Countable) :
    ∃ x ∈ infSubsets (Set.univ : Set ℕ), ∀ y ∈ R, Splits x y := by
  obtain ⟨e, hinf, he⟩ := tc_exists_enum_infinite hR hc
  obtain ⟨x, hx, hsp⟩ := tc_splitter_of_enum hinf
  refine ⟨x, hx, fun y hy => ?_⟩
  obtain ⟨n, rfl⟩ := he y hy
  exact hsp n

open Classical in
/-- The shrinking step: keep `z ∩ x` when that is infinite, otherwise keep `z \ x`. -/
private noncomputable def tc_shrink (z x : Set ℕ) : Set ℕ :=
  if (z ∩ x).Infinite then z ∩ x else z \ x

private lemma tc_shrink_infinite {z : Set ℕ} (x : Set ℕ) (hz : z.Infinite) :
    (tc_shrink z x).Infinite := by
  unfold tc_shrink
  split_ifs with h
  · exact h
  · intro hfin
    apply hz
    apply (hfin.union (Set.not_infinite.1 h)).subset
    intro a ha
    by_cases hax : a ∈ x
    · exact Or.inr ⟨ha, hax⟩
    · exact Or.inl ⟨ha, hax⟩

private lemma tc_shrink_subset (z x : Set ℕ) : tc_shrink z x ⊆ z := by
  unfold tc_shrink
  split_ifs
  · exact Set.inter_subset_left
  · exact Set.sdiff_subset

private lemma tc_shrink_cases (z x : Set ℕ) : tc_shrink z x ⊆ x ∨ Disjoint (tc_shrink z x) x := by
  unfold tc_shrink
  split_ifs
  · exact Or.inl Set.inter_subset_right
  · exact Or.inr Set.disjoint_sdiff_left

/-- The sequence of shrinkings of an enumeration. -/
private noncomputable def tc_shrinkSeq (e : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => univ
  | n + 1 => tc_shrink (tc_shrinkSeq e n) (e n)

private lemma tc_shrinkSeq_infinite (e : ℕ → Set ℕ) (n : ℕ) : (tc_shrinkSeq e n).Infinite := by
  induction n with
  | zero => exact Set.infinite_univ
  | succ n ih => exact tc_shrink_infinite (e n) ih

/-- A set whose difference from `y` is finite does not split `y`, once it lies inside `x` or misses `x`. -/
private lemma tc_not_splits_of {x y w : Set ℕ} (hw : (y \ w).Finite) (h : w ⊆ x ∨ Disjoint w x) :
    ¬ Splits x y := by
  intro hs
  unfold Splits at hs
  obtain ⟨h1, h2⟩ := hs
  rcases h with h | h
  · exact h2 (hw.subset (fun a ha => ⟨ha.1, fun hwa => ha.2 (h hwa)⟩))
  · exact h1 (hw.subset (fun a ha => ⟨ha.1, fun hwa => Set.disjoint_left.1 h hwa ha.2⟩))

/-- For a countable family of infinite subsets of `ω`, some infinite set is split by none of them. -/
private lemma tc_exists_not_split_countable {S : Set (Set ℕ)}
    (hS : S ⊆ infSubsets (Set.univ : Set ℕ)) (hc : S.Countable) :
    ∃ y ∈ infSubsets (Set.univ : Set ℕ), ∀ x ∈ S, ¬ Splits x y := by
  obtain ⟨e, -, he⟩ := tc_exists_enum_infinite hS hc
  have hanti : Antitone (tc_shrinkSeq e) := by
    apply antitone_nat_of_succ_le
    intro n
    exact tc_shrink_subset _ _
  obtain ⟨y, hyinf, hyal⟩ := tc_exists_infinite_almostSubset (tc_shrinkSeq e)
    (tc_shrinkSeq_infinite e) hanti
  refine ⟨y, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hyinf⟩, ?_⟩
  intro x hx
  obtain ⟨n, rfl⟩ := he x hx
  exact tc_not_splits_of (w := tc_shrinkSeq e (n + 1)) (hyal (n + 1))
    (tc_shrink_cases (tc_shrinkSeq e n) (e n))

/-- An enumeration of a countable family of subsets of `ℕ → ℕ` witnesses that it is not dominating. -/
private lemma tc_not_isDominatingFamily_of_countable {D : Set (ℕ → ℕ)} (hc : D.Countable) :
    ¬ IsDominatingFamily D := by
  intro hD
  obtain ⟨e, he⟩ := tc_exists_enum hc
  let F : ℕ → ℕ := fun k => (Finset.range (k + 1)).sup (fun n => e n k)
  have hF : ∀ n k, n ≤ k → e n k ≤ F k := fun n k hnk =>
    Finset.le_sup (f := fun n => e n k) (Finset.mem_range.2 (by omega))
  obtain ⟨g, hg, hFg⟩ := hD F
  obtain ⟨n, rfl⟩ := he g hg
  unfold EventuallyLT at hFg
  obtain ⟨n₀, hn₀⟩ := hFg
  have h1 := hn₀ (n + n₀) (by omega)
  have h2 := hF n (n + n₀) (by omega)
  exact lt_irrefl _ (lt_of_lt_of_le h1 h2)

/-- A countable family of functions is not unbounded. -/
private lemma tc_not_isUnboundedFamily_of_countable {B : Set (ℕ → ℕ)} (hc : B.Countable) :
    ¬ IsUnboundedFamily B := by
  intro hB
  obtain ⟨e, he⟩ := tc_exists_enum hc
  let F : ℕ → ℕ := fun k => (Finset.range (k + 1)).sup (fun n => e n k) + 1
  have hF : ∀ n k, n ≤ k → e n k < F k := by
    intro n k hnk
    have h : e n k ≤ (Finset.range (k + 1)).sup (fun n => e n k) :=
      Finset.le_sup (f := fun n => e n k) (Finset.mem_range.2 (by omega))
    show e n k < (Finset.range (k + 1)).sup (fun n => e n k) + 1
    omega
  obtain ⟨g, hg, hgF⟩ := hB F
  obtain ⟨n, rfl⟩ := he g hg
  apply hgF
  unfold EventuallyLT
  exact ⟨n, fun k hk => hF n k hk⟩

/-- Mad families: there is an infinite mad family; the lemma below shows each is uncountable. -/
private lemma tc_exists_mad_family : ∃ A : Set (Set ℕ), IsMADFamily A := by
  obtain ⟨T, hTdef⟩ : ∃ T : Set (Set ℕ),
      T = Set.range (fun k : ℕ => {n : ℕ | (Nat.unpair n).1 = k}) := ⟨_, rfl⟩
  have hinf : ∀ k : ℕ, ({n : ℕ | (Nat.unpair n).1 = k}).Infinite := by
    intro k
    apply Set.infinite_of_forall_exists_gt
    intro a
    refine ⟨Nat.pair k (a + 1), ?_, ?_⟩
    · simp [Nat.unpair_pair]
    · have := Nat.right_le_pair k (a + 1)
      omega
  have hTsub : T ⊆ infSubsets (Set.univ : Set ℕ) := by
    rw [hTdef]
    rintro _ ⟨k, rfl⟩
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hinf k⟩
  have hTad : IsAlmostDisjointFamily T := by
    refine ⟨hTsub, ?_⟩
    intro x hx y hy hxy
    rw [hTdef] at hx hy
    obtain ⟨k, rfl⟩ := hx
    obtain ⟨k', rfl⟩ := hy
    unfold AlmostDisjoint
    rcases eq_or_ne k k' with rfl | hkk
    · exact absurd rfl hxy
    · exact Set.Finite.subset Set.finite_empty (fun n hn => absurd (hn.1.symm.trans hn.2) hkk)
  have hTinf : T.Infinite := by
    rw [hTdef]
    apply Set.infinite_range_of_injective
    intro k k' h
    dsimp only at h
    have h1 : Nat.pair k 0 ∈ {n : ℕ | (Nat.unpair n).1 = k'} := by
      rw [← h]
      simp [Nat.unpair_pair]
    simpa [Nat.unpair_pair] using h1
  let P : Set (Set (Set ℕ)) := {A | IsAlmostDisjointFamily A ∧ T ⊆ A}
  have hT : T ∈ P := ⟨hTad, subset_rfl⟩
  have H : ∀ c ⊆ P, IsChain (· ⊆ ·) c → c.Nonempty → ∃ ub ∈ P, ∀ s ∈ c, s ⊆ ub := by
    intro c hcP hc hne
    refine ⟨⋃₀ c, ⟨⟨Set.sUnion_subset fun s hs => (hcP hs).1.1, ?_⟩, ?_⟩,
      fun s hs => Set.subset_sUnion_of_mem hs⟩
    · intro x hx y hy hxy
      obtain ⟨s1, hs1, hx1⟩ := Set.mem_sUnion.1 hx
      obtain ⟨s2, hs2, hy2⟩ := Set.mem_sUnion.1 hy
      rcases hc.total hs1 hs2 with h | h
      · exact (hcP hs2).1.2 x (h hx1) y hy2 hxy
      · exact (hcP hs1).1.2 x hx1 y (h hy2) hxy
    · intro x hx
      exact Set.mem_sUnion.2 ⟨hne.some, hne.some_mem, (hcP hne.some_mem).2 hx⟩
  obtain ⟨m, hTm, hmax⟩ := zorn_subset_nonempty P H T hT
  refine ⟨m, Set.Infinite.mono hTm hTinf, hmax.1.1, fun A' hA' hmA' => ?_⟩
  have hA'P : A' ∈ P := ⟨hA', hTm.trans hmA'⟩
  exact le_antisymm (hmax.2 hA'P hmA') hmA'

/-- A mad family is uncountable. -/
private lemma tc_not_countable_mad {A : Set (Set ℕ)} (hA : IsMADFamily A) : ¬ A.Countable := by
  intro hc
  obtain ⟨hAinf, ⟨hAsub, hAad⟩, hmax⟩ := hA
  have : Countable A := hc.to_subtype
  have : Infinite A := hAinf.to_subtype
  obtain ⟨hd⟩ := nonempty_denumerable (↥A)
  let e : ℕ → Set ℕ := fun n => ((hd.eqv.symm n : A) : Set ℕ)
  have he_mem : ∀ n, e n ∈ A := fun n => (hd.eqv.symm n).2
  have he_inj : Function.Injective e := fun m n h => hd.eqv.symm.injective (Subtype.ext h)
  have he_surj : ∀ x ∈ A, ∃ n, e n = x := by
    intro x hx
    refine ⟨(hd.eqv : ↥A ≃ ℕ) ⟨x, hx⟩, ?_⟩
    simp [e]
  have he_inf : ∀ n, (e n).Infinite := fun n =>
    ((mem_infSubsets_nat _ _).1 (hAsub (he_mem n))).2
  have he_ad : ∀ m n, m ≠ n → (e m ∩ e n).Finite := fun m n hmn =>
    hAad (e m) (he_mem m) (e n) (he_mem n) (fun h => hmn (he_inj h))
  have hfin_int : ∀ n, (e n ∩ ⋃ k ∈ Set.Iio n, e k).Finite := by
    intro n
    have heq : e n ∩ ⋃ k ∈ Set.Iio n, e k = ⋃ k ∈ Set.Iio n, (e n ∩ e k) := by
      rw [Set.inter_iUnion₂]
    rw [heq]
    exact (Set.finite_Iio n).biUnion (fun k hk => he_ad n k (Set.mem_Iio.1 hk).ne')
  have hWinf : ∀ n, (e n \ ⋃ k ∈ Set.Iio n, e k).Infinite := by
    intro n
    show ¬ (e n \ ⋃ k ∈ Set.Iio n, e k).Finite
    intro hfin
    apply he_inf n
    apply (hfin.union (hfin_int n)).subset
    intro a ha
    by_cases h : a ∈ ⋃ k ∈ Set.Iio n, e k
    · exact Or.inr ⟨ha, h⟩
    · exact Or.inl ⟨ha, h⟩
  have hb : ∀ n, ∃ b : ℕ, b ∈ e n \ ⋃ k ∈ Set.Iio n, e k := fun n => (hWinf n).nonempty
  choose b hb using hb
  have hbe : ∀ n, b n ∈ e n := fun n => (hb n).1
  have hbU : ∀ n, b n ∉ ⋃ k ∈ Set.Iio n, e k := fun n => (hb n).2
  have hbinj : Function.Injective b := by
    intro m n h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · apply hbU n
      exact Set.mem_iUnion₂.2 ⟨m, Set.mem_Iio.2 hlt, by rw [← h]; exact hbe m⟩
    · apply hbU m
      exact Set.mem_iUnion₂.2 ⟨n, Set.mem_Iio.2 hlt, by rw [h]; exact hbe n⟩
  have hYinf : (range b).Infinite := Set.infinite_range_of_injective hbinj
  have hYfin : ∀ k, (range b ∩ e k).Finite := by
    intro k
    apply ((Set.finite_Iic k).image b).subset
    rintro a ⟨⟨m, rfl⟩, ha⟩
    by_cases hm : m ≤ k
    · exact ⟨m, hm, rfl⟩
    · exfalso
      apply hbU m
      exact Set.mem_iUnion₂.2 ⟨k, Set.mem_Iio.2 (by omega), ha⟩
  obtain ⟨Y, hY⟩ : ∃ Y : Set ℕ, Y = range b := ⟨_, rfl⟩
  have hYinf' : Y ∈ infSubsets (Set.univ : Set ℕ) := by
    rw [hY]
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hYinf⟩
  have hYfin' : ∀ k, (Y ∩ e k).Finite := fun k => by rw [hY]; exact hYfin k
  have hins : IsAlmostDisjointFamily (insert Y A) := by
    refine ⟨Set.insert_subset_iff.2 ⟨hYinf', hAsub⟩, ?_⟩
    intro x hx x' hx' hxx'
    rcases Set.mem_insert_iff.1 hx with rfl | hxA <;>
      rcases Set.mem_insert_iff.1 hx' with rfl | hxA'
    · exact absurd rfl hxx'
    · obtain ⟨k, rfl⟩ := he_surj x' hxA'
      unfold AlmostDisjoint
      exact hYfin' k
    · obtain ⟨k, rfl⟩ := he_surj x hxA
      unfold AlmostDisjoint
      rw [Set.inter_comm]
      exact hYfin' k
    · exact hAad x hxA x' hxA' hxx'
  have hmaxY := hmax (insert Y A) hins (Set.subset_insert Y A)
  have hYA : Y ∈ A := hmaxY ▸ Set.mem_insert Y A
  obtain ⟨m, hm⟩ := he_surj Y hYA
  have hfinm := hYfin' m
  rw [← hm, Set.inter_self] at hfinm
  exact he_inf m hfinm

/-- An infinite almost disjoint family can be extended by an infinite set almost disjoint from all of it. -/
private lemma tc_chain_mem_of_finset {c : Set (Set (Set ℕ))} (hc : IsChain (· ⊆ ·) c)
    (hne : c.Nonempty) (S : Finset (Set ℕ)) (hS : (S : Set (Set ℕ)) ⊆ ⋃₀ c) :
    ∃ m ∈ c, (S : Set (Set ℕ)) ⊆ m := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨hne.some, hne.some_mem, by simp⟩
  | insert a S ha ih =>
    have haS : a ∈ (↑(insert a S) : Set (Set ℕ)) := by simp
    obtain ⟨m, hm, hSm⟩ := ih (fun x hx => hS (by simp [hx]))
    obtain ⟨m', hm', ham⟩ := Set.mem_sUnion.1 (hS haS)
    rcases hc.total hm hm' with h | h
    · refine ⟨m', hm', ?_⟩
      rw [Finset.coe_insert]
      exact Set.insert_subset_iff.2 ⟨ham, hSm.trans h⟩
    · refine ⟨m, hm, ?_⟩
      rw [Finset.coe_insert]
      exact Set.insert_subset_iff.2 ⟨h ham, hSm⟩

private lemma tc_isIndependentFamily_sUnion {c : Set (Set (Set ℕ))} (hc : IsChain (· ⊆ ·) c)
    (hne : c.Nonempty) (hcI : ∀ m ∈ c, IsIndependentFamily m) : IsIndependentFamily (⋃₀ c) := by
  refine ⟨fun x hx => ?_, fun I₀ J₀ hI₀ hJ₀ hdisj => ?_⟩
  · obtain ⟨m, hm, hxm⟩ := Set.mem_sUnion.1 hx
    exact (hcI m hm).1 hxm
  · obtain ⟨m, hm, hsub⟩ := tc_chain_mem_of_finset hc hne (I₀ ∪ J₀)
      (by rw [Finset.coe_union]; exact Set.union_subset hI₀ hJ₀)
    have hI : (I₀ : Set (Set ℕ)) ⊆ m := fun x hx =>
      hsub (Finset.mem_coe.2 (Finset.mem_union_left _ (Finset.mem_coe.1 hx)))
    have hJ : (J₀ : Set (Set ℕ)) ⊆ m := fun x hx =>
      hsub (Finset.mem_coe.2 (Finset.mem_union_right _ (Finset.mem_coe.1 hx)))
    exact (hcI m hm).2 I₀ J₀ hI hJ hdisj

private lemma tc_exists_maximal_independent : ∃ I, IsMaximalIndependentFamily I := by
  have hempty : IsIndependentFamily (∅ : Set (Set ℕ)) := by
    refine ⟨Set.empty_subset _, fun I₀ J₀ h1 h2 _ => ?_⟩
    have e1 : I₀ = ∅ := Finset.coe_eq_empty.1 (Set.subset_empty_iff.1 h1)
    have e2 : J₀ = ∅ := Finset.coe_eq_empty.1 (Set.subset_empty_iff.1 h2)
    subst e1
    subst e2
    simp [Set.infinite_univ]
  obtain ⟨m, hm0, hmax⟩ := zorn_subset_nonempty {I : Set (Set ℕ) | IsIndependentFamily I}
    (fun c hcS hc hne => ⟨⋃₀ c, tc_isIndependentFamily_sUnion hc hne (fun m hm => hcS hm),
      fun s hs => Set.subset_sUnion_of_mem hs⟩) ∅ hempty
  exact ⟨m, hmax.1, fun I' hI' hmI => le_antisymm (hmax.2 hI' hmI) hmI⟩

/-- A maximal independent family is uncountable. -/
private lemma tc_not_countable_maximal_independent {I : Set (Set ℕ)}
    (hI : IsMaximalIndependentFamily I) : ¬ I.Countable := by
  classical
  intro hc
  obtain ⟨hind, hmax⟩ := hI
  -- the Boolean atoms of finite subfamilies of `I`
  obtain ⟨𝒜, h𝒜⟩ : ∃ 𝒜 : Set (Set ℕ), 𝒜 = (fun p : Finset (Set ℕ) × Finset (Set ℕ) =>
      (⋂ x ∈ p.1, x) ∩ ⋂ z ∈ p.2, zᶜ) ''
      {p | (p.1 : Set (Set ℕ)) ⊆ I ∧ (p.2 : Set (Set ℕ)) ⊆ I ∧ Disjoint p.1 p.2} := ⟨_, rfl⟩
  have hsubF : {s : Finset (Set ℕ) | (s : Set (Set ℕ)) ⊆ I} ⊆
      (fun s : Finset (Set ℕ) => (s : Set (Set ℕ))) ⁻¹' {t : Set (Set ℕ) | t.Finite ∧ t ⊆ I} :=
    fun s hs => ⟨s.finite_toSet, hs⟩
  have hFc : {s : Finset (Set ℕ) | (s : Set (Set ℕ)) ⊆ I}.Countable :=
    Set.Countable.mono hsubF
      ((Set.countable_ofPred_finite_subset hc).preimage Finset.coe_injective)
  have hsubP : {p : Finset (Set ℕ) × Finset (Set ℕ) |
      (p.1 : Set (Set ℕ)) ⊆ I ∧ (p.2 : Set (Set ℕ)) ⊆ I ∧ Disjoint p.1 p.2} ⊆
      {s : Finset (Set ℕ) | (s : Set (Set ℕ)) ⊆ I} ×ˢ {s : Finset (Set ℕ) | (s : Set (Set ℕ)) ⊆ I} :=
    fun p hp => ⟨hp.1, hp.2.1⟩
  have hPc : {p : Finset (Set ℕ) × Finset (Set ℕ) |
      (p.1 : Set (Set ℕ)) ⊆ I ∧ (p.2 : Set (Set ℕ)) ⊆ I ∧ Disjoint p.1 p.2}.Countable :=
    Set.Countable.mono hsubP (hFc.prod hFc)
  have h𝒜c : 𝒜.Countable := by
    rw [h𝒜]
    exact hPc.image _
  have hA_mem : ∀ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I → (J₀ : Set (Set ℕ)) ⊆ I →
      Disjoint I₀ J₀ → ((⋂ x ∈ I₀, x) ∩ ⋂ z ∈ J₀, zᶜ) ∈ 𝒜 := by
    intro I₀ J₀ h1 h2 h3
    rw [h𝒜]
    exact ⟨(I₀, J₀), ⟨h1, h2, h3⟩, rfl⟩
  have h𝒜sub : 𝒜 ⊆ infSubsets (Set.univ : Set ℕ) := by
    intro A hA
    rw [h𝒜] at hA
    obtain ⟨⟨I₀, J₀⟩, ⟨h1, h2, h3⟩, rfl⟩ := hA
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hind.2 I₀ J₀ h1 h2 h3⟩
  obtain ⟨y, hy, hsplit⟩ := tc_exists_splitter_of_countable h𝒜sub h𝒜c
  -- the subfamilies of `insert y I` that contain `y` are handled through `y`'s splitting
  have hsub_of_not : ∀ S : Finset (Set ℕ), (S : Set (Set ℕ)) ⊆ insert y I → y ∉ S →
      (S : Set (Set ℕ)) ⊆ I := fun S hS hyS x hx =>
    (Set.mem_insert_iff.1 (hS hx)).resolve_left (fun h => hyS (h ▸ Finset.mem_coe.1 hx))
  have hsub_erase : ∀ S : Finset (Set ℕ), (S : Set (Set ℕ)) ⊆ insert y I →
      ((S.erase y : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := fun S hS x hx =>
    (Set.mem_insert_iff.1 (hS (Finset.mem_coe.2 (Finset.mem_of_mem_erase (Finset.mem_coe.1 hx))))).resolve_left
      (Finset.mem_erase.1 (Finset.mem_coe.1 hx)).1
  have hbi : ∀ (g : Set ℕ → Set ℕ) (S : Finset (Set ℕ)) (w : ℕ), y ∈ S →
      (w ∈ ⋂ x ∈ S, g x ↔ w ∈ g y ∧ w ∈ ⋂ x ∈ S.erase y, g x) := by
    intro g S w hS
    simp only [Set.mem_iInter, Finset.mem_erase]
    constructor
    · intro h
      exact ⟨h y hS, fun x hx => h x hx.2⟩
    · rintro ⟨hwy, h⟩ x hx
      by_cases hxy : x = y
      · rw [hxy]
        exact hwy
      · exact h x ⟨hxy, hx⟩
  have hind' : IsIndependentFamily (insert y I) := by
    refine ⟨Set.insert_subset_iff.2 ⟨hy, hind.1⟩, fun I₀ J₀ h1 h2 hdisj => ?_⟩
    by_cases hyI : y ∈ I₀
    · have hyJ : y ∉ J₀ := fun hJ => Finset.disjoint_left.1 hdisj hyI hJ
      have hI1 := hsub_erase I₀ h1
      have hJ1 := hsub_of_not J₀ h2 hyJ
      have hd1 : Disjoint (I₀.erase y) J₀ :=
        Finset.disjoint_of_subset_left (Finset.erase_subset _ _) hdisj
      have hA1 := hsplit _ (hA_mem (I₀.erase y) J₀ hI1 hJ1 hd1)
      have heq : (⋂ x ∈ I₀, x) ∩ ⋂ z ∈ J₀, zᶜ =
          ((⋂ x ∈ I₀.erase y, x) ∩ ⋂ z ∈ J₀, zᶜ) ∩ y := by
        ext w
        have hw := hbi (fun x => x) I₀ w hyI
        simp only [Set.mem_inter_iff] at hw ⊢
        tauto
      rw [heq]
      exact hA1.1
    · by_cases hyJ : y ∈ J₀
      · have hI1 := hsub_of_not I₀ h1 hyI
        have hJ1 := hsub_erase J₀ h2
        have hd1 : Disjoint I₀ (J₀.erase y) :=
          Finset.disjoint_of_subset_right (Finset.erase_subset _ _) hdisj
        have hA1 := hsplit _ (hA_mem I₀ (J₀.erase y) hI1 hJ1 hd1)
        have heq : (⋂ x ∈ I₀, x) ∩ ⋂ z ∈ J₀, zᶜ =
            ((⋂ x ∈ I₀, x) ∩ ⋂ z ∈ J₀.erase y, zᶜ) \ y := by
          ext w
          have hz := hbi (fun z => zᶜ) J₀ w hyJ
          simp only [Set.mem_inter_iff, Set.mem_sdiff, Set.mem_compl_iff] at hz ⊢
          tauto
        rw [heq]
        exact hA1.2
      · exact hind.2 I₀ J₀ (hsub_of_not I₀ h1 hyI) (hsub_of_not J₀ h2 hyJ) hdisj
  have hmaxI := hmax (insert y I) hind' (Set.subset_insert y I)
  have hyI : y ∈ I := by
    have := Set.mem_insert y I
    rwa [hmaxI] at this
  have hs1 : ((({y} : Finset (Set ℕ))) : Set (Set ℕ)) ⊆ I := by
    simpa using hyI
  have hA := hsplit _ (hA_mem {y} ∅ hs1 (by simp) (by simp))
  have hempty : ((⋂ x ∈ ({y} : Finset (Set ℕ)), x) ∩ ⋂ z ∈ (∅ : Finset (Set ℕ)), zᶜ) \ y = ∅ := by
    ext w
    simp
  exact hA.2 (by rw [hempty]; exact Set.finite_empty)

/-- A countable family of colourings is not a partition family: some infinite set is almost homogeneous for
all of them. -/
private lemma tc_not_countable_partition {P : Set (Finset ℕ → Fin 2)}
    (hP : ∀ H ∈ infSubsets (Set.univ : Set ℕ), ∃ π ∈ P, ¬ IsAlmostHomogeneous π 2 H) :
    ¬ P.Countable := by
  intro hc
  obtain ⟨e, he⟩ := tc_exists_enum hc
  obtain ⟨H, hHinf, hAH⟩ := exists_infinite_almost_homogeneous_forall (fun _ => 2) (fun _ => 2)
    (fun _ => by norm_num) (fun _ => by norm_num) (fun k => e k)
  obtain ⟨π, hπP, hπ⟩ := hP H ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hHinf⟩)
  obtain ⟨k, rfl⟩ := he π hπP
  exact hπ (hAH k)

open Classical in
/-- The colouring of pairs by "both elements in `t`". -/
private noncomputable def tc_splitColouring (t : Set ℕ) (s : Finset ℕ) : Fin 2 :=
  if (s : Set ℕ) ⊆ t then 0 else 1


/-- A countable family of infinite sets is not a homogeneity family: a splitting set gives a colouring with no
homogeneous member. -/
private lemma tc_not_countable_homogeneous {F : Set (Set ℕ)}
    (hF : F ⊆ infSubsets (Set.univ : Set ℕ))
    (hH : ∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) : ¬ F.Countable := by
  intro hc
  obtain ⟨t, -, hsp⟩ := tc_exists_splitter_of_countable hF hc
  obtain ⟨x, hxF, hcol⟩ := hH (tc_splitColouring t)
  obtain ⟨col, hcol⟩ := hcol
  have hsx := hsp x hxF
  unfold Splits at hsx
  obtain ⟨h1, h2⟩ := hsx
  obtain ⟨a, ha, b, hb, hab⟩ := h1.nontrivial
  obtain ⟨d, hd⟩ := h2.nonempty
  have had : a ≠ d := fun h => hd.2 (h ▸ ha.2)
  have m1 : ({a, b} : Finset ℕ) ∈ finSubsets x 2 := by
    show ((({a, b} : Finset ℕ)) : Set ℕ) ⊆ x ∧ ({a, b} : Finset ℕ).card = 2
    refine ⟨?_, Finset.card_pair hab⟩
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.insert_subset_iff,
      Set.singleton_subset_iff]
    exact ⟨ha.1, hb.1⟩
  have m2 : ({a, d} : Finset ℕ) ∈ finSubsets x 2 := by
    show ((({a, d} : Finset ℕ)) : Set ℕ) ⊆ x ∧ ({a, d} : Finset ℕ).card = 2
    refine ⟨?_, Finset.card_pair had⟩
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.insert_subset_iff,
      Set.singleton_subset_iff]
    exact ⟨ha.1, hd.1⟩
  have hsub1 : ((({a, b} : Finset ℕ)) : Set ℕ) ⊆ t := by
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.insert_subset_iff,
      Set.singleton_subset_iff]
    exact ⟨ha.2, hb.2⟩
  have hnsub2 : ¬ ((({a, d} : Finset ℕ)) : Set ℕ) ⊆ t := fun h => hd.2 (h (by simp))
  have c1 : tc_splitColouring t {a, b} = 0 := by
    simp only [tc_splitColouring, hsub1, ↓reduceIte]
  have c2 : tc_splitColouring t {a, d} = 1 := by
    simp only [tc_splitColouring, hnsub2, ↓reduceIte]
  have e1 := hcol _ m1
  have e2 := hcol _ m2
  rw [c1] at e1
  rw [c2] at e2
  rw [← e1] at e2
  exact absurd e2 (by decide)

/-- A countable family of subsets of `ℕ` with its least member property: a base for a nonprincipal ultrafilter
is never countable. -/
private lemma tc_not_countable_base {F : Set (Set ℕ)} {U : Ultrafilter ℕ}
    (hF : IsBaseForNonprincipalUltrafilter F U) : ¬ F.Countable := by
  intro hc
  obtain ⟨hFsub, hU, hEq⟩ := hF
  have hinfU : ∀ s ∈ U, s.Infinite := (nonprincipal_iff_members_infinite U).1 hU
  have hbase : ∀ s ∈ U, ∃ x ∈ F, x ⊆ s := by
    intro s hs
    have hsi : s ∈ {y : Set ℕ | y ∈ infSubsets (Set.univ : Set ℕ) ∧ ∃ x ∈ F, x ⊆ y} := by
      rw [hEq]
      exact hs
    obtain ⟨-, x, hx, hxs⟩ := hsi
    exact ⟨x, hx, hxs⟩
  have hFU : ∀ x ∈ F, x ∈ U := by
    intro x hx
    have hxs : x ∈ {y : Set ℕ | y ∈ infSubsets (Set.univ : Set ℕ) ∧ ∃ x ∈ F, x ⊆ y} :=
      ⟨hFsub hx, x, hx, subset_rfl⟩
    rw [hEq] at hxs
    exact hxs
  have hmemG : ∀ G : Finset (Set ℕ), (G : Set (Set ℕ)) ⊆ F → (⋂ x ∈ G, x) ∈ U := by
    intro G
    induction G using Finset.induction_on with
    | empty =>
      intro _
      have huniv : (⋂ x ∈ (∅ : Finset (Set ℕ)), x) = univ := by simp
      rw [huniv]
      exact Filter.univ_mem
    | insert a s ha ih =>
      intro hsub
      rw [Finset.set_biInter_insert]
      exact Filter.inter_mem (hFU a (hsub (Finset.mem_coe.2 (Finset.mem_insert_self a s))))
        (ih (fun x hx => hsub (Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_coe.1 hx)))))
  have hsfip : HasSFIP F := fun G hG => hinfU _ (hmemG G hG)
  have hpseudo := tc_hasPseudoIntersection_of_countable hc hsfip
  unfold HasPseudoIntersection IsPseudoIntersection at hpseudo
  obtain ⟨y, hyinf, hyF⟩ := hpseudo
  obtain ⟨t, -, hsplit⟩ := exists_subset_splits_of_infinite hyinf
  unfold Splits at hsplit
  obtain ⟨hs1, hs2⟩ := hsplit
  rcases U.mem_or_compl_mem t with ht | htc
  · obtain ⟨x, hx, hxt⟩ := hbase t ht
    have hfin : (y \ x).Finite := hyF x hx
    apply hs2
    exact hfin.subset (fun a ha => ⟨ha.1, fun hax => ha.2 (hxt hax)⟩)
  · obtain ⟨x, hx, hxt⟩ := hbase tᶜ htc
    have hfin : (y \ x).Finite := hyF x hx
    apply hs1
    exact hfin.subset (fun a ha => ⟨ha.1, fun hax => hxt hax ha.2⟩)

/-- If `χ` is above `ℵ₀` and at most the continuum, then under CH it equals the continuum. -/
private lemma tc_eq_continuum_of_CH {χ : Cardinal.{0}} (h : CH) (hl : Cardinal.aleph0 < χ)
    (hle : χ ≤ Cardinal.continuum) : χ = Cardinal.continuum := by
  have h1 : Cardinal.aleph 1 ≤ χ := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt hl
  unfold CH at h
  exact le_antisymm hle (h ▸ h1)

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the pseudo-intersection number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_pseudoIntersectionNumber :
    Cardinal.aleph0 < pseudoIntersectionNumber ∧ pseudoIntersectionNumber ≤ Cardinal.continuum := by
  refine ⟨?_, pseudoIntersectionNumber_le_continuum⟩
  obtain ⟨F, hF, hs, hn, -⟩ := pseudoIntersectionNumber_exists_witness
  unfold pseudoIntersectionNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#F, F, hF, hs, hn, rfl⟩ ?_
  rintro κ ⟨G, hG, hGs, hGn, rfl⟩
  exact tc_aleph0_lt_of_not_countable fun hc => hGn (tc_hasPseudoIntersection_of_countable hc hGs)

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the dominating number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_dominatingNumber :
    Cardinal.aleph0 < dominatingNumber ∧ dominatingNumber ≤ Cardinal.continuum := by
  refine ⟨?_, dominatingNumber_le_continuum⟩
  obtain ⟨D, hD, -⟩ := dominatingNumber_exists_witness
  unfold dominatingNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#D, D, hD, rfl⟩ ?_
  rintro κ ⟨G, hG, rfl⟩
  exact tc_aleph0_lt_of_not_countable fun hc => tc_not_isDominatingFamily_of_countable hc hG

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the bounding number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_boundingNumber :
    Cardinal.aleph0 < boundingNumber ∧ boundingNumber ≤ Cardinal.continuum := by
  refine ⟨?_, boundingNumber_le_continuum⟩
  obtain ⟨B, hB, -⟩ := boundingNumber_exists_witness
  unfold boundingNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#B, B, hB, rfl⟩ ?_
  rintro κ ⟨G, hG, rfl⟩
  exact tc_aleph0_lt_of_not_countable fun hc => tc_not_isUnboundedFamily_of_countable hc hG

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the splitting number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_splittingNumber :
    Cardinal.aleph0 < splittingNumber ∧ splittingNumber ≤ Cardinal.continuum := by
  refine ⟨?_, splittingNumber_le_continuum⟩
  obtain ⟨S, hS, -⟩ := splittingNumber_exists_witness
  unfold splittingNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#S, S, hS, rfl⟩ ?_
  rintro κ ⟨G, hG, rfl⟩
  unfold IsSplittingFamily at hG
  obtain ⟨hGsub, hGsp⟩ := hG
  refine tc_aleph0_lt_of_not_countable fun hc => ?_
  obtain ⟨y, hy, hns⟩ := tc_exists_not_split_countable hGsub hc
  obtain ⟨x, hx, hsp⟩ := hGsp y hy
  exact hns x hx hsp

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the reaping number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_reapingNumber :
    Cardinal.aleph0 < reapingNumber ∧ reapingNumber ≤ Cardinal.continuum := by
  refine ⟨?_, reapingNumber_le_continuum⟩
  obtain ⟨R, hR, -⟩ := reapingNumber_exists_witness
  unfold reapingNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#R, R, hR, rfl⟩ ?_
  rintro κ ⟨G, hG, rfl⟩
  unfold IsReapingFamily at hG
  obtain ⟨hGsub, hGnot⟩ := hG
  refine tc_aleph0_lt_of_not_countable fun hc => ?_
  obtain ⟨x, hx, hsp⟩ := tc_exists_splitter_of_countable hGsub hc
  exact hGnot ⟨x, hx, hsp⟩

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the almost disjointness number: it is uncountable and at most
the continuum. -/
theorem aleph0_lt_and_le_continuum_almostDisjointNumber :
    Cardinal.aleph0 < almostDisjointNumber ∧ almostDisjointNumber ≤ Cardinal.continuum := by
  obtain ⟨A, hA⟩ := tc_exists_mad_family
  have hA' := hA
  obtain ⟨-, ⟨hAsub, -⟩, -⟩ := hA'
  refine ⟨?_, (almostDisjointNumber_le_of_witness hA).trans
    ((Cardinal.mk_le_mk_of_subset hAsub).trans mk_infSubsets_le_continuum)⟩
  unfold almostDisjointNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#A, A, hA, rfl⟩ ?_
  rintro κ ⟨G, hG, rfl⟩
  exact tc_aleph0_lt_of_not_countable (tc_not_countable_mad hG)

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the ultrafilter number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_ultrafilterNumber :
    Cardinal.aleph0 < ultrafilterNumber ∧ ultrafilterNumber ≤ Cardinal.continuum := by
  refine ⟨?_, ultrafilterNumber_le_continuum⟩
  obtain ⟨F, U, hF, -⟩ := ultrafilterNumber_exists_witness
  unfold ultrafilterNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#F, F, U, hF, rfl⟩ ?_
  rintro κ ⟨G, V, hG, rfl⟩
  exact tc_aleph0_lt_of_not_countable (tc_not_countable_base hG)

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the independence number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_independenceNumber :
    Cardinal.aleph0 < independenceNumber ∧ independenceNumber ≤ Cardinal.continuum := by
  obtain ⟨I, hI⟩ := tc_exists_maximal_independent
  have hI' := hI
  obtain ⟨⟨hIsub, -⟩, -⟩ := hI'
  refine ⟨?_, (independenceNumber_le_of_witness hI).trans
    ((Cardinal.mk_le_mk_of_subset hIsub).trans mk_infSubsets_le_continuum)⟩
  unfold independenceNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#I, I, hI, rfl⟩ ?_
  rintro κ ⟨G, hG, rfl⟩
  exact tc_aleph0_lt_of_not_countable (tc_not_countable_maximal_independent hG)

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the homogeneity number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_homogeneityNumber :
    Cardinal.aleph0 < homogeneityNumber ∧ homogeneityNumber ≤ Cardinal.continuum := by
  have hU : (Set.univ : Set ℕ) ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.Subset.rfl, Set.infinite_univ⟩
  have hH : ∀ π : Finset ℕ → Fin 2, ∃ x ∈ infSubsets (Set.univ : Set ℕ), IsHomogeneous π 2 x :=
    fun π => exists_infSubset_homogeneous 2 2 (by norm_num) Set.univ hU π
  refine ⟨?_, (homogeneityNumber_le_of_witness (F := infSubsets (Set.univ : Set ℕ))
    Set.Subset.rfl hH).trans mk_infSubsets_le_continuum⟩
  unfold homogeneityNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#(infSubsets (Set.univ : Set ℕ)),
    infSubsets (Set.univ : Set ℕ), Set.Subset.rfl, hH, rfl⟩ ?_
  rintro κ ⟨G, hGs, hGh, rfl⟩
  exact tc_aleph0_lt_of_not_countable (tc_not_countable_homogeneous hGs hGh)

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the partition number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_partitionNumber :
    Cardinal.aleph0 < partitionNumber ∧ partitionNumber ≤ Cardinal.continuum := by
  refine ⟨?_, partitionNumber_le_continuum⟩
  obtain ⟨P, hP, -⟩ := partitionNumber_exists_witness
  unfold partitionNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#P, P, hP, rfl⟩ ?_
  rintro κ ⟨G, hG, rfl⟩
  exact tc_aleph0_lt_of_not_countable (tc_not_countable_partition hG)

/-- The decreasing sequence of sets built by choosing, at each stage, a member of the `n`-th family that
meets the current set infinitely. -/
private noncomputable def tc_xseq (sel : ℕ → Set ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => univ
  | n + 1 => tc_xseq sel n ∩ sel n (tc_xseq sel n)

/-- A mad family meets every infinite set infinitely in one of its members. -/
private lemma tc_mad_meets {A : Set (Set ℕ)} (hA : IsMADFamily A) {x : Set ℕ} (hx : x.Infinite) :
    ∃ a ∈ A, (x ∩ a).Infinite := by
  by_contra hcon
  have hfin : ∀ a ∈ A, (x ∩ a).Finite := fun a ha => by
    by_contra h
    exact hcon ⟨a, ha, h⟩
  obtain ⟨-, ⟨hAsub, hAad⟩, hmax⟩ := hA
  have hins : IsAlmostDisjointFamily (insert x A) := by
    refine ⟨Set.insert_subset_iff.2 ⟨(mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hx⟩, hAsub⟩, ?_⟩
    intro u hu v hv huv
    rcases Set.mem_insert_iff.1 hu with rfl | hu' <;>
      rcases Set.mem_insert_iff.1 hv with rfl | hv'
    · exact absurd rfl huv
    · unfold AlmostDisjoint
      exact hfin v hv'
    · unfold AlmostDisjoint
      rw [Set.inter_comm]
      exact hfin u hu'
    · exact hAad u hu' v hv' huv
  have hxA : x ∈ A := (hmax (insert x A) hins (Set.subset_insert x A)) ▸ Set.mem_insert x A
  have hxx := hfin x hxA
  rw [Set.inter_self] at hxx
  exact hx hxx

/-- The almost disjointness of the members of a mad family. -/
private lemma tc_ad_of_mad {A : Set (Set ℕ)} (h : IsMADFamily A) :
    ∀ x ∈ A, ∀ y ∈ A, x ≠ y → AlmostDisjoint x y := by
  obtain ⟨-, ⟨-, h2⟩, -⟩ := h
  exact h2

/-- A countable family of mad families does not shatter every infinite set: some infinite set has at most one
member of each of its families meeting it infinitely. -/
private lemma tc_not_countable_shattering {H : Set (Set (Set ℕ))} (hH : IsShatteringFamily H) :
    ¬ H.Countable := by
  intro hc
  unfold IsShatteringFamily at hH
  obtain ⟨hHmad, hHsh⟩ := hH
  rcases H.eq_empty_or_nonempty with rfl | hne
  · have hU : (Set.univ : Set ℕ) ∈ infSubsets (Set.univ : Set ℕ) :=
      (mem_infSubsets_nat _ _).2 ⟨Set.Subset.rfl, Set.infinite_univ⟩
    obtain ⟨A, hA, -⟩ := hHsh _ hU
    exact hA
  obtain ⟨e, rfl⟩ := hc.exists_eq_range hne
  have hmad : ∀ n, IsMADFamily (e n) := fun n => (hHmad (e n) ⟨n, rfl⟩).1
  have hsel : ∀ n (y : Set ℕ), y.Infinite → ∃ a ∈ e n, (y ∩ a).Infinite :=
    fun n y hy => tc_mad_meets (hmad n) hy
  choose! sel hselmem hselinf using hsel
  have hxinf : ∀ n, (tc_xseq sel n).Infinite := by
    intro n
    induction n with
    | zero => exact Set.infinite_univ
    | succ n ih => exact hselinf n _ ih
  have hanti : Antitone (tc_xseq sel) := by
    apply antitone_nat_of_succ_le
    intro n
    exact Set.inter_subset_left
  obtain ⟨y, hyinf, hyal⟩ := tc_exists_infinite_almostSubset (tc_xseq sel) hxinf hanti
  have hyin : y ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hyinf⟩
  obtain ⟨A, hA, hsh⟩ := hHsh y hyin
  obtain ⟨n, rfl⟩ := hA
  obtain ⟨a, ha, a', ha', hne', hai, hai'⟩ := hsh
  -- every member of `e n` other than the chosen one meets `y` finitely
  have hsub : tc_xseq sel (n + 1) ⊆ sel n (tc_xseq sel n) := by
    rw [tc_xseq]
    exact Set.inter_subset_right
  have key : ∀ b ∈ e n, b ≠ sel n (tc_xseq sel n) → (y ∩ b).Finite := by
    intro b hb hbne
    have hadj : (sel n (tc_xseq sel n) ∩ b).Finite :=
      tc_ad_of_mad (hmad n) _ (hselmem n _ (hxinf n)) b hb (Ne.symm hbne)
    have hfs : (y \ sel n (tc_xseq sel n)).Finite :=
      (hyal (n + 1)).subset (fun z hz => ⟨hz.1, fun h' => hz.2 (hsub h')⟩)
    apply (hfs.union hadj).subset
    intro z hz
    by_cases hzs : z ∈ sel n (tc_xseq sel n)
    · exact Or.inr ⟨hzs, hz.2⟩
    · exact Or.inl ⟨hz.1, hzs⟩
  by_cases haS : a = sel n (tc_xseq sel n)
  · exact hai' (key a' ha' (fun h => hne' (haS.trans h.symm)))
  · exact hai (key a ha haS)

/-- Some infinite set `x` contains three pieces indexed by residues: an injective enumeration `g` of `x`. -/
private lemma tc_three_split {x : Set ℕ} (hx : x.Infinite) :
    ∃ g : ℕ → ℕ, Function.Injective g ∧ ∀ k, g k ∈ x :=
  ⟨fun k => (Set.Infinite.natEmbedding x hx k : ℕ),
    fun _ _ h => (Set.Infinite.natEmbedding x hx).injective (Subtype.ext h),
    fun k => (Set.Infinite.natEmbedding x hx k).2⟩

/-- A residue class modulo `3` is infinite. -/
private lemma tc_residue_infinite {i : ℕ} (hi : i < 3) : ({k : ℕ | k % 3 = i}).Infinite := by
  apply Set.infinite_of_forall_exists_gt
  intro a
  refine ⟨3 * (a + 1) + i, ?_, by omega⟩
  show (3 * (a + 1) + i) % 3 = i
  omega

/-- The piece of the image of an enumeration `g` in the residue class `i` modulo `3`. -/
private def tc_piece (g : ℕ → ℕ) (i : ℕ) : Set ℕ := g '' {k : ℕ | k % 3 = i}

private lemma tc_piece_infinite {g : ℕ → ℕ} (hgi : Function.Injective g) {i : ℕ} (hi : i < 3) :
    (tc_piece g i).Infinite :=
  (tc_residue_infinite hi).image hgi.injOn

private lemma tc_piece_subset {g : ℕ → ℕ} {x : Set ℕ} (hgx : ∀ k, g k ∈ x) (i : ℕ) :
    tc_piece g i ⊆ x := by
  rintro _ ⟨k, -, rfl⟩
  exact hgx k

private lemma tc_piece_disjoint {g : ℕ → ℕ} (hgi : Function.Injective g) {i j : ℕ} (hij : i ≠ j) :
    Disjoint (tc_piece g i) (tc_piece g j) :=
  (Set.disjoint_image_iff hgi).2 (Set.disjoint_left.2 fun k hk hk' => hij (by
    have h1 : k % 3 = i := hk
    have h2 : k % 3 = j := hk'
    omega))

/-- The codes of the initial segments of `f : ℕ → Bool`, as natural numbers. -/
private def tc_code (f : ℕ → Bool) : Set ℕ :=
  Set.range fun n : ℕ => Encodable.encode (List.ofFn fun i : Fin n => f i)

private lemma tc_code_infinite (f : ℕ → Bool) : (tc_code f).Infinite := by
  apply Set.infinite_range_of_injective
  intro m n h
  dsimp only at h
  have h' := Encodable.encode_injective h
  have := congrArg List.length h'
  simpa using this

/-- Distinct sequences give almost disjoint code sets: they agree on a finite initial segment only. -/
private lemma tc_code_inter_finite {f g : ℕ → Bool} (hfg : f ≠ g) :
    (tc_code f ∩ tc_code g).Finite := by
  obtain ⟨k, hk⟩ : ∃ k, f k ≠ g k := by
    by_contra hcon
    exact hfg (funext fun k => by_contra fun hk => hcon ⟨k, hk⟩)
  apply ((Set.finite_Iic k).image fun n : ℕ => Encodable.encode (List.ofFn fun i : Fin n => f i)).subset
  rintro m ⟨⟨n, rfl⟩, ⟨n', hn'⟩⟩
  have hL : List.ofFn (fun i : Fin n => f i) = List.ofFn (fun i : Fin n' => g i) :=
    Encodable.encode_injective hn'.symm
  have hnn : n = n' := by
    have := congrArg List.length hL
    simpa using this
  subst hnn
  refine ⟨n, ?_, rfl⟩
  show n ≤ k
  by_contra hgt
  have hlt : k < n := not_le.1 hgt
  apply hk
  have h2 := congrArg (fun L : List Bool => L[k]?) hL
  simp [hlt] at h2
  exact h2

private lemma tc_code_injective : Function.Injective tc_code := by
  intro f g h
  by_contra hne
  have hfin := tc_code_inter_finite hne
  rw [h, Set.inter_self] at hfin
  exact (tc_code_infinite g) hfin

/-- The tree family: the code sets, transported into the residue class `2` modulo `3`. -/
private def tc_tree (g : ℕ → ℕ) (f : ℕ → Bool) : Set ℕ :=
  (fun k : ℕ => g (3 * k + 2)) '' tc_code f

private lemma tc_inj_affine {g : ℕ → ℕ} (hgi : Function.Injective g) :
    Function.Injective (fun k : ℕ => g (3 * k + 2)) := by
  intro a b hab
  have h := hgi hab
  omega

private lemma tc_tree_subset (g : ℕ → ℕ) (f : ℕ → Bool) : tc_tree g f ⊆ tc_piece g 2 := by
  rintro _ ⟨k, -, rfl⟩
  refine ⟨3 * k + 2, ?_, rfl⟩
  show (3 * k + 2) % 3 = 2
  omega

private lemma tc_tree_infinite {g : ℕ → ℕ} (hgi : Function.Injective g) (f : ℕ → Bool) :
    (tc_tree g f).Infinite :=
  (tc_code_infinite f).image (tc_inj_affine hgi).injOn

private lemma tc_tree_ad {g : ℕ → ℕ} (hgi : Function.Injective g) {f f' : ℕ → Bool} (hff : f ≠ f') :
    AlmostDisjoint (tc_tree g f) (tc_tree g f') := by
  unfold AlmostDisjoint tc_tree
  rw [← Set.image_inter (tc_inj_affine hgi)]
  exact (tc_code_inter_finite hff).image _

private lemma tc_tree_injective {g : ℕ → ℕ} (hgi : Function.Injective g) :
    Function.Injective (tc_tree g) := by
  intro f f' h
  unfold tc_tree at h
  exact tc_code_injective (Set.image_injective.2 (tc_inj_affine hgi) h)

/-- Disjoint sets are almost disjoint. -/
private lemma tc_ad_of_disjoint {a b : Set ℕ} (h : Disjoint a b) : AlmostDisjoint a b := by
  unfold AlmostDisjoint
  rw [Set.disjoint_iff_inter_eq_empty.1 h]
  exact Set.finite_empty

/-- An almost disjoint family of infinite sets, if it is infinite, extends to a mad family. -/
private lemma tc_exists_mad_extension {B : Set (Set ℕ)} (hB : IsAlmostDisjointFamily B)
    (hBinf : B.Infinite) : ∃ A, IsMADFamily A ∧ B ⊆ A := by
  let P : Set (Set (Set ℕ)) := {A | IsAlmostDisjointFamily A ∧ B ⊆ A}
  have H : ∀ c ⊆ P, IsChain (· ⊆ ·) c → c.Nonempty → ∃ ub ∈ P, ∀ s ∈ c, s ⊆ ub := by
    intro c hcP hc hne
    refine ⟨⋃₀ c, ⟨⟨Set.sUnion_subset fun s hs => (hcP hs).1.1, ?_⟩, ?_⟩,
      fun s hs => Set.subset_sUnion_of_mem hs⟩
    · intro x hx y hy hxy
      obtain ⟨s1, hs1, hx1⟩ := Set.mem_sUnion.1 hx
      obtain ⟨s2, hs2, hy2⟩ := Set.mem_sUnion.1 hy
      rcases hc.total hs1 hs2 with h | h
      · exact (hcP hs2).1.2 x (h hx1) y hy2 hxy
      · exact (hcP hs1).1.2 x hx1 y (h hy2) hxy
    · exact fun x hx => Set.mem_sUnion.2 ⟨hne.some, hne.some_mem, (hcP hne.some_mem).2 hx⟩
  obtain ⟨m, hBm, hmax⟩ := zorn_subset_nonempty P H B ⟨hB, subset_rfl⟩
  refine ⟨m, ⟨Set.Infinite.mono hBm hBinf, hmax.1.1, fun A' hA' hmA' => ?_⟩, hBm⟩
  have hA'P : A' ∈ P := ⟨hA', hBm.trans hmA'⟩
  exact le_antisymm (hmax.2 hA'P hmA') hmA'

/-- For an infinite set `x`, a mad family of size `𝔠` shattering `x`: it contains two disjoint pieces of `x`. -/
private lemma tc_exists_mad_shattering {x : Set ℕ} (hx : x ∈ infSubsets (Set.univ : Set ℕ)) :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = Cardinal.continuum ∧ Shatters A x := by
  obtain ⟨-, hxinf⟩ := (mem_infSubsets_nat _ _).1 hx
  obtain ⟨g, hgi, hgx⟩ := tc_three_split hxinf
  have hx0 : tc_piece g 0 ⊆ x := tc_piece_subset hgx 0
  have hx1 : tc_piece g 1 ⊆ x := tc_piece_subset hgx 1
  have hinf0 : (tc_piece g 0).Infinite := tc_piece_infinite hgi (by norm_num)
  have hinf1 : (tc_piece g 1).Infinite := tc_piece_infinite hgi (by norm_num)
  have hd01 : Disjoint (tc_piece g 0) (tc_piece g 1) := tc_piece_disjoint hgi (by norm_num)
  have hd0Z : Disjoint (tc_piece g 0) (tc_piece g 2) := tc_piece_disjoint hgi (by norm_num)
  have hd1Z : Disjoint (tc_piece g 1) (tc_piece g 2) := tc_piece_disjoint hgi (by norm_num)
  obtain ⟨B, hB⟩ : ∃ B : Set (Set ℕ),
      B = insert (tc_piece g 0) (insert (tc_piece g 1) (Set.range (tc_tree g))) := ⟨_, rfl⟩
  have hsubB : ∀ y ∈ B, y ∈ infSubsets (Set.univ : Set ℕ) := by
    rw [hB]
    intro y hy
    simp only [Set.mem_insert_iff, Set.mem_range] at hy
    rcases hy with rfl | rfl | ⟨f, rfl⟩
    · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hinf0⟩
    · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hinf1⟩
    · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, tc_tree_infinite hgi f⟩
  have hBad : IsAlmostDisjointFamily B := by
    refine ⟨fun y hy => hsubB y hy, ?_⟩
    intro y hy y' hy' hyy'
    rw [hB] at hy hy'
    simp only [Set.mem_insert_iff, Set.mem_range] at hy hy'
    rcases hy with rfl | rfl | ⟨f, rfl⟩ <;> rcases hy' with rfl | rfl | ⟨f', rfl⟩
    · exact absurd rfl hyy'
    · exact tc_ad_of_disjoint hd01
    · exact tc_ad_of_disjoint (Disjoint.mono_right (tc_tree_subset g f') hd0Z)
    · exact tc_ad_of_disjoint hd01.symm
    · exact absurd rfl hyy'
    · exact tc_ad_of_disjoint (Disjoint.mono_right (tc_tree_subset g f') hd1Z)
    · exact tc_ad_of_disjoint (Disjoint.mono_right (tc_tree_subset g f) hd0Z).symm
    · exact tc_ad_of_disjoint (Disjoint.mono_right (tc_tree_subset g f) hd1Z).symm
    · have hff : f ≠ f' := fun e => hyy' (by rw [e])
      exact tc_tree_ad hgi hff
  have hrangeInf : (Set.range fun n : ℕ => tc_tree g (fun i => decide (i = n))).Infinite := by
    apply Set.infinite_range_of_injective
    intro n m h
    have h1 := tc_tree_injective hgi h
    by_contra hne
    have h2 := congrFun h1 n
    simp [hne] at h2
  have hBinf : B.Infinite := by
    refine Set.Infinite.mono ?_ hrangeInf
    rintro _ ⟨n, rfl⟩
    rw [hB]
    exact Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ ⟨_, rfl⟩)
  have hBool : #(ℕ → Bool) = Cardinal.continuum := by
    rw [Cardinal.mk_arrow]
    simp only [Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id]
    exact Cardinal.two_power_aleph0
  have hcard : #(Set.range (tc_tree g)) = Cardinal.continuum := by
    rw [Cardinal.mk_range_eq _ (tc_tree_injective hgi), hBool]
  obtain ⟨A, hAmad, hBA⟩ := tc_exists_mad_extension hBad hBinf
  have hmem0 : tc_piece g 0 ∈ A := hBA (by rw [hB]; exact Set.mem_insert _ _)
  have hmem1 : tc_piece g 1 ∈ A := hBA (by rw [hB]; exact Set.mem_insert_of_mem _ (Set.mem_insert _ _))
  have hrangeA : Set.range (tc_tree g) ⊆ A := by
    rintro _ ⟨f, rfl⟩
    apply hBA
    rw [hB]
    exact Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ ⟨f, rfl⟩)
  have hle : #A ≤ Cardinal.continuum :=
    (Cardinal.mk_le_mk_of_subset hAmad.2.1.1).trans mk_infSubsets_le_continuum
  have hge : Cardinal.continuum ≤ #A := by
    rw [← hcard]
    exact Cardinal.mk_le_mk_of_subset hrangeA
  refine ⟨A, hAmad, le_antisymm hle hge, tc_piece g 0, hmem0, tc_piece g 1, hmem1, ?_, ?_, ?_⟩
  · intro heq
    have hd := hd01
    rw [heq] at hd
    exact hinf1.nonempty.ne_empty (disjoint_self.1 hd)
  · rw [Set.inter_eq_right.2 hx0]
    exact hinf0
  · rw [Set.inter_eq_right.2 hx1]
    exact hinf1

/-- The book's existence of a shattering family of size at most `𝔠`: the mad families `A_x`, one for each infinite
`x`, each containing two disjoint pieces of `x`. -/
private lemma tc_exists_shatteringFamily : ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧
    #H ≤ Cardinal.continuum := by
  have key : ∀ x ∈ infSubsets (Set.univ : Set ℕ),
      ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = Cardinal.continuum ∧ Shatters A x :=
    fun x hx => tc_exists_mad_shattering hx
  choose! F hF using key
  refine ⟨F '' infSubsets (Set.univ : Set ℕ), ⟨?_, ?_⟩, ?_⟩
  · rintro B ⟨x, hx, rfl⟩
    exact ⟨(hF x hx).1, (hF x hx).2.1⟩
  · intro x hx
    exact ⟨F x, ⟨x, hx, rfl⟩, (hF x hx).2.2⟩
  · exact Cardinal.mk_image_le.trans mk_infSubsets_le_continuum

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, for the shattering number: it is uncountable and at most the
continuum. -/
theorem aleph0_lt_and_le_continuum_shatteringNumber :
    Cardinal.aleph0 < shatteringNumber ∧ shatteringNumber ≤ Cardinal.continuum := by
  obtain ⟨H, hH, hHc⟩ := tc_exists_shatteringFamily
  have hH' := hH
  refine ⟨?_, (shatteringNumber_le_of_witness hH).trans hHc⟩
  unfold shatteringNumber
  refine tc_aleph0_lt_sInf_of_mem ⟨#H, H, hH', rfl⟩ ?_
  rintro κ ⟨G, hG, rfl⟩
  exact tc_aleph0_lt_of_not_countable (tc_not_countable_shattering hG)

/-- Halbeisen 9.S.ten_cardinals_uncountable_le_c, the consequence under CH: each of the characteristics equals the
continuum. -/
theorem cardinals_eq_continuum_of_CH (h : CH) :
    pseudoIntersectionNumber = Cardinal.continuum ∧
    dominatingNumber = Cardinal.continuum ∧
    boundingNumber = Cardinal.continuum ∧
    splittingNumber = Cardinal.continuum ∧
    reapingNumber = Cardinal.continuum ∧
    almostDisjointNumber = Cardinal.continuum ∧
    ultrafilterNumber = Cardinal.continuum ∧
    independenceNumber = Cardinal.continuum ∧
    homogeneityNumber = Cardinal.continuum ∧
    partitionNumber = Cardinal.continuum ∧
    shatteringNumber = Cardinal.continuum := by
  have h1 := aleph0_lt_and_le_continuum_pseudoIntersectionNumber
  have h2 := aleph0_lt_and_le_continuum_dominatingNumber
  have h3 := aleph0_lt_and_le_continuum_boundingNumber
  have h4 := aleph0_lt_and_le_continuum_splittingNumber
  have h5 := aleph0_lt_and_le_continuum_reapingNumber
  have h6 := aleph0_lt_and_le_continuum_almostDisjointNumber
  have h7 := aleph0_lt_and_le_continuum_ultrafilterNumber
  have h8 := aleph0_lt_and_le_continuum_independenceNumber
  have h9 := aleph0_lt_and_le_continuum_homogeneityNumber
  have h10 := aleph0_lt_and_le_continuum_partitionNumber
  have h11 := aleph0_lt_and_le_continuum_shatteringNumber
  exact ⟨tc_eq_continuum_of_CH h h1.1 h1.2, tc_eq_continuum_of_CH h h2.1 h2.2,
    tc_eq_continuum_of_CH h h3.1 h3.2, tc_eq_continuum_of_CH h h4.1 h4.2,
    tc_eq_continuum_of_CH h h5.1 h5.2, tc_eq_continuum_of_CH h h6.1 h6.2,
    tc_eq_continuum_of_CH h h7.1 h7.2, tc_eq_continuum_of_CH h h8.1 h8.2,
    tc_eq_continuum_of_CH h h9.1 h9.2, tc_eq_continuum_of_CH h h10.1 h10.2,
    tc_eq_continuum_of_CH h h11.1 h11.2⟩

end Halbeisen

end S_ten_cardinals_uncountable_le_c

section S_ramsey_homogeneous_set

/-!
## Halbeisen 9.S.ramsey_homogeneous_set: an infinite homogeneous set for every two-colouring of pairs

This item records a consequence of Ramsey's theorem for pairs with two colours: for every colouring of the
two-element subsets of `ω` with two colours there is an infinite set `x ⊆ ω` on which the colouring is constant
on pairs. The book gives no proof and cites its Theorem 4.0. The proof here is the case `n = 2`, `r = 2` of the
Chapter 4 theorem `Halbeisen.exists_infSubset_homogeneous`, taking the ambient set to be all of `ω`; the file
imports that Chapter 4 item file. The colouring is a total function `Finset ℕ → Fin 2`; only its values on the pairs matter. The glossary's
`IsHomogeneous` has no size condition, so the infiniteness of `x` is stated separately, as the glossary requires
for the book's word "homogeneous" applied to an element of `[ω]^ω`. The item has no deferred parts and adds no
degenerate-case hypothesis.
-/

namespace Halbeisen

/-- Halbeisen 9.S.ramsey_homogeneous_set. For every colouring of the two-element finite sets of natural
numbers with two colours, there is an infinite set of natural numbers on which the colouring is constant on
pairs. -/
theorem exists_infinite_homogeneous_pairs (π : Finset ℕ → Fin 2) :
    ∃ x ∈ infSubsets (Set.univ : Set ℕ), IsHomogeneous π 2 x := by
  -- Ramsey's theorem for pairs, with the ambient infinite set taken to be all of `ω`.
  have huniv : (Set.univ : Set ℕ) ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat Set.univ Set.univ).2 ⟨subset_rfl, Set.infinite_univ⟩
  exact exists_infSubset_homogeneous 2 2 (by norm_num) Set.univ huniv π

end Halbeisen

end S_ramsey_homogeneous_set

section I9_11

/-!
## Halbeisen 9.11: the larger of the reaping and dominating numbers is at most the homogeneity number

The item states that the maximum of the reaping number `𝔯` and the dominating number `𝔡` is at most the
homogeneity number `𝔥𝔬𝔪`. All three are the glossary's least-cardinality definitions (`reapingNumber`,
`dominatingNumber`, `homogeneityNumber`), so the statement is a single inequality between `Cardinal.{0}`
values. The homogeneity number's glossary definition already requires its witnessing families to lie in
`[ω]^ω`, which is the book's restriction, so no condition is restored by hand here.

The proof takes a family `F ⊆ [ω]^ω` that is homogeneous for every two-colouring of pairs (it exists by
Ramsey's theorem for pairs, Chapter 9 item 9.S.ramsey_homogeneous_set), and shows that `F` is a reaping
family and that the enumerations of its members form a dominating family. Both witnesses have cardinality
at most `#F`, which is the value `𝔥𝔬𝔪` by the attainment of the least cardinality.

* Reaping: for an infinite set `x`, colour a pair by whether it lies wholly inside or wholly outside `x`.
  A homogeneous member `y` of `F` is then not split by `x`, because a homogeneous colour cannot mix
  the two sides for three points.
* Domination: for a function `f`, build a strictly increasing `h` with `h 0 = 0` and
  `f k < h (k + 1)`. Colour a pair by whether it lies in one block `[h (2k), h (2k + 2))`. A homogeneous
  member `x` of `F` has no two points in a common block, which forces `h (2k) ≤ nth k` for the
  enumeration `nth` of `x`, and therefore `f k < nth k` for `k ≥ 1`.

No degenerate-case hypothesis is added, and no claim of the item is deferred.
-/

namespace Halbeisen

open scoped Cardinal

/-! ### Auxiliary colourings and their evaluation -/

open Classical in
/-- The colouring of pairs for the domination part: colour `0` on a finite set that lies in one block
`[h (2k), h (2k + 2))`, and colour `1` otherwise. -/
private noncomputable def blockColouring (h : ℕ → ℕ) (s : Finset ℕ) : Fin 2 :=
  if ∃ k : ℕ, ∀ a ∈ s, h (2 * k) ≤ a ∧ a < h (2 * k + 2) then 0 else 1

open Classical in
/-- The colouring of pairs for the reaping part: colour `0` when the finite set lies wholly inside `x` or
wholly outside `x`, and colour `1` otherwise. -/
private noncomputable def splitColouringOf (x : Set ℕ) (s : Finset ℕ) : Fin 2 :=
  if (∀ a ∈ s, a ∈ x) ∨ (∀ a ∈ s, a ∉ x) then 0 else 1

private theorem blockColouring_eq_zero_iff (h : ℕ → ℕ) (s : Finset ℕ) :
    blockColouring h s = 0 ↔ ∃ k : ℕ, ∀ a ∈ s, h (2 * k) ≤ a ∧ a < h (2 * k + 2) := by
  unfold blockColouring
  split_ifs with hk
  · exact ⟨fun _ => hk, fun _ => rfl⟩
  · exact ⟨fun h' => absurd h' (by decide), fun h' => absurd h' hk⟩

private theorem splitColouringOf_pair_eq_zero {x : Set ℕ} {p q : ℕ} (h : splitColouringOf x {p, q} = 0) :
    p ∈ x ↔ q ∈ x := by
  unfold splitColouringOf at h
  split_ifs at h with hs
  · by_cases hp : p ∈ x <;> by_cases hq : q ∈ x <;> simp_all
  · exact absurd h (by decide)

private theorem splitColouringOf_pair_eq_one {x : Set ℕ} {p q : ℕ} (h : splitColouringOf x {p, q} = 1) :
    p ∈ x ↔ q ∉ x := by
  unfold splitColouringOf at h
  split_ifs at h with hs
  · exact absurd h (by decide)
  · by_cases hp : p ∈ x <;> by_cases hq : q ∈ x <;> simp_all

/-- A two-element finite set `{a, b}` with `a, b ∈ x` and `a ≠ b` is a member of `[x]^2`. -/
private theorem pair_mem_finSubsets_I9_11 {x : Set ℕ} {a b : ℕ} (ha : a ∈ x) (hb : b ∈ x) (hab : a ≠ b) :
    ({a, b} : Finset ℕ) ∈ finSubsets x 2 := by
  simp only [finSubsets, Set.mem_ofPred_eq]
  refine ⟨?_, Finset.card_pair hab⟩
  intro z hz
  rcases Finset.mem_insert.1 (Finset.mem_coe.1 hz) with rfl | hz'
  · exact ha
  · rw [Finset.mem_singleton.1 hz']
    exact hb

private theorem fin_two_eq_zero_of_ne_one : ∀ c : Fin 2, c ≠ 1 → c = 0 := by decide

private theorem fin_two_eq_one_of_ne_zero : ∀ c : Fin 2, c ≠ 0 → c = 1 := by decide

/-! ### The reaping part -/

/-- If the infinite set `y` is homogeneous for the colouring of `x`, then `x` does not split `y`. -/
private theorem not_splits_of_homogeneous {x y : Set ℕ} (hy : y.Infinite)
    (hc : ∃ c, ∀ s ∈ finSubsets y 2, splitColouringOf x s = c) : ¬ Splits x y := by
  obtain ⟨c, hc⟩ := hc
  have hpair : ∀ p ∈ y, ∀ q ∈ y, p ≠ q → splitColouringOf x {p, q} = c :=
    fun p hp q hq hpq => hc _ (pair_mem_finSubsets_I9_11 hp hq hpq)
  have hc0 : c = 0 := by
    by_contra hne
    have hc1 : c = 1 := fin_two_eq_one_of_ne_zero c hne
    obtain ⟨a, ha⟩ := hy.nonempty
    obtain ⟨b, hb, hab⟩ := hy.exists_gt a
    obtain ⟨d, hd, hbd⟩ := hy.exists_gt b
    have e1 := splitColouringOf_pair_eq_one (p := a) (q := b)
      (by rw [hpair a ha b hb (ne_of_lt hab), hc1])
    have e2 := splitColouringOf_pair_eq_one (p := a) (q := d)
      (by rw [hpair a ha d hd (ne_of_lt (hab.trans hbd)), hc1])
    have e3 := splitColouringOf_pair_eq_one (p := b) (q := d)
      (by rw [hpair b hb d hd (ne_of_lt hbd), hc1])
    tauto
  have hiff : ∀ p ∈ y, ∀ q ∈ y, p ≠ q → (p ∈ x ↔ q ∈ x) := fun p hp q hq hpq =>
    splitColouringOf_pair_eq_zero (p := p) (q := q) (by rw [hpair p hp q hq hpq, hc0])
  rintro ⟨h1, h2⟩
  by_cases hex : ∃ a ∈ y, a ∈ x
  · obtain ⟨a, ha, hax⟩ := hex
    have hsub : y \ x ⊆ ∅ := by
      intro b hb
      by_cases hba : b = a
      · exact absurd (hba ▸ hax) hb.2
      · exact absurd ((hiff a ha b hb.1 (Ne.symm hba)).1 hax) hb.2
    exact h2 (Set.Finite.subset Set.finite_empty hsub)
  · have hex' : ∀ a ∈ y, a ∉ x := fun a ha hax => hex ⟨a, ha, hax⟩
    have hsub : y ∩ x ⊆ ∅ := by
      intro b hb
      obtain ⟨a, ha, hba⟩ := hy.exists_gt b
      exact absurd ((hiff b hb.1 a ha (ne_of_lt hba)).1 hb.2) (hex' a ha)
    exact h1 (Set.Finite.subset Set.finite_empty hsub)

/-- The family `F` is reaping when every pair-colouring of the reaping kind has a homogeneous member. -/
private theorem reapingNumber_le_of_hom {F : Set (Set ℕ)} (hF : F ⊆ infSubsets (Set.univ : Set ℕ))
    (hH : ∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) : reapingNumber ≤ #F := by
  have hR : IsReapingFamily F := by
    unfold IsReapingFamily
    refine ⟨hF, ?_⟩
    rintro ⟨x, hx, hall⟩
    obtain ⟨y, hyF, hyhom⟩ := hH (splitColouringOf x)
    have hyinf : y.Infinite := ((mem_infSubsets_nat _ _).1 (hF hyF)).2
    exact not_splits_of_homogeneous hyinf hyhom (hall y hyF)
  exact reapingNumber_le_of_witness hR

/-! ### The domination part -/

/-- The strictly increasing sequence of block boundaries `h k = ∑_{i<k} (f i + 1)` used for the function `f`. -/
private noncomputable def blockBound (f : ℕ → ℕ) (k : ℕ) : ℕ :=
  ∑ i ∈ Finset.range k, (f i + 1)

private theorem blockBound_strictMono (f : ℕ → ℕ) : StrictMono (blockBound f) := by
  apply strictMono_nat_of_lt_succ
  intro k
  unfold blockBound
  rw [Finset.sum_range_succ]
  omega

private theorem blockBound_zero (f : ℕ → ℕ) : blockBound f 0 = 0 := by
  simp [blockBound]

private theorem lt_blockBound_succ (f : ℕ → ℕ) (k : ℕ) : f k < blockBound f (k + 1) := by
  unfold blockBound
  rw [Finset.sum_range_succ]
  omega

/-- If no two points of the infinite set `x` lie in a common block, then the blocks are not fully
inhabited: a pair of points of `x` in one block is impossible for the colour `1`-homogeneous set. -/
private theorem blockColouring_pair_eq_one {h : ℕ → ℕ} (hh : StrictMono h) {x : Set ℕ} (hx : x.Infinite)
    (hc : ∃ c, ∀ s ∈ finSubsets x 2, blockColouring h s = c) :
    ∀ p ∈ x, ∀ q ∈ x, p ≠ q → blockColouring h {p, q} = 1 := by
  obtain ⟨c, hc⟩ := hc
  have hpair : ∀ p ∈ x, ∀ q ∈ x, p ≠ q → blockColouring h {p, q} = c :=
    fun p hp q hq hpq => hc _ (pair_mem_finSubsets_I9_11 hp hq hpq)
  have hc1 : c = 1 := by
    by_contra hne
    have hc0 : c = 0 := fin_two_eq_zero_of_ne_one c hne
    obtain ⟨a, ha⟩ := hx.nonempty
    have hbound : ∀ b ∈ x, b < h (a + 2) := by
      intro b hb
      have hA : a < h (a + 2) := lt_of_le_of_lt (hh.id_le a) (hh (by omega))
      by_cases hba : b = a
      · rw [hba]
        exact hA
      · obtain ⟨k, hk⟩ := (blockColouring_eq_zero_iff h _).1
          (by rw [hpair a ha b hb (Ne.symm hba), hc0])
        have hbk := hk b (by simp)
        have hak := hk a (by simp)
        have hle : 2 * k ≤ a := (hh.id_le _).trans hak.1
        have hmono : h (2 * k + 2) ≤ h (a + 2) := hh.monotone (by omega)
        exact lt_of_lt_of_le hbk.2 hmono
    exact hx (Set.Finite.subset (Set.finite_Iio (h (a + 2))) (fun b hb => hbound b hb))
  intro p hp q hq hpq
  rw [hpair p hp q hq hpq, hc1]

/-- The enumeration `nth k` of an infinite set `x` satisfies `h (2k) ≤ nth k` whenever every pair of
distinct points of `x` has the colour `1` for the block colouring of `h`. -/
private theorem nth_block_bound {h : ℕ → ℕ} (h0 : h 0 = 0) {x : Set ℕ}
    (hx : x.Infinite) (hpair : ∀ p ∈ x, ∀ q ∈ x, p ≠ q → blockColouring h {p, q} = 1) (k : ℕ) :
    h (2 * k) ≤ Nat.nth (fun n => n ∈ x) k := by
  induction k with
  | zero => simp [h0]
  | succ k ih =>
    have hlt : Nat.nth (fun n => n ∈ x) k < Nat.nth (fun n => n ∈ x) (k + 1) :=
      Nat.nth_strictMono hx (Nat.lt_succ_self k)
    have ha : Nat.nth (fun n => n ∈ x) k ∈ x := Nat.nth_mem_of_infinite hx k
    have hb : Nat.nth (fun n => n ∈ x) (k + 1) ∈ x := Nat.nth_mem_of_infinite hx (k + 1)
    rw [show 2 * (k + 1) = 2 * k + 2 by omega]
    by_contra hcon
    have hcon : Nat.nth (fun n => n ∈ x) (k + 1) < h (2 * k + 2) := not_le.1 hcon
    have hblock : blockColouring h {Nat.nth (fun n => n ∈ x) k, Nat.nth (fun n => n ∈ x) (k + 1)} = 0 := by
      refine (blockColouring_eq_zero_iff h _).2 ⟨k, fun z hz => ?_⟩
      rcases Finset.mem_insert.1 hz with rfl | hz'
      · exact ⟨ih, hlt.trans hcon⟩
      · rw [Finset.mem_singleton.1 hz']
        exact ⟨ih.trans hlt.le, hcon⟩
    have := hpair _ ha _ hb (ne_of_lt hlt)
    rw [hblock] at this
    exact absurd this (by decide)

/-- For every `f : ℕ → ℕ`, the enumerations of the members of a homogeneous family dominate `f`. -/
private theorem dominatingNumber_le_of_hom {F : Set (Set ℕ)} (hF : F ⊆ infSubsets (Set.univ : Set ℕ))
    (hH : ∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) : dominatingNumber ≤ #F := by
  have hD : IsDominatingFamily ((fun x : Set ℕ => fun k : ℕ => Nat.nth (fun n => n ∈ x) k) '' F) := by
    intro f
    obtain ⟨x, hxF, hxhom⟩ := hH (blockColouring (blockBound f))
    have hxinf : x.Infinite := ((mem_infSubsets_nat _ _).1 (hF hxF)).2
    have hpair := blockColouring_pair_eq_one (blockBound_strictMono f) hxinf hxhom
    have hb := nth_block_bound (blockBound_zero f) hxinf hpair
    refine ⟨fun k => Nat.nth (fun n => n ∈ x) k, ⟨x, hxF, rfl⟩, ?_⟩
    unfold EventuallyLT
    refine ⟨1, fun k hk => ?_⟩
    have hmono : blockBound f (k + 1) ≤ blockBound f (2 * k) :=
      (blockBound_strictMono f).monotone (by omega)
    exact lt_of_lt_of_le (lt_blockBound_succ f k) (hmono.trans (hb k))
  exact (dominatingNumber_le_of_witness hD).trans Cardinal.mk_image_le

/-! ### The theorem -/

/-- Halbeisen 9.11. The maximum of the reaping number and the dominating number is at most the homogeneity
number. -/
theorem max_reapingNumber_dominatingNumber_le_homogeneityNumber :
    max reapingNumber dominatingNumber ≤ homogeneityNumber := by
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧
      (∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) ∧ #F = κ} :=
    ⟨_, infSubsets (Set.univ : Set ℕ), subset_rfl, exists_infinite_homogeneous_pairs, rfl⟩
  have hmem := csInf_mem hne
  unfold homogeneityNumber
  obtain ⟨F, hF, hH, hFc⟩ := hmem
  rw [← hFc]
  exact max_le (reapingNumber_le_of_hom hF hH) (dominatingNumber_le_of_hom hF hH)

end Halbeisen

end I9_11

section S_par_uncountable

/-!
## Halbeisen 9.S.par_uncountable: the partition number is uncountable

The item states that the partition number `𝔭𝔞𝔯` is uncountable, as a consequence of Halbeisen 4.7 (the
countable-colourings almost homogeneous set proposition, which is a proved item of Chapter 4 and is not restated
here). The statement is the glossary's `partitionNumber`, and "uncountable" is rendered as `Cardinal.aleph0 < κ`,
the convention used throughout Chapter 9. The proof applies Halbeisen 4.7 to a countable family of two-colourings: a witness family of
colourings for `𝔭𝔞𝔯` that were countable would be enumerated, and Halbeisen 4.7 would then produce an infinite
set that is almost homogeneous for all of them, contradicting the witness property.

The item has no hypotheses and no deferred parts. No degenerate-case hypothesis is added and no Cited, Related
Result or Unproved proposition is used.
-/

namespace Halbeisen

open Set

/-- Halbeisen 9.S.par_uncountable. The partition number `𝔭𝔞𝔯` is uncountable, that is, strictly greater than
`ℵ₀`. -/
theorem aleph0_lt_partitionNumber : Cardinal.aleph0 < partitionNumber := by
  by_contra hle
  rw [not_lt] at hle
  obtain ⟨P, hP, hPc⟩ := partitionNumber_exists_witness
  have hcount : P.Countable := Cardinal.le_aleph0_iff_set_countable.1 (by rw [hPc]; exact hle)
  have hne : P.Nonempty := by
    obtain ⟨π, hπ, -⟩ := hP Set.univ ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.infinite_univ⟩)
    exact ⟨π, hπ⟩
  obtain ⟨f, hf⟩ := hcount.exists_eq_range hne
  obtain ⟨H, hHinf, hHall⟩ := exists_infinite_almost_homogeneous_forall (fun _ => 2) (fun _ => 2)
    (fun _ => two_pos) (fun _ => two_pos) (fun k => f k)
  obtain ⟨π, hπP, hnot⟩ := hP H ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hHinf⟩)
  rw [hf] at hπP
  obtain ⟨k, rfl⟩ := hπP
  exact hnot (hHall k)

end Halbeisen

end S_par_uncountable

section I9_14

/-!
## Halbeisen 9.14: a mad family of size continuum whose members are homogeneous for a given colouring

The item states that for every 2-colouring of the 2-element subsets of `ω` there is a mad family of
cardinality `𝔠` each of whose members is homogeneous for the colouring. The colouring is a total function
`Finset ℕ → Fin 2`, of which only the values on two-element sets are used; homogeneity is the glossary's
`IsHomogeneous` with `n = 2`, and the mad family is the glossary's `IsMADFamily`. The book's homogeneity
carries an infiniteness condition that the glossary notion drops, so the statement restores it explicitly
for each member (`H.Infinite`); the members of a mad family are infinite in any case.

The proof follows the book's idea. Starting from a mad family of size `𝔠` (Halbeisen 9.5), Ramsey's theorem
(Halbeisen 4.0) replaces each member by an infinite homogeneous subset; these still form an almost disjoint
family of size `𝔠`. The book then extends this family one set at a time through a transfinite enumeration of
the remaining infinite sets. Here that step is replaced by Zorn's lemma applied to the almost disjoint families
of homogeneous sets that contain the Ramsey family, which gives a maximal such family directly. Maximality
among all almost disjoint families follows from Ramsey's theorem applied to a set that is almost disjoint from
the family. Cardinality `𝔠` is forced by the containment of the Ramsey family and the bound by the power set
of `ω`.

No degenerate-case hypothesis is added.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- The union of a nonempty chain of almost disjoint families of infinite subsets of `ω` is again an almost
disjoint family. Any two distinct members lie in one link of the chain, which is almost disjoint. -/
private lemma almostDisjoint_sUnion_of_chain {c : Set (Set (Set ℕ))} (hc : IsChain (· ⊆ ·) c)
    (hAD : ∀ s ∈ c, IsAlmostDisjointFamily s) : IsAlmostDisjointFamily (⋃₀ c) := by
  refine ⟨?_, ?_⟩
  · intro x hx
    obtain ⟨s, hs, hxs⟩ := Set.mem_sUnion.1 hx
    exact (hAD s hs).1 hxs
  · intro x hx y hy hne
    obtain ⟨s, hs, hxs⟩ := Set.mem_sUnion.1 hx
    obtain ⟨t, ht, hyt⟩ := Set.mem_sUnion.1 hy
    rcases hc.total hs ht with hst | hst
    · exact (hAD t ht).2 x (hst hxs) y hyt hne
    · exact (hAD s hs).2 x hxs y (hst hyt) hne

/-- Halbeisen 9.14. For every colouring `π` of the 2-element subsets of `ω` with two colours there is a mad
family `A` of cardinality `𝔠` each of whose members is an infinite set homogeneous for `π`. -/
theorem exists_mad_family_homogeneous_for_colouring (π : Finset ℕ → Fin 2) :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = Cardinal.continuum ∧
      ∀ H ∈ A, H.Infinite ∧ IsHomogeneous π 2 H := by
  -- A mad family `A₀` of size `𝔠` supplies an almost disjoint family of size `𝔠`.
  obtain ⟨A₀, hA₀mad, hA₀card⟩ := exists_mad_family_card_continuum
  have hA₀sub : A₀ ⊆ infSubsets (Set.univ : Set ℕ) := hA₀mad.2.1.1
  have hA₀AD : IsAlmostDisjointFamily A₀ := hA₀mad.2.1
  -- Ramsey's theorem gives each member an infinite homogeneous subset.
  have hex : ∀ A ∈ A₀, ∃ H, H ∈ infSubsets A ∧ IsHomogeneous π 2 H := by
    intro A hA
    exact exists_infSubset_homogeneous 2 2 (by norm_num) A (hA₀sub hA) π
  choose! g hg using hex
  have hgsub : ∀ A ∈ A₀, g A ⊆ A ∧ (g A).Infinite := fun A hA =>
    (mem_infSubsets_nat A (g A)).1 (hg A hA).1
  have hghom : ∀ A ∈ A₀, IsHomogeneous π 2 (g A) := fun A hA => (hg A hA).2
  -- The Ramsey subsets are pairwise distinct, since they are almost disjoint and infinite.
  have hginj : Set.InjOn g A₀ := by
    intro A hA B hB hAB
    by_contra hne
    have hfin : (A ∩ B).Finite := hA₀AD.2 A hA B hB hne
    have hsub : g A ⊆ A ∩ B := fun n hn =>
      ⟨(hgsub A hA).1 hn, (hgsub B hB).1 (hAB ▸ hn)⟩
    exact (hgsub A hA).2 (hfin.subset hsub)
  have hA₁card : #(g '' A₀) = Cardinal.continuum := by
    rw [Cardinal.mk_image_eq_of_injOn g A₀ hginj, hA₀card]
  have hA₁mem : ∀ x ∈ g '' A₀, x ∈ infSubsets (Set.univ : Set ℕ) ∧ IsHomogeneous π 2 x := by
    rintro x ⟨A, hA, rfl⟩
    exact ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, (hgsub A hA).2⟩, hghom A hA⟩
  have hA₁AD : IsAlmostDisjointFamily (g '' A₀) := by
    refine ⟨fun x hx => (hA₁mem x hx).1, ?_⟩
    rintro x ⟨A, hA, rfl⟩ y ⟨B, hB, rfl⟩ hne
    have hAB : A ≠ B := fun h => hne (congrArg g h)
    exact Set.Finite.subset (hA₀AD.2 A hA B hB hAB)
      (Set.inter_subset_inter (hgsub A hA).1 (hgsub B hB).1)
  have hA₁inf : (g '' A₀).Infinite := by
    rw [← Set.infinite_coe_iff, Cardinal.infinite_iff, hA₁card]
    exact Cardinal.aleph0_le_continuum
  -- Zorn's lemma: a maximal almost disjoint family of homogeneous sets containing the Ramsey family.
  have hub : ∀ c ⊆ {B : Set (Set ℕ) | IsAlmostDisjointFamily B ∧ g '' A₀ ⊆ B ∧
        ∀ x ∈ B, IsHomogeneous π 2 x},
      IsChain (· ⊆ ·) c → c.Nonempty →
        ∃ ub ∈ {B : Set (Set ℕ) | IsAlmostDisjointFamily B ∧ g '' A₀ ⊆ B ∧
          ∀ x ∈ B, IsHomogeneous π 2 x}, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hchain hne
    obtain ⟨s0, hs0⟩ := hne
    have hs0' : IsAlmostDisjointFamily s0 ∧ g '' A₀ ⊆ s0 ∧ ∀ x ∈ s0, IsHomogeneous π 2 x := hcS hs0
    refine ⟨⋃₀ c, ⟨almostDisjoint_sUnion_of_chain hchain (fun s hs => (hcS hs).1), ?_, ?_⟩,
      fun s hs => Set.subset_sUnion_of_mem hs⟩
    · exact hs0'.2.1.trans (Set.subset_sUnion_of_mem hs0)
    · intro x hx
      obtain ⟨s, hs, hxs⟩ := Set.mem_sUnion.1 hx
      have hs' : IsAlmostDisjointFamily s ∧ g '' A₀ ⊆ s ∧ ∀ x ∈ s, IsHomogeneous π 2 x := hcS hs
      exact hs'.2.2 x hxs
  obtain ⟨m, hA₁m, hmax⟩ := zorn_subset_nonempty _ hub (g '' A₀)
    ⟨hA₁AD, subset_rfl, fun x hx => (hA₁mem x hx).2⟩
  have hmS : IsAlmostDisjointFamily m ∧ g '' A₀ ⊆ m ∧ ∀ x ∈ m, IsHomogeneous π 2 x := hmax.1
  have hmcard : #m = Cardinal.continuum := by
    apply le_antisymm
    · have h1 : #m ≤ #(Set.univ : Set (Set ℕ)) := Cardinal.mk_le_mk_of_subset (Set.subset_univ m)
      rw [Cardinal.mk_univ, Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0] at h1
      exact h1
    · calc Cardinal.continuum = #(g '' A₀) := hA₁card.symm
        _ ≤ #m := Cardinal.mk_le_mk_of_subset hA₁m
  have hmad : IsMADFamily m := by
    refine ⟨Set.Infinite.mono hA₁m hA₁inf, hmS.1, ?_⟩
    intro A' hA' hmA'
    by_contra hne
    have hex' : ∃ x ∈ A', x ∉ m := by
      by_contra h
      exact hne (Set.Subset.antisymm (fun x hx => by_contra fun hxm => h ⟨x, hx, hxm⟩) hmA')
    obtain ⟨x, hxA', hxm⟩ := hex'
    have hxinf : x ∈ infSubsets (Set.univ : Set ℕ) := hA'.1 hxA'
    -- Ramsey's theorem gives an infinite homogeneous subset `H` of `x`.
    obtain ⟨H, hH, hHhom⟩ := exists_infSubset_homogeneous 2 2 (by norm_num) x hxinf π
    have hHx : H ⊆ x := ((mem_infSubsets_nat x H).1 hH).1
    have hHinf : H.Infinite := ((mem_infSubsets_nat x H).1 hH).2
    have hHuniv : H ∈ infSubsets (Set.univ : Set ℕ) :=
      (mem_infSubsets_nat _ H).2 ⟨subset_univ _, hHinf⟩
    have hxy : ∀ y ∈ m, AlmostDisjoint x y := fun y hy =>
      hA'.2 x hxA' y (hmA' hy) (fun h => hxm (by rw [h]; exact hy))
    have hHy : ∀ y ∈ m, AlmostDisjoint H y := fun y hy =>
      Set.Finite.subset (hxy y hy) (Set.inter_subset_inter hHx (subset_refl y))
    -- `H` is not already in `m`: otherwise `x ∩ H = H` would be finite.
    have hHm : H ∉ m := by
      intro hHm
      have hne : x ≠ H := by
        intro h
        subst h
        exact hxm hHm
      have hfin : (x ∩ H).Finite := hA'.2 x hxA' H (hmA' hHm) hne
      rw [Set.inter_eq_right.mpr hHx] at hfin
      exact hHinf hfin
    -- Adding `H` gives a strictly larger member of the family of homogeneous almost disjoint families.
    have hBS : insert H m ∈ {B : Set (Set ℕ) | IsAlmostDisjointFamily B ∧ g '' A₀ ⊆ B ∧
        ∀ x ∈ B, IsHomogeneous π 2 x} := by
      refine ⟨⟨?_, ?_⟩, hA₁m.trans (Set.subset_insert H m), ?_⟩
      · intro y hy
        rcases Set.mem_insert_iff.1 hy with h1 | h1
        · rw [h1]; exact hHuniv
        · exact hmS.1.1 h1
      · intro y hy z hz hyz
        rcases Set.mem_insert_iff.1 hy with h1 | h1 <;>
          rcases Set.mem_insert_iff.1 hz with h2 | h2
        · exact absurd (h1.trans h2.symm) hyz
        · rw [h1]; exact hHy z h2
        · rw [h2, AlmostDisjoint, Set.inter_comm]; exact hHy y h1
        · exact hmS.1.2 y h1 z h2 hyz
      · intro y hy
        rcases Set.mem_insert_iff.1 hy with h1 | h1
        · rw [h1]; exact hHhom
        · exact hmS.2.2 y h1
    have hle : insert H m ⊆ m := hmax.2 hBS (Set.subset_insert H m)
    exact hHm (hle (Set.mem_insert H m))
  refine ⟨m, hmad, hmcard, ?_⟩
  intro H hH
  have hHsub : H ∈ infSubsets (Set.univ : Set ℕ) := hmad.2.1.1 hH
  exact ⟨((mem_infSubsets_nat _ H).1 hHsub).2, hmS.2.2 H hH⟩

end Halbeisen

end I9_14

section I9_15

/-!
## Halbeisen 9.15: the shattering number is at most the partition number

The item states that the shattering number `𝔥` is at most the partition number `𝔭𝔞𝔯`. Both are the
glossary's cardinal characteristics of Chapter 9 (`shatteringNumber`, `partitionNumber`), each the least
cardinality of a family with its property, so the claim is a single inequality of `Cardinal.{0}` values.
The statement is one theorem.

The shattering families of the glossary are built from mad families, as the book requires, and the
partition families are built from almost homogeneity with the infinite-set clause, so no restriction of
a notion is needed. The proof takes a partition family of the least size. For each colouring `π` it uses
the mad family of Lemma 9.14 (`exists_mad_family_homogeneous_for_colouring`), whose members are
homogeneous for `π`, and it shows that the mad families obtained this way, indexed by the partition
family, form a shattering family. A set that is not almost homogeneous for some `π` in the partition
family meets two distinct members of the corresponding mad family in infinite sets: one member meets it
infinitely, and the rest of the set meets a second member infinitely, since a member homogeneous for `π`
cannot contain all but finitely many points of the set.

Flag for the reviewer (no hypothesis added): both values are `sInf` in the glossary, so the inequality
reads with the junk value `0` if no shattering family were to exist. The argument does not need that
existence: it exhibits, from a partition family of least size, a shattering family whose size is at most
that of the partition family.

Dependency: the proof uses Lemma 9.14 as an imported statement, so its completeness depends on the proof
of that lemma in its own file.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Every infinite set `X` of naturals meets some member of a mad family `A` in an infinite set. Otherwise
`X` is almost disjoint from all of `A`, so adding it gives an almost disjoint family containing `A`;
maximality then forces `X ∈ A`, but `X` meets itself in the infinite set `X`. -/
private theorem exists_mem_inter_infinite {A : Set (Set ℕ)} (hA : IsMADFamily A) {X : Set ℕ}
    (hX : X.Infinite) : ∃ a ∈ A, (X ∩ a).Infinite := by
  by_contra h
  have hfin : ∀ a ∈ A, (X ∩ a).Finite := fun a ha =>
    Set.not_infinite.1 (fun hi => h ⟨a, ha, hi⟩)
  have hXin : X ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hX⟩
  have hfam : IsAlmostDisjointFamily (insert X A) := by
    refine ⟨Set.insert_subset hXin hA.2.1.1, ?_⟩
    intro x hx y hy hxy
    rcases hx with rfl | hx <;> rcases hy with rfl | hy
    · exact absurd rfl hxy
    · exact hfin y hy
    · unfold AlmostDisjoint
      rw [Set.inter_comm]
      exact hfin x hx
    · exact hA.2.1.2 x hx y hy hxy
  have heq := hA.2.2 (insert X A) hfam (Set.subset_insert _ _)
  have hXA : X ∈ A := by
    have hmem : X ∈ insert X A := Set.mem_insert _ _
    rw [heq] at hmem
    exact hmem
  have hself := hfin X hXA
  rw [Set.inter_self] at hself
  exact hX hself

/-- If `H` is not almost homogeneous for `π`, and `a` is homogeneous for `π`, then `H \ a` is infinite:
otherwise `H \ a` is a finite exceptional set and `H ∩ a` is a homogeneous set with finite complement in
`H`, so `H` would be almost homogeneous. -/
private theorem infinite_sdiff_of_not_isAlmostHomogeneous {π : Finset ℕ → Fin 2} {H a : Set ℕ}
    (hH : H.Infinite) (hnot : ¬ IsAlmostHomogeneous π 2 H) (ha : IsHomogeneous π 2 a) :
    (H \ a).Infinite := by
  intro hfin
  apply hnot
  refine ⟨hH, H \ a, hfin, ?_⟩
  have hsub : H \ (H \ a) ⊆ a := by
    intro n hn
    obtain ⟨hnH, hnd⟩ : n ∈ H ∧ n ∉ H \ a := hn
    by_contra hna
    exact hnd ⟨hnH, hna⟩
  obtain ⟨c, hc⟩ := ha
  exact ⟨c, fun x hx => hc x ⟨hx.1.trans hsub, hx.2⟩⟩

/-- Shattering for the family of mad families attached to a colouring `π`. If `H` is infinite and not
almost homogeneous for `π`, and every member of the mad family `A` is homogeneous for `π`, then some two
distinct members of `A` meet `H` in infinite sets. -/
private theorem shatters_of_not_isAlmostHomogeneous {A : Set (Set ℕ)} {π : Finset ℕ → Fin 2}
    (hA : IsMADFamily A) (hAπ : ∀ a ∈ A, a.Infinite ∧ IsHomogeneous π 2 a) {H : Set ℕ}
    (hH : H.Infinite) (hnot : ¬ IsAlmostHomogeneous π 2 H) : Shatters A H := by
  obtain ⟨a, ha, haH⟩ := exists_mem_inter_infinite hA hH
  have hdiff := infinite_sdiff_of_not_isAlmostHomogeneous hH hnot (hAπ a ha).2
  obtain ⟨a', ha', ha'H⟩ := exists_mem_inter_infinite hA hdiff
  have hne : a' ≠ a := by
    intro heq
    rw [heq] at ha'H
    apply ha'H
    rw [Set.sdiff_inter_self]
    exact Set.finite_empty
  refine ⟨a, ha, a', ha', hne.symm, haH, ?_⟩
  have hsub : (H \ a) ∩ a' ⊆ H ∩ a' := fun n hn => ⟨hn.1.1, hn.2⟩
  exact Set.Infinite.mono hsub ha'H

/-- Halbeisen 9.15. The shattering number is at most the partition number. -/
theorem shatteringNumber_le_partitionNumber :
    shatteringNumber ≤ partitionNumber := by
  obtain ⟨P, hP, hPcard⟩ := partitionNumber_exists_witness
  choose A hA using exists_mad_family_homogeneous_for_colouring
  have hH : IsShatteringFamily (A '' P) := by
    refine ⟨?_, ?_⟩
    · rintro B ⟨π, -, rfl⟩
      exact ⟨(hA π).1, (hA π).2.1⟩
    · intro x hx
      obtain ⟨π, hπP, hnot⟩ := hP x hx
      refine ⟨A π, ⟨π, hπP, rfl⟩, ?_⟩
      exact shatters_of_not_isAlmostHomogeneous (hA π).1 (fun a ha => (hA π).2.2 a ha)
        ((mem_infSubsets_nat _ _).1 hx).2 hnot
  calc shatteringNumber ≤ #(A '' P) := shatteringNumber_le_of_witness hH
    _ ≤ #P := Cardinal.mk_image_le
    _ = partitionNumber := hPcard

end Halbeisen

end I9_15

section I9_16

/-!
## Halbeisen 9.16: a mad family refining a small family of mad families

The item states that when fewer than `𝔥` mad families, each of cardinality `𝔠`, are given, indexed by the
ordinals below some cardinal `κ < 𝔥`, there is a mad family of cardinality `𝔠` that refines every one of
them. The index set is `Set.Iio κ.ord`, the usual rendering of the book's `ξ ∈ κ`. The shattering number
`𝔥` is the glossary's `shatteringNumber`.

Refinement is the glossary's `Refines`, which is defined for arbitrary families. The book applies it only to
mad families of cardinality `𝔠`, so both the given families and the refining family `𝔄'` carry the mad and
cardinality conditions explicitly, as the glossary entry for refinement requires. No degenerate-case
hypothesis is added: the empty index set is covered by the statement as written.

The proof follows the book's argument. Call an infinite set `y` good when it lies in `[ω]^ω` and, for every
index `ξ < κ`, some member of `𝒜_ξ` almost contains `y`. Every infinite set `z` has a good subset: otherwise
the family of mad families obtained by transporting the `𝒜_ξ` along a bijection between `ℕ` and `z` would be
a shattering family of cardinality at most `κ`, against `κ < 𝔥`. The good sets are then made into a mad family
by a Zorn argument, starting from a family of `𝔠` good subsets of the members of a mad family of cardinality
`𝔠`. Maximality of that family among almost disjoint families of good sets, together with the existence of
good subsets, makes it mad in `ω`.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Pairwise almost disjointness of a family of sets. The members need not be infinite; the glossary's
`IsAlmostDisjointFamily` is this property together with the requirement that the members are infinite. -/
private def PairAD (B : Set (Set ℕ)) : Prop :=
  ∀ x ∈ B, ∀ y ∈ B, x ≠ y → AlmostDisjoint x y

/-- A family of subsets of `ℕ` of cardinality `𝔠` is infinite. -/
private theorem infinite_of_card_eq_continuum {S : Set (Set ℕ)} (h : #S = Cardinal.continuum) :
    S.Infinite := by
  apply Set.infinite_coe_iff.1
  apply Cardinal.infinite_iff.2
  rw [h]
  exact Cardinal.aleph0_le_continuum

/-- In a mad family every infinite set meets some member in an infinite set: otherwise the set could be
added to the family, and maximality would force it to be a member, where it meets itself infinitely. -/
private theorem mad_meets_infinite {A : Set (Set ℕ)} (hA : IsMADFamily A) {X : Set ℕ}
    (hX : X.Infinite) : ∃ a ∈ A, (X ∩ a).Infinite := by
  by_contra h
  have h' : ∀ a ∈ A, (X ∩ a).Finite := fun a ha => Set.not_infinite.1 (fun hi => h ⟨a, ha, hi⟩)
  have hXin : X ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hX⟩
  have hfam : IsAlmostDisjointFamily (insert X A) := by
    refine ⟨Set.insert_subset_iff.2 ⟨hXin, hA.2.1.1⟩, ?_⟩
    intro u hu v hv huv
    rcases Set.mem_insert_iff.1 hu with hu' | hu <;> rcases Set.mem_insert_iff.1 hv with hv' | hv
    · exact absurd (hu'.trans hv'.symm) huv
    · rw [hu']
      exact h' v hv
    · rw [hv']
      show (u ∩ X).Finite
      rw [Set.inter_comm]
      exact h' u hu
    · exact hA.2.1.2 u hu v hv huv
  have heq : insert X A = A := hA.2.2 (insert X A) hfam (Set.subset_insert X A)
  have hXA : X ∈ A := by
    have hmem : X ∈ insert X A := Set.mem_insert X A
    rw [heq] at hmem
    exact hmem
  exact hX (by simpa using h' X hXA)

/-- Zorn's lemma inside a bound `X`: a pairwise almost disjoint family `U` contained in `X` extends to a
pairwise almost disjoint `M ⊆ X` that is maximal among such families. -/
private theorem exists_maximal_pairwiseAD (X U : Set (Set ℕ)) (hU : PairAD U) (hUX : U ⊆ X) :
    ∃ M : Set (Set ℕ), U ⊆ M ∧ M ⊆ X ∧ PairAD M ∧
      ∀ B : Set (Set ℕ), B ⊆ X → PairAD B → M ⊆ B → B = M := by
  have hH : ∀ c ⊆ {B : Set (Set ℕ) | B ⊆ X ∧ PairAD B ∧ U ⊆ B}, IsChain (· ⊆ ·) c →
      c.Nonempty → ∃ ub ∈ {B : Set (Set ℕ) | B ⊆ X ∧ PairAD B ∧ U ⊆ B}, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hchain hne
    obtain ⟨s0, hs0⟩ := hne
    obtain ⟨hs0X, hs0P, hs0U⟩ := hcS hs0
    refine ⟨⋃₀ c, ⟨?_, ?_, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    · intro x hx
      obtain ⟨s, hs, hxs⟩ := hx
      obtain ⟨h1, -, -⟩ := hcS hs
      exact h1 hxs
    · intro x hx y hy hxy
      obtain ⟨s, hs, hxs⟩ := hx
      obtain ⟨t, ht, hyt⟩ := hy
      obtain ⟨-, hsP, -⟩ := hcS hs
      obtain ⟨-, htP, -⟩ := hcS ht
      rcases hchain.total hs ht with hst | hst
      · exact htP x (hst hxs) y hyt hxy
      · exact hsP x hxs y (hst hyt) hxy
    · exact hs0U.trans (Set.subset_sUnion_of_mem hs0)
  obtain ⟨M, hUM, hmax⟩ := zorn_subset_nonempty _ hH U ⟨hUX, hU, subset_rfl⟩
  obtain ⟨hMX, hMP, -⟩ := hmax.1
  refine ⟨M, hUM, hMX, hMP, fun B hBX hBP hMB => ?_⟩
  have hBle : B ≤ M := hmax.2 ⟨hBX, hBP, hUM.trans hMB⟩ hMB
  exact Set.Subset.antisymm hBle hMB

/-- Transport of a mad family along an injection `e : ℕ → ℕ` whose range is the infinite set `p`: the images
of the members form a family inside `p` that is mad inside `p` (every infinite subset of `p` meets one of
its members infinitely), and has cardinality `𝔠`. -/
private theorem fiber_image_family {p : Set ℕ} {e : ℕ → ℕ} (he_inj : Function.Injective e)
    (he_mem : ∀ n, e n ∈ p) (he_surj : ∀ m ∈ p, ∃ n, e n = m) {M0 : Set (Set ℕ)}
    (hM0 : IsMADFamily M0) (hM0c : #M0 = Cardinal.continuum) :
    ∃ F : Set (Set ℕ), IsAlmostDisjointFamily F ∧ (∀ f ∈ F, f ⊆ p) ∧
      (∀ s ⊆ p, s.Infinite → ∃ f ∈ F, (s ∩ f).Infinite) ∧ #F = Cardinal.continuum := by
  refine ⟨(fun m : Set ℕ => e '' m) '' M0, ?_, ?_, ?_, ?_⟩
  · refine ⟨?_, ?_⟩
    · rintro _ ⟨m, hm, rfl⟩
      show e '' m ∈ infSubsets (Set.univ : Set ℕ)
      rw [mem_infSubsets_nat]
      exact ⟨Set.subset_univ _,
        Set.Infinite.image he_inj.injOn ((mem_infSubsets_nat _ _).1 (hM0.2.1.1 hm)).2⟩
    · rintro _ ⟨m, hm, rfl⟩ _ ⟨m', hm', rfl⟩ hne
      have hmm : m ≠ m' := fun h => hne (by rw [h])
      show (e '' m ∩ e '' m').Finite
      rw [← Set.image_inter he_inj]
      exact Set.Finite.image e (hM0.2.1.2 m hm m' hm' hmm)
  · rintro _ ⟨m, _, rfl⟩
    show e '' m ⊆ p
    rintro _ ⟨n, _, rfl⟩
    exact he_mem n
  · intro s hs hsinf
    have hrange : s ⊆ Set.range e := fun y hy => by
      obtain ⟨n, hn⟩ := he_surj y (hs hy)
      exact ⟨n, hn⟩
    have hpre : e '' (e ⁻¹' s) = s := by
      rw [Set.image_preimage_eq_inter_range]
      exact Set.inter_eq_left.2 hrange
    have hpreinf : (e ⁻¹' s).Infinite := by
      intro hfin
      apply hsinf
      rw [← hpre]
      exact hfin.image e
    obtain ⟨m, hm, hmi⟩ := mad_meets_infinite hM0 hpreinf
    refine ⟨e '' m, ⟨m, hm, rfl⟩, ?_⟩
    have hsub2 : e '' (e ⁻¹' s ∩ m) ⊆ s ∩ e '' m := by
      rintro _ ⟨n, ⟨hn1, hn2⟩, rfl⟩
      exact ⟨hn1, ⟨n, hn2, rfl⟩⟩
    exact Set.Infinite.mono hsub2 (Set.Infinite.image he_inj.injOn hmi)
  · have hinj : Set.InjOn (fun m : Set ℕ => e '' m) M0 := (Set.image_injective.2 he_inj).injOn
    rw [Cardinal.mk_image_eq_of_injOn _ _ hinj, hM0c]

/-- Every infinite `p ⊆ ℕ` carries a family of cardinality `𝔠`, inside `p`, that is mad inside `p`. -/
private theorem exists_fiber_family (p : Set ℕ) :
    ∃ F : Set (Set ℕ), p.Infinite → (IsAlmostDisjointFamily F ∧ (∀ f ∈ F, f ⊆ p) ∧
      (∀ s ⊆ p, s.Infinite → ∃ f ∈ F, (s ∩ f).Infinite) ∧ #F = Cardinal.continuum) := by
  by_cases hp : p.Infinite
  · obtain ⟨M0, hM0, hM0c⟩ := exists_mad_family_card_continuum
    have hpi : (Set.ofPred (fun n => n ∈ p)).Infinite := hp
    have hsurj : ∀ m ∈ p, ∃ n, Nat.nth (fun n => n ∈ p) n = m := by
      intro m hm
      have hmr : m ∈ Set.range (Nat.nth (fun n => n ∈ p)) := by
        rw [Nat.range_nth_of_infinite hpi]
        exact hm
      exact hmr
    obtain ⟨F, h1, h2, h3, h4⟩ := fiber_image_family (Nat.nth_strictMono hpi).injective
      (fun n => Nat.nth_mem_of_infinite hpi n) hsurj hM0 hM0c
    exact ⟨F, fun _ => ⟨h1, h2, h3, h4⟩⟩
  · exact ⟨∅, fun h => absurd h hp⟩

/-- Replacement of a nonempty almost disjoint family `P` of infinite sets by a mad family `T` of
cardinality `𝔠`, such that every set shattered by `P` is shattered by `T`. The members of `T` are the
members of mad families inside the members of `P`, extended to a mad family. -/
private theorem exists_mad_replacing {P : Set (Set ℕ)} (hP : IsAlmostDisjointFamily P)
    (hne : P.Nonempty) :
    ∃ T : Set (Set ℕ), IsMADFamily T ∧ #T = Cardinal.continuum ∧
      ∀ s : Set ℕ, Shatters P s → Shatters T s := by
  choose F hF using exists_fiber_family
  have hPinf : ∀ p ∈ P, p.Infinite := fun p hp => ((mem_infSubsets_nat _ _).1 (hP.1 hp)).2
  obtain ⟨p0, hp0⟩ := hne
  have hUpair : PairAD (⋃ p ∈ P, F p) := by
    intro x hx y hy hxy
    obtain ⟨p, hp, hxp⟩ := Set.mem_iUnion₂.1 hx
    obtain ⟨q, hq, hyq⟩ := Set.mem_iUnion₂.1 hy
    by_cases hpq : p = q
    · subst hpq
      exact (hF p (hPinf p hp)).1.2 x hxp y hyq hxy
    · have hpq' : (p ∩ q).Finite := hP.2 p hp q hq hpq
      have hxsub := (hF p (hPinf p hp)).2.1 x hxp
      have hysub := (hF q (hPinf q hq)).2.1 y hyq
      exact Set.Finite.subset hpq' (Set.inter_subset_inter hxsub hysub)
  have hUX : (⋃ p ∈ P, F p) ⊆ infSubsets (Set.univ : Set ℕ) := by
    intro f hf
    obtain ⟨p, hp, hfp⟩ := Set.mem_iUnion₂.1 hf
    exact (hF p (hPinf p hp)).1.1 hfp
  obtain ⟨T, hUT, hTX, hTP, hTmax⟩ :=
    exists_maximal_pairwiseAD (infSubsets (Set.univ : Set ℕ)) _ hUpair hUX
  have hF0sub : F p0 ⊆ T := fun f hf => hUT (Set.mem_iUnion₂.2 ⟨p0, hp0, hf⟩)
  have hTc : #T = Cardinal.continuum := by
    apply le_antisymm
    · exact le_trans (Cardinal.mk_le_mk_of_subset hTX) mk_infSubsets_le_continuum
    · rw [← (hF p0 (hPinf p0 hp0)).2.2.2]
      exact Cardinal.mk_le_mk_of_subset hF0sub
  have hTinf : T.Infinite := infinite_of_card_eq_continuum hTc
  refine ⟨T, ⟨hTinf, ⟨hTX, hTP⟩, fun A' hA' hsub => hTmax A' hA'.1 hA'.2 hsub⟩, hTc, ?_⟩
  intro s hs
  unfold Shatters at hs
  obtain ⟨p, hp, p', hp', hpp', hsp, hsp'⟩ := hs
  have hpp'fin : (p ∩ p').Finite := hP.2 p hp p' hp' hpp'
  obtain ⟨f, hf, hfs⟩ := (hF p (hPinf p hp)).2.2.1 (s ∩ p) (fun y (hy : y ∈ s ∩ p) => hy.2) hsp
  obtain ⟨f', hf', hfs'⟩ := (hF p' (hPinf p' hp')).2.2.1 (s ∩ p') (fun y (hy : y ∈ s ∩ p') => hy.2) hsp'
  have hfinf : f.Infinite := ((mem_infSubsets_nat _ _).1 ((hF p (hPinf p hp)).1.1 hf)).2
  have hne : f ≠ f' := by
    intro heq
    apply hfinf
    apply Set.Finite.subset hpp'fin
    intro y hy
    have hyp : y ∈ p := (hF p (hPinf p hp)).2.1 f hf hy
    have hyp' : y ∈ p' := (hF p' (hPinf p' hp')).2.1 f' hf' (by rw [← heq]; exact hy)
    exact ⟨hyp, hyp'⟩
  unfold Shatters
  exact ⟨f, hUT (Set.mem_iUnion₂.2 ⟨p, hp, hf⟩), f', hUT (Set.mem_iUnion₂.2 ⟨p', hp', hf'⟩), hne,
    Set.Infinite.mono (fun y (hy : y ∈ (s ∩ p) ∩ f) => (⟨hy.1.1, hy.2⟩ : y ∈ s ∩ f)) hfs,
    Set.Infinite.mono (fun y (hy : y ∈ (s ∩ p') ∩ f') => (⟨hy.1.1, hy.2⟩ : y ∈ s ∩ f')) hfs'⟩

/-- The image of an index set of size `κ` under any map into families of subsets of `ℕ` has cardinality at
most `κ`. The index type lives one universe up, so the comparison goes through lifts. -/
private theorem card_image_Iio_le (κ : Cardinal.{0}) (S : Set Ordinal.{0}) (hS : S ⊆ Set.Iio κ.ord)
    (F : Ordinal.{0} → Set (Set ℕ)) : #(F '' S) ≤ κ := by
  have h1 : Cardinal.lift.{1} #(F '' S) ≤ Cardinal.lift.{0} #S := Cardinal.mk_image_le_lift
  have h2 : #S ≤ #(Set.Iio κ.ord) := Cardinal.mk_le_mk_of_subset hS
  rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord] at h2
  have h4 : Cardinal.lift.{1} #(F '' S) ≤ Cardinal.lift.{1} κ := by
    calc Cardinal.lift.{1} #(F '' S) ≤ Cardinal.lift.{0} #S := h1
      _ ≤ Cardinal.lift.{0} (Cardinal.lift.{1} κ) := Cardinal.lift_le.2 h2
      _ = Cardinal.lift.{1} κ := Cardinal.lift_uzero _
  exact Cardinal.lift_le.1 h4

/-- The sets whose images under a strictly increasing `ψ` are transported: the preimages of the
infinite members of `A` (the family of preimages is almost disjoint when `A` is). -/
private def transportFamily (ψ : ℕ → ℕ) (A : Set (Set ℕ)) : Set (Set ℕ) :=
  (fun a : Set ℕ => ψ ⁻¹' a) '' {a | a ∈ A ∧ (ψ ⁻¹' a).Infinite}

/-- If the sets `A ξ` for `ξ < κ` (mad families) cannot be shattered on every subset of `z`, the family of
their transports along a bijection with `z` is a shattering family of size at most `κ` in `ℕ`, which is
impossible when `κ < 𝔥`. -/
private theorem false_of_shatter_cover (κ : Cardinal.{0}) (hκ : κ < shatteringNumber)
    (A : Ordinal.{0} → Set (Set ℕ))
    (hA : ∀ ξ < κ.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum)
    (z : Set ℕ) (hz : z.Infinite)
    (hQ : ∀ y : Set ℕ, y ⊆ z → y.Infinite → ∃ ξ < κ.ord, Shatters (A ξ) y) : False := by
  have hpi : (Set.ofPred (fun n => n ∈ z)).Infinite := hz
  obtain ⟨ψ, hψmono, hψrange⟩ : ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ Set.range ψ = z :=
    ⟨Nat.nth (fun n => n ∈ z), Nat.nth_strictMono hpi, by
      rw [Nat.range_nth_of_infinite hpi]; exact Set.ext fun _ => Iff.rfl⟩
  have hψinj : Function.Injective ψ := hψmono.injective
  have hψmem : ∀ n, ψ n ∈ z := fun n => by
    rw [← hψrange]
    exact Set.mem_range_self n
  have hPAD : ∀ ξ < κ.ord, IsAlmostDisjointFamily (transportFamily ψ (A ξ)) := by
    intro ξ hξ
    refine ⟨?_, ?_⟩
    · rintro _ ⟨a, ⟨-, ha⟩, rfl⟩
      show ψ ⁻¹' a ∈ infSubsets (Set.univ : Set ℕ)
      exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, ha⟩
    · rintro _ ⟨a, ⟨ha, -⟩, rfl⟩ _ ⟨a', ⟨ha', -⟩, rfl⟩ hne
      have haa : a ≠ a' := fun h => hne (by rw [h])
      have hfin : (a ∩ a').Finite := (hA ξ hξ).1.2.1.2 a ha a' ha' haa
      show (ψ ⁻¹' a ∩ ψ ⁻¹' a').Finite
      rw [← Set.preimage_inter]
      exact Set.Finite.preimage hψinj.injOn hfin
  have hpre : ∀ s a : Set ℕ, ψ '' (s ∩ ψ ⁻¹' a) = ψ '' s ∩ a := by
    intro s a
    ext y
    constructor
    · rintro ⟨n, ⟨hn, hna⟩, rfl⟩
      exact ⟨⟨n, hn, rfl⟩, hna⟩
    · rintro ⟨⟨n, hn, rfl⟩, hya⟩
      exact ⟨n, ⟨hn, hya⟩, rfl⟩
  have hinfpre : ∀ s a : Set ℕ, (ψ '' s ∩ a).Infinite → (s ∩ ψ ⁻¹' a).Infinite := by
    intro s a h hfin
    apply h
    rw [← hpre s a]
    exact hfin.image ψ
  have htrans : ∀ (ξ : Ordinal.{0}) (s : Set ℕ), ξ < κ.ord → Shatters (A ξ) (ψ '' s) →
      Shatters (transportFamily ψ (A ξ)) s := by
    intro ξ s hξ hsh
    unfold Shatters at hsh
    obtain ⟨a, ha, a', ha', haa', hi, hi'⟩ := hsh
    have hfin : (a ∩ a').Finite := (hA ξ hξ).1.2.1.2 a ha a' ha' haa'
    unfold Shatters transportFamily
    refine ⟨ψ ⁻¹' a, ⟨a, ⟨ha, ?_⟩, rfl⟩, ψ ⁻¹' a', ⟨a', ⟨ha', ?_⟩, rfl⟩, ?_,
      hinfpre s a hi, hinfpre s a' hi'⟩
    · exact Set.Infinite.mono (fun y (hy : y ∈ s ∩ ψ ⁻¹' a) => hy.2) (hinfpre s a hi)
    · exact Set.Infinite.mono (fun y (hy : y ∈ s ∩ ψ ⁻¹' a') => hy.2) (hinfpre s a' hi')
    · intro heq
      have hsame : ψ '' s ∩ a = ψ '' s ∩ a' := by
        rw [← hpre s a, ← hpre s a', heq]
      apply hi
      apply Set.Finite.subset hfin
      intro y hy
      refine ⟨hy.2, ?_⟩
      have hy' : y ∈ ψ '' s ∩ a' := by
        rw [← hsame]
        exact hy
      exact hy'.2
  have hK : ∀ ξ : Ordinal.{0}, ∃ T : Set (Set ℕ), ξ < κ.ord →
      (transportFamily ψ (A ξ)).Nonempty →
      (IsMADFamily T ∧ #T = Cardinal.continuum ∧
        ∀ s : Set ℕ, Shatters (transportFamily ψ (A ξ)) s → Shatters T s) := by
    intro ξ
    by_cases h : ξ < κ.ord ∧ (transportFamily ψ (A ξ)).Nonempty
    · obtain ⟨T, hT⟩ := exists_mad_replacing (hPAD ξ h.1) h.2
      exact ⟨T, fun _ _ => hT⟩
    · exact ⟨∅, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose Tf hTf using hK
  have hshat : IsShatteringFamily
      (Tf '' {ξ : Ordinal.{0} | ξ < κ.ord ∧ (transportFamily ψ (A ξ)).Nonempty}) := by
    refine ⟨?_, ?_⟩
    · rintro T ⟨ξ, ⟨hξ, hne⟩, rfl⟩
      exact ⟨(hTf ξ hξ hne).1, (hTf ξ hξ hne).2.1⟩
    · intro x hx
      have hxi : x.Infinite := ((mem_infSubsets_nat _ _).1 hx).2
      have hyi : (ψ '' x).Infinite := Set.Infinite.image hψinj.injOn hxi
      have hyz : ψ '' x ⊆ z := by
        rintro _ ⟨n, -, rfl⟩
        exact hψmem n
      obtain ⟨ξ, hξ, hsh⟩ := hQ (ψ '' x) hyz hyi
      have hsh' := htrans ξ x hξ hsh
      have hne : (transportFamily ψ (A ξ)).Nonempty := by
        unfold Shatters at hsh'
        obtain ⟨p, hp, -⟩ := hsh'
        exact ⟨p, hp⟩
      exact ⟨Tf ξ, ⟨ξ, ⟨hξ, hne⟩, rfl⟩, (hTf ξ hξ hne).2.2 x (htrans ξ x hξ hsh)⟩
  have hHcard := card_image_Iio_le κ
    {ξ : Ordinal.{0} | ξ < κ.ord ∧ (transportFamily ψ (A ξ)).Nonempty}
    (fun ξ hξ => hξ.1) Tf
  exact lt_irrefl κ (lt_of_lt_of_le hκ (le_trans (shatteringNumber_le_of_witness hshat) hHcard))

/-- A good set: an infinite subset of `ℕ` such that for every index `ξ < κ.ord` some member of `A ξ`
almost contains it. -/
private def IsGoodSet (κ : Cardinal.{0}) (A : Ordinal.{0} → Set (Set ℕ)) (y : Set ℕ) : Prop :=
  y ∈ infSubsets (Set.univ : Set ℕ) ∧ ∀ ξ < κ.ord, ∃ a ∈ A ξ, AlmostSubset y a

/-- Every infinite set has an infinite subset that is good. -/
private theorem exists_good_subset (κ : Cardinal.{0}) (hκ : κ < shatteringNumber)
    (A : Ordinal.{0} → Set (Set ℕ))
    (hA : ∀ ξ < κ.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum)
    (z : Set ℕ) (hz : z.Infinite) : ∃ y, y ⊆ z ∧ IsGoodSet κ A y := by
  by_contra hno
  refine false_of_shatter_cover κ hκ A hA z hz (fun y hyz hyi => ?_)
  have hyi' : y ∈ infSubsets (Set.univ : Set ℕ) := (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hyi⟩
  have hex : ∃ ξ < κ.ord, ¬ ∃ a ∈ A ξ, AlmostSubset y a := by
    by_contra hc
    refine hno ⟨y, hyz, hyi', fun ξ hξ => ?_⟩
    by_contra hc2
    exact hc ⟨ξ, hξ, hc2⟩
  obtain ⟨ξ, hξ, hnex⟩ := hex
  refine ⟨ξ, hξ, ?_⟩
  by_contra hns
  exact hnex ((not_shatters_iff_exists_almostSubset (hA ξ hξ).1 hyi').1 hns)

/-- Halbeisen 9.16. Suppose `κ < 𝔥` and, for each ordinal `ξ` below `κ.ord`, `A ξ` is a mad family of
cardinality `𝔠`. Then some mad family of cardinality `𝔠` refines every `A ξ`. -/
theorem exists_mad_refining_of_lt_shatteringNumber
    (κ : Cardinal.{0}) (hκ : κ < shatteringNumber)
    (A : Ordinal.{0} → Set (Set ℕ))
    (hA : ∀ ξ < κ.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum) :
    ∃ A' : Set (Set ℕ), IsMADFamily A' ∧ #A' = Cardinal.continuum ∧
      ∀ ξ < κ.ord, Refines A' (A ξ) := by
  have hgood : ∀ z : Set ℕ, ∃ y : Set ℕ, z.Infinite → (y ⊆ z ∧ IsGoodSet κ A y) := by
    intro z
    by_cases hz : z.Infinite
    · obtain ⟨y, hy, hg⟩ := exists_good_subset κ hκ A hA z hz
      exact ⟨y, fun _ => ⟨hy, hg⟩⟩
    · exact ⟨∅, fun h => absurd h hz⟩
  choose g hg using hgood
  obtain ⟨M0, hM0, hM0c⟩ := exists_mad_family_card_continuum
  have hM0inf : ∀ z ∈ M0, z.Infinite := fun z hz => ((mem_infSubsets_nat _ _).1 (hM0.2.1.1 hz)).2
  have hUpair : PairAD (g '' M0) := by
    rintro _ ⟨z, hz, rfl⟩ _ ⟨z', hz', rfl⟩ hne
    have hzz : z ≠ z' := fun h => hne (by rw [h])
    obtain ⟨h1, -⟩ := hg z (hM0inf z hz)
    obtain ⟨h2, -⟩ := hg z' (hM0inf z' hz')
    have hfin : (z ∩ z').Finite := hM0.2.1.2 z hz z' hz' hzz
    show (g z ∩ g z').Finite
    exact Set.Finite.subset hfin (Set.inter_subset_inter h1 h2)
  have hUX : g '' M0 ⊆ {y | IsGoodSet κ A y} := by
    rintro _ ⟨z, hz, rfl⟩
    exact (hg z (hM0inf z hz)).2
  have hinjg : Set.InjOn g M0 := by
    intro z hz z' hz' hgz
    by_contra hne
    have hfin : (z ∩ z').Finite := hM0.2.1.2 z hz z' hz' hne
    obtain ⟨h1, hG⟩ := hg z (hM0inf z hz)
    obtain ⟨h2, -⟩ := hg z' (hM0inf z' hz')
    have hgi : (g z).Infinite := ((mem_infSubsets_nat _ _).1 hG.1).2
    apply hgi
    apply hfin.subset
    intro x hx
    refine ⟨h1 hx, ?_⟩
    have hx' : x ∈ g z' := by
      rw [← hgz]
      exact hx
    exact h2 hx'
  have hcard : #(g '' M0) = Cardinal.continuum := by
    rw [Cardinal.mk_image_eq_of_injOn _ _ hinjg, hM0c]
  obtain ⟨M, hUM, hMX, hMpair, hMmax⟩ :=
    exists_maximal_pairwiseAD {y | IsGoodSet κ A y} (g '' M0) hUpair hUX
  have hUinf : (g '' M0).Infinite := infinite_of_card_eq_continuum hcard
  have hMinf : M.Infinite := Set.Infinite.mono hUM hUinf
  have hMsub : M ⊆ infSubsets (Set.univ : Set ℕ) := fun y hy => (show IsGoodSet κ A y from hMX hy).1
  have hmaxAll : ∀ B : Set (Set ℕ), IsAlmostDisjointFamily B → M ⊆ B → B = M := by
    intro B hB hMB
    refine Set.Subset.antisymm ?_ hMB
    intro y hyB
    by_contra hyM
    have hyinf : y.Infinite := ((mem_infSubsets_nat _ _).1 (hB.1 hyB)).2
    obtain ⟨y', hy'y, hy'G⟩ := exists_good_subset κ hκ A hA y hyinf
    have hY' : insert y' M ⊆ {y | IsGoodSet κ A y} := Set.insert_subset_iff.2 ⟨hy'G, hMX⟩
    have hPair' : PairAD (insert y' M) := by
      intro a ha b hb hab
      rcases Set.mem_insert_iff.1 ha with ha' | ha <;> rcases Set.mem_insert_iff.1 hb with hb' | hb
      · exact absurd (ha'.trans hb'.symm) hab
      · rw [ha']
        have hbne : b ≠ y := fun h => hyM (by rw [← h]; exact hb)
        exact Set.Finite.subset (hB.2 b (hMB hb) y hyB hbne) (fun t ht => ⟨ht.2, hy'y ht.1⟩)
      · rw [hb']
        have hane : a ≠ y := fun h => hyM (by rw [← h]; exact ha)
        show (a ∩ y').Finite
        rw [Set.inter_comm]
        exact Set.Finite.subset (hB.2 a (hMB ha) y hyB hane) (fun t ht => ⟨ht.2, hy'y ht.1⟩)
      · exact hMpair a ha b hb hab
    have hMle : insert y' M = M := hMmax (insert y' M) hY' hPair' (Set.subset_insert _ _)
    have hy'M : y' ∈ M := by
      have hmem : y' ∈ insert y' M := Set.mem_insert _ _
      rw [hMle] at hmem
      exact hmem
    have hyne : y' ≠ y := fun h => hyM (by rw [← h]; exact hy'M)
    obtain ⟨hy'mem, -⟩ := hy'G
    have hy'inf : y'.Infinite := ((mem_infSubsets_nat _ _).1 hy'mem).2
    apply hy'inf
    have hfin : (y' ∩ y).Finite := hB.2 y' (hMB hy'M) y hyB hyne
    rw [← Set.inter_eq_left.2 hy'y]
    exact hfin
  have hMad : IsMADFamily M := ⟨hMinf, ⟨hMsub, hMpair⟩, hmaxAll⟩
  have hMc : #M = Cardinal.continuum := by
    apply le_antisymm
    · exact le_trans (Cardinal.mk_le_mk_of_subset hMsub) mk_infSubsets_le_continuum
    · rw [← hcard]
      exact Cardinal.mk_le_mk_of_subset hUM
  refine ⟨M, hMad, hMc, fun ξ hξ y hy => ?_⟩
  obtain ⟨-, hG⟩ : IsGoodSet κ A y := hMX hy
  exact hG ξ hξ

end Halbeisen

end I9_16

section I9_17

/-!
## Halbeisen 9.17: refining a shattering family of size 𝔥

The item says that a shattering family indexed by the ordinals below the shattering number `𝔥`, whose
members are `𝔥` many, can be replaced by a refining shattering family indexed the same way, in which each
new mad family refines the corresponding old one. The indexed family is written as a map `A` from ordinals to
sets of subsets of `ℕ`, and the family `{A ξ : ξ < 𝔥}` is the image of `Set.Iio 𝔥.ord`. The hypotheses are
that this image is a shattering family (`IsShatteringFamily`) and that it has cardinality `𝔥`. The conclusion
is an indexed refining shattering family `A'` (`IsRefiningShatteringFamily`) with `A' ξ` refining `A ξ` for
every `ξ < 𝔥`. The glossary notion `Refines` is defined for arbitrary families, so the conclusion restores, for
both families at each index, that they are mad families of cardinality `𝔠` (as the book's use of refinement
requires); for the old families this is also given by the hypothesis.

The proof is by transfinite recursion along `𝔥`. At each index `η` the new family is a mad family of
cardinality `𝔠` refining the old family at `η` and all earlier new families, obtained from the imported
result Halbeisen 9.16 applied to the earlier new families together with the old family at `η`; that
application is licensed because the shattering number is infinite and the index is below it. The shattering
property of the new family is then read off the old one: a set shattered by an old member is shattered by
the new member refining it, since a mad family refining a mad family shatters every set that the latter
shatters.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- The infinite members of a mad family. -/
private lemma mem_infinite_of_mad {A : Set (Set ℕ)} (hA : IsMADFamily A) {b : Set ℕ} (hb : b ∈ A) :
    b.Infinite :=
  (hA.2.1.1 hb).2.1

/-- Distinct members of a mad family meet in finite sets. -/
private lemma inter_finite_of_mad {A : Set (Set ℕ)} (hA : IsMADFamily A) {a b : Set ℕ} (ha : a ∈ A)
    (hb : b ∈ A) (hne : a ≠ b) : (a ∩ b).Finite :=
  hA.2.1.2 a ha b hb hne

/-- Two members of a mad family whose intersection is infinite are equal. -/
private lemma eq_of_inter_infinite {A : Set (Set ℕ)} (hA : IsMADFamily A) {a b : Set ℕ} (ha : a ∈ A)
    (hb : b ∈ A) (h : (a ∩ b).Infinite) : a = b := by
  by_contra hne
  exact h (inter_finite_of_mad hA ha hb hne)

/-- If `x ∩ a` is infinite and `x \ b` is finite, then `a ∩ b` is infinite. -/
private lemma inter_infinite_of_almost_I9_17 {x a b : Set ℕ} (hxa : (x ∩ a).Infinite)
    (hxb : AlmostSubset x b) : (a ∩ b).Infinite := by
  intro hab
  refine hxa (Set.Finite.subset (Set.Finite.union hxb hab) ?_)
  intro z hz
  by_cases hzb : z ∈ b
  · exact Or.inr ⟨hz.2, hzb⟩
  · exact Or.inl ⟨hz.1, hzb⟩

/-- Every infinite set meets some member of a mad family in an infinite set. -/
private lemma exists_inter_infinite_mem {A : Set (Set ℕ)} (hA : IsMADFamily A) {y : Set ℕ}
    (hy : y.Infinite) : ∃ b ∈ A, (b ∩ y).Infinite := by
  by_contra hcon
  have hcon' : ∀ b ∈ A, (b ∩ y).Finite := fun b hb =>
    Set.not_infinite.mp (fun h => hcon ⟨b, hb, h⟩)
  have hyinf : y ∈ infSubsets (Set.univ : Set ℕ) := ⟨Set.subset_univ y, hy, Set.to_countable y⟩
  have hAD : IsAlmostDisjointFamily (insert y A) := by
    constructor
    · intro z hz
      rcases Set.mem_insert_iff.mp hz with hz' | hz'
      · rw [hz']
        exact hyinf
      · exact hA.2.1.1 hz'
    · intro z hz w hw hzw
      rcases Set.mem_insert_iff.mp hz with hz' | hz' <;>
        rcases Set.mem_insert_iff.mp hw with hw' | hw'
      · exact absurd (hz'.trans hw'.symm) hzw
      · show (z ∩ w).Finite
        rw [hz', Set.inter_comm]
        exact hcon' w hw'
      · show (z ∩ w).Finite
        rw [hw']
        exact hcon' z hz'
      · exact hA.2.1.2 z hz' w hw' hzw
  have heq := hA.2.2 (insert y A) hAD (Set.subset_insert y A)
  have hmem : y ∈ insert y A := Set.mem_insert y A
  rw [heq] at hmem
  exact hcon ⟨y, hmem, by rw [Set.inter_self]; exact hy⟩

/-- Let `A'` be a mad family refining `A`, and let `c ∈ A` with `x ∩ c` infinite. Then some member `b` of
`A'` has `x ∩ b` infinite and is almost contained in `c`. -/
private lemma exists_refine_inter {A' A : Set (Set ℕ)} (hA' : IsMADFamily A') (hA : IsMADFamily A)
    (hr : Refines A' A) {x c : Set ℕ} (hc : c ∈ A) (hxc : (x ∩ c).Infinite) :
    ∃ b ∈ A', (x ∩ b).Infinite ∧ AlmostSubset b c := by
  obtain ⟨b, hb, hby⟩ := exists_inter_infinite_mem hA' hxc
  obtain ⟨a0, ha0, hba0⟩ := hr b hb
  have hac : a0 = c := by
    by_contra hne
    have hsub : b ∩ (x ∩ c) ⊆ (b \ a0) ∪ (a0 ∩ c) := by
      intro z hz
      by_cases hza : z ∈ a0
      · exact Or.inr ⟨hza, hz.2.2⟩
      · exact Or.inl ⟨hz.1, hza⟩
    exact hby (Set.Finite.subset (Set.Finite.union hba0 (inter_finite_of_mad hA ha0 hc hne)) hsub)
  rw [hac] at hba0
  refine ⟨b, hb, ?_, hba0⟩
  have hsub : b ∩ (x ∩ c) ⊆ x ∩ b := fun z hz => ⟨hz.2.1, hz.1⟩
  exact Set.Infinite.mono hsub hby

/-- A mad family refining a mad family `A` shatters every set that `A` shatters. -/
private lemma shatters_of_refines {A' A : Set (Set ℕ)} (hA' : IsMADFamily A') (hA : IsMADFamily A)
    (hr : Refines A' A) {x : Set ℕ} (hs : Shatters A x) : Shatters A' x := by
  obtain ⟨a, ha, a', ha', hne, hxa, hxa'⟩ := hs
  obtain ⟨b, hb, hxb, hba⟩ := exists_refine_inter hA' hA hr ha hxa
  obtain ⟨b', hb', hxb', hba'⟩ := exists_refine_inter hA' hA hr ha' hxa'
  have hbb : b ≠ b' := by
    intro heq
    subst heq
    refine mem_infinite_of_mad hA' hb (Set.Finite.subset
      (Set.Finite.union (Set.Finite.union hba hba') (inter_finite_of_mad hA ha ha' hne)) ?_)
    intro z hz
    by_cases za : z ∈ a
    · by_cases za' : z ∈ a'
      · exact Or.inr ⟨za, za'⟩
      · exact Or.inl (Or.inr ⟨hz, za'⟩)
    · exact Or.inl (Or.inl ⟨hz, za⟩)
  exact ⟨b, hb, b', hb', hbb, hxb, hxb'⟩

/-- A shattering family is infinite. For a finite family of mad families one builds, by induction on the
family, an infinite set almost contained in some member of each member of the family; no member of the
family then shatters it. -/
private lemma isShatteringFamily_infinite {H : Set (Set (Set ℕ))} (hH : IsShatteringFamily H) :
    H.Infinite := by
  intro hfin
  have key : ∀ F : Set (Set (Set ℕ)), F.Finite → F ⊆ H →
      ∃ x : Set ℕ, x.Infinite ∧ ∀ B ∈ F, ∃ b ∈ B, AlmostSubset x b := by
    intro F hF
    induction F, hF using Set.Finite.induction_on with
    | empty =>
      intro _
      exact ⟨Set.univ, Set.infinite_univ, fun B hB => by simp at hB⟩
    | @insert B F hBF hFf ih =>
      intro hsub
      obtain ⟨x, hx, hxF⟩ := ih ((Set.subset_insert B F).trans hsub)
      have hBH : B ∈ H := hsub (Set.mem_insert B F)
      obtain ⟨b, hb, hbx⟩ := exists_inter_infinite_mem (hH.1 B hBH).1 hx
      refine ⟨b ∩ x, hbx, ?_⟩
      intro B' hB'
      rcases Set.mem_insert_iff.mp hB' with rfl | hB''
      · refine ⟨b, hb, ?_⟩
        exact Set.Finite.subset Set.finite_empty (fun z hz => absurd hz.1.1 hz.2)
      · obtain ⟨c, hc, hcs⟩ := hxF B' hB''
        exact ⟨c, hc, Set.Finite.subset hcs (fun z hz => ⟨hz.1.2, hz.2⟩)⟩
  obtain ⟨x, hx, hxH⟩ := key H hfin Subset.rfl
  have hxi : x ∈ infSubsets (Set.univ : Set ℕ) := ⟨Set.subset_univ x, hx, Set.to_countable x⟩
  obtain ⟨A, hA, a, ha, a', ha', hne, hxa, hxa'⟩ := hH.2 x hxi
  obtain ⟨b, hb, hxb⟩ := hxH A hA
  have h1 : a = b := eq_of_inter_infinite (hH.1 A hA).1 ha hb (inter_infinite_of_almost_I9_17 hxa hxb)
  have h2 : a' = b := eq_of_inter_infinite (hH.1 A hA).1 ha' hb (inter_infinite_of_almost_I9_17 hxa' hxb)
  exact hne (h1.trans h2.symm)

/-- The predicate that the recursion at `η` picks a witness for: a mad family of cardinality `𝔠`
refining the old family at `η` and each earlier new family. -/
private def SeqPred (A : Ordinal.{0} → Set (Set ℕ)) (η : Ordinal.{0})
    (F : (ξ : Ordinal.{0}) → ξ < η → Set (Set ℕ)) (M : Set (Set ℕ)) : Prop :=
  IsMADFamily M ∧ #M = Cardinal.continuum ∧ Refines M (A η) ∧ ∀ ξ (hξ : ξ < η), Refines M (F ξ hξ)

/-- The new family, defined by well-founded recursion, choosing a witness of `SeqPred` at each index. -/
private noncomputable def refiningSeq (A : Ordinal.{0} → Set (Set ℕ)) (η : Ordinal.{0}) : Set (Set ℕ) :=
  WellFounded.fix (wellFounded_lt (α := Ordinal.{0}))
    (fun η ih => Classical.epsilon (SeqPred A η ih)) η

private lemma refiningSeq_eq (A : Ordinal.{0} → Set (Set ℕ)) (η : Ordinal.{0}) :
    refiningSeq A η = Classical.epsilon (SeqPred A η (fun ξ _ => refiningSeq A ξ)) := by
  unfold refiningSeq
  rw [WellFounded.fix_eq]

/-- The recursion produces, at every index below `𝔥`, the required mad family. -/
private lemma refiningSeq_spec {A : Ordinal.{0} → Set (Set ℕ)}
    (hA : IsShatteringFamily (A '' Set.Iio shatteringNumber.ord))
    (hcard : #(A '' Set.Iio shatteringNumber.ord) = shatteringNumber) (η : Ordinal.{0}) :
    η < shatteringNumber.ord → IsMADFamily (refiningSeq A η) ∧
      #(refiningSeq A η) = Cardinal.continuum ∧ Refines (refiningSeq A η) (A η) ∧
      ∀ ξ < η, Refines (refiningSeq A η) (refiningSeq A ξ) := by
  have hinf : ℵ₀ ≤ shatteringNumber := by
    have h1 := Cardinal.infinite_iff.mp (Set.infinite_coe_iff.mpr (isShatteringFamily_infinite hA))
    rw [← hcard]
    exact h1
  induction η using WellFoundedLT.induction with
  | ind η ih =>
    intro hη
    have hAη := hA.1 (A η) ⟨η, Set.mem_Iio.mpr hη, rfl⟩
    have hex : ∃ M, SeqPred A η (fun ξ _ => refiningSeq A ξ) M := by
      let κ : Cardinal.{0} := (η + 1).card
      have hκ : κ < shatteringNumber := by
        have hκeq : κ = η.card + 1 := Ordinal.card_add_one η
        rw [hκeq]
        exact Cardinal.add_one_lt_of_lt hinf (Cardinal.lt_ord.mp hη)
      have he : #(Set.Iio κ.ord) = #(Set.Iio (η + 1)) := by
        rw [Ordinal.cardinalMk_Iio, Ordinal.cardinalMk_Iio, Cardinal.card_ord]
      obtain ⟨e⟩ := Cardinal.eq.mp he
      let B : Ordinal.{0} → Set (Set ℕ) := fun ζ =>
        if h : ζ < κ.ord then
          (if (e ⟨ζ, h⟩).1 < η then refiningSeq A (e ⟨ζ, h⟩).1 else A η)
        else A η
      have hB : ∀ ζ < κ.ord, IsMADFamily (B ζ) ∧ #(B ζ) = Cardinal.continuum := by
        intro ζ hζ
        have hBζ : B ζ = if (e ⟨ζ, hζ⟩).1 < η then refiningSeq A (e ⟨ζ, hζ⟩).1 else A η := by
          dsimp only [B]
          simp only [hζ, ↓reduceDIte]
        rw [hBζ]
        by_cases hp : (e ⟨ζ, hζ⟩).1 < η
        · simp only [hp, ↓reduceIte]
          have h := ih _ hp (hp.trans hη)
          exact ⟨h.1, h.2.1⟩
        · simp only [hp, ↓reduceIte]
          exact hAη
      obtain ⟨M, hM, hMc, hMr⟩ := exists_mad_refining_of_lt_shatteringNumber κ hκ B hB
      have hsurj : ∀ p : Ordinal.{0}, p < η + 1 → ∃ ζ, ∃ hζ : ζ < κ.ord, (e ⟨ζ, hζ⟩).1 = p := by
        intro p hp
        refine ⟨(e.symm ⟨p, hp⟩).1, (e.symm ⟨p, hp⟩).2, ?_⟩
        exact congrArg Subtype.val (e.apply_symm_apply ⟨p, hp⟩)
      refine ⟨M, hM, hMc, ?_, ?_⟩
      · obtain ⟨ζ, hζ, hpz⟩ := hsurj η (lt_add_one η)
        have hBζ : B ζ = A η := by
          dsimp only [B]
          simp only [hζ, ↓reduceDIte]
          simp [hpz]
        have h := hMr ζ hζ
        rw [hBζ] at h
        exact h
      · intro ξ hξ
        obtain ⟨ζ, hζ, hpz⟩ := hsurj ξ (hξ.trans (lt_add_one η))
        have hBζ : B ζ = refiningSeq A ξ := by
          dsimp only [B]
          simp only [hζ, ↓reduceDIte]
          simp [hpz, hξ]
        have h := hMr ζ hζ
        rw [hBζ] at h
        exact h
    have hsp := Classical.epsilon_spec hex
    rw [refiningSeq_eq A η]
    unfold SeqPred at hsp
    exact ⟨hsp.1, hsp.2.1, hsp.2.2.1, hsp.2.2.2⟩

/-- Halbeisen 9.17. Let `A` be a family of families of subsets of `ℕ`, indexed by the ordinals below the
shattering number `𝔥`, whose image is a shattering family of cardinality `𝔥`. Under these assumptions,
an indexed refining shattering family `A'` with the same index range exists, in which each `A' ξ` refines
the corresponding `A ξ` for every index `ξ < 𝔥`; the old and new families are mad of cardinality `𝔠`. -/
theorem exists_refining_shattering_family_refining (A : Ordinal.{0} → Set (Set ℕ))
    (hA : IsShatteringFamily (A '' Set.Iio shatteringNumber.ord))
    (hcard : #(A '' Set.Iio shatteringNumber.ord) = shatteringNumber) :
    ∃ A' : Ordinal.{0} → Set (Set ℕ), IsRefiningShatteringFamily shatteringNumber A' ∧
      ∀ ξ < shatteringNumber.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum ∧
        Refines (A' ξ) (A ξ) := by
  have hspec := refiningSeq_spec hA hcard
  refine ⟨refiningSeq A, ?_, ?_⟩
  · unfold IsRefiningShatteringFamily
    refine ⟨fun ξ hξ => ⟨(hspec ξ hξ).1, (hspec ξ hξ).2.1⟩, ?_, ?_⟩
    · intro x hx
      obtain ⟨_, ⟨ξ0, hξ0, rfl⟩, hs⟩ := hA.2 x hx
      have hξ0' : ξ0 < shatteringNumber.ord := Set.mem_Iio.mp hξ0
      exact ⟨ξ0, hξ0', shatters_of_refines (hspec ξ0 hξ0').1 (hA.1 _ ⟨ξ0, hξ0, rfl⟩).1
        (hspec ξ0 hξ0').2.2.1 hs⟩
    · intro ξ _ ξ' hξ' hlt
      exact (hspec ξ' hξ').2.2.2 ξ hlt
  · intro ξ hξ
    exact ⟨(hA.1 _ ⟨ξ, Set.mem_Iio.mpr hξ, rfl⟩).1, (hA.1 _ ⟨ξ, Set.mem_Iio.mpr hξ, rfl⟩).2,
      (hspec ξ hξ).2.2.1⟩

end Halbeisen

end I9_17

section I9_18

/-!
## Halbeisen 9.18: the pseudo-intersection number is at most the shattering number

The item is a single inequality between two cardinal characteristics of the glossary: the pseudo-intersection
number `𝔭` (`pseudoIntersectionNumber`) and the shattering number `𝔥` (`shatteringNumber`). Both are least
cardinalities of families of the kinds named in the glossary, so the statement is the bare comparison of the two
glossary definitions and needs no hypotheses.

The proof works from a shattering family `H` of cardinality `𝔥`, which exists by the shattering-family lemma
of this chapter's supplement. Assuming `𝔥 < 𝔭`, a maximal partial choice of one member from each `A ∈ H` with
the sfip is built by Zorn's lemma. Maximality forces a choice for every `A ∈ H`, and the resulting family has
no pseudo-intersection because `H` shatters every infinite set. Its cardinality is at most `𝔥`, which gives
`𝔭 ≤ 𝔥`, a contradiction. No part of the item is deferred.
-/

namespace Halbeisen

open scoped Cardinal

/-- A partial choice: a set `R` of pairs `(A, x)` with `A ∈ H` and `x ∈ A`, at most one value for each
`A`, and whose values have the sfip. -/
private def ChoiceOK (H : Set (Set (Set ℕ))) (R : Set (Set (Set ℕ) × Set ℕ)) : Prop :=
  (∀ p ∈ R, p.1 ∈ H ∧ p.2 ∈ p.1) ∧
    (∀ p ∈ R, ∀ q ∈ R, p.1 = q.1 → p.2 = q.2) ∧
    HasSFIP (Prod.snd '' R)

private lemma card_snd_le {H : Set (Set (Set ℕ))} {R : Set (Set (Set ℕ) × Set ℕ)}
    (hR : ∀ p ∈ R, p.1 ∈ H) (hfun : ∀ p ∈ R, ∀ q ∈ R, p.1 = q.1 → p.2 = q.2) :
    #(Prod.snd '' R) ≤ #H := by
  have hinj : Set.InjOn Prod.fst R := fun p hp q hq hpq => Prod.ext hpq (hfun p hp q hq hpq)
  calc #(Prod.snd '' R) ≤ #R := Cardinal.mk_image_le
    _ = #(Prod.fst '' R) := (Cardinal.mk_image_eq_of_injOn _ _ hinj).symm
    _ ≤ #H := Cardinal.mk_le_mk_of_subset (by rintro _ ⟨p, hp, rfl⟩; exact hR p hp)

private lemma exists_pi_of_card_lt {F : Set (Set ℕ)} (hs : HasSFIP F)
    (hc : #F < pseudoIntersectionNumber) : HasPseudoIntersection F := by
  by_contra hnp
  exact (not_le.2 hc) (pseudoIntersectionNumber_le_of_witness hs.subset_infSubsets hs hnp)

private lemma mad_meets {A : Set (Set ℕ)} (hA : IsMADFamily A) {y : Set ℕ} (hy : y.Infinite) :
    ∃ a ∈ A, (a ∩ y).Infinite := by
  by_contra hno
  push Not at hno
  have hyA : y ∉ A := by
    intro hyA
    exact hy (by simpa using hno y hyA)
  have hAD : IsAlmostDisjointFamily (insert y A) := by
    refine ⟨?_, ?_⟩
    · intro z hz
      rcases hz with rfl | hz
      · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hy⟩
      · exact hA.2.1.1 hz
    · intro z hz w hw hzw
      rcases hz with rfl | hz <;> rcases hw with rfl | hw
      · exact absurd rfl hzw
      · show (z ∩ w).Finite
        rw [Set.inter_comm]
        exact hno w hw
      · exact hno z hz
      · exact hA.2.1.2 z hz w hw hzw
  have heq := hA.2.2 (insert y A) hAD (Set.subset_insert _ _)
  have hmem : y ∈ insert y A := Set.mem_insert y A
  rw [heq] at hmem
  exact hyA hmem

private lemma inter_infinite_of_almost_I9_18 {y x a : Set ℕ} (h : (y ∩ a).Infinite) (hyx : (y \ x).Finite) :
    (a ∩ x).Infinite := by
  refine Set.Infinite.mono ?_ (h.sdiff hyx)
  rintro z hz
  refine ⟨hz.1.2, ?_⟩
  by_contra hzx
  exact hz.2 ⟨hz.1.1, hzx⟩

private lemma hasSFIP_insert {F : Set (Set ℕ)} {y a : Set ℕ} (hyF : ∀ x ∈ F, AlmostSubset y x)
    (hay : (a ∩ y).Infinite) : HasSFIP (insert a F) := by
  classical
  intro G hG
  have hG'F : ∀ x ∈ G.filter (fun x => x ≠ a), x ∈ F := by
    intro x hx
    rw [Finset.mem_filter] at hx
    rcases Set.mem_insert_iff.1 (hG (Finset.mem_coe.2 hx.1)) with h | h
    · exact absurd h hx.2
    · exact h
  have hunion : (⋃ x ∈ ((G.filter (fun x => x ≠ a) : Finset (Set ℕ)) : Set (Set ℕ)), y \ x).Finite :=
    Set.Finite.biUnion (Finset.finite_toSet _)
      (fun x hx => hyF x (hG'F x (Finset.mem_coe.1 hx)))
  have hfin : (y \ ⋂ x ∈ G.filter (fun x => x ≠ a), x).Finite := by
    refine hunion.subset ?_
    intro z hz
    have hex : ∃ x ∈ G.filter (fun x => x ≠ a), z ∉ x := by
      by_contra hcon
      push Not at hcon
      exact hz.2 (Set.mem_iInter₂.2 fun x hx => hcon x hx)
    obtain ⟨x, hx, hzx⟩ := hex
    exact Set.mem_biUnion (Finset.mem_coe.2 hx) ⟨hz.1, hzx⟩
  have hsub : (a ∩ y) \ (y \ ⋂ x ∈ G.filter (fun x => x ≠ a), x) ⊆ ⋂ x ∈ G, x := by
    intro z hz
    have hzT : z ∈ ⋂ x ∈ G.filter (fun x => x ≠ a), x := by
      by_contra h
      exact hz.2 ⟨hz.1.2, h⟩
    refine Set.mem_iInter₂.2 fun x hx => ?_
    by_cases hxa : x = a
    · subst hxa
      exact hz.1.1
    · exact Set.mem_iInter₂.1 hzT x (Finset.mem_filter.2 ⟨hx, hxa⟩)
  exact Set.Infinite.mono hsub (hay.sdiff hfin)

private lemma exists_mem_chain_snd
    {c : Set (Set (Set (Set ℕ) × Set ℕ))} (hchain : IsChain (· ⊆ ·) c) (hne : c.Nonempty)
    (G : Finset (Set ℕ)) : (G : Set (Set ℕ)) ⊆ Prod.snd '' ⋃₀ c →
      ∃ R ∈ c, (G : Set (Set ℕ)) ⊆ Prod.snd '' R := by
  refine Finset.induction_on G ?_ ?_
  · intro _
    obtain ⟨R, hR⟩ := hne
    exact ⟨R, hR, by simp⟩
  · intro g G hg ih hsub
    obtain ⟨R1, hR1, hGR1⟩ := ih (fun x hx => hsub (by simp [hx]))
    obtain ⟨p, hp, hpg⟩ := hsub (by simp : g ∈ ((insert g G : Finset (Set ℕ)) : Set (Set ℕ)))
    obtain ⟨R2, hR2, hpR2⟩ := Set.mem_sUnion.1 hp
    rcases hchain.total hR1 hR2 with h12 | h21
    · refine ⟨R2, hR2, ?_⟩
      intro x hx
      rw [Finset.coe_insert, Set.mem_insert_iff] at hx
      rcases hx with rfl | hx
      · exact ⟨p, hpR2, hpg⟩
      · obtain ⟨q, hq, hqx⟩ := hGR1 hx
        exact ⟨q, h12 hq, hqx⟩
    · refine ⟨R1, hR1, ?_⟩
      intro x hx
      rw [Finset.coe_insert, Set.mem_insert_iff] at hx
      rcases hx with rfl | hx
      · exact ⟨p, h21 hpR2, hpg⟩
      · exact hGR1 hx

private lemma chain_ub {H : Set (Set (Set ℕ))}
    {c : Set (Set (Set (Set ℕ) × Set ℕ))} (hc : ∀ R ∈ c, ChoiceOK H R)
    (hchain : IsChain (· ⊆ ·) c) (hne : c.Nonempty) : ChoiceOK H (⋃₀ c) := by
  refine ⟨?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨R, hR, hpR⟩ := Set.mem_sUnion.1 hp
    exact (hc R hR).1 p hpR
  · intro p hp q hq hpq
    obtain ⟨R1, hR1, hpR1⟩ := Set.mem_sUnion.1 hp
    obtain ⟨R2, hR2, hqR2⟩ := Set.mem_sUnion.1 hq
    rcases hchain.total hR1 hR2 with h12 | h21
    · exact (hc R2 hR2).2.1 p (h12 hpR1) q hqR2 hpq
    · exact (hc R1 hR1).2.1 p hpR1 q (h21 hqR2) hpq
  · intro G hG
    obtain ⟨R, hR, hGR⟩ := exists_mem_chain_snd hchain hne G hG
    exact (hc R hR).2.2 G hGR

/-- Halbeisen 9.18. The pseudo-intersection number is at most the shattering number. -/
theorem pseudoIntersectionNumber_le_shatteringNumber :
    pseudoIntersectionNumber ≤ shatteringNumber := by
  by_contra hlt
  have hlt' : shatteringNumber < pseudoIntersectionNumber := not_le.1 hlt
  have hmem : shatteringNumber ∈
      {κ : Cardinal.{0} | ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧ #H = κ} := by
    unfold shatteringNumber
    exact csInf_mem ⟨_, exists_shatteringFamily_card_continuum⟩
  obtain ⟨H, hH, hHcard⟩ := hmem
  have hcardlt : #H < pseudoIntersectionNumber := by
    rw [hHcard]
    exact hlt'
  have hHmad : ∀ A ∈ H, IsMADFamily A := fun A hA => (hH.1 A hA).1
  have hempty : ChoiceOK H ∅ := by
    refine ⟨by simp, by simp, ?_⟩
    intro G hG
    rw [Set.image_empty] at hG
    have hG0 : G = ∅ := Finset.coe_eq_empty.1 (Set.subset_empty_iff.1 hG)
    subst hG0
    simpa using (Set.infinite_univ : (Set.univ : Set ℕ).Infinite)
  obtain ⟨R, -, hRmax⟩ := zorn_subset_nonempty {R | ChoiceOK H R}
    (fun c hc hchain hne => ⟨⋃₀ c, chain_ub (fun R hR => hc hR) hchain hne,
      fun s hs => Set.subset_sUnion_of_mem hs⟩)
    ∅ hempty
  have hRok : ChoiceOK H R := hRmax.1
  have hcover : ∀ A ∈ H, ∃ x, (A, x) ∈ R := by
    intro A hA
    by_contra hno
    push Not at hno
    have hFcard : #(Prod.snd '' R) < pseudoIntersectionNumber :=
      lt_of_le_of_lt (card_snd_le (fun p hp => (hRok.1 p hp).1) hRok.2.1) hcardlt
    obtain ⟨y, hyinf, hyF⟩ := exists_pi_of_card_lt hRok.2.2 hFcard
    obtain ⟨a, haA, hay⟩ := mad_meets (hHmad A hA) hyinf
    have hR' : ChoiceOK H (insert (A, a) R) := by
      refine ⟨?_, ?_, ?_⟩
      · intro p hp
        rcases hp with rfl | hp
        · exact ⟨hA, haA⟩
        · exact hRok.1 p hp
      · intro p hp q hq hpq
        rcases hp with rfl | hp <;> rcases hq with rfl | hq
        · rfl
        · have e : ((A, q.2) : Set (Set ℕ) × Set ℕ) = q := Prod.ext hpq rfl
          exact absurd (by rw [e]; exact hq) (hno q.2)
        · have e : ((A, p.2) : Set (Set ℕ) × Set ℕ) = p := Prod.ext hpq.symm rfl
          exact absurd (by rw [e]; exact hp) (hno p.2)
        · exact hRok.2.1 p hp q hq hpq
      · rw [Set.image_insert_eq]
        exact hasSFIP_insert hyF hay
    have hle := hRmax.2 hR' (Set.subset_insert _ _)
    exact hno a (hle (Set.mem_insert _ _))
  have hnoPI : ¬ HasPseudoIntersection (Prod.snd '' R) := by
    rintro ⟨y, hyinf, hyF⟩
    obtain ⟨A, hA, a, haA, a', ha'A, hne, hay, hay'⟩ :=
      hH.2 y ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hyinf⟩)
    obtain ⟨x, hxR⟩ := hcover A hA
    have hxA : x ∈ A := (hRok.1 _ hxR).2
    have hyx : (y \ x).Finite := hyF x ⟨_, hxR, rfl⟩
    have hAD := (hHmad A hA).2.1.2
    have ha_eq : a = x := by
      by_contra hax
      exact inter_infinite_of_almost_I9_18 hay hyx (hAD a haA x hxA hax)
    have ha'_eq : a' = x := by
      by_contra hax
      exact inter_infinite_of_almost_I9_18 hay' hyx (hAD a' ha'A x hxA hax)
    exact hne (ha_eq.trans ha'_eq.symm)
  have hpsi := pseudoIntersectionNumber_le_of_witness hRok.2.2.subset_infSubsets hRok.2.2 hnoPI
  have hfle := card_snd_le (fun p hp => (hRok.1 p hp).1) hRok.2.1
  have hle : pseudoIntersectionNumber ≤ #H := hpsi.trans hfle
  rw [hHcard] at hle
  exact absurd hlt' (not_lt.2 hle)

end Halbeisen

end I9_18

section S_summary_relations_diagram

/-!
## Halbeisen 9.S.summary_relations_diagram: the relations between the thirteen cardinals

The item is a Hasse diagram of thirteen cardinal characteristics, with the continuum at the top and the
first uncountable cardinal at the bottom. Each line joins a cardinal to a higher one, and the claim is that
the lower cardinal is at most the higher one, provably in ZFC. Each of the eighteen lines of the diagram is
stated as its own theorem, about the glossary definitions of the characteristics and of `𝔠` and `ℵ₁`. The
list of relations that the book later shows to be consistent with ZFC, which follows the diagram in the text,
is not part of this item and is not stated here.

The upper bounds `𝔞, 𝔲, 𝔥𝔬𝔪, 𝔦 ≤ 𝔠` hold because each characteristic is an infimum of cardinalities of
families of sets of naturals, and every such family has cardinality at most `𝔠`. Most of the remaining lines
are immediate from the earlier items of the chapter, which prove them directly or through the bounds
`𝔯, 𝔡 ≤ 𝔥𝔬𝔪` and `𝔥 ≤ 𝔭𝔞𝔯`. Five lines (`𝔯 ≤ 𝔦`, `𝔡 ≤ 𝔦`, `𝔭𝔞𝔯 ≤ 𝔟`, `𝔭𝔞𝔯 ≤ 𝔰`, `𝔭 ≤ 𝔥`) rest on results of items 9.10, 9.12 and 9.18. The line `𝔯 ≤ 𝔦` is proved here by a private copy of the argument for item 9.10 (from a maximal independent family, the sets `⋂I₀ \ ⋃J₀` form a reaping family). The line `𝔡 ≤ 𝔦` is taken from item 9.10. The line `𝔭 ≤ 𝔥` is item 9.18, which is imported. The two lines `𝔭𝔞𝔯 ≤ 𝔟` and `𝔭𝔞𝔯 ≤ 𝔰` are proved from the
characterisation `𝔭𝔞𝔯 = min {𝔰, 𝔟}` of item 9.12, which is imported.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- If every member of a set of cardinals is at most `𝔠`, so is the infimum of the set (the infimum of the
empty set is `0`). -/
private theorem sInf_le_continuum_of_forall {S : Set Cardinal.{0}}
    (h : ∀ κ ∈ S, κ ≤ Cardinal.continuum) : sInf S ≤ Cardinal.continuum := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨κ, hκ⟩
  · simp
  · exact (csInf_le' hκ).trans (h κ hκ)

/-- Halbeisen 9.S.summary_relations_diagram. The almost disjointness number is at most the continuum. -/
theorem summary_almostDisjoint_le_continuum :
    almostDisjointNumber ≤ Cardinal.continuum := by
  unfold almostDisjointNumber
  apply sInf_le_continuum_of_forall
  rintro κ ⟨A, -, rfl⟩
  exact (Cardinal.mk_set_le A).trans (le_of_eq Cardinal.mk_set_nat)

/-- Halbeisen 9.S.summary_relations_diagram. The ultrafilter number is at most the continuum. -/
theorem summary_ultrafilter_le_continuum :
    ultrafilterNumber ≤ Cardinal.continuum := by
  exact ultrafilterNumber_le_continuum

/-- Halbeisen 9.S.summary_relations_diagram. The homogeneity number is at most the continuum. -/
theorem summary_homogeneity_le_continuum :
    homogeneityNumber ≤ Cardinal.continuum := by
  unfold homogeneityNumber
  apply sInf_le_continuum_of_forall
  rintro κ ⟨F, -, -, rfl⟩
  exact (Cardinal.mk_set_le F).trans (le_of_eq Cardinal.mk_set_nat)

/-- Halbeisen 9.S.summary_relations_diagram. The independence number is at most the continuum. -/
theorem summary_independence_le_continuum :
    independenceNumber ≤ Cardinal.continuum := by
  unfold independenceNumber
  apply sInf_le_continuum_of_forall
  rintro κ ⟨I, -, rfl⟩
  exact (Cardinal.mk_set_le I).trans (le_of_eq Cardinal.mk_set_nat)

/-! ### Independent families: private helpers for the reaping inequality -/

/-- The points lying in every member of the finite family `I₀` and in no member of `J₀`. -/
private def indSet_S_summary_relations_diagram (I₀ J₀ : Finset (Set ℕ)) : Set ℕ :=
  (⋂ x ∈ I₀, x) ∩ ⋂ y ∈ J₀, yᶜ

private lemma isIndependent_empty_S_summary_relations_diagram : IsIndependentFamily (∅ : Set (Set ℕ)) := by
  refine ⟨Set.empty_subset _, fun I₀ J₀ h1 h2 _ => ?_⟩
  have e1 : I₀ = ∅ := Finset.coe_eq_empty.1 (Set.subset_empty_iff.1 h1)
  have e2 : J₀ = ∅ := Finset.coe_eq_empty.1 (Set.subset_empty_iff.1 h2)
  subst e1 e2
  simp
  exact Set.infinite_univ

private lemma isIndependent_sUnion_S_summary_relations_diagram {c : Set (Set (Set ℕ))} (hc : ∀ I ∈ c, IsIndependentFamily I)
    (hch : IsChain (· ⊆ ·) c) (hne : c.Nonempty) : IsIndependentFamily (⋃₀ c) := by
  refine ⟨fun x hx => ?_, fun I₀ J₀ h1 h2 hd => ?_⟩
  · obtain ⟨I, hI, hxI⟩ := Set.mem_sUnion.1 hx
    exact (hc I hI).1 hxI
  · classical
    have hU : ((I₀ ∪ J₀ : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ ⋃ i ∈ c, i := by
      intro x hx
      rw [Finset.coe_union, Set.mem_union] at hx
      rcases hx with hx | hx
      · obtain ⟨s, hs, hxs⟩ := Set.mem_sUnion.1 (h1 hx)
        exact Set.mem_iUnion₂.2 ⟨s, hs, hxs⟩
      · obtain ⟨s, hs, hxs⟩ := Set.mem_sUnion.1 (h2 hx)
        exact Set.mem_iUnion₂.2 ⟨s, hs, hxs⟩
    obtain ⟨M, hM, hsub⟩ :=
      DirectedOn.exists_mem_subset_of_finset_subset_biUnion (f := fun i : Set (Set ℕ) => i) hne
        hch.directedOn hU
    have h1M : (I₀ : Set (Set ℕ)) ⊆ M := fun x hx =>
      hsub (Finset.mem_coe.2 (Finset.mem_union_left _ (Finset.mem_coe.1 hx)))
    have h2M : (J₀ : Set (Set ℕ)) ⊆ M := fun x hx =>
      hsub (Finset.mem_coe.2 (Finset.mem_union_right _ (Finset.mem_coe.1 hx)))
    exact (hc M hM).2 I₀ J₀ h1M h2M hd

/-- Zorn's lemma: some maximal independent family exists. -/
private lemma exists_maximalIndependent_S_summary_relations_diagram : ∃ I : Set (Set ℕ), IsMaximalIndependentFamily I := by
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {I : Set (Set ℕ) | IsIndependentFamily I}
    (fun c hc hch hne => ⟨⋃₀ c, isIndependent_sUnion_S_summary_relations_diagram (fun I hI => hc hI) hch hne,
      fun s hs => Set.subset_sUnion_of_mem hs⟩)
    ∅ isIndependent_empty_S_summary_relations_diagram
  exact ⟨m, hm.prop, fun I' hI' hsub => Set.Subset.antisymm (hm.2 hI' hsub) hsub⟩

/-- Membership in `indSet`: a point lies in every member of `I₀` and in no member of `J₀`. -/
private lemma mem_indSet_S_summary_relations_diagram {I₀ J₀ : Finset (Set ℕ)} {x : ℕ} :
    x ∈ indSet_S_summary_relations_diagram I₀ J₀ ↔ (∀ y ∈ I₀, x ∈ y) ∧ ∀ y ∈ J₀, x ∉ y := by
  simp [indSet_S_summary_relations_diagram]

/-- A finite independent family is extended by a new set, which is then not in the family. The points of each
atom (a Boolean combination of the finitely many members) are split by one infinite set. -/
private lemma exists_insert_of_finite_S_summary_relations_diagram {I : Set (Set ℕ)} (hI : IsIndependentFamily I) (hfin : I.Finite) :
    ∃ Y : Set ℕ, Y ∉ I ∧ IsIndependentFamily (insert Y I) := by
  classical
  set Ifin : Finset (Set ℕ) := hfin.toFinset with hIfin_def
  have hmem : ∀ y, y ∈ Ifin ↔ y ∈ I := fun y => by simp [Ifin]
  set A : Finset (Set ℕ) → Set ℕ := fun S => indSet_S_summary_relations_diagram S (Ifin \ S) with hA_def
  have hAinf : ∀ S ⊆ Ifin, (A S).Infinite := by
    intro S hS
    exact hI.2 S (Ifin \ S) (fun x hx => (hmem x).1 (hS (Finset.mem_coe.1 hx)))
      (fun x hx => (hmem x).1 (Finset.sdiff_subset (Finset.mem_coe.1 hx)))
      Finset.disjoint_sdiff
  have hsplit : ∀ S : Finset (Set ℕ), S ⊆ Ifin → ∃ x : Set ℕ, x ⊆ A S ∧ Splits x (A S) :=
    fun S hS => exists_subset_splits_of_infinite (hAinf S hS)
  choose! P hPA hPs using hsplit
  set Y : Set ℕ := ⋃ S ∈ Ifin.powerset, P S with hY_def
  -- a point of an atom lies in exactly the members of the atom's index set
  have hatom_mem : ∀ S ⊆ Ifin, ∀ x ∈ A S, ∀ y ∈ S, x ∈ y := by
    intro S _ x hx y hy
    exact (mem_indSet_S_summary_relations_diagram.1 hx).1 y hy
  have hatom_not : ∀ S ⊆ Ifin, ∀ x ∈ A S, ∀ y ∈ Ifin, y ∉ S → x ∉ y := by
    intro S _ x hx y hy hyS
    exact (mem_indSet_S_summary_relations_diagram.1 hx).2 y (Finset.mem_sdiff.2 ⟨hy, hyS⟩)
  have hatom_eq : ∀ S ⊆ Ifin, ∀ T ⊆ Ifin, ∀ x ∈ A S, x ∈ A T → S = T := by
    intro S hS T hT x hxS hxT
    ext y
    constructor
    · intro hy
      by_contra hyT
      exact hatom_not T hT x hxT y (hS hy) hyT (hatom_mem S hS x hxS y hy)
    · intro hy
      by_contra hyS
      exact hatom_not S hS x hxS y (hT hy) hyS (hatom_mem T hT x hxT y hy)
  have hPsub : ∀ S ⊆ Ifin, P S ⊆ Y := by
    intro S hS z hz
    exact Set.mem_iUnion₂.2 ⟨S, Finset.mem_powerset.2 hS, hz⟩
  have hYatom : ∀ S ⊆ Ifin, Y ∩ A S = P S := by
    intro S hS
    ext z
    constructor
    · rintro ⟨hzY, hzA⟩
      obtain ⟨T, hT, hzT⟩ := Set.mem_iUnion₂.1 hzY
      have hTS : T ⊆ Ifin := Finset.mem_powerset.1 hT
      have hzAT : z ∈ A T := hPA T hTS hzT
      have : T = S := hatom_eq T hTS S hS z hzAT hzA
      exact this ▸ hzT
    · intro hz
      exact ⟨hPsub S hS hz, hPA S hS hz⟩
  have hPinf : ∀ S ⊆ Ifin, (P S).Infinite := by
    intro S hS
    have h := (hPs S hS).1
    rwa [Set.inter_comm, Set.inter_eq_left.2 (hPA S hS)] at h
  have hYinf : Y.Infinite :=
    (hPinf ∅ (Finset.empty_subset _)).mono (hPsub ∅ (Finset.empty_subset _))
  -- the atom of a point
  have hxatom : ∀ x : ℕ, x ∈ A (Ifin.filter (fun y => x ∈ y)) := by
    intro x
    refine mem_indSet_S_summary_relations_diagram.2 ⟨fun y hy => ?_, fun y hy hxy => ?_⟩
    · exact (Finset.mem_filter.1 hy).2
    · exact (Finset.mem_sdiff.1 hy).2 (Finset.mem_filter.2 ⟨(Finset.mem_sdiff.1 hy).1, hxy⟩)
  have hYnot : Y ∉ I := by
    intro hYI
    have hS : ({Y} : Finset (Set ℕ)) ⊆ Ifin :=
      Finset.singleton_subset_iff.2 ((hmem Y).2 hYI)
    have h2 : A {Y} ⊆ Y := fun z hz => (mem_indSet_S_summary_relations_diagram.1 hz).1 Y (Finset.mem_singleton_self Y)
    have hPeq : P {Y} = A {Y} := (hYatom {Y} hS).symm.trans (Set.inter_eq_right.2 h2)
    have hd := (hPs {Y} hS).2
    rw [hPeq, Set.sdiff_self] at hd
    exact hd Set.finite_empty
  refine ⟨Y, hYnot, ?_, ?_⟩
  · intro z hz
    rcases Set.mem_insert_iff.1 hz with rfl | hz
    · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hYinf⟩
    · exact hI.1 hz
  · intro I₀ J₀ h1 h2 hd
    by_cases hYI₀ : Y ∈ I₀
    · -- the new set occurs positively
      have hYJ₀ : Y ∉ J₀ := fun h => Finset.disjoint_left.1 hd hYI₀ h
      have hE : ∀ y ∈ I₀.erase Y, y ∈ I := by
        intro y hy
        obtain ⟨hyY, hyI₀⟩ := Finset.mem_erase.1 hy
        rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hyI₀)) with h | h
        · exact absurd h hyY
        · exact h
      have hJ : ∀ y ∈ J₀, y ∈ I := by
        intro y hy
        rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
        · exact absurd (h ▸ hy) hYJ₀
        · exact h
      have hWinf : (indSet_S_summary_relations_diagram (I₀.erase Y) J₀).Infinite :=
        hI.2 (I₀.erase Y) J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
          (fun y hy => hJ y (Finset.mem_coe.1 hy))
          (Finset.disjoint_of_subset_left (Finset.erase_subset _ _) hd)
      obtain ⟨x, hx⟩ := hWinf.nonempty
      have hx' := mem_indSet_S_summary_relations_diagram.1 hx
      have hAS : A (Ifin.filter (fun y => x ∈ y)) ⊆ indSet_S_summary_relations_diagram (I₀.erase Y) J₀ := by
        intro z hz
        rw [mem_indSet_S_summary_relations_diagram]
        constructor
        · intro y hy
          exact hatom_mem (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) z hz y
            (Finset.mem_filter.2 ⟨(hmem y).2 (hE y hy), hx'.1 y hy⟩)
        · intro y hy hzy
          exact hatom_not (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) z hz y ((hmem y).2 (hJ y hy))
            (fun hyS => hx'.2 y hy (Finset.mem_filter.1 hyS).2) hzy
      refine Set.Infinite.mono ?_ (hPinf (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _))
      intro z hz
      have hzA := hPA (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) hz
      have hzW := mem_indSet_S_summary_relations_diagram.1 (hAS hzA)
      apply mem_indSet_S_summary_relations_diagram.2
      refine ⟨fun y hy => ?_, fun y hy => ?_⟩
      · by_cases hyY : y = Y
        · subst hyY
          exact hPsub (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) hz
        · exact hzW.1 y (Finset.mem_erase.2 ⟨hyY, hy⟩)
      · exact hzW.2 y hy
    · by_cases hYJ₀ : Y ∈ J₀
      · -- the new set occurs negatively
        have hE : ∀ y ∈ I₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) hYI₀
          · exact h
        have hJE : ∀ y ∈ J₀.erase Y, y ∈ I := by
          intro y hy
          obtain ⟨hyY, hyJ₀⟩ := Finset.mem_erase.1 hy
          rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hyJ₀)) with h | h
          · exact absurd h hyY
          · exact h
        have hWinf : (indSet_S_summary_relations_diagram I₀ (J₀.erase Y)).Infinite :=
          hI.2 I₀ (J₀.erase Y) (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJE y (Finset.mem_coe.1 hy))
            (Finset.disjoint_of_subset_right (Finset.erase_subset _ _) hd)
        obtain ⟨x, hx⟩ := hWinf.nonempty
        have hx' := mem_indSet_S_summary_relations_diagram.1 hx
        have hAS : A (Ifin.filter (fun y => x ∈ y)) ⊆ indSet_S_summary_relations_diagram I₀ (J₀.erase Y) := by
          intro z hz
          rw [mem_indSet_S_summary_relations_diagram]
          constructor
          · intro y hy
            exact hatom_mem (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) z hz y
              (Finset.mem_filter.2 ⟨(hmem y).2 (hE y hy), hx'.1 y hy⟩)
          · intro y hy hzy
            exact hatom_not (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _) z hz y ((hmem y).2 (hJE y hy))
              (fun hyS => hx'.2 y hy (Finset.mem_filter.1 hyS).2) hzy
        refine Set.Infinite.mono ?_ (hPs (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _)).2
        intro z hz
        have hzA := hz.1
        have hzP : z ∉ P _ := hz.2
        have hzW := mem_indSet_S_summary_relations_diagram.1 (hAS hzA)
        apply mem_indSet_S_summary_relations_diagram.2
        refine ⟨fun y hy => hzW.1 y hy, fun y hy hzy => ?_⟩
        by_cases hyY : y = Y
        · subst hyY
          exact hzP (by rw [← hYatom (Ifin.filter (fun y => x ∈ y)) (Finset.filter_subset _ _)]; exact ⟨hzy, hzA⟩)
        · exact hzW.2 y (Finset.mem_erase.2 ⟨hyY, hy⟩) hzy
      · -- the new set does not occur
        have hE : ∀ y ∈ I₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) hYI₀
          · exact h
        have hJE : ∀ y ∈ J₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) hYJ₀
          · exact h
        exact hI.2 I₀ J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
          (fun y hy => hJE y (Finset.mem_coe.1 hy)) hd

/-- A maximal independent family is infinite. -/
private lemma maximal_infinite_S_summary_relations_diagram {I : Set (Set ℕ)} (hI : IsMaximalIndependentFamily I) : I.Infinite := by
  intro hfin
  obtain ⟨Y, hYnot, hind⟩ := exists_insert_of_finite_S_summary_relations_diagram hI.1 hfin
  have heq := hI.2 (insert Y I) hind (Set.subset_insert Y I)
  exact hYnot (by rw [← heq]; exact Set.mem_insert Y I)

/-- Lifting a finite subfamily of `I` to a finset of sets. -/
private def finLift_S_summary_relations_diagram (I : Set (Set ℕ)) (t : Finset I) : Finset (Set ℕ) :=
  t.map (Function.Embedding.subtype _)

private lemma finLift_subset_S_summary_relations_diagram (I : Set (Set ℕ)) (t : Finset I) : (finLift_S_summary_relations_diagram I t : Set (Set ℕ)) ⊆ I := by
  intro y hy
  obtain ⟨a, _, rfl⟩ := Finset.mem_map.1 (Finset.mem_coe.1 hy)
  exact a.2

private lemma finset_lift_S_summary_relations_diagram {I : Set (Set ℕ)} (s : Finset (Set ℕ)) (hs : (s : Set (Set ℕ)) ⊆ I) :
    ∃ t : Finset I, finLift_S_summary_relations_diagram I t = s := by
  classical
  refine ⟨s.subtype (· ∈ I), ?_⟩
  unfold finLift_S_summary_relations_diagram
  rw [Finset.subtype_map]
  exact Finset.filter_true_of_mem (fun y hy => hs (Finset.mem_coe.2 hy))

private lemma card_finset_pairs_S_summary_relations_diagram {I : Set (Set ℕ)} (hinf : I.Infinite) :
    #(Finset I × Finset I) ≤ #I := by
  have : Infinite I := hinf.to_subtype
  rw [Cardinal.mk_prod, Cardinal.mk_finset_of_infinite]
  simp only [Cardinal.lift_id]
  exact le_of_eq (Cardinal.mul_eq_self (Cardinal.aleph0_le_mk I))

/-- The reaping inequality for a maximal independent family: the sets `⋂I₀ \ ⋃J₀` for disjoint finite
subfamilies of `I` form a reaping family of cardinality at most that of `I`. -/
private lemma reaping_le_of_maximal_S_summary_relations_diagram {I : Set (Set ℕ)} (hI : IsMaximalIndependentFamily I) :
    reapingNumber ≤ #I := by
  classical
  have hinf := maximal_infinite_S_summary_relations_diagram hI
  set R : Set (Set ℕ) := {y | ∃ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I ∧
    (J₀ : Set (Set ℕ)) ⊆ I ∧ Disjoint I₀ J₀ ∧ y = indSet_S_summary_relations_diagram I₀ J₀} with hR_def
  have hRsub : ∀ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I → (J₀ : Set (Set ℕ)) ⊆ I →
      Disjoint I₀ J₀ → indSet_S_summary_relations_diagram I₀ J₀ ∈ R := fun I₀ J₀ h1 h2 hd => ⟨I₀, J₀, h1, h2, hd, rfl⟩
  have hRinf : ∀ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I → (J₀ : Set (Set ℕ)) ⊆ I →
      Disjoint I₀ J₀ → (indSet_S_summary_relations_diagram I₀ J₀).Infinite :=
    fun I₀ J₀ h1 h2 hd => hI.1.2 I₀ J₀ h1 h2 hd
  -- cardinality
  let D := {p : Finset I × Finset I // Disjoint (finLift_S_summary_relations_diagram I p.1) (finLift_S_summary_relations_diagram I p.2)}
  let g : D → Set ℕ := fun p => indSet_S_summary_relations_diagram (finLift_S_summary_relations_diagram I p.1.1) (finLift_S_summary_relations_diagram I p.1.2)
  have hsub : R ⊆ Set.range g := by
    rintro y ⟨I₀, J₀, h1, h2, hd, rfl⟩
    obtain ⟨t1, ht1⟩ := finset_lift_S_summary_relations_diagram I₀ h1
    obtain ⟨t2, ht2⟩ := finset_lift_S_summary_relations_diagram J₀ h2
    refine ⟨⟨(t1, t2), ?_⟩, ?_⟩
    · show Disjoint (finLift_S_summary_relations_diagram I t1) (finLift_S_summary_relations_diagram I t2)
      rw [ht1, ht2]
      exact hd
    · show indSet_S_summary_relations_diagram (finLift_S_summary_relations_diagram I t1) (finLift_S_summary_relations_diagram I t2) = indSet_S_summary_relations_diagram I₀ J₀
      rw [ht1, ht2]
  have hRcard : #R ≤ #I :=
    calc #R ≤ #(Set.range g) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #D := Cardinal.mk_range_le
      _ ≤ #(Finset I × Finset I) := Cardinal.mk_subtype_le _
      _ ≤ #I := card_finset_pairs_S_summary_relations_diagram hinf
  refine le_trans (reapingNumber_le_of_witness ⟨?_, ?_⟩) hRcard
  · intro y hy
    obtain ⟨I₀, J₀, h1, h2, hd, rfl⟩ := hy
    exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hRinf I₀ J₀ h1 h2 hd⟩
  · rintro ⟨x, hx, hspl⟩
    have hxinf : x.Infinite := ((mem_infSubsets_nat _ _).1 hx).2
    by_cases hxI : x ∈ I
    · have hy := hRsub {x} ∅ (by rw [Finset.coe_singleton]; exact Set.singleton_subset_iff.2 hxI)
        (by simp) (Finset.disjoint_empty_right _)
      obtain ⟨z, hz1, hz2⟩ := (hspl _ hy).2.nonempty
      exact hz2 ((mem_indSet_S_summary_relations_diagram.1 hz1).1 x (Finset.mem_singleton_self x))
    · have hnot : ¬ IsIndependentFamily (insert x I) := by
        intro hind
        have heq := hI.2 (insert x I) hind (Set.subset_insert x I)
        exact hxI (by rw [← heq]; exact Set.mem_insert x I)
      have hfail : ∃ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ insert x I ∧
          (J₀ : Set (Set ℕ)) ⊆ insert x I ∧ Disjoint I₀ J₀ ∧ ¬ (indSet_S_summary_relations_diagram I₀ J₀).Infinite := by
        by_contra hcon
        refine hnot ⟨fun z hz => ?_, fun I₀ J₀ h1 h2 hd => ?_⟩
        · rcases Set.mem_insert_iff.1 hz with rfl | hz
          · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hxinf⟩
          · exact hI.1.1 hz
        · by_contra hinf
          exact hcon ⟨I₀, J₀, h1, h2, hd, hinf⟩
      obtain ⟨I₀, J₀, h1, h2, hd, hni⟩ := hfail
      by_cases hxI₀ : x ∈ I₀
      · have hE : ∀ y ∈ I₀.erase x, y ∈ I := by
          intro y hy
          obtain ⟨hyx, hyI₀⟩ := Finset.mem_erase.1 hy
          rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hyI₀)) with h | h
          · exact absurd h hyx
          · exact h
        have hJ : ∀ y ∈ J₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) (Finset.disjoint_left.1 hd hxI₀)
          · exact h
        have hW := hRsub (I₀.erase x) J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
          (fun y hy => hJ y (Finset.mem_coe.1 hy))
          (Finset.disjoint_of_subset_left (Finset.erase_subset _ _) hd)
        apply hni
        refine Set.Infinite.mono ?_ ((hspl _ hW).1)
        intro z hz
        obtain ⟨hzW, hzx⟩ := hz
        have hzW' := mem_indSet_S_summary_relations_diagram.1 hzW
        rw [mem_indSet_S_summary_relations_diagram]
        refine ⟨fun y hy => ?_, fun y hy => hzW'.2 y hy⟩
        by_cases hyx : y = x
        · subst hyx
          exact hzx
        · exact hzW'.1 y (Finset.mem_erase.2 ⟨hyx, hy⟩)
      · have hE : ∀ y ∈ I₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) hxI₀
          · exact h
        by_cases hxJ₀ : x ∈ J₀
        · have hJE : ∀ y ∈ J₀.erase x, y ∈ I := by
            intro y hy
            obtain ⟨hyx, hyJ₀⟩ := Finset.mem_erase.1 hy
            rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hyJ₀)) with h | h
            · exact absurd h hyx
            · exact h
          have hW := hRsub I₀ (J₀.erase x) (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJE y (Finset.mem_coe.1 hy))
            (Finset.disjoint_of_subset_right (Finset.erase_subset _ _) hd)
          apply hni
          refine Set.Infinite.mono ?_ ((hspl _ hW).2)
          intro z hz
          obtain ⟨hzW, hzx⟩ := hz
          have hzW' := mem_indSet_S_summary_relations_diagram.1 hzW
          rw [mem_indSet_S_summary_relations_diagram]
          refine ⟨fun y hy => hzW'.1 y hy, fun y hy hzy => ?_⟩
          by_cases hyx : y = x
          · subst hyx
            exact hzx hzy
          · exact hzW'.2 y (Finset.mem_erase.2 ⟨hyx, hy⟩) hzy
        · have hJ : ∀ y ∈ J₀, y ∈ I := by
            intro y hy
            rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
            · exact absurd (h ▸ hy) hxJ₀
            · exact h
          exact hni (hI.1.2 I₀ J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJ y (Finset.mem_coe.1 hy)) hd)

/-- Some maximal independent family attains the independence number. -/
private lemma exists_maximal_card_eq_independenceNumber_S_summary_relations_diagram :
    ∃ J : Set (Set ℕ), IsMaximalIndependentFamily J ∧ #J = independenceNumber := by
  obtain ⟨I, hI⟩ := exists_maximalIndependent_S_summary_relations_diagram
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ J : Set (Set ℕ), IsMaximalIndependentFamily J ∧ #J = κ} :=
    ⟨#I, I, hI, rfl⟩
  obtain ⟨J, hJ, hJeq⟩ := csInf_mem hne
  exact ⟨J, hJ, hJeq⟩


/-- Halbeisen 9.S.summary_relations_diagram. The reaping number is at most the independence number. -/
theorem summary_reaping_le_independence :
    reapingNumber ≤ independenceNumber := by
  obtain ⟨J, hJ, hJeq⟩ := exists_maximal_card_eq_independenceNumber_S_summary_relations_diagram
  rw [← hJeq]
  exact reaping_le_of_maximal_S_summary_relations_diagram hJ

/-- Halbeisen 9.S.summary_relations_diagram. The dominating number is at most the independence number. -/
theorem summary_dominating_le_independence :
    dominatingNumber ≤ independenceNumber :=
  dominatingNumber_le_independenceNumber

/-- Halbeisen 9.S.summary_relations_diagram. The bounding number is at most the almost disjointness number. -/
theorem summary_bounding_le_almostDisjoint :
    boundingNumber ≤ almostDisjointNumber := by
  exact boundingNumber_le_almostDisjointNumber

/-- Halbeisen 9.S.summary_relations_diagram. The reaping number is at most the ultrafilter number. -/
theorem summary_reaping_le_ultrafilter :
    reapingNumber ≤ ultrafilterNumber := by
  exact reapingNumber_le_ultrafilterNumber

/-- Halbeisen 9.S.summary_relations_diagram. The reaping number is at most the homogeneity number. -/
theorem summary_reaping_le_homogeneity :
    reapingNumber ≤ homogeneityNumber :=
  (le_max_left _ _).trans max_reapingNumber_dominatingNumber_le_homogeneityNumber

/-- Halbeisen 9.S.summary_relations_diagram. The dominating number is at most the homogeneity number. -/
theorem summary_dominating_le_homogeneity :
    dominatingNumber ≤ homogeneityNumber :=
  (le_max_right _ _).trans max_reapingNumber_dominatingNumber_le_homogeneityNumber

/-- Halbeisen 9.S.summary_relations_diagram. The bounding number is at most the reaping number. -/
theorem summary_bounding_le_reaping :
    boundingNumber ≤ reapingNumber := by
  exact bounding_le_reaping

/-- Halbeisen 9.S.summary_relations_diagram. The bounding number is at most the dominating number. -/
theorem summary_bounding_le_dominating :
    boundingNumber ≤ dominatingNumber := by
  exact boundingNumber_le_dominatingNumber

/-- Halbeisen 9.S.summary_relations_diagram. The splitting number is at most the dominating number. -/
theorem summary_splitting_le_dominating :
    splittingNumber ≤ dominatingNumber := by
  exact splittingNumber_le_dominatingNumber

/-- Halbeisen 9.S.summary_relations_diagram. The partition number is at most the bounding number. -/
theorem summary_partition_le_bounding :
    partitionNumber ≤ boundingNumber := by
  rw [partitionNumber_eq_min_splittingNumber_boundingNumber]
  exact min_le_right _ _

/-- Halbeisen 9.S.summary_relations_diagram. The partition number is at most the splitting number. -/
theorem summary_partition_le_splitting :
    partitionNumber ≤ splittingNumber := by
  rw [partitionNumber_eq_min_splittingNumber_boundingNumber]
  exact min_le_left _ _

/-- Halbeisen 9.S.summary_relations_diagram. The shattering number is at most the partition number. -/
theorem summary_shattering_le_partition :
    shatteringNumber ≤ partitionNumber := by
  exact shatteringNumber_le_partitionNumber

/-- Halbeisen 9.S.summary_relations_diagram. The pseudo-intersection number is at most the shattering number. -/
theorem summary_pseudoIntersection_le_shattering :
    pseudoIntersectionNumber ≤ shatteringNumber := by
  exact pseudoIntersectionNumber_le_shatteringNumber

/-- Halbeisen 9.S.summary_relations_diagram. The first uncountable cardinal is at most the
pseudo-intersection number. -/
theorem summary_aleph_one_le_pseudoIntersection :
    Cardinal.aleph 1 ≤ pseudoIntersectionNumber := by
  exact aleph_one_le_pseudoIntersectionNumber

end Halbeisen

end S_summary_relations_diagram

section RR061

/-!
## Halbeisen, Related Result 61: the Continuum Hypothesis

This file translates the first claim of Related Result 61 of Chapter 9: the Continuum Hypothesis is
equivalent to the real line being covered by countably many sets of rationally independent reals. The
claim is a result of Erdős and Kakutani cited by the book, so it is stated, not proved. A set of reals
is called rationally independent when no nontrivial rational linear relation holds among finitely many
distinct members of it; the glossary has no such notion, so it is a local definition here, written as
Mathlib's linear independence over `ℚ`. The book's remaining sentences are a vague remark about further
equivalents of the Continuum Hypothesis and pointers to the literature (Sierpiński, Felgner); they make
no definite claim and are not formalised. The countable family of sets is a `Set (Set ℝ)` with
`Set.Countable`, which covers both finite and countably infinite families as the book does.

The book speaks of covering all of `ℝ`, but `0` lies in no rationally independent set (`1 · 0 = 0` is a
nontrivial relation), so read literally the right-hand side would always fail. As in the standard form of
the Erdős–Kakutani theorem, the sets are required to cover the nonzero reals.
-/

namespace Halbeisen

-- LOCAL DEF
/-- A set of reals is rationally independent when its inclusion into `ℝ` is linearly independent
over `ℚ`, that is, no nontrivial rational linear relation holds among distinct members of it.
Local to Related Result 61; Mathlib's `LinearIndependent` is used directly. -/
def RationallyIndependentSet (X : Set ℝ) : Prop :=
  LinearIndependent ℚ (fun x : X => (x : ℝ))

/-- Halbeisen, Related Result 61. The Continuum Hypothesis holds exactly when the nonzero reals are
the union of a countable family of rationally independent sets of reals (Erdős and Kakutani, as cited
in the book). The book says the whole real line; `0` is excluded because it lies in no rationally
independent set. Stated, not proved. -/
def RelatedResult.continuum_hypothesis_iff_union_countably_many_rationally_independent : Prop :=
  CH ↔ ∃ F : Set (Set ℝ), F.Countable ∧ (∀ X ∈ F, RationallyIndependentSet X) ∧
    ({0}ᶜ : Set ℝ) = ⋃₀ F

end Halbeisen

end RR061

section RR062

/-!
## Halbeisen, Related Result 62: the shattering number

This file translates Related Result 62 of Chapter 9, which collects facts about the shattering number
`𝔥` due to Balcar, Pelant and Simon. The first four claims are bounds on `𝔥` (by the cofinality of the
continuum, by `𝔟` and by `𝔰`) and its regularity; each is stated as a related result, not proved, since
the book only cites them. The fifth claim is that there are shattering families of size `𝔥`, and the
sixth is the Base Matrix Lemma, a statement that some such family, indexed by the ordinals below `𝔥`,
has a strong combinatorial property. The shattering family is the glossary's `IsShatteringFamily`, whose
members are mad families of size `𝔠` as in the book's definition; the regularity of `𝔥` is the
glossary's `IsRegularCardinal`, which also records that `𝔥` is infinite. The book's remarks about the
literature are not formalised.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 62. The shattering number is at most the cofinality of the continuum,
as proved by Balcar, Pelant and Simon (cited, not proved here). -/
def RelatedResult.shattering_number_le_cofinality_continuum : Prop :=
  shatteringNumber ≤ Ordinal.cof Cardinal.continuum.ord

/-- Halbeisen, Related Result 62. The shattering number is at most the bounding number, by a direct
argument of Balcar, Pelant and Simon (cited, not proved here). -/
def RelatedResult.shattering_number_le_bounding_number : Prop :=
  shatteringNumber ≤ boundingNumber

/-- Halbeisen, Related Result 62. The shattering number is at most the splitting number, by a result
of Balcar, Pelant and Simon (cited, not proved here). -/
def RelatedResult.shattering_number_le_splitting_number : Prop :=
  shatteringNumber ≤ splittingNumber

/-- Halbeisen, Related Result 62. The shattering number is a regular cardinal, by a result of Balcar,
Pelant and Simon (cited, not proved here). The glossary's `IsRegularCardinal` includes that the
cardinal is infinite. -/
def RelatedResult.shattering_number_regular : Prop :=
  IsRegularCardinal shatteringNumber

/-- Halbeisen, Related Result 62. There is a shattering family whose cardinality is the shattering
number, as the book states for the families it considers (cited, not proved here). -/
def RelatedResult.exists_shattering_family_of_size_shattering_number : Prop :=
  ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧ #H = shatteringNumber

/-- Halbeisen, Related Result 62 (the Base Matrix Lemma of Balcar, Pelant and Simon, cited, not proved
here). There is a shattering family `{C ξ : ξ < 𝔥}`, indexed by the ordinals below the shattering
number, such that every infinite set `X` contains some member `A` of some `C ξ` with `ξ < 𝔥`. -/
def RelatedResult.base_matrix_lemma : Prop :=
  ∃ C : Ordinal.{0} → Set (Set ℕ),
    IsShatteringFamily (C '' Set.Iio shatteringNumber.ord) ∧
      ∀ X ∈ infSubsets (Set.univ : Set ℕ), ∃ ξ < shatteringNumber.ord, ∃ A ∈ C ξ, A ⊆ X

end Halbeisen

end RR062

section S_base_matrix_lemma

/-!
## Halbeisen 9.S.base_matrix_lemma: the Base Matrix Lemma

The item asserts that there is a shattering family `ℋ = {𝒞_ξ : ξ ∈ 𝔥}` of subsets of `[ω]^ω`, indexed by the
shattering number `𝔥`, with the following property: every infinite `X ⊆ ω` contains some member `A` of some
`𝒞_ξ` with `ξ ∈ 𝔥`. In Lean the index set `𝔥` is the set of ordinals below `shatteringNumber.ord`, and the
family is a function `C : Ordinal.{0} → Set (Set ℕ)` whose values on that index set form a shattering family
in the glossary sense, `IsShatteringFamily (C '' Set.Iio shatteringNumber.ord)`. That predicate already
requires each `C ξ` to be a mad family of cardinality `𝔠`, so `C ξ ⊆ [ω]^ω` is also stated explicitly, as the
item writes it. The covering property is stated with `infSubsets (Set.univ : Set ℕ)` for `X ∈ [ω]^ω`.

The statement is existential because the item asserts only that such a family exists; no specific object is
exhibited. Nothing is deferred and no hypothesis is added. The book's proof passes through a refining
shattering family of size `𝔥` and a claim about cardinalities of subfamilies; those belong to the proof
stage and are not part of the statement. The related result that the book cites for this lemma (Related
Result 62) is a separate item and is not used here.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Auxiliary facts about almost inclusion and mad families -/

private theorem bm_almostSubset_trans {x y z : Set ℕ} (hxy : AlmostSubset x y) (hyz : AlmostSubset y z) :
    AlmostSubset x z := by
  unfold AlmostSubset at *
  refine (hxy.union hyz).subset ?_
  intro n hn
  by_cases hy : n ∈ y
  · exact Or.inr ⟨hy, hn.2⟩
  · exact Or.inl ⟨hn.1, hy⟩

private theorem bm_almostSubset_refl (x : Set ℕ) : AlmostSubset x x := by
  unfold AlmostSubset
  simp

/-- An infinite set meets some member of a mad family in an infinite set. -/
private theorem bm_exists_mem_inter_infinite {A : Set (Set ℕ)} (hA : IsMADFamily A) {y : Set ℕ}
    (hy : y.Infinite) : ∃ a ∈ A, (y ∩ a).Infinite := by
  by_contra h
  have hfin : ∀ a ∈ A, (y ∩ a).Finite := fun a ha => Set.not_infinite.1 fun hi => h ⟨a, ha, hi⟩
  have hAD : IsAlmostDisjointFamily (insert y A) := by
    refine ⟨Set.insert_subset ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hy⟩) hA.2.1.1, ?_⟩
    intro x hx z hz hxz
    rcases Set.mem_insert_iff.1 hx with hxy | hx
    · rcases Set.mem_insert_iff.1 hz with hzy | hz
      · exact absurd (hxy.trans hzy.symm) hxz
      · rw [hxy]
        exact hfin z hz
    · rcases Set.mem_insert_iff.1 hz with hzy | hz
      · unfold AlmostDisjoint
        rw [Set.inter_comm, hzy]
        exact hfin x hx
      · exact hA.2.1.2 x hx z hz hxz
  have hyA : y ∈ A := by
    rw [← hA.2.2 _ hAD (Set.subset_insert _ _)]
    exact Set.mem_insert _ _
  exact hy (by simpa using hfin y hyA)

/-- A countable sequence of sets, each infinite and almost contained in the previous one, has an infinite
pseudo-intersection. -/
private theorem bm_exists_pseudoIntersection (D : ℕ → Set ℕ) (hinf : ∀ n, (D n).Infinite)
    (hdec : ∀ n, AlmostSubset (D (n + 1)) (D n)) :
    ∃ Y : Set ℕ, Y.Infinite ∧ ∀ n, AlmostSubset Y (D n) := by
  have hle : ∀ m n, m ≤ n → AlmostSubset (D n) (D m) := by
    intro m n hmn
    induction n, hmn using Nat.le_induction with
    | base => exact bm_almostSubset_refl _
    | succ k _ ih => exact bm_almostSubset_trans (hdec k) ih
  have hE : ∀ n, {x | ∀ m ≤ n, x ∈ D m}.Infinite := by
    intro n hfin
    have hdiff : (D n \ {x | ∀ m ≤ n, x ∈ D m}).Finite := by
      refine ((Set.finite_Iic n).biUnion fun m hm => hle m n hm).subset ?_
      intro x hx
      simp only [Set.mem_sdiff, Set.mem_ofPred_eq, not_forall] at hx
      obtain ⟨hxn, m, hm, hxm⟩ := hx
      exact Set.mem_biUnion hm ⟨hxn, hxm⟩
    exact hinf n ((hfin.union hdiff).subset fun x hx => by
      by_cases h : x ∈ {x | ∀ m ≤ n, x ∈ D m}
      · exact Or.inl h
      · exact Or.inr ⟨hx, h⟩)
  choose a ha hlt using fun n => (hE n).exists_gt n
  refine ⟨Set.range a, ?_, ?_⟩
  · intro hfin
    obtain ⟨B, hB⟩ := hfin.bddAbove
    exact absurd (hB (Set.mem_range_self B)) (not_le.2 (hlt B))
  · intro m
    unfold AlmostSubset
    refine ((Set.finite_Iio m).image a).subset ?_
    rintro x ⟨⟨n, rfl⟩, hx⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hn
    exact hx (ha n m (not_lt.1 hn))

/-- Every infinite set has an infinite subset with infinite complement inside it, chosen uniformly. -/
private theorem bm_exists_half : ∃ half : Set ℕ → Set ℕ, ∀ y : Set ℕ, y.Infinite →
    half y ⊆ y ∧ (half y).Infinite ∧ (y \ half y).Infinite := by
  have h : ∀ y : Set ℕ, ∃ x : Set ℕ, y.Infinite → x ⊆ y ∧ x.Infinite ∧ (y \ x).Infinite := by
    intro y
    by_cases hy : y.Infinite
    · obtain ⟨x, hxy, hs⟩ := exists_subset_splits_of_infinite hy
      exact ⟨x, fun _ => ⟨hxy, hs.1.mono Set.inter_subset_right, hs.2⟩⟩
    · exact ⟨∅, fun h => absurd h hy⟩
  choose half hhalf using h
  exact ⟨half, hhalf⟩

/-- If every value set `S a` is at least as large as the domain, there is an injective choice function. -/
private theorem bm_exists_injective_mem {α β : Type} (S : α → Set β) (hS : ∀ a, #α ≤ #(S a)) :
    ∃ g : α → β, Function.Injective g ∧ ∀ a, g a ∈ S a := by
  classical
  rcases isEmpty_or_nonempty α with hα | hα
  · exact ⟨fun a => isEmptyElim a, fun a => isEmptyElim a, fun a => isEmptyElim a⟩
  obtain ⟨a₀⟩ := hα
  obtain ⟨lo, wf, hord⟩ := Cardinal.exists_ord_eq_type_lt α
  have key : ∀ (a : α) (t : Set β), #t < #α → ∃ y, y ∈ S a ∧ y ∉ t := by
    intro a t ht
    by_contra h
    push Not at h
    exact absurd ((hS a).trans (Cardinal.mk_le_mk_of_subset h)) (not_le.2 ht)
  have hpos : #(∅ : Set β) < #α := by
    rw [Cardinal.mk_eq_zero]
    exact pos_iff_ne_zero.2 (Cardinal.mk_ne_zero_iff.2 ⟨a₀⟩)
  have : Nonempty β := ⟨(key a₀ ∅ hpos).choose⟩
  let F : ∀ a : α, (∀ b : α, b < a → β) → β := fun a rec =>
    Classical.epsilon fun y => y ∈ S a ∧ y ∉ Set.range (fun b : Set.Iio a => rec b.1 b.2)
  let g : α → β := wellFounded_lt.fix F
  have hspec : ∀ a, g a ∈ S a ∧ g a ∉ Set.range (fun b : Set.Iio a => g b.1) := by
    intro a
    have heq : g a = F a (fun b _ => g b) := wellFounded_lt.fix_eq F a
    rw [heq]
    refine Classical.epsilon_spec (key a _ ?_)
    exact Cardinal.mk_range_le.trans_lt (Cardinal.mk_Iio_lt a hord)
  refine ⟨g, ?_, fun a => (hspec a).1⟩
  intro a b hab
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact (hspec b).2 ⟨⟨a, h⟩, hab⟩
  · exact (hspec a).2 ⟨⟨b, h⟩, hab.symm⟩

/-! ### Facts about a refining shattering family of length `𝔥` -/

section Refining

variable {A : Ordinal.{0} → Set (Set ℕ)}

/-- A member of a later family that meets a member `P` of an earlier family in an infinite set is almost
contained in `P`. -/
private theorem bm_almostSubset_of_inter (hA : IsRefiningShatteringFamily shatteringNumber A)
    {ξ ξ' : Ordinal.{0}} (hle : ξ ≤ ξ') (hξ' : ξ' < shatteringNumber.ord) {a P : Set ℕ}
    (ha : a ∈ A ξ') (hP : P ∈ A ξ) (hinf : (a ∩ P).Infinite) : AlmostSubset a P := by
  rcases hle.lt_or_eq with hlt | rfl
  · obtain ⟨b, hb, hab⟩ := hA.2.2 ξ (hlt.trans hξ') ξ' hξ' hlt a ha
    by_cases hbP : b = P
    · exact hbP ▸ hab
    · have hfin : (b ∩ P).Finite := ((hA.1 ξ (hlt.trans hξ')).1.2.1.2 b hb P hP hbP)
      refine absurd ((hab.union hfin).subset ?_) hinf
      intro n hn
      by_cases hnb : n ∈ b
      · exact Or.inr ⟨hnb, hn.2⟩
      · exact Or.inl ⟨hn.1, hnb⟩
  · by_cases haP : a = P
    · exact haP ▸ bm_almostSubset_refl a
    · exact absurd ((hA.1 ξ hξ').1.2.1.2 a ha P hP haP) hinf

/-- Shattering passes to later families. -/
private theorem bm_shatters_mono (hA : IsRefiningShatteringFamily shatteringNumber A)
    {ξ ξ' : Ordinal.{0}} (hle : ξ ≤ ξ') (hξ' : ξ' < shatteringNumber.ord) {X : Set ℕ}
    (hX : Shatters (A ξ) X) : Shatters (A ξ') X := by
  obtain ⟨a, ha, a', ha', hne, hXa, hXa'⟩ := hX
  have hmad := (hA.1 ξ' hξ').1
  obtain ⟨b, hb, hbinf⟩ := bm_exists_mem_inter_infinite hmad hXa
  obtain ⟨b', hb', hbinf'⟩ := bm_exists_mem_inter_infinite hmad hXa'
  have hba : AlmostSubset b a := bm_almostSubset_of_inter hA hle hξ' hb ha
    (hbinf.mono (by intro n hn; exact ⟨hn.2, hn.1.2⟩))
  have hba' : AlmostSubset b' a' := bm_almostSubset_of_inter hA hle hξ' hb' ha'
    (hbinf'.mono (by intro n hn; exact ⟨hn.2, hn.1.2⟩))
  refine ⟨b, hb, b', hb', ?_, hbinf.mono (by intro n hn; exact ⟨hn.1.1, hn.2⟩),
    hbinf'.mono (by intro n hn; exact ⟨hn.1.1, hn.2⟩)⟩
  rintro rfl
  have hfin : (a ∩ a').Finite := (hA.1 ξ (hle.trans_lt hξ')).1.2.1.2 a ha a' ha' hne
  refine hbinf ((hba'.union hfin).subset ?_)
  intro n hn
  by_cases hna' : n ∈ a'
  · exact Or.inr ⟨hn.1.2, hna'⟩
  · exact Or.inl ⟨hn.2, hna'⟩

/-- The supremum of countably many indices below `𝔥` is below `𝔥`: otherwise the countably many
families at those indices would already form a shattering family. -/
private theorem bm_iSup_lt (hA : IsRefiningShatteringFamily shatteringNumber A) {ι : Type}
    [Countable ι] (ζ : ι → Ordinal.{0}) (hζ : ∀ i, ζ i < shatteringNumber.ord) :
    ⨆ i, ζ i < shatteringNumber.ord := by
  by_contra hge
  push Not at hge
  have hshat : IsShatteringFamily (Set.range fun i => A (ζ i)) := by
    refine ⟨?_, fun X hX => ?_⟩
    · rintro B ⟨i, rfl⟩
      exact hA.1 (ζ i) (hζ i)
    · obtain ⟨η, hη, hs⟩ := hA.2.1 X hX
      obtain ⟨i, hi⟩ := Ordinal.lt_iSup_iff.1 (hη.trans_le hge)
      exact ⟨A (ζ i), ⟨i, rfl⟩, bm_shatters_mono hA hi.le (hζ i) hs⟩
  have h1 := shatteringNumber_le_of_witness hshat
  have h2 : #(Set.range fun i => A (ζ i)) ≤ Cardinal.aleph0 :=
    Cardinal.mk_range_le.trans Cardinal.mk_le_aleph0
  have h3 : Cardinal.aleph0 < shatteringNumber :=
    aleph0_lt_and_le_continuum_pseudoIntersectionNumber.1.trans_le
      pseudoIntersectionNumber_le_shatteringNumber
  exact absurd (h1.trans h2) (not_le.2 h3)

end Refining

/-- Paths through the binary tree, most recent choice first: `bmPath f n = [f (n-1), …, f 0]`. -/
private def bmPath (f : ℕ → Bool) : ℕ → List Bool
  | 0 => []
  | n + 1 => f n :: bmPath f n

/-- The children of the nodes `l`: `true :: l` goes to `a l`, `false :: l` to `a' l`. -/
private def bmExtend (a a' : List Bool → Set ℕ) : List Bool → Set ℕ
  | [] => a []
  | true :: l => a l
  | false :: l => a' l

/-- Splitting each member of a mad family of size `𝔠` into two infinite pieces gives a mad family of size
`𝔠` which shatters every set the old family shatters, and whose members lie in `[ω]^ω`. -/
private theorem bm_split_family {B : Set (Set ℕ)} (hB : IsMADFamily B) (hBc : #B = Cardinal.continuum)
    (T : Set ℕ → Set ℕ) (hT : ∀ a ∈ B, T a ⊆ a ∧ (T a).Infinite ∧ (a \ T a).Infinite) :
    IsMADFamily (T '' B ∪ (fun a => a \ T a) '' B) ∧
      #↥(T '' B ∪ (fun a => a \ T a) '' B) = Cardinal.continuum ∧
      ∀ X, Shatters B X → Shatters (T '' B ∪ (fun a => a \ T a) '' B) X := by
  set D := T '' B ∪ (fun a => a \ T a) '' B with hD
  have hBinf : ∀ a ∈ B, a.Infinite := fun a ha => ((mem_infSubsets_nat _ _).1 (hB.2.1.1 ha)).2
  -- every member of `D` is an infinite subset of a member of `B`
  have hmemD : ∀ u ∈ D, ∃ a ∈ B, (u = T a ∨ u = a \ T a) ∧ u ⊆ a ∧ u.Infinite := by
    rintro u (⟨a, ha, rfl⟩ | ⟨a, ha, rfl⟩)
    · exact ⟨a, ha, Or.inl rfl, (hT a ha).1, (hT a ha).2.1⟩
    · exact ⟨a, ha, Or.inr rfl, Set.sdiff_subset, (hT a ha).2.2⟩
  -- an infinite piece of a member of `B` is an infinite piece of a member of `D`
  have hpiece : ∀ X, ∀ a ∈ B, (X ∩ a).Infinite → ∃ u ∈ D, u ⊆ a ∧ (X ∩ u).Infinite := by
    intro X a ha hXa
    have hcov : X ∩ a ⊆ (X ∩ T a) ∪ (X ∩ (a \ T a)) := by
      intro n hn
      by_cases hT' : n ∈ T a
      · exact Or.inl ⟨hn.1, hT'⟩
      · exact Or.inr ⟨hn.1, hn.2, hT'⟩
    rcases Set.infinite_union.1 (hXa.mono hcov) with h | h
    · exact ⟨T a, Or.inl ⟨a, ha, rfl⟩, (hT a ha).1, h⟩
    · exact ⟨a \ T a, Or.inr ⟨a, ha, rfl⟩, Set.sdiff_subset, h⟩
  have hAD : IsAlmostDisjointFamily D := by
    refine ⟨fun u hu => ?_, ?_⟩
    · obtain ⟨a, -, -, -, hu⟩ := hmemD u hu
      exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hu⟩
    · intro u hu v hv huv
      obtain ⟨a, ha, hua, hsu, -⟩ := hmemD u hu
      obtain ⟨b, hb, hvb, hsv, -⟩ := hmemD v hv
      by_cases hab : a = b
      · subst hab
        unfold AlmostDisjoint
        rcases hua with rfl | rfl <;> rcases hvb with rfl | rfl
        · exact absurd rfl huv
        · convert Set.finite_empty
          ext n
          simp
        · convert Set.finite_empty
          ext n
          simp
        · exact absurd rfl huv
      · exact (hB.2.1.2 a ha b hb hab).subset (Set.inter_subset_inter hsu hsv)
  have hinj : Set.InjOn T B := by
    intro a ha b hb hab
    by_contra hne
    refine (hT a ha).2.1 ((hB.2.1.2 a ha b hb hne).subset ?_)
    intro n hn
    exact ⟨(hT a ha).1 hn, (hT b hb).1 (hab ▸ hn)⟩
  have hcard : #D = Cardinal.continuum := by
    refine le_antisymm ?_ ?_
    · calc #D ≤ #(T '' B) + #((fun a => a \ T a) '' B) := Cardinal.mk_union_le _ _
        _ ≤ #B + #B := add_le_add Cardinal.mk_image_le Cardinal.mk_image_le
        _ = Cardinal.continuum := by
          rw [hBc]
          exact Cardinal.add_eq_self Cardinal.aleph0_le_continuum
    · calc Cardinal.continuum = #(T '' B) := by rw [Cardinal.mk_image_eq_of_injOn T B hinj, hBc]
        _ ≤ #D := Cardinal.mk_le_mk_of_subset Set.subset_union_left
  refine ⟨⟨((hB.1.image hinj).mono Set.subset_union_left), hAD, ?_⟩, hcard, ?_⟩
  · intro A' hA' hDA'
    refine (Set.Subset.antisymm ?_ hDA')
    intro y hy
    by_contra hyD
    have hyinf : y.Infinite := ((mem_infSubsets_nat _ _).1 (hA'.1 hy)).2
    obtain ⟨a, ha, hya⟩ := bm_exists_mem_inter_infinite hB hyinf
    obtain ⟨u, hu, -, hyu⟩ := hpiece y a ha hya
    have hne : y ≠ u := fun h => hyD (h ▸ hu)
    exact hyu (hA'.2 y hy u (hDA' hu) hne)
  · rintro X ⟨a, ha, a', ha', hne, hXa, hXa'⟩
    obtain ⟨u, hu, hua, hXu⟩ := hpiece X a ha hXa
    obtain ⟨u', hu', hua', hXu'⟩ := hpiece X a' ha' hXa'
    refine ⟨u, hu, u', hu', ?_, hXu, hXu'⟩
    rintro rfl
    exact hXu ((hB.2.1.2 a ha a' ha' hne).subset fun n hn => ⟨hua hn.2, hua' hn.2⟩)

/-- The claim of the book's proof: every infinite `X` meets `𝔠` members of some family of a refining
shattering family of length `𝔥` in infinite sets. The proof builds a binary tree of members of the families
along an increasing sequence of indices, each node meeting `X` in an infinite set and its two children
distinct, and takes the supremum of the indices. -/
private theorem bm_claim {A : Ordinal.{0} → Set (Set ℕ)}
    (hA : IsRefiningShatteringFamily shatteringNumber A) (X : Set ℕ) (hX : X.Infinite) :
    ∃ ξ < shatteringNumber.ord, Cardinal.continuum ≤ #{C : Set ℕ | C ∈ A ξ ∧ (C ∩ X).Infinite} := by
  classical
  set o := shatteringNumber.ord with ho
  let Good : Ordinal.{0} × (List Bool → Set ℕ) → Prop := fun s =>
    s.1 < o ∧ ∀ l, s.2 l ∈ A s.1 ∧ (s.2 l ∩ X).Infinite
  let R : Ordinal.{0} × (List Bool → Set ℕ) → Ordinal.{0} × (List Bool → Set ℕ) → Prop := fun s s' =>
    s.1 ≤ s'.1 ∧ (∀ b l, AlmostSubset (s'.2 (b :: l)) (s.2 l)) ∧
      ∀ l, s'.2 (true :: l) ≠ s'.2 (false :: l)
  have hstep : ∀ s, ∃ s', Good s → Good s' ∧ R s s' := by
    intro s
    by_cases hs : Good s
    swap
    · exact ⟨s, fun h => absurd h hs⟩
    obtain ⟨hlt, hl⟩ := hs
    have hsh0 : ∀ l : List Bool, ∃ ζ < o, Shatters (A ζ) (s.2 l ∩ X) := fun l =>
      hA.2.1 _ ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, (hl l).2⟩)
    choose ζ hζ hζs using hsh0
    set ξ' := max s.1 (⨆ l, ζ l) with hξ'def
    have hξ' : ξ' < o := max_lt hlt (bm_iSup_lt hA ζ hζ)
    have hsh : ∀ l, Shatters (A ξ') (s.2 l ∩ X) := fun l =>
      bm_shatters_mono hA ((Ordinal.le_iSup ζ l).trans (le_max_right _ _)) hξ' (hζs l)
    choose a ha a' ha' hne hai hai' using hsh
    have hchild : ∀ l, ∀ c ∈ A ξ', ((s.2 l ∩ X) ∩ c).Infinite →
        (c ∩ X).Infinite ∧ AlmostSubset c (s.2 l) := by
      intro l c hc hinf
      refine ⟨hinf.mono (by intro n hn; exact ⟨hn.2, hn.1.2⟩), ?_⟩
      exact bm_almostSubset_of_inter hA (le_max_left _ _) hξ' hc (hl l).1
        (hinf.mono (by intro n hn; exact ⟨hn.2, hn.1.1⟩))
    refine ⟨(ξ', bmExtend a a'), fun _ => ⟨⟨hξ', ?_⟩, le_max_left _ _, ?_, fun l => hne l⟩⟩
    · intro l
      rcases l with _ | ⟨b, l⟩
      · exact ⟨ha [], (hchild [] _ (ha []) (hai [])).1⟩
      · cases b
        · exact ⟨ha' l, (hchild l _ (ha' l) (hai' l)).1⟩
        · exact ⟨ha l, (hchild l _ (ha l) (hai l)).1⟩
    · intro b l
      cases b
      · exact (hchild l _ (ha' l) (hai' l)).2
      · exact (hchild l _ (ha l) (hai l)).2
  choose F hF using hstep
  obtain ⟨η, hη, a₀, ha₀, -, -, -, hXa₀, -⟩ :=
    hA.2.1 X ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hX⟩)
  let s₀ : Ordinal.{0} × (List Bool → Set ℕ) := (η, fun _ => a₀)
  have hs₀ : Good s₀ := ⟨hη, fun _ => ⟨ha₀, by rw [Set.inter_comm]; exact hXa₀⟩⟩
  let sq : ℕ → Ordinal.{0} × (List Bool → Set ℕ) := fun n => F^[n] s₀
  have hsq : ∀ n, sq (n + 1) = F (sq n) := fun n => Function.iterate_succ_apply' F n s₀
  have hgood : ∀ n, Good (sq n) := by
    intro n
    induction n with
    | zero => exact hs₀
    | succ n ih => rw [hsq]; exact (hF _ ih).1
  have hR : ∀ n, R (sq n) (sq (n + 1)) := fun n => by rw [hsq]; exact (hF _ (hgood n)).2
  set ξb := ⨆ n, (sq n).1 with hξbdef
  have hξb : ξb < o := bm_iSup_lt hA _ fun n => (hgood n).1
  have hle : ∀ n, (sq n).1 ≤ ξb := fun n => Ordinal.le_iSup (fun n => (sq n).1) n
  have hmadb : IsMADFamily (A ξb) := (hA.1 ξb hξb).1
  let node : (ℕ → Bool) → ℕ → Set ℕ := fun f n => (sq n).2 (bmPath f n)
  have hnode : ∀ f n, node f n ∈ A (sq n).1 ∧ (node f n ∩ X).Infinite := fun f n => (hgood n).2 _
  have hdec : ∀ f n, AlmostSubset (node f (n + 1)) (node f n) := fun f n => (hR n).2.1 (f n) _
  -- for each branch, a pseudo-intersection of the nodes along it
  have hY : ∀ f : ℕ → Bool, ∃ Y : Set ℕ, Y.Infinite ∧ ∀ n, AlmostSubset Y (node f n ∩ X) := by
    intro f
    refine bm_exists_pseudoIntersection (fun n => node f n ∩ X) (fun n => (hnode f n).2) ?_
    intro n
    refine (hdec f n).subset ?_
    intro k hk
    exact ⟨hk.1.1, fun h => hk.2 ⟨h, hk.1.2⟩⟩
  choose Y hYinf hYsub using hY
  have hC : ∀ f, ∃ C ∈ A ξb, (Y f ∩ C).Infinite := fun f =>
    bm_exists_mem_inter_infinite hmadb (hYinf f)
  choose C hCmem hCinf using hC
  -- the members `C f` lie almost inside the nodes along the branch `f`
  have hinter : ∀ f (Z : Set ℕ), AlmostSubset (Y f) Z → (C f ∩ Z).Infinite := by
    intro f Z hZ hfin
    refine hCinf f ((hfin.union hZ).subset ?_)
    intro k hk
    by_cases hkZ : k ∈ Z
    · exact Or.inl ⟨hk.2, hkZ⟩
    · exact Or.inr ⟨hk.1, hkZ⟩
  have hCnode : ∀ f n, AlmostSubset (C f) (node f n) := by
    intro f n
    refine bm_almostSubset_of_inter hA (hle n) hξb (hCmem f) (hnode f n).1 (hinter f _ ?_)
    exact (hYsub f n).subset fun k hk => ⟨hk.1, fun h => hk.2 h.1⟩
  have hCX : ∀ f, (C f ∩ X).Infinite := fun f =>
    hinter f X ((hYsub f 0).subset fun k hk => ⟨hk.1, fun h => hk.2 h.2⟩)
  -- distinct branches give distinct members
  have hCinj : Function.Injective C := by
    intro f f' hff'
    by_contra hne
    have hex : ∃ k, f k ≠ f' k := Function.ne_iff.1 hne
    set k := Nat.find hex with hk
    have hfk : f k ≠ f' k := Nat.find_spec hex
    have hagree : ∀ i < k, f i = f' i := fun i hi => by
      have := Nat.find_min hex hi
      push Not at this
      exact this
    have hpath : ∀ n ≤ k, bmPath f n = bmPath f' n := by
      intro n hn
      induction n with
      | zero => rfl
      | succ n ih =>
        simp only [bmPath]
        rw [hagree n (Nat.lt_of_succ_le hn), ih (Nat.le_of_succ_le hn)]
    have hnodes : node f (k + 1) ≠ node f' (k + 1) := by
      show (sq (k + 1)).2 (f k :: bmPath f k) ≠ (sq (k + 1)).2 (f' k :: bmPath f' k)
      rw [← hpath k le_rfl]
      have h2 := (hR k).2.2 (bmPath f k)
      cases hf : f k <;> cases hf' : f' k
      · exact absurd (hf.trans hf'.symm) hfk
      · exact h2.symm
      · exact h2
      · exact absurd (hf.trans hf'.symm) hfk
    have hAD := (hgood (k + 1)).2
    have hfin : (node f (k + 1) ∩ node f' (k + 1)).Finite :=
      ((hA.1 _ (hgood (k + 1)).1).1.2.1.2 _ (hAD _).1 _ (hAD _).1 hnodes)
    have h1 := hCnode f (k + 1)
    have h2 := hCnode f' (k + 1)
    rw [← hff'] at h2
    refine (hCX f).mono Set.inter_subset_left ((h1.union (h2.union hfin)).subset ?_)
    intro n hn
    by_cases ha : n ∈ node f (k + 1)
    · by_cases hb : n ∈ node f' (k + 1)
      · exact Or.inr (Or.inr ⟨ha, hb⟩)
      · exact Or.inr (Or.inl ⟨hn, hb⟩)
    · exact Or.inl ⟨hn, ha⟩
  refine ⟨ξb, hξb, ?_⟩
  have hcont : #(ℕ → Bool) = Cardinal.continuum := by
    rw [← Cardinal.power_def]
    simp
  rw [← hcont]
  exact Cardinal.mk_le_of_injective (f := fun f => (⟨C f, hCmem f, hCX f⟩ :
    {C : Set ℕ | C ∈ A ξb ∧ (C ∩ X).Infinite})) fun f f' h => hCinj (congrArg Subtype.val h)

/-- Halbeisen 9.S.base_matrix_lemma. There is a shattering family `{C ξ : ξ < 𝔥}` of subsets of `[ω]^ω`,
indexed by the ordinals below the shattering number `𝔥`, such that every infinite `X ⊆ ω` contains some
member of some `C ξ` with `ξ < 𝔥`. -/
theorem exists_shatteringFamily_base_matrix :
    ∃ C : Ordinal.{0} → Set (Set ℕ),
      IsShatteringFamily (C '' Set.Iio shatteringNumber.ord) ∧
        (∀ ξ < shatteringNumber.ord, C ξ ⊆ infSubsets (Set.univ : Set ℕ)) ∧
        ∀ X ∈ infSubsets (Set.univ : Set ℕ), ∃ ξ < shatteringNumber.ord, ∃ A ∈ C ξ, A ⊆ X := by
  classical
  set o := shatteringNumber.ord with ho
  -- a shattering family of size `𝔥`, indexed by the ordinals below `𝔥`
  have hmem : shatteringNumber ∈
      {κ : Cardinal.{0} | ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧ #H = κ} :=
    csInf_mem ⟨_, exists_shatteringFamily_card_continuum⟩
  obtain ⟨H, hH, hHcard⟩ := hmem
  have hIio : Cardinal.lift.{0} #(Set.Iio o) = Cardinal.lift.{1} #H := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord, hHcard]
    simp
  obtain ⟨e⟩ := Cardinal.lift_mk_eq'.1 hIio
  let A₀ : Ordinal.{0} → Set (Set ℕ) := fun ξ => if h : ξ < o then (e ⟨ξ, h⟩ : Set (Set ℕ)) else ∅
  have hA₀ : A₀ '' Set.Iio o = H := by
    ext B
    constructor
    · rintro ⟨ξ, hξ, rfl⟩
      simp only [A₀, dite_eq_left (show ξ < o from hξ)]
      exact (e ⟨ξ, hξ⟩).2
    · intro hB
      refine ⟨(e.symm ⟨B, hB⟩).1, (e.symm ⟨B, hB⟩).2, ?_⟩
      simp only [A₀, dite_eq_left (show (e.symm ⟨B, hB⟩).1 < o from (e.symm ⟨B, hB⟩).2)]
      simp
  obtain ⟨A, hA, -⟩ := exists_refining_shattering_family_refining A₀ (hA₀ ▸ hH) (hA₀ ▸ hHcard)
  -- the sets meeting `𝔠` members of `A ξ` in infinite sets, with an injective choice of such a member
  let 𝒳 : Ordinal.{0} → Set (Set ℕ) := fun ξ => {X | X ∈ infSubsets (Set.univ : Set ℕ) ∧
    Cardinal.continuum ≤ #{C : Set ℕ | C ∈ A ξ ∧ (C ∩ X).Infinite}}
  have hinj : ∀ ξ, ∃ g : 𝒳 ξ → Set ℕ, Function.Injective g ∧
      ∀ X : 𝒳 ξ, g X ∈ {C : Set ℕ | C ∈ A ξ ∧ (C ∩ X.1).Infinite} := by
    intro ξ
    refine bm_exists_injective_mem (fun X : 𝒳 ξ => {C : Set ℕ | C ∈ A ξ ∧ (C ∩ X.1).Infinite}) ?_
    intro X
    exact ((Cardinal.mk_le_mk_of_subset (show 𝒳 ξ ⊆ infSubsets (Set.univ : Set ℕ) from
      fun Y hY => hY.1)).trans mk_infSubsets_le_continuum).trans X.2.2
  choose g hginj hgmem using hinj
  obtain ⟨half, hhalf⟩ := bm_exists_half
  -- the piece of each member: inside the chosen set when the member is chosen
  let T : Ordinal.{0} → Set ℕ → Set ℕ := fun ξ a =>
    if h : ∃ X : 𝒳 ξ, g ξ X = a then half (a ∩ h.choose.1) else half a
  let C : Ordinal.{0} → Set (Set ℕ) := fun ξ => T ξ '' A ξ ∪ (fun a => a \ T ξ a) '' A ξ
  have hT : ∀ ξ < o, ∀ a ∈ A ξ, T ξ a ⊆ a ∧ (T ξ a).Infinite ∧ (a \ T ξ a).Infinite := by
    intro ξ hξ a ha
    simp only [T]
    split_ifs with h
    · have hsp := h.choose_spec
      have hm := hgmem ξ h.choose
      rw [hsp] at hm
      obtain ⟨h1, h2, h3⟩ := hhalf _ hm.2
      exact ⟨h1.trans Set.inter_subset_left, h2,
        h3.mono (Set.sdiff_subset_sdiff_left Set.inter_subset_left)⟩
    · exact hhalf a ((mem_infSubsets_nat _ _).1 ((hA.1 ξ hξ).1.2.1.1 ha)).2
  have hTX : ∀ ξ, ∀ X : 𝒳 ξ, T ξ (g ξ X) ⊆ X.1 := by
    intro ξ X
    have h : ∃ Y : 𝒳 ξ, g ξ Y = g ξ X := ⟨X, rfl⟩
    simp only [T, dite_eq_left h]
    have hc : h.choose = X := hginj ξ h.choose_spec
    rw [hc]
    exact ((hhalf _ (hgmem ξ X).2).1).trans Set.inter_subset_right
  have hsplit : ∀ ξ < o, IsMADFamily (C ξ) ∧ #(C ξ) = Cardinal.continuum ∧
      ∀ X, Shatters (A ξ) X → Shatters (C ξ) X := fun ξ hξ =>
    bm_split_family (hA.1 ξ hξ).1 (hA.1 ξ hξ).2 (T ξ) (hT ξ hξ)
  refine ⟨C, ⟨?_, fun X hX => ?_⟩, fun ξ hξ => (hsplit ξ hξ).1.2.1.1, fun X hX => ?_⟩
  · rintro B ⟨ξ, hξ, rfl⟩
    exact ⟨(hsplit ξ hξ).1, (hsplit ξ hξ).2.1⟩
  · obtain ⟨ξ, hξ, hs⟩ := hA.2.1 X hX
    exact ⟨C ξ, ⟨ξ, hξ, rfl⟩, (hsplit ξ hξ).2.2 X hs⟩
  · obtain ⟨ξ, hξ, hc⟩ := bm_claim hA X ((mem_infSubsets_nat _ _).1 hX).2
    let X' : 𝒳 ξ := ⟨X, hX, hc⟩
    exact ⟨ξ, hξ, T ξ (g ξ X'), Or.inl ⟨g ξ X', (hgmem ξ X').1, rfl⟩, hTX ξ X'⟩

end Halbeisen

end S_base_matrix_lemma

section RR063

/-!
## Halbeisen, Related Result 63: the tower number

This file states the claims of Related Result 63 about towers and the tower number `𝔱`. A tower is
a family of infinite subsets of `ω` indexed by an ordinal, whose members are almost decreasing and
which has no pseudo-intersection; the tower number is the least cardinality of such an index type.
The book's definition asks for the equivalence `T_β ⊆* T_α ↔ α < β` for all indices, which is false
for `α = β`; the Lean definition states it for distinct indices, which is the evident intent (see
the docstring of `IsTower`). The claims are stated under the hypothesis that a tower exists, because
the least cardinality of an empty collection is a junk value. The book's historical remark about the status of
`𝔭 < 𝔱` is not a formal claim and is not stated here. The result that `𝔭 = 𝔱` is stated as the book
gives it (credited to Malliaris and Shelah), not proved.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- A tower of height `o`: a family `T` indexed by the ordinal `o`, whose members are infinite subsets
of `ω`, such that for distinct indices `α` and `β` the set `T β` is almost contained in `T α` exactly
when `α < β`, and which has no pseudo-intersection. Halbeisen, Related Result 63 (the tower). The book
states the equivalence for all indices, which fails when `α = β`; we assume it for distinct indices. -/
def IsTower {o : Ordinal.{0}} (T : o.ToType → Set ℕ) : Prop :=
  (∀ α, T α ∈ infSubsets (Set.univ : Set ℕ)) ∧
    (∀ α β, α ≠ β → (AlmostSubset (T β) (T α) ↔ α < β)) ∧
    ¬ HasPseudoIntersection (Set.range T)

-- LOCAL DEF
/-- Some tower exists, of some ordinal height. Halbeisen, Related Result 63. -/
def HasTower : Prop :=
  ∃ (o : Ordinal.{0}) (T : o.ToType → Set ℕ), IsTower T

-- LOCAL DEF
/-- The tower number: the least cardinality of the index type of a tower. Halbeisen, Related Result 63
(the tower number `𝔱`); its value is meaningful when a tower exists. -/
noncomputable def towerNumber : Cardinal.{0} :=
  sInf {κ | ∃ (o : Ordinal.{0}) (T : o.ToType → Set ℕ), IsTower T ∧ Cardinal.mk o.ToType = κ}

/-- Halbeisen, Related Result 63. Obviously the pseudo-intersection number is at most the tower number:
whenever a tower exists, `𝔭 ≤ 𝔱`. -/
def RelatedResult.pseudoIntersectionNumber_le_towerNumber : Prop :=
  HasTower → pseudoIntersectionNumber ≤ towerNumber

/-- Halbeisen, Related Result 63. The pseudo-intersection number equals the tower number, whenever a
tower exists. The book attributes this equality to Malliaris and Shelah and does not prove it. -/
def RelatedResult.pseudoIntersectionNumber_eq_towerNumber : Prop :=
  HasTower → pseudoIntersectionNumber = towerNumber

end Halbeisen

end RR063

section RR064

/-!
## Halbeisen, Related Result 64: a chain of continuum many infinite sets of naturals

This file records the claims of the Related Result that builds, from an enumeration of the rationals, a family
of `𝔠` infinite subsets of `ω` that is a chain under strict inclusion, and then states the general remark that
every infinite set has a chain of strict inclusions in its power set larger than itself. The cut sets are the
local definition `rationalCut`: the set of indices of enumerated rationals that lie below a given real. The
enumeration is a parameter of each claim, and the claims are stated for every bijection from `ω` onto the
rationals, which covers the book's fixed enumeration. The book's "one can show" remark is stated as a claim,
with its proof left out, as in the book. Nothing here is proved in this formalization.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 64 (local notion). For an enumeration `q` of the rationals and a real `r`, the
set of indices `n` with `q n ≤ r`; this is the book's set `C_r`. -/
def rationalCut (q : ℕ → ℚ) (r : ℝ) : Set ℕ :=
  {n | (q n : ℝ) ≤ r}

/-- Halbeisen, Related Result 64, first claim. For an enumeration of the rationals and reals `r₀ < r₁`, the
cut set at `r₀` is strictly contained in the cut set at `r₁`, and the difference of the two is countably
infinite. -/
def RelatedResult.rationalCut_strict_subset_and_difference_countably_infinite : Prop :=
  ∀ q : ℕ → ℚ, Function.Bijective q → ∀ r₀ r₁ : ℝ, r₀ < r₁ →
    rationalCut q r₀ ⊂ rationalCut q r₁ ∧
      Cardinal.mk ↥(rationalCut q r₁ \ rationalCut q r₀) = Cardinal.aleph0

/-- Halbeisen, Related Result 64, second claim. For an enumeration of the rationals, the family of all cut
sets consists of infinite subsets of `ω`, is totally ordered by strict inclusion, and has exactly `𝔠`
members. -/
def RelatedResult.rationalCut_family_chain_in_infSubsets_of_size_continuum : Prop :=
  ∀ q : ℕ → ℚ, Function.Bijective q →
    Set.range (rationalCut q) ⊆ infSubsets (Set.univ : Set ℕ) ∧
      IsChain (· ⊂ ·) (Set.range (rationalCut q)) ∧
        Cardinal.mk ↥(Set.range (rationalCut q)) = 𝔠

/-- Halbeisen, Related Result 64, general remark. For every infinite set `M`, the power set of `M` ordered by
strict inclusion contains a chain whose cardinality is strictly greater than that of `M`. -/
def RelatedResult.powerset_chain_larger_than_base : Prop :=
  ∀ (M : Type u) [Infinite M], ∃ L : Set (Set M),
    IsChain (· ⊂ ·) L ∧ Cardinal.mk M < Cardinal.mk ↥L

end Halbeisen

end RR064

section RR065

/-!
## Halbeisen, Related Result 65: the σ-reaping number

This file records the claims of the Related Result that introduces the σ-reaping number `𝔯_σ`. A family of
infinite sets is σ-reaping when no countable family of sets splits every member of it. The glossary of
Chapter 9 has no entry for this notion, and only this Related Result uses it, so the notion and the number
built from it are local definitions here. The book's remark that `𝔯 ≤ 𝔯_σ` is obvious is stated as a
Related Result; it is not proved in this formalization. The book's open question, whether `𝔯 = 𝔯_σ` is
provable in ZFC, and its literature pointers are not stated.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 65 (local notion). A σ-reaping family is a subfamily `R` of `[ω]^ω` for which
no countable family of sets `X` has the property that every member of `R` is split by some member of `X`.
Splitting already forces the splitting set to be infinite, so no restriction on the members of `X` is needed. -/
def IsSigmaReapingFamily (R : Set (Set ℕ)) : Prop :=
  R ⊆ infSubsets (Set.univ : Set ℕ) ∧
    ¬ ∃ X : Set (Set ℕ), X.Countable ∧ ∀ y ∈ R, ∃ x ∈ X, Splits x y

-- LOCAL DEF
/-- Halbeisen, Related Result 65 (local notion). The σ-reaping number `𝔯_σ` is the least cardinality of a
σ-reaping family, defined as an infimum in the same way as the glossary's reaping number. -/
noncomputable def sigmaReapingNumber : Cardinal.{0} :=
  sInf {κ | ∃ R : Set (Set ℕ), IsSigmaReapingFamily R ∧ #R = κ}

/-- Halbeisen, Related Result 65. The reaping number is at most the σ-reaping number. The book calls this
obvious: every σ-reaping family is a reaping family, since a single set is a countable family. -/
def RelatedResult.reapingNumber_le_sigmaReapingNumber : Prop :=
  reapingNumber ≤ sigmaReapingNumber

end Halbeisen

end RR065

section RR066

/-!
## Halbeisen, Related Result 66: the independence number and the homogeneity number

This file records the claims of the Related Result that compares the independence number `𝔦` with the
homogeneity number `𝔥𝔬𝔪`. The bounds `max{𝔯, 𝔡} ≤ 𝔥𝔬𝔪` and `max{𝔯, 𝔡} ≤ 𝔦` are recalled from earlier
results of the chapter, and the Lean states them as claims without proof. The identity
`𝔥𝔬𝔪 = max{𝔯_σ, 𝔡}` is a cited result of Blass. The σ-reaping number `𝔯_σ` is taken from the local
definitions of Related Result 65, which is imported. The cofinality of the meagre ideal, which the book
defines in a later Related Result, is a local definition here, read on the reals `ℝ`. The
bound `max{𝔯, cof(𝓜)} ≤ 𝔦` is stated in that reading. The claim that `𝔥𝔬𝔪 < 𝔦` is consistent with ZFC,
the models in which `𝔡 = 𝔯_σ = ω₁` and `cof(𝓜) = 𝔠` hold, and the open question whether `𝔦 < 𝔥𝔬𝔪` is
consistent are not stated: the first two are consistency and model constructions, and the last is an
open problem. The implication that `𝔦 < 𝔥𝔬𝔪` would give `𝔯 < 𝔯_σ` is stated.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 66 (local notion). The cofinality of the meagre ideal `𝓜 ⊆ P(ℝ)`: the
least cardinality of a family of meagre subsets of `ℝ` such that every meagre subset of `ℝ` lies in some
member of the family. The book defines this notion in Related Result 161, for ideals on the reals, so the
reading on `ℝ` (with Mathlib's `IsMeagre`) is the book's. No glossary defines `cof(𝓜)`, so it stays local.
Chapter 22's glossary takes the meagre ideal on the Baire space `ℕ → ℕ` instead (`meagreSets`); the cofinality
of that ideal is the same cardinal, by the standard correspondence between the meagre ideals of the two spaces,
but the two definitions are different statements in Lean. -/
noncomputable def meagreCofinality : Cardinal.{0} :=
  sInf {κ | ∃ C : Set (Set ℝ), (∀ c ∈ C, IsMeagre c) ∧
    (∀ m : Set ℝ, IsMeagre m → ∃ c ∈ C, m ⊆ c) ∧ #C = κ}

/-- Halbeisen, Related Result 66. The maximum of the reaping number and the dominating number is at most the
homogeneity number. This is recalled from an earlier theorem of the chapter. -/
def RelatedResult.max_reaping_dominating_le_homogeneity : Prop :=
  max reapingNumber dominatingNumber ≤ homogeneityNumber

/-- Halbeisen, Related Result 66. The maximum of the reaping number and the dominating number is at most the
independence number. This is recalled from an earlier theorem of the chapter. -/
def RelatedResult.max_reaping_dominating_le_independence : Prop :=
  max reapingNumber dominatingNumber ≤ independenceNumber

/-- Halbeisen, Related Result 66 (cited from Blass). The homogeneity number equals the maximum of the
σ-reaping number and the dominating number. The book cites Blass for this identity and does not prove it. -/
def RelatedResult.homogeneity_eq_max_sigmaReaping_dominating : Prop :=
  homogeneityNumber = max sigmaReapingNumber dominatingNumber

/-- Halbeisen, Related Result 66. Whenever the reaping number equals the σ-reaping number, the homogeneity
number is at most the independence number. In the book this is stated for every model of set theory, so the
Lean statement is the corresponding implication. -/
def RelatedResult.homogeneity_le_independence_of_reaping_eq_sigmaReaping : Prop :=
  reapingNumber = sigmaReapingNumber → homogeneityNumber ≤ independenceNumber

/-- Halbeisen, Related Result 66 (cited from Balcar, Hernández-Hernández and Hrušák). The maximum of the
reaping number and the cofinality of the meagre ideal is at most the independence number. -/
def RelatedResult.max_reaping_meagreCofinality_le_independence : Prop :=
  max reapingNumber meagreCofinality ≤ independenceNumber

/-- Halbeisen, Related Result 66. If the independence number is strictly below the homogeneity number, then
the reaping number is strictly below the σ-reaping number. The book states this implication as a
consequence of the bounds above; whether the hypothesis is consistent is an open question, which is not
stated here. -/
def RelatedResult.reaping_lt_sigmaReaping_of_independence_lt_homogeneity : Prop :=
  independenceNumber < homogeneityNumber → reapingNumber < sigmaReapingNumber

end Halbeisen

end RR066

section RR067

/-!
## Halbeisen, Related Result 67: Combinatorial properties of maximal almost disjoint families

This file records the claim of the Related Result that, under the Continuum Hypothesis, some mad family is
also a σ-set. The book's σ-sets are sets of reals, while a mad family is a family of subsets of `ω`; to view
it as a set of reals we use the local map `cantorEmbedding`, which sends a subset of `ω` to the real whose
ternary digits are `2` at the places it contains and `0` elsewhere. The notion of σ-set is the local
definition `IsSigmaSet`: an uncountable set of reals in which every relatively Borel subset is relatively
`G_δ`. The book's remark that Brendle and Piper also discuss related results under Martin's Axiom is a
literature pointer and is not stated. Nothing here is proved in this formalization.

Reading choice: the book does not say how a family of subsets of `ω` is regarded as a set of reals. We fix the
ternary-digit map above. Its image is the Cantor set, so the notion of σ-set for the image is the one for the
Cantor set inside `ℝ`.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
/-- Halbeisen, Related Result 67 (local notion). The real whose ternary expansion has digit `2` at the
places `n` in `x` and digit `0` at all other places. -/
noncomputable def cantorEmbedding (x : Set ℕ) : ℝ :=
  ∑' n : ℕ, x.indicator (fun _ => (2 : ℝ)) n / 3 ^ (n + 1)

-- LOCAL DEF
/-- Halbeisen, Related Result 67 (local notion). A σ-set is an uncountable set of reals in which every
relatively Borel subset is relatively `G_δ`: each subset `Y` of `X` of the form `X ∩ B` with `B` a Borel set
of `ℝ` also has the form `X ∩ G` with `G` a `G_δ` set of `ℝ`. -/
def IsSigmaSet (X : Set ℝ) : Prop :=
  ¬ X.Countable ∧
    ∀ Y : Set ℝ, (∃ B : Set ℝ, @MeasurableSet ℝ (borel ℝ) B ∧ Y = X ∩ B) →
      ∃ G : Set ℝ, IsGδ G ∧ Y = X ∩ G

/-- Halbeisen, Related Result 67. Under the Continuum Hypothesis there is a mad family of subsets of `ω`
whose image under `cantorEmbedding` is a σ-set of reals. The mad family is infinite and almost disjoint, as
the glossary's `IsMADFamily` requires. -/
def RelatedResult.ch_implies_mad_family_sigma_set : Prop :=
  CH → ∃ A : Set (Set ℕ), IsMADFamily A ∧ IsSigmaSet (cantorEmbedding '' A)

end Halbeisen

end RR067

section RR069

/-!
## Halbeisen, Related Result 69: partitions into closed sets

The cardinal `closedPartitionNumber` is the least size of an uncountable partition of the space `ℕ → Fin 2`
into nonempty pairwise disjoint closed sets. The related result records four claims about it: that it does
not depend on which uncountable Polish space is partitioned; that it does not depend on whether the pieces
are required to be closed, compact, or countable unions of closed sets; and that it is at least the dominating
number. The Polish spaces are Mathlib's `PolishSpace`, which is equivalent to the book's description (separable
and completely metrisable, hence homeomorphic to a complete metric space with a countable dense subset). The
countable unions of closed sets are the local predicate `IsFSigmaSet`. Partitions are total: a partition is a
set of subsets of the space, and `Cardinal.mk` counts its members. The statements about forcing models, the
consistency of `d < 𝔞_T`, and the statement that `𝔞_T = ω₁` holds in the random model are not stated: they are
claims about models and consistency, which this formalization does not treat. The independence of the kind of
piece is stated for every uncountable Polish space, which is the stronger of the two readings the book's
sentence admits; the other reads it as concerning only `ℕ → Fin 2`, and is weaker.
-/

namespace Halbeisen

open Set
open scoped Cardinal

universe u

-- LOCAL DEF
/-- A partition of `X` into sets with the property `Good`: every member is nonempty and has `Good`, distinct
members are disjoint, and the members cover `X`. -/
def IsPartitionInto {X : Type u} (P : Set (Set X)) (Good : Set X → Prop) : Prop :=
  (∀ A ∈ P, Good A ∧ A.Nonempty) ∧ (∀ A ∈ P, ∀ B ∈ P, A ≠ B → Disjoint A B) ∧ ⋃₀ P = univ

-- LOCAL DEF
/-- A set that is a countable union of closed sets, in an arbitrary topological space. On the Baire space
`ℕ → ℕ` this is the same notion as Chapter 22's glossary `IsFSigma` (also countable unions of closed sets);
that one is defined only on `ℕ → ℕ`, so the general form stays local here. -/
def IsFSigmaSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ A = ⋃ n, F n

-- LOCAL DEF
/-- The least cardinality of an uncountable partition of `X` into sets with the property `Good`. -/
noncomputable def minPartitionSize {X : Type u} (Good : Set X → Prop) : Cardinal.{u} :=
  sInf {κ | ∃ P : Set (Set X), IsPartitionInto P Good ∧ ¬ P.Countable ∧ Cardinal.mk P = κ}

-- LOCAL DEF
/-- The cardinal `𝔞_T`: the least size of an uncountable partition of `ℕ → Fin 2` into nonempty disjoint
closed sets. -/
noncomputable def closedPartitionNumber : Cardinal.{0} :=
  minPartitionSize (fun A : Set (ℕ → Fin 2) => IsClosed A)

/-- Halbeisen, Related Result 69. For every uncountable Polish space `X`, the least size of an uncountable
partition of `X` into closed sets equals `𝔞_T`, which is defined on `ℕ → Fin 2`; the cardinal on the left
is lifted to the universe of `X`. -/
def RelatedResult.closedPartitionNumber_independent_of_space : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [PolishSpace X], ¬ Countable X →
    Cardinal.lift.{u} closedPartitionNumber = minPartitionSize (fun A : Set X => IsClosed A)

/-- Halbeisen, Related Result 69. For every uncountable Polish space `X`, the least size of an uncountable
partition of `X` into compact sets, and the least size of an uncountable partition of `X` into countable
unions of closed sets, both equal `𝔞_T`. -/
def RelatedResult.closedPartitionNumber_independent_of_kind : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [PolishSpace X], ¬ Countable X →
    Cardinal.lift.{u} closedPartitionNumber = minPartitionSize (fun A : Set X => IsCompact A) ∧
    Cardinal.lift.{u} closedPartitionNumber = minPartitionSize (fun A : Set X => IsFSigmaSet A)

/-- Halbeisen, Related Result 69. The dominating number is at most `𝔞_T`. -/
def RelatedResult.dominatingNumber_le_closedPartitionNumber : Prop :=
  dominatingNumber ≤ closedPartitionNumber

end Halbeisen

end RR069

section RR070

/-!
## Halbeisen, Related Result 70: eventually different families and their relatives

This file records the claims of the Related Result about eventually different families, eventually different
families of permutations and cofinitary groups, and the three cardinal characteristics that are the least sizes
of their maximal members. The chapter glossary has none of these notions, so they are defined here in local
definitions. The meagre ideal is taken on the Baire space `ℕ → ℕ`, with the product topology on the discrete
`ℕ`, which is the space of the book's own meagre ideal in Chapter 22: a meagre set is Chapter 22's glossary
notion `IsBaireMeagre` (imported). The uniformity number of that ideal is the local `nonMeagreNumber`, since no
glossary defines it. The book's general definition of the uniformity number (Related Result 161) is phrased
for ideals on the reals; the reading on `ℕ → ℕ` is kept here, and gives the same cardinal by the standard
correspondence between the meagre ideals of the two spaces. Three inequalities `non(𝓜) ≤ 𝔞ₑ, 𝔞ₚ, 𝔞_g` are stated, each as a Related Result claim,
together with the observation that a non-identity element of a cofinitary group has only finitely many fixed
points. The Related Result's claims about random and template models, its open problems and its pointer to the
literature on cofinitary groups are not stated here.

The minimal sizes are defined as infima of sets of cardinals. Each such set is nonempty in ZFC: a maximal family
of each kind exists by Zorn's lemma, and the whole Baire space is not meagre by the Baire category theorem. So
each infimum is the least member of its set.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- An eventually different family of functions `ℕ → ℕ`: any two distinct members agree in only finitely
many places. -/
def IsEventuallyDifferent (F : Set (ℕ → ℕ)) : Prop :=
  ∀ f ∈ F, ∀ g ∈ F, f ≠ g → {n : ℕ | f n = g n}.Finite

-- LOCAL DEF
/-- An eventually different family of permutations of `ℕ`: a set of permutations any two distinct members of
which agree in only finitely many places. -/
def IsEventuallyDifferentPermFamily (F : Set (Equiv.Perm ℕ)) : Prop :=
  ∀ σ ∈ F, ∀ τ ∈ F, σ ≠ τ → {n : ℕ | σ n = τ n}.Finite

-- LOCAL DEF
/-- A cofinitary group: an eventually different family of permutations that contains the identity and is closed
under composition and under inverses. -/
def IsCofinitaryGroup (G : Set (Equiv.Perm ℕ)) : Prop :=
  IsEventuallyDifferentPermFamily G ∧ (1 : Equiv.Perm ℕ) ∈ G ∧
    (∀ σ ∈ G, ∀ τ ∈ G, σ * τ ∈ G) ∧ (∀ σ ∈ G, σ⁻¹ ∈ G)

-- LOCAL DEF
/-- A maximal eventually different family of functions: an eventually different family that no strictly larger
eventually different family contains. -/
def IsMaximalEventuallyDifferent (F : Set (ℕ → ℕ)) : Prop :=
  IsEventuallyDifferent F ∧ ∀ G : Set (ℕ → ℕ), IsEventuallyDifferent G → F ⊆ G → G = F

-- LOCAL DEF
/-- A maximal eventually different family of permutations: an eventually different family of permutations that
no strictly larger one contains. -/
def IsMaximalEventuallyDifferentPerm (F : Set (Equiv.Perm ℕ)) : Prop :=
  IsEventuallyDifferentPermFamily F ∧
    ∀ G : Set (Equiv.Perm ℕ), IsEventuallyDifferentPermFamily G → F ⊆ G → G = F

-- LOCAL DEF
/-- A maximal cofinitary group: a cofinitary group that no strictly larger cofinitary group contains. -/
def IsMaximalCofinitaryGroup (G : Set (Equiv.Perm ℕ)) : Prop :=
  IsCofinitaryGroup G ∧ ∀ H : Set (Equiv.Perm ℕ), IsCofinitaryGroup H → G ⊆ H → H = G

-- LOCAL DEF
/-- The uniformity number `non(𝓜)` of the meagre ideal on the Baire space: the least cardinality of a subset
that is not meagre (`IsBaireMeagre`, Chapter 22's glossary). This is the reading on `ℕ → ℕ`; the reading on
the reals is a different statement in Lean, with the same value by a standard fact. No glossary defines
`non(𝓜)`, so it stays local. -/
noncomputable def nonMeagreNumber : Cardinal.{0} :=
  sInf {κ | ∃ X : Set (ℕ → ℕ), ¬ IsBaireMeagre X ∧ #X = κ}

-- LOCAL DEF
/-- The number `𝔞ₑ`: the least cardinality of a maximal eventually different family of functions. -/
noncomputable def eventuallyDifferentNumber : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (ℕ → ℕ), IsMaximalEventuallyDifferent F ∧ #F = κ}

-- LOCAL DEF
/-- The number `𝔞ₚ`: the least cardinality of a maximal eventually different family of permutations. -/
noncomputable def eventuallyDifferentPermNumber : Cardinal.{0} :=
  sInf {κ | ∃ F : Set (Equiv.Perm ℕ), IsMaximalEventuallyDifferentPerm F ∧ #F = κ}

-- LOCAL DEF
/-- The number `𝔞_g`: the least cardinality of a maximal cofinitary group. -/
noncomputable def cofinitaryGroupNumber : Cardinal.{0} :=
  sInf {κ | ∃ G : Set (Equiv.Perm ℕ), IsMaximalCofinitaryGroup G ∧ #G = κ}

/-- Halbeisen, Related Result 70. The uniformity number of the meagre ideal is at most the least size of a
maximal eventually different family of functions. -/
def RelatedResult.non_meagre_le_eventuallyDifferentNumber : Prop :=
  nonMeagreNumber ≤ eventuallyDifferentNumber

/-- Halbeisen, Related Result 70. The uniformity number of the meagre ideal is at most the least size of a
maximal eventually different family of permutations. -/
def RelatedResult.non_meagre_le_eventuallyDifferentPermNumber : Prop :=
  nonMeagreNumber ≤ eventuallyDifferentPermNumber

/-- Halbeisen, Related Result 70. The uniformity number of the meagre ideal is at most the least size of a
maximal cofinitary group. -/
def RelatedResult.non_meagre_le_cofinitaryGroupNumber : Prop :=
  nonMeagreNumber ≤ cofinitaryGroupNumber

/-- Halbeisen, Related Result 70. In a cofinitary group, every element other than the identity fixes only finitely
many points. This follows from the definition, since such an element and the identity are distinct members of
the family and so agree in only finitely many places. -/
def RelatedResult.cofinitary_nonidentity_finitely_many_fixed_points : Prop :=
  ∀ G : Set (Equiv.Perm ℕ), IsCofinitaryGroup G → ∀ g ∈ G, g ≠ 1 → {n : ℕ | g n = n}.Finite

end Halbeisen

end RR070

section RR071

/-!
## Halbeisen, Related Result 71: spectra of maximal families

This file translates the claims of Related Result 71 of Chapter 9. The spectrum of the mad families,
the set of their cardinalities, is a local definition here, since the glossary has no such notion.
The book also introduces the spectra of two other maximal families, uncountable partitions of Cantor
space into nonempty closed sets and Van Douwen families. Their definitions are local too, written
directly in terms of Mathlib's product topology on `ℕ → Fin 2` (a discrete `Fin 2` in each coordinate)
and in terms of the book's relations on functions `ℕ → ℕ`. The notion "closed under singular limits"
is not defined in the book, so it is a local definition too, using the glossary's singular cardinals.

The stated claims are: the spectrum of mad families contains the continuum, the continuum has
cofinality greater than `ω`, a spectrum of mad families has a largest member of uncountable
cofinality, and three spectra (of mad families, of partitions and of Van Douwen families) are closed
under singular limits. The claims are cited from the literature and are not proved here. The
consistency results of the related result (Hechler's realisation of spectra, the Shelah and Spinas
theorem under extra hypotheses, Brendle's singular mad families) are model constructions and are not
formalised; the closing heuristic remark makes no definite claim beyond the cited results.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- The spectrum of maximal almost disjoint families: the set of cardinalities of mad families of
subsets of `ω`. Local to Related Result 71. -/
def almostDisjointSpectrum : Set Cardinal.{0} :=
  {κ | ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = κ}

-- LOCAL DEF
/-- A partition of Cantor space `ℕ → Fin 2` into nonempty closed sets: its members are nonempty, closed
in the product topology, pairwise disjoint, and cover the whole space. Local to Related Result 71. -/
def IsClosedPartitionOfCantorSpace (P : Set (Set (ℕ → Fin 2))) : Prop :=
  (∀ x ∈ P, x.Nonempty ∧ IsClosed x) ∧ (∀ x ∈ P, ∀ y ∈ P, x ≠ y → Disjoint x y) ∧ ⋃₀ P = Set.univ

-- LOCAL DEF
/-- The spectrum of uncountable partitions of Cantor space into nonempty closed sets: the set of
cardinalities of such partitions that are not countable. Local to Related Result 71. -/
def partitionSpectrum : Set Cardinal.{0} :=
  {κ | ∃ P : Set (Set (ℕ → Fin 2)), IsClosedPartitionOfCantorSpace P ∧ ¬ P.Countable ∧ #P = κ}

-- LOCAL DEF
/-- A family of functions `ω → ω` is eventually different when distinct members agree at only finitely
many places. Local to Related Result 71. -/
def IsEventuallyDifferentFamily (F : Set (ℕ → ℕ)) : Prop :=
  ∀ f ∈ F, ∀ g ∈ F, f ≠ g → {n | f n = g n}.Finite

-- LOCAL DEF
/-- An eventually different family is maximal eventually different when no function outside it agrees
with every member of it at only finitely many places. Local to Related Result 71. -/
def IsMaximalEventuallyDifferentFamily (F : Set (ℕ → ℕ)) : Prop :=
  IsEventuallyDifferentFamily F ∧ ∀ g : ℕ → ℕ, (∀ f ∈ F, f ≠ g → {n | f n = g n}.Finite) → g ∈ F

-- LOCAL DEF
/-- A family of functions `ω → ω` is maximal with respect to infinite partial functions when every
function `p` defined on an infinite set `A` agrees with some member of the family at infinitely many
points of `A`; otherwise `p` could be added to the family while keeping it eventually different.
Local to Related Result 71. -/
def IsMaximalForInfinitePartialFunctions (F : Set (ℕ → ℕ)) : Prop :=
  ∀ A : Set ℕ, A.Infinite → ∀ p : ℕ → ℕ, ∃ f ∈ F, {n | n ∈ A ∧ f n = p n}.Infinite

-- LOCAL DEF
/-- A Van Douwen family is a family that is both maximal eventually different and maximal with respect
to infinite partial functions (the two conditions defined just above). Local to Related Result 71. -/
def IsVanDouwenFamily (F : Set (ℕ → ℕ)) : Prop :=
  IsMaximalEventuallyDifferentFamily F ∧ IsMaximalForInfinitePartialFunctions F

-- LOCAL DEF
/-- The spectrum of Van Douwen families: the set of their cardinalities. Local to Related Result 71. -/
def vanDouwenSpectrum : Set Cardinal.{0} :=
  {κ | ∃ F : Set (ℕ → ℕ), IsVanDouwenFamily F ∧ #F = κ}

-- LOCAL DEF
/-- A set `C` of cardinals is closed under singular limits when every singular cardinal that is the
supremum of the members of `C` below it belongs to `C`. The book uses the phrase without defining it;
this is the usual reading. Local to Related Result 71. -/
def IsClosedUnderSingularLimits (C : Set Cardinal.{0}) : Prop :=
  ∀ μ : Cardinal.{0}, IsSingularCardinal μ → sSup (C ∩ Set.Iio μ) = μ → μ ∈ C

/-- Halbeisen, Related Result 71. The spectrum of mad families contains the continuum. Stated, not
proved (the existence of a mad family of cardinality the continuum is a result of the chapter). -/
def RelatedResult.continuum_mem_almostDisjointSpectrum : Prop :=
  Cardinal.continuum.{0} ∈ almostDisjointSpectrum

/-- Halbeisen, Related Result 71. The continuum has cofinality greater than `ω`. Stated, not proved
(this is König's theorem). -/
def RelatedResult.continuum_cofinality_gt_aleph0 : Prop :=
  Cardinal.aleph0.{0} < Ordinal.cof.{0} (Cardinal.continuum.{0}).ord

/-- Halbeisen, Related Result 71. The spectrum of mad families has a greatest member, and that member
has uncountable cofinality; so the first assumption of Shelah and Spinas is necessary. Stated, not
proved. -/
def RelatedResult.first_assertion_necessary : Prop :=
  ∃ m : Cardinal.{0}, IsGreatest almostDisjointSpectrum m ∧ Cardinal.aleph0.{0} < Ordinal.cof.{0} m.ord

/-- Halbeisen, Related Result 71 (Hechler, Theorem 3.1). The spectrum of mad families is closed under
singular limits. Stated, not proved. -/
def RelatedResult.almostDisjointSpectrum_closed_under_singular_limits : Prop :=
  IsClosedUnderSingularLimits almostDisjointSpectrum

/-- Halbeisen, Related Result 71 (Brian, Corollary 2.7). The spectrum of uncountable partitions of
Cantor space into nonempty closed sets is closed under singular limits. Stated, not proved. -/
def RelatedResult.partitionSpectrum_closed_under_singular_limits : Prop :=
  IsClosedUnderSingularLimits partitionSpectrum

/-- Halbeisen, Related Result 71 (Schembecker, Theorem 4.1). The spectrum of Van Douwen families is
closed under singular limits. Stated, not proved. -/
def RelatedResult.vanDouwenSpectrum_closed_under_singular_limits : Prop :=
  IsClosedUnderSingularLimits vanDouwenSpectrum

end Halbeisen

end RR071

section RR072

/-!
## Halbeisen, Related Result 72: generalised cardinal characteristics

This file translates the definite mathematical claims of Related Result 72 of Chapter 9. The item
generalises the eventual domination order and the bounding number to a regular cardinal `κ` acting on
functions `κ → κ`, where `f ≤* g` means that fewer than `κ` indices `ξ` satisfy `g ξ < f ξ`. The glossary
has only the case `κ = ω`, so the generalised order, unboundedness, domination and the two characteristics
are local definitions here. The index set of a cardinal `κ` is realised as `Ordinal.ToType κ.ord`, which
has exactly `κ` elements.

The item also cites ZFC results about the generalised splitting, reaping and almost disjointness numbers,
which it names without defining. They are local definitions here, following the usual generalisation of
the chapter's definitions: `[κ]^κ` replaces `[ω]^ω`, "of size `κ`" replaces "infinite", "of size less than
`κ`" replaces "finite", and a mad family on `κ` has at least `κ` members (the analogue of an infinite mad
family on `ω`).

The stated claims are: the chain `𝔟(κ) ≤ 𝔡(κ) ≤ 2^κ`, which the item gives as an example of the obvious
restrictions on the generalised characteristics; the Raghavan and Shelah inequalities `𝔰(κ) ≤ 𝔟(κ)` for
uncountable `κ` and `𝔡(κ) ≤ 𝔯(κ)` for `κ ≥ ℶ_ω`; and the implications, for uncountable `κ`, from
`𝔡(κ) = κ⁺` (Blass, Hyttinen and Zhang) and from `𝔟(κ) = κ⁺` (Raghavan and Shelah) to `𝔞(κ) = κ⁺`;
and the Fischer and Soukup addendum that for a successor cardinal `κ = λ⁺` the hypothesis `𝔟(κ) = κ⁺`
also gives `𝔞_e(κ) = 𝔞_p(κ) = κ⁺`. The numbers
`𝔞_e` and `𝔞_p` are those of Related Result 70 (least sizes of maximal eventually different families of
functions and of permutations), generalised to `κ` in the same way: two functions are eventually different
when they agree on fewer than `κ` indices. All are cited from the literature and stated, not proved.

The remaining claims are not formalised. The Cummings and Shelah global consistency results and the
Shelah and Spasojević forcing results are consistency statements, and the consistency of `𝔟 < 𝔰` and the
failure of `𝔡(ω) ≤ 𝔯(ω)` are independence results. The bound `𝔱(κ) ≤ 𝔟(κ)` concerns a
generalised tower number whose literal generalisation is degenerate (a decreasing `ω`-sequence of sets of
size `κ` can have no pseudo-intersection of size `κ` when `κ` is uncountable), so its intended definition
cannot be read off from the item. The open questions and literature pointers are not stated.
-/

namespace Halbeisen

open Set
open scoped Cardinal

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The index set of a cardinal `κ`, realised as the
ordinal `κ.ord` viewed as a type, so that it has exactly `κ` elements. -/
abbrev GenIndex (κ : Cardinal.{0}) : Type := Ordinal.ToType κ.ord

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised eventual domination order: `f ≤* g`
holds when fewer than `κ` indices `ξ` satisfy `g ξ < f ξ`. -/
def GenEventuallyLE (κ : Cardinal.{0}) (f g : GenIndex κ → GenIndex κ) : Prop :=
  #{ξ : GenIndex κ | g ξ < f ξ} < κ

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). A family of functions `κ → κ` is unbounded when no
single function is generalised-eventually above every member of it. -/
def GenIsUnbounded (κ : Cardinal.{0}) (B : Set (GenIndex κ → GenIndex κ)) : Prop :=
  ∀ f : GenIndex κ → GenIndex κ, ∃ g ∈ B, ¬ GenEventuallyLE κ g f

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). A family of functions `κ → κ` is dominating when
every function is generalised-eventually below some member of it. -/
def GenIsDominating (κ : Cardinal.{0}) (D : Set (GenIndex κ → GenIndex κ)) : Prop :=
  ∀ f : GenIndex κ → GenIndex κ, ∃ g ∈ D, GenEventuallyLE κ f g

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised bounding number `𝔟(κ)`: the least
cardinality of an unbounded family of functions `κ → κ`. -/
noncomputable def genBoundingNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ B : Set (GenIndex κ → GenIndex κ), GenIsUnbounded κ B ∧ #B = c}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised dominating number `𝔡(κ)`: the least
cardinality of a dominating family of functions `κ → κ`. The item does not define it separately; it is
the natural dual of the bounding number, read off from the phrase "generalised dominating number". -/
noncomputable def genDominatingNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ D : Set (GenIndex κ → GenIndex κ), GenIsDominating κ D ∧ #D = c}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The family `[κ]^κ` of subsets of `κ` of size `κ`. -/
def genLargeSubsets (κ : Cardinal.{0}) : Set (Set (GenIndex κ)) :=
  {x | #x = κ}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The set `x` splits `y` (relative to `κ`) when both
`y ∩ x` and `y \ x` have size at least `κ`. -/
def GenSplits (κ : Cardinal.{0}) (x y : Set (GenIndex κ)) : Prop :=
  κ ≤ #(y ∩ x : Set (GenIndex κ)) ∧ κ ≤ #(y \ x : Set (GenIndex κ))

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). A splitting family on `κ`: a subfamily of `[κ]^κ`
containing, for each member of `[κ]^κ`, a set that splits it. -/
def GenIsSplittingFamily (κ : Cardinal.{0}) (S : Set (Set (GenIndex κ))) : Prop :=
  S ⊆ genLargeSubsets κ ∧ ∀ y ∈ genLargeSubsets κ, ∃ x ∈ S, GenSplits κ x y

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised splitting number `𝔰(κ)`. -/
noncomputable def genSplittingNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ S : Set (Set (GenIndex κ)), GenIsSplittingFamily κ S ∧ #S = c}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). A reaping family on `κ`: a subfamily of `[κ]^κ`
whose members are not all split by one member of `[κ]^κ`. -/
def GenIsReapingFamily (κ : Cardinal.{0}) (R : Set (Set (GenIndex κ))) : Prop :=
  R ⊆ genLargeSubsets κ ∧ ¬ ∃ x ∈ genLargeSubsets κ, ∀ y ∈ R, GenSplits κ x y

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised reaping number `𝔯(κ)`. -/
noncomputable def genReapingNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ R : Set (Set (GenIndex κ)), GenIsReapingFamily κ R ∧ #R = c}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). An almost disjoint family on `κ`: a subfamily of
`[κ]^κ` any two distinct members of which meet in fewer than `κ` points. -/
def GenIsAlmostDisjointFamily (κ : Cardinal.{0}) (A : Set (Set (GenIndex κ))) : Prop :=
  A ⊆ genLargeSubsets κ ∧ ∀ x ∈ A, ∀ y ∈ A, x ≠ y → #(x ∩ y : Set (GenIndex κ)) < κ

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). A mad family on `κ`: an almost disjoint family on `κ`
with at least `κ` members that no almost disjoint family on `κ` properly extends. -/
def GenIsMADFamily (κ : Cardinal.{0}) (A : Set (Set (GenIndex κ))) : Prop :=
  κ ≤ #A ∧ GenIsAlmostDisjointFamily κ A ∧
    ∀ A' : Set (Set (GenIndex κ)), GenIsAlmostDisjointFamily κ A' → A ⊆ A' → A' = A

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised almost disjointness number `𝔞(κ)`. -/
noncomputable def genAlmostDisjointNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ A : Set (Set (GenIndex κ)), GenIsMADFamily κ A ∧ #A = c}

/-- Halbeisen, Related Result 72. For every regular cardinal `κ`, the generalised bounding number is at
most the generalised dominating number, and the generalised dominating number is at most `2 ^ κ`. The
book gives these inequalities as obvious restrictions on the global behaviour of the characteristics.
Stated, not proved. -/
def RelatedResult.generalised_bounding_le_dominating_le_two_pow : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsRegular →
    genBoundingNumber κ ≤ genDominatingNumber κ ∧ genDominatingNumber κ ≤ (2 : Cardinal.{0}) ^ κ

/-- Halbeisen, Related Result 72 (Raghavan and Shelah). For every uncountable regular cardinal `κ`, the
generalised splitting number is at most the generalised bounding number. Stated, not proved. -/
def RelatedResult.generalised_splitting_le_bounding : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsRegular → Cardinal.aleph0 < κ → genSplittingNumber κ ≤ genBoundingNumber κ

/-- Halbeisen, Related Result 72 (Raghavan and Shelah). For every regular cardinal `κ ≥ ℶ_ω`, the
generalised dominating number is at most the generalised reaping number. Stated, not proved. -/
def RelatedResult.generalised_dominating_le_reaping_of_beth_omega_le : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsRegular → Cardinal.beth Ordinal.omega0 ≤ κ →
    genDominatingNumber κ ≤ genReapingNumber κ

/-- Halbeisen, Related Result 72 (Blass, Hyttinen and Zhang). For every uncountable regular cardinal `κ`,
if the generalised dominating number is `κ⁺` then so is the generalised almost disjointness number.
Stated, not proved. -/
def RelatedResult.generalised_almostDisjoint_eq_succ_of_dominating_eq_succ : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsRegular → Cardinal.aleph0 < κ →
    genDominatingNumber κ = Order.succ κ → genAlmostDisjointNumber κ = Order.succ κ

/-- Halbeisen, Related Result 72 (Raghavan and Shelah). For every uncountable regular cardinal `κ`, if the
generalised bounding number is `κ⁺` then so is the generalised almost disjointness number. Stated, not
proved. -/
def RelatedResult.generalised_almostDisjoint_eq_succ_of_bounding_eq_succ : Prop :=
  ∀ κ : Cardinal.{0}, κ.IsRegular → Cardinal.aleph0 < κ →
    genBoundingNumber κ = Order.succ κ → genAlmostDisjointNumber κ = Order.succ κ

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). An eventually different family of functions `κ → κ`:
any two distinct members agree on fewer than `κ` indices. This generalises the notion of Related Result 70
from `ω` to `κ`. -/
def GenIsEventuallyDifferent (κ : Cardinal.{0}) (F : Set (GenIndex κ → GenIndex κ)) : Prop :=
  ∀ f ∈ F, ∀ g ∈ F, f ≠ g → #{ξ : GenIndex κ | f ξ = g ξ} < κ

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). An eventually different family of permutations of
`κ`: any two distinct members agree on fewer than `κ` indices. -/
def GenIsEventuallyDifferentPerm (κ : Cardinal.{0}) (F : Set (Equiv.Perm (GenIndex κ))) : Prop :=
  ∀ σ ∈ F, ∀ τ ∈ F, σ ≠ τ → #{ξ : GenIndex κ | σ ξ = τ ξ} < κ

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised number `𝔞_e(κ)`: the least
cardinality of a maximal eventually different family of functions `κ → κ`. -/
noncomputable def genEventuallyDifferentNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ F : Set (GenIndex κ → GenIndex κ), (GenIsEventuallyDifferent κ F ∧
    ∀ G : Set (GenIndex κ → GenIndex κ), GenIsEventuallyDifferent κ G → F ⊆ G → G = F) ∧ #F = c}

-- LOCAL DEF
/-- Halbeisen, Related Result 72 (local definition). The generalised number `𝔞_p(κ)`: the least
cardinality of a maximal eventually different family of permutations of `κ`. -/
noncomputable def genEventuallyDifferentPermNumber (κ : Cardinal.{0}) : Cardinal.{0} :=
  sInf {c | ∃ F : Set (Equiv.Perm (GenIndex κ)), (GenIsEventuallyDifferentPerm κ F ∧
    ∀ G : Set (Equiv.Perm (GenIndex κ)), GenIsEventuallyDifferentPerm κ G → F ⊆ G → G = F) ∧ #F = c}

/-- Halbeisen, Related Result 72 (Fischer and Soukup). For an uncountable successor cardinal `κ = λ⁺`, if
the generalised bounding number is `κ⁺`, then so are the generalised numbers `𝔞_e(κ)` and `𝔞_p(κ)`.
Stated, not proved. -/
def RelatedResult.generalised_eventuallyDifferent_eq_succ_of_bounding_eq_succ : Prop :=
  ∀ κ l : Cardinal.{0}, Cardinal.aleph0 < κ → κ = Order.succ l →
    genBoundingNumber κ = Order.succ κ →
      genEventuallyDifferentNumber κ = Order.succ κ ∧
        genEventuallyDifferentPermNumber κ = Order.succ κ

end Halbeisen

end RR072

section RR073

/-!
## Halbeisen, Related Result 73: Banach space consequences of independent and almost disjoint families

This file states, without proof, the claims that the closing remarks of Chapter 9 make about Banach spaces.
The spaces `ℓ_p(X)` are Mathlib's `lp (fun _ : X => ℝ) p` (real scalars); the exponent `∞` is `(⊤ : ENNReal)`,
whose elements are the bounded real functions with the supremum norm. The phrase "isomorphic copy" is
rendered by `ContainsIsomorphicCopy`: a continuous linear map that is bounded below, which makes its image a
closed subspace isomorphic to the copied space. The index sets of `ℓ_p(2^κ)` are taken to be arbitrary types
of cardinality `2^κ`, since the claims depend only on the cardinality. The independence and almost disjointness
notions of the glossary are stated for subsets of `ω`; their analogues for an arbitrary type `X` are defined
here as `IsIndependentFamilyOn` and `IsAlmostDisjointFamilyOn`.

The book works with an infinite cardinal `κ` throughout these remarks. For the three claims about
`ℓ_∞(κ)` and `c_0(κ)` that need it, the index type is assumed infinite (see the flags): for finite `κ` the
literal statements are false or trivial. The consistency statement and the pointer to an analytic proof in the
literature are not stated.
-/

namespace Halbeisen

universe u

open scoped Cardinal

-- LOCAL DEF
/-- An independent family of subsets of an arbitrary type `X`. This is the analogue of the glossary's
independence for families in `[ω]^ω`: for disjoint finite subfamilies `I₀` and `J₀`, the set of points in every
member of `I₀` and in no member of `J₀` is infinite, as in the book's definition. -/
def IsIndependentFamilyOn {X : Type u} (I : Set (Set X)) : Prop :=
  (∀ x ∈ I, x.Infinite) ∧
    ∀ I₀ J₀ : Finset (Set X), (I₀ : Set (Set X)) ⊆ I → (J₀ : Set (Set X)) ⊆ I → Disjoint I₀ J₀ →
      ((⋂ x ∈ I₀, x) ∩ ⋂ y ∈ J₀, yᶜ).Infinite

-- LOCAL DEF
/-- An almost disjoint family on an arbitrary type `X`, in the book's reading for a cardinal `κ = #X`: every
member has cardinality `κ`, and distinct members meet in a set of cardinality less than `κ`. For `X = ω` this
is the glossary's almost disjointness of infinite subsets of `ω`. -/
def IsAlmostDisjointFamilyOn {X : Type u} (A : Set (Set X)) : Prop :=
  (∀ x ∈ A, #x = #X) ∧ ∀ x ∈ A, ∀ y ∈ A, x ≠ y → #(x ∩ y : Set X) < #X

-- LOCAL DEF
/-- A normalised Hamel basis of a real normed space: a linearly independent spanning set all of whose members
have norm one. -/
def IsNormalisedHamelBasis {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E] (B : Set E) : Prop :=
  LinearIndependent ℝ (fun b : B => (b : E)) ∧ Submodule.span ℝ B = ⊤ ∧ ∀ b ∈ B, ‖b‖ = 1

-- LOCAL DEF
/-- `Y` has an isomorphic copy inside `X`: some continuous linear map from `Y` to `X` is bounded below, so it is
an isomorphism of `Y` onto a closed subspace of `X`. -/
def ContainsIsomorphicCopy (Y X : Type*) [NormedAddCommGroup Y] [NormedSpace ℝ Y] [NormedAddCommGroup X]
    [NormedSpace ℝ X] : Prop :=
  ∃ T : Y →L[ℝ] X, ∃ c : ℝ, 0 < c ∧ ∀ y : Y, c * ‖y‖ ≤ ‖T y‖

-- LOCAL DEF
/-- A bounded function on `X` belongs to `c_0(X)` when it tends to zero along the cofinite filter, that is,
when for every positive `ε` only finitely many values have absolute value at least `ε`. -/
def IsInC0 {X : Type u} (f : lp (fun _ : X => ℝ) (⊤ : ENNReal)) : Prop :=
  Filter.Tendsto (fun α => (f : X → ℝ) α) Filter.cofinite (nhds 0)

/-- Halbeisen, Related Result 73. For every infinite type `X` there is an independent family on `X` of
cardinality `2 ^ #X`. This is Hausdorff's generalisation of the independent families on `ω`. -/
def RelatedResult.independent_families_of_size_two_pow : Prop :=
  ∀ X : Type u, Infinite X → ∃ I : Set (Set X), IsIndependentFamilyOn I ∧ #I = 2 ^ #X

/-- Halbeisen, Related Result 73. If `X` is infinite and `ι` has cardinality `2 ^ #X`, then `ℓ_1(ι)` has an
isomorphic copy inside `ℓ_∞(X)`. -/
def RelatedResult.linf_contains_l1_of_card_two_pow : Prop :=
  ∀ (X ι : Type u), Infinite X → #ι = 2 ^ #X →
    ContainsIsomorphicCopy (lp (fun _ : ι => ℝ) (1 : ENNReal)) (lp (fun _ : X => ℝ) (⊤ : ENNReal))

/-- Halbeisen, Related Result 73. If `X` is infinite and `ι` has cardinality `2 ^ #X`, then `ℓ_2(ι)` has an
isomorphic copy inside the dual space of `ℓ_∞(X)`. The source of this claim is cited in the book, not proved
there. -/
def RelatedResult.dual_linf_contains_l2_of_card_two_pow : Prop :=
  ∀ (X ι : Type u), Infinite X → #ι = 2 ^ #X →
    ContainsIsomorphicCopy (lp (fun _ : ι => ℝ) (2 : ENNReal))
      (StrongDual ℝ (lp (fun _ : X => ℝ) (⊤ : ENNReal)))

/-- Halbeisen, Related Result 73. There is an almost disjoint family of infinite subsets of `ω` whose
cardinality is the continuum. This restates an earlier construction. -/
def RelatedResult.almost_disjoint_family_of_continuum_size : Prop :=
  ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧ #A = Cardinal.continuum

/-- Halbeisen, Related Result 73. For every infinite type `X` there is an almost disjoint family on `X` (members of
cardinality `#X`, distinct members meeting in sets of smaller cardinality) whose cardinality exceeds `#X`. -/
def RelatedResult.almost_disjoint_family_above_cardinal : Prop :=
  ∀ X : Type u, Infinite X → ∃ A : Set (Set X), IsAlmostDisjointFamilyOn A ∧ #X < #A

/-- Halbeisen, Related Result 73. Let `E` be an infinite dimensional real Banach space of cardinality `κ`. Then
there is a family of more than `κ` normalised Hamel bases of `E`, any two of which meet in a set of cardinality
less than `κ` (pairwise almost disjoint). -/
def RelatedResult.many_almost_disjoint_normalised_hamel_bases : Prop :=
  ∀ (E : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E], ¬ FiniteDimensional ℝ E →
    ∀ κ : Cardinal.{u}, #E = κ → ∃ Bs : Set (Set E), (∀ B ∈ Bs, IsNormalisedHamelBasis B) ∧
      (∀ B ∈ Bs, ∀ B' ∈ Bs, B ≠ B' → #(B ∩ B' : Set E) < κ) ∧ κ < #Bs

/-- Halbeisen, Related Result 73. The elements of `ℓ_∞(X)` that lie in `c_0(X)` form a linear subspace. -/
def RelatedResult.c0_is_subspace_of_linf : Prop :=
  ∀ X : Type u, ∃ S : Submodule ℝ (lp (fun _ : X => ℝ) (⊤ : ENNReal)),
    ∀ f, f ∈ S ↔ IsInC0 f

/-- Halbeisen, Related Result 73. For every infinite type `X`, the subspace `c_0(X)` of `ℓ_∞(X)` is not
complemented: there is no bounded linear map from `ℓ_∞(X)` into itself that fixes `c_0(X)` pointwise and has
range inside `c_0(X)`. -/
def RelatedResult.c0_not_complemented_in_linf : Prop :=
  ∀ X : Type u, Infinite X → ¬ ∃ P : lp (fun _ : X => ℝ) (⊤ : ENNReal) →L[ℝ] lp (fun _ : X => ℝ) (⊤ : ENNReal),
    (∀ f, IsInC0 (P f)) ∧ ∀ f, IsInC0 f → P f = f

end Halbeisen

end RR073
