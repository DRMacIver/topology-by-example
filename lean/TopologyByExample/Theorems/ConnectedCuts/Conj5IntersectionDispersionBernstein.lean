/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Conj5IntersectionDispersionRobust

/-!
# Disjoint transversals for the overlap of Polish subspaces

The cardinal recursion extends two disjoint countable seed sets while
meeting every member of a continuum-sized family of continuum-sized sets.
It is used for closed sets wholly contained in the overlap of two subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Cardinal Ordinal

namespace TopologyByExample.Conj5IntersectionDispersion

universe u

variable {X : Type u} [TopologicalSpace X]

/-- In a second-countable space, there are at most continuum many closed sets. -/
theorem mk_closed_le_continuum [SecondCountableTopology X] :
    #{S : Set X // IsClosed S} ≤ continuum.{u} := by
  obtain ⟨b, hbc, _, hb⟩ := TopologicalSpace.exists_countable_basis X
  let : Countable b := hbc.to_subtype
  let f : {S : Set X // IsClosed S} → Set b := fun S ↦ {U | (U : Set X) ⊆ S.valᶜ}
  have hf : Function.Injective f := by
    intro S T hST
    apply Subtype.ext
    rw [← compl_inj_iff]
    have hSopen : IsOpen S.valᶜ := S.property.isOpen_compl
    have hTopen : IsOpen T.valᶜ := T.property.isOpen_compl
    ext x
    constructor
    · intro hx
      obtain ⟨U, hUb, hxU, hUS⟩ := hb.exists_subset_of_mem_open hx hSopen
      have hUT : (⟨U, hUb⟩ : b) ∈ f T := hST ▸ hUS
      exact hUT hxU
    · intro hx
      obtain ⟨U, hUb, hxU, hUT⟩ := hb.exists_subset_of_mem_open hx hTopen
      have hUS : (⟨U, hUb⟩ : b) ∈ f S := hST.symm ▸ hUT
      exact hUS hxU
  calc
    #{S : Set X // IsClosed S} ≤ #(Set b) := Cardinal.mk_le_of_injective hf
    _ = 2 ^ #b := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0
    _ = continuum.{u} := Cardinal.two_power_aleph0

/-- Every uncountable closed subset of a Polish space has cardinality at least continuum. -/
theorem continuum_le_mk_of_isClosed_not_countable [PolishSpace X] {S : Set X}
    (hS : IsClosed S) (hunc : ¬S.Countable) : continuum.{u} ≤ #S := by
  obtain ⟨f, hfS, -, hfinj⟩ := hS.exists_nat_bool_injection_of_not_countable hunc
  let g : ULift.{u} (ℕ → Bool) → S := fun x ↦ ⟨f x.down, hfS (mem_range_self _)⟩
  have hginj : Function.Injective g := fun x y h ↦
    ULift.ext (hfinj (congrArg Subtype.val h))
  have hcard : #(ULift.{u} (ℕ → Bool)) = continuum.{u} := by
    rw [Cardinal.mk_uLift]
    have hnb : #(ℕ → Bool) = continuum.{0} := by
      simp [Cardinal.mk_pi, Cardinal.two_power_aleph0]
    rw [hnb, Cardinal.lift_continuum]
  rw [← hcard]
  exact Cardinal.mk_le_of_injective hginj

omit [TopologicalSpace X] in
/-- Given disjoint countable seed sets `A₀, B₀` and a family of at most continuum many
sets each of size at least continuum, we can extend `A₀, B₀` to disjoint sets `A, B`
both meeting every set in the family. -/
theorem exists_disjoint_transversals_of_continuum_family
    {A₀ B₀ : Set X} (hdisj₀ : Disjoint A₀ B₀) (hA₀ : A₀.Countable) (hB₀ : B₀.Countable)
    {𝒢 : Set (Set X)} (h𝒢card : #𝒢 ≤ continuum.{u})
    (h𝒢size : ∀ S ∈ 𝒢, continuum.{u} ≤ #S) :
    ∃ A B : Set X, A₀ ⊆ A ∧ B₀ ⊆ B ∧ Disjoint A B ∧
      ∀ S ∈ 𝒢, (A ∩ S).Nonempty ∧ (B ∩ S).Nonempty := by
  rcases 𝒢.eq_empty_or_nonempty with rfl | h𝒢ne
  · exact ⟨A₀, B₀, subset_rfl, subset_rfl, hdisj₀, fun _ h ↦ h.elim⟩
  let Idx : Type u := (continuum.{u}).ord.ToType
  have hIdx_card : #Idx = continuum.{u} := Cardinal.mk_ord_toType _
  have hIdx_init : ∀ a : Idx, #(Iio a) < continuum.{u} := fun a ↦ by
    have h : Cardinal.ord #Idx = typeLT Idx := by
      rw [hIdx_card, Ordinal.type_toType]
    simpa only [hIdx_card] using Cardinal.mk_Iio_lt a h
  have : Nonempty 𝒢 := h𝒢ne.to_subtype
  obtain ⟨f⟩ := (Cardinal.le_def 𝒢 Idx).mp (h𝒢card.trans_eq hIdx_card.symm)
  obtain ⟨e, he_inv⟩ := f.injective.hasLeftInverse
  have he : Function.Surjective e := he_inv.surjective
  let C : Idx → Set X := fun a ↦ (e a).val
  have hC : ∀ a : Idx, continuum.{u} ≤ #(C a) := fun a ↦ h𝒢size _ (e a).property
  have hseed : #(A₀ ∪ B₀ : Set X) < continuum.{u} :=
    ((hA₀.union hB₀).le_aleph0).trans_lt Cardinal.aleph0_lt_continuum
  have step : ∀ (a : Idx) (old : ∀ b, b < a → X × X),
      ∃ p : X × X, p.1 ∈ C a ∧ p.2 ∈ C a ∧ p.1 ≠ p.2 ∧
        p.1 ∉ A₀ ∪ B₀ ∧ p.2 ∉ A₀ ∪ B₀ ∧
        ∀ b (hb : b < a), p.1 ≠ (old b hb).1 ∧ p.1 ≠ (old b hb).2 ∧
          p.2 ≠ (old b hb).1 ∧ p.2 ≠ (old b hb).2 := by
    intro a old
    let M : Set X := (A₀ ∪ B₀) ∪
      (range (fun b : Iio a ↦ (old b b.property).1) ∪
        range (fun b : Iio a ↦ (old b b.property).2))
    have hM : #M < continuum.{u} := by
      refine (Cardinal.mk_union_le _ _).trans_lt
        (Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le hseed ?_)
      exact (Cardinal.mk_union_le _ _).trans_lt
        (Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le
          (Cardinal.mk_range_le.trans_lt (hIdx_init a))
          (Cardinal.mk_range_le.trans_lt (hIdx_init a)))
    have hex {N : Set X} (hN : #N < continuum.{u}) : ∃ x ∈ C a, x ∉ N := by
      by_contra hn
      have hsub : C a ⊆ N := fun x hx ↦ by
        by_contra hxn
        exact hn ⟨x, hx, hxn⟩
      exact hN.not_ge ((hC a).trans (Cardinal.mk_le_mk_of_subset hsub))
    obtain ⟨x, hxC, hxM⟩ := hex hM
    have hM' : #(insert x M : Set X) < continuum.{u} :=
      Cardinal.mk_insert_le.trans_lt
        (Cardinal.add_one_lt_of_lt Cardinal.aleph0_lt_continuum.le hM)
    obtain ⟨y, hyC, hyM⟩ := hex hM'
    refine ⟨(x, y), hxC, hyC, fun hxy ↦ hyM (Or.inl hxy.symm),
      fun h ↦ hxM (Or.inl h), fun h ↦ hyM (Or.inr (Or.inl h)), fun b hb ↦ ?_⟩
    exact ⟨fun h ↦ hxM (Or.inr (Or.inl ⟨⟨b, hb⟩, h.symm⟩)),
      fun h ↦ hxM (Or.inr (Or.inr ⟨⟨b, hb⟩, h.symm⟩)),
      fun h ↦ hyM (Or.inr (Or.inr (Or.inl ⟨⟨b, hb⟩, h.symm⟩))),
      fun h ↦ hyM (Or.inr (Or.inr (Or.inr ⟨⟨b, hb⟩, h.symm⟩)))⟩
  let q : Idx → X × X := wellFounded_lt.fix fun a old ↦ (step a old).choose
  have hq : ∀ a : Idx, (q a).1 ∈ C a ∧ (q a).2 ∈ C a ∧ (q a).1 ≠ (q a).2 ∧
      (q a).1 ∉ A₀ ∪ B₀ ∧ (q a).2 ∉ A₀ ∪ B₀ ∧
      ∀ b < a, (q a).1 ≠ (q b).1 ∧ (q a).1 ≠ (q b).2 ∧
        (q a).2 ≠ (q b).1 ∧ (q a).2 ≠ (q b).2 := fun a ↦ by
    have hfix : q a = (step a (fun b _ ↦ q b)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [hfix]
    exact (step a (fun b _ ↦ q b)).choose_spec
  let A : Set X := A₀ ∪ range (fun a ↦ (q a).1)
  let B : Set X := B₀ ∪ range (fun a ↦ (q a).2)
  refine ⟨A, B, subset_union_left, subset_union_left, ?_, ?_⟩
  · refine disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨hdisj₀, ?_⟩,
      disjoint_union_right.mpr ⟨?_, ?_⟩⟩
    · refine Set.disjoint_left.mpr fun x hxA₀ ⟨a, ha⟩ ↦ ?_
      dsimp only at ha
      rw [← ha] at hxA₀
      exact (hq a).2.2.2.2.1 (Or.inl hxA₀)
    · refine Set.disjoint_left.mpr fun x ⟨a, ha⟩ hxB₀ ↦ ?_
      dsimp only at ha
      rw [← ha] at hxB₀
      exact (hq a).2.2.2.1 (Or.inr hxB₀)
    · refine Set.disjoint_left.mpr fun x ⟨a, ha⟩ ⟨b, hb⟩ ↦ ?_
      rcases lt_trichotomy a b with h | rfl | h
      · exact ((hq b).2.2.2.2.2 a h).2.2.1 (hb.trans ha.symm)
      · exact (hq a).2.2.1 (ha.trans hb.symm)
      · exact ((hq a).2.2.2.2.2 b h).2.1 (ha.trans hb.symm)
  · intro S hS
    obtain ⟨a, ha⟩ := he ⟨S, hS⟩
    have hCa : C a = S := congrArg Subtype.val ha
    exact ⟨⟨(q a).1, Or.inr ⟨a, rfl⟩, hCa ▸ (hq a).1⟩,
      ⟨(q a).2, Or.inr ⟨a, rfl⟩, hCa ▸ (hq a).2.1⟩⟩


end TopologyByExample.Conj5IntersectionDispersion
