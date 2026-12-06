/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10
import Halbeisen.Ch10.I10_0

/-!
# Halbeisen 10.4: nowhere dense, meagre and Baire sets of the Ellentuck space

Item 10.4 compares three topological notions for a family `A` of infinite subsets of `ω`, taken in the
Ellentuck topology: being nowhere dense, being meagre, and having the Baire property. It says that the
first is equivalent to being completely Ramsey-null, the second to being nowhere dense, and the third to
being completely Ramsey. Each family is viewed as a subset of the Ellentuck space by `ellentuckSet`, and
the three equivalences are stated as three theorems. The standing hypothesis `A ⊆ [ω]^ω` of the book is
an explicit hypothesis of each theorem, because the glossary predicates for completely Ramsey and
completely Ramsey-null sets do not require it. The side conditions of basic open sets are carried by the
glossary predicates themselves. The item's proofs are not part of this file's statements, and no part
of the item is deferred.

The proofs follow the book's argument. The open-set theorem of item 10.3 (every open family is completely
Ramsey) is proved here privately, by the good, bad and ugly sets of the book, since the separate file for
that item is not an import of this one. Countable additivity of the ideal of completely Ramsey-null sets
is proved from item 10.0 instead of through the cardinal `𝔥`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Basic facts about basic open sets -/

private lemma infSubsets_univ_iff (z : Set ℕ) : z ∈ infSubsets (univ : Set ℕ) ↔ z.Infinite := by
  rw [mem_infSubsets_nat]
  exact ⟨fun h => h.2, fun h => ⟨subset_univ z, h⟩⟩

private lemma mem_inf' {y x : Set ℕ} : y ∈ infSubsets x ↔ y ⊆ x ∧ y.Infinite :=
  mem_infSubsets_nat x y

private lemma basicOpen_mono_right {s : Finset ℕ} {x y : Set ℕ} (h : x ⊆ y) :
    basicOpen s x ⊆ basicOpen s y := by
  rintro z ⟨hz, h1, h2⟩
  exact ⟨hz, h1, h2.trans (Set.union_subset subset_union_left (h.trans subset_union_right))⟩

private lemma basicOpen_mono_stem {s t : Finset ℕ} {x w : Set ℕ} (hst : (s : Set ℕ) ⊆ t)
    (htw : (t : Set ℕ) ∪ w ⊆ (s : Set ℕ) ∪ x) : basicOpen t w ⊆ basicOpen s x := by
  rintro z ⟨hz, h1, h2⟩
  exact ⟨hz, hst.trans h1, h2.trans htw⟩

/-- Splitting an infinite set `z` at a finite initial segment: there are a finite `t ⊇ F` and an infinite
`w` with `t ∪ w = z` and `(t, w)` admissible. -/
private lemma exists_basic_around {z : Set ℕ} (hz : z.Infinite) (F : Finset ℕ) (hF : (F : Set ℕ) ⊆ z) :
    ∃ (t : Finset ℕ) (w : Set ℕ), IsBasicPair t w ∧ (t : Set ℕ) ∪ w = z ∧ F ⊆ t := by
  classical
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ∀ k ∈ F, k < n :=
    ⟨F.sup id + 1, fun k hk => Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)⟩
  refine ⟨(Finset.range n).filter (· ∈ z), z \ Set.Iio n, ⟨?_, ?_⟩, ?_, ?_⟩
  · rw [infSubsets_univ_iff]
    exact hz.sdiff (Set.finite_Iio n)
  · intro a ha b hb
    rw [Finset.mem_filter, Finset.mem_range] at ha
    have hbn : ¬ b < n := hb.2
    omega
  · ext k
    by_cases hkn : k < n <;> by_cases hkz : k ∈ z <;> simp [hkn, hkz]
  · intro k hk
    rw [Finset.mem_filter, Finset.mem_range]
    exact ⟨hn k hk, hF (Finset.mem_coe.2 hk)⟩

/-- Two basic open sets containing a common infinite set `z` have a common basic subset containing `z`. -/
private lemma exists_basic_inter {s₁ s₂ : Finset ℕ} {x₁ x₂ z : Set ℕ}
    (_h₁ : IsBasicPair s₁ x₁) (_h₂ : IsBasicPair s₂ x₂) (hz₁ : z ∈ basicOpen s₁ x₁)
    (hz₂ : z ∈ basicOpen s₂ x₂) :
    ∃ (t : Finset ℕ) (w : Set ℕ), IsBasicPair t w ∧ z ∈ basicOpen t w ∧ s₁ ⊆ t ∧
      basicOpen t w ⊆ basicOpen s₁ x₁ ∩ basicOpen s₂ x₂ := by
  have hzinf : z.Infinite := (infSubsets_univ_iff z).1 hz₁.1
  have hF : ((s₁ ∪ s₂ : Finset ℕ) : Set ℕ) ⊆ z := by
    rw [Finset.coe_union]
    exact Set.union_subset hz₁.2.1 hz₂.2.1
  obtain ⟨t, w, hbp, heq, hFt⟩ := exists_basic_around hzinf (s₁ ∪ s₂) hF
  have ht1 : (s₁ : Set ℕ) ⊆ t := fun a ha => hFt (Finset.mem_union_left _ (Finset.mem_coe.1 ha))
  have ht2 : (s₂ : Set ℕ) ⊆ t := fun a ha => hFt (Finset.mem_union_right _ (Finset.mem_coe.1 ha))
  have hzt : z ∈ basicOpen t w :=
    ⟨hz₁.1, Set.subset_union_left.trans heq.subset, heq.symm.subset⟩
  refine ⟨t, w, hbp, hzt, Finset.subset_union_left.trans hFt, ?_⟩
  refine Set.subset_inter (basicOpen_mono_stem ht1 ?_) (basicOpen_mono_stem ht2 ?_)
  · rw [heq]; exact hz₁.2.2
  · rw [heq]; exact hz₂.2.2

/-! ### The Ellentuck topology: basic sets generate it -/

