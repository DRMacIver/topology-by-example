/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.5: the pseudo-intersection number under MA(σ-centred)

The item states that the restriction of Martin's Axiom to σ-centred posets, MA(σ-centred), implies
that the pseudo-intersection number 𝔭 equals the continuum 𝔠. The hypothesis is the glossary
predicate `MAProp` applied to the property `IsSigmaCentred`, which quantifies over nonempty posets in
`Type` and families of fewer than 𝔠 open dense sets. The pseudo-intersection number is the glossary
definition `pseudoIntersectionNumber`, a least cardinal taken over families in `[ω]^ω` with the
strong finite intersection property and no pseudo-intersection. The statement is the single equation
of the item.

The proof works with the poset of pairs `⟨s, E⟩`, where `s` is a finite set of naturals and `E` is a
finite set of members of the family. A pair extends another when its finite set grows, its family
grows, and every new natural lies in the intersection of the smaller family. Pairs with a fixed first
coordinate are centred, so the poset is σ-centred. For each member `x` and each `n`, the pairs whose
family contains `x` and whose finite set has more than `n` elements form an open dense set; there are
fewer than 𝔠 of these. A generic filter then gives an infinite set, the union of the finite sets it
contains, which is almost contained in every member of the family. The case of an empty family is
handled directly.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

section SigmaCentredProof

open scoped Classical

/-- A condition for the pseudo-intersection argument: a finite set `s` of naturals together with a
finite set `E` of members of the family `F`. -/
private structure Cond (F : Set (Set ℕ)) where
  /-- The naturals committed to so far. -/
  s : Finset ℕ
  /-- The members of the family that the condition promises to keep almost containing the set. -/
  E : Finset ↥F

/-- The order on conditions: the finite set grows, the family grows, and each new natural lies in
the intersection of the smaller family. -/
private instance instPreorderCond (F : Set (Set ℕ)) : Preorder (Cond F) where
  le p q := p.s ⊆ q.s ∧ p.E ⊆ q.E ∧ ∀ n ∈ q.s, n ∉ p.s → ∀ x ∈ p.E, n ∈ (x : Set ℕ)
  le_refl p := ⟨subset_rfl, subset_rfl, fun _ hn hn' => absurd hn hn'⟩
  le_trans p q r h1 h2 := by
    refine ⟨h1.1.trans h2.1, h1.2.1.trans h2.2.1, fun n hn hnp x hx => ?_⟩
    by_cases hnq : n ∈ q.s
    · exact h1.2.2 n hnq hnp x hx
    · exact h2.2.2 n hn hnq x (h1.2.1 hx)

private instance instNonemptyCond (F : Set (Set ℕ)) : Nonempty (Cond F) := ⟨⟨∅, ∅⟩⟩

/-- The intersection of finitely many members of a family with the strong finite intersection
property is infinite. -/
private lemma infinite_biInter (F : Set (Set ℕ)) (hs : HasSFIP F) (E : Finset ↥F) :
    (⋂ y ∈ E, (y : Set ℕ)).Infinite := by
  have h := hs (E.image Subtype.val) (by
    intro x hx
    obtain ⟨y, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hx)
    exact y.2)
  simpa [Finset.set_biInter_finset_image] using h

/-- The open dense set of conditions whose family contains `x` and whose finite set has more than
`n` elements. -/
private def Dset (F : Set (Set ℕ)) (x : ↥F) (n : ℕ) : Set (Cond F) :=
  {p | x ∈ p.E ∧ n < p.s.card}

private lemma dset_upper (F : Set (Set ℕ)) (x : ↥F) (n : ℕ) : IsUpperSet (Dset F x n) := by
  intro p q hpq hp
  exact ⟨hpq.2.1 hp.1, lt_of_lt_of_le hp.2 (Finset.card_le_card hpq.1)⟩

private lemma dset_cofinal (F : Set (Set ℕ)) (hs : HasSFIP F) (x : ↥F) (n : ℕ) :
    IsCofinal (Dset F x n) := by
  intro p
  have hA := infinite_biInter F hs p.E
  have hB : ((⋂ y ∈ p.E, (y : Set ℕ)) \ (p.s : Set ℕ)).Infinite :=
    hA.sdiff (Finset.finite_toSet p.s)
  obtain ⟨T, hT, hTcard⟩ := hB.exists_subset_card_eq (n + 1)
  refine ⟨⟨p.s ∪ T, insert x p.E⟩, ⟨Finset.mem_insert_self _ _, ?_⟩, ?_, ?_, ?_⟩
  · have : T.card ≤ (p.s ∪ T).card := Finset.card_le_card Finset.subset_union_right
    show n < (p.s ∪ T).card
    omega
  · exact Finset.subset_union_left
  · exact Finset.subset_insert _ _
  · intro m hm hmp y hy
    have hmT : m ∈ T := by
      rcases Finset.mem_union.mp hm with h | h
      · exact absurd h hmp
      · exact h
    have hmA := hT (Finset.mem_coe.mpr hmT)
    exact Set.mem_iInter₂.mp hmA.1 y hy

