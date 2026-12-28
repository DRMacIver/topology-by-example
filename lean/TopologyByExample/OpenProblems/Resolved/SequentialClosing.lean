/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.Sequences

/-!
# Sequential linearly Lindelöf spaces under the continuum hypothesis

Under CH every sequential Hausdorff space in which every open cover linearly ordered by inclusion
has a countable subcover is Lindelöf. Fix an open cover and a member `U x` around each point `x`.
Close off along `ω₁`: each stage adds the limits of the convergent sequences built so far and, for
every countable subset `C` built so far, a point outside the union of the sets `U c` with `c ∈ C`,
if there is one. The union `F` of the stages is closed since the space is sequential, and it has at
most `ℵ₁` points. An enumeration of `F` along `ω₁` gives an increasing open cover, and a countable
subcover of it gives a countable `C ⊆ F` with `F ⊆ ⋃ c ∈ C, U c`. As `C` lies in one stage, the
sets `U c` with `c ∈ C` cover the space.

The argument is that of `TopologyByExample.Theorems.SparseTwin008` for first countable spaces, with
closures replaced by sequential closures; the first countable case is due to Arhangel'skii and
Buzyakova, *On linearly Lindelöf and strongly discrete Lindelöf spaces*, Proc. Amer. Math. Soc. 127
(1999).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster, adapting a file written by Claude (Anthropic's AI model) under the direction of
David R. MacIver.
-/

open Set Cardinal Topology Filter

universe u

namespace TopologyByExample.OpenProblems.Resolved.SequentialClosingOff

/-- In a Hausdorff space there are at most `#s ^ ℵ₀` limits of sequences in a set `s`. -/
theorem mk_seqClosure_le {X : Type u} [TopologicalSpace X] [T2Space X] (s : Set X) :
    #(seqClosure s) ≤ #s ^ ℵ₀ := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | ⟨a, -⟩
  · have : seqClosure (∅ : Set X) = ∅ :=
      eq_empty_of_subset_empty (seqClosure_subset_closure.trans closure_empty.subset)
    simp [this]
  have : Nonempty X := ⟨a⟩
  let g : (ℕ → s) → X := fun f ↦ limUnder atTop fun n ↦ (f n : X)
  have hsub : seqClosure s ⊆ range g := by
    intro x hx
    obtain ⟨f, hfs, hfx⟩ := hx
    exact ⟨fun n ↦ ⟨f n, hfs n⟩, hfx.limUnder_eq⟩
  calc #(seqClosure s) ≤ #(range g) := mk_le_mk_of_subset hsub
    _ ≤ #(ℕ → s) := mk_range_le
    _ = #s ^ ℵ₀ := by rw [mk_arrow]; simp only [lift_uzero, mk_eq_aleph0, lift_aleph0]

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

/-- Under CH every sequential linearly Lindelöf Hausdorff space is Lindelöf. The hypothesis `hLL`
says that every open cover linearly ordered by inclusion has a countable subcover. -/
theorem lindelofSpace_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{u})) {X : Type u} [TopologicalSpace X]
    [T2Space X] [SequentialSpace X]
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
    · simp only [mk_eq_zero, zero_le]
  have hw_mem (C : Set X) (hne : ⋃ c ∈ C, U c ≠ Set.univ) : ∃ x ∈ w C, x ∉ ⋃ c ∈ C, U c := by
    have h : ∃ x, x ∉ ⋃ c ∈ C, U c := by
      by_contra! h'
      exact hne (eq_univ_of_forall h')
    refine ⟨h.choose, ?_, h.choose_spec⟩
    simp only [w, h, ↓reduceDIte, mem_singleton_iff]
  let step : Set X → Set X := fun S ↦
    seqClosure S ∪ ⋃ t : {t : Set S // #t ≤ ℵ₀}, w (Subtype.val '' t.val)
  have hpow : (ℵ₁ : Cardinal.{u}) ^ ℵ₀ = ℵ₁ := by rw [← hCH, continuum_power_aleph0]
  have hstep_card (S : Set X) (hS : #S ≤ ℵ₁) : #(step S) ≤ ℵ₁ := by
    have h1 : #(seqClosure S) ≤ ℵ₁ :=
      (mk_seqClosure_le S).trans ((power_le_power_right hS).trans hpow.le)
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
  have hsub_step (S : Set X) : S ⊆ step S := subset_seqClosure.trans subset_union_left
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
    refine IsSeqClosed.isClosed fun f x hfF hfx ↦ ?_
    obtain ⟨b, hb⟩ := hbound (range f) (range_subset_iff.2 hfF) (countable_range f)
    have hxb : x ∈ seqClosure (A b) := ⟨f, fun n ↦ hb ⟨n, rfl⟩, hfx⟩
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

/-- Under CH every sequential linearly Lindelöf Tychonoff space is Lindelöf. -/
public theorem op0960_not_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Opit2Ch18To37.KojmanLubitchSequentialLinearlyLindelofNonLindelofZfc := by
  rintro ⟨X, _, _, _, hL, hn⟩
  exact hn (lindelofSpace_of_ch h hL)

end TopologyByExample.OpenProblems.Resolved.SequentialClosingOff
