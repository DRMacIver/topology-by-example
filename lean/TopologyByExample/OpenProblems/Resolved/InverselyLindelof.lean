/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Spaces.OmegaOne

/-!
# The sum of two inversely Lindelöf spaces

A pattern on an indexed cover consists of two disjoint countable sets `A` and `B` of indices. It is
missing if no point is in all sets with index in `A` and in no set with index in `B`. A space is
inversely Lindelöf if and only if every open cover has a missing pattern.

Let `U` be an open cover of the sum of `X` and `Y`. By recursion choose patterns `(A a, B a)`
missing in `Y`, for countable ordinals `a`, such that `B a` contains all indices used before `a`.
The new indices of stage `a` form a block. The unions over the blocks, and the sets with an index
in no block, form a cover of `X`, and this has a missing pattern. Its first block with a positive
entry has some number `a`, and then the pattern missing in `X` can be chosen to agree with
`(A a, B a)` on common indices. The union of both patterns is missing in the sum. This settles
TBE-OP-4650, a question of M. Matveev.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.InverselyLindelof

open PearlTopologyProceedings2

/-- A pair of disjoint countable sets of indices such that no point is in all sets of the first and
in no set of the second. -/
private structure Missing {I Z : Type} (U : I → Set Z) (A B : Set I) : Prop where
  left : A.Countable
  right : B.Countable
  disjoint : Disjoint A B
  missing : ∀ z, (∀ i ∈ A, z ∈ U i) → ∃ i ∈ B, z ∈ U i

private theorem exists_missing {I Z : Type} [TopologicalSpace Z] (hZ : IsInverselyLindelof Z)
    {U : I → Set Z} (hU : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) : ∃ A B, Missing U A B := by
  by_cases hinj : Function.Injective U
  · obtain ⟨p, hp, 𝒱, h𝒱, hcount, hcov⟩ := hZ (range U) (by rintro _ ⟨i, rfl⟩; exact hU i)
      (by rwa [sUnion_range])
    have hpre : (U ⁻¹' 𝒱).Countable := hcount.preimage hinj
    refine ⟨{i | U i ∈ 𝒱 ∧ p (U i) ≠ U i}, {i | U i ∈ 𝒱 ∧ p (U i) = U i},
      hpre.mono fun _ h => h.1, hpre.mono fun _ h => h.1,
      disjoint_left.mpr fun _ h h' => h.2 h'.2, fun z hz => ?_⟩
    obtain ⟨V, hV, hzV⟩ := mem_iUnion₂.mp (hcov.ge (mem_univ z))
    obtain ⟨i, rfl⟩ := h𝒱 hV
    by_cases h : p (U i) = U i
    · exact ⟨i, ⟨hV, h⟩, h ▸ hzV⟩
    · have h1 := (hp _ ⟨i, rfl⟩).resolve_left h
      rw [h1] at hzV
      exact absurd (hz i ⟨hV, h⟩) hzV
  · obtain ⟨i, j, hij, hne⟩ := Function.not_injective_iff.mp hinj
    exact ⟨{i}, {j}, countable_singleton i, countable_singleton j, disjoint_singleton.mpr hne,
      fun z hz => ⟨j, rfl, hij ▸ hz i rfl⟩⟩

private theorem inverselyLindelof_of {Z : Type} [TopologicalSpace Z]
    (h : ∀ 𝒰 : Set (Set Z), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ A B, Missing (fun U : 𝒰 => U.val) A B) : IsInverselyLindelof Z := by
  classical
  intro 𝒰 hU hc
  obtain ⟨A, B, hA, hB, hd, hm⟩ := h 𝒰 hU hc
  refine ⟨fun V => if V ∈ Subtype.val '' B then V else Vᶜ, fun V _ => ?_,
    Subtype.val '' (A ∪ B), ?_, (hA.union hB).image _, eq_univ_of_forall fun z => ?_⟩
  · by_cases h : V ∈ Subtype.val '' B
    · exact Or.inl (ite_eq_left h)
    · exact Or.inr (ite_eq_right h)
  · rintro _ ⟨V, -, rfl⟩
    exact V.property
  · by_cases hz : ∀ i ∈ A, z ∈ i.val
    · obtain ⟨i, hi, hzi⟩ := hm z hz
      refine mem_biUnion (mem_image_of_mem _ (Or.inr hi)) ?_
      rwa [ite_eq_left (mem_image_of_mem _ hi)]
    · push Not at hz
      obtain ⟨i, hi, hzi⟩ := hz
      refine mem_biUnion (mem_image_of_mem _ (Or.inl hi)) ?_
      rw [ite_eq_right]
      · exact hzi
      · rintro ⟨j, hj, hji⟩
        exact disjoint_left.mp hd hi (Subtype.ext hji ▸ hj)

/-- A missing pattern whose second set contains a given countable set. -/
private theorem exists_missing_above {I Z : Type} [TopologicalSpace Z] (hI : Uncountable I)
    (hZ : IsInverselyLindelof Z) {U : I → Set Z} (hU : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) {C : Set I} (hC : C.Countable) :
    ∃ A B, Missing U A B ∧ C ⊆ B ∧ A.Nonempty := by
  let V (i : ↥(Cᶜ)) : Set Z := U i ∪ ⋃ j ∈ C, U j
  have hne (D : Set I) (hD : D.Countable) : ∃ i, i ∉ D := by
    by_contra! h
    exact not_countable_univ (hD.mono fun i _ => h i)
  obtain ⟨A, B, hA, hB, hd, hm⟩ := exists_missing hZ (U := V)
    (fun i => (hU i).union (isOpen_biUnion fun j _ => hU j)) (by
      refine eq_univ_of_forall fun z => ?_
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.ge (mem_univ z))
      by_cases hiC : i ∈ C
      · obtain ⟨k, hk⟩ := hne C hC
        exact mem_iUnion.mpr ⟨⟨k, hk⟩, Or.inr (mem_biUnion hiC hi)⟩
      · exact mem_iUnion.mpr ⟨⟨i, hiC⟩, Or.inl hi⟩)
  have hB' : (Subtype.val '' B ∪ C).Countable := (hB.image _).union hC
  obtain ⟨k, hk⟩ := hne _ hB'
  refine ⟨insert k (Subtype.val '' A), Subtype.val '' B ∪ C,
    ⟨(hA.image _).insert k, hB', ?_, fun z hz => ?_⟩, subset_union_right, insert_nonempty _ _⟩
  · refine disjoint_left.mpr ?_
    rintro _ (rfl | ⟨i, hi, rfl⟩) h
    · exact hk h
    · rcases h with ⟨j, hj, hji⟩ | h
      · exact disjoint_left.mp hd hi (Subtype.ext hji ▸ hj)
      · exact i.property h
  · obtain ⟨i, hi, hzi⟩ := hm z fun i hi =>
      Or.inl (hz i (mem_insert_of_mem _ (mem_image_of_mem _ hi)))
    rcases hzi with h | h
    · exact ⟨i, Or.inl (mem_image_of_mem _ hi), h⟩
    · obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.mp h
      exact ⟨j, Or.inr hj, hzj⟩

