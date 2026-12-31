/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.WeissCountablyCompact

/-!
# Separated families and perfectly normal compacta

A point `z` of a space with a base `U i`, for `i < ω₁`, is described by the set of all `i` such
that `z` is in `U i`. So a regular space of weight at most `ℵ₁` is described by a family of subsets
of `ω₁`. A family is *left-separated* if it contains an `ω₁`-sequence of points each of which has a
basic neighbourhood without earlier points of the sequence.

* `CompactFamiliesPointed`: every nonempty compact regular family is left-separated or contains a
  point which is determined by countably many of its indices.
* `UncoveredFamiliesSeparated`: let `X` be a compact regular family in which every sequence has a
  convergent subsequence, and let `J` be a set of indices. If no countable part of `J` covers all
  points of `X` which are covered by `J`, then `X` is left-separated.
* `perfectlyNormalSpace_of_families`: under these two statements every hereditarily separable
  compact Hausdorff space is perfectly normal.

Suppose that a hereditarily separable compact Hausdorff space is not perfectly normal. Then some
continuous image `Y` of weight at most `ℵ₁` has points `x a` and continuous functions `g a`, for
`a < ω₁`, such that `g a (x a) = 1`, and `g a (x b) = 0` for `a < b`. By the first statement each
nonempty closed subset of `Y` has a point of countable character, so `Y` is sequentially compact.
The second statement applies to `Y` and the basic sets contained in some `{g a > 0}`. So `Y` is not
hereditarily separable.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-! ### Families of sets of indices -/

/-- The sets of all members of `Z` which contain a given index form a base of a regular
topology on `Z`. -/
structure IsRegularFamily (Z : Set (Set OmegaOne)) : Prop where
  nonempty : ∀ z ∈ Z, z.Nonempty
  base : ∀ z ∈ Z, ∀ i ∈ z, ∀ j ∈ z, ∃ k ∈ z, ∀ w ∈ Z, k ∈ w → i ∈ w ∧ j ∈ w
  regular : ∀ z ∈ Z, ∀ i ∈ z, ∃ j ∈ z, ∀ w ∈ Z, i ∈ w ∨ ∃ k ∈ w, ∀ v ∈ Z, j ∈ v → k ∉ v

/-- The family `Z` contains an `ω₁`-sequence of points each of which has a basic neighbourhood
without earlier points of the sequence. -/
@[expose] def HasLeftSeparated (Z : Set (Set OmegaOne)) : Prop :=
  ∃ x : OmegaOne → Set OmegaOne, ∀ a, x a ∈ Z ∧ ∃ i ∈ x a, ∀ b < a, i ∉ x b

/-- Every cover of `X` by basic sets has a finite subcover. -/
@[expose] def IsCompactFamily (X : Set (Set OmegaOne)) : Prop :=
  ∀ I : Set OmegaOne, (∀ c : Finset OmegaOne, (c : Set OmegaOne) ⊆ I →
    ∃ z ∈ X, ∀ i ∈ c, i ∉ z) → ∃ z ∈ X, ∀ i ∈ I, i ∉ z

/-- Every nonempty compact regular family is left-separated or has a point which is determined by
countably many indices. -/
@[expose] def CompactFamiliesPointed : Prop :=
  ∀ X : Set (Set OmegaOne), X.Nonempty → IsRegularFamily X → IsCompactFamily X →
    HasLeftSeparated X ∨ ∃ z ∈ X, ∃ c ⊆ z, c.Countable ∧ ∀ w ∈ X, c ⊆ w → w = z

/-- A compact regular family `X` in which every sequence has a convergent subsequence, and a set `J`
of indices no countable part of which covers all points of `X` covered by `J`. -/
structure IsUncoveredFamily (X : Set (Set OmegaOne)) (J : Set OmegaOne) : Prop where
  regular : IsRegularFamily X
  compact : IsCompactFamily X
  sequences : ∀ s : ℕ → Set OmegaOne, (∀ k, s k ∈ X) → ∃ A : Set ℕ, A.Infinite ∧
    ∃ z ∈ X, ∀ i ∈ z, ∃ n, ∀ k ∈ A, n < k → i ∈ s k
  not_covered : ∀ c ⊆ J, c.Countable → ∃ z ∈ X, (∃ i ∈ z, i ∈ J) ∧ ∀ i ∈ c, i ∉ z

/-- Each family with the properties of `IsUncoveredFamily` is left-separated. -/
@[expose] def UncoveredFamiliesSeparated : Prop :=
  ∀ X J, IsUncoveredFamily X J → HasLeftSeparated X

