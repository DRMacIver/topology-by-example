/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch09.I9_16

/-!
# Halbeisen 9.17: refining a shattering family of size 𝔥

The item says that a shattering family indexed by the ordinals below the shattering number `𝔥`, whose
members are `𝔥` many, can be replaced by a refining shattering family indexed the same way, in which each
new mad family refines the corresponding old one. The indexed family is written as a map `A` from ordinals to
sets of subsets of `ℕ`, and the family `{A ξ : ξ < 𝔥}` is the image of `Set.Iio 𝔥.ord`. The hypotheses are
that this image is a shattering family (`IsShatteringFamily`) and that it has cardinality `𝔥`. The conclusion
is an indexed refining shattering family `A'` (`IsRefiningShatteringFamily`) with `A' ξ` refining `A ξ` for
every `ξ < 𝔥`. The glossary notion `Refines` is defined for arbitrary families, so the conclusion restores, for
both families at each index, that they are mad families of cardinality `𝔠` (as the book's use of refinement
requires); for the old families this is also given by the hypothesis.

The proof is by transfinite recursion along `𝔥`. At each index `η` the new family is a mad family of
cardinality `𝔠` refining the old family at `η` and all earlier new families, obtained from the imported
result Halbeisen 9.16 applied to the earlier new families together with the old family at `η`; that
application is licensed because the shattering number is infinite and the index is below it. The shattering
property of the new family is then read off the old one: a set shattered by an old member is shattered by
the new member refining it, since a mad family refining a mad family shatters every set that the latter
shatters.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- The infinite members of a mad family. -/
private lemma mem_infinite_of_mad {A : Set (Set ℕ)} (hA : IsMADFamily A) {b : Set ℕ} (hb : b ∈ A) :
    b.Infinite :=
  (hA.2.1.1 hb).2.1

/-- Distinct members of a mad family meet in finite sets. -/
private lemma inter_finite_of_mad {A : Set (Set ℕ)} (hA : IsMADFamily A) {a b : Set ℕ} (ha : a ∈ A)
    (hb : b ∈ A) (hne : a ≠ b) : (a ∩ b).Finite :=
  hA.2.1.2 a ha b hb hne

/-- Two members of a mad family whose intersection is infinite are equal. -/
private lemma eq_of_inter_infinite {A : Set (Set ℕ)} (hA : IsMADFamily A) {a b : Set ℕ} (ha : a ∈ A)
    (hb : b ∈ A) (h : (a ∩ b).Infinite) : a = b := by
  by_contra hne
  exact h (inter_finite_of_mad hA ha hb hne)

/-- If `x ∩ a` is infinite and `x \ b` is finite, then `a ∩ b` is infinite. -/
private lemma inter_infinite_of_almost {x a b : Set ℕ} (hxa : (x ∩ a).Infinite)
    (hxb : AlmostSubset x b) : (a ∩ b).Infinite := by
  intro hab
  refine hxa (Set.Finite.subset (Set.Finite.union hxb hab) ?_)
  intro z hz
  by_cases hzb : z ∈ b
  · exact Or.inr ⟨hz.2, hzb⟩
  · exact Or.inl ⟨hz.1, hzb⟩

