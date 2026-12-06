/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.10: the maximum of the reaping and dominating numbers is at most the independence number

The item states that the larger of the reaping number `𝔯` and the dominating number `𝔡` is at most the
independence number `𝔦`. All three are glossary definitions of type `Cardinal.{0}`: `reapingNumber`,
`dominatingNumber` and `independenceNumber` are the least cardinalities of, respectively, a reaping family of
infinite subsets of the naturals, a dominating family of functions `ℕ → ℕ`, and a maximal independent family of
infinite subsets of the naturals. The main theorem is stated as the single maximum inequality of the book. The
book's proof establishes two separate inequalities, `𝔯 ≤ 𝔦` and `𝔡 ≤ 𝔦`, and these are also stated here as
theorems, since the maximum inequality follows from them.

No hypothesis is added. The existence of a maximal independent family is a theorem of ZFC, and it is proved
here by Zorn's lemma, so the value `𝔦` is attained by some maximal independent family.

The first inequality is proved from a maximal independent family `𝓘` by taking the family of all sets
`⋂I₀ \ ⋃J₀` for disjoint finite `I₀, J₀ ⊆ 𝓘`; it has cardinality at most that of `𝓘` and no infinite set splits
all of its members. The second is proved by showing that a family of fewer than `𝔡` infinite sets is never
maximal independent: such a family can be extended by a set that splits each of its finite Boolean
combinations, and the splitting set is built from a family of functions that is not dominating. The
preliminary fact that every maximal independent family is infinite is proved by splitting the finitely many
atoms of a finite family.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Independent families: preliminaries -/

/-- The points lying in every member of the finite family `I₀` and in no member of `J₀`. -/
private def indSet (I₀ J₀ : Finset (Set ℕ)) : Set ℕ :=
  (⋂ x ∈ I₀, x) ∩ ⋂ y ∈ J₀, yᶜ

private lemma isIndependent_empty : IsIndependentFamily (∅ : Set (Set ℕ)) := by
  refine ⟨Set.empty_subset _, fun I₀ J₀ h1 h2 _ => ?_⟩
  have e1 : I₀ = ∅ := Finset.coe_eq_empty.1 (Set.subset_empty_iff.1 h1)
  have e2 : J₀ = ∅ := Finset.coe_eq_empty.1 (Set.subset_empty_iff.1 h2)
  subst e1 e2
  simp
  exact Set.infinite_univ