/-! ### The family of a set of points -/

namespace SeparatedFamilies

variable {Y : Type*} [TopologicalSpace Y] {U : OmegaOne → Set Y}

/-- The set of the indices of all basic sets which contain the point `y`. -/
private def desc (U : OmegaOne → Set Y) (y : Y) : Set OmegaOne := {i | y ∈ U i}

private theorem exists_basic (hU : IsTopologicalBasis (range U)) {y : Y} {W : Set Y}
    (hW : IsOpen W) (hy : y ∈ W) : ∃ i, y ∈ U i ∧ U i ⊆ W := by
  obtain ⟨_, ⟨i, rfl⟩, h, h'⟩ := hU.exists_subset_of_mem_open hy hW
  exact ⟨i, h, h'⟩

private theorem isRegularFamily [RegularSpace Y] (hU : IsTopologicalBasis (range U)) (S : Set Y) :
    IsRegularFamily (desc U '' S) where
  nonempty := by
    rintro _ ⟨y, -, rfl⟩
    obtain ⟨i, hi, -⟩ := exists_basic hU isOpen_univ (mem_univ y)
    exact ⟨i, hi⟩
  base := by
    rintro _ ⟨y, -, rfl⟩ i hi j hj
    obtain ⟨k, hk, h⟩ := exists_basic hU ((hU.isOpen ⟨i, rfl⟩).inter (hU.isOpen ⟨j, rfl⟩))
      ⟨hi, hj⟩
    refine ⟨k, hk, ?_⟩
    rintro _ ⟨w, -, rfl⟩ hw
    exact h hw
  regular := by
    rintro _ ⟨y, -, rfl⟩ i hi
    obtain ⟨F, hF, hFc, hFi⟩ := exists_mem_nhds_isClosed_subset ((hU.isOpen ⟨i, rfl⟩).mem_nhds hi)
    obtain ⟨j, hj, hjF⟩ := exists_basic hU isOpen_interior (mem_interior_iff_mem_nhds.mpr hF)
    refine ⟨j, hj, ?_⟩
    rintro _ ⟨w, -, rfl⟩
    by_cases hw : w ∈ F
    · exact .inl (hFi hw)
    · obtain ⟨k, hk, hkF⟩ := exists_basic hU hFc.isOpen_compl hw
      refine .inr ⟨k, hk, ?_⟩
      rintro _ ⟨v, -, rfl⟩ hv hv'
      exact hkF hv' (interior_subset (hjF hv))

/-- In a hereditarily separable space no family of points is left-separated. -/
private theorem not_hasLeftSeparated [HereditarilySeparableSpace Y]
    (hU : IsTopologicalBasis (range U)) (S : Set Y) : ¬ HasLeftSeparated (desc U '' S) := by
  rintro ⟨x, hx⟩
  choose hxS i hi hsep using hx
  choose y _ hy using hxS
  simp only [← hy] at hi hsep
  exact OpenProblems.Solutions.MooreLSpace.not_separableSpace_range_of_leftSeparated
    (fun a ↦ hU.isOpen ⟨i a, rfl⟩) hi hsep (HereditarilySeparableSpace.out _)

/-! ### Points of countable character -/

section Compact

variable [CompactSpace Y] [T2Space Y] [HereditarilySeparableSpace Y]

omit [T2Space Y] [HereditarilySeparableSpace Y] in
private theorem isCompactFamily (hU : IsTopologicalBasis (range U)) {H : Set Y}
    (hH : IsClosed H) : IsCompactFamily (desc U '' H) := fun I hI ↦ by
  obtain ⟨z, hz⟩ : (H ∩ ⋂ i : I, (U i)ᶜ).Nonempty := by
    refine hH.isCompact.inter_iInter_nonempty _
      (fun i ↦ (hU.isOpen ⟨_, rfl⟩).isClosed_compl) fun u ↦ ?_
    classical
    obtain ⟨_, ⟨z, hz, rfl⟩, h⟩ := hI (u.image Subtype.val) (by
      intro i hi
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hi
      exact i.property)
    exact ⟨z, hz, mem_iInter₂.mpr fun i hi ↦ h _ (Finset.mem_image_of_mem _ hi)⟩
  exact ⟨_, ⟨z, hz.1, rfl⟩, fun i hi ↦ mem_iInter.mp hz.2 ⟨i, hi⟩⟩

