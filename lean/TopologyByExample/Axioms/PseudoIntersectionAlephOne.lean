/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Pseudo-intersections of families of size `ℵ₁` under `MA(ℵ₁)`

A family of subsets of `ℕ` with the strong finite intersection property (every finite
subfamily has infinite intersection) has an infinite pseudo-intersection as soon as Martin's
axiom for `σ`-centred posets holds at an infinite cardinal bounding the size of the family. The
forcing is the usual one: a condition is a finite set of natural numbers together with a finite
subfamily, and a stronger condition may add only numbers that lie in every member of the
subfamily.

In terms of the pseudo-intersection number `𝔭`, this says that `MA(ℵ₁)` gives `ℵ₁ < 𝔭`: every
family of at most `ℵ₁` sets with the strong finite intersection property has an infinite
pseudo-intersection (Booth's lemma for families of size `ℵ₁`).

## Main results

* `TopologyByExample.CardinalCharacteristics.hasPseudoIntersection_of_maSigmaCentred`:
  `MA_κ(σ-centred)`, for infinite `κ`, gives pseudo-intersections of families of size `≤ κ`.
* `TopologyByExample.CardinalCharacteristics.hasPseudoIntersection_of_maAlephOne`: the case
  `κ = ℵ₁`, from `MA(ℵ₁)`.
* `TopologyByExample.CardinalCharacteristics.aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne`:
  `MA(ℵ₁)` implies `ℵ₁ < 𝔭`.
* `TopologyByExample.CardinalCharacteristics.hasPseudoIntersection_of_mk_lt`: below `𝔭`, every
  family with the strong finite intersection property has an infinite pseudo-intersection.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.CardinalCharacteristics

open TopologyByExample.SetTheory

/-- Conditions of the forcing adding a pseudo-intersection of `F`: a finite set of natural
numbers and a finite subfamily of `F`. -/
private structure PseudoCond (F : Set (Set ℕ)) where
  s : Finset ℕ
  E : Finset ↥F

/-- A condition `q` extends `p` when it adds only numbers lying in every set of `p`'s
subfamily. -/
private instance instPreorderPseudoCond (F : Set (Set ℕ)) : Preorder (PseudoCond F) where
  le p q := p.s ⊆ q.s ∧ p.E ⊆ q.E ∧ ∀ n ∈ q.s, n ∉ p.s → ∀ x ∈ p.E, n ∈ (x : Set ℕ)
  le_refl _ := ⟨subset_rfl, subset_rfl, fun _ hn hn' ↦ absurd hn hn'⟩
  le_trans _ q _ h1 h2 :=
    ⟨h1.1.trans h2.1, h1.2.1.trans h2.2.1, fun n hn hnp x hx ↦ by
      by_cases hnq : n ∈ q.s
      · exact h1.2.2 n hnq hnp x hx
      · exact h2.2.2 n hn hnq x (h1.2.1 hx)⟩

private instance instNonemptyPseudoCond (F : Set (Set ℕ)) : Nonempty (PseudoCond F) :=
  ⟨⟨∅, ∅⟩⟩

/-- The dense set of conditions mentioning `x` and having more than `n` numbers. -/
private def pseudoDense (F : Set (Set ℕ)) (x : ↥F) (n : ℕ) : Set (PseudoCond F) :=
  {p | x ∈ p.E ∧ n < p.s.card}

/-- The forcing is `σ`-centred: conditions with the same finite set are compatible. -/
private lemma pseudoCond_sigmaCentred (F : Set (Set ℕ)) : IsSigmaCentred (PseudoCond F) := by
  classical
  refine ⟨range (fun s : Finset ℕ ↦ {p : PseudoCond F | p.s = s}), countable_range _, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩ G hG
    have hqs : ∀ q ∈ G, q.s = s := fun q hq ↦ hG (Finset.mem_coe.2 hq)
    refine ⟨⟨s, G.biUnion (fun q ↦ q.E)⟩, fun q hq ↦ ⟨?_, Finset.subset_biUnion_of_mem _ hq, ?_⟩⟩
    · exact (hqs q hq).subset
    · intro m hm hmq _ _; exact (hmq (by rw [hqs q hq]; exact hm)).elim
  · exact eq_univ_of_forall fun p ↦ mem_sUnion.2 ⟨{q : PseudoCond F | q.s = p.s}, ⟨p.s, rfl⟩, rfl⟩

/-- **`MA_κ(σ-centred)` gives pseudo-intersections.** For an infinite cardinal `κ`, if Martin's
axiom for `σ`-centred posets holds at `κ`, then every family of at most `κ` subsets of `ℕ` with
the strong finite intersection property has an infinite pseudo-intersection. -/
theorem hasPseudoIntersection_of_maSigmaCentred {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    (hMA : MartinsAxiomSigmaCentred κ) {F : Set (Set ℕ)} (hs : HasSFIP F) (hF : #F ≤ κ) :
    HasPseudoIntersection F := by
  classical
  rcases F.eq_empty_or_nonempty with rfl | ⟨x0, hx0⟩
  · exact ⟨univ, infinite_univ, by simp⟩
  let D : Set (Set (PseudoCond F)) := range (fun xn : ↥F × ℕ ↦ pseudoDense F xn.1 xn.2)
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro _ ⟨⟨x, n⟩, rfl⟩
    refine ⟨fun p q hpq hp ↦ ⟨hpq.2.1 hp.1, lt_of_lt_of_le hp.2 (Finset.card_le_card hpq.1)⟩,
      fun p ↦ ?_⟩
    have hA : (⋂ y ∈ p.E, (y : Set ℕ)).Infinite := by
      have h := hs (p.E.image Subtype.val) fun z hz ↦ by
        obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 (Finset.mem_coe.1 hz)
        exact y.property
      simpa [Finset.set_biInter_finset_image] using h
    obtain ⟨T, hT, hTcard⟩ := (hA.sdiff p.s.finite_toSet).exists_subset_card_eq (n + 1)
    refine ⟨⟨p.s ∪ T, insert x p.E⟩, ⟨Finset.mem_insert_self _ _, ?_⟩, Finset.subset_union_left,
      Finset.subset_insert _ _, fun m hm hmp y hy ↦ ?_⟩
    · have hle : T.card ≤ (p.s ∪ T).card := Finset.card_le_card Finset.subset_union_right
      exact Nat.lt_of_lt_of_le (Nat.lt_succ_self n)
        (by change n + 1 ≤ (p.s ∪ T).card; rw [← hTcard]; exact hle)
    · have hmT : m ∈ T := (Finset.mem_union.1 hm).resolve_left hmp
      exact mem_iInter₂.1 (hT (Finset.mem_coe.2 hmT)).1 y hy
  have hDcard : #D ≤ κ :=
    calc #D ≤ #(↥F × ℕ) := Cardinal.mk_range_le
      _ = #F * ℵ₀ := by simp [Cardinal.mk_prod]
      _ ≤ κ := Cardinal.mul_le_of_le hκ hF hκ
  obtain ⟨G, hGf, hmeet⟩ := hMA (PseudoCond F) (pseudoCond_sigmaCentred F) D hD hDcard
  refine ⟨{n | ∃ p ∈ G, n ∈ p.s}, ?_, fun x hx ↦ ?_⟩
  · refine infinite_of_forall_exists_gt fun a ↦ ?_
    obtain ⟨p, hpG, hpd⟩ := hmeet (pseudoDense F ⟨x0, hx0⟩ (a + 1)) ⟨(⟨x0, hx0⟩, a + 1), rfl⟩
    have hcardp : a + 1 < p.s.card := hpd.2
    by_contra hcon
    push Not at hcon
    have hsub : p.s ⊆ Finset.range (a + 1) := fun b hb ↦
      Finset.mem_range.2 (Nat.lt_succ_of_le (hcon b ⟨p, hpG, hb⟩))
    have := Finset.card_le_card hsub
    simp only [Finset.card_range] at this
    omega
  · obtain ⟨p, hpG, hpd⟩ := hmeet (pseudoDense F ⟨x, hx⟩ 0) ⟨(⟨x, hx⟩, 0), rfl⟩
    refine p.s.finite_toSet.subset fun n ⟨⟨r, hrG, hnr⟩, hnx⟩ ↦ ?_
    by_contra hnp
    obtain ⟨q, -, hpq, hrq⟩ := hGf.2.1 p hpG r hrG
    exact hnx (hpq.2.2 n (hrq.1 hnr) (fun h ↦ hnp (Finset.mem_coe.2 h)) ⟨x, hx⟩ hpd.1)

/-- **Booth's lemma for `ℵ₁` from `MA(ℵ₁)`.** Under `MA(ℵ₁)`, every family of at most `ℵ₁`
subsets of `ℕ` with the strong finite intersection property has an infinite
pseudo-intersection. -/
theorem hasPseudoIntersection_of_maAlephOne (hMA : MartinsAxiomKappa ℵ₁) {F : Set (Set ℕ)}
    (hs : HasSFIP F) (hF : #F ≤ ℵ₁) : HasPseudoIntersection F :=
  hasPseudoIntersection_of_maSigmaCentred (Cardinal.aleph0_le_aleph 1)
    (fun P _ _ hσ D hD hle ↦ hMA P (isSigmaCentred_ccc hσ) D hD hle) hs hF

/-- Every family of fewer than `𝔭` subsets of `ℕ` with the strong finite intersection property
has an infinite pseudo-intersection. -/
theorem hasPseudoIntersection_of_mk_lt {F : Set (Set ℕ)} (hs : HasSFIP F)
    (hF : #F < pseudoIntersectionNumber) : HasPseudoIntersection F := by
  by_contra hn
  exact (pseudoIntersectionNumber_le_of_witness hs hn).not_gt hF

/-- **`MA(ℵ₁)` implies `ℵ₁ < 𝔭`.** -/
theorem aleph_one_lt_pseudoIntersectionNumber_of_maAlephOne (hMA : MartinsAxiomKappa ℵ₁) :
    ℵ₁ < pseudoIntersectionNumber := by
  obtain ⟨F, hs, hn, hF⟩ := pseudoIntersectionNumber_exists_witness
  by_contra hle
  exact hn (hasPseudoIntersection_of_maAlephOne hMA hs (hF ▸ not_lt.1 hle))

end TopologyByExample.CardinalCharacteristics