private lemma isIndependent_sUnion {c : Set (Set (Set ℕ))} (hc : ∀ I ∈ c, IsIndependentFamily I)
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
private lemma exists_maximalIndependent : ∃ I : Set (Set ℕ), IsMaximalIndependentFamily I := by
  obtain ⟨m, -, hm⟩ := zorn_subset_nonempty {I : Set (Set ℕ) | IsIndependentFamily I}
    (fun c hc hch hne => ⟨⋃₀ c, isIndependent_sUnion (fun I hI => hc hI) hch hne,
      fun s hs => Set.subset_sUnion_of_mem hs⟩)
    ∅ isIndependent_empty
  exact ⟨m, hm.prop, fun I' hI' hsub => Set.Subset.antisymm (hm.2 hI' hsub) hsub⟩

/-- Membership in `indSet`: a point lies in every member of `I₀` and in no member of `J₀`. -/
private lemma mem_indSet {I₀ J₀ : Finset (Set ℕ)} {x : ℕ} :
    x ∈ indSet I₀ J₀ ↔ (∀ y ∈ I₀, x ∈ y) ∧ ∀ y ∈ J₀, x ∉ y := by
  simp [indSet]

/-- A finite independent family is extended by a new set, which is then not in the family. The points of each
atom (a Boolean combination of the finitely many members) are split by one infinite set. -/
private lemma exists_insert_of_finite {I : Set (Set ℕ)} (hI : IsIndependentFamily I) (hfin : I.Finite) :
    ∃ Y : Set ℕ, Y ∉ I ∧ IsIndependentFamily (insert Y I) := by
  classical
  set Ifin : Finset (Set ℕ) := hfin.toFinset with hIfin_def
  have hmem : ∀ y, y ∈ Ifin ↔ y ∈ I := fun y => by simp [Ifin]
  set A : Finset (Set ℕ) → Set ℕ := fun S => indSet S (Ifin \ S) with hA_def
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
    exact (mem_indSet.1 hx).1 y hy
  have hatom_not : ∀ S ⊆ Ifin, ∀ x ∈ A S, ∀ y ∈ Ifin, y ∉ S → x ∉ y := by
    intro S _ x hx y hy hyS
    exact (mem_indSet.1 hx).2 y (Finset.mem_sdiff.2 ⟨hy, hyS⟩)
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
    refine mem_indSet.2 ⟨fun y hy => ?_, fun y hy hxy => ?_⟩
    · exact (Finset.mem_filter.1 hy).2
    · exact (Finset.mem_sdiff.1 hy).2 (Finset.mem_filter.2 ⟨(Finset.mem_sdiff.1 hy).1, hxy⟩)
  have hYnot : Y ∉ I := by
    intro hYI
    have hS : ({Y} : Finset (Set ℕ)) ⊆ Ifin :=
      Finset.singleton_subset_iff.2 ((hmem Y).2 hYI)
    have h2 : A {Y} ⊆ Y := fun z hz => (mem_indSet.1 hz).1 Y (Finset.mem_singleton_self Y)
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
      have hWinf : (indSet (I₀.erase Y) J₀).Infinite :=
        hI.2 (I₀.erase Y) J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
          (fun y hy => hJ y (Finset.mem_coe.1 hy))
          (Finset.disjoint_of_subset_left (Finset.erase_subset _ _) hd)
      obtain ⟨x, hx⟩ := hWinf.nonempty
      have hx' := mem_indSet.1 hx
      have hAS : A (Ifin.filter (fun y => x ∈ y)) ⊆ indSet (I₀.erase Y) J₀ := by
        intro z hz
        rw [mem_indSet]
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
      have hzW := mem_indSet.1 (hAS hzA)
      apply mem_indSet.2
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
        have hWinf : (indSet I₀ (J₀.erase Y)).Infinite :=
          hI.2 I₀ (J₀.erase Y) (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJE y (Finset.mem_coe.1 hy))
            (Finset.disjoint_of_subset_right (Finset.erase_subset _ _) hd)
        obtain ⟨x, hx⟩ := hWinf.nonempty
        have hx' := mem_indSet.1 hx
        have hAS : A (Ifin.filter (fun y => x ∈ y)) ⊆ indSet I₀ (J₀.erase Y) := by
          intro z hz
          rw [mem_indSet]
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
        have hzW := mem_indSet.1 (hAS hzA)
        apply mem_indSet.2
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
private lemma maximal_infinite {I : Set (Set ℕ)} (hI : IsMaximalIndependentFamily I) : I.Infinite := by
  intro hfin
  obtain ⟨Y, hYnot, hind⟩ := exists_insert_of_finite hI.1 hfin
  have heq := hI.2 (insert Y I) hind (Set.subset_insert Y I)
  exact hYnot (by rw [← heq]; exact Set.mem_insert Y I)

/-- Lifting a finite subfamily of `I` to a finset of sets. -/
private def finLift (I : Set (Set ℕ)) (t : Finset I) : Finset (Set ℕ) :=
  t.map (Function.Embedding.subtype _)

private lemma finLift_subset (I : Set (Set ℕ)) (t : Finset I) : (finLift I t : Set (Set ℕ)) ⊆ I := by
  intro y hy
  obtain ⟨a, _, rfl⟩ := Finset.mem_map.1 (Finset.mem_coe.1 hy)
  exact a.2

private lemma finset_lift {I : Set (Set ℕ)} (s : Finset (Set ℕ)) (hs : (s : Set (Set ℕ)) ⊆ I) :
    ∃ t : Finset I, finLift I t = s := by
  classical
  refine ⟨s.subtype (· ∈ I), ?_⟩
  unfold finLift
  rw [Finset.subtype_map]
  exact Finset.filter_true_of_mem (fun y hy => hs (Finset.mem_coe.2 hy))

private lemma card_finset_pairs {I : Set (Set ℕ)} (hinf : I.Infinite) :
    #(Finset I × Finset I) ≤ #I := by
  have : Infinite I := hinf.to_subtype
  rw [Cardinal.mk_prod, Cardinal.mk_finset_of_infinite]
  simp only [Cardinal.lift_id]
  exact le_of_eq (Cardinal.mul_eq_self (Cardinal.aleph0_le_mk I))

/-- The reaping inequality for a maximal independent family: the sets `⋂I₀ \ ⋃J₀` for disjoint finite
subfamilies of `I` form a reaping family of cardinality at most that of `I`. -/
private lemma reaping_le_of_maximal {I : Set (Set ℕ)} (hI : IsMaximalIndependentFamily I) :
    reapingNumber ≤ #I := by
  classical
  have hinf := maximal_infinite hI
  set R : Set (Set ℕ) := {y | ∃ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I ∧
    (J₀ : Set (Set ℕ)) ⊆ I ∧ Disjoint I₀ J₀ ∧ y = indSet I₀ J₀} with hR_def
  have hRsub : ∀ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I → (J₀ : Set (Set ℕ)) ⊆ I →
      Disjoint I₀ J₀ → indSet I₀ J₀ ∈ R := fun I₀ J₀ h1 h2 hd => ⟨I₀, J₀, h1, h2, hd, rfl⟩
  have hRinf : ∀ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I → (J₀ : Set (Set ℕ)) ⊆ I →
      Disjoint I₀ J₀ → (indSet I₀ J₀).Infinite :=
    fun I₀ J₀ h1 h2 hd => hI.1.2 I₀ J₀ h1 h2 hd
  -- cardinality
  let D := {p : Finset I × Finset I // Disjoint (finLift I p.1) (finLift I p.2)}
  let g : D → Set ℕ := fun p => indSet (finLift I p.1.1) (finLift I p.1.2)
  have hsub : R ⊆ Set.range g := by
    rintro y ⟨I₀, J₀, h1, h2, hd, rfl⟩
    obtain ⟨t1, ht1⟩ := finset_lift I₀ h1
    obtain ⟨t2, ht2⟩ := finset_lift J₀ h2
    refine ⟨⟨(t1, t2), ?_⟩, ?_⟩
    · show Disjoint (finLift I t1) (finLift I t2)
      rw [ht1, ht2]
      exact hd
    · show indSet (finLift I t1) (finLift I t2) = indSet I₀ J₀
      rw [ht1, ht2]
  have hRcard : #R ≤ #I :=
    calc #R ≤ #(Set.range g) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #D := Cardinal.mk_range_le
      _ ≤ #(Finset I × Finset I) := Cardinal.mk_subtype_le _
      _ ≤ #I := card_finset_pairs hinf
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
      exact hz2 ((mem_indSet.1 hz1).1 x (Finset.mem_singleton_self x))
    · have hnot : ¬ IsIndependentFamily (insert x I) := by
        intro hind
        have heq := hI.2 (insert x I) hind (Set.subset_insert x I)
        exact hxI (by rw [← heq]; exact Set.mem_insert x I)
      have hfail : ∃ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ insert x I ∧
          (J₀ : Set (Set ℕ)) ⊆ insert x I ∧ Disjoint I₀ J₀ ∧ ¬ (indSet I₀ J₀).Infinite := by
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
        have hzW' := mem_indSet.1 hzW
        rw [mem_indSet]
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
          have hzW' := mem_indSet.1 hzW
          rw [mem_indSet]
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
private lemma exists_maximal_card_eq_independenceNumber :
    ∃ J : Set (Set ℕ), IsMaximalIndependentFamily J ∧ #J = independenceNumber := by
  obtain ⟨I, hI⟩ := exists_maximalIndependent
  have hne : Set.Nonempty {κ : Cardinal.{0} | ∃ J : Set (Set ℕ), IsMaximalIndependentFamily J ∧ #J = κ} :=
    ⟨#I, I, hI, rfl⟩
  obtain ⟨J, hJ, hJeq⟩ := csInf_mem hne
  exact ⟨J, hJ, hJeq⟩

/-! ### Splitting by a dominating argument -/

/-- The set `S` or its complement, selected by the bit `b`. -/
private def side (S : Set ℕ) (b : Bool) : Set ℕ := if b then Sᶜ else S

private lemma mem_side_false {S : Set ℕ} {x : ℕ} (h : x ∈ side S false) : x ∈ S := by
  simpa [side] using h

private lemma mem_side_true {S : Set ℕ} {x : ℕ} (h : x ∈ side S true) : x ∉ S := by
  simpa [side] using h

/-- The first `n` cylinder sets of the pattern `g` along the sequence `X`. -/
private def Cset (X : ℕ → Set ℕ) (g : ℕ → Bool) (n : ℕ) : Set ℕ :=
  ⋂ k ∈ Finset.range n, side (X k) (g k)

private lemma Cset_anti (X : ℕ → Set ℕ) (g : ℕ → Bool) {n m : ℕ} (h : n ≤ m) :
    Cset X g m ⊆ Cset X g n := by
  intro x hx
  refine Set.mem_iInter₂.2 fun k hk => ?_
  exact Set.mem_iInter₂.1 hx k (Finset.mem_range.2 (lt_of_lt_of_le (Finset.mem_range.1 hk) h))

/-- A point of the cylinder of length `M` lies in the atom-combination prescribed by the pattern. -/
private lemma mem_indSet_of_Cset {I₁ J₁ : Finset (Set ℕ)} {X : ℕ → Set ℕ} {M : ℕ} {g : ℕ → Bool}
    {z : ℕ} (hdis : Disjoint I₁ J₁)
    (hM : ∀ k, (X k ∈ I₁ ∨ X k ∈ J₁) → k < M)
    (hg : ∀ k < M, (g k = true ↔ X k ∈ J₁))
    (hz1 : ∀ y ∈ I₁, y ∉ Set.range X → z ∈ y) (hz2 : ∀ y ∈ J₁, y ∉ Set.range X → z ∉ y)
    (hzC : z ∈ Cset X g M) : z ∈ indSet I₁ J₁ := by
  have key : ∀ k < M, (g k = false → z ∈ X k) ∧ (g k = true → z ∉ X k) := by
    intro k hk
    have h := Set.mem_iInter₂.1 hzC k (Finset.mem_range.2 hk)
    unfold side at h
    constructor
    · intro hgk
      rw [hgk] at h
      simpa using h
    · intro hgk
      rw [hgk] at h
      simpa using h
  rw [mem_indSet]
  constructor
  · intro y hy
    by_cases hr : y ∈ Set.range X
    · obtain ⟨k, rfl⟩ := hr
      have hk := hM k (Or.inl hy)
      have hgk : g k = false := by
        cases h : g k
        · rfl
        · exact absurd ((hg k hk).1 h) (Finset.disjoint_left.1 hdis hy)
      exact (key k hk).1 hgk
    · exact hz1 y hy hr
  · intro y hy hzy
    by_cases hr : y ∈ Set.range X
    · obtain ⟨k, rfl⟩ := hr
      have hk := hM k (Or.inr hy)
      exact (key k hk).2 ((hg k hk).2 hy) hzy
    · exact hz2 y hy hr hzy

/-- The family of finite Boolean combinations of the members of `I` other than the `X n`. -/
private def famSet (I : Set (Set ℕ)) (X : ℕ → Set ℕ) : Set (Set ℕ) :=
  {A | ∃ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I \ Set.range X ∧
    (J₀ : Set (Set ℕ)) ⊆ I \ Set.range X ∧ Disjoint I₀ J₀ ∧ A = indSet I₀ J₀}

/-- A family of Boolean combinations of the members of `I` has cardinality at most `#I`. -/
private lemma card_indSet_le {I : Set (Set ℕ)} (hinf : I.Infinite) {S : Set (Set ℕ)}
    (hS : ∀ A ∈ S, ∃ I₀ J₀ : Finset (Set ℕ), (I₀ : Set (Set ℕ)) ⊆ I ∧ (J₀ : Set (Set ℕ)) ⊆ I ∧
      A = indSet I₀ J₀) :
    #S ≤ #I := by
  classical
  let g : Finset I × Finset I → Set ℕ := fun p => indSet (finLift I p.1) (finLift I p.2)
  have hsub : S ⊆ Set.range g := by
    intro A hA
    obtain ⟨I₀, J₀, h1, h2, rfl⟩ := hS A hA
    obtain ⟨t1, ht1⟩ := finset_lift I₀ h1
    obtain ⟨t2, ht2⟩ := finset_lift J₀ h2
    refine ⟨(t1, t2), ?_⟩
    show indSet (finLift I t1) (finLift I t2) = indSet I₀ J₀
    rw [ht1, ht2]
  calc #S ≤ #(Set.range g) := Cardinal.mk_le_mk_of_subset hsub
    _ ≤ #(Finset I × Finset I) := Cardinal.mk_range_le
    _ ≤ #I := card_finset_pairs hinf

private lemma card_famSet_lt {I : Set (Set ℕ)} (hinf : I.Infinite) (X : ℕ → Set ℕ)
    {κ : Cardinal.{0}} (hκ : #I < κ) : #(famSet I X) < κ := by
  refine lt_of_le_of_lt (card_indSet_le hinf ?_) hκ
  intro A hA
  obtain ⟨I₀, J₀, h1, h2, _, rfl⟩ := hA
  exact ⟨I₀, J₀, h1.trans Set.sdiff_subset, h2.trans Set.sdiff_subset, rfl⟩

/-- Every member of `famSet I X` meets every cylinder infinitely. -/
private lemma fam_inter_infinite {I : Set (Set ℕ)} (hI : IsIndependentFamily I) {X : ℕ → Set ℕ}
    (hXinj : Function.Injective X) (hXI : ∀ n, X n ∈ I) {A : Set ℕ} (hA : A ∈ famSet I X)
    (g : ℕ → Bool) (n : ℕ) : (A ∩ Cset X g n).Infinite := by
  classical
  obtain ⟨I₀, J₀, h1, h2, hd, rfl⟩ := hA
  have hI₀ : ∀ y ∈ I₀, y ∈ I ∧ y ∉ Set.range X := fun y hy => h1 (Finset.mem_coe.2 hy)
  have hJ₀ : ∀ y ∈ J₀, y ∈ I ∧ y ∉ Set.range X := fun y hy => h2 (Finset.mem_coe.2 hy)
  set P := (Finset.range n).filter (fun k => g k = false) with hP
  set Q := (Finset.range n).filter (fun k => g k = true) with hQ
  have hdis : Disjoint (I₀ ∪ P.image X) (J₀ ∪ Q.image X) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    rcases Finset.mem_union.1 ha with ha | ha <;> rcases Finset.mem_union.1 hb with hb | hb
    · exact Finset.disjoint_left.1 hd ha hb
    · obtain ⟨j, _, rfl⟩ := Finset.mem_image.1 hb
      exact (hI₀ _ ha).2 ⟨j, rfl⟩
    · obtain ⟨k, _, rfl⟩ := Finset.mem_image.1 ha
      exact (hJ₀ _ hb).2 ⟨k, rfl⟩
    · obtain ⟨k, hk, rfl⟩ := Finset.mem_image.1 ha
      obtain ⟨j, hj, hjk⟩ := Finset.mem_image.1 hb
      have hjk' : j = k := hXinj hjk
      subst hjk'
      have e1 : g j = false := (Finset.mem_filter.1 hk).2
      have e2 : g j = true := (Finset.mem_filter.1 hj).2
      rw [e1] at e2
      exact absurd e2 (by decide)
  have hsubI : ((I₀ ∪ P.image X : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := by
    intro y hy
    rcases Finset.mem_union.1 (Finset.mem_coe.1 hy) with hy | hy
    · exact (hI₀ y hy).1
    · obtain ⟨k, _, rfl⟩ := Finset.mem_image.1 hy
      exact hXI k
  have hsubJ : ((J₀ ∪ Q.image X : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := by
    intro y hy
    rcases Finset.mem_union.1 (Finset.mem_coe.1 hy) with hy | hy
    · exact (hJ₀ y hy).1
    · obtain ⟨k, _, rfl⟩ := Finset.mem_image.1 hy
      exact hXI k
  have hfin := hI.2 (I₀ ∪ P.image X) (J₀ ∪ Q.image X) hsubI hsubJ hdis
  refine Set.Infinite.mono ?_ hfin
  intro x hx
  have hx' := mem_indSet.1 hx
  refine ⟨mem_indSet.2 ⟨fun y hy => hx'.1 y (Finset.mem_union_left _ hy),
    fun y hy => hx'.2 y (Finset.mem_union_left _ hy)⟩, ?_⟩
  refine Set.mem_iInter₂.2 fun k hk => ?_
  cases hgk : g k with
  | false =>
    have hmem : X k ∈ I₀ ∪ P.image X :=
      Finset.mem_union_right _ (Finset.mem_image.2 ⟨k, Finset.mem_filter.2 ⟨hk, hgk⟩, rfl⟩)
    simpa [side] using hx'.1 (X k) hmem
  | true =>
    have hmem : X k ∈ J₀ ∪ Q.image X :=
      Finset.mem_union_right _ (Finset.mem_image.2 ⟨k, Finset.mem_filter.2 ⟨hk, hgk⟩, rfl⟩)
    simpa [side] using hx'.2 (X k) hmem

/-- The claim of the book: a family of fewer than `𝔡` sets, each meeting every cylinder infinitely, is met
infinitely often by a single set `Y` that is almost contained in every cylinder. -/
private lemma claim_aux {C : ℕ → Set ℕ} {F : Set (Set ℕ)} (hF : #F < dominatingNumber)
    (hdec : ∀ n m, n ≤ m → C m ⊆ C n) (hC : ∀ A ∈ F, ∀ n, (A ∩ C n).Infinite) :
    ∃ Y : Set ℕ, (∀ n, AlmostSubset Y (C n)) ∧ ∀ A ∈ F, (A ∩ Y).Infinite := by
  classical
  have hex : ∀ A ∈ F, ∀ n : ℕ, ∃ x : ℕ, x ∈ A ∩ C n ∧ n ≤ x := by
    intro A hA n
    obtain ⟨x, hx, hnx⟩ := (hC A hA n).exists_gt n
    exact ⟨x, hx, hnx.le⟩
  choose! f hf1 hf2 using hex
  have hnd : ¬ IsDominatingFamily (Set.range (fun A : F => f (A : Set ℕ))) := by
    intro hD
    have h1 := dominatingNumber_le_of_witness hD
    have h2 : #(Set.range (fun A : F => f (A : Set ℕ))) ≤ #F := Cardinal.mk_range_le
    exact absurd (h1.trans h2) (not_le.2 hF)
  have hh : ∃ h : ℕ → ℕ, ∀ A ∈ F, ∀ n0 : ℕ, ∃ k, n0 ≤ k ∧ f A k ≤ h k := by
    unfold IsDominatingFamily at hnd
    simp only [not_forall, not_exists, not_and] at hnd
    obtain ⟨h, hh⟩ := hnd
    refine ⟨h, fun A hA n0 => ?_⟩
    by_contra hcon
    refine hh (f A) ⟨⟨A, hA⟩, rfl⟩ ⟨n0, fun k hk => ?_⟩
    by_contra hlt
    exact hcon ⟨k, hk, not_lt.1 hlt⟩
  obtain ⟨h, hh⟩ := hh
  refine ⟨{x | ∃ n, x ∈ C n ∧ x < h n + 1}, fun m => ?_, fun A hA => ?_⟩
  · unfold AlmostSubset
    apply (Set.finite_Iio (∑ n ∈ Finset.range m, (h n + 1))).subset
    rintro x ⟨⟨n, hxn, hxlt⟩, hxC⟩
    show x < ∑ n ∈ Finset.range m, (h n + 1)
    have hnm : n < m := by
      by_contra hcon
      exact hxC (hdec m n (not_lt.1 hcon) hxn)
    calc x < h n + 1 := hxlt
      _ ≤ ∑ j ∈ Finset.range m, (h j + 1) :=
        Finset.single_le_sum (f := fun j => h j + 1) (fun _ _ => Nat.zero_le _)
          (Finset.mem_range.2 hnm)
  · refine Set.infinite_of_forall_exists_gt fun a => ?_
    obtain ⟨k, hk, hfk⟩ := hh A hA (a + 1)
    have hmem := hf1 A hA k
    have hk' := hf2 A hA k
    exact ⟨f A k, ⟨hmem.1, k, hmem.2, by omega⟩, by omega⟩

/-- For each bit pattern, a set almost contained in all cylinders and meeting every member of `famSet`. -/
private lemma exists_Y {I : Set (Set ℕ)} (hI : IsIndependentFamily I) (hinf : I.Infinite)
    {X : ℕ → Set ℕ} (hXinj : Function.Injective X) (hXI : ∀ n, X n ∈ I)
    (hd : #I < dominatingNumber) (g : ℕ → Bool) :
    ∃ Y : Set ℕ, (∀ n, AlmostSubset Y (Cset X g n)) ∧ ∀ A ∈ famSet I X, (A ∩ Y).Infinite :=
  claim_aux (card_famSet_lt hinf X hd) (fun _ _ h => Cset_anti X g h)
    (fun _ hA n => fam_inter_infinite hI hXinj hXI hA g n)

/-- Cylinders of two different patterns are disjoint from some level on. -/
private lemma Cset_disjoint {X : ℕ → Set ℕ} {g g' : ℕ → Bool} {k : ℕ} (hk : g k ≠ g' k) :
    Disjoint (Cset X g (k + 1)) (Cset X g' (k + 1)) := by
  have h1 : Cset X g (k + 1) ⊆ side (X k) (g k) := fun x hx =>
    Set.mem_iInter₂.1 hx k (Finset.mem_range.2 (Nat.lt_succ_self k))
  have h2 : Cset X g' (k + 1) ⊆ side (X k) (g' k) := fun x hx =>
    Set.mem_iInter₂.1 hx k (Finset.mem_range.2 (Nat.lt_succ_self k))
  have hdis : Disjoint (side (X k) (g k)) (side (X k) (g' k)) := by
    cases hb : g k <;> cases hc : g' k <;> simp_all [side, disjoint_compl_right, disjoint_compl_left]
  exact Disjoint.mono h1 h2 hdis

/-- Almost disjointness of the sets attached to distinct patterns. -/
private lemma Y_inter_finite {X : ℕ → Set ℕ} {Y : (ℕ → Bool) → Set ℕ}
    (hY1 : ∀ g n, AlmostSubset (Y g) (Cset X g n)) {g g' : ℕ → Bool} (hne : g ≠ g') :
    (Y g ∩ Y g').Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hne
  have hA : (Y g \ Cset X g (k + 1)).Finite := hY1 g (k + 1)
  have hB : (Y g' \ Cset X g' (k + 1)).Finite := hY1 g' (k + 1)
  have hD := Cset_disjoint (X := X) hk
  refine (hA.union hB).subset fun x hx => ?_
  by_cases hC : x ∈ Cset X g (k + 1)
  · by_cases hC' : x ∈ Cset X g' (k + 1)
    · exact absurd hC' (Set.disjoint_left.1 hD hC)
    · exact Or.inr ⟨hx.2, hC'⟩
  · exact Or.inl ⟨hx.1, hC⟩

/-- The pattern of a finite set and a bit: the indicator of the set, flipped by the bit. -/
private def pat (σ : Finset ℕ × Bool) : ℕ → Bool := fun k => xor (decide (k ∈ σ.1)) σ.2

private lemma pat_injective : Function.Injective pat := by
  classical
  rintro ⟨S, b⟩ ⟨T, c⟩ h
  obtain ⟨k0, hk0⟩ := Infinite.exists_notMem_finset (S ∪ T)
  have hS0 : k0 ∉ S := fun hh => hk0 (Finset.mem_union_left _ hh)
  have hT0 : k0 ∉ T := fun hh => hk0 (Finset.mem_union_right _ hh)
  have h0 := congrFun h k0
  simp only [pat, hS0, hT0, decide_false] at h0
  have hbc : b = c := by simpa using h0
  subst hbc
  have hST : S = T := by
    ext k
    have hk := congrFun h k
    simp only [pat] at hk
    have hbool : ∀ u v : Bool, Bool.xor u b = Bool.xor v b → u = v := by
      intro u v huv
      revert huv
      cases u <;> cases v <;> cases b <;> decide
    have hdec := hbool _ _ hk
    simpa using hdec
  rw [hST]

/-- The set attached to the pattern `σ`, with the sets of patterns earlier in the enumeration removed. -/
private def Yp (Y : (ℕ → Bool) → Set ℕ) (enc : Finset ℕ × Bool → ℕ) (σ : Finset ℕ × Bool) : Set ℕ :=
  Y (pat σ) \ ⋃ τ ∈ {τ : Finset ℕ × Bool | enc τ < enc σ}, Y (pat τ)

private lemma Yp_subset (Y : (ℕ → Bool) → Set ℕ) (enc : Finset ℕ × Bool → ℕ) (σ : Finset ℕ × Bool) :
    Yp Y enc σ ⊆ Y (pat σ) :=
  Set.sdiff_subset

private lemma Yp_not_mem {Y : (ℕ → Bool) → Set ℕ} {enc : Finset ℕ × Bool → ℕ} {σ τ : Finset ℕ × Bool}
    (h : enc τ < enc σ) {x : ℕ} (hx : x ∈ Yp Y enc σ) : x ∉ Y (pat τ) :=
  fun hxτ => hx.2 (Set.mem_iUnion₂.2 ⟨τ, h, hxτ⟩)

private lemma Yp_disjoint {Y : (ℕ → Bool) → Set ℕ} {enc : Finset ℕ × Bool → ℕ}
    (henc : Function.Injective enc) {σ τ : Finset ℕ × Bool} (hne : σ ≠ τ) :
    Disjoint (Yp Y enc σ) (Yp Y enc τ) := by
  rcases lt_or_gt_of_ne (fun h => hne (henc h)) with h | h
  · exact Set.disjoint_left.2 fun x hxσ hxτ => Yp_not_mem h hxτ (Yp_subset Y enc σ hxσ)
  · exact Set.disjoint_left.2 fun x hxσ hxτ => Yp_not_mem h hxσ (Yp_subset Y enc τ hxτ)

/-- Only finitely many earlier patterns, so the set attached to a pattern differs from its own set only by a finite
set. -/
private lemma Yp_fin {Y : (ℕ → Bool) → Set ℕ} {X : ℕ → Set ℕ}
    (hY1 : ∀ g n, AlmostSubset (Y g) (Cset X g n)) {enc : Finset ℕ × Bool → ℕ}
    (henc : Function.Injective enc) (σ : Finset ℕ × Bool) :
    (Y (pat σ) \ Yp Y enc σ).Finite := by
  have hS : {τ : Finset ℕ × Bool | enc τ < enc σ}.Finite :=
    (Set.finite_Iio (enc σ)).preimage henc.injOn
  have hsub : Y (pat σ) \ Yp Y enc σ ⊆
      ⋃ τ ∈ {τ : Finset ℕ × Bool | enc τ < enc σ}, (Y (pat σ) ∩ Y (pat τ)) := by
    intro x hx
    obtain ⟨hxY, hxn⟩ := hx
    have hxU : x ∈ ⋃ τ ∈ {τ : Finset ℕ × Bool | enc τ < enc σ}, Y (pat τ) := by
      by_contra hc
      exact hxn ⟨hxY, hc⟩
    obtain ⟨τ, hτ, hxτ⟩ := Set.mem_iUnion₂.1 hxU
    exact Set.mem_iUnion₂.2 ⟨τ, hτ, ⟨hxY, hxτ⟩⟩
  refine (hS.biUnion fun τ hτ => ?_).subset hsub
  have hne : pat σ ≠ pat τ := fun h => by
    have hστ := pat_injective h
    subst hστ
    exact lt_irrefl (enc σ) hτ
  exact Y_inter_finite hY1 hne

/-- The dominating inequality for a maximal independent family. A family of fewer than `𝔡` sets cannot be
maximal, because a set `Z` can be added: it splits every finite Boolean combination of the members. -/
private lemma dominating_le_of_maximal {I : Set (Set ℕ)} (hI : IsMaximalIndependentFamily I) :
    dominatingNumber ≤ #I := by
  classical
  by_contra hlt
  have hd : #I < dominatingNumber := not_le.1 hlt
  have hinf := maximal_infinite hI
  have hind : IsIndependentFamily I := hI.1
  -- a sequence of distinct members of `I`
  let e : ℕ ↪ I := Set.Infinite.natEmbedding I hinf
  let X : ℕ → Set ℕ := fun n => (e n : Set ℕ)
  have hXinj : Function.Injective X := fun a b h => e.injective (Subtype.ext h)
  have hXI : ∀ n, X n ∈ I := fun n => (e n).2
  choose Y hY using fun g : ℕ → Bool => exists_Y hind hinf hXinj hXI hd g
  have hY1 : ∀ g n, AlmostSubset (Y g) (Cset X g n) := fun g => (hY g).1
  have hY2 : ∀ g A, A ∈ famSet I X → (A ∩ Y g).Infinite := fun g => (hY g).2
  obtain ⟨enc, henc⟩ := Countable.exists_injective_nat (Finset ℕ × Bool)
  set Z : Set ℕ := ⋃ S : Finset ℕ, Yp Y enc (S, false) with hZ
  have hZsub : ∀ S' : Finset ℕ, Yp Y enc (S', false) ⊆ Z := fun S' =>
    Set.subset_iUnion (fun S : Finset ℕ => Yp Y enc (S, false)) S'
  -- the key claim: the set `Z` meets and misses every finite Boolean combination of `I` infinitely
  have hW : ∀ I₁ J₁ : Finset (Set ℕ), (I₁ : Set (Set ℕ)) ⊆ I → (J₁ : Set (Set ℕ)) ⊆ I →
      Disjoint I₁ J₁ → (indSet I₁ J₁ ∩ Z).Infinite ∧ (indSet I₁ J₁ \ Z).Infinite := by
    intro I₁ J₁ h1 h2 hdis
    have hfinS : (X ⁻¹' ((I₁ ∪ J₁ : Finset (Set ℕ)) : Set (Set ℕ))).Finite :=
      (Finset.finite_toSet (I₁ ∪ J₁)).preimage hXinj.injOn
    obtain ⟨B, hB⟩ := hfinS.bddAbove
    have hM : ∀ k, (X k ∈ I₁ ∨ X k ∈ J₁) → k < B + 1 := by
      intro k hk
      have hkmem : k ∈ X ⁻¹' ((I₁ ∪ J₁ : Finset (Set ℕ)) : Set (Set ℕ)) := by
        show X k ∈ ((I₁ ∪ J₁ : Finset (Set ℕ)) : Set (Set ℕ))
        rw [Finset.mem_coe]
        rcases hk with hk | hk
        · exact Finset.mem_union_left _ hk
        · exact Finset.mem_union_right _ hk
      have := hB hkmem
      omega
    -- the members of `I₁` and `J₁` outside the range of `X`
    have hI1' : ((I₁.filter (fun y => y ∉ Set.range X) : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I \ Set.range X := by
      intro y hy
      obtain ⟨hy1, hyr⟩ := Finset.mem_filter.1 (Finset.mem_coe.1 hy)
      exact ⟨h1 (Finset.mem_coe.2 hy1), hyr⟩
    have hJ1' : ((J₁.filter (fun y => y ∉ Set.range X) : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I \ Set.range X := by
      intro y hy
      obtain ⟨hy1, hyr⟩ := Finset.mem_filter.1 (Finset.mem_coe.1 hy)
      exact ⟨h2 (Finset.mem_coe.2 hy1), hyr⟩
    have hA : indSet (I₁.filter (fun y => y ∉ Set.range X)) (J₁.filter (fun y => y ∉ Set.range X)) ∈
        famSet I X :=
      ⟨_, _, hI1', hJ1', Finset.disjoint_of_subset_left (Finset.filter_subset _ _)
        (Finset.disjoint_of_subset_right (Finset.filter_subset _ _) hdis), rfl⟩
    -- the pattern that agrees with the membership of the cylinder's indices in `J₁`
    set S : Bool → Finset ℕ := fun b =>
      (Finset.range (B + 1)).filter (fun k => Bool.xor (decide (X k ∈ J₁)) b = true) with hS
    have hgpat : ∀ b : Bool, ∀ k < B + 1, (pat (S b, b) k = true ↔ X k ∈ J₁) := by
      intro b k hk
      by_cases hJ : X k ∈ J₁
      · cases b <;> simp [pat, hS, hk, hJ]
      · cases b <;> simp [pat, hS, hk, hJ]
    -- the cylinder together with the atom sets is inside the combination
    have hAC : ∀ b : Bool, indSet (I₁.filter (fun y => y ∉ Set.range X))
        (J₁.filter (fun y => y ∉ Set.range X)) ∩ Cset X (pat (S b, b)) (B + 1) ⊆ indSet I₁ J₁ := by
      intro b z hz
      obtain ⟨hzA, hzC⟩ := hz
      have hzA' := mem_indSet.1 hzA
      refine mem_indSet_of_Cset hdis hM (hgpat b) (fun y hy hyr => hzA'.1 y ?_)
        (fun y hy hyr => hzA'.2 y ?_) hzC
      · exact Finset.mem_filter.2 ⟨hy, hyr⟩
      · exact Finset.mem_filter.2 ⟨hy, hyr⟩
    -- an infinite set of the cylinder meeting the pattern's set
    have hL : ∀ b : Bool, (indSet I₁ J₁ ∩ Yp Y enc (S b, b)).Infinite := by
      intro b
      have h1' : (indSet (I₁.filter (fun y => y ∉ Set.range X))
          (J₁.filter (fun y => y ∉ Set.range X)) ∩ Y (pat (S b, b))).Infinite :=
        hY2 _ _ hA
      have h2' : (Y (pat (S b, b)) \ Cset X (pat (S b, b)) (B + 1)).Finite := hY1 _ _
      have h3' := h1'.sdiff h2'
      have h4' := h3'.sdiff (Yp_fin hY1 henc (S b, b))
      refine Set.Infinite.mono ?_ h4'
      intro z hz
      obtain ⟨⟨⟨hzA, hzY⟩, hzn1⟩, hzn2⟩ := hz
      have hzC : z ∈ Cset X (pat (S b, b)) (B + 1) := by
        by_contra hc
        exact hzn1 ⟨hzY, hc⟩
      have hzYp : z ∈ Yp Y enc (S b, b) := by
        by_contra hc
        exact hzn2 ⟨hzY, hc⟩
      exact ⟨hAC b ⟨hzA, hzC⟩, hzYp⟩
    have hpos : (indSet I₁ J₁ ∩ Z).Infinite :=
      Set.Infinite.mono (Set.inter_subset_inter_right _ (hZsub (S false))) (hL false)
    have hneg : (indSet I₁ J₁ \ Z).Infinite := by
      refine Set.Infinite.mono ?_ (hL true)
      intro z hz
      refine ⟨hz.1, fun hzZ => ?_⟩
      obtain ⟨S', hS'⟩ := Set.mem_iUnion.1 hzZ
      have hne : (S true, true) ≠ (S', false) := fun h => by
        have := congrArg Prod.snd h
        simp at this
      exact Set.disjoint_left.1 (Yp_disjoint henc hne) hz.2 hS'
    exact ⟨hpos, hneg⟩
  have hZinf : Z.Infinite :=
    Set.Infinite.mono Set.inter_subset_right
      (hW ∅ ∅ (by simp) (by simp) (Finset.disjoint_empty_left _)).1
  -- the extended family is independent
  have hind2 : IsIndependentFamily (insert Z I) := by
    refine ⟨fun z hz => ?_, fun I₀ J₀ h1 h2 hd => ?_⟩
    · rcases Set.mem_insert_iff.1 hz with rfl | hz
      · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hZinf⟩
      · exact hind.1 hz
    · by_cases hZI₀ : Z ∈ I₀
      · have hZJ₀ : Z ∉ J₀ := fun h => Finset.disjoint_left.1 hd hZI₀ h
        have hE : ∀ y ∈ I₀.erase Z, y ∈ I := by
          intro y hy
          obtain ⟨hyZ, hyI₀⟩ := Finset.mem_erase.1 hy
          rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hyI₀)) with h | h
          · exact absurd h hyZ
          · exact h
        have hJ : ∀ y ∈ J₀, y ∈ I := by
          intro y hy
          rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
          · exact absurd (h ▸ hy) hZJ₀
          · exact h
        have hWz := hW (I₀.erase Z) J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
          (fun y hy => hJ y (Finset.mem_coe.1 hy))
          (Finset.disjoint_of_subset_left (Finset.erase_subset _ _) hd)
        refine Set.Infinite.mono ?_ hWz.1
        intro z hz
        obtain ⟨hzW, hzZ⟩ := hz
        have hzW' := mem_indSet.1 hzW
        apply mem_indSet.2
        refine ⟨fun y hy => ?_, fun y hy => hzW'.2 y hy⟩
        by_cases hyZ : y = Z
        · subst hyZ
          exact hzZ
        · exact hzW'.1 y (Finset.mem_erase.2 ⟨hyZ, hy⟩)
      · by_cases hZJ₀ : Z ∈ J₀
        · have hE : ∀ y ∈ I₀, y ∈ I := by
            intro y hy
            rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hy)) with h | h
            · exact absurd (h ▸ hy) hZI₀
            · exact h
          have hJE : ∀ y ∈ J₀.erase Z, y ∈ I := by
            intro y hy
            obtain ⟨hyZ, hyJ₀⟩ := Finset.mem_erase.1 hy
            rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hyJ₀)) with h | h
            · exact absurd h hyZ
            · exact h
          have hWz := hW I₀ (J₀.erase Z) (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJE y (Finset.mem_coe.1 hy))
            (Finset.disjoint_of_subset_right (Finset.erase_subset _ _) hd)
          refine Set.Infinite.mono ?_ hWz.2
          intro z hz
          obtain ⟨hzW, hzZ⟩ := hz
          have hzW' := mem_indSet.1 hzW
          apply mem_indSet.2
          refine ⟨fun y hy => hzW'.1 y hy, fun y hy hzy => ?_⟩
          by_cases hyZ : y = Z
          · subst hyZ
            exact hzZ hzy
          · exact hzW'.2 y (Finset.mem_erase.2 ⟨hyZ, hy⟩) hzy
        · have hE : ∀ y ∈ I₀, y ∈ I := by
            intro y hy
            rcases Set.mem_insert_iff.1 (h1 (Finset.mem_coe.2 hy)) with h | h
            · exact absurd (h ▸ hy) hZI₀
            · exact h
          have hJE : ∀ y ∈ J₀, y ∈ I := by
            intro y hy
            rcases Set.mem_insert_iff.1 (h2 (Finset.mem_coe.2 hy)) with h | h
            · exact absurd (h ▸ hy) hZJ₀
            · exact h
          exact hind.2 I₀ J₀ (fun y hy => hE y (Finset.mem_coe.1 hy))
            (fun y hy => hJE y (Finset.mem_coe.1 hy)) hd
  -- maximality forces `Z ∈ I`, which the claim above forbids
  have heq := hI.2 (insert Z I) hind2 (Set.subset_insert Z I)
  have hZI : Z ∈ I := by
    rw [← heq]
    exact Set.mem_insert Z I
  have hsing : (({Z} : Finset (Set ℕ)) : Set (Set ℕ)) ⊆ I := by
    simpa using hZI
  obtain ⟨w, hw1, hw2⟩ := (hW {Z} ∅ hsing (by simp) (Finset.disjoint_empty_right _)).2.nonempty
  exact hw2 ((mem_indSet.1 hw1).1 Z (Finset.mem_singleton_self Z))

/-- Halbeisen 9.10. The larger of the reaping number `𝔯` and the dominating number `𝔡` is at most the
independence number `𝔦`. -/
theorem max_reapingNumber_dominatingNumber_le_independenceNumber :
    max reapingNumber dominatingNumber ≤ independenceNumber := by
  obtain ⟨J, hJ, hJeq⟩ := exists_maximal_card_eq_independenceNumber
  rw [← hJeq]
  exact max_le (reaping_le_of_maximal hJ) (dominating_le_of_maximal hJ)

/-- Halbeisen 9.10 (first inequality of the proof). The reaping number `𝔯` is at most the independence number
`𝔦`. -/
theorem reapingNumber_le_independenceNumber : reapingNumber ≤ independenceNumber := by
  obtain ⟨J, hJ, hJeq⟩ := exists_maximal_card_eq_independenceNumber
  rw [← hJeq]
  exact reaping_le_of_maximal hJ

/-- Halbeisen 9.10 (second inequality of the proof). The dominating number `𝔡` is at most the independence
number `𝔦`. -/
theorem dominatingNumber_le_independenceNumber : dominatingNumber ≤ independenceNumber := by
  obtain ⟨J, hJ, hJeq⟩ := exists_maximal_card_eq_independenceNumber
  rw [← hJeq]
  exact dominating_le_of_maximal hJ

end Halbeisen