/-- A nonempty closed set has a point which is determined by countably many basic sets. -/
private theorem exists_pointed (hP : CompactFamiliesPointed) (hU : IsTopologicalBasis (range U))
    {H : Set Y} (hH : IsClosed H) (hne : H.Nonempty) :
    ∃ z ∈ H, ∃ c : Set OmegaOne, c.Countable ∧ (∀ i ∈ c, z ∈ U i) ∧
      ∀ w ∈ H, (∀ i ∈ c, w ∈ U i) → w = z := by
  obtain h | ⟨_, ⟨z, hz, rfl⟩, c, hc, hcc, h⟩ := hP _ (hne.image (desc U))
    (isRegularFamily hU H) (isCompactFamily hU hH)
  · exact (not_hasLeftSeparated hU H h).elim
  · refine ⟨z, hz, c, hcc, fun i hi ↦ hc hi, fun w hw hcw ↦ ?_⟩
    have he : desc U w = desc U z := h _ ⟨w, hw, rfl⟩ hcw
    by_contra hne
    obtain ⟨i, hi, hiz⟩ := exists_basic hU isOpen_compl_singleton hne
    have hi' : i ∈ desc U z := he ▸ hi
    exact hiz hi' rfl

omit [HereditarilySeparableSpace Y] in
/-- An open neighbourhood inside a given one, with its closure. -/
private theorem exists_shrink {W : Set Y} (hW : IsOpen W) {z : Y} (hz : z ∈ W) :
    ∃ V, IsOpen V ∧ z ∈ V ∧ closure V ⊆ W := by
  obtain ⟨V, hV, hzV, h⟩ := (isCompact_singleton (x := z)).exists_isOpen_closure_subset
    (U := W) (by rw [nhdsSet_singleton]; exact hW.mem_nhds hz)
  exact ⟨V, hV, hzV rfl, h⟩

omit [HereditarilySeparableSpace Y] in
/-- Decreasing open neighbourhoods inside given ones, with their closures. -/
private theorem exists_shrinking {G : ℕ → Set Y} (hG : ∀ n, IsOpen (G n)) {z : Y}
    (hz : ∀ n, z ∈ G n) : ∃ O : ℕ → Set Y, (∀ n, IsOpen (O n)) ∧ (∀ n, z ∈ O n) ∧
      (∀ n, closure (O n) ⊆ G n) ∧ ∀ n, closure (O (n + 1)) ⊆ O n := by
  choose! V hVo hVz hV using fun (W : Set Y) (h : IsOpen W ∧ z ∈ W) ↦ exists_shrink h.1 h.2
  let O : ℕ → Set Y := fun n ↦ Nat.rec (V (G 0)) (fun n W ↦ V (W ∩ G (n + 1))) n
  have hO : ∀ n, IsOpen (O n) ∧ z ∈ O n := by
    intro n
    induction n with
    | zero => exact ⟨hVo _ ⟨hG 0, hz 0⟩, hVz _ ⟨hG 0, hz 0⟩⟩
    | succ n ih =>
      have h : IsOpen (O n ∩ G (n + 1)) ∧ z ∈ O n ∩ G (n + 1) :=
        ⟨ih.1.inter (hG _), ih.2, hz _⟩
      exact ⟨hVo _ h, hVz _ h⟩
  have hs (n) : closure (O (n + 1)) ⊆ O n ∩ G (n + 1) :=
    hV _ ⟨(hO n).1.inter (hG _), (hO n).2, hz _⟩
  refine ⟨O, fun n ↦ (hO n).1, fun n ↦ (hO n).2, fun n ↦ ?_,
    fun n ↦ (hs n).trans inter_subset_left⟩
  cases n with
  | zero => exact hV _ ⟨hG 0, hz 0⟩
  | succ n => exact (hs n).trans inter_subset_right

