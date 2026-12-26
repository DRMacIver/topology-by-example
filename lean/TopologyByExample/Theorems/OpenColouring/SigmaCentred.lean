/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
public import TopologyByExample.Theorems.OpenColouring.Monotone
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# Every NSV tower is `σ`-centred under the open colouring axiom or under Martin's axiom

Let `A` be an increasing `ω₁`-tower and `C` a club. Finitely many conditions of the poset
`P(A, C)` of Nyikos, Soukup and Veličković have a common upper bound as soon as they are pairwise
compatible, and compatibility of `p` and `q` depends only on the pairs of sets of integers
determined by `p` and `q`. So the Open Colouring Axiom for sets of reals of size `ℵ₁`, applied to
the open relation of incompatibility on these pairs, makes `P(A, C)` `σ`-centred if it is ccc.

Under `MA(ℵ₁)` every ccc poset of size at most `ℵ₁` is `σ`-centred: force with the finite sets of
pairs `(p, n)` in which the conditions with the same `n` have a common upper bound.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample

namespace SetTheory

variable {P : Type} [Preorder P]

/-- Finite sets of conditions with integer labels, such that conditions with one label have a
common upper bound. -/
private def Labelling (P : Type) [Preorder P] : Type :=
  {s : Set (P × ℕ) // s.Finite ∧ ∀ n, ∃ r, ∀ p, (p, n) ∈ s → p ≤ r}

private instance : Preorder (Labelling P) := Preorder.lift Subtype.val

private instance [Nonempty P] : Nonempty (Labelling P) :=
  ⟨⟨∅, finite_empty, fun _ ↦ ⟨Classical.arbitrary P, by simp⟩⟩⟩

/-- Of uncountably many labellings, two are compatible if one can extract uncountable centred
families in `P`. -/
private theorem ccc_labelling [Nonempty P] (h : ∀ s : OmegaOne → P, ∃ F : Set OmegaOne,
    ¬F.Countable ∧ ∀ t : Finset OmegaOne, (t : Set OmegaOne) ⊆ F → ∃ p, ∀ α ∈ t, s α ≤ p) :
    CCC (Labelling P) := by
  classical
  intro S hS
  by_contra hSc
  have hb (s : Labelling P) : ∃ N, ∀ p n, (p, n) ∈ s.val → n < N := by
    obtain ⟨N, hN⟩ := (s.property.1.image Prod.snd).bddAbove
    exact ⟨N + 1, fun p n hp ↦ Nat.lt_succ_of_le (hN ⟨_, hp, rfl⟩)⟩
  choose N hN using hb
  obtain ⟨M, hM⟩ : ∃ M, ¬(S ∩ {s | N s = M}).Countable := by
    by_contra! hc
    refine hSc ((countable_iUnion hc).mono fun s hs ↦ ?_)
    exact mem_iUnion.mpr ⟨N s, hs, rfl⟩
  have hcard : #OmegaOne ≤ #(S ∩ {s | N s = M} : Set _) := by
    rw [OrdinalCardinalities.omegaOne, aleph_one_le_iff]
    exact not_le.mp fun hc ↦ hM (le_aleph0_iff_set_countable.mp hc)
  obtain ⟨f⟩ := hcard
  choose r hr using fun (s : Labelling P) ↦ s.property.2
  -- Extract uncountable centred families for the labels one at a time.
  have key (m : ℕ) : ∃ F : Set OmegaOne, ¬F.Countable ∧ ∀ n < m, ∀ α ∈ F, ∀ β ∈ F,
      ∃ q, r (f α).val n ≤ q ∧ r (f β).val n ≤ q := by
    induction m with
    | zero => exact ⟨univ, not_countable_univ, by simp⟩
    | succ m ih =>
      obtain ⟨F, hF, hFm⟩ := ih
      obtain ⟨e⟩ : Nonempty (OmegaOne ↪ F) := by
        rw [← Cardinal.le_def, OrdinalCardinalities.omegaOne, aleph_one_le_iff]
        exact not_le.mp fun hc ↦ hF (le_aleph0_iff_set_countable.mp hc)
      obtain ⟨G, hG, hGc⟩ := h fun α ↦ r (f (e α).val).val m
      refine ⟨(fun α ↦ (e α).val) '' G, fun hc ↦ hG ?_, ?_⟩
      · exact countable_of_injective_of_countable_image
          (Subtype.val_injective.comp e.injective).injOn hc
      · rintro n hn _ ⟨α, hα, rfl⟩ _ ⟨β, hβ, rfl⟩
        rcases (Nat.lt_succ_iff_lt_or_eq.mp hn) with hn | rfl
        · exact hFm n hn _ (e α).property _ (e β).property
        · obtain ⟨q, hq⟩ := hGc {α, β} (by simp [insert_subset_iff, hα, hβ])
          exact ⟨q, hq α (by simp), hq β (by simp)⟩
  obtain ⟨F, hF, hFM⟩ := key M
  obtain ⟨α, hα, β, hβ, hne⟩ : F.Nontrivial := by
    by_contra hn
    exact hF (not_nontrivial_iff.mp hn).countable
  refine hS _ (f α).property.1 _ (f β).property.1
    (fun he ↦ hne (f.injective (Subtype.ext he))) ?_
  refine ⟨⟨(f α).val.val ∪ (f β).val.val, (f α).val.property.1.union (f β).val.property.1,
    fun n ↦ ?_⟩, subset_union_left, subset_union_right⟩
  by_cases hn : n < M
  · obtain ⟨q, hq, hq'⟩ := hFM n hn α hα β hβ
    exact ⟨q, fun p hp ↦ hp.elim (fun hp ↦ (hr _ n p hp).trans hq)
      fun hp ↦ (hr _ n p hp).trans hq'⟩
  · refine ⟨Classical.arbitrary P, fun p hp ↦ (hn ?_).elim⟩
    rcases hp with hp | hp
    · exact (hN _ p n hp).trans_eq (f α).property.2
    · exact (hN _ p n hp).trans_eq (f β).property.2

/-- Under `MA(ℵ₁)` every ccc poset with at most `ℵ₁` elements is `σ`-centred. -/
theorem isSigmaCentred_of_martinsAxiom (hMA : MartinsAxiomKappa ℵ₁) (hP : CCC P)
    (hcard : #P ≤ ℵ₁) : IsSigmaCentred P := by
  classical
  rcases isEmpty_or_nonempty P with hne | hne
  · exact ⟨∅, countable_empty, by simp, eq_univ_of_forall fun p ↦ (hne.false p).elim⟩
  let D (p : P) : Set (Labelling P) := {s | ∃ n, (p, n) ∈ s.val}
  obtain ⟨G, ⟨hGne, hGd, -⟩, hG⟩ := hMA (Labelling P)
    (ccc_labelling (exists_uncountable_centred_of_martinsAxiom hMA hP)) (range D) (by
      rintro _ ⟨p, rfl⟩
      refine ⟨fun s t hst ⟨n, hn⟩ ↦ ⟨n, hst hn⟩, fun s ↦ ?_⟩
      obtain ⟨N, hN⟩ := (s.property.1.image Prod.snd).bddAbove
      refine ⟨⟨insert (p, N + 1) s.val, s.property.1.insert _, fun n ↦ ?_⟩, ⟨N + 1, by simp⟩,
        subset_insert _ _⟩
      by_cases hn : n = N + 1
      · refine ⟨p, fun q hq ↦ ?_⟩
        rcases hq with hq | hq
        · exact (congrArg Prod.fst hq).le
        · exact absurd (hN ⟨_, hq, rfl⟩) (by simp [hn])
      · obtain ⟨r, hr⟩ := s.property.2 n
        exact ⟨r, fun q hq ↦ hr q (hq.resolve_left fun he ↦ hn (congrArg Prod.snd he))⟩)
    (mk_range_le.trans hcard)
  refine ⟨range fun n ↦ {p | ∃ s ∈ G, (p, n) ∈ s.val}, countable_range _, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩ F hF
    have hex : ∃ s ∈ G, ∀ p ∈ F, (p, n) ∈ s.val := by
      induction F using Finset.induction_on with
      | empty => exact hGne.imp fun s hs ↦ ⟨hs, by simp⟩
      | insert p F _ ih =>
        obtain ⟨s, hs, hsF⟩ := ih fun q hq ↦ hF (Finset.mem_insert_of_mem hq)
        obtain ⟨t, ht, hpt⟩ := hF (Finset.mem_insert_self p F)
        obtain ⟨u, hu, hsu, htu⟩ := hGd s hs t ht
        refine ⟨u, hu, fun q hq ↦ ?_⟩
        rcases Finset.mem_insert.mp hq with rfl | hq
        · exact htu hpt
        · exact hsu (hsF q hq)
    obtain ⟨s, -, hs⟩ := hex
    obtain ⟨r, hr⟩ := s.property.2 n
    exact ⟨r, fun p hp ↦ hr p (hs p hp)⟩
  · refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨s, hs, n, hn⟩ := hG _ (mem_range_self p)
    exact mem_sUnion.mpr ⟨_, ⟨n, rfl⟩, s, hs, hn⟩

end SetTheory

namespace NSVTowers

open OrdinalCombinatorics

variable {A : OmegaOne → Set ℕ} {C : Set OmegaOne}

/-- The set of integers determined by a finite set of triples. -/
@[expose] def nsvUnion (A : OmegaOne → Set ℕ) (s : Finset (nsvTriples C)) : Set ℕ :=
  ⋃ t ∈ s, nsvBasicSet A t.val.1 t.val.2.1 t.val.2.2

/-- The defining property of a condition, in terms of the two sets of integers. -/
theorem disjoint_nsvUnion_iff {s t : Finset (nsvTriples C)} :
    Disjoint (nsvUnion A s) (nsvUnion A t) ↔ ∀ t₀ ∈ s, ∀ t₁ ∈ t,
      Disjoint (nsvBasicSet A t₀.val.1 t₀.val.2.1 t₀.val.2.2)
        (nsvBasicSet A t₁.val.1 t₁.val.2.1 t₁.val.2.2) := by
  simp only [nsvUnion, disjoint_iUnion_left, disjoint_iUnion_right]
  exact ⟨fun h t₀ h₀ t₁ h₁ ↦ h t₁ h₁ t₀ h₀, fun h t₁ h₁ t₀ h₀ ↦ h t₀ h₀ t₁ h₁⟩

/-- The set of integers determined by a larger set of triples is larger. -/
theorem nsvUnion_mono {s t : Finset (nsvTriples C)} (h : s ⊆ t) : nsvUnion A s ⊆ nsvUnion A t :=
  biUnion_subset_biUnion_left h

/-- Finitely many conditions have a common upper bound if the first set of each is disjoint from
the second set of each. -/
theorem exists_upper_bound_of_disjoint_nsvUnion (F : Finset (nsvPoset A C))
    (h : ∀ p ∈ F, ∀ q ∈ F, Disjoint (nsvUnion A p.val.1) (nsvUnion A q.val.2)) :
    ∃ r : nsvPoset A C, ∀ p ∈ F, p ≤ r := by
  classical
  refine ⟨⟨(F.biUnion fun p ↦ p.val.1, F.biUnion fun p ↦ p.val.2), fun t₀ ht₀ t₁ ht₁ ↦ ?_⟩,
    fun p hp ↦ ⟨Finset.subset_biUnion_of_mem (fun p : nsvPoset A C ↦ p.val.1) hp,
      Finset.subset_biUnion_of_mem (fun p : nsvPoset A C ↦ p.val.2) hp⟩⟩
  obtain ⟨p, hp, hpt⟩ := Finset.mem_biUnion.mp ht₀
  obtain ⟨q, hq, hqt⟩ := Finset.mem_biUnion.mp ht₁
  exact disjoint_nsvUnion_iff.mp (h p hp q hq) t₀ hpt t₁ hqt

/-- Two conditions are compatible if and only if the first set of each is disjoint from the second
set of the other. -/
theorem compatible_nsvPoset_iff {p q : nsvPoset A C} : SetTheory.Compatible p q ↔
    Disjoint (nsvUnion A p.val.1) (nsvUnion A q.val.2) ∧
      Disjoint (nsvUnion A q.val.1) (nsvUnion A p.val.2) := by
  classical
  constructor
  · rintro ⟨r, hp, hq⟩
    have hr := disjoint_nsvUnion_iff.mpr r.property
    exact ⟨hr.mono (nsvUnion_mono hp.1) (nsvUnion_mono hq.2),
      hr.mono (nsvUnion_mono hq.1) (nsvUnion_mono hp.2)⟩
  · rintro ⟨h₁, h₂⟩
    obtain ⟨r, hr⟩ := exists_upper_bound_of_disjoint_nsvUnion {p, q} (by
      have hp := disjoint_nsvUnion_iff.mpr p.property
      have hq := disjoint_nsvUnion_iff.mpr q.property
      simp [h₁, h₂, hp, hq])
    exact ⟨r, hr p (by simp), hr q (by simp)⟩

/-- The poset has at most `ℵ₁` conditions. -/
theorem mk_nsvPoset_le : #(nsvPoset A C) ≤ ℵ₁ := by
  have ht : #(nsvTriples C) ≤ ℵ₁ := by
    refine (mk_subtype_le _).trans ?_
    simp only [mk_prod, lift_id, OrdinalCardinalities.omegaOne, mk_eq_aleph0]
    rw [mul_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero,
      mul_eq_self (aleph0_le_aleph 1)]
  have hf : #(Finset (nsvTriples C)) ≤ ℵ₁ := by
    classical
    exact (mk_le_of_surjective List.toFinset_surjective).trans <|
      (mk_list_le_max _).trans (max_le (aleph0_le_aleph 1) ht)
  refine (mk_subtype_le _).trans ?_
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' hf hf).trans (mul_eq_self (aleph0_le_aleph 1)).le

/-- Under the open colouring axiom at `ℵ₁`, the poset `P(A, C)` is `σ`-centred if it is ccc. -/
theorem isSigmaCentred_nsvPoset_of_ocaAleph1 (h : SetTheory.OCAAleph1)
    (hc : SetTheory.CCC (nsvPoset A C)) : SetTheory.IsSigmaCentred (nsvPoset A C) := by
  classical
  let code (p : nsvPoset A C) : ℕ → Bool × Bool := fun n ↦
    (decide (n ∈ nsvUnion A p.val.1), decide (n ∈ nsvUnion A p.val.2))
  let U : Set ((ℕ → Bool × Bool) × (ℕ → Bool × Bool)) :=
    {x | ∃ n, (x.1 n).1 = true ∧ (x.2 n).2 = true}
  have hU : IsOpen U := by
    simp only [U, ofPred_exists]
    refine isOpen_iUnion fun n ↦ IsOpen.and ?_ ?_
    · exact (isOpen_discrete {true}).preimage
        (f := fun x : (ℕ → Bool × Bool) × (ℕ → Bool × Bool) ↦ (x.1 n).1) (by fun_prop)
    · exact (isOpen_discrete {true}).preimage
        (f := fun x : (ℕ → Bool × Bool) × (ℕ → Bool × Bool) ↦ (x.2 n).2) (by fun_prop)
  have hcode (p q : nsvPoset A C) :
      (code p, code q) ∈ U ↔ ¬Disjoint (nsvUnion A p.val.1) (nsvUnion A q.val.2) := by
    simp [U, code, not_disjoint_iff]
  rcases h.exists_homogeneous (X := range code) (mk_range_le.trans mk_nsvPoset_le)
      (hU.union (hU.preimage continuous_swap)) (fun _ _ ↦ Or.symm) with
    ⟨H, hHr, hH, hhom⟩ | ⟨D, hcov, hhom⟩
  · choose g hg using fun x : H ↦ hHr x.property
    refine (hH ?_).elim
    have hac : SetTheory.IsForcingAntichain (range g) := by
      rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne hcomp
      rw [compatible_nsvPoset_iff] at hcomp
      have hxy : x.val ≠ y.val := fun he ↦ hne (congrArg g (Subtype.ext he))
      rcases hhom x x.property y y.property hxy with hu | hu
      · rw [← hg x, ← hg y, hcode] at hu
        exact hu hcomp.1
      · rw [mem_preimage, Prod.swap_prod_mk, ← hg x, ← hg y, hcode] at hu
        exact hu hcomp.2
    refine ((hc _ hac).image code).mono fun x hx ↦ ?_
    exact ⟨g ⟨x, hx⟩, mem_range_self _, hg _⟩
  · refine ⟨range fun n ↦ code ⁻¹' D n, countable_range _, ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩ F hF
      refine exists_upper_bound_of_disjoint_nsvUnion F fun p hp q hq ↦ ?_
      by_contra hd
      by_cases hpq : code p = code q
      · have hd' := (hcode p q).mpr hd
        rw [← hpq] at hd'
        exact (hcode p p).mp hd' (disjoint_nsvUnion_iff.mpr p.property)
      · exact hhom n _ (hF hp) _ (hF hq) hpq (Or.inl ((hcode p q).mpr hd))
    · refine eq_univ_of_forall fun p ↦ ?_
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov (mem_range_self p))
      exact mem_sUnion.mpr ⟨_, ⟨n, rfl⟩, hn⟩

/-- Under the open colouring axiom at `ℵ₁` every NSV tower is `σ`-centred. -/
theorem existsSigmaCentredNSVTower_iff_of_ocaAleph1 (h : SetTheory.OCAAleph1) :
    ExistsSigmaCentredNSVTower ↔ ExistsNSVTower :=
  ⟨existsNSVTower_of_existsSigmaCentredNSVTower, fun ⟨A, hA, hc⟩ ↦
    ⟨A, hA, fun C hC ↦ isSigmaCentred_nsvPoset_of_ocaAleph1 h (hc C hC)⟩⟩

/-- Under `MA(ℵ₁)` every NSV tower is `σ`-centred. -/
theorem existsSigmaCentredNSVTower_iff_of_martinsAxiom (h : SetTheory.MartinsAxiomKappa ℵ₁) :
    ExistsSigmaCentredNSVTower ↔ ExistsNSVTower :=
  ⟨existsNSVTower_of_existsSigmaCentredNSVTower, fun ⟨A, hA, hc⟩ ↦
    ⟨A, hA, fun C hC ↦ SetTheory.isSigmaCentred_of_martinsAxiom h (hc C hC) mk_nsvPoset_le⟩⟩

end NSVTowers

end TopologyByExample
