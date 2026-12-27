/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Closed unbounded sets in a regular uncountable cardinal

Let `κ` be a regular uncountable cardinal of a transitive model `M`. The basic fact is that the
ordinals below `κ` which are closed under a definable relation form a club. All the usual clubs are
obtained from it: the intersection of two clubs and of fewer than `κ` clubs, the diagonal
intersection, the limit points of an unbounded set, and the ordinals closed under a function. The
pressing-down lemma follows.

* `exists_club_closed_at`: closure points of a definable relation;
* `isClubInAt_inter`, `isClubInAt_iInter`, `isClubInAt_diagonal`, `isClubInAt_limitPoints`;
* `IsStationaryInAt.press`: the pressing-down lemma.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

theorem pureDelta0_isClubInAt (k c : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsClubInAt (ρ k) (ρ c)) :=
  ((PureDelta0.subset c k).and
    ((PureDelta0.ball k (PureDelta0.bex (c + 1) (PureDelta0.mem 1 0))).and
     (PureDelta0.ball k (((PureDelta0.isEmpty 0).not).imp
       ((PureDelta0.ball 0 (PureDelta0.bex (c + 2)
         ((PureDelta0.mem 1 0).and (PureDelta0.mem 0 2)))).imp
        (PureDelta0.mem 0 (c + 1))))))).of_iff fun _ => by
    simp only [IsClubInAt, envCons_zero, envCons_succ]

/-- `sUnion` of a subset of ordinals bounded below `κ` lies in `κ`. -/
theorem sUnion_ran_mem_of_bound {κ δ f β : ZFSet.{u}}
    (hκOrd : ZFSet.IsOrdinal κ) (hβκ : β ∈ κ)
    (hf : ZFSet.IsFunc δ κ f) (hbd : ∀ ξ ∈ δ, apply f ξ ∈ β) :
    ZFSet.sUnion (ran f) ∈ κ := by
  have hr {y : ZFSet.{u}} (hy : y ∈ ran f) : y ∈ κ ∧ y ∈ β := by
    obtain ⟨ξ, h⟩ := mem_ran.mp hy
    obtain ⟨hξ, hy⟩ := ZFSet.pair_mem_prod.mp (hf.1 h)
    exact ⟨hy, apply_eq_of_mem (isFunction_of_isFunc hf) h ▸ hbd ξ hξ⟩
  have hβ := hκOrd.mem hβκ
  exact (isOrdinal_sUnion fun y hy ↦ hκOrd.mem (hr hy).1).mem_of_subset_of_mem hκOrd
    (fun x hx ↦ let ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx; hβ.mem_trans hxy (hr hy).2) hβκ

theorem sep_mem_eq_of_subset {A C : ZFSet.{u}} (h : C ⊆ A) : ZFSet.sep (· ∈ C) A = C := by
  ext x
  rw [ZFSet.mem_sep]
  exact ⟨fun h ↦ h.2, fun hx ↦ ⟨h hx, hx⟩⟩

variable (hκ : κ ∈ M) (hr : IsRegularUncountableIn M κ)
include hκ hr

/-- Fewer than `κ` ordinals below `κ` with definable properties can be chosen below one ordinal
below `κ`. -/
theorem exists_bound_of_regular {I : ZFSet.{u}} (hI : I ∈ M) (hc : ∃ μ ∈ κ, HasInjectionIn M I μ)
    (hR : Definable2 M R) (h : ∀ i ∈ I, ∃ γ ∈ κ, R i γ) : ∃ α ∈ κ, ∀ i ∈ I, ∃ γ ∈ α, R i γ := by
  obtain ⟨f, hf, hfn, hfs⟩ := exists_selector_of_definable hI hκ hR h
  have hd := dom_eq_of_isFunc hfn
  obtain ⟨μ, hμ, hc⟩ := hc
  obtain ⟨α, hα, hb⟩ := exists_bound_lt_of_regular hκ hr.1 hr.2 (ran_mem hf) (fun y hy ↦
      let ⟨_, h⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hfn.1 h)).2)
    ⟨μ, hμ, hasInjectionIn_trans (ran_mem hf) hI (trans hκ hμ)
      (hasInjectionIn_ran_of_func hI hf (hd ▸ (isFunction_of_isFunc hfn).isFunc_dom_ran)) hc⟩
  exact ⟨α, hα, fun i hi ↦ ⟨_, hb _ (mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hfn)
    (hd.symm ▸ hi)⟩), hfs i hi⟩⟩

