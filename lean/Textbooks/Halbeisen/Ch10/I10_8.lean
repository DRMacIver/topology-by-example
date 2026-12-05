/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10
import Halbeisen.Ch10.I10_1
import Halbeisen.Ch10.I10_2
import Halbeisen.Ch10.I10_4
import Halbeisen.Ch10.I10_5
import Halbeisen.Ch10.I10_7

/-!
# Halbeisen 10.8: the generalised Suslin operation preserves complete Ramsey sets

Item 10.8 says that when the cardinal `κ` is infinite and smaller than the shattering number `𝔥`, and
each set `Q_s`, indexed by a finite sequence `s` of elements of a set of size `κ`, is a subfamily of
`[ω]^ω` that is completely Ramsey, then the family obtained from the `Q_s` by the generalised Suslin
operation `𝒜_κ` is completely Ramsey too. The statement is one theorem. The index set `seq(κ)` is
encoded as the finite lists over a type `α` of cardinality `κ`, as in the glossary, and the family of
the `Q_s` is a function `Q` on such lists. The standing hypothesis `Q_s ⊆ [ω]^ω` of the book is an
explicit hypothesis, because the glossary predicate for completely Ramsey sets does not require it. The
conclusion also records that the resulting family lies in `[ω]^ω`, which the book takes for granted.

The proof follows the book's argument. For each finite sequence `s` the Suslin operation of the
subfamilies below `s` is approximated from above by a completely Ramsey set inside `Q_s` whose
completely Ramsey subsets outside that operation are null (the earlier result of this chapter that
the book reaches as Proposition 10.7). The difference between the outer set and the Suslin operation
is then covered by the sets of points that leave the approximation at a single node. There are as many
such nodes as there are finite sequences, fewer than `𝔥` of them, and `𝔥` is the additivity of the
ideal of null sets, so the difference is null. The Baire-property and null-set facts used here are the
earlier results of this chapter, and no part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- A point lies in the generalised Suslin operation exactly when it is witnessed by an infinite sequence. -/
private theorem mem_generalisedSuslin_aux {α : Type} (Q : List α → Set (Set ℕ)) (x : Set ℕ) :
    x ∈ generalisedSuslin Q ↔ ∃ f : ℕ → α, ∀ n : ℕ, x ∈ Q (seqPrefix f n) := by
  simp only [generalisedSuslin, Set.mem_iUnion, Set.mem_iInter]

/-- The empty prefix of a sequence is the empty list. -/
private theorem seqPrefix_zero_aux {α : Type} (f : ℕ → α) : seqPrefix f 0 = [] := by
  simp [seqPrefix]

