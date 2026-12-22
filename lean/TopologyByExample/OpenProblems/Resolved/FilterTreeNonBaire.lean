/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.DeltaPytkeev
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Reznichenko
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Order.Filter.Curry

/-!
# Trees of finite sequences ordered by a filter

Let `F` be a filter on a countable set `ι`. On the finite sequences in `ι`, let `cone s` be the set
of extensions of `s`, and let a set be open if with each `s` it contains `cone (n :: s)` for all
`n` in a member of `F` (sequences grow at their head).

If no sequence in `ι` converges along `F`, the space is a countable, sequentially discrete space
with a countable π-base that is not a Baire space. Selection properties of `F` pass to the space:

* the filter dual to the summable ideal gives countable fan tightness and the Reznichenko property;
* the filter dual to `Fin × Fin` gives the Pytkeev property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.FilterTreeNonBaire

/-- The finite sequences in `ι`, with a topology depending on the filter `F`. -/
def Tree {ι : Type} (_F : Filter ι) : Type := List ι

variable {ι : Type} {F : Filter ι}

/-- The extensions of a finite sequence. -/
def cone (s : Tree F) : Set (Tree F) := {t : List ι | List.IsSuffix s t}

/-- The extension of a sequence by one term. -/
def ext (n : ι) (s : Tree F) : Tree F := List.cons n s

theorem self_mem_cone (s : Tree F) : s ∈ cone s := List.suffix_refl _

theorem cone_subset {s t : Tree F} (h : t ∈ cone s) : cone t ⊆ cone s :=
  fun _ hr ↦ List.IsSuffix.trans h hr

theorem ext_mem_cone (n : ι) (s : Tree F) : ext n s ∈ cone s := List.suffix_cons n s

theorem length_le {s t : Tree F} (h : t ∈ cone s) : List.length s ≤ List.length t :=
  List.IsSuffix.length_le h

theorem eq_of_mem_cone_ext {s t : Tree F} {m n : ι} (hm : t ∈ cone (ext m s))
    (hn : t ∈ cone (ext n s)) : m = n := by
  have h := (List.suffix_of_suffix_length_le hm hn le_rfl).eq_of_length rfl
  exact (List.cons.inj h).1

theorem exists_ext {s t : Tree F} (h : t ∈ cone s) (hne : t ≠ s) : ∃ n, t ∈ cone (ext n s) := by
  obtain ⟨l, hl⟩ := h
  rcases List.eq_nil_or_concat l with rfl | ⟨l', n, rfl⟩
  · exact (hne hl.symm).elim
  · exact ⟨n, l', by rw [← hl, List.concat_eq_append]; exact (List.append_assoc l' [n] s).symm⟩

theorem self_notMem_cone_ext (s : Tree F) (n : ι) : s ∉ cone (ext n s) := fun h ↦ by
  have h' : List.length s + 1 ≤ List.length s := length_le h
  omega

instance : TopologicalSpace (Tree F) where
  IsOpen W := ∀ s ∈ W, ∀ᶠ n in F, cone (ext n s) ⊆ W
  isOpen_univ := fun _ _ ↦ Eventually.of_forall fun _ ↦ subset_univ _
  isOpen_inter A B hA hB s hs := by
    filter_upwards [hA s hs.1, hB s hs.2] with n h₁ h₂ using subset_inter h₁ h₂
  isOpen_sUnion S hS s := by
    rintro ⟨A, hA, hs⟩
    filter_upwards [hS A hA s hs] with n hn using hn.trans (subset_sUnion_of_mem hA)

theorem isOpen_iff {W : Set (Tree F)} : IsOpen W ↔ ∀ s ∈ W, ∀ᶠ n in F, cone (ext n s) ⊆ W :=
  Iff.rfl

theorem isOpen_cone (s : Tree F) : IsOpen (cone s) := isOpen_iff.mpr fun t ht ↦
  Eventually.of_forall fun n ↦ cone_subset (cone_subset ht (ext_mem_cone n t))

