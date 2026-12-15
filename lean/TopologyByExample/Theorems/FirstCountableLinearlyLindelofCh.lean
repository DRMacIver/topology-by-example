/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Sequences

/-!
# Under CH, first-countable linearly Lindelöf Hausdorff spaces are Lindelöf

A space is *linearly Lindelöf* if every open cover that is linearly ordered by inclusion has a
countable subcover. Arhangel'skii and Buzyakova showed that a first-countable linearly Lindelöf
space has at most `𝔠` points, and a linearly Lindelöf space of network weight below `ℵ_ω` is
Lindelöf. Under CH these combine: every first-countable, Hausdorff, linearly Lindelöf space is
Lindelöf. This file proves that consequence directly, by one closing-off argument of length `ω₁`.

## Main results

* `TopologyByExample.LinearlyLindelof.mk_closure_le_pow_aleph0`: in a first-countable Hausdorff
  space, `#(closure s) ≤ #s ^ ℵ₀`.
* `TopologyByExample.LinearlyLindelof.lindelofSpace_of_ch`: under `𝔠 = ℵ₁`, a first-countable
  Hausdorff space in which every open cover linearly ordered by inclusion has a countable subcover
  is Lindelöf.

## Proof

Fix an open cover and, for each point `x`, a member `U x` of it containing `x`. Close off along
`ω₁`: each stage adds the closure of what has been built so far and, for every countable subset `C`
built so far, a point outside `⋃ c ∈ C, U c` if there is one. Under CH every stage has at most
`ℵ₁` points (closures by the first lemma, countable subsets since `ℵ₁ ^ ℵ₀ = ℵ₁`), so the union `F`
has at most `ℵ₁` points; it is closed because a sequence in `F` lies in one stage. Listing `F`
along `ω₁` gives an increasing open cover `Fᶜ ∪ ⋃ {U y : y listed before ξ}`; a countable subcover
yields a countable `C ⊆ F` with `F ⊆ ⋃ c ∈ C, U c`. As `C` lies in one stage, a point outside that
union would have been added to `F`; so the countably many `U c` cover the space.

## References

* A. V. Arhangel'skii and R. Z. Buzyakova, *On linearly Lindelöf and strongly discrete
  Lindelöf spaces*, Proc. Amer. Math. Soc. 127 (1999), Thm 3.1 (reported in E. Pearl's chapter
  of *Open Problems in Topology II*; the closing-off argument here is our own reconstruction).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Topology Filter

universe u

namespace TopologyByExample.LinearlyLindelof

/-- In a first-countable Hausdorff space the closure of a set `s` has at most `#s ^ ℵ₀` points:
every point of the closure is the limit of a sequence in `s`. -/
theorem mk_closure_le_pow_aleph0 {X : Type u} [TopologicalSpace X] [T2Space X]
    [FirstCountableTopology X] (s : Set X) : #(closure s) ≤ #s ^ ℵ₀ := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | ⟨a, -⟩
  · simp
  have : Nonempty X := ⟨a⟩
  let g : (ℕ → s) → X := fun f ↦ limUnder atTop fun n ↦ (f n : X)
  have hsub : closure s ⊆ range g := by
    intro x hx
    obtain ⟨f, hfs, hfx⟩ := mem_closure_iff_seq_limit.1 hx
    exact ⟨fun n ↦ ⟨f n, hfs n⟩, hfx.limUnder_eq⟩
  calc #(closure s) ≤ #(range g) := mk_le_mk_of_subset hsub
    _ ≤ #(ℕ → s) := mk_range_le
    _ = #s ^ ℵ₀ := by rw [mk_arrow]; simp

section Omega1

/-- The well order `ω₁`, as a type. -/
private abbrev Omega1 : Type u := (ℵ₁ : Cardinal.{u}).ord.ToType

private lemma mk_omega : #Omega1.{u} = ℵ₁ := mk_ord_toType _

