/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ramsey_not_completely_ramsey: a Ramsey family need not be completely Ramsey

The item says that the converse of the preceding implication fails: some family of subsets of `ω` has the Ramsey
property but is not completely Ramsey. The book leaves the example to the reader, so the item asserts only an
existence claim and exhibits no particular family. The Lean statement says that there is a family `A` of infinite
subsets of `ω`, with `A ⊆ [ω]^ω`, that has the Ramsey property (`HasRamseyProperty`, Chapter 4) and is not completely
Ramsey (`IsCompletelyRamsey`, Chapter 10).

The restriction `A ⊆ [ω]^ω` is the standing condition on the families to which the completely Ramsey notion applies.
The glossary predicate `IsCompletelyRamsey` does not carry it, so it is stated explicitly in the conclusion, as the
glossary's restoration rule requires. Without it, a family containing finite sets could be used as a counterexample
for a reason unrelated to the book's notion. No degenerate-case hypothesis is added.

The book's sentence is a claim about its own preceding definitions and does not depend on other items. Nothing in
the item is deferred. The witness is built from a family without the Ramsey property on an infinite set, which exists
by a transfinite diagonal construction: at each stage two fresh infinite sets are assigned to opposite sides, and the
family is then transported to the odd numbers by a coding map.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/



namespace Halbeisen

open Set Cardinal