/-- The conditions with a fixed finite set form a centred set, and these sets cover the poset. -/
private lemma sigmaCentred (F : Set (Set ℕ)) : IsSigmaCentred (Cond F) := by
  refine ⟨Set.range (fun s : Finset ℕ => {p : Cond F | p.s = s}), Set.countable_range _, ?_, ?_⟩
  · rintro c ⟨s, rfl⟩ G hG
    have hqs : ∀ q ∈ G, q.s = s := fun q hq => hG (Finset.mem_coe.mpr hq)
    refine ⟨⟨s, G.biUnion (fun q => q.E)⟩, fun q hq => ⟨?_, ?_, ?_⟩⟩
    · show q.s ⊆ s
      rw [hqs q hq]
    · exact Finset.subset_biUnion_of_mem (fun q : Cond F => q.E) hq
    · intro m hm hmq y _
      exact (hmq (by rw [hqs q hq]; exact hm)).elim
  · exact Set.eq_univ_of_forall fun p => ⟨{p' : Cond F | p'.s = p.s}, ⟨p.s, rfl⟩, rfl⟩

/-- If `F` has the sfip and fewer than 𝔠 members, then `F` has a pseudo-intersection, using MA for
σ-centred posets. -/
private lemma hasPseudoIntersection_of_lt
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) (F : Set (Set ℕ))
    (hs : HasSFIP F) (hlt : Cardinal.mk F < Cardinal.continuum.{0}) : HasPseudoIntersection F := by
  rcases Set.eq_empty_or_nonempty F with hF | ⟨x0, hx0⟩
  · exact ⟨Set.univ, Set.infinite_univ, fun x hx => by simp [hF] at hx⟩
  set D : Set (Set (Cond F)) := Set.range (fun xn : ↥F × ℕ => Dset F xn.1 xn.2) with hDdef
  have hD : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    rintro d ⟨⟨x, n⟩, rfl⟩
    exact ⟨dset_upper F x n, dset_cofinal F hs x n⟩
  have hcard : Cardinal.mk D < Cardinal.continuum.{0} := by
    calc Cardinal.mk D ≤ Cardinal.mk (↥F × ℕ) := Cardinal.mk_range_le
      _ = Cardinal.mk ↥F * Cardinal.aleph0 := by simp [Cardinal.mk_prod]
      _ < Cardinal.continuum.{0} :=
        Cardinal.mul_lt_of_lt Cardinal.aleph0_le_continuum hlt Cardinal.aleph0_lt_continuum
  obtain ⟨G, hG⟩ := hMA (Cond F) (sigmaCentred F) D hD hcard
  have hGf := hG.1
  have hmeet := hG.2
  have hinf : ({n | ∃ p ∈ G, n ∈ p.s} : Set ℕ).Infinite := by
    apply Set.infinite_of_forall_exists_gt
    intro a
    obtain ⟨p, hpG, hpd⟩ := hmeet (Dset F ⟨x0, hx0⟩ (a + 1)) ⟨(⟨x0, hx0⟩, a + 1), rfl⟩
    have hcardp : a + 1 < p.s.card := hpd.2
    by_contra hcon
    simp only [not_exists, not_and, not_lt] at hcon
    have hsub : p.s ⊆ Finset.range (a + 1) := fun b hb =>
      Finset.mem_range.mpr (Nat.lt_succ_of_le (hcon b ⟨p, hpG, hb⟩))
    have := Finset.card_le_card hsub
    simp only [Finset.card_range] at this
    omega
  refine ⟨{n | ∃ p ∈ G, n ∈ p.s}, hinf, fun x hx => ?_⟩
  unfold AlmostSubset
  obtain ⟨p, hpG, hpd⟩ := hmeet (Dset F ⟨x, hx⟩ 0) ⟨(⟨x, hx⟩, 0), rfl⟩
  apply (Finset.finite_toSet p.s).subset
  intro n hn
  obtain ⟨hnG, hnx⟩ := hn
  obtain ⟨r, hrG, hnr⟩ := hnG
  by_contra hnp
  have hnp' : n ∉ p.s := fun h => hnp (Finset.mem_coe.mpr h)
  obtain ⟨q, hqG, hpq, hrq⟩ := hGf.2.1 p hpG r hrG
  exact hnx (hpq.2.2 n (hrq.1 hnr) hnp' ⟨x, hx⟩ hpd.1)

end SigmaCentredProof

/-- Halbeisen 14.5. If every σ-centred poset has the property that every family of fewer than 𝔠
open dense subsets admits a generic filter, then the pseudo-intersection number 𝔭 is 𝔠. -/
theorem pseudoIntersectionNumber_eq_continuum_of_ma_sigma_centred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P)) :
    pseudoIntersectionNumber = Cardinal.continuum.{0} := by
  apply le_antisymm pseudoIntersectionNumber_le_continuum
  obtain ⟨F, -, hs, hn, hcard⟩ := pseudoIntersectionNumber_exists_witness
  rw [← hcard]
  by_contra hlt
  simp only [not_le] at hlt
  exact hn (hasPseudoIntersection_of_lt hMA F hs hlt)

end Halbeisen
