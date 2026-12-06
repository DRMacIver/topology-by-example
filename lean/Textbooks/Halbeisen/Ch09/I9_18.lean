/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch09.S_shattering_families_of_size_c_exist

/-!
# Halbeisen 9.18: the pseudo-intersection number is at most the shattering number

The item is a single inequality between two cardinal characteristics of the glossary: the pseudo-intersection
number `𝔭` (`pseudoIntersectionNumber`) and the shattering number `𝔥` (`shatteringNumber`). Both are least
cardinalities of families of the kinds named in the glossary, so the statement is the bare comparison of the two
glossary definitions and needs no hypotheses.

The proof works from a shattering family `H` of cardinality `𝔥`, which exists by the shattering-family lemma
of this chapter's supplement. Assuming `𝔥 < 𝔭`, a maximal partial choice of one member from each `A ∈ H` with
the sfip is built by Zorn's lemma. Maximality forces a choice for every `A ∈ H`, and the resulting family has
no pseudo-intersection because `H` shatters every infinite set. Its cardinality is at most `𝔥`, which gives
`𝔭 ≤ 𝔥`, a contradiction. No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- A partial choice: a set `R` of pairs `(A, x)` with `A ∈ H` and `x ∈ A`, at most one value for each
`A`, and whose values have the sfip. -/
private def ChoiceOK (H : Set (Set (Set ℕ))) (R : Set (Set (Set ℕ) × Set ℕ)) : Prop :=
  (∀ p ∈ R, p.1 ∈ H ∧ p.2 ∈ p.1) ∧
    (∀ p ∈ R, ∀ q ∈ R, p.1 = q.1 → p.2 = q.2) ∧
    HasSFIP (Prod.snd '' R)

private lemma card_snd_le {H : Set (Set (Set ℕ))} {R : Set (Set (Set ℕ) × Set ℕ)}
    (hR : ∀ p ∈ R, p.1 ∈ H) (hfun : ∀ p ∈ R, ∀ q ∈ R, p.1 = q.1 → p.2 = q.2) :
    #(Prod.snd '' R) ≤ #H := by
  have hinj : Set.InjOn Prod.fst R := fun p hp q hq hpq => Prod.ext hpq (hfun p hp q hq hpq)
  calc #(Prod.snd '' R) ≤ #R := Cardinal.mk_image_le
    _ = #(Prod.fst '' R) := (Cardinal.mk_image_eq_of_injOn _ _ hinj).symm
    _ ≤ #H := Cardinal.mk_le_mk_of_subset (by rintro _ ⟨p, hp, rfl⟩; exact hR p hp)