/-- **Points of decreasing sequences.** If the closures of the sets `D n` decrease and have a common
point, then they have a common point `z` with decreasing neighbourhoods `O k` such that the
intersections of `O k` with the closure of `D k` shrink to `z`. -/
private theorem exists_point (hP : CompactFamiliesPointed) (hU : IsTopologicalBasis (range U))
    {D : ℕ → Set Y} (hD : ∀ n, closure (D (n + 1)) ⊆ closure (D n)) {c : Y}
    (hc : ∀ n, c ∈ closure (D n)) :
    ∃ z, (∀ n, z ∈ closure (D n)) ∧ ∃ O : ℕ → Set Y, (∀ k, IsOpen (O k)) ∧ (∀ k, z ∈ O k) ∧
      (∀ k, O (k + 1) ⊆ O k) ∧
      ∀ W, IsOpen W → z ∈ W → ∃ k, O k ∩ closure (D k) ⊆ W := by
  obtain ⟨z, hz, I, hI, hzI, huniq⟩ := exists_pointed hP hU (H := ⋂ n, closure (D n))
    (isClosed_iInter fun _ ↦ isClosed_closure) ⟨c, mem_iInter.mpr hc⟩
  have hzD := mem_iInter.mp hz
  -- a sequence of open sets whose intersection is that of the sets with indices in `I`
  obtain ⟨G, hGo, hzG, hG⟩ : ∃ G : ℕ → Set Y, (∀ n, IsOpen (G n)) ∧ (∀ n, z ∈ G n) ∧
      ∀ w, (∀ n, w ∈ G n) → ∀ i ∈ I, w ∈ U i := by
    rcases I.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ mem_univ _, fun _ _ _ h ↦ h.elim⟩
    · obtain ⟨e, rfl⟩ := hI.exists_eq_range hne
      exact ⟨fun n ↦ U (e n), fun n ↦ hU.isOpen ⟨_, rfl⟩, fun n ↦ hzI _ ⟨n, rfl⟩, by
        rintro w hw _ ⟨n, rfl⟩
        exact hw n⟩
  obtain ⟨O, hOo, hzO, hOG, hO⟩ := exists_shrinking hGo hzG
  refine ⟨z, hzD, O, hOo, hzO,
    fun k ↦ subset_closure.trans (hO k), fun N hN hzN ↦ ?_⟩
  have hOanti : Antitone fun k ↦ closure (O k) :=
    antitone_nat_of_succ_le fun k ↦ (hO k).trans subset_closure
  have hDanti : Antitone fun k ↦ closure (D k) := antitone_nat_of_succ_le hD
  by_contra! hn
  obtain ⟨w, hw⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun k ↦ (closure (O k) ∩ closure (D k)) ∩ Nᶜ)
    (fun k ↦ inter_subset_inter_left _ (inter_subset_inter (hOanti k.le_succ) (hDanti k.le_succ)))
    (fun k ↦ by
      obtain ⟨w, hw, hwN⟩ := not_subset.mp (hn k)
      exact ⟨w, ⟨subset_closure hw.1, hw.2⟩, hwN⟩)
    ((isClosed_closure.inter isClosed_closure).inter hN.isClosed_compl).isCompact
    fun k ↦ (isClosed_closure.inter isClosed_closure).inter hN.isClosed_compl
  rw [mem_iInter] at hw
  have hwz : w = z := huniq w (mem_iInter.mpr fun n ↦ (hw n).1.2)
    (hG w fun n ↦ hOG n (hw n).1.1)
  exact (hw 0).2 (hwz ▸ hzN)

/-- Every sequence converges along an infinite set. -/
private theorem exists_convergent (hP : CompactFamiliesPointed)
    (hU : IsTopologicalBasis (range U)) (y : ℕ → Y) :
    ∃ A : Set ℕ, A.Infinite ∧ ∃ z, ∀ W, IsOpen W → z ∈ W → ∃ n, ∀ k ∈ A, n < k → y k ∈ W := by
  let D (n : ℕ) : Set Y := y '' Ici n
  have hD : Antitone D := fun _ _ h ↦ image_mono (Ici_subset_Ici.mpr h)
  obtain ⟨c, hc⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ closure (D n)) (fun n ↦ closure_mono (hD n.le_succ))
    (fun n ↦ ⟨y n, subset_closure ⟨n, self_mem_Ici, rfl⟩⟩) isClosed_closure.isCompact
    fun _ ↦ isClosed_closure
  obtain ⟨z, hz, O, hOo, hzO, hO, hlim⟩ := exists_point hP hU
    (fun n ↦ closure_mono (hD n.le_succ)) (mem_iInter.mp hc)
  have hOanti : Antitone O := antitone_nat_of_succ_le hO
  have hm (k) : ∃ m, k ≤ m ∧ y m ∈ O k := by
    obtain ⟨_, h, m, hm, rfl⟩ := mem_closure_iff.mp (hz k) _ (hOo k) (hzO k)
    exact ⟨m, hm, h⟩
  choose m hkm hmO using hm
  refine ⟨range m, infinite_of_not_bddAbove fun ⟨b, hb⟩ ↦
    (hb ⟨b + 1, rfl⟩).not_gt (hkm (b + 1)), z,
    fun W hW hzW ↦ ?_⟩
  obtain ⟨K, hK⟩ := hlim W hW hzW
  refine ⟨(Finset.range K).sup m, ?_⟩
  rintro _ ⟨k, rfl⟩ hk
  have hKk : K ≤ k := by
    by_contra! h
    exact (Finset.le_sup (Finset.mem_range.mpr h)).not_gt hk
  exact hK ⟨hOanti hKk (hmO k), subset_closure ⟨m k, hKk.trans (hkm k), rfl⟩⟩