/-- Above each ordinal below `κ` there is one which is closed under a given definable relation. -/
theorem exists_closed_above (hR : Definable2 M R) (h : ∀ γ ∈ κ, ∃ β ∈ κ, R γ β) {α : ZFSet.{u}}
    (hα : α ∈ κ) :
    ∃ δ ∈ κ, α ∈ δ ∧ ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β ∧ ∃ β' ∈ β, R γ β' := by
  have ho := hr.1.1.1
  have hs {γ : ZFSet.{u}} (hγ : γ ∈ κ) : insert γ γ ∈ κ :=
    (isLimitOrdinal_of_isCardinalIn hκ hr.1.1 hr.1.2.1).2.2 γ hγ
  obtain ⟨f, hf, hfn, h0, hfs⟩ := exists_sequence_of_definable hκ (hs hα)
    (R := fun _ α β ↦ α ∈ β ∧ ∀ γ ∈ α, ∃ β' ∈ β, R γ β') (by zfdef [hR]) fun _ _ α hα ↦ by
      have hαM := trans hκ hα
      obtain ⟨b, hb, hbR⟩ := exists_bound_of_regular hκ hr hαM
        ⟨α, hα, hasInjectionIn_refl hαM⟩ hR fun γ hγ ↦ h γ (ho.mem_trans hγ hα)
      refine ⟨insert α α ∪ b, union_mem_of_isOrdinal ho (hs hα) hb, by simp, fun γ hγ ↦ ?_⟩
      obtain ⟨β, hβ, h⟩ := hbR γ hγ
      exact ⟨β, ZFSet.mem_union.mpr (.inr hβ), h⟩
  obtain ⟨b, hb, hfb⟩ := hr.1.2.2 _ hr.2 f hf hfn
  have hm {k x : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hx : x ∈ apply f k) :
      x ∈ ZFSet.sUnion (ran f) :=
    ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨k, pair_apply_mem (isFunction_of_isFunc hfn)
      ((dom_eq_of_isFunc hfn).symm ▸ hk)⟩, hx⟩
  have hS {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) : insert k k ∈ ZFSet.omega := ZFSet.omega_succ hk
  refine ⟨_, sUnion_ran_mem_of_bound ho hb hfn hfb,
    hm ZFSet.omega_zero (h0 ▸ ZFSet.mem_insert _ _), fun γ hγ ↦ ?_⟩
  obtain ⟨y, hy, hγy⟩ := ZFSet.mem_sUnion.mp hγ
  obtain ⟨k, hk⟩ := mem_ran.mp hy
  have hkω := (ZFSet.pair_mem_prod.mp (hfn.1 hk)).1
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hfn) hk
  obtain ⟨h1, h2⟩ := hfs k hkω
  exact ⟨_, hm (hS (hS hkω)) (hfs _ (hS hkω)).1,
    (ho.mem (apply_mem_codomain hfn (hS hkω))).mem_trans hγy h1, h2 γ hγy⟩

