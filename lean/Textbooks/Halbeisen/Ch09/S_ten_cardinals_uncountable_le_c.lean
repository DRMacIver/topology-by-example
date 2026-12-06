/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch04.I4_0
import Halbeisen.Ch04.I4_7

/-!
# Halbeisen 9.S.ten_cardinals_uncountable_le_c: the cardinal characteristics lie between aleph one and the continuum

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
