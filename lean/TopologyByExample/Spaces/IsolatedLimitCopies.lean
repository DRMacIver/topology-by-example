/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Spaces.CountableLadderTree
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CopiesWithLimit
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PSpaceCovers
import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Operators.StrategicMenger
import TopologyByExample.Theorems.TargetSumsTransfers
import all TopologyByExample.Theorems.CoverGames

/-!
# Copies of a compact space with uncountably many isolated points

A T₁ space `Z` with closed countable sets embeds in a compact T₁ space with one further point and
an uncountable set of isolated points. Countably many copies of this compact space, with a limit
point along `Z`, form a σ-compact space. For the disjoint sum of the ladder tree with countable
exceptional sets and the interval with countable deletions, this space is k-Menger, but it is not
k-Rothberger and the second player has no winning strategy in the k-Menger game.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A space `Z`, an uncountable set of isolated points, and a point at infinity. -/
inductive IsolatedLimit (Z : Type) : Type
  /-- The point with cofinite neighbourhoods. -/
  | infty : IsolatedLimit Z
  /-- The points of `Z`. -/
  | main (z : Z) : IsolatedLimit Z
  /-- The isolated points. -/
  | iso (a : ℝ) : IsolatedLimit Z

namespace IsolatedLimit

variable {Z : Type} [TopologicalSpace Z]

/-- An open set is open on `Z`, contains almost all isolated points if it meets `Z`, and is
cofinite if it contains the point at infinity. -/
instance : TopologicalSpace (IsolatedLimit Z) where
  IsOpen U := IsOpen (main ⁻¹' U) ∧ (∀ z, main z ∈ U → (iso ⁻¹' U)ᶜ.Countable) ∧
    (infty ∈ U → Uᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ by simp, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun z hz ↦ ?_, fun h ↦ ?_⟩
    · rw [preimage_inter, compl_inter]
      exact (hU.2.1 z hz.1).union (hV.2.1 z hz.2)
    · rw [compl_inter]
      exact (hU.2.2 h.1).union (hV.2.2 h.2)
  isOpen_sUnion S hS := by
    refine ⟨?_, fun z ⟨U, hU, hz⟩ ↦ ((hS U hU).2.1 z hz).mono
      (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hU))),
      fun ⟨U, hU, h⟩ ↦ ((hS U hU).2.2 h).subset fun a ha h ↦ ha ⟨U, hU, h⟩⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ (hS U hU).1

