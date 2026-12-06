/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10
import Halbeisen.Ch10.I10_2
import Halbeisen.Ch10.I10_4

/-!
# Halbeisen 10.6: the meagre union of the basic sets in which a family is meagre

Item 10.6 fixes a family `A` of infinite subsets of `ω` and the union `M` of all basic open sets of the
Ellentuck topology in which `A` is meagre. It states three facts: `A` is meagre in every basic open set
contained in `M`; the intersection of `M` with `A` is meagre; and `A` together with the complement of `M`
in the infinite subsets of `ω` has the Baire property. Each fact is one theorem here. The set `M` is the
glossary set `meagreUnion A`, a basic open set is a pair `(s, x)` with `IsBasicPair s x`, and meagreness of
`A` inside a basic open set is the glossary predicate `IsMeagreIn`. The standing hypothesis `A ⊆ [ω]^ω`
of the book is an explicit hypothesis of each theorem, and the side condition of each basic open set is
an explicit hypothesis of the first theorem. Nothing in the item is deferred. The proofs are not part of
this file's statements.

The proofs share one local criterion. A set of the form `A ∩ P`, where every point of `P` lies in a basic
open set in which `A` is meagre, is nowhere dense: every basic open set contains a basic open set missing
`A ∩ P`. The meagreness of `A` inside a basic open set then follows from the characterisation of meagreness
by completely Ramsey-null sets (item 10.4). The Baire property of the third fact follows from the closedness
of the complement of `M` and the meagreness of `M ∩ A`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Helpers: inclusions of basic open sets, meagreness and nowhere density -/