/-- Two distinct points of a set of full cardinality can be chosen outside any set of smaller cardinality. -/
private theorem exists_two_outside {Y : Type} [Infinite Y] (S P : Set Y) (hS : #↥S = #Y) (hP : #P < #Y) :
    ∃ a b : Y, a ≠ b ∧ a ∈ S \ P ∧ b ∈ S \ P := by
  by_contra hno
  have hsub : (S \ P).Subsingleton := by
    intro a ha b hb
    by_contra hab
    exact hno ⟨a, b, hab, ha, hb⟩
  have h1 : #↥(S \ P) ≤ 1 := mk_le_one_iff_set_subsingleton.2 hsub
  have hY : ℵ₀ ≤ #Y := aleph0_le_mk Y
  have h2 : S ⊆ P ∪ (S \ P) := by
    intro x hx
    by_cases hxP : x ∈ P
    · exact Or.inl hxP
    · exact Or.inr ⟨hx, hxP⟩
  have h3 : #↥S ≤ #P + #↥(S \ P) := (mk_le_mk_of_subset h2).trans (mk_union_le P (S \ P))
  have h4 : #↥(S \ P) < #Y := h1.trans_lt (one_lt_aleph0.trans_le hY)
  have h5 : #P + #↥(S \ P) < #Y := add_lt_of_lt hY hP h4
  have h6 : #↥S < #Y := h3.trans_lt h5
  rw [hS] at h6
  exact lt_irrefl _ h6

/-- A transfinite diagonal construction: a set `B` meeting and missing every `S i` when each `S i` has the full
cardinality of `Y` and the index set has cardinality at most that of `Y`. -/
private theorem exists_bernstein {Y ι : Type} [Infinite Y] (S : ι → Set Y) (hS : ∀ i, #↥(S i) = #Y)
    (hι : #ι ≤ #Y) : ∃ B : Set Y, ∀ i, (S i ∩ B).Nonempty ∧ (S i \ B).Nonempty := by
  obtain ⟨r, hwo, hord⟩ := Cardinal.exists_ord_eq ι
  have hwf : WellFounded r := hwo.wf
  have hY : ℵ₀ ≤ #Y := aleph0_le_mk Y
  have hpred : ∀ i, #{j // r j i} < #ι := fun i => by
    rw [← Ordinal.card_typein]
    exact Cardinal.card_typein_lt i hord
  -- the points already committed before stage `i`
  let Pset : (i : ι) → (∀ j, r j i → Y × Y) → Set Y := fun i ih =>
    {y | ∃ j, ∃ hj : r j i, (ih j hj).1 = y ∨ (ih j hj).2 = y}
  have hPcard : ∀ (i : ι) (ih : ∀ j, r j i → Y × Y), #↥(Pset i ih) < #Y := by
    intro i ih
    let g : {j // r j i} × Fin 2 → Y := fun p =>
      if p.2 = 0 then (ih p.1.1 p.1.2).1 else (ih p.1.1 p.1.2).2
    have hsub : Pset i ih ⊆ Set.range g := by
      rintro y ⟨j, hj, hy | hy⟩
      · exact ⟨(⟨j, hj⟩, 0), by simp [g, hy]⟩
      · exact ⟨(⟨j, hj⟩, 1), by simp [g, hy]⟩
    have h1 : #↥(Pset i ih) ≤ #↥(Set.range g) := mk_le_mk_of_subset hsub
    have h2 : #↥(Set.range g) ≤ #({j // r j i} × Fin 2) := mk_range_le
    have h2Y : (2 : Cardinal) < #Y := lt_of_lt_of_le ofNat_lt_aleph0 hY
    have h3 : #({j // r j i} × Fin 2) < #Y := by
      rw [mk_prod, mk_fin, lift_id, lift_id]
      exact mul_lt_of_lt hY (lt_of_lt_of_le (hpred i) hι) h2Y
    exact (h1.trans h2).trans_lt h3
  have hstep : ∀ (i : ι) (ih : ∀ j, r j i → Y × Y),
      ∃ p : Y × Y, p.1 ∈ S i \ Pset i ih ∧ p.2 ∈ S i \ Pset i ih ∧ p.1 ≠ p.2 := by
    intro i ih
    obtain ⟨a, b, hne, ha, hb⟩ := exists_two_outside (S i) (Pset i ih) (hS i) (hPcard i ih)
    exact ⟨(a, b), ha, hb, hne⟩
  choose step hstepspec using hstep
  let F : ι → Y × Y := fun i => WellFounded.fix hwf (fun i ih => step i ih) i
  have hF_eq : ∀ i, F i = step i (fun j _ => F j) := fun i => WellFounded.fix_eq hwf _ i
  have hFspec : ∀ i, (F i).1 ∈ S i \ Pset i (fun j _ => F j) ∧
      (F i).2 ∈ S i \ Pset i (fun j _ => F j) ∧ (F i).1 ≠ (F i).2 := by
    intro i
    have h := hstepspec i (fun j _ => F j)
    rw [← hF_eq i] at h
    exact h
  have hdist : ∀ i j, (F j).1 = (F i).2 → False := by
    intro i j hji
    rcases trichotomous_of r j i with hr | rfl | hr
    · exact (hFspec i).2.1.2 ⟨j, hr, Or.inl hji⟩
    · exact (hFspec j).2.2 hji
    · exact (hFspec j).1.2 ⟨i, hr, Or.inr hji.symm⟩
  refine ⟨{y | ∃ i, (F i).1 = y}, fun i => ⟨⟨(F i).1, (hFspec i).1.1, i, rfl⟩,
    ⟨(F i).2, (hFspec i).2.1.1, ?_⟩⟩⟩
  rintro ⟨j, hj⟩
  exact hdist i j hj

/-- The number of infinite subsets of an infinite set of naturals is the continuum. -/
private theorem card_infSubsets_eq {h : Set ℕ} (hh : h.Infinite) :
    #↥(infSubsets h) = #(Set ℕ) := by
  obtain ⟨f, hfh, hfinj⟩ : ∃ f : ℕ → ℕ, (∀ m, f m ∈ h) ∧ Function.Injective f :=
    ⟨fun m => (hh.natEmbedding h m : ℕ), fun m => (hh.natEmbedding h m).2,
      Subtype.val_injective.comp (hh.natEmbedding h).injective⟩
  have hodd : (Set.range (fun m : ℕ => 2 * m + 1)).Infinite :=
    Set.infinite_range_of_injective (fun a b hab => by have h' : 2 * a + 1 = 2 * b + 1 := hab; omega)
  let Φ : Set ℕ → Set ℕ := fun x =>
    f '' ((fun m : ℕ => 2 * m) '' x ∪ Set.range (fun m : ℕ => 2 * m + 1))
  have hΦ : ∀ x, Φ x ∈ infSubsets h := by
    intro x
    have hU : ((fun m : ℕ => 2 * m) '' x ∪ Set.range (fun m : ℕ => 2 * m + 1)).Infinite :=
      Set.Infinite.mono subset_union_right hodd
    refine (mem_infSubsets_nat _ _).2 ⟨?_, Set.Infinite.image hfinj.injOn hU⟩
    rintro _ ⟨m, -, rfl⟩
    exact hfh m
  have hinj : Function.Injective Φ := by
    intro x y hxy
    have hU : (fun m : ℕ => 2 * m) '' x ∪ Set.range (fun m : ℕ => 2 * m + 1) =
        (fun m : ℕ => 2 * m) '' y ∪ Set.range (fun m : ℕ => 2 * m + 1) :=
      Set.image_injective.mpr hfinj hxy
    have key : ∀ (z : Set ℕ) (m : ℕ),
        2 * m ∈ (fun m : ℕ => 2 * m) '' z ∪ Set.range (fun m : ℕ => 2 * m + 1) ↔ m ∈ z := by
      intro z m
      constructor
      · rintro (⟨k, hk, hkm⟩ | ⟨k, hk⟩)
        · dsimp only at hkm
          have : k = m := by omega
          exact this ▸ hk
        · dsimp only at hk
          omega
      · intro hm
        exact Or.inl ⟨m, hm, rfl⟩
    ext m
    rw [← key x m, ← key y m, hU]
  apply le_antisymm
  · exact mk_set_le _
  · exact mk_le_of_injective (f := fun x : Set ℕ => (⟨Φ x, hΦ x⟩ : ↥(infSubsets h)))
      (fun x y hxy => hinj (congrArg Subtype.val hxy))

/-- There is a family of infinite subsets of `ω` meeting, inside every `[h]^ω`, both itself and its complement. -/
private theorem exists_nonramsey_family :
    ∃ B : Set (Set ℕ), B ⊆ infSubsets (univ : Set ℕ) ∧
      ∀ w ∈ infSubsets (univ : Set ℕ), (infSubsets w ∩ B).Nonempty ∧ (infSubsets w \ B).Nonempty := by
  have hmono : ∀ w x : Set ℕ, x ∈ infSubsets w → x ∈ infSubsets (univ : Set ℕ) := fun w x hx =>
    (mem_infSubsets_nat _ _).2 ⟨subset_univ _, ((mem_infSubsets_nat _ _).1 hx).2⟩
  have hS : ∀ i : ↥(infSubsets (univ : Set ℕ)), #↥(infSubsets i.1) = #(Set ℕ) := fun i =>
    card_infSubsets_eq ((mem_infSubsets_nat _ _).1 i.2).2
  have hι : #(↥(infSubsets (univ : Set ℕ))) ≤ #(Set ℕ) :=
    mk_le_of_injective (f := Subtype.val) Subtype.val_injective
  obtain ⟨B₀, hB₀⟩ := exists_bernstein (fun i : ↥(infSubsets (univ : Set ℕ)) => infSubsets i.1) hS hι
  refine ⟨B₀ ∩ infSubsets (univ : Set ℕ), inter_subset_right, fun w hw => ?_⟩
  obtain ⟨⟨u, hu1, hu2⟩, ⟨u', hu'1, hu'2⟩⟩ := hB₀ ⟨w, hw⟩
  exact ⟨⟨u, hu1, hu2, hmono w u hu1⟩, ⟨u', hu'1, fun hmem => hu'2 hmem.1⟩⟩

/-- Halbeisen 10.S.ramsey_not_completely_ramsey. Some family of infinite subsets of `ω` has the Ramsey property
but is not completely Ramsey. -/
theorem exists_ramsey_not_completely_ramsey :
    ∃ A : Set (Set ℕ), A ⊆ infSubsets (univ : Set ℕ) ∧ HasRamseyProperty A ∧ ¬ IsCompletelyRamsey A := by
  obtain ⟨B, hBsub, hBnon⟩ := exists_nonramsey_family
  have hf2 : Function.Injective (fun m : ℕ => 2 * m + 1) := fun a b hab => by
    have h' : 2 * a + 1 = 2 * b + 1 := hab
    omega
  refine ⟨{z | z ∈ infSubsets (univ : Set ℕ) ∧ (fun m : ℕ => 2 * m + 1) ⁻¹' z ∈ B}, fun z hz => hz.1, ?_, ?_⟩
  · have hev : (Set.range (fun m : ℕ => 2 * m)).Infinite :=
      Set.infinite_range_of_injective (fun a b hab => by have h' : 2 * a = 2 * b := hab; omega)
    refine ⟨Set.range (fun m : ℕ => 2 * m), (mem_infSubsets_nat _ _).2 ⟨?_, hev⟩, 0,
      fun x hx => (ramseyColouring_eq_zero_iff _ x).2 ?_⟩
    · rintro _ ⟨m, rfl⟩
      exact Set.mem_univ _
    · rintro ⟨-, hmem⟩
      have hpre : (fun m : ℕ => 2 * m + 1) ⁻¹' x = ∅ := by
        ext n
        simp only [mem_preimage, mem_empty_iff_false, iff_false]
        intro hn
        obtain ⟨m, hm⟩ := ((mem_infSubsets_nat _ _).1 hx).1 hn
        dsimp only at hm
        omega
      have hinf := ((mem_infSubsets_nat _ _).1 (hBsub hmem)).2
      rw [hpre] at hinf
      exact hinf Set.finite_empty
  · intro hC
    have hodd : (Set.range (fun m : ℕ => 2 * m + 1)).Infinite :=
      Set.infinite_range_of_injective hf2
    obtain ⟨y, hy, hcase⟩ := hC ∅ (Set.range (fun m : ℕ => 2 * m + 1))
      ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hodd⟩, by simp⟩
    obtain ⟨hyodd, hyinf⟩ := (mem_infSubsets_nat _ _).1 hy
    have hwinf : ((fun m : ℕ => 2 * m + 1) ⁻¹' y).Infinite := by
      intro hfin
      apply hyinf
      apply Set.Finite.subset (hfin.image (fun m : ℕ => 2 * m + 1))
      intro z hz
      obtain ⟨n, rfl⟩ := hyodd hz
      exact ⟨n, hz, rfl⟩
    have hw : (fun m : ℕ => 2 * m + 1) ⁻¹' y ∈ infSubsets (univ : Set ℕ) :=
      (mem_infSubsets_nat _ _).2 ⟨subset_univ _, hwinf⟩
    have hgen : ∀ u : Set ℕ, u ⊆ (fun m : ℕ => 2 * m + 1) ⁻¹' y → u.Infinite →
        ((fun m : ℕ => 2 * m + 1) '' u ∈ infSubsets (univ : Set ℕ) ∧
          (fun m : ℕ => 2 * m + 1) '' u ⊆ y ∧
          (fun m : ℕ => 2 * m + 1) ⁻¹' ((fun m : ℕ => 2 * m + 1) '' u) = u) := by
      intro u hu hui
      refine ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, Set.Infinite.image hf2.injOn hui⟩, ?_,
        Set.preimage_image_eq u hf2⟩
      rintro _ ⟨n, hn, rfl⟩
      exact hu hn
    obtain ⟨⟨u, hu_w, hu_B⟩, ⟨u', hu'_w, hu'_B⟩⟩ := hBnon _ hw
    obtain ⟨hu_sub, hu_inf⟩ := (mem_infSubsets_nat _ _).1 hu_w
    obtain ⟨hu'_sub, hu'_inf⟩ := (mem_infSubsets_nat _ _).1 hu'_w
    obtain ⟨hz_inf, hz_sub, hz_pre⟩ := hgen u hu_sub hu_inf
    obtain ⟨hz'_inf, hz'_sub, hz'_pre⟩ := hgen u' hu'_sub hu'_inf
    have hzA : (fun m : ℕ => 2 * m + 1) '' u ∈
        {z | z ∈ infSubsets (univ : Set ℕ) ∧ (fun m : ℕ => 2 * m + 1) ⁻¹' z ∈ B} :=
      ⟨hz_inf, by rw [hz_pre]; exact hu_B⟩
    have hz'A : (fun m : ℕ => 2 * m + 1) '' u' ∉
        {z | z ∈ infSubsets (univ : Set ℕ) ∧ (fun m : ℕ => 2 * m + 1) ⁻¹' z ∈ B} := fun hmem => by
      have h2 := hmem.2
      rw [hz'_pre] at h2
      exact hu'_B h2
    have hbz : (fun m : ℕ => 2 * m + 1) '' u ∈ basicOpen ∅ y :=
      ⟨hz_inf, by simp, by simpa using hz_sub⟩
    have hbz' : (fun m : ℕ => 2 * m + 1) '' u' ∈ basicOpen ∅ y :=
      ⟨hz'_inf, by simp, by simpa using hz'_sub⟩
    rcases hcase with hsub | hempty
    · exact hz'A (hsub hbz')
    · exact (Set.eq_empty_iff_forall_notMem.1 hempty) _ ⟨hbz, hzA⟩

end Halbeisen