/-- Every infinite set meets some member of a mad family in an infinite set. -/
private lemma exists_inter_infinite_mem {A : Set (Set ℕ)} (hA : IsMADFamily A) {y : Set ℕ}
    (hy : y.Infinite) : ∃ b ∈ A, (b ∩ y).Infinite := by
  by_contra hcon
  have hcon' : ∀ b ∈ A, (b ∩ y).Finite := fun b hb =>
    Set.not_infinite.mp (fun h => hcon ⟨b, hb, h⟩)
  have hyinf : y ∈ infSubsets (Set.univ : Set ℕ) := ⟨Set.subset_univ y, hy, Set.to_countable y⟩
  have hAD : IsAlmostDisjointFamily (insert y A) := by
    constructor
    · intro z hz
      rcases Set.mem_insert_iff.mp hz with hz' | hz'
      · rw [hz']
        exact hyinf
      · exact hA.2.1.1 hz'
    · intro z hz w hw hzw
      rcases Set.mem_insert_iff.mp hz with hz' | hz' <;>
        rcases Set.mem_insert_iff.mp hw with hw' | hw'
      · exact absurd (hz'.trans hw'.symm) hzw
      · show (z ∩ w).Finite
        rw [hz', Set.inter_comm]
        exact hcon' w hw'
      · show (z ∩ w).Finite
        rw [hw']
        exact hcon' z hz'
      · exact hA.2.1.2 z hz' w hw' hzw
  have heq := hA.2.2 (insert y A) hAD (Set.subset_insert y A)
  have hmem : y ∈ insert y A := Set.mem_insert y A
  rw [heq] at hmem
  exact hcon ⟨y, hmem, by rw [Set.inter_self]; exact hy⟩

/-- Let `A'` be a mad family refining `A`, and let `c ∈ A` with `x ∩ c` infinite. Then some member `b` of
`A'` has `x ∩ b` infinite and is almost contained in `c`. -/
private lemma exists_refine_inter {A' A : Set (Set ℕ)} (hA' : IsMADFamily A') (hA : IsMADFamily A)
    (hr : Refines A' A) {x c : Set ℕ} (hc : c ∈ A) (hxc : (x ∩ c).Infinite) :
    ∃ b ∈ A', (x ∩ b).Infinite ∧ AlmostSubset b c := by
  obtain ⟨b, hb, hby⟩ := exists_inter_infinite_mem hA' hxc
  obtain ⟨a0, ha0, hba0⟩ := hr b hb
  have hac : a0 = c := by
    by_contra hne
    have hsub : b ∩ (x ∩ c) ⊆ (b \ a0) ∪ (a0 ∩ c) := by
      intro z hz
      by_cases hza : z ∈ a0
      · exact Or.inr ⟨hza, hz.2.2⟩
      · exact Or.inl ⟨hz.1, hza⟩
    exact hby (Set.Finite.subset (Set.Finite.union hba0 (inter_finite_of_mad hA ha0 hc hne)) hsub)
  rw [hac] at hba0
  refine ⟨b, hb, ?_, hba0⟩
  have hsub : b ∩ (x ∩ c) ⊆ x ∩ b := fun z hz => ⟨hz.2.1, hz.1⟩
  exact Set.Infinite.mono hsub hby

/-- A mad family refining a mad family `A` shatters every set that `A` shatters. -/
private lemma shatters_of_refines {A' A : Set (Set ℕ)} (hA' : IsMADFamily A') (hA : IsMADFamily A)
    (hr : Refines A' A) {x : Set ℕ} (hs : Shatters A x) : Shatters A' x := by
  obtain ⟨a, ha, a', ha', hne, hxa, hxa'⟩ := hs
  obtain ⟨b, hb, hxb, hba⟩ := exists_refine_inter hA' hA hr ha hxa
  obtain ⟨b', hb', hxb', hba'⟩ := exists_refine_inter hA' hA hr ha' hxa'
  have hbb : b ≠ b' := by
    intro heq
    subst heq
    refine mem_infinite_of_mad hA' hb (Set.Finite.subset
      (Set.Finite.union (Set.Finite.union hba hba') (inter_finite_of_mad hA ha ha' hne)) ?_)
    intro z hz
    by_cases za : z ∈ a
    · by_cases za' : z ∈ a'
      · exact Or.inr ⟨za, za'⟩
      · exact Or.inl (Or.inr ⟨hz, za'⟩)
    · exact Or.inl (Or.inl ⟨hz, za⟩)
  exact ⟨b, hb, b', hb', hbb, hxb, hxb'⟩

/-- A shattering family is infinite. For a finite family of mad families one builds, by induction on the
family, an infinite set almost contained in some member of each member of the family; no member of the
family then shatters it. -/
private lemma isShatteringFamily_infinite {H : Set (Set (Set ℕ))} (hH : IsShatteringFamily H) :
    H.Infinite := by
  intro hfin
  have key : ∀ F : Set (Set (Set ℕ)), F.Finite → F ⊆ H →
      ∃ x : Set ℕ, x.Infinite ∧ ∀ B ∈ F, ∃ b ∈ B, AlmostSubset x b := by
    intro F hF
    induction F, hF using Set.Finite.induction_on with
    | empty =>
      intro _
      exact ⟨Set.univ, Set.infinite_univ, fun B hB => by simp at hB⟩
    | @insert B F hBF hFf ih =>
      intro hsub
      obtain ⟨x, hx, hxF⟩ := ih ((Set.subset_insert B F).trans hsub)
      have hBH : B ∈ H := hsub (Set.mem_insert B F)
      obtain ⟨b, hb, hbx⟩ := exists_inter_infinite_mem (hH.1 B hBH).1 hx
      refine ⟨b ∩ x, hbx, ?_⟩
      intro B' hB'
      rcases Set.mem_insert_iff.mp hB' with rfl | hB''
      · refine ⟨b, hb, ?_⟩
        exact Set.Finite.subset Set.finite_empty (fun z hz => absurd hz.1.1 hz.2)
      · obtain ⟨c, hc, hcs⟩ := hxF B' hB''
        exact ⟨c, hc, Set.Finite.subset hcs (fun z hz => ⟨hz.1.2, hz.2⟩)⟩
  obtain ⟨x, hx, hxH⟩ := key H hfin Subset.rfl
  have hxi : x ∈ infSubsets (Set.univ : Set ℕ) := ⟨Set.subset_univ x, hx, Set.to_countable x⟩
  obtain ⟨A, hA, a, ha, a', ha', hne, hxa, hxa'⟩ := hH.2 x hxi
  obtain ⟨b, hb, hxb⟩ := hxH A hA
  have h1 : a = b := eq_of_inter_infinite (hH.1 A hA).1 ha hb (inter_infinite_of_almost hxa hxb)
  have h2 : a' = b := eq_of_inter_infinite (hH.1 A hA).1 ha' hb (inter_infinite_of_almost hxa' hxb)
  exact hne (h1.trans h2.symm)

/-- The predicate that the recursion at `η` picks a witness for: a mad family of cardinality `𝔠`
refining the old family at `η` and each earlier new family. -/
private def SeqPred (A : Ordinal.{0} → Set (Set ℕ)) (η : Ordinal.{0})
    (F : (ξ : Ordinal.{0}) → ξ < η → Set (Set ℕ)) (M : Set (Set ℕ)) : Prop :=
  IsMADFamily M ∧ #M = Cardinal.continuum ∧ Refines M (A η) ∧ ∀ ξ (hξ : ξ < η), Refines M (F ξ hξ)

/-- The new family, defined by well-founded recursion, choosing a witness of `SeqPred` at each index. -/
private noncomputable def refiningSeq (A : Ordinal.{0} → Set (Set ℕ)) (η : Ordinal.{0}) : Set (Set ℕ) :=
  WellFounded.fix (wellFounded_lt (α := Ordinal.{0}))
    (fun η ih => Classical.epsilon (SeqPred A η ih)) η

private lemma refiningSeq_eq (A : Ordinal.{0} → Set (Set ℕ)) (η : Ordinal.{0}) :
    refiningSeq A η = Classical.epsilon (SeqPred A η (fun ξ _ => refiningSeq A ξ)) := by
  unfold refiningSeq
  rw [WellFounded.fix_eq]

/-- The recursion produces, at every index below `𝔥`, the required mad family. -/
private lemma refiningSeq_spec {A : Ordinal.{0} → Set (Set ℕ)}
    (hA : IsShatteringFamily (A '' Set.Iio shatteringNumber.ord))
    (hcard : #(A '' Set.Iio shatteringNumber.ord) = shatteringNumber) (η : Ordinal.{0}) :
    η < shatteringNumber.ord → IsMADFamily (refiningSeq A η) ∧
      #(refiningSeq A η) = Cardinal.continuum ∧ Refines (refiningSeq A η) (A η) ∧
      ∀ ξ < η, Refines (refiningSeq A η) (refiningSeq A ξ) := by
  have hinf : ℵ₀ ≤ shatteringNumber := by
    have h1 := Cardinal.infinite_iff.mp (Set.infinite_coe_iff.mpr (isShatteringFamily_infinite hA))
    rw [← hcard]
    exact h1
  induction η using WellFoundedLT.induction with
  | ind η ih =>
    intro hη
    have hAη := hA.1 (A η) ⟨η, Set.mem_Iio.mpr hη, rfl⟩
    have hex : ∃ M, SeqPred A η (fun ξ _ => refiningSeq A ξ) M := by
      let κ : Cardinal.{0} := (η + 1).card
      have hκ : κ < shatteringNumber := by
        have hκeq : κ = η.card + 1 := Ordinal.card_add_one η
        rw [hκeq]
        exact Cardinal.add_one_lt_of_lt hinf (Cardinal.lt_ord.mp hη)
      have he : #(Set.Iio κ.ord) = #(Set.Iio (η + 1)) := by
        rw [Ordinal.cardinalMk_Iio, Ordinal.cardinalMk_Iio, Cardinal.card_ord]
      obtain ⟨e⟩ := Cardinal.eq.mp he
      let B : Ordinal.{0} → Set (Set ℕ) := fun ζ =>
        if h : ζ < κ.ord then
          (if (e ⟨ζ, h⟩).1 < η then refiningSeq A (e ⟨ζ, h⟩).1 else A η)
        else A η
      have hB : ∀ ζ < κ.ord, IsMADFamily (B ζ) ∧ #(B ζ) = Cardinal.continuum := by
        intro ζ hζ
        have hBζ : B ζ = if (e ⟨ζ, hζ⟩).1 < η then refiningSeq A (e ⟨ζ, hζ⟩).1 else A η := by
          dsimp only [B]
          simp only [hζ, ↓reduceDIte]
        rw [hBζ]
        by_cases hp : (e ⟨ζ, hζ⟩).1 < η
        · simp only [hp, ↓reduceIte]
          have h := ih _ hp (hp.trans hη)
          exact ⟨h.1, h.2.1⟩
        · simp only [hp, ↓reduceIte]
          exact hAη
      obtain ⟨M, hM, hMc, hMr⟩ := exists_mad_refining_of_lt_shatteringNumber κ hκ B hB
      have hsurj : ∀ p : Ordinal.{0}, p < η + 1 → ∃ ζ, ∃ hζ : ζ < κ.ord, (e ⟨ζ, hζ⟩).1 = p := by
        intro p hp
        refine ⟨(e.symm ⟨p, hp⟩).1, (e.symm ⟨p, hp⟩).2, ?_⟩
        exact congrArg Subtype.val (e.apply_symm_apply ⟨p, hp⟩)
      refine ⟨M, hM, hMc, ?_, ?_⟩
      · obtain ⟨ζ, hζ, hpz⟩ := hsurj η (lt_add_one η)
        have hBζ : B ζ = A η := by
          dsimp only [B]
          simp only [hζ, ↓reduceDIte]
          simp [hpz]
        have h := hMr ζ hζ
        rw [hBζ] at h
        exact h
      · intro ξ hξ
        obtain ⟨ζ, hζ, hpz⟩ := hsurj ξ (hξ.trans (lt_add_one η))
        have hBζ : B ζ = refiningSeq A ξ := by
          dsimp only [B]
          simp only [hζ, ↓reduceDIte]
          simp [hpz, hξ]
        have h := hMr ζ hζ
        rw [hBζ] at h
        exact h
    have hsp := Classical.epsilon_spec hex
    rw [refiningSeq_eq A η]
    unfold SeqPred at hsp
    exact ⟨hsp.1, hsp.2.1, hsp.2.2.1, hsp.2.2.2⟩

/-- Halbeisen 9.17. Let `A` be a family of families of subsets of `ℕ`, indexed by the ordinals below the
shattering number `𝔥`, whose image is a shattering family of cardinality `𝔥`. Under these assumptions,
an indexed refining shattering family `A'` with the same index range exists, in which each `A' ξ` refines
the corresponding `A ξ` for every index `ξ < 𝔥`; the old and new families are mad of cardinality `𝔠`. -/
theorem exists_refining_shattering_family_refining (A : Ordinal.{0} → Set (Set ℕ))
    (hA : IsShatteringFamily (A '' Set.Iio shatteringNumber.ord))
    (hcard : #(A '' Set.Iio shatteringNumber.ord) = shatteringNumber) :
    ∃ A' : Ordinal.{0} → Set (Set ℕ), IsRefiningShatteringFamily shatteringNumber A' ∧
      ∀ ξ < shatteringNumber.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum ∧
        Refines (A' ξ) (A ξ) := by
  have hspec := refiningSeq_spec hA hcard
  refine ⟨refiningSeq A, ?_, ?_⟩
  · unfold IsRefiningShatteringFamily
    refine ⟨fun ξ hξ => ⟨(hspec ξ hξ).1, (hspec ξ hξ).2.1⟩, ?_, ?_⟩
    · intro x hx
      obtain ⟨_, ⟨ξ0, hξ0, rfl⟩, hs⟩ := hA.2 x hx
      have hξ0' : ξ0 < shatteringNumber.ord := Set.mem_Iio.mp hξ0
      exact ⟨ξ0, hξ0', shatters_of_refines (hspec ξ0 hξ0').1 (hA.1 _ ⟨ξ0, hξ0, rfl⟩).1
        (hspec ξ0 hξ0').2.2.1 hs⟩
    · intro ξ _ ξ' hξ' hlt
      exact (hspec ξ' hξ').2.2.2 ξ hlt
  · intro ξ hξ
    exact ⟨(hA.1 _ ⟨ξ, Set.mem_Iio.mpr hξ, rfl⟩).1, (hA.1 _ ⟨ξ, Set.mem_Iio.mpr hξ, rfl⟩).2,
      (hspec ξ hξ).2.2.1⟩

end Halbeisen