/-- The basic neighbourhood of a point given by a member of the filter. -/
def star (s : Tree F) (S : Set ι) : Set (Tree F) := insert s (⋃ n ∈ S, cone (ext n s))

theorem isOpen_star (s : Tree F) {S : Set ι} (hS : S ∈ F) : IsOpen (star s S) := by
  refine isOpen_iff.mpr fun t ht ↦ ?_
  rcases ht with rfl | ht
  · filter_upwards [hS] with n hn
    exact (subset_biUnion_of_mem (u := fun n ↦ cone (ext n t)) hn).trans (subset_insert _ _)
  · obtain ⟨n, hn, ht⟩ := mem_iUnion₂.mp ht
    filter_upwards [isOpen_iff.mp (isOpen_cone (ext n s)) t ht] with m hm
    exact (hm.trans (subset_biUnion_of_mem (u := fun n ↦ cone (ext n s)) hn)).trans
      (subset_insert _ _)

/-- A point is in the closure of a set not containing it when the set meets positively many of the
cones above the point. -/
theorem mem_closure_iff_frequently {A : Set (Tree F)} {s : Tree F} (hs : s ∉ A) :
    s ∈ closure A ↔ ∃ᶠ n in F, (A ∩ cone (ext n s)).Nonempty := by
  rw [mem_closure_iff]
  constructor
  · intro h hn
    obtain ⟨t, ht, htA⟩ := h _ (isOpen_star s hn) (mem_insert _ _)
    rcases ht with rfl | ht
    · exact hs htA
    · obtain ⟨n, hn, ht⟩ := mem_iUnion₂.mp ht
      exact hn ⟨t, htA, ht⟩
  · intro h W hW hsW
    obtain ⟨n, ⟨t, htA, ht⟩, hn⟩ := (h.and_eventually (isOpen_iff.mp hW s hsW)).exists
    exact ⟨t, hn ht, htA⟩

instance [Countable ι] : Countable (Tree F) := inferInstanceAs (Countable (List ι))

variable [F.NeBot]

instance [Countable ι] : CountablePiWeight (Tree F) := by
  refine ⟨range cone, ⟨?_, fun U hU ⟨s, hs⟩ ↦ ?_⟩, countable_range _⟩
  · rintro _ ⟨s, rfl⟩
    exact ⟨isOpen_cone s, s, self_mem_cone s⟩
  · obtain ⟨n, hn⟩ := (isOpen_iff.mp hU s hs).exists
    exact ⟨_, ⟨_, rfl⟩, hn⟩

/-- No sequence of indices converges along the filter. -/
def NoLimit (F : Filter ι) : Prop := ∀ g : ℕ → ι, ¬ Tendsto g atTop F

omit [F.NeBot] in
theorem NoLimit.ne (h : NoLimit F) (n : ι) : ∀ᶠ m in F, m ≠ n := by
  by_contra hn
  refine h (fun _ ↦ n) (tendsto_def.mpr fun S hS ↦ ?_)
  have hnS : n ∈ S := by
    by_contra hnS
    exact hn (mem_of_superset hS fun m hm h ↦ hnS (h ▸ hm))
  exact Eventually.of_forall fun _ ↦ hnS

omit [F.NeBot] in
theorem sequentiallyDiscreteSpace (h : NoLimit F) : SequentiallyDiscreteSpace (Tree F) := by
  refine ⟨fun u s hu ↦ ?_⟩
  by_contra hne
  obtain ⟨φ, hφ, hφu⟩ := extraction_of_frequently_atTop (P := fun n ↦ u n ≠ s ∧ u n ∈ cone s)
    ((not_eventually.mp hne).and_eventually
      (hu.eventually ((isOpen_cone s).mem_nhds (self_mem_cone s))))
  choose g hg using fun k ↦ exists_ext (hφu k).2 (hφu k).1
  refine h g (tendsto_def.mpr fun S hS ↦ ?_)
  filter_upwards [(hu.comp hφ.tendsto_atTop).eventually
    ((isOpen_star s hS).mem_nhds (mem_insert _ _))] with k hk
  rcases hk with hk | hk
  · exact ((hφu k).1 hk).elim
  · obtain ⟨n, hn, hk⟩ := mem_iUnion₂.mp hk
    have he : g k = n := eq_of_mem_cone_ext (hg k) hk
    exact mem_preimage.mpr (he ▸ hn)