/-- For an open subset of the Ellentuck space and a point of it, some basic open set around the point lies
inside the subset. -/
private lemma basic_of_isOpen_ellentuck {U : Set EllentuckSpace} (hU : IsOpen U) :
    ∀ p ∈ U, ∃ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x ∧ Subtype.val p ∈ basicOpen s x ∧
      ∀ q : EllentuckSpace, Subtype.val q ∈ basicOpen s x → q ∈ U := by
  have key : ∀ V : Set EllentuckSpace,
      TopologicalSpace.GenerateOpen {U | ∃ B ∈ basicFamily, U = ellentuckSet B} V →
        ∀ p ∈ V, ∃ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x ∧ Subtype.val p ∈ basicOpen s x ∧
          ∀ q : EllentuckSpace, Subtype.val q ∈ basicOpen s x → q ∈ V := by
    intro V hV
    induction hV with
    | basic W hW =>
      obtain ⟨B, hB, rfl⟩ := hW
      obtain ⟨s, x, hbp, rfl⟩ := hB
      intro p hp
      exact ⟨s, x, hbp, hp, fun q hq => hq⟩
    | univ =>
      intro p _
      have hp : (Subtype.val p).Infinite := (p : {x : Set ℕ // x.Infinite}).2
      refine ⟨∅, Subtype.val p, ⟨(infSubsets_univ_iff _).2 hp, by simp⟩,
        ⟨(infSubsets_univ_iff _).2 hp, by simp, by simp⟩, fun _ _ => trivial⟩
    | inter W1 W2 _ _ ih1 ih2 =>
      intro p hp
      obtain ⟨s1, x1, hb1, hp1, hq1⟩ := ih1 p hp.1
      obtain ⟨s2, x2, hb2, hp2, hq2⟩ := ih2 p hp.2
      obtain ⟨t, w, hbp, hpt, -, hsub⟩ := exists_basic_inter hb1 hb2 hp1 hp2
      exact ⟨t, w, hbp, hpt, fun q hq => ⟨hq1 q (hsub hq).1, hq2 q (hsub hq).2⟩⟩
    | sUnion S _ ih =>
      intro p hp
      obtain ⟨V, hVS, hpV⟩ := hp
      obtain ⟨s, x, hbp, hpv, hq⟩ := ih V hVS p hpV
      exact ⟨s, x, hbp, hpv, fun q hqv => ⟨V, hVS, hq q hqv⟩⟩
  intro p hp
  exact key U hU p hp

/-- The sets of the form `{v | ∃ basic [s, x] with `P s x`, containing `v`}`, viewed in the Ellentuck space,
are open. -/
private def basicUnion (P : Finset ℕ → Set ℕ → Prop) : Set (Set ℕ) :=
  {v | ∃ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x ∧ P s x ∧ v ∈ basicOpen s x}

private lemma isOpen_ellentuckSet_basicUnion (P : Finset ℕ → Set ℕ → Prop) :
    IsOpen (ellentuckSet (basicUnion P)) := by
  have h : ellentuckSet (basicUnion P) =
      ⋃₀ {U | ∃ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x ∧ P s x ∧
        U = ellentuckSet (basicOpen s x)} := by
    ext p
    constructor
    · rintro ⟨s, x, hbp, hP, hp⟩
      exact ⟨_, ⟨s, x, hbp, hP, rfl⟩, hp⟩
    · rintro ⟨U, ⟨s, x, hbp, hP, rfl⟩, hp⟩
      exact ⟨s, x, hbp, hP, hp⟩
  rw [h]
  refine isOpen_sUnion ?_
  rintro U ⟨s, x, hbp, -, rfl⟩
  exact isOpen_ellentuckSet_basicOpen hbp

/-- The image of a family of points of the Ellentuck space, as a family of infinite sets. -/
private def valImage (N : Set EllentuckSpace) : Set (Set ℕ) :=
  {v | ∃ q ∈ N, Subtype.val q = v}

private lemma ellentuckSet_valImage (N : Set EllentuckSpace) : ellentuckSet (valImage N) = N := by
  ext q
  constructor
  · rintro ⟨r, hr, hrq⟩
    have hrq' : r = q := Subtype.ext hrq
    exact hrq' ▸ hr
  · intro hq
    exact ⟨q, hq, rfl⟩

private lemma valImage_subset_inf (N : Set EllentuckSpace) : valImage N ⊆ infSubsets (univ : Set ℕ) := by
  rintro v ⟨q, -, rfl⟩
  exact (infSubsets_univ_iff _).2 (q : {x : Set ℕ // x.Infinite}).2

private lemma ellentuckSet_symmDiff (X Y : Set (Set ℕ)) :
    ellentuckSet (symmDiff X Y) = symmDiff (ellentuckSet X) (ellentuckSet Y) := by
  ext q
  exact Set.mem_symmDiff

/-- A nowhere dense set is meagre (it is the union of the one-set family). -/
private lemma isMeagreSet_of_isNowhereDenseSet_ellentuck (S : Set EllentuckSpace)
    (h : IsNowhereDenseSet S) : IsMeagreSet S := by
  unfold IsMeagreSet
  refine ⟨{S}, fun N hN => ?_, Set.countable_singleton S, (Set.sUnion_singleton S).symm⟩
  rw [Set.mem_singleton_iff.1 hN]
  exact h

/-! ### Countable additivity of the ideal of completely Ramsey-null sets -/

private lemma isCompletelyRamseyNull_iUnion {f : ℕ → Set (Set ℕ)}
    (hR : ∀ n, IsCompletelyRamseyNull (f n)) (hsub : ∀ n, f n ⊆ infSubsets (univ : Set ℕ)) :
    IsCompletelyRamseyNull (⋃ n, f n) := by
  intro s x hbp
  have hxinf : x.Infinite := (infSubsets_univ_iff x).1 hbp.1
  choose! T hT1 hT2 using fun n => exists_infinite_subset_avoiding_of_isCompletelyRamseyNull (hsub n) (hR n)
  let X : ℕ → Set ℕ := fun n => Nat.rec (motive := fun _ => Set ℕ) x (fun k Xk => T k Xk) n
  have hXs : ∀ n, X (n + 1) = T n (X n) := fun n => rfl
  have hXinf : ∀ n, (X n).Infinite := by
    intro n
    induction n with
    | zero => exact hxinf
    | succ n ih =>
      rw [hXs]
      exact (mem_inf'.1 (hT1 n (X n) ((infSubsets_univ_iff _).2 ih))).2
  have hXanti : ∀ n, X (n + 1) ⊆ X n := by
    intro n
    rw [hXs]
    exact (mem_inf'.1 (hT1 n (X n) ((infSubsets_univ_iff _).2 (hXinf n)))).1
  have hXA : Antitone X := antitone_nat_of_succ_le (fun n => hXanti n)
  choose a ha using fun k => (hXinf (k + 1)).exists_gt k
  have hyx : range a ⊆ x := by
    rintro _ ⟨k, rfl⟩
    exact (hXA (Nat.zero_le (k + 1)) : X (k + 1) ⊆ X 0) (ha k).1
  have hyinf : (range a).Infinite :=
    Set.infinite_of_forall_exists_gt (fun N => ⟨a N, ⟨N, rfl⟩, (ha N).2⟩)
  refine ⟨range a, mem_inf'.2 ⟨hyx, hyinf⟩, ?_⟩
  refine Set.eq_empty_iff_forall_notMem.2 ?_
  rintro v ⟨⟨hvU, hsv, hvsub⟩, hvf⟩
  obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hvf
  have hvinf : v.Infinite := (infSubsets_univ_iff v).1 hvU
  have hal : AlmostSubset v (X (n + 1)) := by
    have hfin : ((s : Set ℕ) ∪ a '' Set.Iio n).Finite :=
      s.finite_toSet.union ((Set.finite_Iio n).image a)
    refine hfin.subset ?_
    intro e he
    obtain ⟨hev, heX⟩ := he
    rcases hvsub hev with hes | ⟨k, rfl⟩
    · exact Or.inl hes
    · by_cases hk : k < n
      · exact Or.inr ⟨k, Set.mem_Iio.2 hk, rfl⟩
      · exact absurd (hXA (by omega : n + 1 ≤ k + 1) (ha k).1) heX
  exact hT2 n (X n) ((infSubsets_univ_iff _).2 (hXinf n))
    ⟨v, hn, hvinf, by rw [← hXs n]; exact hal⟩

private lemma isCompletelyRamseyNull_sUnion_of_countable {𝒟 : Set (Set (Set ℕ))}
    (h𝒟 : 𝒟.Countable) (hR : ∀ D ∈ 𝒟, IsCompletelyRamseyNull D)
    (hsub : ∀ D ∈ 𝒟, D ⊆ infSubsets (univ : Set ℕ)) :
    IsCompletelyRamseyNull (⋃₀ 𝒟) := by
  rcases 𝒟.eq_empty_or_nonempty with rfl | hne
  · rw [Set.sUnion_empty]
    intro s x hbp
    exact ⟨x, mem_inf'.2 ⟨subset_rfl, (infSubsets_univ_iff x).1 hbp.1⟩, by simp⟩
  · obtain ⟨f, hf⟩ := h𝒟.exists_eq_range hne
    rw [hf, Set.sUnion_range]
    exact isCompletelyRamseyNull_iUnion (fun n => hR _ (by rw [hf]; exact mem_range_self n))
      (fun n => hsub _ (by rw [hf]; exact mem_range_self n))

/-! ### Item 10.3 for the proof of item 10.4

Good, bad and ugly basic open sets (with respect to an open family `O`), as in the book. -/

/-- A basic open set `[s, x]` is good when some infinite subset `y` of `x` has `[s, y] ⊆ O`. -/
private def GoodB (O : Set (Set ℕ)) (s : Finset ℕ) (x : Set ℕ) : Prop :=
  ∃ y ∈ infSubsets x, basicOpen s y ⊆ O

/-- The elements of `x` above `a`. -/
private def aboveSet (a : ℕ) (x : Set ℕ) : Set ℕ := {b | b ∈ x ∧ a < b}

/-- `[s, x]` is ugly when `[s ∪ {a}, x above a]` is bad for every `a ∈ x`. -/
private def UglyB (O : Set (Set ℕ)) (s : Finset ℕ) (x : Set ℕ) : Prop :=
  ∀ a ∈ x, ¬ GoodB O (insert a s) (aboveSet a x)

/-- Either `[s, x] ⊆ O` or `[s, x]` is ugly; this property is inherited by infinite subsets. -/
private def DichB (O : Set (Set ℕ)) (s : Finset ℕ) (x : Set ℕ) : Prop :=
  basicOpen s x ⊆ O ∨ UglyB O s x

/-- The elements of `z` above every element of the finite set `p`. -/
private def tailSet (p : Finset ℕ) (z : Set ℕ) : Set ℕ := {b | b ∈ z ∧ ∀ a ∈ p, a < b}

/-- The set `z` is completely ugly: every basic open set `[s ∪ p, tail p z]` with `p ⊆ z` is bad. -/
private def CompB (O : Set (Set ℕ)) (s : Finset ℕ) (z : Set ℕ) : Prop :=
  ∀ p : Finset ℕ, (p : Set ℕ) ⊆ z → ¬ GoodB O (s ∪ p) (tailSet p z)

private lemma goodB_mono {O : Set (Set ℕ)} {s : Finset ℕ} {x x' : Set ℕ} (h : x ⊆ x')
    (hg : GoodB O s x) : GoodB O s x' := by
  obtain ⟨y, hy, hsub⟩ := hg
  exact ⟨y, mem_inf'.2 ⟨(mem_inf'.1 hy).1.trans h, (mem_inf'.1 hy).2⟩, hsub⟩

private lemma aboveSet_mono (a : ℕ) {v u : Set ℕ} (h : v ⊆ u) : aboveSet a v ⊆ aboveSet a u :=
  fun _ hb => ⟨h hb.1, hb.2⟩

private lemma infinite_aboveSet (a : ℕ) {X : Set ℕ} (hX : X.Infinite) : (aboveSet a X).Infinite :=
  Set.infinite_of_forall_exists_gt fun N => by
    obtain ⟨b, hb, hlt⟩ := hX.exists_gt (max N a)
    exact ⟨b, ⟨hb, lt_of_le_of_lt (le_max_right _ _) hlt⟩, lt_of_le_of_lt (le_max_left _ _) hlt⟩

private lemma uglyB_of_subset {O : Set (Set ℕ)} {s : Finset ℕ} {v u : Set ℕ} (h : v ⊆ u)
    (hU : UglyB O s u) : UglyB O s v :=
  fun a ha hg => hU a (h ha) (goodB_mono (aboveSet_mono a h) hg)

private lemma dichB_of_subset {O : Set (Set ℕ)} {s : Finset ℕ} {v u : Set ℕ} (h : v ⊆ u)
    (hD : DichB O s u) : DichB O s v := by
  rcases hD with hs | hU
  · exact Or.inl ((basicOpen_mono_right h).trans hs)
  · exact Or.inr (uglyB_of_subset h hU)

private lemma tailSet_infinite (p : Finset ℕ) {z : Set ℕ} (hz : z.Infinite) :
    (tailSet p z).Infinite := by
  apply Set.infinite_of_forall_exists_gt
  intro N
  obtain ⟨b, hb, hlt⟩ := hz.exists_gt (N + p.sup id)
  refine ⟨b, ⟨hb, fun a ha => ?_⟩, ?_⟩
  · have h1 : a ≤ p.sup id := Finset.le_sup (f := id) ha
    omega
  · omega

/-- An ugly basic open set is bad. -/
private lemma not_goodB_of_ugly {O : Set (Set ℕ)} {s : Finset ℕ} {y : Set ℕ}
    (hU : UglyB O s y) : ¬ GoodB O s y := by
  rintro ⟨w, hw, hsubw⟩
  have hwinf : w.Infinite := (mem_inf'.1 hw).2
  have hwy : w ⊆ y := (mem_inf'.1 hw).1
  have ha : sInf w ∈ w := Nat.sInf_mem hwinf.nonempty
  have hWmem : aboveSet (sInf w) w ∈ infSubsets (aboveSet (sInf w) y) :=
    mem_inf'.2 ⟨aboveSet_mono _ hwy, infinite_aboveSet _ hwinf⟩
  have hWO : basicOpen (insert (sInf w) s) (aboveSet (sInf w) w) ⊆ O := by
    rintro v ⟨hvU, hsv, hvsub⟩
    refine hsubw ⟨hvU, (Finset.coe_subset.2 (Finset.subset_insert _ s)).trans hsv, fun e he => ?_⟩
    rcases hvsub he with hes | hew
    · rw [Finset.coe_insert, Set.mem_insert_iff] at hes
      rcases hes with rfl | hes
      · exact Or.inr ha
      · exact Or.inl hes
    · exact Or.inr hew.1
  exact hU (sInf w) (hwy ha) ⟨_, hWmem, hWO⟩

/-! #### Claim 1 of the book: a bad basic open set contains an ugly one. -/

open Classical in
/-- One step of the construction: if `[s ∪ {sInf X}, above (sInf X) X]` contains a good subset, choose one
(the step `X ↦ X'` with `[s ∪ {a}, X'] ⊆ O`); otherwise go to `above a X`. -/
private noncomputable def stepB (O : Set (Set ℕ)) (s : Finset ℕ) (X : Set ℕ) : Set ℕ :=
  if h : GoodB O (insert (sInf X) s) (aboveSet (sInf X) X) then Classical.choose h
  else aboveSet (sInf X) X

private lemma stepB_good {O : Set (Set ℕ)} {s : Finset ℕ} {X : Set ℕ}
    (h : GoodB O (insert (sInf X) s) (aboveSet (sInf X) X)) :
    stepB O s X ∈ infSubsets (aboveSet (sInf X) X) ∧
      basicOpen (insert (sInf X) s) (stepB O s X) ⊆ O := by
  unfold stepB
  split_ifs
  exact Classical.choose_spec h

private lemma stepB_bad {O : Set (Set ℕ)} {s : Finset ℕ} {X : Set ℕ}
    (h : ¬ GoodB O (insert (sInf X) s) (aboveSet (sInf X) X)) :
    stepB O s X = aboveSet (sInf X) X := by
  unfold stepB
  split_ifs
  rfl

/-- The sequence of the construction in Claim 1, starting from `x`. -/
private noncomputable def seqB (O : Set (Set ℕ)) (s : Finset ℕ) (x : Set ℕ) : ℕ → Set ℕ :=
  fun n => Nat.rec (motive := fun _ => Set ℕ) x (fun _ X => stepB O s X) n

private lemma seqB_succ (O : Set (Set ℕ)) (s : Finset ℕ) (x : Set ℕ) (n : ℕ) :
    seqB O s x (n + 1) = stepB O s (seqB O s x n) := rfl

private lemma seqB_zero (O : Set (Set ℕ)) (s : Finset ℕ) (x : Set ℕ) : seqB O s x 0 = x := rfl

/-- Claim 1: if `[s, x]` is bad then some infinite `y ⊆ x` makes `[s, y]` ugly. -/
private lemma ugly_of_not_goodB (O : Set (Set ℕ)) (s : Finset ℕ) {x : Set ℕ} (hx : x.Infinite)
    (hbad : ¬ GoodB O s x) : ∃ y ∈ infSubsets x, UglyB O s y := by
  set X := seqB O s x with hXdef
  have hX0 : X 0 = x := rfl
  have hXs : ∀ n, X (n + 1) = stepB O s (X n) := fun n => rfl
  have hinf : ∀ n, (X n).Infinite := by
    intro n
    induction n with
    | zero => exact hx
    | succ n ih =>
      rw [hXs]
      by_cases h : GoodB O (insert (sInf (X n)) s) (aboveSet (sInf (X n)) (X n))
      · exact (mem_inf'.1 (stepB_good h).1).2
      · rw [stepB_bad h]
        exact infinite_aboveSet _ ih
  -- the successor set lies above the minimum of the previous one
  have hsub1 : ∀ n, X (n + 1) ⊆ aboveSet (sInf (X n)) (X n) := by
    intro n
    rw [hXs]
    by_cases h : GoodB O (insert (sInf (X n)) s) (aboveSet (sInf (X n)) (X n))
    · exact (mem_inf'.1 (stepB_good h).1).1
    · rw [stepB_bad h]
  have hanti : ∀ n, X (n + 1) ⊆ X n := fun n => (hsub1 n).trans (fun b hb => hb.1)
  have hXA : Antitone X := antitone_nat_of_succ_le (fun n => hanti n)
  have hamem : ∀ n, sInf (X n) ∈ X n := fun n => Nat.sInf_mem (hinf n).nonempty
  have hlt : ∀ n, sInf (X n) < sInf (X (n + 1)) := by
    intro n
    have h1 : sInf (X (n + 1)) ∈ aboveSet (sInf (X n)) (X n) :=
      hsub1 n (Nat.sInf_mem (hinf (n + 1)).nonempty)
    exact h1.2
  have hstrict : StrictMono (fun n => sInf (X n)) := strictMono_nat_of_lt_succ hlt
  -- the good indices, and the bad indices
  set Good : ℕ → Prop := fun n => GoodB O (insert (sInf (X n)) s) (aboveSet (sInf (X n)) (X n))
    with hGood
  have hGood_iff : ∀ n, Good n ↔ GoodB O (insert (sInf (X n)) s) (aboveSet (sInf (X n)) (X n)) :=
    fun n => Iff.rfl
  -- the bad indices form an infinite set
  have hBinf : {n | ¬ Good n}.Infinite := by
    by_contra hfin'
    have hfin : {n | ¬ Good n}.Finite := Set.not_infinite.1 hfin'
    have hGinf : {n | Good n}.Infinite := by
      have := hfin.infinite_compl
      convert this using 1
      ext n
      simp
    -- the good indices give an infinite subset of `x` whose basic open set lies in `O`
    set Z : Set ℕ := (fun n => sInf (X n)) '' {n | Good n} with hZdef
    have hZinf : Z.Infinite := (Set.infinite_image_iff hstrict.injective.injOn).2 hGinf
    have hZx : Z ⊆ x := by
      rintro _ ⟨n, -, rfl⟩
      have hsubn : X n ⊆ X 0 := hXA (Nat.zero_le n)
      rw [hX0] at hsubn
      exact hsubn (hamem n)
    apply hbad
    refine ⟨Z, mem_inf'.2 ⟨hZx, hZinf⟩, ?_⟩
    rintro v ⟨hvU, hsv, hvsub⟩
    have hvinf : v.Infinite := (infSubsets_univ_iff v).1 hvU
    have hDne : (v \ (s : Set ℕ)).Nonempty := (hvinf.sdiff s.finite_toSet).nonempty
    obtain ⟨b, hbdef⟩ : ∃ b, sInf (v \ (s : Set ℕ)) = b := ⟨_, rfl⟩
    have hb : b ∈ v \ (s : Set ℕ) := by rw [← hbdef]; exact Nat.sInf_mem hDne
    have hbe : ∀ e ∈ v \ (s : Set ℕ), b ≤ e := fun e he => by
      rw [← hbdef]
      exact Nat.sInf_le he
    rcases hvsub hb.1 with hbs | hbZ
    · exact absurd hbs hb.2
    obtain ⟨n0, hn0, hbn0⟩ := hbZ
    have hbn0' : sInf (X n0) = b := hbn0
    have hWO : basicOpen (insert b s) (X (n0 + 1)) ⊆ O := by
      rw [← hbn0', hXs]
      exact (stepB_good (show Good n0 from hn0)).2
    refine hWO ⟨hvU, ?_, ?_⟩
    · rw [Finset.coe_insert]
      exact Set.insert_subset_iff.2 ⟨hb.1, hsv⟩
    · intro e he
      by_cases hes : e ∈ (s : Set ℕ)
      · exact Or.inl (Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_coe.1 hes)))
      · rcases hvsub he with hes' | ⟨m, hm, hme⟩
        · exact absurd hes' hes
        · have hme' : sInf (X m) = e := hme
          rcases eq_or_lt_of_le (hbe e ⟨he, hes⟩) with heq | hlt
          · exact Or.inl (Finset.mem_coe.2 (Finset.mem_insert.2 (Or.inl heq.symm)))
          · have hlt' : sInf (X n0) < sInf (X m) := by
              rw [hbn0', hme']
              exact hlt
            have hnm : n0 < m := hstrict.lt_iff_lt.1 hlt'
            refine Or.inr ?_
            rw [← hme']
            have hsubm : X m ⊆ X (n0 + 1) := hXA (show n0 + 1 ≤ m by omega)
            exact hsubm (hamem m)
  -- the bad indices give the ugly set
  have hYinf : ((fun n => sInf (X n)) '' {n | ¬ Good n}).Infinite :=
    (Set.infinite_image_iff hstrict.injective.injOn).2 hBinf
  have hYx : (fun n => sInf (X n)) '' {n | ¬ Good n} ⊆ x := by
    rintro _ ⟨n, -, rfl⟩
    have hsubn : X n ⊆ X 0 := hXA (Nat.zero_le n)
    rw [hX0] at hsubn
    exact hsubn (hamem n)
  have hUgly : UglyB O s ((fun n => sInf (X n)) '' {n | ¬ Good n}) := by
    rintro _ ⟨n, hn, rfl⟩ hg
    have hn' : ¬ Good n := hn
    obtain ⟨w, hw, hsubw⟩ := hg
    have hwsub : w ⊆ aboveSet (sInf (X n)) (X n) := by
      intro c hc
      obtain ⟨hcY, hac⟩ := (mem_inf'.1 hw).1 hc
      obtain ⟨m, -, rfl⟩ := hcY
      have hnm : n < m := hstrict.lt_iff_lt.1 hac
      have hsubm : X m ⊆ X n := hXA (le_of_lt hnm)
      exact ⟨hsubm (hamem m), hac⟩
    exact hn' ⟨w, mem_inf'.2 ⟨hwsub, (mem_inf'.1 hw).2⟩, hsubw⟩
  exact ⟨_, mem_inf'.2 ⟨hYx, hYinf⟩, hUgly⟩

/-! #### Shrinking to a finite family of stems -/

/-- A single stem can be shrunk to a set with the dichotomy. -/
private lemma dichB_exists (O : Set (Set ℕ)) (s : Finset ℕ) {v : Set ℕ} (hv : v.Infinite) :
    ∃ w ∈ infSubsets v, DichB O s w := by
  by_cases hg : GoodB O s v
  · obtain ⟨w, hw, hsub⟩ := hg
    exact ⟨w, hw, Or.inl hsub⟩
  · obtain ⟨y, hy, hU⟩ := ugly_of_not_goodB O s hv hg
    exact ⟨y, hy, Or.inr hU⟩

/-- Shrinking to one infinite set with the dichotomy for every stem in a finite family. -/
private lemma shrinkB (O : Set (Set ℕ)) (s : Finset ℕ) (F : Finset (Finset ℕ)) {v : Set ℕ}
    (hv : v.Infinite) : ∃ w ∈ infSubsets v, ∀ p ∈ F, DichB O (s ∪ p) w := by
  induction F using Finset.induction_on with
  | empty =>
    exact ⟨v, mem_inf'.2 ⟨subset_rfl, hv⟩, fun p hp => absurd hp (Finset.notMem_empty p)⟩
  | @insert p F hpF ih =>
    obtain ⟨w1, hw1, hF1⟩ := ih
    have hw1inf : w1.Infinite := (mem_inf'.1 hw1).2
    obtain ⟨w2, hw2, hD2⟩ := dichB_exists O (s ∪ p) hw1inf
    refine ⟨w2, mem_inf'.2 ⟨((mem_inf'.1 hw2).1).trans (mem_inf'.1 hw1).1, (mem_inf'.1 hw2).2⟩, ?_⟩
    intro q hq
    rcases Finset.mem_insert.1 hq with rfl | hq'
    · exact hD2
    · exact dichB_of_subset (mem_inf'.1 hw2).1 (hF1 q hq')

/-! #### Claim 2 of the book: an ugly basic open set contains a completely ugly one. -/

open Classical in
/-- One step of the Claim 2 construction, on states (the finite set of chosen points, the current set). -/
private noncomputable def phiB (O : Set (Set ℕ)) (s : Finset ℕ) (st : Finset ℕ × Set ℕ) :
    Finset ℕ × Set ℕ :=
  if h : st.2.Infinite then
    (insert (sInf st.2) st.1,
      Classical.choose (shrinkB O s (insert (sInf st.2) st.1).powerset (infinite_aboveSet (sInf st.2) h)))
  else st

private lemma phiB_spec {O : Set (Set ℕ)} {s : Finset ℕ} {st : Finset ℕ × Set ℕ} (h : st.2.Infinite) :
    (phiB O s st).1 = insert (sInf st.2) st.1 ∧
    (phiB O s st).2 ∈ infSubsets (aboveSet (sInf st.2) st.2) ∧
    ∀ p ∈ (insert (sInf st.2) st.1).powerset, DichB O (s ∪ p) (phiB O s st).2 := by
  have key := Classical.choose_spec
    (shrinkB O s (insert (sInf st.2) st.1).powerset (infinite_aboveSet (sInf st.2) h))
  have hdif : phiB O s st = (insert (sInf st.2) st.1, Classical.choose
      (shrinkB O s (insert (sInf st.2) st.1).powerset (infinite_aboveSet (sInf st.2) h))) := by
    unfold phiB
    split_ifs
    rfl
  rw [hdif]
  exact ⟨rfl, key.1, key.2⟩

private noncomputable def seqC (O : Set (Set ℕ)) (s : Finset ℕ) (y : Set ℕ) : ℕ → Finset ℕ × Set ℕ :=
  fun n => Nat.rec (motive := fun _ => Finset ℕ × Set ℕ) ((∅ : Finset ℕ), y) (fun _ st => phiB O s st) n

private lemma seqC_succ (O : Set (Set ℕ)) (s : Finset ℕ) (y : Set ℕ) (n : ℕ) :
    seqC O s y (n + 1) = phiB O s (seqC O s y n) := rfl

/-- Claim 2: an ugly `y` has an infinite subset `z` that is completely ugly. -/
private lemma comp_of_ugly (O : Set (Set ℕ)) (s : Finset ℕ) {y : Set ℕ} (hy : y.Infinite)
    (hU : UglyB O s y) : ∃ z ∈ infSubsets y, CompB O s z := by
  have hUd : DichB O s y := Or.inr hU
  -- the sequence of states: `C n` is the chosen finite set, `u n` the current infinite set
  have huinf : ∀ n, (seqC O s y n).2.Infinite := by
    intro n
    induction n with
    | zero => exact hy
    | succ n ih => exact (mem_inf'.1 (phiB_spec (O := O) (s := s) (st := seqC O s y n) ih).2.1).2
  have hu0 : (seqC O s y 0).2 = y := rfl
  have hCs : ∀ n, (seqC O s y (n + 1)).1 = insert (sInf (seqC O s y n).2) (seqC O s y n).1 :=
    fun n => (phiB_spec (O := O) (s := s) (st := seqC O s y n) (huinf n)).1
  have husub : ∀ n, (seqC O s y (n + 1)).2 ⊆ aboveSet (sInf (seqC O s y n).2) (seqC O s y n).2 :=
    fun n => (mem_inf'.1 (phiB_spec (O := O) (s := s) (st := seqC O s y n) (huinf n)).2.1).1
  have hudisp : ∀ n, ∀ p ∈ (insert (sInf (seqC O s y n).2) (seqC O s y n).1).powerset,
      DichB O (s ∪ p) (seqC O s y (n + 1)).2 :=
    fun n => (phiB_spec (O := O) (s := s) (st := seqC O s y n) (huinf n)).2.2
  have huanti : Antitone (fun n => (seqC O s y n).2) :=
    antitone_nat_of_succ_le (fun n => (husub n).trans (fun b hb => hb.1))
  have hcmem : ∀ n, sInf (seqC O s y n).2 ∈ (seqC O s y n).2 :=
    fun n => Nat.sInf_mem (huinf n).nonempty
  have hclt : ∀ n, sInf (seqC O s y n).2 < sInf (seqC O s y (n + 1)).2 := fun n =>
    (husub n (Nat.sInf_mem (huinf (n + 1)).nonempty)).2
  have hcstrict : StrictMono (fun n => sInf (seqC O s y n).2) := strictMono_nat_of_lt_succ hclt
  -- the chosen points are exactly the values `sInf` of the sets
  have hCmem : ∀ n a, a ∈ (seqC O s y n).1 ↔ ∃ j < n, sInf (seqC O s y j).2 = a := by
    intro n
    induction n with
    | zero => intro a; simp [seqC]
    | succ n ih =>
      intro a
      rw [hCs n, Finset.mem_insert, ih]
      constructor
      · rintro (rfl | ⟨j, hj, rfl⟩)
        · exact ⟨n, Nat.lt_succ_self n, rfl⟩
        · exact ⟨j, Nat.lt_succ_of_lt hj, rfl⟩
      · rintro ⟨j, hj, hja⟩
        rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj' | rfl
        · exact Or.inr ⟨j, hj', hja⟩
        · exact Or.inl hja.symm
  -- the set of chosen points
  have hzinf : (Set.range (fun n => sInf (seqC O s y n).2)).Infinite :=
    Set.infinite_range_of_injective hcstrict.injective
  have hzy : Set.range (fun n => sInf (seqC O s y n).2) ⊆ y := by
    rintro _ ⟨n, rfl⟩
    have h0 : (seqC O s y n).2 ⊆ (seqC O s y 0).2 := huanti (Nat.zero_le n)
    rw [hu0] at h0
    exact h0 (hcmem n)
  -- for every finite `p` in the chosen points, the stem `s ∪ p` has the dichotomy on the tail
  have hdtail : ∀ p : Finset ℕ, (p : Set ℕ) ⊆ Set.range (fun n => sInf (seqC O s y n).2) →
      DichB O (s ∪ p) (tailSet p (Set.range (fun n => sInf (seqC O s y n).2))) := by
    intro p hp
    rcases p.eq_empty_or_nonempty with rfl | hne
    · have htail : tailSet ∅ (Set.range (fun n => sInf (seqC O s y n).2)) =
          Set.range (fun n => sInf (seqC O s y n).2) := by
        ext b
        simp [tailSet]
      rw [Finset.union_empty, htail]
      exact dichB_of_subset hzy hUd
    · obtain ⟨M, hMmem, hMle⟩ : ∃ M ∈ p, ∀ a ∈ p, a ≤ M :=
        ⟨p.max' hne, Finset.max'_mem p hne, fun a ha => Finset.le_max' p a ha⟩
      obtain ⟨i, hi⟩ := hp (Finset.mem_coe.2 hMmem)
      have hi' : sInf (seqC O s y i).2 = M := hi
      have hpsub : p ⊆ insert (sInf (seqC O s y i).2) (seqC O s y i).1 := by
        intro a ha
        obtain ⟨j, hj⟩ := hp (Finset.mem_coe.2 ha)
        have hj' : sInf (seqC O s y j).2 = a := hj
        have hjle : sInf (seqC O s y j).2 ≤ sInf (seqC O s y i).2 := by
          rw [hj', hi']
          exact hMle a ha
        have hji : j ≤ i := hcstrict.le_iff_le.1 hjle
        rcases Nat.lt_or_eq_of_le hji with hlt | rfl
        · exact Finset.mem_insert_of_mem ((hCmem i a).2 ⟨j, hlt, hj'⟩)
        · exact Finset.mem_insert.2 (Or.inl hj'.symm)
      have htail_sub : tailSet p (Set.range (fun n => sInf (seqC O s y n).2)) ⊆
          (seqC O s y (i + 1)).2 := by
        rintro b ⟨⟨j, hj⟩, hb⟩
        have hj' : sInf (seqC O s y j).2 = b := hj
        have hMb : M < b := hb M hMmem
        have hMb' : sInf (seqC O s y i).2 < sInf (seqC O s y j).2 := by
          rw [hi', hj']
          exact hMb
        have hij : i < j := hcstrict.lt_iff_lt.1 hMb'
        rw [← hj']
        have hsubj : (seqC O s y j).2 ⊆ (seqC O s y (i + 1)).2 := huanti (show i + 1 ≤ j by omega)
        exact hsubj (hcmem j)
      exact dichB_of_subset htail_sub (hudisp i p (Finset.mem_powerset.2 hpsub))
  -- the completely ugly property, by induction on the size of the stem
  have hcomp : ∀ k : ℕ, ∀ p : Finset ℕ, p.card = k → (p : Set ℕ) ⊆ Set.range (fun n => sInf (seqC O s y n).2) →
      ¬ GoodB O (s ∪ p) (tailSet p (Set.range (fun n => sInf (seqC O s y n).2))) := by
    intro k
    induction k using Nat.strong_induction_on with
    | _ k ih =>
      intro p hpk hpz hgood
      rcases p.eq_empty_or_nonempty with rfl | hne
      · have htail : tailSet ∅ (Set.range (fun n => sInf (seqC O s y n).2)) =
            Set.range (fun n => sInf (seqC O s y n).2) := by
          ext b
          simp [tailSet]
        rw [Finset.union_empty, htail] at hgood
        exact not_goodB_of_ugly hU (goodB_mono hzy hgood)
      · obtain ⟨M, hMmem, hMle⟩ : ∃ M ∈ p, ∀ a ∈ p, a ≤ M :=
          ⟨p.max' hne, Finset.max'_mem p hne, fun a ha => Finset.le_max' p a ha⟩
        have hpeq : insert M (p.erase M) = p := Finset.insert_erase hMmem
        have hcard : (p.erase M).card < k := by
          rw [← hpk]
          exact Finset.card_erase_lt_of_mem hMmem
        have hp'z : ((p.erase M : Finset ℕ) : Set ℕ) ⊆ Set.range (fun n => sInf (seqC O s y n).2) :=
          fun a ha => hpz (Finset.mem_coe.2 (Finset.mem_of_mem_erase (Finset.mem_coe.1 ha)))
        have hnot' : ¬ GoodB O (s ∪ p.erase M)
            (tailSet (p.erase M) (Set.range (fun n => sInf (seqC O s y n).2))) :=
          ih _ hcard (p.erase M) rfl hp'z
        have hUgly' : UglyB O (s ∪ p.erase M)
            (tailSet (p.erase M) (Set.range (fun n => sInf (seqC O s y n).2))) := by
          rcases hdtail (p.erase M) hp'z with hsub | hU'
          · exact (hnot' ⟨_, mem_inf'.2 ⟨subset_rfl, tailSet_infinite _ hzinf⟩, hsub⟩).elim
          · exact hU'
        have hMz : M ∈ Set.range (fun n => sInf (seqC O s y n).2) := hpz (Finset.mem_coe.2 hMmem)
        have hMtail : M ∈ tailSet (p.erase M) (Set.range (fun n => sInf (seqC O s y n).2)) :=
          ⟨hMz, fun a ha => lt_of_le_of_ne (hMle a (Finset.mem_of_mem_erase ha))
            (Finset.ne_of_mem_erase ha)⟩
        have hugM := hUgly' M hMtail
        apply hugM
        have e1 : insert M (s ∪ p.erase M) = s ∪ p := by
          rw [← Finset.union_insert, hpeq]
        have e2 : aboveSet M (tailSet (p.erase M) (Set.range (fun n => sInf (seqC O s y n).2))) =
            tailSet p (Set.range (fun n => sInf (seqC O s y n).2)) := by
          ext b
          constructor
          · rintro ⟨⟨hbz, hbt⟩, hMb⟩
            refine ⟨hbz, fun a ha => ?_⟩
            rw [← hpeq] at ha
            rcases Finset.mem_insert.1 ha with rfl | ha'
            · exact hMb
            · exact hbt a ha'
          · rintro ⟨hbz, hbt⟩
            exact ⟨⟨hbz, fun a ha => hbt a (Finset.mem_of_mem_erase ha)⟩, hbt M hMmem⟩
        rw [e1, e2]
        exact hgood
  refine ⟨Set.range (fun n => sInf (seqC O s y n).2), mem_inf'.2 ⟨hzy, hzinf⟩, ?_⟩
  intro p hp
  exact hcomp p.card p rfl hp

/-- The basic open set of a completely ugly set is disjoint from an open family. -/
private lemma inter_empty_of_comp {O : Set (Set ℕ)} (hopen : IsOpen (ellentuckSet O)) {s : Finset ℕ}
    {z : Set ℕ} (hbpz : IsBasicPair s z) (hcomp : CompB O s z) : basicOpen s z ∩ O = ∅ := by
  refine Set.eq_empty_iff_forall_notMem.2 ?_
  rintro v ⟨hvz, hvO⟩
  have hvinf : v.Infinite := (infSubsets_univ_iff v).1 hvz.1
  obtain ⟨t, w, hbpt, hvt, hsubt⟩ := basic_of_isOpen_ellentuck hopen (toEllentuck v hvinf) hvO
  have hOt : basicOpen t w ⊆ O := by
    intro u hu
    exact hsubt (toEllentuck u ((infSubsets_univ_iff u).1 hu.1)) hu
  obtain ⟨t', w', hbp', hvt', hst', hsub'⟩ := exists_basic_inter hbpz hbpt hvz hvt
  have hO' : basicOpen t' w' ⊆ O := fun u hu => hOt (hsub' hu).2
  have hSz : basicOpen t' w' ⊆ basicOpen s z := fun u hu => (hsub' hu).1
  have hw'inf : w'.Infinite := (infSubsets_univ_iff w').1 hbp'.1
  have hpz : ((t' \ s : Finset ℕ) : Set ℕ) ⊆ z := by
    intro a ha
    have ha' := Finset.mem_sdiff.1 (Finset.mem_coe.1 ha)
    have hav : a ∈ v := hvt'.2.1 (Finset.mem_coe.2 ha'.1)
    rcases hvz.2.2 hav with has | haz
    · exact absurd (Finset.mem_coe.1 has) ha'.2
    · exact haz
  have hsp : s ∪ (t' \ s) = t' := Finset.union_sdiff_of_subset hst'
  have hw'tail : w' ⊆ tailSet (t' \ s) z := by
    intro b hb
    have hbt : ∀ a ∈ t', a < b := fun a ha => hbp'.2 a ha b hb
    have hvb : ((t' : Set ℕ) ∪ w') ∈ basicOpen t' w' :=
      ⟨(infSubsets_univ_iff _).2 (hw'inf.mono subset_union_right), subset_union_left, subset_rfl⟩
    have hbz : b ∈ ((s : Set ℕ) ∪ z) := (hSz hvb).2.2 ((Set.mem_union _ _ _).2 (Or.inr hb))
    rcases (Set.mem_union _ _ _).1 hbz with hbs | hbz'
    · exact absurd (Finset.mem_coe.1 hbs) (fun hbs' => lt_irrefl b (hbt b (hst' hbs')))
    · exact ⟨hbz', fun a ha => hbt a (Finset.mem_sdiff.1 ha).1⟩
  have hgood : GoodB O (s ∪ (t' \ s)) (tailSet (t' \ s) z) := by
    refine ⟨w', mem_inf'.2 ⟨hw'tail, hw'inf⟩, ?_⟩
    rw [hsp]
    exact hO'
  exact hcomp (t' \ s) hpz hgood

/-- The open-set part of item 10.3, in the form used here: an open family is completely Ramsey. -/
private lemma isCompletelyRamsey_of_isOpen (O : Set (Set ℕ)) (hO : O ⊆ infSubsets (univ : Set ℕ))
    (hopen : IsOpen (ellentuckSet O)) : IsCompletelyRamsey O := by
  have _hO := hO
  intro s x hbp
  by_cases hg : GoodB O s x
  · obtain ⟨y, hy, hsub⟩ := hg
    exact ⟨y, hy, Or.inl hsub⟩
  · have hxinf : x.Infinite := (infSubsets_univ_iff x).1 hbp.1
    obtain ⟨Y, hY, hU⟩ := ugly_of_not_goodB O s hxinf hg
    obtain ⟨z, hz, hcomp⟩ := comp_of_ugly O s (mem_inf'.1 hY).2 hU
    have hzx : z ∈ infSubsets x :=
      mem_inf'.2 ⟨((mem_inf'.1 hz).1).trans (mem_inf'.1 hY).1, (mem_inf'.1 hz).2⟩
    have hbpz : IsBasicPair s z :=
      ⟨(infSubsets_univ_iff z).2 (mem_inf'.1 hzx).2,
        fun a ha b hb => hbp.2 a ha b ((mem_inf'.1 hzx).1 hb)⟩
    exact ⟨z, hzx, Or.inr (inter_empty_of_comp hopen hbpz hcomp)⟩


/-! ### The three directions of item 10.4 -/

/-- Completely Ramsey-null families give nowhere dense sets: an open dense set is built from the basic
open sets disjoint from the family. -/
private lemma isNowhereDenseSet_of_isCompletelyRamseyNull {A : Set (Set ℕ)}
    (hA : IsCompletelyRamseyNull A) : IsNowhereDenseSet (ellentuckSet A) := by
  unfold IsNowhereDenseSet
  refine ⟨ellentuckSet (basicUnion (fun s x => basicOpen s x ∩ A = ∅)),
    isOpen_ellentuckSet_basicUnion _, ?_, ?_⟩
  · unfold IsDenseSet
    intro V hV hVne
    obtain ⟨p, hp⟩ := hVne
    obtain ⟨s, x, hbp, -, hq⟩ := basic_of_isOpen_ellentuck hV p hp
    obtain ⟨y, hy, hdisj⟩ := hA s x hbp
    have hyinf : y.Infinite := (mem_inf'.1 hy).2
    have hyx : y ⊆ x := (mem_inf'.1 hy).1
    have hsyinf : ((s : Set ℕ) ∪ y).Infinite := hyinf.mono subset_union_right
    have hbpy : IsBasicPair s y :=
      ⟨(infSubsets_univ_iff y).2 hyinf, fun a ha b hb => hbp.2 a ha b (hyx hb)⟩
    have hmemy : ((s : Set ℕ) ∪ y) ∈ basicOpen s y :=
      ⟨(infSubsets_univ_iff _).2 hsyinf, subset_union_left, subset_rfl⟩
    refine ⟨toEllentuck ((s : Set ℕ) ∪ y) hsyinf, ?_, hq _ (basicOpen_mono_right hyx hmemy)⟩
    exact ⟨s, y, hbpy, hdisj, hmemy⟩
  · intro p hp hpA
    obtain ⟨s, x, hbp, hdis, hmem⟩ := hp
    have hdis' : basicOpen s x ∩ A = ∅ := hdis
    exact Set.eq_empty_iff_forall_notMem.1 hdis' (Subtype.val p) ⟨hmem, hpA⟩

/-- Nowhere dense families are completely Ramsey-null: an open dense set lies in the complement, and
the open-set theorem applied to the union of basic open sets disjoint from the family does the rest. -/
private lemma isCompletelyRamseyNull_of_isNowhereDenseSet (A : Set (Set ℕ))
    (h : IsNowhereDenseSet (ellentuckSet A)) : IsCompletelyRamseyNull A := by
  unfold IsNowhereDenseSet at h
  obtain ⟨U, hUo, hUd, hUsub⟩ := h
  unfold IsDenseSet at hUd
  have hOsub : basicUnion (fun s x => basicOpen s x ∩ A = ∅) ⊆ infSubsets (univ : Set ℕ) := by
    rintro v ⟨s, x, -, -, hv⟩
    exact hv.1
  have hCRO := isCompletelyRamsey_of_isOpen _ hOsub
    (isOpen_ellentuckSet_basicUnion (fun s x => basicOpen s x ∩ A = ∅))
  -- every point of the open dense set lies in the union
  have hUO : ∀ q ∈ U, Subtype.val q ∈ basicUnion (fun s x => basicOpen s x ∩ A = ∅) := by
    intro q hq
    obtain ⟨s, x, hbp, hqs, hsub⟩ := basic_of_isOpen_ellentuck hUo q hq
    refine ⟨s, x, hbp, ?_, hqs⟩
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro v ⟨hvx, hvA⟩
    have hvinf : v.Infinite := (infSubsets_univ_iff v).1 hvx.1
    have hq' : toEllentuck v hvinf ∈ U := hsub (toEllentuck v hvinf) hvx
    exact hUsub hq' (show toEllentuck v hvinf ∈ ellentuckSet A from hvA)
  intro s x hbp
  obtain ⟨y, hy, hcase⟩ := hCRO s x hbp
  have hyinf : y.Infinite := (mem_inf'.1 hy).2
  have hyx : y ⊆ x := (mem_inf'.1 hy).1
  have hbpy : IsBasicPair s y :=
    ⟨(infSubsets_univ_iff y).2 hyinf, fun a ha b hb => hbp.2 a ha b (hyx hb)⟩
  refine ⟨y, hy, ?_⟩
  rcases hcase with hsub | hdisj
  · -- the basic open set lies in the union, so it is disjoint from the family
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro v ⟨hvy, hvA⟩
    obtain ⟨s', x', -, hdis', hv'⟩ := hsub hvy
    have hdis'' : basicOpen s' x' ∩ A = ∅ := hdis'
    exact Set.eq_empty_iff_forall_notMem.1 hdis'' v ⟨hv', hvA⟩
  · -- otherwise the basic open set misses the dense open set `U`, which is impossible
    exfalso
    have hVo : IsOpen (ellentuckSet (basicOpen s y)) := isOpen_ellentuckSet_basicOpen hbpy
    have hsyinf : ((s : Set ℕ) ∪ y).Infinite := hyinf.mono subset_union_right
    have hVne : (ellentuckSet (basicOpen s y)).Nonempty :=
      ⟨toEllentuck ((s : Set ℕ) ∪ y) hsyinf,
        ⟨(infSubsets_univ_iff _).2 hsyinf, subset_union_left, subset_rfl⟩⟩
    obtain ⟨q, hqU, hqV⟩ := hUd _ hVo hVne
    exact Set.eq_empty_iff_forall_notMem.1 hdisj (Subtype.val q) ⟨hqV, hUO q hqU⟩

/-- A meagre family of infinite sets is nowhere dense: it is covered by countably many nowhere dense
families, each of which is completely Ramsey-null, and countable unions preserve that. -/
private lemma isNowhereDenseSet_of_isMeagreSet_ellentuck {A : Set (Set ℕ)}
    (hA : A ⊆ infSubsets (univ : Set ℕ)) (h : IsMeagreSet (ellentuckSet A)) :
    IsNowhereDenseSet (ellentuckSet A) := by
  have _hA := hA
  unfold IsMeagreSet at h
  obtain ⟨S, hS, hSc, hAS⟩ := h
  have hR : ∀ D ∈ valImage '' S, IsCompletelyRamseyNull D := by
    rintro D ⟨N, hN, rfl⟩
    exact isCompletelyRamseyNull_of_isNowhereDenseSet (valImage N)
      (by rw [ellentuckSet_valImage]; exact hS N hN)
  have hsub : ∀ D ∈ valImage '' S, D ⊆ infSubsets (univ : Set ℕ) := by
    rintro D ⟨N, -, rfl⟩
    exact valImage_subset_inf N
  have hR0 := isCompletelyRamseyNull_sUnion_of_countable (hSc.image valImage) hR hsub
  have hEq : ellentuckSet (⋃₀ (valImage '' S)) = ellentuckSet A := by
    rw [hAS]
    ext q
    constructor
    · rintro ⟨D, ⟨N, hN, rfl⟩, r, hr, hrq⟩
      have hrq' : r = q := Subtype.ext hrq
      exact ⟨N, hN, hrq' ▸ hr⟩
    · rintro ⟨N, hN, hq⟩
      exact ⟨valImage N, ⟨N, hN, rfl⟩, q, hq, rfl⟩
  rw [← hEq]
  exact isNowhereDenseSet_of_isCompletelyRamseyNull hR0

/-! ### The theorems of item 10.4 -/

theorem isNowhereDenseSet_ellentuckSet_iff_isCompletelyRamseyNull (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    IsNowhereDenseSet (ellentuckSet A) ↔ IsCompletelyRamseyNull A := by
  have _hA := hA
  exact ⟨isCompletelyRamseyNull_of_isNowhereDenseSet A, isNowhereDenseSet_of_isCompletelyRamseyNull⟩

theorem isMeagreSet_ellentuckSet_iff_isNowhereDenseSet (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    IsMeagreSet (ellentuckSet A) ↔ IsNowhereDenseSet (ellentuckSet A) :=
  ⟨isNowhereDenseSet_of_isMeagreSet_ellentuck hA, isMeagreSet_of_isNowhereDenseSet_ellentuck _⟩

theorem hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    HasBaireProperty (ellentuckSet A) ↔ IsCompletelyRamsey A := by
  constructor
  · rintro ⟨O', hO'open, hmeagre⟩
    have hOsub : valImage O' ⊆ infSubsets (univ : Set ℕ) := valImage_subset_inf O'
    have hOopen : IsOpen (ellentuckSet (valImage O')) := by
      rw [ellentuckSet_valImage]
      exact hO'open
    have hCRO := isCompletelyRamsey_of_isOpen _ hOsub hOopen
    have hDsub : symmDiff (valImage O') A ⊆ infSubsets (univ : Set ℕ) := by
      intro v hv
      rcases Set.mem_symmDiff.1 hv with h | h
      · exact hOsub h.1
      · exact hA h.1
    have hDmeagre : IsMeagreSet (ellentuckSet (symmDiff (valImage O') A)) := by
      rw [ellentuckSet_symmDiff, ellentuckSet_valImage]
      exact hmeagre
    have hDnwd := isNowhereDenseSet_of_isMeagreSet_ellentuck hDsub hDmeagre
    have hR0 := isCompletelyRamseyNull_of_isNowhereDenseSet _ hDnwd
    intro s x hbp
    obtain ⟨y, hy, hcase⟩ := hCRO s x hbp
    have hyinf : y.Infinite := (mem_inf'.1 hy).2
    have hyx : y ⊆ x := (mem_inf'.1 hy).1
    have hbpy : IsBasicPair s y :=
      ⟨(infSubsets_univ_iff y).2 hyinf, fun a ha b hb => hbp.2 a ha b (hyx hb)⟩
    obtain ⟨y', hy', hnull⟩ := hR0 s y hbpy
    have hy'x : y' ∈ infSubsets x :=
      mem_inf'.2 ⟨(mem_inf'.1 hy').1.trans hyx, (mem_inf'.1 hy').2⟩
    have hy'y : basicOpen s y' ⊆ basicOpen s y := basicOpen_mono_right (mem_inf'.1 hy').1
    refine ⟨y', hy'x, ?_⟩
    rcases hcase with hsub | hdisj
    · left
      intro v hv
      by_contra hvA
      have hvO : v ∈ valImage O' := hsub (hy'y hv)
      have hvD : v ∈ symmDiff (valImage O') A := Set.mem_symmDiff.2 (Or.inl ⟨hvO, hvA⟩)
      exact Set.eq_empty_iff_forall_notMem.1 hnull v ⟨hv, hvD⟩
    · right
      refine Set.eq_empty_iff_forall_notMem.2 ?_
      rintro v ⟨hv, hvA⟩
      have hvO : v ∉ valImage O' := fun hvO =>
        Set.eq_empty_iff_forall_notMem.1 hdisj v ⟨hy'y hv, hvO⟩
      have hvD : v ∈ symmDiff (valImage O') A := Set.mem_symmDiff.2 (Or.inr ⟨hvA, hvO⟩)
      exact Set.eq_empty_iff_forall_notMem.1 hnull v ⟨hv, hvD⟩
  · intro hCR
    refine ⟨ellentuckSet (basicUnion (fun s x => basicOpen s x ⊆ A)),
      isOpen_ellentuckSet_basicUnion _, ?_⟩
    rw [← ellentuckSet_symmDiff]
    refine isMeagreSet_of_isNowhereDenseSet_ellentuck _
      (isNowhereDenseSet_of_isCompletelyRamseyNull ?_)
    intro s x hbp
    obtain ⟨y, hy, hcase⟩ := hCR s x hbp
    have hyinf : y.Infinite := (mem_inf'.1 hy).2
    have hyx : y ⊆ x := (mem_inf'.1 hy).1
    have hbpy : IsBasicPair s y :=
      ⟨(infSubsets_univ_iff y).2 hyinf, fun a ha b hb => hbp.2 a ha b (hyx hb)⟩
    refine ⟨y, hy, ?_⟩
    rcases hcase with hsub | hdisj
    · refine Set.eq_empty_iff_forall_notMem.2 ?_
      rintro v ⟨hv, hvD⟩
      have hvA : v ∈ A := hsub hv
      have hvOv : v ∈ basicUnion (fun s x => basicOpen s x ⊆ A) := ⟨s, y, hbpy, hsub, hv⟩
      rcases Set.mem_symmDiff.1 hvD with h | h
      · exact h.2 hvA
      · exact h.2 hvOv
    · refine Set.eq_empty_iff_forall_notMem.2 ?_
      rintro v ⟨hv, hvD⟩
      have hvA' : v ∉ A := fun hvA => Set.eq_empty_iff_forall_notMem.1 hdisj v ⟨hv, hvA⟩
      rcases Set.mem_symmDiff.1 hvD with h | h
      · obtain ⟨s', x', -, hsA, hvs'⟩ := h.1
        exact hvA' (hsA hvs')
      · exact hvA' h.1

end Halbeisen
