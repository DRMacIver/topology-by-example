/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch09.I9_0
import Halbeisen.Ch09.I9_1
import Halbeisen.Ch09.I9_3
import Halbeisen.Ch09.I9_4
import Halbeisen.Ch09.I9_6
import Halbeisen.Ch09.I9_7
import Halbeisen.Ch09.I9_11
import Halbeisen.Ch09.I9_15
import Halbeisen.Ch09.I9_12
import Halbeisen.Ch09.I9_10
import Halbeisen.Ch09.I9_18

/-!
# Halbeisen 9.S.summary_relations_diagram: the relations between the thirteen cardinals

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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


/-- Halbeisen 9.S.summary_relations_diagram. The reaping number is at most the independence number. -/
theorem summary_reaping_le_independence :
    reapingNumber ≤ independenceNumber := by
  obtain ⟨J, hJ, hJeq⟩ := exists_maximal_card_eq_independenceNumber
  rw [← hJeq]
  exact reaping_le_of_maximal hJ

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