theorem not_baireSpace [Countable ι] (h : NoLimit F) : ¬ BaireSpace (Tree F) := by
  intro _
  have hd := dense_iInter_of_isOpen (f := fun s : Tree F ↦ ({s}ᶜ : Set (Tree F))) (fun s ↦ ?_)
    fun s ↦ ?_
  · obtain ⟨t, ht⟩ := hd.nonempty_iff.mpr ⟨([] : List ι)⟩
    exact mem_iInter.mp ht t rfl
  · refine isOpen_iff.mpr fun t ht ↦ ?_
    by_cases hs : s ∈ cone t
    · obtain ⟨m, hm⟩ := exists_ext hs (Ne.symm ht)
      filter_upwards [h.ne m] with n hn r hr hrs
      exact hn (eq_of_mem_cone_ext (mem_singleton_iff.mp hrs ▸ hr) hm)
    · refine Eventually.of_forall fun n r hr hrs ↦ hs ?_
      exact mem_singleton_iff.mp hrs ▸ cone_subset (ext_mem_cone n t) hr
  · refine dense_iff_inter_open.mpr fun U hU ⟨t, ht⟩ ↦ ?_
    obtain ⟨n, hn⟩ := (isOpen_iff.mp hU t ht).exists
    by_cases hs : t = s
    · refine ⟨_, hn (self_mem_cone _), fun hns ↦ ?_⟩
      exact self_notMem_cone_ext t n ((hs.trans (mem_singleton_iff.mp hns).symm) ▸ self_mem_cone _)
    · exact ⟨t, ht, hs⟩

omit [F.NeBot] in
/-- Disjoint finite selections from positive sets give the Reznichenko property. -/
theorem reznichenkoSpace
    (h : ∀ K : Set ι, (∃ᶠ n in F, n ∈ K) → ∃ E : ℕ → Finset ι, (∀ i, (E i : Set ι) ⊆ K) ∧
      Pairwise (fun i j ↦ Disjoint (E i) (E j)) ∧
      ∀ S ∈ F, {i | (E i : Set ι) ∩ S = ∅}.Finite) : ReznichenkoSpace (Tree F) := by
  classical
  intro A s hs hsA
  let K : Set ι := {n | (A ∩ cone (ext n s)).Nonempty}
  obtain ⟨E, hEK, hd, hE⟩ := h K ((mem_closure_iff_frequently hsA).mp hs)
  have hc (n : ι) : ∃ t : Tree F, n ∈ K → t ∈ A ∧ t ∈ cone (ext n s) := by
    by_cases hn : n ∈ K
    · exact ⟨hn.some, fun _ ↦ hn.some_mem⟩
    · exact ⟨s, fun h ↦ (hn h).elim⟩
  choose a ha using hc
  refine ⟨fun i ↦ (E i).image a, fun i ↦ ?_, fun i j hij ↦ ?_, fun U hU hsU ↦ ?_⟩
  · intro t ht
    obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp ht)
    exact (ha n (hEK i hn)).1
  · refine Finset.disjoint_left.mpr fun t hi hj ↦ ?_
    obtain ⟨n, hn, rfl⟩ := Finset.mem_image.mp hi
    obtain ⟨m, hm, hmn⟩ := Finset.mem_image.mp hj
    have := eq_of_mem_cone_ext (ha n (hEK i hn)).2 (hmn ▸ (ha m (hEK j hm)).2)
    exact Finset.disjoint_left.mp (hd hij) hn (this ▸ hm)
  · refine (hE _ (isOpen_iff.mp hU s hsU)).subset fun i hi ↦ ?_
    refine eq_empty_iff_forall_notMem.mpr fun n ⟨hn, hnU⟩ ↦ ?_
    exact eq_empty_iff_forall_notMem.mp hi (a n)
      ⟨Finset.mem_coe.mpr (Finset.mem_image_of_mem a hn), hnU (ha n (hEK i hn)).2⟩