/-- A definable property of ordinals gives a club in `κ` if it holds for the ordinals which are
closed under a definable relation, and for the limits of ordinals with the property. -/
theorem isClubInAt_sep {Q : ZFSet.{u} → Prop} (hQ : Definable1 M Q) (hR : Definable2 M R)
    (h : ∀ γ ∈ κ, ∃ β ∈ κ, R γ β)
    (hcl : ∀ δ ∈ κ, ∅ ∈ δ → (∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β ∧ ∃ β' ∈ β, R γ β') → Q δ)
    (hlim : ∀ α ∈ κ, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ κ, Q γ ∧ β ∈ γ ∧ γ ∈ α) → Q α) :
    ZFSet.sep Q κ ∈ M ∧ IsClubInAt κ (ZFSet.sep Q κ) := by
  refine ⟨sep_mem_of_definable hQ hκ, ZFSet.sep_subset, fun α hα ↦ ?_, fun α hα hne hl ↦
    ZFSet.mem_sep.mpr ⟨hα, hlim α hα hne fun β hβ ↦ ?_⟩⟩
  · obtain ⟨δ, hδ, hαδ, hδR⟩ := exists_closed_above hκ hr hR h hα
    refine ⟨δ, ZFSet.mem_sep.mpr ⟨hδ, hcl δ hδ ?_ hδR⟩, hαδ⟩
    exact empty_mem_of_isOrdinal (hr.1.1.1.mem hδ) fun he ↦ ZFSet.notMem_empty _ (he ▸ hαδ)
  · obtain ⟨γ, hγ, h⟩ := hl β hβ
    exact ⟨γ, (ZFSet.mem_sep.mp hγ).1, (ZFSet.mem_sep.mp hγ).2, h⟩

/-- The ordinals below `κ` closed under a definable relation contain a club. -/
theorem exists_club_closed_at (hR : Definable2 M R) (h : ∀ γ ∈ κ, ∃ β ∈ κ, R γ β) :
    ∃ C ∈ M, IsClubInAt κ C ∧
      ∀ δ ∈ C, ∅ ∈ δ ∧ ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β ∧ ∃ β' ∈ β, R γ β' := by
  have h0 := empty_mem M
  obtain ⟨h1, h2⟩ := isClubInAt_sep hκ hr
    (Q := fun δ ↦ ∅ ∈ δ ∧ ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β ∧ ∃ β' ∈ β, R γ β') (by zfdef [hR]) hR h
    (fun _ _ h1 h2 ↦ ⟨h1, h2⟩) fun α hα hne hl ↦ by
      have ho := hr.1.1.1.mem hα
      refine ⟨empty_mem_of_isOrdinal ho hne, fun γ hγ ↦ ?_⟩
      obtain ⟨δ, -, hδ, hγδ, hδα⟩ := hl γ hγ
      obtain ⟨β, hβ, h⟩ := hδ.2 γ hγδ
      exact ⟨β, ho.mem_trans hβ hδα, h⟩
  exact ⟨_, h1, h2, fun δ hδ ↦ (ZFSet.mem_sep.mp hδ).2⟩