private lemma not_countable_univ : ¬ (Set.univ : Set Omega1.{u}).Countable := fun hc ↦ by
  have h : #Omega1.{u} ≤ ℵ₀ := by
    rw [← mk_univ]
    exact le_aleph0_iff_set_countable.2 hc
  rw [mk_omega] at h
  exact (lt_aleph_one_iff.2 h).ne rfl

private lemma countable_Iio (i : Omega1.{u}) : (Iio i).Countable := by
  have h := mk_Iio_lt i (by rw [mk_omega, Ordinal.type_toType])
  rw [mk_omega] at h
  exact le_aleph0_iff_set_countable.1 (lt_aleph_one_iff.1 h)

private lemma countable_Iic (i : Omega1.{u}) : (Iic i).Countable := by
  rw [← insert_Iio]
  exact (countable_Iio i).insert i

/-- Every countable subset of `ω₁` is bounded above. -/
private lemma bddAbove_of_countable {S : Set Omega1.{u}} (hS : S.Countable) : BddAbove S := by
  by_contra h
  refine not_countable_univ ((hS.biUnion fun s _ ↦ countable_Iic s).mono fun i _ ↦ ?_)
  obtain ⟨s, hs, hlt⟩ := not_bddAbove_iff.1 h i
  exact mem_biUnion hs hlt.le

private lemma exists_gt (i : Omega1.{u}) : ∃ j, i < j := by
  by_contra! h
  exact not_countable_univ ((countable_Iic i).mono fun j _ ↦ h j)