/-- Missing patterns of length `ω₁` whose second sets contain all earlier indices. -/
private theorem exists_sequence {I Z : Type} [TopologicalSpace Z] (hI : Uncountable I)
    (hZ : IsInverselyLindelof Z) {U : I → Set Z} (hU : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) :
    ∃ A B : OmegaOne → Set I, ∀ a, Missing U (A a) (B a) ∧ (A a).Nonempty ∧
      ∀ b < a, A b ∪ B b ⊆ B a := by
  classical
  have h (C : Set I) : ∃ P : Set I × Set I, P.1.Countable ∧ P.2.Countable ∧
      (C.Countable → Missing U P.1 P.2 ∧ C ⊆ P.2 ∧ P.1.Nonempty) := by
    by_cases hC : C.Countable
    · obtain ⟨A, B, h1, h2⟩ := exists_missing_above hI hZ hU hc hC
      exact ⟨(A, B), h1.left, h1.right, fun _ => ⟨h1, h2⟩⟩
    · exact ⟨(∅, ∅), countable_empty, countable_empty, fun h => absurd h hC⟩
  choose P hP1 hP2 hP using h
  have hwf : WellFounded fun a b : OmegaOne => a < b := wellFounded_lt
  let g : OmegaOne → Set I × Set I := hwf.fix fun a prev =>
    P (⋃ b, ⋃ h : b < a, (prev b h).1 ∪ (prev b h).2)
  have hg (a : OmegaOne) : g a = P (⋃ b, ⋃ _ : b < a, (g b).1 ∪ (g b).2) := hwf.fix_eq _ a
  have hcount (a : OmegaOne) : ((g a).1 ∪ (g a).2).Countable := by
    rw [hg]
    exact (hP1 _).union (hP2 _)
  have hC (a : OmegaOne) : (⋃ b, ⋃ _ : b < a, (g b).1 ∪ (g b).2).Countable :=
    (OmegaOne.countable_Iio a).biUnion fun b _ => hcount b
  refine ⟨fun a => (g a).1, fun a => (g a).2, fun a => ?_⟩
  obtain ⟨h1, h2, h3⟩ := hP _ (hC a)
  rw [← hg] at h1 h2 h3
  exact ⟨h1, h3, fun b hb => (subset_iUnion₂ (s := fun b (_ : b < a) => (g b).1 ∪ (g b).2)
    b hb).trans h2⟩