/-! ### The uncovered family -/

/-- The basic sets on which one of `ω₁` continuous functions is positive form an uncovered family,
if the functions separate a sequence of points from the right. -/
private theorem isUncoveredFamily (hP : CompactFamiliesPointed)
    (hU : IsTopologicalBasis (range U)) {g : OmegaOne → Y → ℝ} (hg : ∀ a, Continuous (g a))
    {x : OmegaOne → Y} (hx : ∀ a, 0 < g a (x a)) (hsep : ∀ a b, a < b → g a (x b) = 0) :
    IsUncoveredFamily (desc U '' univ) {i | ∃ a, U i ⊆ {y | 0 < g a y}} := by
  refine ⟨isRegularFamily hU _, isCompactFamily hU isClosed_univ, fun s hs ↦ ?_, fun c hc hcc ↦ ?_⟩
  · choose y _ hys using hs
    obtain ⟨A, hA, z, hz⟩ := exists_convergent hP hU y
    refine ⟨A, hA, _, ⟨z, mem_univ z, rfl⟩, fun i hi ↦ ?_⟩
    obtain ⟨n, hn⟩ := hz _ (hU.isOpen ⟨i, rfl⟩) hi
    exact ⟨n, fun k hk hnk ↦ hys k ▸ hn k hk hnk⟩
  · choose! a ha using fun i (hi : i ∈ c) ↦ hc hi
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hcc.image a)
    obtain ⟨d, hd⟩ := exists_gt b
    obtain ⟨i, hi, hid⟩ := exists_basic hU (isOpen_lt continuous_const (hg d)) (hx d)
    refine ⟨_, ⟨x d, mem_univ _, rfl⟩, ⟨i, hi, d, hid⟩, fun i hi h ↦ ?_⟩
    have := ha i hi h
    exact (hsep _ d ((hb ⟨i, hi, rfl⟩).trans_lt hd) ▸ this : (0 : ℝ) < 0).false

end Compact

/-! ### Spaces of weight at most `ℵ₁` -/

open Cardinal in
/-- A subspace of a product of `ω₁` lines has a base indexed by `ω₁`. -/
private theorem exists_basis (S : Set (OmegaOne → ℝ)) :
    ∃ U : OmegaOne → Set S, IsTopologicalBasis (range U) := by
  let I := Finset (OmegaOne × ℚ × ℚ)
  let B (c : I) : Set S := {y | ∀ p ∈ c, (p.2.1 : ℝ) < y.val p.1 ∧ y.val p.1 < p.2.2}
  have hBo (c : I) : IsOpen (B c) := by
    have : B c = ⋂ p ∈ c, {y : S | (p.2.1 : ℝ) < y.val p.1 ∧ y.val p.1 < p.2.2} := by
      ext y
      simp [B]
    rw [this]
    refine isOpen_biInter_finset fun p _ ↦ ?_
    have h : Continuous fun y : S ↦ y.val p.1 := (continuous_apply _).comp continuous_subtypeVal
    exact (isOpen_lt continuous_const h).inter (isOpen_lt h continuous_const)
  have hB : IsTopologicalBasis (range B) := by
    refine isTopologicalBasis_of_isOpen_of_nhds (by rintro _ ⟨c, rfl⟩; exact hBo c)
      fun y W hy hW ↦ ?_
    obtain ⟨W, hW', rfl⟩ := isOpen_induced_iff.mp hW
    obtain ⟨_, ⟨V, F, hV, rfl⟩, hyV, hVW⟩ := (isTopologicalBasis_pi fun _ : OmegaOne ↦
      Real.isTopologicalBasis_Ioo_rat).exists_subset_of_mem_open hy hW'
    have h (a) (ha : a ∈ F) : ∃ p q : ℚ, V a = Ioo (p : ℝ) q := by
      have := hV a ha
      simp only [mem_iUnion, mem_singleton_iff] at this
      obtain ⟨p, q, -, h⟩ := this
      exact ⟨p, q, h⟩
    choose! p q hpq using h
    classical
    refine ⟨_, ⟨F.image fun a ↦ (a, p a, q a), rfl⟩, ?_, fun w hw ↦ hVW fun a ha ↦ ?_⟩
    · intro r hr
      obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp hr
      have := hyV a ha
      rwa [hpq a ha] at this
    · rw [hpq a ha]
      exact hw _ (Finset.mem_image_of_mem _ ha)
  have hI : #I = #OmegaOne := by
    rw [mk_finset_of_infinite, mk_prod, lift_id, lift_id]
    exact mul_eq_left (aleph0_le_mk _) ((mk_le_aleph0).trans (aleph0_le_mk _)) (mk_ne_zero _)
  obtain ⟨e⟩ := Cardinal.eq.mp hI
  exact ⟨B ∘ e.symm, by rwa [e.symm.surjective.range_comp]⟩