omit [F.NeBot] in
/-- Finite selections from sequences of positive sets give countable fan tightness. -/
theorem fanTightness
    (h : ∀ K : ℕ → Set ι, (∀ i, ∃ᶠ n in F, n ∈ K i) → ∃ E : ℕ → Finset ι,
      (∀ i, (E i : Set ι) ⊆ K i) ∧ ∃ᶠ n in F, ∃ i, n ∈ E i) : FanTightness .fin (Tree F) := by
  refine ⟨fun s A hs ↦ ?_⟩
  by_cases hex : ∃ i, s ∈ A i
  · obtain ⟨i, hi⟩ := hex
    refine ⟨fun j ↦ {t | t = s ∧ s ∈ A j}, fun j t ht ↦ ht.1 ▸ ht.2,
      fun j ↦ (finite_singleton s).subset fun t ht ↦ ht.1, subset_closure ?_⟩
    exact mem_iUnion.mpr ⟨i, rfl, hi⟩
  · push Not at hex
    let K (i : ℕ) : Set ι := {n | (A i ∩ cone (ext n s)).Nonempty}
    obtain ⟨E, hEK, hE⟩ := h K fun i ↦ (mem_closure_iff_frequently (hex i)).mp (hs i)
    have hc (i : ℕ) (n : ι) : ∃ t : Tree F, n ∈ K i → t ∈ A i ∧ t ∈ cone (ext n s) := by
      by_cases hn : n ∈ K i
      · exact ⟨hn.some, fun _ ↦ hn.some_mem⟩
      · exact ⟨s, fun h ↦ (hn h).elim⟩
    choose a ha using hc
    have hB (i : ℕ) : a i '' (E i) ⊆ A i := by
      rintro _ ⟨n, hn, rfl⟩
      exact (ha i n (hEK i hn)).1
    refine ⟨fun i ↦ a i '' (E i), hB, fun i ↦ (E i).finite_toSet.image _, ?_⟩
    refine (mem_closure_iff_frequently fun hsU ↦ ?_).mpr (hE.mono ?_)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hsU
      exact hex i (hB i hi)
    · rintro n ⟨i, hn⟩
      exact ⟨a i n, mem_iUnion.mpr ⟨i, mem_image_of_mem _ hn⟩, (ha i n (hEK i hn)).2⟩

omit [F.NeBot] in
/-- Countable networks of infinite sets in positive sets give the Pytkeev property. -/
theorem pytkeevSpace
    (h : ∀ K : Set ι, (∃ᶠ n in F, n ∈ K) → ∃ N : ℕ → Set ι, (∀ i, N i ⊆ K ∧ (N i).Infinite) ∧
      ∀ S ∈ F, ∃ i, N i ⊆ S) : PytkeevSpace (Tree F) := by
  refine ⟨fun A s hs hsA ↦ ?_⟩
  let K : Set ι := {n | (A ∩ cone (ext n s)).Nonempty}
  obtain ⟨N, hNK, hN⟩ := h K ((mem_closure_iff_frequently hsA).mp hs)
  have hc (n : ι) : ∃ t : Tree F, n ∈ K → t ∈ A ∧ t ∈ cone (ext n s) := by
    by_cases hn : n ∈ K
    · exact ⟨hn.some, fun _ ↦ hn.some_mem⟩
    · exact ⟨s, fun h ↦ (hn h).elim⟩
  choose a ha using hc
  refine ⟨fun i ↦ a '' N i, fun i ↦ ⟨?_, (hNK i).2.image fun n hn m hm hnm ↦ ?_⟩,
    fun U hU hsU ↦ ?_⟩
  · rintro _ ⟨n, hn, rfl⟩
    exact (ha n ((hNK i).1 hn)).1
  · exact eq_of_mem_cone_ext (ha n ((hNK i).1 hn)).2 (hnm ▸ (ha m ((hNK i).1 hm)).2)
  · obtain ⟨i, hi⟩ := hN _ (isOpen_iff.mp hU s hsU)
    refine ⟨i, ?_⟩
    rintro _ ⟨n, hn, rfl⟩
    exact hi hn (ha n ((hNK i).1 hn)).2

