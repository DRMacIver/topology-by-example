/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch14

/-!
# Halbeisen 14.6: coding subfamilies of an almost disjoint family by subsets of ω

The item says that, under Martin's Axiom for σ-centred posets, every subfamily `B` of an almost
disjoint family `A ⊆ [ω]^ω` of cardinality `κ < 𝔠` is coded by a single set `c ⊆ ω`: a member `x` of
`A` meets `c` in an infinite set exactly when `x` lies in `B`. The family `A` is a set of infinite
subsets of ω, which is the same thing as the book's indexed family `{x_α : α ∈ κ}`. The Lean statement
takes the book's standing assumption that neither `B` nor `A \ B` is empty as hypotheses; the claim
holds without them, since `c = ∅` and `c = ω` work in those cases. The infinite-cardinality clause
`ℵ₀ ≤ κ` is added as a hypothesis because the book's `κ` is an infinite cardinal. The claim
`|c ∩ x| = ω` is stated with `Cardinal.mk` and `Cardinal.aleph0`.

The proof works in a forcing poset of pairs `(s, E)`, where `s` is a finite subset of ω and `E` is a
finite subfamily of `A \ B`. Each point of `B` is given the dense sets of pairs whose finite set reaches
arbitrarily large points of that member, and each point of `A \ B` the dense set of pairs whose family
contains it. A generic filter for these sets yields the code `c`, the union of the finite sets it
contains. The poset is σ-centred, since the pairs with a fixed finite set form a centred family, so
the hypothesis applies. The argument is self-contained and does not use Theorem 14.5 or Proposition
9.5.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The forcing poset of the proof, as a type: a pair `(s, E)` of a finite set `s` of naturals and a
finite set `E` of members of the family `C`. -/
private def CodePt (C : Set (Set ℕ)) : Type :=
  {p : Finset ℕ × Set (Set ℕ) // p.2 ⊆ C ∧ p.2.Finite}

/-- The order of the proof: `(s, E) ≤ (t, F)` when `s ⊆ t`, `E ⊆ F`, and no point added to `s` lies in a
member of `E`. -/
private abbrev CodeLe {C : Set (Set ℕ)} (p q : CodePt C) : Prop :=
  p.1.1 ⊆ q.1.1 ∧ p.1.2 ⊆ q.1.2 ∧ ∀ n ∈ q.1.1, n ∉ p.1.1 → ∀ y ∈ p.1.2, n ∉ y

private theorem codeLe_refl {C : Set (Set ℕ)} (p : CodePt C) : CodeLe p p :=
  ⟨Finset.Subset.refl _, Set.Subset.refl _, fun _ hn hn' => absurd hn hn'⟩

private theorem codeLe_trans {C : Set (Set ℕ)} {p q r : CodePt C} (hpq : CodeLe p q)
    (hqr : CodeLe q r) : CodeLe p r :=
  ⟨Finset.Subset.trans hpq.1 hqr.1, Set.Subset.trans hpq.2.1 hqr.2.1,
    fun n hn hnp y hy hny => by
      by_cases hnq : n ∈ q.1.1
      · exact hpq.2.2 n hnq hnp y hy hny
      · exact hqr.2.2 n hn hnq y (hpq.2.1 hy) hny⟩

private instance codePt_preorder (C : Set (Set ℕ)) : Preorder (CodePt C) where
  le p q := CodeLe p q
  le_refl p := codeLe_refl p
  le_trans _ _ _ hpq hqr := codeLe_trans hpq hqr

private theorem codeLe_iff {C : Set (Set ℕ)} {p q : CodePt C} : p ≤ q ↔ CodeLe p q := Iff.rfl

private instance codePt_nonempty (C : Set (Set ℕ)) : Nonempty (CodePt C) :=
  ⟨⟨(∅, ∅), Set.empty_subset _, Set.finite_empty⟩⟩

/-- If two points have the same finite set and the family of the first is contained in the second's,
the first is below the second. -/
private theorem codeLe_of_fst_eq {C : Set (Set ℕ)} {p q : CodePt C} (hs : p.1.1 = q.1.1)
    (hE : p.1.2 ⊆ q.1.2) : p ≤ q :=
  codeLe_iff.2 ⟨hs.subset, hE,
    fun n hn hnp => absurd hn (by rw [hs] at hnp; exact hnp)⟩

/-- The points whose family contains `x`. -/
private def codeSmall (C : Set (Set ℕ)) (x : Set ℕ) : Set (CodePt C) :=
  {p | x ∈ p.1.2}

/-- The points whose finite set contains some `n ≥ k` lying in `x`. -/
private def codeBig (C : Set (Set ℕ)) (x : Set ℕ) (k : ℕ) : Set (CodePt C) :=
  {p | ∃ n, k ≤ n ∧ n ∈ p.1.1 ∧ n ∈ x}

private theorem codeSmall_isUpperSet (C : Set (Set ℕ)) (x : Set ℕ) :
    IsUpperSet (codeSmall C x) := by
  intro p q hpq hp
  exact (codeLe_iff.1 hpq).2.1 hp

private theorem codeSmall_cofinal {C : Set (Set ℕ)} {x : Set ℕ} (hx : x ∈ C) :
    IsCofinal (codeSmall C x) := by
  intro p
  refine ⟨⟨(p.1.1, insert x p.1.2), Set.insert_subset_iff.2 ⟨hx, p.2.1⟩, p.2.2.insert x⟩,
    Set.mem_insert x _, codeLe_iff.2 ⟨Finset.Subset.refl _, Set.subset_insert _ _,
      fun n hn hnp => absurd hn hnp⟩⟩

private theorem codeBig_isUpperSet (C : Set (Set ℕ)) (x : Set ℕ) (k : ℕ) :
    IsUpperSet (codeBig C x k) := by
  rintro p q hpq ⟨n, hkn, hnp, hnx⟩
  exact ⟨n, hkn, (codeLe_iff.1 hpq).1 hnp, hnx⟩

private theorem codeBig_cofinal {C : Set (Set ℕ)} {x : Set ℕ} (k : ℕ) (hxinf : x.Infinite)
    (hsep : ∀ y ∈ C, (x ∩ y).Finite) : IsCofinal (codeBig C x k) := by
  intro p
  have hU : (⋃ y ∈ p.1.2, x ∩ y).Finite :=
    p.2.2.biUnion (fun y hy => hsep y (p.2.1 hy))
  have hT : (x \ ⋃ y ∈ p.1.2, x ∩ y).Infinite := hxinf.sdiff hU
  obtain ⟨n, hn, hnk⟩ : ∃ n ∈ x \ ⋃ y ∈ p.1.2, x ∩ y, k < n := by
    by_contra hcon
    push Not at hcon
    exact hT ((Set.finite_Iic k).subset fun n hn => Set.mem_Iic.2 (hcon n hn))
  refine ⟨⟨(insert n p.1.1, p.1.2), p.2⟩, ⟨n, hnk.le, Finset.mem_insert_self n _, hn.1⟩,
    codeLe_iff.2 ⟨Finset.subset_insert _ _, Set.Subset.refl _, fun m hm hmp y hy hmy => ?_⟩⟩
  rcases Finset.mem_insert.1 hm with rfl | hm'
  · exact hn.2 (Set.mem_iUnion₂.2 ⟨y, hy, hn.1, hmy⟩)
  · exact hmp hm'

/-- The pairs with a fixed finite set form a centred family, and there are countably many such
families, so the poset is σ-centred. -/
private theorem codePt_sigmaCentred (C : Set (Set ℕ)) : IsSigmaCentred (CodePt C) := by
  classical
  refine ⟨Set.range (fun s : Finset ℕ => {p : CodePt C | p.1.1 = s}), Set.countable_range _,
    ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    have key : ∀ F : Finset (CodePt C), (F : Set (CodePt C)) ⊆ {p | p.1.1 = s} →
        ∃ b : CodePt C, b.1.1 = s ∧ ∀ q ∈ F, q ≤ b := by
      intro F
      refine Finset.induction_on F ?_ ?_
      · intro _
        exact ⟨⟨(s, ∅), Set.empty_subset _, Set.finite_empty⟩, rfl, by simp⟩
      · intro a F _ ih hsub
        obtain ⟨b, hbs, hb⟩ :=
          ih (fun q hq => hsub (Finset.mem_coe.2 (Finset.mem_insert_of_mem hq)))
        have ha : a.1.1 = s := hsub (Finset.mem_coe.2 (Finset.mem_insert_self a F))
        have hsubU : b.1.2 ∪ a.1.2 ⊆ C := Set.union_subset b.2.1 a.2.1
        have hfinU : (b.1.2 ∪ a.1.2).Finite := b.2.2.union a.2.2
        refine ⟨⟨(s, b.1.2 ∪ a.1.2), hsubU, hfinU⟩, rfl, ?_⟩
        intro q hq
        rcases Finset.mem_insert.1 hq with rfl | hq'
        · exact codeLe_of_fst_eq ha Set.subset_union_right
        · exact le_trans (hb q hq') (codeLe_of_fst_eq hbs Set.subset_union_left)
    intro F hF
    obtain ⟨b, _, hb⟩ := key F hF
    exact ⟨b, hb⟩
  · refine Set.eq_univ_of_forall fun p => Set.mem_sUnion.2 ⟨{q : CodePt C | q.1.1 = p.1.1},
      ⟨p.1.1, rfl⟩, rfl⟩

/-- Halbeisen 14.6. Assume the σ-centred form of Martin's Axiom. Take an infinite cardinal `κ` below `𝔠`,
and an almost disjoint collection `A` of infinite subsets of ω having `κ` members. Pick a part `B` of `A`
whose complement in `A` is also nonempty. Then some `c ⊆ ω` meets each `x ∈ A` in a countably infinite
set exactly when `x` belongs to `B`. -/
theorem exists_code_subset_of_ma_sigma_centred
    (hMA : MAProp (fun (P : Type) [Preorder P] => IsSigmaCentred P))
    {κ : Cardinal.{0}} (hκ : Cardinal.aleph0 ≤ κ) (hκc : κ < Cardinal.continuum.{0})
    {A B : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A) (hAκ : Cardinal.mk A = κ)
    (hBA : B ⊆ A) (hBne : B.Nonempty) (hCne : (A \ B).Nonempty) :
    ∃ c : Set ℕ, ∀ x ∈ A, (Cardinal.mk ↥(c ∩ x) = Cardinal.aleph0 ↔ x ∈ B) := by
  classical
  -- The book's standing assumptions on `B` are not needed: the argument below works for every `B ⊆ A`.
  have _hBA := hBA
  have _hBne := hBne
  have _hCne := hCne
  have hAinf : ∀ x ∈ A, x.Infinite := fun x hx => ((mem_infSubsets_nat _ _).1 (hA.1 hx)).2
  have hsep : ∀ x : Set ℕ, x ∈ A → x ∈ B → ∀ y ∈ A \ B, (x ∩ y).Finite := by
    intro x hxA hxB y hy
    exact hA.2 x hxA y ((Set.mem_sdiff y).1 hy).1
      (fun h => ((Set.mem_sdiff y).1 hy).2 (by rw [← h]; exact hxB))
  obtain ⟨g, hg⟩ : ∃ g : ↥A × ℕ → Set (CodePt (A \ B)),
      ∀ (x : ↥A) (k : ℕ), g (x, k) =
        if (x : Set ℕ) ∈ B then codeBig (A \ B) (x : Set ℕ) k else codeSmall (A \ B) (x : Set ℕ) :=
    ⟨fun z => if (z.1 : Set ℕ) ∈ B then codeBig (A \ B) (z.1 : Set ℕ) z.2
      else codeSmall (A \ B) (z.1 : Set ℕ), fun _ _ => rfl⟩
  have hgB : ∀ (x : ↥A) (k : ℕ), (x : Set ℕ) ∈ B → g (x, k) = codeBig (A \ B) (x : Set ℕ) k := by
    intro x k h
    simp [hg, h]
  have hgC : ∀ (x : ↥A) (k : ℕ), (x : Set ℕ) ∉ B → g (x, k) = codeSmall (A \ B) (x : Set ℕ) := by
    intro x k h
    simp [hg, h]
  have hdense : ∀ d ∈ Set.range g, IsUpperSet d ∧ IsCofinal d := by
    rintro d ⟨⟨x, k⟩, rfl⟩
    by_cases hxB : (x : Set ℕ) ∈ B
    · rw [hgB x k hxB]
      exact ⟨codeBig_isUpperSet _ _ _,
        codeBig_cofinal k (hAinf _ x.2) (hsep _ x.2 hxB)⟩
    · rw [hgC x k hxB]
      exact ⟨codeSmall_isUpperSet _ _, codeSmall_cofinal (Set.mem_sdiff_of_mem x.2 hxB)⟩
  have hcard : Cardinal.mk (Set.range g) < Cardinal.continuum.{0} := by
    calc Cardinal.mk (Set.range g) ≤ Cardinal.mk (↥A × ℕ) := Cardinal.mk_range_le
      _ = κ := by
        simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_nat, hAκ]
        exact Cardinal.mul_eq_left hκ hκ Cardinal.aleph0_ne_zero
      _ < Cardinal.continuum.{0} := hκc
  obtain ⟨G, hG⟩ := hMA (CodePt (A \ B)) (codePt_sigmaCentred _) (Set.range g) hdense hcard
  obtain ⟨⟨_, hdir, _⟩, hmeet⟩ := hG
  obtain ⟨c, hc⟩ : ∃ c : Set ℕ, ∀ n, n ∈ c ↔ ∃ p ∈ G, n ∈ p.1.1 :=
    ⟨{n | ∃ p ∈ G, n ∈ p.1.1}, fun n => Iff.rfl⟩
  have hcB : ∀ x : Set ℕ, x ∈ A → x ∈ B → (c ∩ x).Infinite := by
    intro x hx hxB hfin
    obtain ⟨M, hM⟩ := hfin.bddAbove
    obtain ⟨p, hpG, hpd⟩ := hmeet (g (⟨x, hx⟩, M + 1)) ⟨(⟨x, hx⟩, M + 1), rfl⟩
    rw [hgB ⟨x, hx⟩ (M + 1) hxB] at hpd
    obtain ⟨n, hkn, hnp, hnx⟩ := hpd
    have hnc : n ∈ c ∩ x := ⟨(hc n).2 ⟨p, hpG, hnp⟩, hnx⟩
    have := hM hnc
    omega
  have hcC : ∀ x : Set ℕ, x ∈ A → x ∉ B → (c ∩ x).Finite := by
    intro x hx hxB
    obtain ⟨p, hpG, hpd⟩ := hmeet (g (⟨x, hx⟩, 0)) ⟨(⟨x, hx⟩, 0), rfl⟩
    rw [hgC ⟨x, hx⟩ 0 hxB] at hpd
    have hpx : x ∈ p.1.2 := hpd
    have hsub : c ∩ x ⊆ ↑p.1.1 := by
      rintro n ⟨hnc, hnx⟩
      obtain ⟨q, hqG, hnq⟩ := (hc n).1 hnc
      obtain ⟨r, hrG, hpr, hqr⟩ := hdir p hpG q hqG
      have hnr : n ∈ r.1.1 := (codeLe_iff.1 hqr).1 hnq
      by_contra hnp
      exact (codeLe_iff.1 hpr).2.2 n hnr (fun h => hnp (Finset.mem_coe.2 h)) x hpx hnx
    exact (Finset.finite_toSet p.1.1).subset hsub
  refine ⟨c, fun x hx => ⟨fun h => ?_, fun hxB => ?_⟩⟩
  · by_contra hxB
    have hfin := hcC x hx hxB
    have := hfin.to_subtype
    have hlt := Cardinal.lt_aleph0_of_finite ↥(c ∩ x)
    rw [h] at hlt
    exact lt_irrefl _ hlt
  · have := (hcB x hx hxB).to_subtype
    exact Cardinal.mk_eq_aleph0 _

end Halbeisen