theorem isOpen_iff {U : Set (IsolatedLimit Z)} : IsOpen U ↔ IsOpen (main ⁻¹' U) ∧
    (∀ z, main z ∈ U → (iso ⁻¹' U)ᶜ.Countable) ∧ (infty ∈ U → Uᶜ.Finite) := Iff.rfl

theorem isOpen_iso_image (A : Set ℝ) : IsOpen (iso '' A : Set (IsolatedLimit Z)) := by
  refine ⟨?_, fun z ⟨_, _, h⟩ ↦ (nomatch h), fun ⟨_, _, h⟩ ↦ (nomatch h)⟩
  convert isOpen_empty
  exact eq_empty_of_forall_notMem fun z ⟨_, _, h⟩ ↦ nomatch h

theorem isCompact_of_infty {A : Set (IsolatedLimit Z)} (h : infty ∈ A) : IsCompact A := by
  refine isCompact_of_finite_subcover fun U hU hA ↦ ?_
  classical
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hA h)
  have hf := ((hU i).2.2 hi).inter_of_left A
  obtain ⟨t, ht⟩ := hf.isCompact.elim_finite_subcover U hU (inter_subset_right.trans hA)
  refine ⟨insert i t, fun x hx ↦ ?_⟩
  by_cases hxi : x ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) hxi
  · obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp (ht ⟨hxi, hx⟩)
    exact mem_biUnion (Finset.mem_insert_of_mem hk) hxk

instance : CompactSpace (IsolatedLimit Z) := ⟨isCompact_of_infty trivial⟩

instance [T1Space Z] : T1Space (IsolatedLimit Z) := by
  refine ⟨fun x ↦ ⟨?_, fun z _ ↦ ?_, fun _ ↦ by simp⟩⟩
  · have : (main ⁻¹' {x}ᶜ : Set Z) = (main ⁻¹' {x})ᶜ := rfl
    rw [this]
    refine (Set.Subsingleton.isClosed fun a ha b hb ↦ ?_).isOpen_compl
    exact main.inj ((mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm)
  · refine (Set.Subsingleton.countable (s := (iso ⁻¹' {x}ᶜ)ᶜ) fun a ha b hb ↦ ?_)
    exact iso.inj ((not_not.mp ha).trans (not_not.mp hb).symm)

theorem isInducing_main [T1Space Z] : IsInducing (main : Z → IsolatedLimit Z) := by
  refine ⟨TopologicalSpace.ext (funext fun V ↦ propext ?_)⟩
  rw [isOpen_induced_iff]
  refine ⟨fun hV ↦ ⟨main '' V ∪ range iso, ⟨?_, fun _ _ ↦ ?_, fun h ↦ ?_⟩, ?_⟩, ?_⟩
  · convert hV using 1
    ext z
    simp
  · convert countable_empty
    exact eq_empty_of_forall_notMem fun a ha ↦ ha (Or.inr ⟨a, rfl⟩)
  · rcases h with ⟨_, _, h⟩ | ⟨_, h⟩ <;> cases h
  · ext z
    simp
  · rintro ⟨W, hW, rfl⟩
    exact hW.1

omit [TopologicalSpace Z] in
theorem infty_notMem_range : infty ∉ range (main : Z → IsolatedLimit Z) := fun ⟨_, h⟩ ↦ nomatch h

omit [TopologicalSpace Z] in
theorem main_injective : Function.Injective (main : Z → IsolatedLimit Z) := fun _ _ ↦ main.inj

theorem avoids (hZ : ∀ D : Set Z, D.Countable → IsClosed D) :
    CopiesWithLimit.Avoids (main : Z → IsolatedLimit Z) := by
  intro z D hD hz
  refine ⟨(D ∪ {infty})ᶜ, IsOpen.mem_nhds ⟨?_, fun _ _ ↦ ?_, fun h ↦ (h (Or.inr rfl)).elim⟩ ?_,
    disjoint_left.mpr fun x hx hxD ↦ hx (Or.inl hxD)⟩
  · convert (hZ _ (hD.preimage main_injective)).isOpen_compl using 1
    ext x
    simp
  · refine (hD.preimage (f := iso) fun _ _ ↦ iso.inj).mono fun a ha ↦ ?_
    simpa using ha
  · rintro (h | h)
    exacts [hz h, nomatch h]

/-- A compact set without the point at infinity is finite. -/
theorem finite_of_isCompact (hZ : ∀ D : Set Z, D.Countable → IsClosed D)
    {K : Set (IsolatedLimit Z)} (hK : IsCompact K) (hi : infty ∉ K) : K.Finite := by
  by_contra hinf
  let D : Set (IsolatedLimit Z) := range fun n ↦ (Set.Infinite.natEmbedding K hinf n).val
  have hDK : D ⊆ K := range_subset_iff.mpr fun n ↦ (Set.Infinite.natEmbedding K hinf n).property
  have hDi : D.Infinite := infinite_range_of_injective
    (Subtype.val_injective.comp (Set.Infinite.natEmbedding K hinf).injective)
  have hDc : D.Countable := countable_range _
  have hcl {E : Set (IsolatedLimit Z)} (hE : E ⊆ D) : IsClosed (insert infty E) := by
    have hc := hDc.mono hE
    refine ⟨⟨?_, fun _ _ ↦ ?_, fun h ↦ (h (Or.inl rfl)).elim⟩⟩
    · convert (hZ _ (hc.preimage main_injective)).isOpen_compl using 1
      ext x
      simp
    · refine (hc.preimage (f := iso) fun _ _ ↦ iso.inj).mono fun a ha ↦ ?_
      simpa using ha
  have hcov : K ⊆ ⋃ d : D, (insert infty (D \ {d.val}))ᶜ := by
    intro x hx
    by_cases hxD : x ∈ D
    · refine mem_iUnion.mpr ⟨⟨x, hxD⟩, ?_⟩
      rintro (rfl | h)
      exacts [hi hx, h.2 rfl]
    · obtain ⟨d, hd⟩ := hDi.nonempty
      refine mem_iUnion.mpr ⟨⟨d, hd⟩, ?_⟩
      rintro (rfl | h)
      exacts [hi hx, hxD h.1]
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover _ (fun d ↦ (hcl sdiff_subset).isOpen_compl) hcov
  refine hDi ((t.finite_toSet.image Subtype.val).subset fun d hd ↦ ?_)
  obtain ⟨e, he, hde⟩ := mem_iUnion₂.mp (ht (hDK hd))
  refine ⟨e, he, ?_⟩
  by_contra hne
  exact hde (Or.inr ⟨hd, fun h ↦ hne h.symm⟩)

theorem countable_of_mem {U : Set (IsolatedLimit Z)} (hU : IsOpen U) {x : IsolatedLimit Z}
    (hx : x ∈ U) (h : ∀ a, x ≠ iso a) : (iso ⁻¹' U)ᶜ.Countable := by
  cases x with
  | infty => exact ((hU.2.2 hx).preimage fun _ _ _ _ ↦ iso.inj).countable
  | main z => exact hU.2.1 z hx
  | iso a => exact (h a rfl).elim

private theorem uncountable_neg : ¬(Iio (0 : ℝ)).Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Iio_real, not_le]
  exact Cardinal.aleph0_lt_continuum

/-- A set containing almost all isolated points contains one with negative index. -/
theorem exists_neg {A : Set ℝ} (hA : Aᶜ.Countable) : ∃ a < 0, a ∈ A := by
  by_contra! h
  exact uncountable_neg (hA.mono fun a ha ↦ h a ha)

/-- The compact space is Rothberger. -/
theorem rothberger : CoverGames.Wins .point .one .sequence (IsolatedLimit Z) := by
  classical
  have key (U : ℕ → Set (Set (IsolatedLimit Z))) (hU : ∀ n, CoverGames.Legal .point (U n)) :
      ∃ g : ℕ → Set (IsolatedLimit Z), (∀ n, g n ∈ U n) ∧ ∀ x, ∃ n, x ∈ g n := by
    have pick (n : ℕ) (x : IsolatedLimit Z) : ∃ u ∈ U n, x ∈ u := by
      obtain ⟨u, hu, hx⟩ := (hU n).2.2.2 {x} ⟨x, rfl⟩
      exact ⟨u, hu, hx rfl⟩
    choose p hp hxp using pick
    have hf := ((hU 0).2.1 _ (hp 0 infty)).2.2 (hxp 0 _)
    obtain ⟨f, hf⟩ := (hf.countable.insert infty).exists_eq_range (insert_nonempty _ _)
    refine ⟨fun n ↦ if n = 0 then p n infty else p n (f (n - 1)), fun n ↦ ?_, fun x ↦ ?_⟩
    · dsimp only
      split_ifs <;> exact hp n _
    by_cases hx : x ∈ p 0 infty
    · exact ⟨0, by simpa using hx⟩
    obtain ⟨n, rfl⟩ := hf.subset (Or.inr hx)
    exact ⟨n + 1, by simpa using hxp (n + 1) (f n)⟩
  choose! g hg hcov using key
  refine ⟨fun U n ↦ {g U n}, fun U V _ he ↦ ?_, fun U hU ↦
    ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hg U hU n), _, rfl⟩, ?_⟩⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  rintro _ ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := hcov U hU x
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, singleton_subset_iff.mpr hn⟩

/-- Replies in the strong Choquet game: isolated points are answered by their singletons. -/
def Reply (x : IsolatedLimit Z) (_ V : Set (IsolatedLimit Z)) : Prop := ∀ a, x = iso a → V = {x}

theorem reply_step (x : IsolatedLimit Z) (U : Set (IsolatedLimit Z)) (hU : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, V ⊆ U ∧ Reply x U V := by
  cases x with
  | iso a =>
    refine ⟨{iso a}, IsOpen.mem_nhds ?_ rfl,
      singleton_subset_iff.mpr (mem_of_mem_nhds hU), fun _ _ ↦ rfl⟩
    simpa using isOpen_iso_image (Z := Z) {a}
  | infty => exact ⟨U, hU, Subset.rfl, fun _ h ↦ nomatch h⟩
  | main z => exact ⟨U, hU, Subset.rfl, fun _ h ↦ nomatch h⟩

theorem reply_win (x : ℕ → IsolatedLimit Z) (U : ℕ → Set (IsolatedLimit Z))
    (hU : ∀ n, U n ∈ 𝓝 (x n)) (hanti : Antitone U)
    (h : ∀ n, ∃ V ∈ 𝓝 (x n), V ⊆ U n ∧ Reply (x n) (U n) V ∧ U (n + 1) ⊆ V) :
    ∃ y, ∀ n, y ∈ U n := by
  by_cases hx : ∃ n a, x n = iso a
  · obtain ⟨n, a, hn⟩ := hx
    obtain ⟨V, -, -, hR, hV⟩ := h n
    refine ⟨x n, fun m ↦ ?_⟩
    have hm := mem_of_mem_nhds (hU (max m (n + 1)))
    have he := hV (hanti (le_max_right m (n + 1)) hm)
    rw [hR a hn, mem_singleton_iff] at he
    exact hanti (le_max_left m (n + 1)) (he ▸ hm)
  push Not at hx
  have hc (n : ℕ) : (iso ⁻¹' U n)ᶜ.Countable := by
    obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.mp (hU n)
    exact (countable_of_mem hW hxW (hx n)).mono (compl_subset_compl.mpr (preimage_mono hWU))
  obtain ⟨a, -, ha⟩ := exists_neg (A := ⋂ n, iso ⁻¹' U n) (by
    rw [compl_iInter]
    exact countable_iUnion hc)
  exact ⟨iso a, fun n ↦ mem_iInter.mp ha n⟩

end IsolatedLimit

namespace IsolatedLimitCopies

open CopiesWithLimit IsolatedLimit CoverGames

variable {Z : Type} [TopologicalSpace Z]

/-- Copies of the compact space with a limit point along `Z`. -/
abbrev Copies (Z : Type) [TopologicalSpace Z] : Type :=
  CopiesWithLimit (main : Z → IsolatedLimit Z)

instance [T1Space Z] : T1Space (Copies Z) := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | limit =>
    refine CopiesWithLimit.isClosed_iff.mpr ⟨fun n ↦ ?_, fun h ↦ (h rfl).elim⟩
    have : {s | (pt s n : Copies Z) ∈ ({limit} : Set (Copies Z))} = ∅ :=
      eq_empty_of_forall_notMem fun s h ↦ by cases mem_singleton_iff.mp h
    rw [this]
    exact isClosed_empty
  | pt s n => simpa using (isClosedEmbedding_pt n).isClosedMap {s} isClosed_singleton

instance [T1Space Z] : StronglyChoquetSpace (Copies Z) :=
  CopiesWithLimit.stronglyChoquetSpace Reply reply_step reply_win

theorem not_kcSpace [T1Space Z] [Nonempty Z] : ¬KCSpace (Copies Z) := fun _ ↦ by
  let z : Z := Classical.arbitrary Z
  have hK : IsCompact ((fun s ↦ pt s 0) '' {main z}ᶜ : Set (Copies Z)) :=
    (isCompact_of_infty (by simp)).image (continuous_pt 0)
  have h := ((KCSpace.isClosed_of_isCompact _ hK).preimage (continuous_pt 0)).isOpen_compl
  rw [(pt_injective 0).preimage_image, compl_compl] at h
  obtain ⟨a, -, ha⟩ := exists_neg (h.2.1 z rfl)
  cases ha

/-- The isolated points of negative index in one copy, with its point at infinity, form a
nonclosed retract. -/
theorem not_closedRetracts [T1Space Z] [Nonempty Z] : ¬ClosedRetracts (Copies Z) := fun h ↦ by
  classical
  let B : Set (Copies Z) := (fun s ↦ pt s 0) '' (iso '' Iio 0)
  let f (x : Copies Z) : Copies Z := if x ∈ B then x else pt infty 0
  have hBo {A : Set (Copies Z)} (hA : A ⊆ B) : IsOpen A := by
    obtain ⟨C, hC, rfl⟩ := subset_image_iff.mp hA
    obtain ⟨D, -, rfl⟩ := subset_image_iff.mp hC
    exact isOpen_image (isOpen_iso_image D)
  have hf : Continuous f := by
    refine continuous_def.mpr fun U hU ↦ ?_
    by_cases hi : pt infty 0 ∈ U
    · have hfin : (B \ U).Finite := by
        refine (((hU.1 0).2.2 hi).image fun s ↦ pt s 0).subset ?_
        rintro _ ⟨⟨s, -, rfl⟩, hs⟩
        exact mem_image_of_mem _ hs
      convert hfin.isClosed.isOpen_compl using 1
      ext x
      by_cases hx : x ∈ B <;> simp [f, hx, hi]
    · refine hBo fun x hx ↦ ?_
      by_contra hxB
      simp only [mem_preimage, f, hxB, ite_false] at hx
      exact hi hx
  have hcl := h.out (insert (pt infty 0) B) f hf (fun x ↦ by
    by_cases hx : x ∈ B
    · simp only [f, hx, ite_true]
      exact Or.inr hx
    · simp only [f, hx, ite_false]
      exact Or.inl rfl) (by
    rintro x (rfl | hx)
    · change (if _ then _ else _) = _
      split_ifs <;> rfl
    · simp only [f, hx, ite_true, id])
  let z : Z := Classical.arbitrary Z
  have hz : (pt (main z) 0 : Copies Z) ∉ insert (pt infty 0) B := by
    rintro (h | ⟨_, ⟨a, -, rfl⟩, h⟩)
    · cases (pt.inj h).1
    · cases (pt.inj h).1
  obtain ⟨a, ha, h⟩ := exists_neg ((hcl.isOpen_compl.1 0).2.1 z hz)
  exact h (Or.inr ⟨_, ⟨a, ha, rfl⟩, rfl⟩)

theorem not_semiregularSpace [T1Space Z] [Nontrivial Z] : ¬SemiregularSpace (Copies Z) :=
  fun _ ↦ by
  obtain ⟨z, w, hzw⟩ := exists_pair_ne Z
  have hU : IsOpen ((fun s ↦ pt s 0) '' {main w}ᶜ : Set (Copies Z)) :=
    isOpen_image isOpen_compl_singleton
  obtain ⟨V, hV, hzV, hVU⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    (mem_image_of_mem _ (show main z ∈ ({main w}ᶜ : Set (IsolatedLimit Z)) from
      fun h ↦ hzw (main.inj h))) hU
  have hVo := SemiregularSpace.isTopologicalBasis.isOpen hV
  let G : Set (IsolatedLimit Z) := range main ∪ iso '' {a | pt (iso a) 0 ∈ V}
  have hc := (hVo.1 0).2.1 z hzV
  have hG : IsOpen G := by
    refine ⟨?_, fun _ _ ↦ hc.mono
      (compl_subset_compl.mpr fun a h ↦ Or.inr ⟨a, h, rfl⟩), fun h ↦ ?_⟩
    · convert isOpen_univ (X := Z)
      exact eq_univ_of_forall fun x ↦ Or.inl ⟨x, rfl⟩
    · rcases h with ⟨_, h⟩ | ⟨_, _, h⟩ <;> cases h
  have hGV : (fun s ↦ pt s 0) '' G ⊆ closure V := by
    rintro _ ⟨_, ⟨x, rfl⟩ | ⟨a, ha, rfl⟩, rfl⟩
    · refine mem_closure_iff.mpr fun W hW hx ↦ ?_
      obtain ⟨a, -, ha⟩ := exists_neg (A := {a | pt (iso a) 0 ∈ W} ∩ {a | pt (iso a) 0 ∈ V})
        (by rw [compl_inter]; exact ((hW.1 0).2.1 x hx).union hc)
      exact ⟨_, ha⟩
    · exact subset_closure ha
  have hw : pt (main w) 0 ∈ interior (closure V) :=
    interior_maximal hGV (isOpen_image hG) ⟨_, Or.inl ⟨w, rfl⟩, rfl⟩
  rw [show interior (closure V) = V from hV] at hw
  obtain ⟨s, hs, h⟩ := hVU hw
  exact hs (pt.inj h).1

/-! ### Compact sets -/

/-- A compact set without the limit point lies in finitely many copies. -/
theorem exists_subset_first {K : Set (Copies Z)} (hK : IsCompact K) (hl : limit ∉ K) :
    ∃ m, K ⊆ first main m := by
  have ho (m : ℕ) : IsOpen (first (main : Z → IsolatedLimit Z) m) :=
    isOpen_biUnion fun n _ ↦ (isOpenEmbedding_pt n).isOpen_range
  refine hK.elim_directed_cover _ ho (fun x hx ↦ ?_) (directed_of_isDirected_le fun a b hab ↦
    biUnion_subset_biUnion_left (Iio_subset_Iio hab))
  cases x with
  | limit => exact (hl hx).elim
  | pt s n => exact mem_iUnion.mpr ⟨n + 1, pt_mem_first.mpr n.lt_succ_self⟩

theorem isCompact_trace {K : Set (Copies Z)} (hK : IsCompact K) (n : ℕ) :
    IsCompact {s | pt s n ∈ K} := (isClosedEmbedding_pt n).isCompact_preimage hK

private theorem eq_iUnion {K : Set (Copies Z)} {m : ℕ} (h : K ⊆ first main m) :
    K = ⋃ n ∈ Iio m, (fun s ↦ pt s n) '' {s | pt s n ∈ K} := by
  ext x
  refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
  · obtain ⟨n, hn, s, rfl⟩ := mem_iUnion₂.mp (h hx)
    exact mem_biUnion hn ⟨s, hx, rfl⟩
  · obtain ⟨n, -, s, hs, rfl⟩ := mem_iUnion₂.mp hx
    exact hs

private theorem isCompact_of_sdiff {X : Type*} [TopologicalSpace X] {x : X} {A : Set X}
    (hx : x ∈ A) (h : ∀ U, IsOpen U → x ∈ U → IsCompact (A \ U)) : IsCompact A := by
  classical
  refine isCompact_of_finite_subcover fun U hU hA ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hA hx)
  obtain ⟨t, ht⟩ := (h _ (hU i) hi).elim_finite_subcover U hU (sdiff_subset.trans hA)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases hyi : y ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) hyi
  · obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp (ht ⟨hy, hyi⟩)
    exact mem_biUnion (Finset.mem_insert_of_mem hk) hyk

theorem coherentSpace (hZ : ∀ D : Set Z, D.Countable → IsClosed D) : CoherentSpace (Copies Z) := by
  have key {K L : Set (Copies Z)} (hK : IsCompact K) (hL : IsCompact L) (h : limit ∉ K ∩ L) :
      IsCompact (K ∩ L) := by
    have hsub : ∃ m, K ∩ L ⊆ first main m := by
      by_cases hl : limit ∈ K
      · exact (exists_subset_first hL fun h' ↦ h ⟨hl, h'⟩).imp fun _ ↦ inter_subset_right.trans
      · exact (exists_subset_first hK hl).imp fun _ ↦ inter_subset_left.trans
    obtain ⟨m, hm⟩ := hsub
    rw [eq_iUnion hm]
    refine (finite_Iio m).isCompact_biUnion fun n _ ↦ IsCompact.image ?_ (continuous_pt n)
    by_cases hi : (pt infty n : Copies Z) ∈ K ∩ L
    · exact isCompact_of_infty hi
    refine Set.Finite.isCompact ?_
    by_cases hl : (pt infty n : Copies Z) ∈ K
    · exact (finite_of_isCompact hZ (isCompact_trace hL n) fun h' ↦ hi ⟨hl, h'⟩).subset
        fun _ h ↦ h.2
    · exact (finite_of_isCompact hZ (isCompact_trace hK n) hl).subset fun _ h ↦ h.1
  refine ⟨fun K L hK _ hL _ ↦ ?_⟩
  by_cases h : limit ∈ K ∩ L
  · refine isCompact_of_sdiff h fun U hU hl ↦ ?_
    have he : (K ∩ L) \ U = (K \ U) ∩ (L \ U) := by
      ext
      simp only [Set.mem_sdiff, mem_inter_iff]
      tauto
    rw [he]
    exact key (hK.diff hU) (hL.diff hU) fun h ↦ h.1.2 hl
  · exact key hK hL h

theorem wellFilteredSpace (hZ : ∀ D : Set Z, D.Countable → IsClosed D) :
    WellFilteredSpace (Copies Z) := by
  classical
  refine ⟨fun 𝒦 hne hdir hK U hU hsub ↦ ?_⟩
  have avoid {T : Set (Copies Z)} (hT : T.Finite) (h : ∀ x ∈ T, x ∉ U) :
      ∃ K ∈ 𝒦, ∀ x ∈ T, x ∉ K := by
    induction T, hT using Set.Finite.induction_on with
    | empty => exact hne.imp fun K hK ↦ ⟨hK, by simp⟩
    | insert _ _ ih =>
      obtain ⟨K, hK, hKs⟩ := ih fun x hx ↦ h x (Or.inr hx)
      obtain ⟨L, hL, hLa⟩ : ∃ L ∈ 𝒦, _ ∉ L := by
        by_contra! hn
        exact h _ (Or.inl rfl) (hsub (mem_sInter.mpr hn))
      obtain ⟨M, hM, hMK, hML⟩ := hdir K hK L hL
      refine ⟨M, hM, ?_⟩
      rintro x (rfl | hx) hxM
      exacts [hLa (hML hxM), hKs x hx (hMK hxM)]
  obtain ⟨A, hA, hAl⟩ := avoid (T := {limit} \ U) ((finite_singleton _).sdiff) fun _ h ↦ h.2
  obtain ⟨m, hm⟩ := exists_subset_first ((hK A hA).1.diff hU) fun h ↦ hAl _ ⟨rfl, h.2⟩ h.1
  obtain ⟨B, hB, hBi⟩ := avoid (T := ((fun n ↦ pt infty n) '' Iio m) \ U)
    (((finite_Iio m).image _).sdiff) fun _ h ↦ h.2
  obtain ⟨C, hC, hCA, hCB⟩ := hdir A hA B hB
  have hfin : (C \ U).Finite := by
    rw [eq_iUnion ((sdiff_subset_sdiff_left hCA).trans hm)]
    refine (finite_Iio m).biUnion fun n hn ↦ Set.Finite.image _
      (finite_of_isCompact hZ (isCompact_trace ((hK C hC).1.diff hU) n) fun h ↦ ?_)
    exact hBi _ ⟨mem_image_of_mem _ hn, h.2⟩ (hCB h.1)
  obtain ⟨E, hE, hEC⟩ := avoid hfin fun _ h ↦ h.2
  obtain ⟨M, hM, hMC, hME⟩ := hdir C hC E hE
  exact ⟨M, hM, fun x hx ↦ not_not.mp fun h ↦ hEC x ⟨hMC hx, h⟩ (hME hx)⟩

/-! ### The example -/

/-- The unit interval with countable sets deleted from open sets. -/
abbrev Interval : Type := CountableDeletion unitInterval

/-- The second player wins the Menger game on the interval with countable deletions. -/
theorem strategicMenger_interval : Wins .point .fin .history Interval := by
  classical
  have key (O : Set (Set Interval)) : ∃ (G : Set (Set Interval)) (d : ℕ → Interval),
      Legal .point O → G ⊆ O ∧ G.Finite ∧ (⋃₀ G)ᶜ ⊆ range d := by
    by_cases hO : Legal .point O
    · choose u hu hxu using fun x : Interval ↦ hO.2.2.2 {x} ⟨x, rfl⟩
      choose V hV hxV C hC hVC using fun x ↦ hO.2.1 _ (hu x) x (hxu x rfl)
      obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V hV fun x _ ↦
        mem_iUnion.mpr ⟨x, hxV x⟩
      have hc : ((⋃₀ (u '' t))ᶜ : Set Interval).Countable := by
        refine (t.countable_toSet.biUnion fun x _ ↦ hC x).mono fun y hy ↦ ?_
        obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (ht (mem_univ (CountableDeletion.out y)))
        by_contra h
        exact hy ⟨u x, mem_image_of_mem _ hx, hVC x y hyx fun hyC ↦ h (mem_biUnion hx hyC)⟩
      have : Nonempty Interval := ⟨CountableDeletion.mk 0⟩
      obtain ⟨d, hd⟩ := countable_iff_exists_subset_range.mp hc
      exact ⟨_, d, fun _ ↦ ⟨image_subset_iff.mpr fun x _ ↦ hu x, t.finite_toSet.image _, hd⟩⟩
    · exact ⟨∅, fun _ ↦ CountableDeletion.mk 0, fun h ↦ (hO h).elim⟩
  choose G d hGd using key
  have pick (O : Set (Set Interval)) (x : Interval) : ∃ v, Legal .point O → v ∈ O ∧ x ∈ v := by
    by_cases hO : Legal .point O
    · obtain ⟨v, hv, hx⟩ := hO.2.2.2 {x} ⟨x, rfl⟩
      exact ⟨v, fun _ ↦ ⟨hv, hx rfl⟩⟩
    · exact ⟨∅, fun h ↦ (hO h).elim⟩
  choose p hp using pick
  refine ⟨fun O n ↦ G (O n) ∪ (fun k ↦ p (O n) (d (O 0) k)) '' Iic n, fun O P n h ↦ ?_,
    fun O hO ↦ ⟨fun n ↦ ⟨?_, ?_⟩, ?_⟩⟩
  · dsimp only
    rw [h n le_rfl, h 0 n.zero_le]
  · exact union_subset (hGd _ (hO n)).1 (image_subset_iff.mpr fun k _ ↦ (hp _ _ (hO n)).1)
  · exact (hGd _ (hO n)).2.1.union ((finite_Iic n).image _)
  rintro _ ⟨x, rfl⟩
  by_cases hx : x ∈ ⋃₀ G (O 0)
  · obtain ⟨v, hv, hxv⟩ := hx
    exact ⟨v, mem_iUnion.mpr ⟨0, Or.inl hv⟩, singleton_subset_iff.mpr hxv⟩
  · obtain ⟨k, rfl⟩ := (hGd _ (hO 0)).2.2 hx
    exact ⟨_, mem_iUnion.mpr ⟨k, Or.inr (mem_image_of_mem _ (mem_Iic.mpr le_rfl))⟩,
      singleton_subset_iff.mpr (hp _ _ (hO k)).2⟩

/-- The disjoint sum of the interval with countable deletions and the ladder tree with countable
exceptional sets. -/
abbrev Base : Type := Interval ⊕ CountableLadderTree.Space

private theorem closed_of_countable {X : Type*} [TopologicalSpace X] [PSpace X] [T1Space X]
    {D : Set X} (hD : D.Countable) : IsClosed D := by
  have := hD.to_subtype
  rw [← isOpen_compl_iff, show Dᶜ = ⋂ x : D, {x.val}ᶜ by ext; simp; grind]
  exact PSpace.isOpen_iInter _ fun _ ↦ isOpen_compl_singleton

theorem isClosed_of_countable {D : Set Base} (hD : D.Countable) : IsClosed D :=
  isClosed_sum_iff.mpr ⟨CountableDeletion.isClosedOfCountable (hD.preimage Sum.inl_injective),
    closed_of_countable (hD.preimage Sum.inr_injective)⟩

/-- The σ-compact example. -/
abbrev Space : Type := Copies Base

theorem avoids_main : Avoids (main : Base → IsolatedLimit Base) :=
  avoids fun _ ↦ isClosed_of_countable

instance : CoherentSpace Space := coherentSpace fun _ ↦ isClosed_of_countable

instance : WellFilteredSpace Space := wellFilteredSpace fun _ ↦ isClosed_of_countable

theorem kMenger : Wins .compact .fin .sequence Space :=
  wins_compact isInducing_main.continuous avoids_main
    (TargetTransfers.sum_omega strategicMenger_interval PSpace.omegaRothberger.finite)

theorem not_strategicKMenger : ¬Wins .compact .fin .history Space := fun h ↦
  CountableLadderTree.not_strategicMenger (SumMenger.strategically_menger_sum_iff.mp
    (strategicMenger_of_compact isInducing_main avoids_main infty_notMem_range h)).2

theorem not_kRothberger : ¬Wins .compact .one .sequence Space := fun h ↦ by
  refine not_rothberger_of_interval (X := Base)
    (f := Sum.elim (fun x ↦ 5 * (CountableDeletion.out (X := unitInterval) x : ℝ)) fun _ ↦ 0) ?_ ?_
    (rothberger_of_omega
      (omegaRothberger_of_compact isInducing_main avoids_main infty_notMem_range h))
  · exact ((continuous_const.mul continuous_subtypeVal).comp
      CountableDeletion.continuousOut).sumElim continuous_const
  · intro y hy
    refine ⟨.inl (CountableDeletion.mk ⟨y / 5, by linarith [hy.1], by linarith [hy.2]⟩), ?_⟩
    change 5 * (y / 5) = y
    ring

theorem rothberger : Wins .point .one .sequence Space :=
  CopiesWithLimit.rothberger IsolatedLimit.rothberger

theorem not_nowhereLocallyCompactSpace : ¬NowhereLocallyCompactSpace Space :=
  have : Nonempty (IsolatedLimit Base) := ⟨infty⟩
  CopiesWithLimit.not_nowhereLocallyCompactSpace

private def zero : Base := .inl (CountableDeletion.mk 0)

private def ring (n : ℕ) : Set Base :=
  Sum.inl '' (CountableDeletion.out ⁻¹' {x | (1 : ℝ) / (n + 2) ≤ x ∧ (x : ℝ) ≤ 1 / (n + 1)})

private theorem exists_ring {U : Set Base} (hU : IsOpen U) (h : zero ∈ U) :
    ∃ m, ∀ n ≥ m, (ring n ∩ U).Nonempty := by
  obtain ⟨V, hV, h0, C, hC, hVC⟩ := (isOpen_sum_iff.mp hU).1 _ h
  obtain ⟨e, he, hb⟩ := Metric.isOpen_iff.mp hV _ h0
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt he
  refine ⟨m, fun n hn ↦ ?_⟩
  have hn2 : (0 : ℝ) < n + 1 := by positivity
  have hlt : (1 : ℝ) / (n + 2) < 1 / (n + 1) := one_div_lt_one_div_of_lt hn2 (by linarith)
  have hle1 : (1 : ℝ) / (n + 1) ≤ 1 := by
    rw [div_le_one hn2]
    linarith [n.cast_nonneg (α := ℝ)]
  have hle : (1 : ℝ) / (n + 1) ≤ 1 / (m + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
  have hpos : (0 : ℝ) < 1 / (n + 2) := by positivity
  obtain ⟨y, hy, hyC⟩ : ∃ y ∈ Icc ((1 : ℝ) / (n + 2)) (1 / (n + 1)), y ∉ Subtype.val '' C := by
    by_contra! hs
    have := (hC.image Subtype.val).mono hs
    rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_Icc_real hlt, ← not_lt] at this
    exact this Cardinal.aleph0_lt_continuum
  let x : unitInterval := ⟨y, hpos.le.trans hy.1, hy.2.trans hle1⟩
  refine ⟨.inl (CountableDeletion.mk x), mem_image_of_mem _ hy, hVC _ (hb ?_) fun h ↦
    hyC ⟨x, h, rfl⟩⟩
  rw [Metric.mem_ball, Subtype.dist_eq]
  change |y - 0| < e
  rw [sub_zero, abs_of_nonneg (hpos.le.trans hy.1)]
  exact (hy.2.trans hle).trans_lt hm

theorem not_locallyCompactSpace : ¬LocallyCompactSpace Space := by
  refine CopiesWithLimit.not_locallyCompactSpace isInducing_main.continuous main_injective
    avoids_main (z := zero) fun h ↦ ?_
  obtain ⟨m, hm⟩ := exists_ring h rfl
  obtain ⟨_, ⟨x, hx, rfl⟩, h⟩ := hm m le_rfl
  have hx0 : x = CountableDeletion.mk 0 := Sum.inl.inj (mem_singleton_iff.mp h)
  subst hx0
  have h1 : (1 : ℝ) / (m + 2) ≤ 0 := hx.1
  exact absurd h1 (not_le.mpr (by positivity))

theorem not_compactlyCoherentSpace : ¬CompactlyCoherentSpace Space := fun _ ↦ by
  let R (n : ℕ) : Set (IsolatedLimit Base) := insert infty (main '' ring n)
  let A : Set Space := {x | ∃ n, ∃ s ∈ R n, x = pt s n}
  have hAn (n : ℕ) : {s | (pt s n : Space) ∈ A} = R n := by
    ext s
    constructor
    · rintro ⟨k, t, ht, h⟩
      obtain ⟨rfl, rfl⟩ := pt.inj h
      exact ht
    · exact fun hs ↦ ⟨n, s, hs, rfl⟩
  have hring (n : ℕ) : IsClosed (ring n) := by
    refine IsClosedEmbedding.inl.isClosedMap _
      (IsClosed.preimage CountableDeletion.continuousOut ?_)
    exact (isClosed_le continuous_const continuous_subtypeVal).inter
      (isClosed_le continuous_subtypeVal continuous_const)
  have hR (n : ℕ) : IsClosed (R n) := by
    refine ⟨⟨?_, fun _ _ ↦ ?_, fun h ↦ (h (Or.inl rfl)).elim⟩⟩
    · convert (hring n).isOpen_compl using 1
      ext z
      simp [R]
    · convert countable_empty
      refine eq_empty_of_forall_notMem fun a ha ↦ ha ?_
      rintro (h | ⟨_, _, h⟩) <;> cases h
  have hlim : limit ∉ A := by
    rintro ⟨n, s, -, h⟩
    cases h
  have hfin (z : Base) : ∃ m, ∀ n ≥ m, main z ∉ R n := by
    by_contra! hn
    obtain ⟨n, -, h | ⟨_, ⟨x, hx, rfl⟩, h⟩⟩ := hn 0
    · cases h
    obtain rfl := main.inj h
    obtain ⟨k, hk, h | ⟨_, ⟨y, hy, rfl⟩, h⟩⟩ := hn (n + 2)
    · cases h
    obtain rfl := Sum.inl.inj (main.inj h)
    have h1 : (1 : ℝ) / (n + 2) ≤ 1 / (k + 1) := hx.1.trans hy.2
    have h2 : (n : ℝ) + 2 < k + 1 := by exact_mod_cast Nat.lt_succ_of_le hk
    exact h1.not_gt (one_div_lt_one_div_of_lt (by positivity) h2)
  have hA : IsClosed A := by
    refine (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hK ↦ ?_
    obtain ⟨m, F, hF, hs⟩ := exists_subset_tail avoids_main hK
    choose q hq using hfin
    obtain ⟨M, hM⟩ := (hF.image q).bddAbove
    have hc : IsClosed (A ∩ first main (max m (M + 1))) := by
      refine CopiesWithLimit.isClosed_iff.mpr ⟨fun n ↦ ?_, fun _ z ↦
        ⟨univ, univ_mem, max m (M + 1), fun n hn s _ h ↦ ?_⟩⟩
      · by_cases hn : n < max m (M + 1)
        · convert hR n using 1
          rw [← hAn]
          ext s
          exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, pt_mem_first.mpr hn⟩⟩
        · have he : {s | (pt s n : Space) ∈ A ∩ first main (max m (M + 1))} = ∅ :=
            eq_empty_of_forall_notMem fun s h ↦ hn (pt_mem_first.mp h.2)
          rw [he]
          exact isClosed_empty
      · exact (pt_mem_first.mp h.2).not_ge hn
    convert hc.preimage continuous_subtypeVal using 1
    ext ⟨x, hx⟩
    refine ⟨fun h ↦ ⟨h, ?_⟩, fun h ↦ h.1⟩
    rcases hs hx with rfl | h' | ⟨z, hz, n, rfl⟩
    · exact (hlim h).elim
    · exact biUnion_subset_biUnion_left (Iio_subset_Iio (le_max_left _ _)) h'
    · refine pt_mem_first.mpr (not_le.mp fun hn ↦ ?_)
      refine hq z n ?_ (hAn n ▸ h)
      exact (hM (mem_image_of_mem q hz)).trans (by omega)
  obtain ⟨N, hN, m, hm⟩ := hA.isOpen_compl.2 hlim zero
  obtain ⟨W, hWN, hW, h0⟩ := mem_nhds_iff.mp hN
  obtain ⟨k, hk⟩ := exists_ring hW.1 h0
  obtain ⟨z, hz, hzW⟩ := hk (max m k) (le_max_right _ _)
  exact hm (max m k) (le_max_left _ _) _ (hWN hzW) ⟨_, _, Or.inr (mem_image_of_mem _ hz), rfl⟩

end IsolatedLimitCopies

end TopologyByExample