/-- Basic open sets are monotone in the prefix and in the infinite part. -/
private theorem i106_basicOpen_mono {s s' : Finset ℕ} {x x' : Set ℕ} (hs : s' ⊆ s)
    (hx : (s : Set ℕ) ∪ x ⊆ (s' : Set ℕ) ∪ x') : basicOpen s x ⊆ basicOpen s' x' := by
  rintro z ⟨hzI, hsz, hzsx⟩
  exact ⟨hzI, (Finset.coe_subset.2 hs).trans hsz, hzsx.trans hx⟩

/-- Ellentuck-subsets are monotone. -/
private theorem i106_ellentuckSet_mono {C D : Set (Set ℕ)} (h : C ⊆ D) :
    ellentuckSet C ⊆ ellentuckSet D :=
  fun _ hz => h hz

/-- Meagreness inside a basic open set passes to smaller basic open sets. -/
private theorem i106_isMeagreIn_mono {A : Set (Set ℕ)} {s s' : Finset ℕ} {x x' : Set ℕ}
    (hsub : basicOpen s x ⊆ basicOpen s' x') (h : IsMeagreIn A s' x') : IsMeagreIn A s x := by
  unfold IsMeagreIn at h ⊢
  have hsub' : A ∩ basicOpen s x ⊆ A ∩ basicOpen s' x' := fun v hv => ⟨hv.1, hsub hv.2⟩
  exact (isMeagreSet_iff _).2 (IsMeagre.mono (i106_ellentuckSet_mono hsub') ((isMeagreSet_iff _).1 h))

/-- A nowhere dense set is meagre. -/
private theorem i106_isMeagreSet_of_isNowhereDenseSet {C : Set EllentuckSpace}
    (h : IsNowhereDenseSet C) : IsMeagreSet C :=
  ⟨{C}, fun N hN => by rw [Set.mem_singleton_iff.1 hN]; exact h, Set.countable_singleton C,
    (Set.sUnion_singleton C).symm⟩

/-- The intersection of two basic pairs with a common point is a basic pair whose basic open set lies in
both. -/
private theorem i106_basic_inter_facts {s1 s2 : Finset ℕ} {x1 x2 z : Set ℕ}
    (h1 : IsBasicPair s1 x1) (h2 : IsBasicPair s2 x2) (hz1 : z ∈ basicOpen s1 x1)
    (hz2 : z ∈ basicOpen s2 x2) :
    IsBasicPair (s1 ∪ s2) (x1 ∩ x2) ∧ z ∈ basicOpen (s1 ∪ s2) (x1 ∩ x2) ∧
      basicOpen (s1 ∪ s2) (x1 ∩ x2) ⊆ basicOpen s1 x1 ∧
      basicOpen (s1 ∪ s2) (x1 ∩ x2) ⊆ basicOpen s2 x2 := by
  obtain ⟨hzI, hs1z, hzs1x⟩ := hz1
  obtain ⟨-, hs2z, hzs2x⟩ := hz2
  have hzinf : z.Infinite := ((mem_infSubsets_nat _ _).1 hzI).2
  have hsub : z \ ↑(s1 ∪ s2) ⊆ x1 ∩ x2 := by
    rintro v ⟨hvz, hvn⟩
    rw [Finset.coe_union, Set.mem_union, not_or] at hvn
    exact ⟨(hzs1x hvz).resolve_left hvn.1, (hzs2x hvz).resolve_left hvn.2⟩
  have hxinf : (x1 ∩ x2).Infinite := Set.Infinite.mono hsub (hzinf.sdiff (Finset.finite_toSet _))
  have hpair : IsBasicPair (s1 ∪ s2) (x1 ∩ x2) := by
    refine ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hxinf⟩, fun a ha b hb => ?_⟩
    rcases Finset.mem_union.1 ha with ha | ha
    · exact h1.2 a ha b hb.1
    · exact h2.2 a ha b hb.2
  have hmem : z ∈ basicOpen (s1 ∪ s2) (x1 ∩ x2) := by
    refine ⟨hzI, ?_, ?_⟩
    · intro v hv
      rcases Finset.mem_union.1 (Finset.mem_coe.1 hv) with h | h
      · exact hs1z (Finset.mem_coe.2 h)
      · exact hs2z (Finset.mem_coe.2 h)
    · intro v hv
      by_cases hvs : v ∈ s1 ∪ s2
      · exact Or.inl (Finset.mem_coe.2 hvs)
      · have h1' : v ∉ s1 := fun h' => hvs (Finset.mem_union_left _ h')
        have h2' : v ∉ s2 := fun h' => hvs (Finset.mem_union_right _ h')
        exact Or.inr ⟨(hzs1x hv).resolve_left (fun h' => h1' (Finset.mem_coe.1 h')),
          (hzs2x hv).resolve_left (fun h' => h2' (Finset.mem_coe.1 h'))⟩
  refine ⟨hpair, hmem, ?_, ?_⟩
  · refine i106_basicOpen_mono Finset.subset_union_left ?_
    rw [Finset.coe_union]
    exact Set.union_subset (Set.union_subset Set.subset_union_left (hs2z.trans hzs1x))
      (Set.inter_subset_left.trans Set.subset_union_right)
  · refine i106_basicOpen_mono Finset.subset_union_right ?_
    rw [Finset.coe_union]
    exact Set.union_subset (Set.union_subset (hs1z.trans hzs2x) Set.subset_union_left)
      (Set.inter_subset_right.trans Set.subset_union_right)

/-- Every point of a nonempty open set of the Ellentuck space lies in a basic open set contained in it, by
induction on the generated topology. -/
private theorem i106_nbhd_gen : ∀ U : Set EllentuckSpace,
    TopologicalSpace.GenerateOpen {U | ∃ B ∈ basicFamily, U = ellentuckSet B} U →
      ∀ z ∈ U, ∃ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x ∧ z ∈ ellentuckSet (basicOpen s x) ∧
        ellentuckSet (basicOpen s x) ⊆ U := by
  intro U hU
  induction hU with
  | basic V hV =>
    obtain ⟨B, ⟨s, x, hpair, rfl⟩, rfl⟩ := hV
    intro z hz
    exact ⟨s, x, hpair, hz, subset_rfl⟩
  | univ =>
    intro z _
    refine ⟨∅, Subtype.val z, ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, z.2⟩, fun a ha => by simp at ha⟩,
      ?_, subset_univ _⟩
    exact ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, z.2⟩, by simp, by simp⟩
  | inter V W _ _ ihV ihW =>
    intro z hz
    obtain ⟨s1, x1, p1, hz1, hsub1⟩ := ihV z hz.1
    obtain ⟨s2, x2, p2, hz2, hsub2⟩ := ihW z hz.2
    obtain ⟨hpair, hmem, hA, hB⟩ := i106_basic_inter_facts p1 p2 hz1 hz2
    refine ⟨s1 ∪ s2, x1 ∩ x2, hpair, hmem, ?_⟩
    intro w hw
    exact ⟨hsub1 (hA hw), hsub2 (hB hw)⟩
  | sUnion S _ ih =>
    intro z hz
    obtain ⟨V, hVS, hzV⟩ := Set.mem_sUnion.1 hz
    obtain ⟨s, x, p, hzb, hsub⟩ := ih V hVS z hzV
    exact ⟨s, x, p, hzb, hsub.trans (Set.subset_sUnion_of_mem hVS)⟩

/-- A nonempty open set of the Ellentuck space contains a basic neighbourhood of each of its points. -/
private theorem i106_nbhd (U : Set EllentuckSpace) (hU : IsOpen U) (z : EllentuckSpace) (hz : z ∈ U) :
    ∃ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x ∧ z ∈ ellentuckSet (basicOpen s x) ∧
      ellentuckSet (basicOpen s x) ⊆ U :=
  i106_nbhd_gen U hU z hz

/-- Local criterion for nowhere density: if every basic open set contains a basic open set missing `C`, then
`C` is nowhere dense in the Ellentuck topology. -/
private theorem i106_isNowhereDense_of_local (C : Set (Set ℕ))
    (h : ∀ t y, IsBasicPair t y → ∃ q r, IsBasicPair q r ∧ basicOpen q r ⊆ basicOpen t y ∧
      basicOpen q r ∩ C = ∅) :
    IsNowhereDenseSet (ellentuckSet C) := by
  unfold IsNowhereDenseSet IsDenseSet
  refine ⟨⋃₀ {V | ∃ q r, IsBasicPair q r ∧ basicOpen q r ∩ C = ∅ ∧ V = ellentuckSet (basicOpen q r)},
    ?_, ?_, ?_⟩
  · refine isOpen_sUnion ?_
    rintro V ⟨q, r, hqr, -, rfl⟩
    exact isOpen_ellentuckSet_basicOpen hqr
  · intro U hU hne
    obtain ⟨z, hz⟩ := hne
    obtain ⟨t, y, hty, -, hsubU⟩ := i106_nbhd U hU z hz
    obtain ⟨q, r, hqr, hsubq, hdisj⟩ := h t y hty
    have hrI : r.Infinite := ((mem_infSubsets_nat _ _).1 hqr.1).2
    have hpI : (↑q ∪ r : Set ℕ).Infinite := Set.Infinite.mono Set.subset_union_right hrI
    have hpV : toEllentuck (↑q ∪ r) hpI ∈ ellentuckSet (basicOpen q r) := by
      show (↑q ∪ r : Set ℕ) ∈ basicOpen q r
      exact ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hpI⟩, Set.subset_union_left, subset_rfl⟩
    refine ⟨toEllentuck (↑q ∪ r) hpI, Set.mem_sUnion.2 ⟨ellentuckSet (basicOpen q r),
      ⟨q, r, hqr, hdisj, rfl⟩, hpV⟩, hsubU (i106_ellentuckSet_mono hsubq hpV)⟩
  · intro p hp
    obtain ⟨V, ⟨q, r, -, hdisj, rfl⟩, hpV⟩ := Set.mem_sUnion.1 hp
    intro hpC
    exact (Set.eq_empty_iff_forall_notMem.1 hdisj) (Subtype.val p) ⟨hpV, hpC⟩

/-- The key step. If `w` lies in a basic open set `[t, y]^ω` and in a basic open set `[s', x']^ω` in which
`A` is meagre, then some basic open set inside `[t, y]^ω` misses `A`. -/
private theorem i106_exists_disjoint_of_meagre_point {A : Set (Set ℕ)}
    (hA : A ⊆ infSubsets (univ : Set ℕ)) {t s' : Finset ℕ} {y x' : Set ℕ} {w : Set ℕ}
    (hty : IsBasicPair t y) (hs'x' : IsBasicPair s' x') (hmeag : IsMeagreIn A s' x')
    (hwt : w ∈ basicOpen t y) (hws : w ∈ basicOpen s' x') :
    ∃ (q : Finset ℕ) (r : Set ℕ), IsBasicPair q r ∧ basicOpen q r ⊆ basicOpen t y ∧
      basicOpen q r ∩ A = ∅ := by
  obtain ⟨hwI, htw, hwty⟩ := hwt
  obtain ⟨-, hs'w, hwsx⟩ := hws
  have hwinf : w.Infinite := ((mem_infSubsets_nat _ _).1 hwI).2
  have hsub : w \ ↑(t ∪ s') ⊆ y ∩ x' := by
    rintro v ⟨hvw, hvn⟩
    rw [Finset.coe_union, Set.mem_union, not_or] at hvn
    exact ⟨(hwty hvw).resolve_left hvn.1, (hwsx hvw).resolve_left hvn.2⟩
  have hrinf : (y ∩ x').Infinite := Set.Infinite.mono hsub (hwinf.sdiff (Finset.finite_toSet _))
  have hpair : IsBasicPair (t ∪ s') (y ∩ x') := by
    refine ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hrinf⟩, fun a ha b hb => ?_⟩
    rcases Finset.mem_union.1 ha with ha | ha
    · exact hty.2 a ha b hb.1
    · exact hs'x'.2 a ha b hb.2
  have htsub : (t : Set ℕ) ⊆ (s' : Set ℕ) ∪ x' := htw.trans hwsx
  have hs'sub : (s' : Set ℕ) ⊆ (t : Set ℕ) ∪ y := hs'w.trans hwty
  have hbO : basicOpen (t ∪ s') (y ∩ x') ⊆ basicOpen s' x' := by
    refine i106_basicOpen_mono Finset.subset_union_right ?_
    rw [Finset.coe_union]
    exact Set.union_subset (Set.union_subset htsub Set.subset_union_left)
      (Set.inter_subset_right.trans Set.subset_union_right)
  have hmeag' : IsMeagreIn A (t ∪ s') (y ∩ x') := i106_isMeagreIn_mono hbO hmeag
  have hA' : A ∩ basicOpen (t ∪ s') (y ∩ x') ⊆ infSubsets (univ : Set ℕ) :=
    Set.inter_subset_left.trans hA
  have hnd := (isMeagreSet_ellentuckSet_iff_isNowhereDenseSet _ hA').1 hmeag'
  have hcrn := (isNowhereDenseSet_ellentuckSet_iff_isCompletelyRamseyNull _ hA').1 hnd
  obtain ⟨r', hr', hdisj⟩ := hcrn (t ∪ s') (y ∩ x') hpair
  have hr'sub : r' ⊆ y ∩ x' := ((mem_infSubsets_nat _ _).1 hr').1
  have hr'inf : r'.Infinite := ((mem_infSubsets_nat _ _).1 hr').2
  have hpair' : IsBasicPair (t ∪ s') r' := by
    refine ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hr'inf⟩, fun a ha b hb => ?_⟩
    rcases Finset.mem_union.1 ha with ha | ha
    · exact hty.2 a ha b (hr'sub hb).1
    · exact hs'x'.2 a ha b (hr'sub hb).2
  have h1 : basicOpen (t ∪ s') r' ⊆ basicOpen (t ∪ s') (y ∩ x') :=
    i106_basicOpen_mono (Finset.Subset.refl _) (Set.union_subset_union_right _ hr'sub)
  have h2 : basicOpen (t ∪ s') (y ∩ x') ⊆ basicOpen t y := by
    refine i106_basicOpen_mono Finset.subset_union_left ?_
    rw [Finset.coe_union]
    exact Set.union_subset (Set.union_subset Set.subset_union_left hs'sub)
      (Set.inter_subset_left.trans Set.subset_union_right)
  refine ⟨t ∪ s', r', hpair', h1.trans h2, ?_⟩
  rw [Set.eq_empty_iff_forall_notMem]
  rintro v ⟨hv1, hv2⟩
  have hv3 : v ∈ basicOpen (t ∪ s') (y ∩ x') := h1 hv1
  exact (Set.eq_empty_iff_forall_notMem.1 hdisj) v ⟨hv1, hv2, hv3⟩

/-- The nowhere density of `A ∩ P`, when every point of `P` lies in a basic open set in which `A` is meagre. -/
private theorem i106_isNowhereDense_inter {A : Set (Set ℕ)} (hA : A ⊆ infSubsets (univ : Set ℕ))
    (P : Set (Set ℕ)) (hP : P ⊆ meagreUnion A) : IsNowhereDenseSet (ellentuckSet (A ∩ P)) := by
  refine i106_isNowhereDense_of_local (A ∩ P) ?_
  intro t y hty
  by_cases hex : ∃ w, w ∈ basicOpen t y ∧ w ∈ P
  · obtain ⟨w, hwt, hwP⟩ := hex
    have hwM := hP hwP
    unfold meagreUnion at hwM
    obtain ⟨B, ⟨s', x', hs'x', hmeag, rfl⟩, hwB⟩ := Set.mem_sUnion.1 hwM
    obtain ⟨q, r, hqr, hsub, hdisj⟩ :=
      i106_exists_disjoint_of_meagre_point hA hty hs'x' hmeag hwt hwB
    exact ⟨q, r, hqr, hsub, Set.eq_empty_iff_forall_notMem.2 fun v hv =>
      (Set.eq_empty_iff_forall_notMem.1 hdisj) v ⟨hv.1, hv.2.1⟩⟩
  · have hex' : ∀ w, w ∈ basicOpen t y → w ∉ P := fun w hw hwP => hex ⟨w, hw, hwP⟩
    exact ⟨t, y, hty, subset_rfl, Set.eq_empty_iff_forall_notMem.2 fun v hv => hex' v hv.1 hv.2.2⟩

/-- The union of two sets with the Baire property in the Ellentuck space has the Baire property. -/
private theorem i106_hasBaireProperty_union {X Y : Set EllentuckSpace} (hX : HasBaireProperty X)
    (hY : HasBaireProperty Y) : HasBaireProperty (X ∪ Y) := by
  have h := hasBaireProperty_iUnion (fun n : ℕ => if n = 0 then X else Y)
    (fun n => by
      by_cases h0 : n = 0
      · simp only [h0, ite_true]; exact hX
      · simp only [h0, ite_false]; exact hY)
  have heq : (⋃ n : ℕ, (if n = 0 then X else Y)) = X ∪ Y := by
    ext x
    simp only [Set.mem_iUnion, Set.mem_union]
    constructor
    · rintro ⟨n, hn⟩
      by_cases h0 : n = 0
      · simp only [h0, ite_true] at hn; exact Or.inl hn
      · simp only [h0, ite_false] at hn; exact Or.inr hn
    · rintro (hx | hy)
      · exact ⟨0, by simpa using hx⟩
      · exact ⟨1, by simpa using hy⟩
  rw [heq] at h
  exact h

/-! ### The theorems of item 10.6 -/

/-- Halbeisen 10.6(a). For a family `A` of infinite subsets of `ω`, if a basic open set `[s, x]^ω` lies
inside `M`, then `A` is meagre in that basic open set. -/
theorem isMeagreIn_of_basicOpen_subset_meagreUnion (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) (s : Finset ℕ) (x : Set ℕ) (hsx : IsBasicPair s x)
    (hsub : basicOpen s x ⊆ meagreUnion A) :
    IsMeagreIn A s x := by
  have _hsx_unused := hsx
  unfold IsMeagreIn
  exact i106_isMeagreSet_of_isNowhereDenseSet (i106_isNowhereDense_inter hA (basicOpen s x) hsub)

/-- Halbeisen 10.6(b). For a family `A` of infinite subsets of `ω`, the intersection of `M` with `A` is
meagre in the Ellentuck topology. -/
theorem isMeagreSet_ellentuckSet_meagreUnion_inter (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    IsMeagreSet (ellentuckSet (meagreUnion A ∩ A)) := by
  rw [Set.inter_comm]
  exact i106_isMeagreSet_of_isNowhereDenseSet (i106_isNowhereDense_inter hA (meagreUnion A) subset_rfl)

/-- Halbeisen 10.6(c). For a family `A` of infinite subsets of `ω`, the union of `A` with the complement
of `M` in the infinite subsets of `ω` has the Baire property in the Ellentuck topology. -/
theorem hasBaireProperty_ellentuckSet_union_compl_meagreUnion (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (univ : Set ℕ)) :
    HasBaireProperty (ellentuckSet (A ∪ (infSubsets (univ : Set ℕ) \ meagreUnion A))) := by
  have hopen : IsOpen (ellentuckSet (meagreUnion A)) := by
    have hEq : ellentuckSet (meagreUnion A) =
        ⋃₀ {V | ∃ s x, IsBasicPair s x ∧ IsMeagreIn A s x ∧ V = ellentuckSet (basicOpen s x)} := by
      ext z
      constructor
      · intro hz
        have hz' : Subtype.val z ∈ meagreUnion A := hz
        unfold meagreUnion at hz'
        obtain ⟨B, ⟨s, x, hsx, hmeag, rfl⟩, hzB⟩ := Set.mem_sUnion.1 hz'
        exact Set.mem_sUnion.2 ⟨ellentuckSet (basicOpen s x), ⟨s, x, hsx, hmeag, rfl⟩, hzB⟩
      · intro hz
        obtain ⟨V, ⟨s, x, hsx, hmeag, rfl⟩, hzV⟩ := Set.mem_sUnion.1 hz
        show Subtype.val z ∈ meagreUnion A
        unfold meagreUnion
        exact Set.mem_sUnion.2 ⟨basicOpen s x, ⟨s, x, hsx, hmeag, rfl⟩, hzV⟩
    rw [hEq]
    refine isOpen_sUnion ?_
    rintro V ⟨s, x, hsx, -, rfl⟩
    exact isOpen_ellentuckSet_basicOpen hsx
  have hF : ellentuckSet (infSubsets (univ : Set ℕ) \ meagreUnion A) =
      (ellentuckSet (meagreUnion A))ᶜ := by
    ext z
    constructor
    · intro hz hM
      exact (show Subtype.val z ∈ infSubsets (univ : Set ℕ) \ meagreUnion A from hz).2 hM
    · intro hz
      exact show Subtype.val z ∈ infSubsets (univ : Set ℕ) \ meagreUnion A from
        ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, z.2⟩, hz⟩
  have hClosed : IsClosed (ellentuckSet (infSubsets (univ : Set ℕ) \ meagreUnion A)) := by
    rw [hF]
    exact hopen.isClosed_compl
  have hset : ellentuckSet (A ∪ (infSubsets (univ : Set ℕ) \ meagreUnion A)) =
      ellentuckSet (infSubsets (univ : Set ℕ) \ meagreUnion A) ∪
        ellentuckSet (meagreUnion A ∩ A) := by
    ext z
    show Subtype.val z ∈ A ∪ (infSubsets (univ : Set ℕ) \ meagreUnion A) ↔
      Subtype.val z ∈ infSubsets (univ : Set ℕ) \ meagreUnion A ∨ Subtype.val z ∈ meagreUnion A ∩ A
    have hAI : Subtype.val z ∈ A → Subtype.val z ∈ infSubsets (univ : Set ℕ) := fun h => hA h
    simp only [Set.mem_union, Set.mem_sdiff, Set.mem_inter_iff]
    tauto
  rw [hset]
  exact i106_hasBaireProperty_union (closed_hasBaireProperty hClosed)
    (hasBaireProperty_of_isMeagreSet (isMeagreSet_ellentuckSet_meagreUnion_inter A hA))

end Halbeisen