/-- **Under CH, first-countable linearly Lindelöf Hausdorff spaces are Lindelöf.** The hypothesis
`hLL` says that `X` is linearly Lindelöf: every open cover linearly ordered by inclusion has a
countable subcover. -/
theorem lindelofSpace_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{u})) {X : Type u} [TopologicalSpace X]
    [T2Space X] [FirstCountableTopology X]
    (hLL : ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      (∀ U ∈ 𝒰, ∀ V ∈ 𝒰, U ⊆ V ∨ V ⊆ U) → ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = Set.univ) :
    LindelofSpace X := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {ι} V hVo hcov ↦ ?_⟩
  choose τ hτ using fun x : X ↦ mem_iUnion.1 (hcov (mem_univ x))
  let U : X → Set X := fun x ↦ V (τ x)
  have hUo (x : X) : IsOpen (U x) := hVo _
  have hxU (x : X) : x ∈ U x := hτ x
  -- A witness outside `⋃ c ∈ C, U c`, if there is one.
  let w : Set X → Set X := fun C ↦
    if h : ∃ x, x ∉ ⋃ c ∈ C, U c then {h.choose} else ∅
  have hw_le (C : Set X) : #(w C) ≤ 1 := by
    dsimp only [w]
    split_ifs
    · exact (mk_singleton _).le
    · simp
  have hw_mem (C : Set X) (hne : ⋃ c ∈ C, U c ≠ Set.univ) : ∃ x ∈ w C, x ∉ ⋃ c ∈ C, U c := by
    have h : ∃ x, x ∉ ⋃ c ∈ C, U c := by
      by_contra! h'
      exact hne (eq_univ_of_forall h')
    refine ⟨h.choose, ?_, h.choose_spec⟩
    simp only [w, h, ↓reduceDIte, mem_singleton_iff]
  let step : Set X → Set X := fun S ↦
    closure S ∪ ⋃ t : {t : Set S // #t ≤ ℵ₀}, w (Subtype.val '' t.val)
  have hpow : (ℵ₁ : Cardinal.{u}) ^ ℵ₀ = ℵ₁ := by rw [← hCH, continuum_power_aleph0]
  have hstep_card (S : Set X) (hS : #S ≤ ℵ₁) : #(step S) ≤ ℵ₁ := by
    have h1 : #(closure S) ≤ ℵ₁ :=
      (mk_closure_le_pow_aleph0 S).trans ((power_le_power_right hS).trans hpow.le)
    have h2 : #(⋃ t : {t : Set S // #t ≤ ℵ₀}, w (Subtype.val '' t.val)) ≤ ℵ₁ := by
      refine (mk_iUnion_le _).trans ?_
      calc #{t : Set S // #t ≤ ℵ₀} * ⨆ t : {t : Set S // #t ≤ ℵ₀}, #(w (Subtype.val '' t.val))
          ≤ ℵ₁ * 1 := by
            refine mul_le_mul' ((mk_bounded_set_le S ℵ₀).trans ?_) (ciSup_le' fun t ↦ hw_le _)
            refine (power_le_power_right (max_le hS aleph0_lt_aleph_one.le)).trans hpow.le
        _ = ℵ₁ := mul_one _
    exact (mk_union_le _ _).trans ((add_le_add h1 h2).trans (add_eq_self aleph0_lt_aleph_one.le).le)
  -- The closing-off along `ω₁`.
  let A : Omega1.{u} → Set X :=
    wellFounded_lt.fix fun i rec ↦ ⋃ j : Iio i, step (rec j.val j.property)
  have hA (i : Omega1.{u}) : A i = ⋃ j : Iio i, step (A j.val) := wellFounded_lt.fix_eq _ i
  have hstep_sub {i j : Omega1.{u}} (h : j < i) : step (A j) ⊆ A i := by
    rw [hA i]
    exact subset_iUnion_of_subset ⟨j, h⟩ subset_rfl
  have hsub_step (S : Set X) : S ⊆ step S := subset_closure.trans subset_union_left
  have hmono {i j : Omega1.{u}} (h : j ≤ i) : A j ⊆ A i := by
    rcases h.lt_or_eq with h | rfl
    · exact (hsub_step _).trans (hstep_sub h)
    · exact subset_rfl
  have hA_card (i : Omega1.{u}) : #(A i) ≤ ℵ₁ := by
    refine wellFounded_lt.induction (C := fun i ↦ #(A i) ≤ ℵ₁) i fun i ih ↦ ?_
    · rw [hA i]
      refine (mk_iUnion_le _).trans ?_
      calc #(Iio i) * ⨆ j : Iio i, #(step (A j.val)) ≤ ℵ₁ * ℵ₁ :=
            mul_le_mul' ((le_aleph0_iff_set_countable.2 (countable_Iio i)).trans
              aleph0_lt_aleph_one.le) (ciSup_le' fun j ↦ hstep_card _ (ih j.val j.property))
        _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  let F : Set X := ⋃ i, A i
  have hF_card : #F ≤ ℵ₁ := by
    refine (mk_iUnion_le _).trans ?_
    calc #Omega1.{u} * ⨆ i, #(A i) ≤ ℵ₁ * ℵ₁ := mul_le_mul' mk_omega.le (ciSup_le' hA_card)
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  have hstep_F (i : Omega1.{u}) : step (A i) ⊆ F := by
    obtain ⟨j, hj⟩ := exists_gt i
    exact (hstep_sub hj).trans (subset_iUnion A j)
  -- A countable subset of `F` lies in one stage.
  have hbound (C : Set X) (hCF : C ⊆ F) (hCc : C.Countable) : ∃ b, C ⊆ A b := by
    choose k hk using fun c : C ↦ mem_iUnion.1 (hCF c.property)
    have : Countable C := hCc.to_subtype
    obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range k)
    exact ⟨b, fun c hc ↦ hmono (hb ⟨⟨c, hc⟩, rfl⟩) (hk ⟨c, hc⟩)⟩
  have hFc : IsClosed F := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨f, hfF, hfx⟩ := mem_closure_iff_seq_limit.1 hx
    obtain ⟨b, hb⟩ := hbound (range f) (range_subset_iff.2 hfF) (countable_range f)
    have hxb : x ∈ closure (A b) :=
      mem_closure_of_tendsto hfx (Eventually.of_forall fun n ↦ hb ⟨n, rfl⟩)
    exact hstep_F b (subset_union_left hxb)
  -- List `F` along `ω₁` and use linear Lindelöfness.
  obtain ⟨e⟩ := (Cardinal.le_def F Omega1.{u}).1 (hF_card.trans mk_omega.ge)
  let W : Omega1.{u} → Set X := fun ξ ↦ Fᶜ ∪ ⋃ (y : F) (_ : e y < ξ), U y
  have hWmono {ξ ζ : Omega1.{u}} (h : ξ ≤ ζ) : W ξ ⊆ W ζ :=
    union_subset_union_right _ (iUnion₂_mono' fun y hy ↦ ⟨y, hy.trans_le h, subset_rfl⟩)
  obtain ⟨𝒱, h𝒱W, h𝒱c, h𝒱cov⟩ := hLL (range W)
    (by
      rintro _ ⟨ξ, rfl⟩
      exact hFc.isOpen_compl.union (isOpen_iUnion fun y ↦ isOpen_iUnion fun _ ↦ hUo y))
    (by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ F
      · obtain ⟨ξ, hξ⟩ := exists_gt (e ⟨x, hx⟩)
        exact ⟨W ξ, ⟨ξ, rfl⟩, Or.inr (mem_iUnion₂.2 ⟨⟨x, hx⟩, hξ, hxU x⟩)⟩
      · obtain ⟨ξ⟩ : Nonempty Omega1.{u} :=
          mk_ne_zero_iff.1 (by rw [mk_omega]; exact (aleph0_pos.trans aleph0_lt_aleph_one).ne')
        exact ⟨W ξ, ⟨ξ, rfl⟩, Or.inl hx⟩)
    (by
      rintro _ ⟨ξ, rfl⟩ _ ⟨ζ, rfl⟩
      rcases le_total ξ ζ with h | h
      · exact Or.inl (hWmono h)
      · exact Or.inr (hWmono h))
  choose ξV hξV using fun V : 𝒱 ↦ h𝒱W V.property
  let C : Set X := {y | ∃ h : y ∈ F, ∃ V : 𝒱, e ⟨y, h⟩ < ξV V}
  have hCF : C ⊆ F := fun y ⟨h, _⟩ ↦ h
  have hCc : C.Countable := by
    have : Countable 𝒱 := h𝒱c.to_subtype
    refine (countable_iUnion fun V : 𝒱 ↦
      ((countable_Iio (ξV V)).preimage e.injective).image Subtype.val).mono ?_
    rintro y ⟨h, V, hV⟩
    exact mem_iUnion.2 ⟨V, ⟨y, h⟩, hV, rfl⟩
  have hFC : F ⊆ ⋃ c ∈ C, U c := by
    intro y hy
    obtain ⟨V, hV𝒱, hyV⟩ := h𝒱cov.symm ▸ mem_univ y
    rw [← show W (ξV ⟨V, hV𝒱⟩) = V from hξV ⟨V, hV𝒱⟩] at hyV
    rcases hyV with hyV | hyV
    · exact (hyV hy).elim
    · obtain ⟨y', hy'lt, hyU⟩ := mem_iUnion₂.1 hyV
      exact mem_iUnion₂.2 ⟨y'.val, ⟨y'.property, ⟨V, hV𝒱⟩, hy'lt⟩, hyU⟩
  obtain ⟨b, hCb⟩ := hbound C hCF hCc
  have hcovC : ⋃ c ∈ C, U c = Set.univ := by
    by_contra hne
    obtain ⟨x, hxw, hxn⟩ := hw_mem C hne
    let t : {t : Set (A b) // #t ≤ ℵ₀} :=
      ⟨Subtype.val ⁻¹' C, le_aleph0_iff_set_countable.2 (hCc.preimage Subtype.val_injective)⟩
    have himg : Subtype.val '' t.val = C := by
      simp only [t, Subtype.image_preimage_coe, inter_eq_right.2 hCb]
    have hxstep : x ∈ step (A b) :=
      Or.inr (mem_iUnion.2 ⟨t, himg ▸ hxw⟩)
    exact hxn (hFC (hstep_F b hxstep))
  refine ⟨τ '' C, hCc.image τ, fun x _ ↦ ?_⟩
  obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.1 (hcovC.symm ▸ mem_univ x)
  exact mem_iUnion₂.2 ⟨τ c, mem_image_of_mem τ hc, hxc⟩

end Omega1

end TopologyByExample.LinearlyLindelof