/-- The intersection of fewer than `κ` clubs in `κ` is a club in `κ`. The clubs are given by a
definable relation. -/
theorem isClubInAt_iInter {I : ZFSet.{u}} (hI : I ∈ M) (hc : ∃ μ ∈ κ, HasInjectionIn M I μ)
    (hR : Definable2 M R) (h : ∀ i ∈ I, IsClubInAt κ (ZFSet.sep (R i) κ)) :
    ZFSet.sep (fun δ ↦ ∀ i ∈ I, R i δ) κ ∈ M ∧
      IsClubInAt κ (ZFSet.sep (fun δ ↦ ∀ i ∈ I, R i δ) κ) := by
  have ho := hr.1.1.1
  refine isClubInAt_sep hκ hr (R := fun γ β ↦ ∀ i ∈ I, ∃ ξ ∈ β, γ ∈ ξ ∧ R i ξ)
    (by zfdef [hR]) (by zfdef [hR]) (fun γ hγ ↦ ?_) (fun δ hδ h0 hδR i hi ↦ ?_)
    fun α hα hne hl i hi ↦ ?_
  · have hγM := trans hκ hγ
    refine exists_bound_of_regular hκ hr hI hc (R := fun i ξ ↦ γ ∈ ξ ∧ R i ξ) (by zfdef [hR])
      fun i hi ↦ ?_
    obtain ⟨ξ, hξ, hγξ⟩ := (h i hi).2.1 γ hγ
    exact ⟨ξ, (ZFSet.mem_sep.mp hξ).1, hγξ, (ZFSet.mem_sep.mp hξ).2⟩
  · refine (ZFSet.mem_sep.mp ((h i hi).2.2 δ hδ (fun he ↦ ZFSet.notMem_empty _ (he ▸ h0))
      fun γ hγ ↦ ?_)).2
    obtain ⟨β, hβ, -, β', hβ', hb⟩ := hδR γ hγ
    obtain ⟨ξ, hξ, hγξ, hiξ⟩ := hb i hi
    have hξδ := (ho.mem hδ).mem_trans hξ ((ho.mem hδ).mem_trans hβ' hβ)
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨ho.mem_trans hξδ hδ, hiξ⟩, hγξ, hξδ⟩
  · refine (ZFSet.mem_sep.mp ((h i hi).2.2 α hα hne fun β hβ ↦ ?_)).2
    obtain ⟨γ, hγ, hQ, h⟩ := hl β hβ
    exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, hQ i hi⟩, h⟩

/-- The intersection of two clubs in `κ` is a club in `κ`. -/
theorem isClubInAt_inter {C₁ C₂ : ZFSet.{u}} (h₁ : C₁ ∈ M) (h₂ : C₂ ∈ M)
    (hC₁ : IsClubInAt κ C₁) (hC₂ : IsClubInAt κ C₂) :
    C₁ ∩ C₂ ∈ M ∧ IsClubInAt κ (C₁ ∩ C₂) := by
  refine ⟨inter_mem h₁ h₂, ?_⟩
  have h0 := empty_mem M
  have hw := omega_mem (M := M)
  have hi {A x : ZFSet.{u}} (hA : A ∈ M) (hx : x ∈ M) (h : HasInjectionIn M A ZFSet.omega) :=
    hasInjectionIn_insert_of_infinite hw (hasInjectionIn_refl hw) hA hx h
  have h2 := insert_mem h₂ h0
  convert! (isClubInAt_iInter hκ hr (I := insert C₁ (insert C₂ ∅)) (R := fun C δ ↦ δ ∈ C)
    (insert_mem h₁ h2) ⟨_, hr.2, hi h2 h₁ (hi h0 h₂ (hasInjectionIn_of_subset h0
      (ZFSet.empty_subset _)))⟩ (by zfdef) fun C hC ↦ ?_).2 using 1
  · ext x
    simp only [ZFSet.mem_inter, ZFSet.mem_sep, ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false,
      forall_eq_or_imp, forall_eq]
    exact ⟨fun h ↦ ⟨hC₁.1 h.1, h⟩, fun h ↦ h.2⟩
  · have hC' : IsClubInAt κ C := by
      simp only [ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false] at hC
      rcases hC with rfl | rfl <;> assumption
    rwa [sep_mem_eq_of_subset hC'.1]

/-- The diagonal intersection of a definable family of clubs in `κ` is a club in `κ`. -/
theorem isClubInAt_diagonal (hR : Definable2 M R)
    (h : ∀ i ∈ κ, IsClubInAt κ (ZFSet.sep (R i) κ)) :
    ZFSet.sep (fun δ ↦ ∀ i ∈ δ, R i δ) κ ∈ M ∧
      IsClubInAt κ (ZFSet.sep (fun δ ↦ ∀ i ∈ δ, R i δ) κ) := by
  have ho := hr.1.1.1
  have hs := (isLimitOrdinal_of_isCardinalIn hκ hr.1.1 hr.1.2.1).2.2
  -- the larger of two elements of an ordinal below `κ`
  have hmax {δ i γ : ZFSet.{u}} (hδ : δ ∈ κ) (hi : i ∈ δ) (hγ : γ ∈ δ) :
      ∃ m ∈ δ, i ∈ insert m m ∧ ∀ ξ ∈ κ, m ∈ ξ → γ ∈ ξ ∧ i ∈ ξ := by
    have hoδ := ho.mem hδ
    have hm := union_mem_of_isOrdinal hoδ hi hγ
    have hsub {x ξ : ZFSet.{u}} (hx : x ∈ δ) (hxm : x ⊆ i ∪ γ) (hξ : ξ ∈ κ) (h : i ∪ γ ∈ ξ) :
        x ∈ ξ := (hoδ.mem hx).mem_of_subset_of_mem (ho.mem hξ) hxm h
    have h1 : i ⊆ i ∪ γ := fun x hx ↦ ZFSet.mem_union.mpr (.inl hx)
    exact ⟨_, hm, ZFSet.mem_insert_iff.mpr (((hoδ.mem hi).subset_iff_eq_or_mem (hoδ.mem hm)).mp h1),
      fun ξ hξ h ↦ ⟨hsub hγ (fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)) hξ h, hsub hi h1 hξ h⟩⟩
  refine isClubInAt_sep hκ hr (R := fun γ β ↦ ∀ i ∈ insert γ γ, ∃ ξ ∈ β, γ ∈ ξ ∧ R i ξ)
    (by zfdef [hR]) (by zfdef [hR]) (fun γ hγ ↦ ?_) (fun δ hδ h0 hδR i hi ↦ ?_)
    fun α hα hne hl i hi ↦ ?_
  · have hγM := trans hκ hγ
    refine exists_bound_of_regular hκ hr (trans hκ (hs γ hγ))
      ⟨_, hs γ hγ, hasInjectionIn_refl (trans hκ (hs γ hγ))⟩ (R := fun i ξ ↦ γ ∈ ξ ∧ R i ξ)
      (by zfdef [hR]) fun i hi ↦ ?_
    obtain ⟨ξ, hξ, hγξ⟩ := (h i (ho.mem_trans hi (hs γ hγ))).2.1 γ hγ
    exact ⟨ξ, (ZFSet.mem_sep.mp hξ).1, hγξ, (ZFSet.mem_sep.mp hξ).2⟩
  · refine (ZFSet.mem_sep.mp ((h i (ho.mem_trans hi hδ)).2.2 δ hδ
      (fun he ↦ ZFSet.notMem_empty _ (he ▸ h0)) fun γ hγ ↦ ?_)).2
    obtain ⟨m, hm, him, hb⟩ := hmax hδ hi hγ
    obtain ⟨β, hβ, -, β', hβ', h⟩ := hδR m hm
    obtain ⟨ξ, hξ, hmξ, hiξ⟩ := h i him
    have hξδ := (ho.mem hδ).mem_trans hξ ((ho.mem hδ).mem_trans hβ' hβ)
    have hξκ := ho.mem_trans hξδ hδ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξκ, hiξ⟩, (hb ξ hξκ hmξ).1, hξδ⟩
  · refine (ZFSet.mem_sep.mp ((h i (ho.mem_trans hi hα)).2.2 α hα hne fun β hβ ↦ ?_)).2
    obtain ⟨m, hm, -, hb⟩ := hmax hα hi hβ
    obtain ⟨γ, hγ, hQ, hmγ, hγα⟩ := hl m hm
    obtain ⟨h1, h2⟩ := hb γ hγ hmγ
    exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, hQ i h2⟩, h1, hγα⟩

/-- The limit points of an unbounded subset of `κ` form a club in `κ`. -/
theorem isClubInAt_limitPoints {A : ZFSet.{u}} (hA : A ∈ M) (hAκ : A ⊆ κ)
    (hAu : ∀ α ∈ κ, ∃ β ∈ A, α ∈ β) :
    ZFSet.sep (fun α ↦ IsLimitOrdinal α ∧ ∀ β ∈ α, ∃ γ ∈ A, β ∈ γ ∧ γ ∈ α) κ ∈ M ∧
      IsClubInAt κ
        (ZFSet.sep (fun α ↦ IsLimitOrdinal α ∧ ∀ β ∈ α, ∃ γ ∈ A, β ∈ γ ∧ γ ∈ α) κ) := by
  have ho := hr.1.1.1
  have h0 := empty_mem M
  have key {α : ZFSet.{u}} (hα : α ∈ κ) (hne : α ≠ ∅)
      (h : ∀ β ∈ α, ∃ γ ∈ A, β ∈ γ ∧ γ ∈ α) :
      IsLimitOrdinal α ∧ ∀ β ∈ α, ∃ γ ∈ A, β ∈ γ ∧ γ ∈ α :=
    ⟨⟨ho.mem hα, hne, fun β hβ ↦ by
      obtain ⟨γ, -, hβγ, hγ⟩ := h β hβ
      have hoγ := (ho.mem hα).mem hγ
      exact (ZFSet.isOrdinal_succ (hoγ.mem hβγ)).mem_of_subset_of_mem (ho.mem hα) (fun x hx ↦ by
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
        exacts [hβγ, hoγ.mem_trans hx hβγ]) hγ⟩, h⟩
  refine isClubInAt_sep hκ hr (R := fun γ β ↦ β ∈ A ∧ γ ∈ β)
    (by unfold IsLimitOrdinal; zfdef) (by zfdef)
    (fun γ hγ ↦ let ⟨β, h1, h2⟩ := hAu γ hγ; ⟨β, hAκ h1, h1, h2⟩)
    (fun δ hδ h0 h ↦ key hδ (fun he ↦ ZFSet.notMem_empty _ (he ▸ h0)) fun γ hγ ↦ ?_)
    fun α hα hne h ↦ key hα hne fun β hβ ↦ ?_
  · obtain ⟨β, hβ, -, β', hβ', h1, h2⟩ := h γ hγ
    exact ⟨β', h1, h2, (ho.mem hδ).mem_trans hβ' hβ⟩
  · obtain ⟨γ, -, hγ, hβγ, hγα⟩ := h β hβ
    obtain ⟨ξ, hξ, hβξ, hξγ⟩ := hγ.2 β hβγ
    exact ⟨ξ, hξ, hβξ, (ho.mem hα).mem_trans hξγ hγα⟩

/-- The ordinals closed under fewer than `κ` functions from `κ` to `κ` form a club in `κ`. -/
theorem isClubInAt_closedUnder {I φ : ZFSet.{u}} (hI : I ∈ M)
    (hc : ∃ μ ∈ κ, HasInjectionIn M I μ) (hφ : φ ∈ M) (hφf : ZFSet.IsFunc (ZFSet.prod I κ) κ φ) :
    ZFSet.sep (fun α ↦ ∀ n ∈ I, ∀ ξ ∈ α, apply φ (ZFSet.pair n ξ) ∈ α) κ ∈ M ∧
      IsClubInAt κ
        (ZFSet.sep (fun α ↦ ∀ n ∈ I, ∀ ξ ∈ α, apply φ (ZFSet.pair n ξ) ∈ α) κ) := by
  have ho := hr.1.1.1
  refine isClubInAt_sep hκ hr (R := fun γ β ↦ ∀ n ∈ I, ∃ ξ ∈ β, ξ = apply φ (ZFSet.pair n γ))
    (by zfdef) (by zfdef) (fun γ hγ ↦ ?_) (fun δ hδ _ h n hn ξ hξ ↦ ?_)
    fun α hα _ h n hn ξ hξ ↦ ?_
  · have hγM := trans hκ hγ
    exact exists_bound_of_regular hκ hr hI hc (R := fun n ξ ↦ ξ = apply φ (ZFSet.pair n γ))
      (by zfdef) fun n hn ↦ ⟨_, apply_mem_codomain hφf (ZFSet.pair_mem_prod.mpr ⟨hn, hγ⟩), rfl⟩
  · obtain ⟨β, hβ, -, β', hβ', h⟩ := h ξ hξ
    obtain ⟨_, h, rfl⟩ := h n hn
    exact (ho.mem hδ).mem_trans h ((ho.mem hδ).mem_trans hβ' hβ)
  · obtain ⟨γ, -, hγ, hξγ, hγα⟩ := h ξ hξ
    exact (ho.mem hα).mem_trans (hγ n hn ξ hξγ) hγα

/-- The ordinals above a given one form a club in `κ`. -/
theorem isClubInAt_above {α : ZFSet.{u}} (hα : α ∈ κ) :
    ZFSet.sep (fun δ ↦ α ∈ δ) κ ∈ M ∧ IsClubInAt κ (ZFSet.sep (fun δ ↦ α ∈ δ) κ) := by
  have ho := hr.1.1.1
  have hαM := trans hκ hα
  have hs := (isLimitOrdinal_of_isCardinalIn hκ hr.1.1 hr.1.2.1).2.2
  refine ⟨sep_mem_of_definable (by zfdef) hκ, ZFSet.sep_subset, fun β hβ ↦ ?_,
    fun δ hδ hne h ↦ ZFSet.mem_sep.mpr ⟨hδ, ?_⟩⟩
  · exact ⟨_, ZFSet.mem_sep.mpr ⟨union_mem_of_isOrdinal ho (hs α hα) (hs β hβ), by simp⟩, by simp⟩
  · obtain ⟨β, hβ⟩ := (ZFSet.eq_empty_or_nonempty _).resolve_left hne
    obtain ⟨γ, hγ, -, hγδ⟩ := h β hβ
    exact (ho.mem hδ).mem_trans (ZFSet.mem_sep.mp hγ).2 hγδ

theorem IsStationaryInAt.inter_club {S C : ZFSet.{u}} (hS : IsStationaryInAt M κ S) (hC : C ∈ M)
    (hCc : IsClubInAt κ C) : IsStationaryInAt M κ (S ∩ C) := by
  refine ⟨fun x hx ↦ hS.1 (ZFSet.mem_inter.mp hx).1, fun D hD hDc ↦ ?_⟩
  obtain ⟨h1, h2⟩ := isClubInAt_inter hκ hr hC hD hCc hDc
  obtain ⟨α, h3, h4⟩ := hS.2 _ h1 h2
  exact ⟨α, ZFSet.mem_inter.mpr ⟨h3, (ZFSet.mem_inter.mp h4).1⟩, (ZFSet.mem_inter.mp h4).2⟩

/-- The pressing-down lemma for a regular uncountable cardinal of a transitive model: if each
member `γ` of a stationary set is related to some `ξ ∈ γ`, then one `ξ` is related to stationarily
many `γ`. -/
theorem IsStationaryInAt.press {S : ZFSet.{u}} (hS : IsStationaryInAt M κ S) (hSM : S ∈ M)
    (hR : Definable2 M R) (h : ∀ γ ∈ S, ∃ ξ ∈ γ, R ξ γ) :
    ∃ ξ ∈ κ, IsStationaryInAt M κ (ZFSet.sep (R ξ) S) := by
  have h0 := empty_mem M
  by_contra! hno
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := M) (I := κ) (B := powersetIn M κ)
    (P := fun ξ C ↦ IsClubInAt κ C ∧ ∀ γ ∈ C, γ ∈ S → ¬ R ξ γ) hκ (powersetIn_mem hκ)
    (by unfold IsClubInAt; zfdef [hR]) fun ξ hξ ↦ by
      have h1 := hno ξ hξ
      simp only [IsStationaryInAt, not_and, not_forall, not_exists] at h1
      obtain ⟨C, hC, hCc, h1⟩ := h1 fun x hx ↦ hS.1 (ZFSet.mem_sep.mp hx).1
      exact ⟨C, (mem_powersetIn hκ).mpr ⟨hC, hCc.1⟩, hCc, fun γ hγ hγS hr ↦
        h1 γ (ZFSet.mem_sep.mpr ⟨hγS, hr⟩) hγ⟩
  obtain ⟨hD, hDc⟩ := isClubInAt_diagonal hκ hr (R := fun ξ δ ↦ δ ∈ apply f ξ) (by zfdef)
    fun ξ hξ ↦ (sep_mem_eq_of_subset (hfs ξ hξ).1.1).symm ▸ (hfs ξ hξ).1
  obtain ⟨δ, hδ, hδD⟩ := hS.2 _ hD hDc
  obtain ⟨hδκ, hδD⟩ := ZFSet.mem_sep.mp hδD
  obtain ⟨ξ, hξ, hξδ⟩ := h δ hδ
  exact (hfs ξ (hr.1.1.1.mem_trans hξ hδκ)).2 δ (hδD ξ hξ) hδ hξδ

end TopologyByExample.Forcing