private lemma exists_pi_of_card_lt {F : Set (Set ℕ)} (hs : HasSFIP F)
    (hc : #F < pseudoIntersectionNumber) : HasPseudoIntersection F := by
  by_contra hnp
  exact (not_le.2 hc) (pseudoIntersectionNumber_le_of_witness hs.subset_infSubsets hs hnp)

private lemma mad_meets {A : Set (Set ℕ)} (hA : IsMADFamily A) {y : Set ℕ} (hy : y.Infinite) :
    ∃ a ∈ A, (a ∩ y).Infinite := by
  by_contra hno
  push Not at hno
  have hyA : y ∉ A := by
    intro hyA
    exact hy (by simpa using hno y hyA)
  have hAD : IsAlmostDisjointFamily (insert y A) := by
    refine ⟨?_, ?_⟩
    · intro z hz
      rcases hz with rfl | hz
      · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hy⟩
      · exact hA.2.1.1 hz
    · intro z hz w hw hzw
      rcases hz with rfl | hz <;> rcases hw with rfl | hw
      · exact absurd rfl hzw
      · show (z ∩ w).Finite
        rw [Set.inter_comm]
        exact hno w hw
      · exact hno z hz
      · exact hA.2.1.2 z hz w hw hzw
  have heq := hA.2.2 (insert y A) hAD (Set.subset_insert _ _)
  have hmem : y ∈ insert y A := Set.mem_insert y A
  rw [heq] at hmem
  exact hyA hmem

private lemma inter_infinite_of_almost {y x a : Set ℕ} (h : (y ∩ a).Infinite) (hyx : (y \ x).Finite) :
    (a ∩ x).Infinite := by
  refine Set.Infinite.mono ?_ (h.sdiff hyx)
  rintro z hz
  refine ⟨hz.1.2, ?_⟩
  by_contra hzx
  exact hz.2 ⟨hz.1.1, hzx⟩

private lemma hasSFIP_insert {F : Set (Set ℕ)} {y a : Set ℕ} (hyF : ∀ x ∈ F, AlmostSubset y x)
    (hay : (a ∩ y).Infinite) : HasSFIP (insert a F) := by
  classical
  intro G hG
  have hG'F : ∀ x ∈ G.filter (fun x => x ≠ a), x ∈ F := by
    intro x hx
    rw [Finset.mem_filter] at hx
    rcases Set.mem_insert_iff.1 (hG (Finset.mem_coe.2 hx.1)) with h | h
    · exact absurd h hx.2
    · exact h
  have hunion : (⋃ x ∈ ((G.filter (fun x => x ≠ a) : Finset (Set ℕ)) : Set (Set ℕ)), y \ x).Finite :=
    Set.Finite.biUnion (Finset.finite_toSet _)
      (fun x hx => hyF x (hG'F x (Finset.mem_coe.1 hx)))
  have hfin : (y \ ⋂ x ∈ G.filter (fun x => x ≠ a), x).Finite := by
    refine hunion.subset ?_
    intro z hz
    have hex : ∃ x ∈ G.filter (fun x => x ≠ a), z ∉ x := by
      by_contra hcon
      push Not at hcon
      exact hz.2 (Set.mem_iInter₂.2 fun x hx => hcon x hx)
    obtain ⟨x, hx, hzx⟩ := hex
    exact Set.mem_biUnion (Finset.mem_coe.2 hx) ⟨hz.1, hzx⟩
  have hsub : (a ∩ y) \ (y \ ⋂ x ∈ G.filter (fun x => x ≠ a), x) ⊆ ⋂ x ∈ G, x := by
    intro z hz
    have hzT : z ∈ ⋂ x ∈ G.filter (fun x => x ≠ a), x := by
      by_contra h
      exact hz.2 ⟨hz.1.2, h⟩
    refine Set.mem_iInter₂.2 fun x hx => ?_
    by_cases hxa : x = a
    · subst hxa
      exact hz.1.1
    · exact Set.mem_iInter₂.1 hzT x (Finset.mem_filter.2 ⟨hx, hxa⟩)
  exact Set.Infinite.mono hsub (hay.sdiff hfin)

private lemma exists_mem_chain_snd
    {c : Set (Set (Set (Set ℕ) × Set ℕ))} (hchain : IsChain (· ⊆ ·) c) (hne : c.Nonempty)
    (G : Finset (Set ℕ)) : (G : Set (Set ℕ)) ⊆ Prod.snd '' ⋃₀ c →
      ∃ R ∈ c, (G : Set (Set ℕ)) ⊆ Prod.snd '' R := by
  refine Finset.induction_on G ?_ ?_
  · intro _
    obtain ⟨R, hR⟩ := hne
    exact ⟨R, hR, by simp⟩
  · intro g G hg ih hsub
    obtain ⟨R1, hR1, hGR1⟩ := ih (fun x hx => hsub (by simp [hx]))
    obtain ⟨p, hp, hpg⟩ := hsub (by simp : g ∈ ((insert g G : Finset (Set ℕ)) : Set (Set ℕ)))
    obtain ⟨R2, hR2, hpR2⟩ := Set.mem_sUnion.1 hp
    rcases hchain.total hR1 hR2 with h12 | h21
    · refine ⟨R2, hR2, ?_⟩
      intro x hx
      rw [Finset.coe_insert, Set.mem_insert_iff] at hx
      rcases hx with rfl | hx
      · exact ⟨p, hpR2, hpg⟩
      · obtain ⟨q, hq, hqx⟩ := hGR1 hx
        exact ⟨q, h12 hq, hqx⟩
    · refine ⟨R1, hR1, ?_⟩
      intro x hx
      rw [Finset.coe_insert, Set.mem_insert_iff] at hx
      rcases hx with rfl | hx
      · exact ⟨p, h21 hpR2, hpg⟩
      · exact hGR1 hx

private lemma chain_ub {H : Set (Set (Set ℕ))}
    {c : Set (Set (Set (Set ℕ) × Set ℕ))} (hc : ∀ R ∈ c, ChoiceOK H R)
    (hchain : IsChain (· ⊆ ·) c) (hne : c.Nonempty) : ChoiceOK H (⋃₀ c) := by
  refine ⟨?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨R, hR, hpR⟩ := Set.mem_sUnion.1 hp
    exact (hc R hR).1 p hpR
  · intro p hp q hq hpq
    obtain ⟨R1, hR1, hpR1⟩ := Set.mem_sUnion.1 hp
    obtain ⟨R2, hR2, hqR2⟩ := Set.mem_sUnion.1 hq
    rcases hchain.total hR1 hR2 with h12 | h21
    · exact (hc R2 hR2).2.1 p (h12 hpR1) q hqR2 hpq
    · exact (hc R1 hR1).2.1 p hpR1 q (h21 hqR2) hpq
  · intro G hG
    obtain ⟨R, hR, hGR⟩ := exists_mem_chain_snd hchain hne G hG
    exact (hc R hR).2.2 G hGR

/-- Halbeisen 9.18. The pseudo-intersection number is at most the shattering number. -/
theorem pseudoIntersectionNumber_le_shatteringNumber :
    pseudoIntersectionNumber ≤ shatteringNumber := by
  by_contra hlt
  have hlt' : shatteringNumber < pseudoIntersectionNumber := not_le.1 hlt
  have hmem : shatteringNumber ∈
      {κ : Cardinal.{0} | ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧ #H = κ} := by
    unfold shatteringNumber
    exact csInf_mem ⟨_, exists_shatteringFamily_card_continuum⟩
  obtain ⟨H, hH, hHcard⟩ := hmem
  have hcardlt : #H < pseudoIntersectionNumber := by
    rw [hHcard]
    exact hlt'
  have hHmad : ∀ A ∈ H, IsMADFamily A := fun A hA => (hH.1 A hA).1
  have hempty : ChoiceOK H ∅ := by
    refine ⟨by simp, by simp, ?_⟩
    intro G hG
    rw [Set.image_empty] at hG
    have hG0 : G = ∅ := Finset.coe_eq_empty.1 (Set.subset_empty_iff.1 hG)
    subst hG0
    simpa using (Set.infinite_univ : (Set.univ : Set ℕ).Infinite)
  obtain ⟨R, -, hRmax⟩ := zorn_subset_nonempty {R | ChoiceOK H R}
    (fun c hc hchain hne => ⟨⋃₀ c, chain_ub (fun R hR => hc hR) hchain hne,
      fun s hs => Set.subset_sUnion_of_mem hs⟩)
    ∅ hempty
  have hRok : ChoiceOK H R := hRmax.1
  have hcover : ∀ A ∈ H, ∃ x, (A, x) ∈ R := by
    intro A hA
    by_contra hno
    push Not at hno
    have hFcard : #(Prod.snd '' R) < pseudoIntersectionNumber :=
      lt_of_le_of_lt (card_snd_le (fun p hp => (hRok.1 p hp).1) hRok.2.1) hcardlt
    obtain ⟨y, hyinf, hyF⟩ := exists_pi_of_card_lt hRok.2.2 hFcard
    obtain ⟨a, haA, hay⟩ := mad_meets (hHmad A hA) hyinf
    have hR' : ChoiceOK H (insert (A, a) R) := by
      refine ⟨?_, ?_, ?_⟩
      · intro p hp
        rcases hp with rfl | hp
        · exact ⟨hA, haA⟩
        · exact hRok.1 p hp
      · intro p hp q hq hpq
        rcases hp with rfl | hp <;> rcases hq with rfl | hq
        · rfl
        · have e : ((A, q.2) : Set (Set ℕ) × Set ℕ) = q := Prod.ext hpq rfl
          exact absurd (by rw [e]; exact hq) (hno q.2)
        · have e : ((A, p.2) : Set (Set ℕ) × Set ℕ) = p := Prod.ext hpq.symm rfl
          exact absurd (by rw [e]; exact hp) (hno p.2)
        · exact hRok.2.1 p hp q hq hpq
      · rw [Set.image_insert_eq]
        exact hasSFIP_insert hyF hay
    have hle := hRmax.2 hR' (Set.subset_insert _ _)
    exact hno a (hle (Set.mem_insert _ _))
  have hnoPI : ¬ HasPseudoIntersection (Prod.snd '' R) := by
    rintro ⟨y, hyinf, hyF⟩
    obtain ⟨A, hA, a, haA, a', ha'A, hne, hay, hay'⟩ :=
      hH.2 y ((mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hyinf⟩)
    obtain ⟨x, hxR⟩ := hcover A hA
    have hxA : x ∈ A := (hRok.1 _ hxR).2
    have hyx : (y \ x).Finite := hyF x ⟨_, hxR, rfl⟩
    have hAD := (hHmad A hA).2.1.2
    have ha_eq : a = x := by
      by_contra hax
      exact inter_infinite_of_almost hay hyx (hAD a haA x hxA hax)
    have ha'_eq : a' = x := by
      by_contra hax
      exact inter_infinite_of_almost hay' hyx (hAD a' ha'A x hxA hax)
    exact hne (ha_eq.trans ha'_eq.symm)
  have hpsi := pseudoIntersectionNumber_le_of_witness hRok.2.2.subset_infSubsets hRok.2.2 hnoPI
  have hfle := card_snd_le (fun p hp => (hRok.1 p hp).1) hRok.2.1
  have hle : pseudoIntersectionNumber ≤ #H := hpsi.trans hfle
  rw [hHcard] at hle
  exact absurd hlt' (not_lt.2 hle)

end Halbeisen