/-- A prefix of length `n + 1` is the prefix of length `n` followed by the term `f n`. -/
private theorem seqPrefix_succ_aux {α : Type} (f : ℕ → α) (n : ℕ) :
    seqPrefix f (n + 1) = seqPrefix f n ++ [f n] := by
  unfold seqPrefix
  rw [List.ofFn_succ', List.concat_eq_append]
  simp

/-- A prefix of length `n + 1` is the first term followed by the prefix of the shifted sequence. -/
private theorem seqPrefix_succ_cons_aux {α : Type} (f : ℕ → α) (n : ℕ) :
    seqPrefix f (n + 1) = f 0 :: seqPrefix (fun k => f (k + 1)) n := by
  simp [seqPrefix, List.ofFn_succ]

/-- The generalised Suslin operation of a family of subsets of `[ω]^ω` lies in `[ω]^ω`. -/
private theorem generalisedSuslin_subset_infSubsets_aux {α : Type} (Q : List α → Set (Set ℕ))
    (hQ : ∀ s : List α, Q s ⊆ infSubsets (Set.univ : Set ℕ)) :
    generalisedSuslin Q ⊆ infSubsets (Set.univ : Set ℕ) := by
  intro x hx
  obtain ⟨f, hf⟩ := (mem_generalisedSuslin_aux Q x).1 hx
  exact hQ _ (hf 0)

/-- The generalised Suslin operation of the family below `t` lies inside the set attached to `t`. -/
private theorem generalisedSuslin_below_subset_aux {α : Type} (Q : List α → Set (Set ℕ)) (t : List α) :
    generalisedSuslin (fun u => Q (t ++ u)) ⊆ Q t := by
  intro x hx
  obtain ⟨f, hf⟩ := (mem_generalisedSuslin_aux _ x).1 hx
  simpa [seqPrefix_zero_aux] using hf 0

/-- The generalised Suslin operation of the family below `t` is the union, over the next term `a`, of the
operations of the families below `t ++ [a]`. Only the inclusion into the union is needed. -/
private theorem generalisedSuslin_below_subset_iUnion_aux {α : Type} (Q : List α → Set (Set ℕ))
    (t : List α) :
    generalisedSuslin (fun u => Q (t ++ u)) ⊆
      ⋃ a : α, generalisedSuslin (fun u => Q ((t ++ [a]) ++ u)) := by
  intro x hx
  obtain ⟨f, hf⟩ := (mem_generalisedSuslin_aux _ x).1 hx
  refine Set.mem_iUnion.2 ⟨f 0, (mem_generalisedSuslin_aux _ x).2 ⟨fun k => f (k + 1), fun n => ?_⟩⟩
  have h := hf (n + 1)
  rw [seqPrefix_succ_cons_aux] at h
  simpa [List.append_assoc] using h

/-- Binary intersections of sets with the Baire property have the Baire property. -/
private theorem hasBaireProperty_inter_aux {X : Type} [TopologicalSpace X] {A B : Set X}
    (hA : HasBaireProperty A) (hB : HasBaireProperty B) : HasBaireProperty (A ∩ B) := by
  let F : ℕ → Set X := fun n => if n = 0 then A else B
  have hF : ∀ n, HasBaireProperty (F n) := by
    intro n
    by_cases h : n = 0
    · simpa [F, h] using hA
    · simpa [F, h] using hB
  have heq : (⋂ n, F n) = A ∩ B := by
    ext x
    constructor
    · intro hx
      exact ⟨by simpa [F] using Set.mem_iInter.1 hx 0, by simpa [F] using Set.mem_iInter.1 hx 1⟩
    · rintro ⟨ha, hb⟩
      refine Set.mem_iInter.2 fun n => ?_
      by_cases h : n = 0
      · simpa [F, h] using ha
      · simpa [F, h] using hb
  rw [← heq]
  exact hasBaireProperty_iInter F hF

/-- Intersections of completely Ramsey subsets of `[ω]^ω` are completely Ramsey. -/
private theorem isCompletelyRamsey_inter_aux {C D : Set (Set ℕ)}
    (hC : C ⊆ infSubsets (Set.univ : Set ℕ)) (hD : D ⊆ infSubsets (Set.univ : Set ℕ))
    (hCR : IsCompletelyRamsey C) (hDR : IsCompletelyRamsey D) :
    IsCompletelyRamsey (C ∩ D) := by
  have hBP : HasBaireProperty (ellentuckSet (C ∩ D)) := by
    have heq : ellentuckSet (C ∩ D) = ellentuckSet C ∩ ellentuckSet D := by
      ext x
      rfl
    rw [heq]
    exact hasBaireProperty_inter_aux ((hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey C hC).2 hCR)
      ((hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey D hD).2 hDR)
  exact (hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey (C ∩ D) (fun x hx => hC hx.1)).1 hBP

/-- The complement of a completely Ramsey subset of `[ω]^ω`, taken inside `[ω]^ω`, is completely Ramsey. -/
private theorem isCompletelyRamsey_compl_aux {C : Set (Set ℕ)}
    (hC : C ⊆ infSubsets (Set.univ : Set ℕ)) (hCR : IsCompletelyRamsey C) :
    IsCompletelyRamsey (infSubsets (Set.univ : Set ℕ) \ C) := by
  have hBP := hasBaireProperty_compl ((hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey C hC).2 hCR)
  have heq : ellentuckSet (infSubsets (Set.univ : Set ℕ) \ C) = (ellentuckSet C)ᶜ := by
    ext x
    have hx : Subtype.val x ∈ infSubsets (Set.univ : Set ℕ) :=
      (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, x.2⟩
    simp only [ellentuckSet, Set.mem_ofPred_eq, Set.mem_compl_iff, Set.mem_sdiff]
    exact ⟨fun h => h.2, fun h => ⟨hx, h⟩⟩
  refine (hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey
    (infSubsets (Set.univ : Set ℕ) \ C) (fun x hx => hx.1)).1 ?_
  rw [heq]
  exact hBP

/-- Halbeisen 10.8. Let `κ` be an infinite cardinal below the shattering number `𝔥`, and let `α` be a
type of cardinality `κ`. For each finite sequence `s` over `α` let `Q s` be a subfamily of `[ω]^ω` that
is completely Ramsey. Then the generalised Suslin operation applied to the `Q s` gives a subfamily of
`[ω]^ω` that is completely Ramsey. -/
theorem generalisedSuslin_isCompletelyRamsey_of_lt_shatteringNumber
    (κ : Cardinal.{0}) (hκinf : Cardinal.aleph0 ≤ κ) (hκh : κ < shatteringNumber)
    (α : Type) (hα : Cardinal.mk α = κ)
    (Q : List α → Set (Set ℕ))
    (hQsub : ∀ s : List α, Q s ⊆ infSubsets (Set.univ : Set ℕ))
    (hQ : ∀ s : List α, IsCompletelyRamsey (Q s)) :
    generalisedSuslin Q ⊆ infSubsets (Set.univ : Set ℕ) ∧
      IsCompletelyRamsey (generalisedSuslin Q) := by
  classical
  have hinf : Infinite α := Cardinal.infinite_iff.2 (by rw [hα]; exact hκinf)
  have : Nonempty α := Infinite.nonempty α
  have hcardList : #(List α) = κ := by rw [Cardinal.mk_list_eq_mk α, hα]
  have hcardα : #α < shatteringNumber := by rw [hα]; exact hκh
  -- Step 1: completely Ramsey supersets (the earlier result of this chapter, Proposition 10.7).
  have hC0 : ∀ t : List α, ∃ C : Set (Set ℕ),
      generalisedSuslin (fun u => Q (t ++ u)) ⊆ C ∧ C ⊆ infSubsets (Set.univ : Set ℕ) ∧
        HasBaireProperty (ellentuckSet C) ∧
        ∀ Z : Set (Set ℕ), Z ⊆ C \ generalisedSuslin (fun u => Q (t ++ u)) →
          HasBaireProperty (ellentuckSet Z) → IsMeagreSet (ellentuckSet Z) :=
    fun t => exists_superset_baireProperty_of_subset _
      (generalisedSuslin_subset_infSubsets_aux _ fun u => hQsub _)
  choose C0 hC0A hC0sub hC0BP hC0null using hC0
  have hC0CR : ∀ t, IsCompletelyRamsey (C0 t) := fun t =>
    (hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey (C0 t) (hC0sub t)).1 (hC0BP t)
  -- Step 2: the sets C t, completely Ramsey, inside Q t, containing the Suslin operation below t.
  obtain ⟨C, hCdef⟩ : ∃ C : List α → Set (Set ℕ), ∀ t, C t = C0 t ∩ Q t :=
    ⟨fun t => C0 t ∩ Q t, fun t => rfl⟩
  have hCA : ∀ t : List α, generalisedSuslin (fun u => Q (t ++ u)) ⊆ C t := fun t x hx => by
    rw [hCdef]
    exact ⟨hC0A t hx, generalisedSuslin_below_subset_aux Q t hx⟩
  have hCsub : ∀ t, C t ⊆ infSubsets (Set.univ : Set ℕ) := fun t x hx => by
    rw [hCdef] at hx
    exact hC0sub t hx.1
  have hCQ : ∀ t, C t ⊆ Q t := fun t x hx => by
    rw [hCdef] at hx
    exact hx.2
  have hCC0 : ∀ t, C t ⊆ C0 t := fun t x hx => by
    rw [hCdef] at hx
    exact hx.1
  have hCR : ∀ t, IsCompletelyRamsey (C t) := fun t => by
    rw [hCdef]
    exact isCompletelyRamsey_inter_aux (hC0sub t) (hQsub t) (hC0CR t) (hQ t)
  have hCP : ∀ (t : List α) (Z : Set (Set ℕ)), Z ⊆ C t \ generalisedSuslin (fun u => Q (t ++ u)) →
      IsCompletelyRamsey Z → IsCompletelyRamseyNull Z := by
    intro t Z hZ hZcr
    have hZ0 : Z ⊆ C0 t \ generalisedSuslin (fun u => Q (t ++ u)) := fun x hx =>
      ⟨hCC0 t (hZ hx).1, (hZ hx).2⟩
    have hZinf : Z ⊆ infSubsets (Set.univ : Set ℕ) := fun x hx => hC0sub t (hZ0 hx).1
    have hBP := (hasBaireProperty_ellentuckSet_iff_isCompletelyRamsey Z hZinf).2 hZcr
    exact (isNowhereDenseSet_ellentuckSet_iff_isCompletelyRamseyNull Z hZinf).1
      ((isMeagreSet_ellentuckSet_iff_isNowhereDenseSet Z hZinf).1 (hC0null t Z hZ0 hBP))
  -- Step 3: the sets S t of points that leave the approximation at the node t.
  obtain ⟨S, hSdef⟩ : ∃ S : List α → Set (Set ℕ),
      ∀ t, S t = C t ∩ (infSubsets (Set.univ : Set ℕ) \ ⋃ a : α, C (t ++ [a])) :=
    ⟨fun t => C t ∩ (infSubsets (Set.univ : Set ℕ) \ ⋃ a : α, C (t ++ [a])), fun t => rfl⟩
  have hUsub : ∀ t, (⋃ a : α, C (t ++ [a])) ⊆ infSubsets (Set.univ : Set ℕ) := fun t =>
    Set.iUnion_subset fun a => hCsub _
  have hUCR : ∀ t, IsCompletelyRamsey (⋃ a : α, C (t ++ [a])) := by
    intro t
    have h := isCompletelyRamsey_sUnion_of_card_lt_shatteringNumber
      (𝒞 := Set.range fun a : α => C (t ++ [a]))
      (by
        rintro _ ⟨a, rfl⟩
        exact ⟨hCsub _, hCR _⟩)
      (lt_of_le_of_lt Cardinal.mk_range_le hcardα)
    rwa [Set.sUnion_range] at h
  have hSCR : ∀ t, IsCompletelyRamsey (S t) := fun t => by
    rw [hSdef]
    exact isCompletelyRamsey_inter_aux (hCsub t) (fun x hx => hx.1) (hCR t)
      (isCompletelyRamsey_compl_aux (hUsub t) (hUCR t))
  have hSsub : ∀ t, S t ⊆ C t \ generalisedSuslin (fun u => Q (t ++ u)) := by
    intro t x hx
    rw [hSdef] at hx
    refine ⟨hx.1, fun hxA => ?_⟩
    obtain ⟨a, ha⟩ := Set.mem_iUnion.1 (generalisedSuslin_below_subset_iUnion_aux Q t hxA)
    exact hx.2.2 (Set.mem_iUnion.2 ⟨a, hCA (t ++ [a]) ha⟩)
  -- Step 4: the points of C [] outside the Suslin operation lie in the union of the S t.
  have hdesc : C [] \ generalisedSuslin Q ⊆ ⋃ t, S t := by
    intro x hx
    obtain ⟨hxC, hxA⟩ := hx
    by_contra hxS
    have hstep : ∀ t : List α, ∃ a : α, x ∈ C t → x ∈ C (t ++ [a]) := by
      intro t
      by_cases ht : x ∈ C t
      · have hnS : x ∉ S t := fun h => hxS (Set.mem_iUnion.2 ⟨t, h⟩)
        rw [hSdef] at hnS
        have hU : x ∈ ⋃ a : α, C (t ++ [a]) := by
          by_contra hU
          exact hnS ⟨ht, hCsub t ht, hU⟩
        obtain ⟨a, ha⟩ := Set.mem_iUnion.1 hU
        exact ⟨a, fun _ => ha⟩
      · exact ⟨Classical.arbitrary α, fun h => absurd h ht⟩
    choose g hg using hstep
    obtain ⟨L, hL0, hLs⟩ : ∃ L : ℕ → List α, L 0 = [] ∧ ∀ n, L (n + 1) = L n ++ [g (L n)] :=
      ⟨fun n => Nat.rec [] (fun _ ℓ => ℓ ++ [g ℓ]) n, rfl, fun n => rfl⟩
    obtain ⟨f, hf⟩ : ∃ f : ℕ → α, ∀ k, f k = g (L k) := ⟨fun k => g (L k), fun k => rfl⟩
    have hseq : ∀ n, seqPrefix f n = L n := by
      intro n
      induction n with
      | zero => rw [seqPrefix_zero_aux, hL0]
      | succ n ih => rw [seqPrefix_succ_aux, ih, hf n, hLs]
    have hmem : ∀ n, x ∈ C (L n) := by
      intro n
      induction n with
      | zero => rw [hL0]; exact hxC
      | succ n ih => rw [hLs]; exact hg _ ih
    exact hxA ((mem_generalisedSuslin_aux Q x).2 ⟨f, fun n => by
      rw [hseq n]
      exact hCQ _ (hmem n)⟩)
  -- Step 5: the union of the S t is null, since there are fewer than 𝔥 of them.
  have hfam : Set.range S ⊆ ramseyNullIdeal := by
    rintro _ ⟨t, rfl⟩
    rw [mem_ramseyNullIdeal]
    exact ⟨fun x hx => hCsub t ((hSsub t hx).1), hCP t (S t) (hSsub t) (hSCR t)⟩
  have hSnull : IsCompletelyRamseyNull (⋃ t, S t) := by
    have hU : ⋃ t, S t ∈ ramseyNullIdeal := by
      by_contra hU
      have hU' : ⋃₀ (Set.range S) ∉ ramseyNullIdeal := by
        rw [Set.sUnion_range]
        exact hU
      have hle := ramseyNullAdditivity_le_of_witness hfam hU'
      have hcard : #(Set.range S) < shatteringNumber := by
        calc #(Set.range S) ≤ #(List α) := Cardinal.mk_range_le
          _ = κ := hcardList
          _ < shatteringNumber := hκh
      rw [ramseyNullAdditivity_eq_shatteringNumber] at hle
      exact absurd hle (not_le.2 hcard)
    exact (mem_ramseyNullIdeal.1 hU).2
  -- Step 6: the difference C [] \ A is null, hence completely Ramsey, and A is recovered from C [].
  have hNnull : IsCompletelyRamseyNull (C [] \ generalisedSuslin Q) := by
    intro s x hx
    obtain ⟨y, hy, hdisj⟩ := hSnull s x hx
    refine ⟨y, hy, Set.eq_empty_of_subset_empty ?_⟩
    intro z hz
    have hz' : z ∈ basicOpen s y ∩ ⋃ t, S t := ⟨hz.1, hdesc hz.2⟩
    rw [hdisj] at hz'
    simp at hz'
  have hNsub : C [] \ generalisedSuslin Q ⊆ infSubsets (Set.univ : Set ℕ) := fun x hx =>
    hCsub [] hx.1
  have hA0 : generalisedSuslin Q ⊆ C [] := hCA []
  have hAeq : generalisedSuslin Q =
      C [] ∩ (infSubsets (Set.univ : Set ℕ) \ (C [] \ generalisedSuslin Q)) := by
    ext x
    constructor
    · intro hx
      exact ⟨hA0 hx, generalisedSuslin_subset_infSubsets_aux Q hQsub hx, fun h => h.2 hx⟩
    · rintro ⟨hC, -, hn⟩
      by_contra hA
      exact hn ⟨hC, hA⟩
  refine ⟨generalisedSuslin_subset_infSubsets_aux Q hQsub, ?_⟩
  rw [hAeq]
  exact isCompletelyRamsey_inter_aux (hCsub []) (fun x hx => hx.1) (hCR [])
    (isCompletelyRamsey_compl_aux hNsub hNnull.isCompletelyRamsey)

end Halbeisen