/-! ### The summable ideal -/

/-- The weight of a natural number. -/
def weight (n : ℕ) : ℝ := 1 / (n + 1)

theorem weight_nonneg (n : ℕ) : 0 ≤ weight n := by unfold weight; positivity

/-- The sets on which the reciprocals have a finite sum. -/
def Small (S : Set ℕ) : Prop := Summable (S.indicator weight)

theorem Small.mono {S T : Set ℕ} (hT : Small T) (h : S ⊆ T) : Small S :=
  Summable.of_nonneg_of_le (fun n ↦ indicator_nonneg (fun n _ ↦ weight_nonneg n) n)
    (fun n ↦ indicator_le_indicator_of_subset h weight_nonneg n) hT

theorem Small.union {S T : Set ℕ} (hS : Small S) (hT : Small T) : Small (S ∪ T) :=
  Summable.of_nonneg_of_le (fun n ↦ indicator_nonneg (fun n _ ↦ weight_nonneg n) n)
    (fun n ↦ by
      have h₁ := indicator_nonneg (s := S) (fun n _ ↦ weight_nonneg n) n
      have h₂ := indicator_nonneg (s := T) (fun n _ ↦ weight_nonneg n) n
      by_cases h : n ∈ S
      · rw [indicator_of_mem (Or.inl h), indicator_of_mem h]; linarith
      · by_cases h' : n ∈ T
        · rw [indicator_of_mem (Or.inr h'), indicator_of_mem h']; linarith
        · rw [indicator_of_notMem (by simp [h, h'])]; linarith) (hS.add hT)

theorem small_finset (S : Finset ℕ) : Small (S : Set ℕ) :=
  summable_of_ne_finset_zero (s := S) fun n hn ↦ indicator_of_notMem (by simpa using hn) _

/-- The filter of sets whose complement is small. -/
def summableFilter : Filter ℕ where
  sets := {S | Small Sᶜ}
  univ_sets := by simpa using small_finset ∅
  sets_of_superset h hST := h.mono (compl_subset_compl.mpr hST)
  inter_sets h₁ h₂ := by simpa [compl_inter] using h₁.union h₂

theorem mem_summableFilter {S : Set ℕ} : S ∈ summableFilter ↔ Small Sᶜ := Iff.rfl

theorem frequently_iff {K : Set ℕ} : (∃ᶠ n in summableFilter, n ∈ K) ↔ ¬ Small K := by
  rw [Filter.Frequently, not_iff_not]
  change Small {n | n ∉ K}ᶜ ↔ _
  rw [show {n | n ∉ K}ᶜ = K from compl_compl K]

theorem not_small_univ : ¬ Small univ := by
  intro h
  have h' : Summable fun n : ℕ ↦ 1 / ((n : ℝ) + 1) := by rwa [Small, indicator_univ] at h
  exact Real.not_summable_one_div_natCast ((summable_nat_add_iff 1).mp (by simpa using h'))

instance : summableFilter.NeBot := by
  refine ⟨fun h ↦ not_small_univ ?_⟩
  have : (∅ : Set ℕ) ∈ summableFilter := h ▸ mem_bot
  simpa using mem_summableFilter.mp this

theorem noLimit_summableFilter : NoLimit summableFilter := by
  intro g hg
  have hg' : Tendsto g atTop atTop := by
    have h : Tendsto g atTop cofinite := by
      refine hg.mono_right (le_cofinite_iff_compl_singleton_mem.mpr fun n ↦ ?_)
      rw [mem_summableFilter, compl_compl]
      simpa using small_finset {n}
    rwa [Nat.cofinite_eq_atTop] at h
  obtain ⟨φ, hφ, hgφ⟩ := strictMono_subseq_of_tendsto_atTop hg'
  let v (k : ℕ) : ℕ := g (φ (2 ^ k))
  have hpow : StrictMono fun k : ℕ ↦ 2 ^ k := pow_right_strictMono₀ (by norm_num)
  have hv : StrictMono v := hgφ.comp hpow
  have hs : Small (range v) := by
    refine (hv.injective.summable_iff fun n hn ↦ indicator_of_notMem hn _).mp ?_
    refine Summable.of_nonneg_of_le (fun k ↦ indicator_nonneg (fun n _ ↦ weight_nonneg n) _)
      (fun k ↦ ?_) summable_geometric_two
    rw [Function.comp_apply, indicator_of_mem (mem_range_self k), weight, one_div_pow]
    refine one_div_le_one_div_of_le (by positivity) ?_
    have h : 2 ^ k ≤ v k := hgφ.le_apply
    have h' : ((2 ^ k : ℕ) : ℝ) ≤ v k := Nat.cast_le.mpr h
    push_cast at h'
    linarith
  have hS : (range v)ᶜ ∈ summableFilter := by rwa [mem_summableFilter, compl_compl]
  obtain ⟨k, hk⟩ := ((hg.comp (hφ.comp hpow).tendsto_atTop).eventually hS).exists
  exact hk (mem_range_self k)

/-- A set that is not small has finite subsets of weight one off any finite set. -/
theorem exists_finset {K : Set ℕ} (hK : ¬ Small K) (T : Finset ℕ) :
    ∃ E : Finset ℕ, (E : Set ℕ) ⊆ K ∧ Disjoint E T ∧ 1 ≤ ∑ n ∈ E, weight n := by
  classical
  by_contra! h
  refine hK (Small.mono (T := (T : Set ℕ) ∪ (K \ T)) ((small_finset T).union ?_)
    fun n hn ↦ by by_cases h : n ∈ T <;> simp [h, hn])
  refine summable_of_sum_le (c := 1)
    (fun n ↦ indicator_nonneg (fun n _ ↦ weight_nonneg n) n) fun E ↦ ?_
  rw [Finset.sum_indicator_eq_sum_filter]
  refine (h (E.filter (· ∈ K \ (T : Set ℕ))) (fun n hn ↦ ?_)
    (Finset.disjoint_left.mpr fun n hn hT ↦ ?_)).le
  · exact (Finset.mem_filter.mp (Finset.mem_coe.mp hn)).2.1
  · exact (Finset.mem_filter.mp hn).2.2 hT

/-- Disjoint finite selections of weight one from sets that are not small. -/
theorem exists_disjoint {K : ℕ → Set ℕ} (hK : ∀ i, ¬ Small (K i)) :
    ∃ E : ℕ → Finset ℕ, (∀ i, (E i : Set ℕ) ⊆ K i) ∧ Pairwise (fun i j ↦ Disjoint (E i) (E j)) ∧
      ∀ i, 1 ≤ ∑ n ∈ E i, weight n := by
  classical
  choose e he hd hw using fun i ↦ exists_finset (hK i)
  let T : ℕ → Finset ℕ := fun i ↦ Nat.rec ∅ (fun i T ↦ T ∪ e i T) i
  have hT (i : ℕ) : T (i + 1) = T i ∪ e i (T i) := rfl
  have hmono : Monotone T := monotone_nat_of_le_succ fun i ↦ by
    rw [hT]; exact Finset.subset_union_left
  refine ⟨fun i ↦ e i (T i), fun i ↦ he i _, ?_, fun i ↦ hw i _⟩
  refine (pairwise_disjoint_on _).mpr fun i j hij ↦ ?_
  refine ((hd j (T j)).mono_right ?_).symm
  exact (Finset.subset_union_right.trans (hT i).ge).trans (hmono (Nat.succ_le_of_lt hij))

/-- Only finitely many members of a disjoint family of sets of weight one lie in a small set. -/
theorem finite_of_small {E : ℕ → Finset ℕ} (hd : Pairwise (fun i j ↦ Disjoint (E i) (E j)))
    (hw : ∀ i, 1 ≤ ∑ n ∈ E i, weight n) {S : Set ℕ} (hS : Small S) :
    {i | (E i : Set ℕ) ⊆ S}.Finite := by
  classical
  obtain ⟨T, hT⟩ := summable_iff_vanishing_norm.mp hS 1 one_pos
  have hf : (⋃ n ∈ T, {i | n ∈ E i}).Finite := T.finite_toSet.biUnion fun n _ ↦
    Set.Subsingleton.finite fun i hi j hj ↦ by
      by_contra hij
      exact Finset.disjoint_left.mp (hd hij) hi hj
  refine hf.subset fun i hi ↦ ?_
  by_contra hn
  have hdT : Disjoint (E i) T := Finset.disjoint_left.mpr fun n hn' hnT ↦
    hn (mem_iUnion₂.mpr ⟨n, hnT, hn'⟩)
  have h := (le_abs_self _).trans_lt (hT (E i) hdT)
  rw [Finset.sum_congr rfl fun n hn ↦ indicator_of_mem (hi (Finset.mem_coe.mpr hn)) weight] at h
  exact (hw i).not_gt h

/-- The tree over the summable ideal has countable fan tightness. -/
theorem fanTightness_summable : FanTightness .fin (Tree summableFilter) := by
  refine fanTightness fun K hK ↦ ?_
  obtain ⟨E, hE, hd, hw⟩ := exists_disjoint fun i ↦ frequently_iff.mp (hK i)
  refine ⟨E, hE, (frequently_iff (K := {n | ∃ i, n ∈ E i})).mpr fun hs ↦ ?_⟩
  refine infinite_univ ((finite_of_small hd hw hs).subset fun i _ n hn ↦ ⟨i, hn⟩)

/-- The tree over the summable ideal has the Reznichenko property. -/
theorem reznichenkoSpace_summable : ReznichenkoSpace (Tree summableFilter) := by
  refine reznichenkoSpace fun K hK ↦ ?_
  obtain ⟨E, hE, hd, hw⟩ := exists_disjoint (K := fun _ ↦ K) fun _ ↦ frequently_iff.mp hK
  refine ⟨E, hE, hd, fun S hS ↦ (finite_of_small hd hw (mem_summableFilter.mp hS)).subset ?_⟩
  exact fun i hi n hn hnS ↦ eq_empty_iff_forall_notMem.mp hi n ⟨hn, hnS⟩

/-! ### The product of two ideals of finite sets -/

/-- The sets of pairs that contain almost all of almost all columns. -/
def productFilter : Filter (ℕ × ℕ) := (atTop : Filter ℕ).curry atTop

theorem mem_productFilter {S : Set (ℕ × ℕ)} :
    S ∈ productFilter ↔ ∀ᶠ a in atTop, ∀ᶠ b in atTop, (a, b) ∈ S := Iff.rfl

instance : productFilter.NeBot := by
  refine ⟨fun h ↦ ?_⟩
  have : (∅ : Set (ℕ × ℕ)) ∈ productFilter := h ▸ mem_bot
  obtain ⟨_, ha⟩ := (mem_productFilter.mp this).exists
  exact ha.exists.choose_spec

theorem noLimit_productFilter : NoLimit productFilter := by
  intro g hg
  have hcol (a : ℕ) : {k | (g k).1 = a}.Finite := by
    have h : {p : ℕ × ℕ | p.1 ≠ a} ∈ productFilter := by
      refine mem_productFilter.mpr ?_
      filter_upwards [eventually_gt_atTop a] with c hc
      exact Eventually.of_forall fun _ ↦ hc.ne'
    have h' := hg.eventually h
    rw [← Nat.cofinite_eq_atTop, eventually_cofinite] at h'
    exact h'.subset fun k hk h ↦ h hk
  have hS : {p : ℕ × ℕ | p ∉ range g} ∈ productFilter := by
    refine mem_productFilter.mpr (Eventually.of_forall fun a ↦ ?_)
    obtain ⟨m, hm⟩ := ((hcol a).image fun k ↦ (g k).2).bddAbove
    filter_upwards [eventually_gt_atTop m] with b hb
    rintro ⟨k, hk⟩
    exact hb.not_ge (hm ⟨k, by simp [hk], by simp [hk]⟩)
  obtain ⟨k, hk⟩ := (hg.eventually hS).exists
  exact hk (mem_range_self k)

/-- The tree over the product ideal has the Pytkeev property. -/
theorem pytkeevSpace_product : PytkeevSpace (Tree productFilter) := by
  refine pytkeevSpace fun K hK ↦ ?_
  have hK' : ∃ᶠ a in atTop, ∃ᶠ b in atTop, (a, b) ∈ K := by
    simpa only [Filter.Frequently, productFilter, eventually_curry_iff, not_not] using hK
  let I := {a : ℕ // ∃ᶠ b in atTop, (a, b) ∈ K}
  have : Nonempty I := hK'.exists.elim fun a ha ↦ ⟨⟨a, ha⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (I × ℕ)
  refine ⟨fun i ↦ {p | p.1 = (e i).1.val ∧ (e i).2 ≤ p.2 ∧ p ∈ K}, fun i ↦ ⟨fun p hp ↦ hp.2.2, ?_⟩,
    fun S hS ↦ ?_⟩
  · have hi : {b | (e i).2 ≤ b ∧ ((e i).1.val, b) ∈ K}.Infinite :=
      Nat.frequently_atTop_iff_infinite.mp
        (((e i).1.property.and_eventually (eventually_ge_atTop (e i).2)).mono fun b hb ↦ hb.symm)
    refine (hi.image (f := fun b ↦ ((e i).1.val, b)) fun _ _ _ _ h ↦ (Prod.mk.inj h).2).mono ?_
    rintro _ ⟨b, hb, rfl⟩
    exact ⟨rfl, hb.1, hb.2⟩
  · obtain ⟨a, ha, haS⟩ := (hK'.and_eventually (mem_productFilter.mp hS)).exists
    obtain ⟨m, hm⟩ := eventually_atTop.mp haS
    obtain ⟨i, hi⟩ := he (⟨a, ha⟩, m)
    refine ⟨i, fun p hp ↦ ?_⟩
    simp only [hi, mem_ofPred_eq] at hp
    have := hm p.2 hp.2.1
    rwa [← hp.1] at this

/-- A countable sequentially discrete space with countable π-weight, countable fan tightness and
the Reznichenko property need not be a Baire space. -/
theorem exists_sequentiallyDiscrete_fanTightness_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ SequentiallyDiscreteSpace X ∧
      CountablePiWeight X ∧ CountablePiCharacter X ∧ FanTightness .fin X ∧ ReznichenkoSpace X ∧
      ¬ BaireSpace X :=
  ⟨Tree summableFilter, inferInstance, inferInstance,
    sequentiallyDiscreteSpace noLimit_summableFilter, inferInstance, CountablePiWeight.character,
    fanTightness_summable, reznichenkoSpace_summable, not_baireSpace noLimit_summableFilter⟩

/-- A countable sequentially discrete space with the Pytkeev property need not be a Baire
space. -/
theorem exists_sequentiallyDiscrete_pytkeev_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ SequentiallyDiscreteSpace X ∧
      CountablePiWeight X ∧ PytkeevSpace X ∧ ¬ BaireSpace X :=
  ⟨Tree productFilter, inferInstance, inferInstance,
    sequentiallyDiscreteSpace noLimit_productFilter, inferInstance, pytkeevSpace_product,
    not_baireSpace noLimit_productFilter⟩

end TopologyByExample.OpenProblems.Solutions.FilterTreeNonBaire