/-- A normal space which is not hereditarily Lindelöf admits a right-separated
sequence witnessed by continuous real functions. -/
theorem exists_rightSeparated_functions {X : Type*} [TopologicalSpace X] [T4Space X]
    (hL : ¬ HereditarilyLindelofSpace X) :
    ∃ (x : OmegaOne → X) (f : OmegaOne → X → ℝ), (∀ i, Continuous (f i)) ∧
      (∀ i, f i (x i) = 1) ∧ ∀ i j, i < j → f i (x j) = 0 := by
  obtain ⟨x, V, hV, hxV, hsep⟩ :=
    OpenProblems.Solutions.MooreLSpace.exists_rightSeparated_of_not_hereditarilyLindelofSpace' hL
  have hf (a) : ∃ f : X → ℝ, Continuous f ∧ f (x a) = 1 ∧ ∀ y ∉ V a, f y = 0 := by
    obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed (hV a).isClosed_compl
      (isClosed_singleton (x := x a)) (disjoint_singleton_right.mpr fun h ↦ h (hxV a))
    exact ⟨f, f.continuous, hf1 rfl, fun y hy ↦ hf0 hy⟩
  choose f hf hf1 hf0 using hf
  exact ⟨x, f, hf, hf1, fun a b hab ↦ hf0 a _ (hsep a b hab)⟩

end SeparatedFamilies

open SeparatedFamilies

/-- **Perfectly normal compacta.** Suppose that nonempty compact regular families are left-separated
or have points of countable character, and that uncovered families are left-separated. Then every
hereditarily separable compact Hausdorff space is perfectly normal. -/
theorem perfectlyNormalSpace_of_families (hP : CompactFamiliesPointed)
    (hQ : UncoveredFamiliesSeparated) {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [HereditarilySeparableSpace X] : PerfectlyNormalSpace X := by
  suffices HereditarilyLindelofSpace X from
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  by_contra hL
  obtain ⟨x, f, hf, hf1, hf0⟩ := exists_rightSeparated_functions hL
  let F : X → OmegaOne → ℝ := fun y a ↦ f a y
  have hF : Continuous F := continuous_pi hf
  have hF' : Continuous (rangeFactorization F) := hF.subtype_mk _
  have : CompactSpace (range F) := isCompact_iff_compactSpace.mp (isCompact_range hF)
  have : HereditarilySeparableSpace (range F) := ⟨fun S ↦ by
    have h : MapsTo (rangeFactorization F) (rangeFactorization F ⁻¹' S) S := fun _ h ↦ h
    have := HereditarilySeparableSpace.out (rangeFactorization F ⁻¹' S)
    have hs : Function.Surjective h.restrict := by
      rintro ⟨y, hy⟩
      obtain ⟨w, rfl⟩ := rangeFactorization_surjective y
      exact ⟨⟨w, hy⟩, rfl⟩
    exact hs.denseRange.separableSpace (hF'.restrict h)⟩
  obtain ⟨U, hU⟩ := exists_basis (range F)
  exact not_hasLeftSeparated hU _ (hQ _ _ (isUncoveredFamily hP hU
    (g := fun a y ↦ y.val a) (x := fun a ↦ rangeFactorization F (x a))
    (fun a ↦ (continuous_apply a).comp continuous_subtypeVal)
    (fun a ↦ by change 0 < f a (x a); rw [hf1]; exact one_pos)
    hf0))

end TopologyByExample