/-- An open cover of the first space, indexed by the same set. -/
private theorem combine {I X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (hI : Uncountable I) (hX : IsInverselyLindelof X) (hY : IsInverselyLindelof Y)
    {U : I → Set X} (hU : ∀ i, IsOpen (U i)) (hUc : ⋃ i, U i = univ)
    {V : I → Set Y} (hV : ∀ i, IsOpen (V i)) (hVc : ⋃ i, V i = univ) :
    ∃ A B, Missing U A B ∧ Missing V A B := by
  obtain ⟨A, B, hAB⟩ := exists_sequence hI hY hV hVc
  let D (a : OmegaOne) : Set I := A a ∪ B a
  let P (a : OmegaOne) : Set I := {i | i ∈ D a ∧ ∀ b < a, i ∉ D b}
  have hP {a b : OmegaOne} {i : I} (h : i ∈ P a) (h' : i ∈ P b) : a = b := by
    rcases lt_trichotomy a b with h1 | h1 | h1
    · exact absurd h.1 (h'.2 a h1)
    · exact h1
    · exact absurd h'.1 (h.2 b h1)
  have hDP {a : OmegaOne} {i : I} (h : i ∈ D a) : ∃ b ≤ a, i ∈ P b := by
    obtain ⟨b, hb, hmin⟩ := wellFounded_lt.has_min {b | i ∈ D b} ⟨a, h⟩
    exact ⟨b, not_lt.mp (hmin a h), hb, fun c hc hic => hmin c hic hc⟩
  have hDB {a b : OmegaOne} (h : b < a) : D b ⊆ B a := (hAB a).2.2 b h
  choose x hx using fun a => (hAB a).2.1
  have hxP (a : OmegaOne) : x a ∈ P a := ⟨Or.inl (hx a), fun b hb h =>
    disjoint_left.mp (hAB a).1.disjoint (hx a) (hDB hb h)⟩
  let J : Set I := ⋃ a, D a
  let W : OmegaOne ⊕ ↥(Jᶜ) → Set X := Sum.elim (fun a => ⋃ i ∈ P a, U i) fun i => U i
  obtain ⟨E, F, hE, hF, hEF, hm⟩ := exists_missing hX (U := W) (by
      rintro (a | i)
      · exact isOpen_biUnion fun i _ => hU i
      · exact hU i) (by
      refine eq_univ_of_forall fun z => ?_
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hUc.ge (mem_univ z))
      by_cases hiJ : i ∈ J
      · obtain ⟨a, ha⟩ := mem_iUnion.mp hiJ
        obtain ⟨b, -, hb⟩ := hDP ha
        exact mem_iUnion.mpr ⟨Sum.inl b, mem_biUnion hb hi⟩
      · exact mem_iUnion.mpr ⟨Sum.inr ⟨i, hiJ⟩, hi⟩)
  -- extend the pattern by a positive entry at a block
  obtain ⟨c₀, hc₀⟩ : ∃ c, Sum.inl c ∉ F := by
    by_contra! h
    refine not_countable_univ (α := OmegaOne) ((hF.preimage Sum.inl_injective).mono ?_)
    exact fun c _ => h c
  let E' := insert (Sum.inl c₀) E
  have hE' : E'.Countable := hE.insert _
  have hEF' {t : OmegaOne ⊕ ↥(Jᶜ)} (h : t ∈ E') (h' : t ∈ F) : False := by
    rcases h with rfl | h
    · exact hc₀ h'
    · exact disjoint_left.mp hEF h h'
  obtain ⟨a, ha, hmin⟩ := wellFounded_lt.has_min {c | Sum.inl c ∈ E'} ⟨c₀, mem_insert _ _⟩
  have ha : Sum.inl a ∈ E' := ha
  have hJ {a : OmegaOne} {i : I} (h : i ∈ D a) (h' : i ∉ J) : False :=
    h' (mem_iUnion.mpr ⟨a, h⟩)
  let f1 : Set I := {i | ∃ c, Sum.inl c ∈ E' ∧ x c = i} ∪ {i | ∃ h : i ∈ Jᶜ, Sum.inr ⟨i, h⟩ ∈ E'}
  let f0 : Set I := {i | ∃ c, Sum.inl c ∈ F ∧ i ∈ P c} ∪ {i | ∃ h : i ∈ Jᶜ, Sum.inr ⟨i, h⟩ ∈ F}
  have hf1 : f1.Countable := by
    refine Countable.union ?_ ?_
    · refine ((hE'.preimage Sum.inl_injective).image x).mono ?_
      rintro _ ⟨c, hc, rfl⟩
      exact mem_image_of_mem x hc
    · refine ((hE'.preimage Sum.inr_injective).image Subtype.val).mono ?_
      rintro i ⟨h, hi⟩
      exact ⟨⟨i, h⟩, hi, rfl⟩
  have hf0 : f0.Countable := by
    refine Countable.union ?_ ?_
    · refine ((hF.preimage Sum.inl_injective).biUnion fun c _ =>
        ((hAB c).1.left.union (hAB c).1.right)).mono ?_
      rintro i ⟨c, hc, hi⟩
      exact mem_biUnion (show c ∈ Sum.inl ⁻¹' F from hc) hi.1
    · refine ((hF.preimage Sum.inr_injective).image Subtype.val).mono ?_
      rintro i ⟨h, hi⟩
      exact ⟨⟨i, h⟩, hi, rfl⟩
  have hdisj : Disjoint (f1 ∪ A a) (f0 ∪ B a) := by
    refine disjoint_left.mpr ?_
    rintro i ((⟨c, hc, rfl⟩ | ⟨hiJ, hi⟩) | hi) ((⟨d, hd, hi'⟩ | ⟨hiJ', hi'⟩) | hi')
    · exact hEF' hc (hP (hxP c) hi' ▸ hd)
    · exact hJ (hxP c).1 hiJ'
    · rcases (not_lt.mp (hmin c hc)).eq_or_lt with h | h
      · subst h
        exact disjoint_left.mp (hAB a).1.disjoint (hx a) hi'
      · exact (hxP c).2 a h (Or.inr hi')
    · exact hJ hi'.1 hiJ
    · exact hEF' hi hi'
    · exact hJ (Or.inr hi' : i ∈ D a) hiJ
    · rcases lt_trichotomy d a with h | h | h
      · exact disjoint_left.mp (hAB a).1.disjoint hi (hDB h hi'.1)
      · subst h
        exact hEF' ha hd
      · exact hi'.2 a h (Or.inl hi)
    · exact hJ (Or.inl hi : i ∈ D a) hiJ'
    · exact disjoint_left.mp (hAB a).1.disjoint hi hi'
  have hc1 := hf1.union (hAB a).1.left
  have hc0 := hf0.union (hAB a).1.right
  refine ⟨f1 ∪ A a, f0 ∪ B a, ⟨hc1, hc0, hdisj, fun z hz => ?_⟩,
    ⟨hc1, hc0, hdisj, fun z hz => ?_⟩⟩
  · obtain ⟨t, ht, hzt⟩ := hm z fun t ht => by
      have ht : t ∈ E' := mem_insert_of_mem _ ht
      rcases t with c | i
      · exact mem_biUnion (hxP c) (hz _ (Or.inl (Or.inl ⟨c, ht, rfl⟩)))
      · exact hz _ (Or.inl (Or.inr ⟨i.property, ht⟩))
    rcases t with c | i
    · obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hzt
      exact ⟨i, Or.inl (Or.inl ⟨c, ht, hi⟩), hzi⟩
    · exact ⟨i, Or.inl (Or.inr ⟨i.property, ht⟩), hzt⟩
  · obtain ⟨i, hi, hzi⟩ := (hAB a).1.missing z fun i hi => hz i (Or.inr hi)
    exact ⟨i, Or.inr hi, hzi⟩

/-- The sum of two inversely Lindelöf spaces is inversely Lindelöf. -/
theorem op4650 : OxfordMatveev6SumTwoInverselyLindelofIsInverselyLindelof := by
  intro X Y _ _ hX hY
  refine inverselyLindelof_of fun 𝒰 hU hc => ?_
  have hcov (z : X ⊕ Y) : ∃ V : 𝒰, z ∈ V.val := by
    obtain ⟨V, hV, hz⟩ := mem_sUnion.mp (hc.ge (mem_univ z))
    exact ⟨⟨V, hV⟩, hz⟩
  by_cases hI : Countable 𝒰
  · exact ⟨∅, univ, countable_empty, countable_univ, empty_disjoint _, fun z _ => by
      obtain ⟨V, hV⟩ := hcov z
      exact ⟨V, mem_univ _, hV⟩⟩
  obtain ⟨A, B, hA, hB⟩ := combine (not_countable_iff.mp hI) hX hY
    (U := fun V : 𝒰 => Sum.inl ⁻¹' V.val) (fun V => (hU V V.property).preimage continuous_inl)
    (eq_univ_of_forall fun z => mem_iUnion.mpr (hcov (Sum.inl z)))
    (V := fun V : 𝒰 => Sum.inr ⁻¹' V.val) (fun V => (hU V V.property).preimage continuous_inr)
    (eq_univ_of_forall fun z => mem_iUnion.mpr (hcov (Sum.inr z)))
  refine ⟨A, B, hA.left, hA.right, hA.disjoint, ?_⟩
  rintro (z | z) hz
  · exact hA.missing z hz
  · exact hB.missing z hz

end TopologyByExample.OpenProblems.Resolved.InverselyLindelof
