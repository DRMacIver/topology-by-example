/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.SetTheory.Cardinal.Ordinal
import Mathlib.Topology.Connected.Basic

/-!
# Every connected Hausdorff CDH space is 2-homogeneous

Formalizes J. van Mill's theorem from *On countably dense homogeneous spaces* (2013)
for unordered pairs:

1. **CDH implies wCDH**: for any finite `F` and countable dense `D, E ⊆ Fᶜ`, a transfinite
   recursion of length `ω₁` with a countable-fiber pressing-down argument produces a
   self-homeomorphism fixing `F` pointwise and sending `D` into `E`.
2. **Stabilizer orbits are clopen in `Fᶜ`**: consequently every connected subset of `Fᶜ` lies
   in a single orbit of the pointwise stabilizer of `F`, and in particular `X` is homogeneous.
3. **Components of `{p}ᶜ` are open and have connected closure `C ∪ {p}`**: via Kuratowski's
   lemma (if `C` is a component of `{p}ᶜ` then `Cᶜ` is connected) and wCDH.
4. **`{p}ᶜ` has at most two components**: otherwise wCDH yields a self-homeomorphism fixing
   representatives of three components while moving `p` into one of them, yielding a connected
   set meeting two clopen pieces of `{p}ᶜ`.
5. **2-homogeneity**: combining homogeneity, stabilizer transitivity on components, and the
   bound of at most two components of each punctured space gives `h '' {a₁, a₂} = {b₁, b₂}`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2122

open Set Topology TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit1SetTheoretic
open scoped Cardinal

/-! ### Ordinal helpers on `ω₁` -/

private abbrev Omega1 : Type := (ℵ₁ : Cardinal.{0}).ord.ToType

private theorem mk_omega1 : #Omega1 = ℵ₁ := by simp [Omega1]

private theorem countable_Iio_omega1 (α : Omega1) : (Iio α).Countable := by
  have h := Cardinal.mk_Iio_lt α (by rw [mk_omega1, Ordinal.type_toType])
  rw [mk_omega1] at h
  exact Cardinal.le_aleph0_iff_set_countable.mp (Cardinal.lt_aleph_one_iff.mp h)

private theorem countable_Iic_omega1 (α : Omega1) : (Iic α).Countable := by
  have h : Iic α = Iio α ∪ {α} := by
    ext β
    simp [le_iff_lt_or_eq]
  rw [h]
  exact (countable_Iio_omega1 α).union (countable_singleton α)

private theorem not_countable_univ_omega1 : ¬ (univ : Set Omega1).Countable := by
  intro hc
  have hle : #Omega1 ≤ ℵ₀ := by
    rw [← Cardinal.mk_univ]
    exact Cardinal.le_aleph0_iff_set_countable.mpr hc
  rw [mk_omega1] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_aleph_one

private theorem exists_gt_of_countable_omega1 {S : Set Omega1} (hS : S.Countable) :
    ∃ γ : Omega1, ∀ α ∈ S, α < γ := by
  have hU : (⋃ α ∈ S, Iic α).Countable := hS.biUnion fun α _ => countable_Iic_omega1 α
  have hne : (univ \ ⋃ α ∈ S, Iic α).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    exact not_countable_univ_omega1 (hU.mono h)
  obtain ⟨γ, -, hγ⟩ := hne
  refine ⟨γ, fun α hα => ?_⟩
  by_contra hle
  exact hγ (mem_biUnion hα (not_lt.mp hle))

private theorem nonempty_omega1 : Nonempty Omega1 := by
  obtain ⟨γ, -⟩ := exists_gt_of_countable_omega1 (countable_empty (α := Omega1))
  exact ⟨γ⟩

/-! ### Step 0: Basic facts about connected Hausdorff nontrivial spaces -/

section Basic

variable {X : Type} [TopologicalSpace X] [T2Space X] [ConnectedSpace X]

private theorem not_isOpen_singleton_of_nontrivial [Nontrivial X] (x : X) :
    ¬ IsOpen ({x} : Set X) := by
  intro ho
  have hcl : IsClopen ({x} : Set X) := ⟨isClosed_singleton, ho⟩
  have huniv : ({x} : Set X) = univ :=
    isClopen_iff.mp hcl |>.resolve_left (singleton_nonempty x).ne_empty
  obtain ⟨y, hy⟩ := exists_ne x
  have : y ∈ ({x} : Set X) := by rw [huniv]; trivial
  exact hy this

private theorem dense_compl_finset [Nontrivial X] (F : Finset X) :
    Dense ((F : Set X)ᶜ) := by
  classical
  rw [dense_iff_inter_open]
  intro U hU hne
  by_contra h
  rw [not_nonempty_iff_eq_empty] at h
  have hUF : U ⊆ (F : Set X) := fun x hx => by
    by_contra hxF
    exact Set.eq_empty_iff_forall_notMem.mp h x ⟨hx, hxF⟩
  obtain ⟨x, hxU⟩ := hne
  have hxopen : IsOpen ({x} : Set X) := by
    have heq : ({x} : Set X) = U ∩ ((F.erase x : Finset X) : Set X)ᶜ := by
      ext y
      simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff, Finset.mem_coe,
        Finset.mem_erase]
      constructor
      · rintro rfl
        exact ⟨hxU, fun h' => h'.1 rfl⟩
      · rintro ⟨hyU, hy⟩
        by_contra hne'
        exact hy ⟨hne', hUF hyU⟩
    rw [heq]
    exact hU.inter (Finset.finite_toSet _).isClosed.isOpen_compl
  exact not_isOpen_singleton_of_nontrivial x hxopen

private theorem exists_countable_dense_compl_finset [Nontrivial X] [SeparableSpace X]
    (F : Finset X) :
    ∃ D : Set X, D.Countable ∧ Dense D ∧ D ⊆ (F : Set X)ᶜ := by
  obtain ⟨D₀, hD₀c, hD₀d⟩ := exists_countable_dense X
  refine ⟨D₀ ∩ (F : Set X)ᶜ, hD₀c.mono inter_subset_left, ?_, inter_subset_right⟩
  rw [dense_iff_inter_open]
  intro U hU hne
  have hUF_open : IsOpen (U ∩ (F : Set X)ᶜ) :=
    hU.inter (Finset.finite_toSet F).isClosed.isOpen_compl
  have hUF_ne : (U ∩ (F : Set X)ᶜ).Nonempty :=
    (dense_compl_finset F).inter_open_nonempty U hU hne
  obtain ⟨x, ⟨hxU, hxF⟩, hxD₀⟩ := hD₀d.inter_open_nonempty _ hUF_open hUF_ne
  exact ⟨x, hxU, hxD₀, hxF⟩

end Basic

/-! ### Step 1: CDH implies wCDH -/

section WCDH

variable {X : Type} [TopologicalSpace X]

private theorem exists_homeomorph_fixing_finset_subset
    (hCDH : IsCountablyDenseHomogeneous X)
    (F : Finset X) {D E : Set X}
    (hDc : D.Countable) (hDd : Dense D) (hDF : D ⊆ (F : Set X)ᶜ)
    (hEc : E.Countable) (hEd : Dense E) :
    ∃ f : X ≃ₜ X, (∀ x ∈ F, f x = x) ∧ f '' D ⊆ E := by
  classical
  have hFEc : ((F : Set X) ∪ E).Countable := F.countable_toSet.union hEc
  have hFEd : Dense ((F : Set X) ∪ E) := hEd.mono subset_union_right
  -- Transfinite recursion on `ω₁`: at each `α` with `Iio α` nonempty, map `F ∪ E` onto
  -- `⋃ β < α, h β '' D`.
  let step : ∀ α : Omega1, (∀ β : Omega1, β < α → X ≃ₜ X) → X ≃ₜ X := fun α rec =>
    if hne : (Iio α).Nonempty then
      let S : Set X := ⋃ β : {β : Omega1 // β < α}, rec β.val β.property '' D
      have hSc : S.Countable := by
        have : Countable {β : Omega1 // β < α} := (countable_Iio_omega1 α).to_subtype
        exact countable_iUnion fun β => hDc.image (rec β.val β.property)
      have hSd : Dense S := by
        obtain ⟨β₀, hβ₀⟩ := hne
        have hβ₀d : Dense (rec β₀ hβ₀ '' D) := by
          rw [dense_iff_closure_eq, ← Homeomorph.image_closure, hDd.closure_eq, image_univ,
            (rec β₀ hβ₀).surjective.range_eq]
        exact hβ₀d.mono
          (subset_iUnion (fun β : {β : Omega1 // β < α} => rec β.val β.property '' D) ⟨β₀, hβ₀⟩)
      Classical.choose (hCDH.2 _ _ hFEc hFEd hSc hSd)
    else
      Homeomorph.refl X
  let h : Omega1 → (X ≃ₜ X) := WellFounded.fix wellFounded_lt step
  have hh_eq : ∀ α : Omega1, (Iio α).Nonempty →
      h α '' ((F : Set X) ∪ E) = ⋃ β : {β : Omega1 // β < α}, h β.val '' D := by
    intro α hne
    have hfix : h α = step α (fun β _ => h β) := WellFounded.fix_eq wellFounded_lt step α
    rw [hfix]
    simp only [step, hne, ↓reduceDIte]
    have hSc : (⋃ β : {β : Omega1 // β < α}, h β.val '' D).Countable := by
      have : Countable {β : Omega1 // β < α} := (countable_Iio_omega1 α).to_subtype
      exact countable_iUnion fun β => hDc.image (h β.val)
    have hSd : Dense (⋃ β : {β : Omega1 // β < α}, h β.val '' D) := by
      obtain ⟨β₀, hβ₀⟩ := hne
      have hβ₀d : Dense (h β₀ '' D) := by
        rw [dense_iff_closure_eq, ← Homeomorph.image_closure, hDd.closure_eq, image_univ,
          (h β₀).surjective.range_eq]
      exact hβ₀d.mono
        (subset_iUnion (fun β : {β : Omega1 // β < α} => h β.val '' D) ⟨β₀, hβ₀⟩)
    exact Classical.choose_spec (hCDH.2 _ _ hFEc hFEd hSc hSd)
  -- For each `α` with `Iio α` nonempty and each `x ∈ F`, choose `β < α` with `h α x ∈ h β '' D`.
  have hmem : ∀ (α : Omega1), (Iio α).Nonempty → ∀ x ∈ F,
      ∃ β : Omega1, β < α ∧ h α x ∈ h β '' D := by
    intro α hne x hxF
    have h1 : h α x ∈ h α '' ((F : Set X) ∪ E) := ⟨x, Or.inl hxF, rfl⟩
    rw [hh_eq α hne, mem_iUnion] at h1
    obtain ⟨⟨β, hβα⟩, hmemβ⟩ := h1
    exact ⟨β, hβα, hmemβ⟩
  let T : Omega1 → Finset Omega1 := fun α =>
    if hne : (Iio α).Nonempty then
      F.attach.image fun x => Classical.choose (hmem α hne x.val x.property)
    else
      ∅
  have hT_lt : ∀ α : Omega1, ∀ β ∈ T α, β < α := by
    intro α β hβ
    by_cases hne : (Iio α).Nonempty
    · simp only [T, hne, ↓reduceDIte, Finset.mem_image, Finset.mem_attach, true_and, Subtype.exists]
        at hβ
      obtain ⟨x, hxF, rfl⟩ := hβ
      exact (Classical.choose_spec (hmem α hne x hxF)).1
    · simp only [T, hne, ↓reduceDIte, Finset.notMem_empty] at hβ
  have hT_mem : ∀ α : Omega1, (Iio α).Nonempty → ∀ x ∈ F,
      h α x ∈ ⋃ β ∈ T α, h β '' D := by
    intro α hne x hxF
    refine mem_iUnion₂.mpr ⟨Classical.choose (hmem α hne x hxF), ?_,
      (Classical.choose_spec (hmem α hne x hxF)).2⟩
    simp only [T, hne, ↓reduceDIte, Finset.mem_image, Finset.mem_attach, true_and, Subtype.exists]
    exact ⟨x, hxF, rfl⟩
  -- Pressing-down argument: some fiber `{α | (Iio α).Nonempty ∧ T α = A}` is uncountable.
  have hfiber : ∃ A : Finset Omega1, ¬ {α : Omega1 | (Iio α).Nonempty ∧ T α = A}.Countable := by
    by_contra hall
    push Not at hall
    -- For every `γ : Omega1`, the set of finite subsets of `Iic γ` is countable.
    have hfin_cnt : ∀ γ : Omega1, {A : Finset Omega1 | ∀ β ∈ A, β ≤ γ}.Countable := by
      intro γ
      have : Countable (Iic γ) := (countable_Iic_omega1 γ).to_subtype
      let φ : Finset (Iic γ) → Finset Omega1 := fun s => s.map ⟨Subtype.val, Subtype.val_injective⟩
      refine (countable_range φ).mono ?_
      intro A hA
      refine ⟨A.attach.image (fun β => ⟨β.val, hA β.val β.property⟩), ?_⟩
      ext β
      simp only [φ, Finset.mem_map, Finset.mem_image, Finset.mem_attach, true_and,
        Function.Embedding.coeFn_mk]
      constructor
      · rintro ⟨_, ⟨⟨b, hbA⟩, rfl⟩, rfl⟩
        exact hbA
      · intro hβA
        exact ⟨⟨β, hA β hβA⟩, ⟨⟨β, hβA⟩, rfl⟩, rfl⟩
    have hnext_ex : ∀ γ : Omega1, ∃ δ : Omega1, γ < δ ∧
        ∀ A : Finset Omega1, (∀ β ∈ A, β ≤ γ) →
          ∀ α : Omega1, (Iio α).Nonempty → T α = A → α < δ := by
      intro γ
      let B : Set Omega1 :=
        {γ} ∪ ⋃ A ∈ {A : Finset Omega1 | ∀ β ∈ A, β ≤ γ},
          {α : Omega1 | (Iio α).Nonempty ∧ T α = A}
      have hBc : B.Countable :=
        (countable_singleton γ).union ((hfin_cnt γ).biUnion fun A _ => hall A)
      obtain ⟨δ, hδ⟩ := exists_gt_of_countable_omega1 hBc
      refine ⟨δ, hδ γ (Or.inl rfl), fun A hA α hne hTα => hδ α (Or.inr ?_)⟩
      exact mem_biUnion hA ⟨hne, hTα⟩
    choose next hnext_gt hnext_bound using hnext_ex
    obtain ⟨α₀⟩ := nonempty_omega1
    let seq : ℕ → Omega1 := Nat.rec α₀ (fun _ prev => next prev)
    have hseq_mono : Monotone seq := monotone_nat_of_le_succ fun n => (hnext_gt (seq n)).le
    have hU_ne : {γ : Omega1 | ∀ n : ℕ, seq n < γ}.Nonempty := by
      obtain ⟨γ, hγ⟩ := exists_gt_of_countable_omega1 (countable_range seq)
      exact ⟨γ, fun n => hγ (seq n) ⟨n, rfl⟩⟩
    let α : Omega1 := wellFounded_lt.min _ hU_ne
    have hα_gt : ∀ n : ℕ, seq n < α := wellFounded_lt.min_mem _ hU_ne
    have hα_min : ∀ β : Omega1, β < α → ∃ n : ℕ, β ≤ seq n := by
      intro β hβα
      exact Classical.byContradiction fun hnot => by
        push Not at hnot
        exact wellFounded_lt.not_lt_min _ hnot hβα
    have hα_ne : (Iio α).Nonempty := ⟨seq 0, hα_gt 0⟩
    have hT_ex : ∀ β : {β : Omega1 // β ∈ T α}, ∃ n : ℕ, β.val ≤ seq n :=
      fun β => hα_min β.val (hT_lt α β.val β.property)
    choose idx hidx using hT_ex
    let N : ℕ := (T α).attach.sup idx
    have hT_le : ∀ β ∈ T α, β ≤ seq N := fun β hβ =>
      (hidx ⟨β, hβ⟩).trans (hseq_mono (Finset.le_sup (f := idx) (Finset.mem_attach _ ⟨β, hβ⟩)))
    have hlt1 : α < seq (N + 1) := hnext_bound (seq N) (T α) hT_le α hα_ne rfl
    exact lt_asymm hlt1 (hα_gt (N + 1))
  obtain ⟨A, hA_unc⟩ := hfiber
  -- Pigeonhole on functions `F → ⋃ β ∈ A, h β '' D`.
  let U : Set Omega1 := {α : Omega1 | (Iio α).Nonempty ∧ T α = A}
  let M : Set X := ⋃ β ∈ A, h β '' D
  have hMc : M.Countable := A.countable_toSet.biUnion fun β _ => hDc.image (h β)
  have : Countable M := hMc.to_subtype
  have : Countable (F → M) := inferInstance
  let φ : U → (F → M) := fun α x =>
    ⟨h α.val x.val, by
      have hmem' := hT_mem α.val α.property.1 x.val x.property
      rwa [α.property.2] at hmem'⟩
  have hnot_inj : ¬ Function.Injective φ := by
    intro hinj
    have hUc : Countable U := hinj.countable
    exact hA_unc (Set.countable_coe_iff.mp hUc)
  rw [Function.not_injective_iff] at hnot_inj
  obtain ⟨⟨α₁, hα₁⟩, ⟨α₂, hα₂⟩, hφeq, hne⟩ := hnot_inj
  have hα_ne : α₁ ≠ α₂ := fun heq => hne (Subtype.ext heq)
  have hagree : ∀ x ∈ F, h α₁ x = h α₂ x := by
    intro x hx
    have := congr_fun hφeq ⟨x, hx⟩
    exact congr_arg Subtype.val this
  -- Order the pair as `β < α`.
  suffices hpair : ∀ β α : Omega1, β < α → (Iio α).Nonempty →
      (∀ x ∈ F, h β x = h α x) →
      ∃ f : X ≃ₜ X, (∀ x ∈ F, f x = x) ∧ f '' D ⊆ E by
    rcases lt_or_gt_of_ne hα_ne with hlt | hgt
    · exact hpair α₁ α₂ hlt hα₂.1 hagree
    · exact hpair α₂ α₁ hgt hα₁.1 (fun x hx => (hagree x hx).symm)
  intro β α hβα hαne hfeq
  let f : X ≃ₜ X := (h β).trans (h α).symm
  have hfix : ∀ x ∈ F, f x = x := by
    intro x hx
    simp only [f, Homeomorph.trans_apply]
    rw [hfeq x hx, Homeomorph.symm_apply_apply]
  refine ⟨f, hfix, ?_⟩
  rintro y ⟨d, hdD, rfl⟩
  have h1 : h β d ∈ ⋃ γ : {γ : Omega1 // γ < α}, h γ.val '' D :=
    mem_iUnion.mpr ⟨⟨β, hβα⟩, ⟨d, hdD, rfl⟩⟩
  rw [← hh_eq α hαne] at h1
  obtain ⟨z, hzFE, hz_eq⟩ := h1
  have hfz : f d = z := by
    simp only [f, Homeomorph.trans_apply]
    rw [← hz_eq, Homeomorph.symm_apply_apply]
  rw [hfz]
  rcases hzFE with hzF | hzE
  · exfalso
    have hdeq : d = z := f.injective (by rw [hfz, hfix z hzF])
    exact hDF hdD (hdeq ▸ hzF)
  · exact hzE

end WCDH

/-! ### Step 2: Stabilizer orbits are clopen in `Fᶜ` -/

section OrbitsBasic

variable {X : Type} [TopologicalSpace X]

/-- The orbit of `x₀` under the pointwise stabilizer of a finite set `F`. -/
private def stabOrbit (F : Finset X) (x₀ : X) : Set X :=
  {y : X | ∃ g : X ≃ₜ X, (∀ z ∈ F, g z = z) ∧ g x₀ = y}

private theorem mem_stabOrbit_self (F : Finset X) (x₀ : X) : x₀ ∈ stabOrbit F x₀ :=
  ⟨Homeomorph.refl X, fun _ _ => rfl, rfl⟩

private theorem stabOrbit_subset_compl {F : Finset X} {x₀ : X} (hx₀ : x₀ ∈ (F : Set X)ᶜ) :
    stabOrbit F x₀ ⊆ (F : Set X)ᶜ := by
  rintro y ⟨g, hfix, rfl⟩ hyF
  have heq : x₀ = g x₀ := g.injective (by rw [hfix (g x₀) hyF])
  exact hx₀ (heq.symm ▸ hyF)

private theorem stabOrbit_map_mem {F : Finset X} {x₀ y : X} {f : X ≃ₜ X}
    (hfix : ∀ z ∈ F, f z = z) (hy : y ∈ stabOrbit F x₀) :
    f y ∈ stabOrbit F x₀ := by
  obtain ⟨g, hgfix, rfl⟩ := hy
  exact ⟨g.trans f, fun z hz => by simp [hgfix z hz, hfix z hz], rfl⟩

private theorem stabOrbit_symm_map_mem {F : Finset X} {x₀ y : X} {f : X ≃ₜ X}
    (hfix : ∀ z ∈ F, f z = z) (hy : f y ∈ stabOrbit F x₀) :
    y ∈ stabOrbit F x₀ := by
  have hsymm : ∀ z ∈ F, f.symm z = z := fun z hz => by
    apply f.injective
    simp [hfix z hz]
  simpa using stabOrbit_map_mem hsymm hy

private theorem stabOrbit_eq_of_mem {F : Finset X} {x₀ y : X} (hy : y ∈ stabOrbit F x₀) :
    stabOrbit F y = stabOrbit F x₀ := by
  obtain ⟨g, hgfix, rfl⟩ := hy
  ext w
  constructor
  · rintro ⟨k, hkfix, rfl⟩
    exact ⟨g.trans k, fun z hz => by simp [hgfix z hz, hkfix z hz], rfl⟩
  · rintro ⟨k, hkfix, rfl⟩
    exact ⟨g.symm.trans k, fun z hz => by
      have hgs : g.symm z = z := g.injective (by simp [hgfix z hz])
      simp [hgs, hkfix z hz], by simp⟩

end OrbitsBasic

section Orbits

variable {X : Type} [TopologicalSpace X] [T2Space X] [ConnectedSpace X] [Nontrivial X]

private theorem isOpen_stabOrbit (hCDH : IsCountablyDenseHomogeneous X)
    (F : Finset X) {x₀ : X} (hx₀ : x₀ ∈ (F : Set X)ᶜ) :
    IsOpen (stabOrbit F x₀) := by
  have : SeparableSpace X := hCDH.1
  let Y : Set X := (F : Set X)ᶜ
  have hYopen : IsOpen Y := (Finset.finite_toSet F).isClosed.isOpen_compl
  have hYdense : Dense Y := dense_compl_finset F
  let O : Set X := stabOrbit F x₀
  have hOY : O ⊆ Y := stabOrbit_subset_compl hx₀
  -- Absorption helper: any countable dense `D ⊆ Y` absorbs any point `p ∈ Y`.
  have habsorb : ∀ {D : Set X} {p : X}, D.Countable → Dense D → D ⊆ Y → p ∈ Y →
      ∃ f : X ≃ₜ X, (∀ z ∈ F, f z = z) ∧ f '' (D ∪ {p}) ⊆ D := by
    intro D p hDc hDd hDY hpY
    refine exists_homeomorph_fixing_finset_subset hCDH F
      (hDc.union (countable_singleton p)) (hDd.mono subset_union_left)
      (union_subset hDY (singleton_subset_iff.mpr hpY)) hDc hDd
  obtain ⟨D, hDc, hDd, hDY⟩ := exists_countable_dense_compl_finset F
  let E : Set X := O ∩ D
  -- Claim 1: `closure E ∩ Y ⊆ O`.
  have hclE : closure E ∩ Y ⊆ O := by
    rintro p ⟨hpcl, hpY⟩
    let D₀ : Set X := E ∪ (D \ closure E)
    have hD₀sub : D₀ ⊆ D := union_subset inter_subset_right sdiff_subset
    have hD₀c : D₀.Countable := hDc.mono hD₀sub
    have hD₀Y : D₀ ⊆ Y := hD₀sub.trans hDY
    have hD₀d : Dense D₀ := by
      rw [dense_iff_inter_open]
      intro W hW hWne
      obtain ⟨d, hdW, hdD⟩ := hDd.inter_open_nonempty W hW hWne
      by_cases hdcl : d ∈ closure E
      · obtain ⟨e, heW, heE⟩ := mem_closure_iff.mp hdcl W hW hdW
        exact ⟨e, heW, Or.inl heE⟩
      · exact ⟨d, hdW, Or.inr ⟨hdD, hdcl⟩⟩
    obtain ⟨f, hffix, hfimg⟩ := habsorb hD₀c hD₀d hD₀Y hpY
    have hfE : f '' E ⊆ E := by
      rintro w ⟨e, heE, rfl⟩
      have hwO : f e ∈ O := stabOrbit_map_mem hffix heE.1
      have hwD₀ : f e ∈ D₀ := hfimg ⟨e, Or.inl (Or.inl heE), rfl⟩
      rcases hwD₀ with hwE | ⟨hwD, -⟩
      · exact hwE
      · exact ⟨hwO, hwD⟩
    have hfclE : f '' closure E ⊆ closure E :=
      (image_closure_subset_closure_image f.continuous).trans
        (closure_minimal (hfE.trans subset_closure) isClosed_closure)
    have hfp_cl : f p ∈ closure E := hfclE ⟨p, hpcl, rfl⟩
    have hfp_D₀ : f p ∈ D₀ := hfimg ⟨p, Or.inr rfl, rfl⟩
    have hfp_O : f p ∈ O := by
      rcases hfp_D₀ with hfpE | ⟨-, hfp_ncl⟩
      · exact hfpE.1
      · exact (hfp_ncl hfp_cl).elim
    exact stabOrbit_symm_map_mem hffix hfp_O
  -- Claim 2: `O` is open.
  let U : Set X := interior (closure E) ∩ Y
  have hUopen : IsOpen U := isOpen_interior.inter hYopen
  have hUO : U ⊆ O := (inter_subset_inter_left Y interior_subset).trans hclE
  let D₂ : Set X := (D ∩ U) ∪ (D \ closure E)
  have hD₂sub : D₂ ⊆ D := union_subset inter_subset_left sdiff_subset
  have hD₂c : D₂.Countable := hDc.mono hD₂sub
  have hD₂Y : D₂ ⊆ Y := hD₂sub.trans hDY
  have hD₂d : Dense D₂ := by
    rw [dense_iff_inter_open]
    intro W hW hWne
    have hWY_open : IsOpen (W ∩ Y) := hW.inter hYopen
    have hWY_ne : (W ∩ Y).Nonempty := hYdense.inter_open_nonempty W hW hWne
    by_cases hsub : W ∩ Y ⊆ closure E
    · have hWY_U : W ∩ Y ⊆ U :=
        subset_inter (interior_maximal hsub hWY_open) inter_subset_right
      obtain ⟨d, hdWY, hdD⟩ := hDd.inter_open_nonempty _ hWY_open hWY_ne
      exact ⟨d, hdWY.1, Or.inl ⟨hdD, hWY_U hdWY⟩⟩
    · have hdiff_open : IsOpen ((W ∩ Y) \ closure E) := hWY_open.sdiff isClosed_closure
      have hdiff_ne : ((W ∩ Y) \ closure E).Nonempty := Set.sdiff_nonempty.mpr hsub
      obtain ⟨d, ⟨hdWY, hd_ncl⟩, hdD⟩ := hDd.inter_open_nonempty _ hdiff_open hdiff_ne
      exact ⟨d, hdWY.1, Or.inr ⟨hdD, hd_ncl⟩⟩
  rw [isOpen_iff_forall_mem_open]
  intro p hpO
  obtain ⟨f, hffix, hfimg⟩ := habsorb hD₂c hD₂d hD₂Y (hOY hpO)
  have hfpO : f p ∈ O := stabOrbit_map_mem hffix hpO
  have hfpD₂ : f p ∈ D₂ := hfimg ⟨p, Or.inr rfl, rfl⟩
  have hfpU : f p ∈ U := by
    rcases hfpD₂ with ⟨-, hU⟩ | ⟨hD, hncl⟩
    · exact hU
    · exact (hncl (subset_closure ⟨hfpO, hD⟩)).elim
  refine ⟨f.symm '' U, ?_, f.symm.isOpenMap U hUopen, ⟨f p, hfpU, f.symm_apply_apply p⟩⟩
  rintro w ⟨u, huU, rfl⟩
  have hsymm : ∀ z ∈ F, f.symm z = z := fun z hz => f.injective (by simp [hffix z hz])
  exact stabOrbit_map_mem hsymm (hUO huU)

private theorem exists_homeomorph_fixing_of_mem_preconnected
    (hCDH : IsCountablyDenseHomogeneous X)
    (F : Finset X) {S : Set X} (hS : IsPreconnected S) (hSY : S ⊆ (F : Set X)ᶜ)
    {x y : X} (hx : x ∈ S) (hy : y ∈ S) :
    ∃ g : X ≃ₜ X, (∀ z ∈ F, g z = z) ∧ g x = y := by
  by_contra hnot
  have hy_not : y ∉ stabOrbit F x := hnot
  let U : Set X := stabOrbit F x
  let V : Set X := ⋃ z ∈ (F : Set X)ᶜ \ U, stabOrbit F z
  have hUo : IsOpen U := isOpen_stabOrbit hCDH F (hSY hx)
  have hVo : IsOpen V := isOpen_biUnion fun z hz => isOpen_stabOrbit hCDH F hz.1
  have hsub : S ⊆ U ∪ V := by
    intro w hwS
    by_cases hwU : w ∈ U
    · exact Or.inl hwU
    · exact Or.inr (mem_biUnion ⟨hSY hwS, hwU⟩ (mem_stabOrbit_self F w))
  have hSU : (S ∩ U).Nonempty := ⟨x, hx, mem_stabOrbit_self F x⟩
  have hSV : (S ∩ V).Nonempty := ⟨y, hy, mem_biUnion ⟨hSY hy, hy_not⟩ (mem_stabOrbit_self F y)⟩
  obtain ⟨w, -, hwU, hwV⟩ := hS U V hUo hVo hsub hSU hSV
  rw [mem_iUnion₂] at hwV
  obtain ⟨z, ⟨-, hz_notU⟩, hwOz⟩ := hwV
  have hEq : stabOrbit F z = stabOrbit F x := by
    rw [← stabOrbit_eq_of_mem hwOz, stabOrbit_eq_of_mem hwU]
  exact hz_notU (show z ∈ stabOrbit F x from hEq ▸ mem_stabOrbit_self F z)

private theorem exists_homeomorph_apply (hCDH : IsCountablyDenseHomogeneous X) (x y : X) :
    ∃ g : X ≃ₜ X, g x = y := by
  obtain ⟨g, -, hgx⟩ := exists_homeomorph_fixing_of_mem_preconnected hCDH ∅ isPreconnected_univ
    (by simp) (mem_univ x) (mem_univ y)
  exact ⟨g, hgx⟩

end Orbits

/-! ### Step 3: Kuratowski's lemma and components of punctured spaces -/

section PuncturedComponents

variable {X : Type} [TopologicalSpace X]

/-- Kuratowski's lemma: if `X` is connected, `Y` is preconnected, and `C` is a connected
component of `Yᶜ`, then `Cᶜ` is preconnected. -/
private theorem isPreconnected_compl_connectedComponentIn [ConnectedSpace X]
    {Y : Set X} (hY : IsPreconnected Y) {x : X} (hx : x ∈ Yᶜ) :
    IsPreconnected (connectedComponentIn Yᶜ x)ᶜ := by
  let C : Set X := connectedComponentIn Yᶜ x
  have hCY : C ⊆ Yᶜ := connectedComponentIn_subset Yᶜ x
  have hYC : Y ⊆ Cᶜ := subset_compl_comm.mp hCY
  have hCpre : IsPreconnected C := isPreconnected_connectedComponentIn
  have hxC : x ∈ C := mem_connectedComponentIn hx
  -- Helper handling the asymmetric case `Y ∩ V = ∅`.
  have hmain : ∀ U V : Set X, IsOpen U → IsOpen V → Cᶜ ⊆ U ∪ V →
      (Cᶜ ∩ U).Nonempty → (Cᶜ ∩ V).Nonempty → Cᶜ ∩ (U ∩ V) = ∅ → Y ∩ V = ∅ → False := by
    intro U V hUo hVo hsub ⟨a, haC, haU⟩ ⟨b, hbC, hbV⟩ hUV hYV
    let B : Set X := V ∩ Cᶜ
    have hBY : B ⊆ Yᶜ := fun z hz hzy => Set.eq_empty_iff_forall_notMem.mp hYV z ⟨hzy, hz.1⟩
    -- Show `C ∪ B` is preconnected.
    have hCB_pre : IsPreconnected (C ∪ B) := by
      intro P Q hPo hQo hPQsub hPne hQne
      by_contra hPQempty
      rw [not_nonempty_iff_eq_empty] at hPQempty
      have hCQ_or_CP : C ∩ P = ∅ ∨ C ∩ Q = ∅ := by
        by_contra hboth
        push Not at hboth
        obtain ⟨z, hzC, hzPQ⟩ := hCpre P Q hPo hQo (subset_union_left.trans hPQsub)
          hboth.1 hboth.2
        exact Set.eq_empty_iff_forall_notMem.mp hPQempty z ⟨Or.inl hzC, hzPQ⟩
      have hsep : ∀ P' Q' : Set X, IsOpen P' → IsOpen Q' → C ∪ B ⊆ P' ∪ Q' →
          (C ∪ B) ∩ (P' ∩ Q') = ∅ → ((C ∪ B) ∩ Q').Nonempty → C ∩ Q' = ∅ → False := by
        intro P' Q' hP'o hQ'o hsub' hdisj' ⟨q₀, hq₀CB, hq₀Q'⟩ hCQ'
        have hcov : (univ : Set X) ⊆ (Q' ∩ V) ∪ (P' ∪ U) := by
          intro z _
          by_cases hzC : z ∈ C
          · rcases hsub' (Or.inl hzC) with hzP' | hzQ'
            · exact Or.inr (Or.inl hzP')
            · exact (Set.eq_empty_iff_forall_notMem.mp hCQ' z ⟨hzC, hzQ'⟩).elim
          · rcases hsub hzC with hzU | hzV
            · exact Or.inr (Or.inr hzU)
            · rcases hsub' (Or.inr ⟨hzV, hzC⟩) with hzP' | hzQ'
              · exact Or.inr (Or.inl hzP')
              · exact Or.inl ⟨hzQ', hzV⟩
        have hne1 : (univ ∩ (Q' ∩ V)).Nonempty := by
          refine ⟨q₀, trivial, hq₀Q', ?_⟩
          rcases hq₀CB with hq₀C | hq₀B
          · exact (Set.eq_empty_iff_forall_notMem.mp hCQ' q₀ ⟨hq₀C, hq₀Q'⟩).elim
          · exact hq₀B.1
        have hne2 : (univ ∩ (P' ∪ U)).Nonempty := ⟨a, trivial, Or.inr haU⟩
        obtain ⟨z, -, ⟨hzQ', hzV⟩, hzPU⟩ :=
          isPreconnected_univ (Q' ∩ V) (P' ∪ U) (hQ'o.inter hVo) (hP'o.union hUo) hcov hne1 hne2
        have hz_notC : z ∉ C := fun hzC =>
          Set.eq_empty_iff_forall_notMem.mp hCQ' z ⟨hzC, hzQ'⟩
        rcases hzPU with hzP' | hzU
        · exact Set.eq_empty_iff_forall_notMem.mp hdisj' z ⟨Or.inr ⟨hzV, hz_notC⟩, hzP', hzQ'⟩
        · exact Set.eq_empty_iff_forall_notMem.mp hUV z ⟨hz_notC, hzU, hzV⟩
      rcases hCQ_or_CP with hCP | hCQ
      · exact hsep Q P hQo hPo (by rw [union_comm Q P]; exact hPQsub)
          (by rw [inter_comm Q P]; exact hPQempty) hPne hCP
      · exact hsep P Q hPo hQo hPQsub hPQempty hQne hCQ
    have hCB_sub : C ∪ B ⊆ C :=
      hCB_pre.subset_connectedComponentIn (Or.inl hxC) (union_subset hCY hBY)
    exact hbC (hCB_sub (Or.inr ⟨hbV, hbC⟩))
  intro U V hUo hVo hsub hUne hVne
  by_contra hUV
  rw [not_nonempty_iff_eq_empty] at hUV
  have hY_or : Y ∩ U = ∅ ∨ Y ∩ V = ∅ := by
    by_contra hboth
    push Not at hboth
    obtain ⟨z, hzY, hzUV⟩ := hY U V hUo hVo (hYC.trans hsub) hboth.1 hboth.2
    exact Set.eq_empty_iff_forall_notMem.mp hUV z ⟨hYC hzY, hzUV⟩
  rcases hY_or with hYU | hYV
  · exact hmain V U hVo hUo (by rw [union_comm V U]; exact hsub) hVne hUne
      (by rw [inter_comm V U]; exact hUV) hYU
  · exact hmain U V hUo hVo hsub hUne hVne hUV hYV

/-- In a `T₁` space, `C ∪ {p}` is closed for every connected component `C` of `{p}ᶜ`. -/
private theorem isClosed_connectedComponentIn_union_singleton [T1Space X] (p : X) {x : X}
    (hx : x ∈ ({p}ᶜ : Set X)) :
    IsClosed (connectedComponentIn ({p}ᶜ : Set X) x ∪ {p}) := by
  have hcl_sub : IsClosed (connectedComponent (⟨x, hx⟩ : ({p}ᶜ : Set X))) :=
    isClosed_connectedComponent
  rw [isClosed_induced_iff] at hcl_sub
  obtain ⟨K, hKc, hKeq⟩ := hcl_sub
  have heq : connectedComponentIn ({p}ᶜ : Set X) x ∪ {p} = K ∪ {p} := by
    rw [connectedComponentIn_eq_image hx, ← hKeq]
    ext z
    simp only [mem_union, mem_image, mem_preimage, mem_singleton_iff, Subtype.exists]
    constructor
    · rintro (⟨y, -, hyK, rfl⟩ | rfl)
      · exact Or.inl hyK
      · exact Or.inr rfl
    · rintro (hzK | rfl)
      · by_cases hzp : z = p
        · exact Or.inr hzp
        · exact Or.inl ⟨z, hzp, hzK, rfl⟩
      · exact Or.inr rfl
  rw [heq]
  exact hKc.union isClosed_singleton

variable [T2Space X] [ConnectedSpace X] [Nontrivial X]

/-- Every connected component of `{p}ᶜ` in a connected Hausdorff CDH space is open. -/
private theorem isOpen_connectedComponentIn_compl_singleton
    (hCDH : IsCountablyDenseHomogeneous X) (p : X) {x : X} (hx : x ∈ ({p}ᶜ : Set X)) :
    IsOpen (connectedComponentIn ({p}ᶜ : Set X) x) := by
  classical
  have : SeparableSpace X := hCDH.1
  by_cases hconn : IsPreconnected ({p}ᶜ : Set X)
  · have heq : connectedComponentIn ({p}ᶜ : Set X) x = ({p}ᶜ : Set X) :=
      Subset.antisymm (connectedComponentIn_subset _ _)
        (hconn.subset_connectedComponentIn hx Subset.rfl)
    rw [heq]
    exact isClosed_singleton.isOpen_compl
  · -- By homogeneity, `{q}ᶜ` is disconnected for every `q : X`.
    have hall_disc : ∀ q : X, ¬ IsPreconnected ({q}ᶜ : Set X) := by
      intro q hq
      obtain ⟨g, hgp⟩ := exists_homeomorph_apply hCDH p q
      apply hconn
      have himg : g.symm '' ({q}ᶜ : Set X) = ({p}ᶜ : Set X) := by
        ext z
        simp only [mem_image, mem_compl_iff, mem_singleton_iff]
        constructor
        · rintro ⟨w, hwq, rfl⟩ hzp
          exact hwq (by rw [← hgp, ← hzp, g.apply_symm_apply])
        · intro hzp
          exact ⟨g z, fun hgz => hzp (g.injective (hgz.trans hgp.symm)), g.symm_apply_apply z⟩
      rw [← himg]
      exact hq.image g.symm g.symm.continuous.continuousOn
    -- Show every `z ∈ C` lies in `interior C`.
    let C : Set X := connectedComponentIn ({p}ᶜ : Set X) x
    have hCp_closed : IsClosed (C ∪ {p}) := isClosed_connectedComponentIn_union_singleton p hx
    rw [← interior_eq_iff_isOpen]
    refine Subset.antisymm interior_subset fun z hzC => ?_
    have hz_ne_p : z ≠ p := connectedComponentIn_subset _ _ hzC
    -- `C` cannot be `{z}`, otherwise `{z}ᶜ = Cᶜ` would be preconnected by Kuratowski's lemma.
    have hC_ne_sing : C ≠ {z} := by
      intro hsing
      have hpre : IsPreconnected Cᶜ :=
        isPreconnected_compl_connectedComponentIn (isPreconnected_singleton (x := p)) hx
      rw [hsing] at hpre
      exact hall_disc z hpre
    have hy_ex : ∃ y ∈ C, y ≠ z := by
      by_contra hnot
      push Not at hnot
      apply hC_ne_sing
      ext w
      exact ⟨fun hwC => hnot w hwC, fun hw => by rw [mem_singleton_iff.mp hw]; exact hzC⟩
    obtain ⟨y, hyC, hyz⟩ := hy_ex
    obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
    let U : Set X := interior C
    let D₀ : Set X := (D ∩ (U \ {y})) ∪ (D \ (C ∪ {p}))
    have hD₀c : D₀.Countable :=
      (hDc.mono inter_subset_left).union (hDc.mono sdiff_subset)
    have hD₀F : D₀ ⊆ (({p, y} : Finset X) : Set X)ᶜ := by
      rintro w (⟨-, hwU, hwy⟩ | ⟨-, hwCp⟩)
      · simp only [mem_compl_iff, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
        rintro (rfl | rfl)
        · exact connectedComponentIn_subset _ _ (interior_subset hwU) rfl
        · exact hwy rfl
      · simp only [mem_compl_iff, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
        rintro (rfl | rfl)
        · exact hwCp (Or.inr rfl)
        · exact hwCp (Or.inl hyC)
    have hD₀d : Dense D₀ := by
      rw [dense_iff_inter_open]
      intro W hW hWne
      by_cases hdiff : (W \ (C ∪ {p})).Nonempty
      · have hopen : IsOpen (W \ (C ∪ {p})) := hW.sdiff hCp_closed
        obtain ⟨d, ⟨hdW, hdCp⟩, hdD⟩ := hDd.inter_open_nonempty _ hopen hdiff
        exact ⟨d, hdW, Or.inr ⟨hdD, hdCp⟩⟩
      · rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hdiff
        have hWp_sub : W \ {p} ⊆ C := fun w ⟨hwW, hwp⟩ =>
          (hdiff hwW).resolve_right hwp
        have hWp_open : IsOpen (W \ {p}) := hW.sdiff isClosed_singleton
        have hWp_U : W \ {p} ⊆ U := interior_maximal hWp_sub hWp_open
        have hWpy_open : IsOpen (W ∩ (({p, y} : Finset X) : Set X)ᶜ) :=
          hW.inter (Finset.finite_toSet _).isClosed.isOpen_compl
        have hWpy_ne : (W ∩ (({p, y} : Finset X) : Set X)ᶜ).Nonempty :=
          (dense_compl_finset {p, y}).inter_open_nonempty W hW hWne
        obtain ⟨d, ⟨hdW, hdpy⟩, hdD⟩ := hDd.inter_open_nonempty _ hWpy_open hWpy_ne
        have hdp : d ≠ p := fun h => hdpy (by simp [h])
        have hdy : d ≠ y := fun h => hdpy (by simp [h])
        exact ⟨d, hdW, Or.inl ⟨hdD, hWp_U ⟨hdW, hdp⟩, hdy⟩⟩
    have hzF : z ∈ (({p, y} : Finset X) : Set X)ᶜ := by
      simp only [mem_compl_iff, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
      rintro (rfl | rfl)
      · exact hz_ne_p rfl
      · exact hyz rfl
    obtain ⟨f, hffix, hfimg⟩ := exists_homeomorph_fixing_finset_subset hCDH {p, y}
      (hD₀c.union (countable_singleton z)) (hD₀d.mono subset_union_left)
      (union_subset hD₀F (singleton_subset_iff.mpr hzF)) hD₀c hD₀d
    have hfp : f p = p := hffix p (by simp)
    have hfy : f y = y := hffix y (by simp)
    have hCy : C = connectedComponentIn ({p}ᶜ : Set X) y := connectedComponentIn_eq hyC
    have hfC_sub : f '' C ⊆ C := by
      rw [hCy]
      have hpre : IsPreconnected (f '' connectedComponentIn ({p}ᶜ : Set X) y) :=
        isPreconnected_connectedComponentIn.image f f.continuous.continuousOn
      refine hpre.subset_connectedComponentIn ⟨y, hCy ▸ hyC, hfy⟩ ?_
      rintro _ ⟨w, hwC, rfl⟩ hfw
      exact connectedComponentIn_subset _ _ hwC (f.injective (hfw.trans hfp.symm))
    have hfsymmC_sub : f.symm '' C ⊆ C := by
      have hfsp : f.symm p = p := f.injective (by simp [hfp])
      have hfsy : f.symm y = y := f.injective (by simp [hfy])
      rw [hCy]
      have hpre : IsPreconnected (f.symm '' connectedComponentIn ({p}ᶜ : Set X) y) :=
        isPreconnected_connectedComponentIn.image f.symm f.symm.continuous.continuousOn
      refine hpre.subset_connectedComponentIn ⟨y, hCy ▸ hyC, hfsy⟩ ?_
      rintro _ ⟨w, hwC, rfl⟩ hfw
      exact connectedComponentIn_subset _ _ hwC (f.symm.injective (hfw.trans hfsp.symm))
    have hfzC : f z ∈ C := hfC_sub ⟨z, hzC, rfl⟩
    have hfzD₀ : f z ∈ D₀ := hfimg ⟨z, Or.inr rfl, rfl⟩
    have hfzU : f z ∈ U := by
      rcases hfzD₀ with ⟨-, hU, -⟩ | ⟨-, hnCp⟩
      · exact hU
      · exact (hnCp (Or.inl hfzC)).elim
    have hopen_nbhd : IsOpen (f.symm '' U) := f.symm.isOpenMap U isOpen_interior
    have hsub_C : f.symm '' U ⊆ C := (image_mono interior_subset).trans hfsymmC_sub
    exact interior_maximal hsub_C hopen_nbhd ⟨f z, hfzU, f.symm_apply_apply z⟩

/-- For every connected component `C` of `{p}ᶜ`, `closure C = C ∪ {p}`. -/
private theorem closure_connectedComponentIn_compl_singleton
    (hCDH : IsCountablyDenseHomogeneous X) (p : X) {x : X} (hx : x ∈ ({p}ᶜ : Set X)) :
    closure (connectedComponentIn ({p}ᶜ : Set X) x) =
      connectedComponentIn ({p}ᶜ : Set X) x ∪ {p} := by
  let C : Set X := connectedComponentIn ({p}ᶜ : Set X) x
  have hsub : closure C ⊆ C ∪ {p} :=
    closure_minimal subset_union_left (isClosed_connectedComponentIn_union_singleton p hx)
  refine Subset.antisymm hsub (union_subset subset_closure (singleton_subset_iff.mpr ?_))
  by_contra hp_ncl
  have hCcl : IsClosed C := by
    rw [← closure_eq_iff_isClosed]
    refine Subset.antisymm (fun z hz => ?_) subset_closure
    rcases hsub hz with hzC | rfl
    · exact hzC
    · exact (hp_ncl hz).elim
  have hCclopen : IsClopen C := ⟨hCcl, isOpen_connectedComponentIn_compl_singleton hCDH p hx⟩
  have hCuniv : C = univ :=
    (isClopen_iff.mp hCclopen).resolve_left (Set.Nonempty.ne_empty ⟨x, mem_connectedComponentIn hx⟩)
  have hpC : p ∈ C := by rw [hCuniv]; trivial
  exact connectedComponentIn_subset _ _ hpC rfl

/-- For every connected component `C` of `{p}ᶜ`, `C ∪ {p}` is preconnected. -/
private theorem isPreconnected_connectedComponentIn_union_singleton
    (hCDH : IsCountablyDenseHomogeneous X) (p : X) {x : X} (hx : x ∈ ({p}ᶜ : Set X)) :
    IsPreconnected (connectedComponentIn ({p}ᶜ : Set X) x ∪ {p}) := by
  rw [← closure_connectedComponentIn_compl_singleton hCDH p hx]
  exact isPreconnected_connectedComponentIn.closure

end PuncturedComponents

/-! ### Step 4: `{p}ᶜ` has at most two connected components -/

section AtMostTwoComponents

variable {X : Type} [TopologicalSpace X] [T2Space X] [ConnectedSpace X] [Nontrivial X]

private theorem connectedComponentIn_compl_singleton_eq_or
    (hCDH : IsCountablyDenseHomogeneous X) (p : X) {u v w : X}
    (hu : u ∈ ({p}ᶜ : Set X)) (hv : v ∈ ({p}ᶜ : Set X)) (hw : w ∈ ({p}ᶜ : Set X)) :
    connectedComponentIn ({p}ᶜ : Set X) u = connectedComponentIn ({p}ᶜ : Set X) v ∨
    connectedComponentIn ({p}ᶜ : Set X) u = connectedComponentIn ({p}ᶜ : Set X) w ∨
    connectedComponentIn ({p}ᶜ : Set X) v = connectedComponentIn ({p}ᶜ : Set X) w := by
  classical
  have : SeparableSpace X := hCDH.1
  by_contra hnot
  push Not at hnot
  obtain ⟨huv, huw, hvw⟩ := hnot
  let Cu : Set X := connectedComponentIn ({p}ᶜ : Set X) u
  let Cv : Set X := connectedComponentIn ({p}ᶜ : Set X) v
  let Cw : Set X := connectedComponentIn ({p}ᶜ : Set X) w
  let W : Set X := ({p}ᶜ : Set X) \ (Cu ∪ Cv)
  have hCu_o : IsOpen Cu := isOpen_connectedComponentIn_compl_singleton hCDH p hu
  have hCv_o : IsOpen Cv := isOpen_connectedComponentIn_compl_singleton hCDH p hv
  have hdisj_uv : Disjoint Cu Cv := by
    rw [Set.disjoint_left]
    intro z hzu hzv
    exact huv ((connectedComponentIn_eq hzu).trans (connectedComponentIn_eq hzv).symm)
  have hdisj_uw : Disjoint Cu Cw := by
    rw [Set.disjoint_left]
    intro z hzu hzw
    exact huw ((connectedComponentIn_eq hzu).trans (connectedComponentIn_eq hzw).symm)
  have hdisj_vw : Disjoint Cv Cw := by
    rw [Set.disjoint_left]
    intro z hzv hzw
    exact hvw ((connectedComponentIn_eq hzv).trans (connectedComponentIn_eq hzw).symm)
  have hW_o : IsOpen W := by
    have hWeq : W = ⋃ z ∈ W, connectedComponentIn ({p}ᶜ : Set X) z := by
      ext z
      constructor
      · intro hzW
        exact mem_biUnion hzW (mem_connectedComponentIn hzW.1)
      · intro hz
        rw [mem_iUnion₂] at hz
        obtain ⟨y, hyW, hzy⟩ := hz
        refine ⟨connectedComponentIn_subset _ _ hzy, ?_⟩
        rintro (hzCu | hzCv)
        · have hyCu : y ∈ Cu := by
            have heq : Cu = connectedComponentIn ({p}ᶜ : Set X) y :=
              (connectedComponentIn_eq hzCu).trans (connectedComponentIn_eq hzy).symm
            rw [heq]
            exact mem_connectedComponentIn hyW.1
          exact hyW.2 (Or.inl hyCu)
        · have hyCv : y ∈ Cv := by
            have heq : Cv = connectedComponentIn ({p}ᶜ : Set X) y :=
              (connectedComponentIn_eq hzCv).trans (connectedComponentIn_eq hzy).symm
            rw [heq]
            exact mem_connectedComponentIn hyW.1
          exact hyW.2 (Or.inr hyCv)
    rw [hWeq]
    exact isOpen_biUnion fun z hz => isOpen_connectedComponentIn_compl_singleton hCDH p hz.1
  have hCw_sub_W : Cw ⊆ W := fun z hz =>
    ⟨connectedComponentIn_subset _ _ hz, fun h => h.elim
      (fun hzu => Set.disjoint_left.mp hdisj_uw hzu hz)
      (fun hzv => Set.disjoint_left.mp hdisj_vw hzv hz)⟩
  have hcov : ({p}ᶜ : Set X) = Cu ∪ Cv ∪ W := by
    ext z
    simp only [W, mem_union, mem_sdiff]
    constructor
    · intro hz
      by_cases h : z ∈ Cu ∪ Cv
      · exact Or.inl h
      · exact Or.inr ⟨hz, h⟩
    · rintro ((h | h) | ⟨hz, -⟩)
      · exact connectedComponentIn_subset _ _ h
      · exact connectedComponentIn_subset _ _ h
      · exact hz
  -- Apply wCDH with `F = {u, v, w}` to move `p` off itself.
  obtain ⟨D, hDc, hDd, hDF⟩ := exists_countable_dense_compl_finset ({p, u, v, w} : Finset X)
  have hD_uvw : D ⊆ (({u, v, w} : Finset X) : Set X)ᶜ := fun z hz hmem =>
    hDF hz (by simp only [Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton] at hmem ⊢; tauto)
  have hp_uvw : p ∈ (({u, v, w} : Finset X) : Set X)ᶜ := by
    simp only [mem_compl_iff, Finset.mem_coe, Finset.mem_insert, Finset.mem_singleton]
    rintro (rfl | rfl | rfl)
    · exact hu rfl
    · exact hv rfl
    · exact hw rfl
  obtain ⟨f, hffix, hfimg⟩ := exists_homeomorph_fixing_finset_subset hCDH {u, v, w}
    (hDc.union (countable_singleton p)) (hDd.mono subset_union_left)
    (union_subset hD_uvw (singleton_subset_iff.mpr hp_uvw)) hDc hDd
  have hfp_ne : f p ≠ p := by
    have hfpD : f p ∈ D := hfimg ⟨p, Or.inr rfl, rfl⟩
    intro h
    exact hDF hfpD (by simp [h])
  have hfsp_ne : f.symm p ≠ p := fun h => hfp_ne (f.symm.injective (by rw [f.symm_apply_apply, h]))
  -- Helper: given a fixed point `z ∈ {u, v, w}` whose component `Cz ⊆ A` avoids `f.symm p`,
  -- and an open piece `B` disjoint from `A` with `f p ∈ B` and `({p}ᶜ \ B)` open, get `False`.
  have hcontra : ∀ (z : X) (hz : z ∈ ({p}ᶜ : Set X)) (A B R : Set X),
      f z = z → connectedComponentIn ({p}ᶜ : Set X) z ⊆ A →
      IsOpen B → IsOpen R → Disjoint B R → ({p}ᶜ : Set X) ⊆ B ∪ R →
      A ⊆ R → f p ∈ B → f.symm p ∉ A → False := by
    intro z hz A B R hfz hCzA hBo hRo hdisjBR hcovBR hAR hfpB hfspA
    let Cz : Set X := connectedComponentIn ({p}ᶜ : Set X) z
    have hfCz_sub : f '' Cz ⊆ ({p}ᶜ : Set X) := by
      rintro _ ⟨y, hyCz, rfl⟩ hfy
      have hyeq : y = f.symm p := f.injective (by rw [f.apply_symm_apply]; exact hfy)
      exact hfspA (hCzA (hyeq ▸ hyCz))
    have hfCz_pre : IsPreconnected (f '' Cz) :=
      isPreconnected_connectedComponentIn.image f f.continuous.continuousOn
    have hp_cl : p ∈ closure Cz := by
      rw [closure_connectedComponentIn_compl_singleton hCDH p hz]
      exact Or.inr rfl
    have hfp_cl : f p ∈ closure (f '' Cz) :=
      image_closure_subset_closure_image f.continuous ⟨p, hp_cl, rfl⟩
    obtain ⟨q, hqB, hqfCz⟩ := mem_closure_iff.mp hfp_cl B hBo hfpB
    have hneB : (f '' Cz ∩ B).Nonempty := ⟨q, hqfCz, hqB⟩
    have hneR : (f '' Cz ∩ R).Nonempty :=
      ⟨z, ⟨z, mem_connectedComponentIn hz, hfz⟩, hAR (hCzA (mem_connectedComponentIn hz))⟩
    obtain ⟨r, -, hrB, hrR⟩ := hfCz_pre B R hBo hRo (hfCz_sub.trans hcovBR) hneB hneR
    exact Set.disjoint_left.mp hdisjBR hrB hrR
  have hfu : f u = u := hffix u (by simp)
  have hfv : f v = v := hffix v (by simp)
  have hfw : f w = w := hffix w (by simp)
  have hdisj_uW : Disjoint Cu W := Set.disjoint_left.mpr fun z hzu hzW => hzW.2 (Or.inl hzu)
  have hdisj_vW : Disjoint Cv W := Set.disjoint_left.mpr fun z hzv hzW => hzW.2 (Or.inr hzv)
  have hcov_u : ({p}ᶜ : Set X) ⊆ Cu ∪ (Cv ∪ W) := by
    rw [hcov]
    rintro x ((h | h) | h)
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr h)
  have hcov_v : ({p}ᶜ : Set X) ⊆ Cv ∪ (Cu ∪ W) := by
    rw [hcov]
    rintro x ((h | h) | h)
    · exact Or.inr (Or.inl h)
    · exact Or.inl h
    · exact Or.inr (Or.inr h)
  have hcov_W : ({p}ᶜ : Set X) ⊆ W ∪ (Cu ∪ Cv) := by
    rw [hcov]
    rintro x (h | h)
    · exact Or.inr h
    · exact Or.inl h
  have hfp_in : f p ∈ Cu ∪ Cv ∪ W := hcov ▸ hfp_ne
  have hfsp_in : f.symm p ∈ Cu ∪ Cv ∪ W := hcov ▸ hfsp_ne
  -- Case split on which of `Cu, Cv, W` contains `f p` and `f.symm p`.
  rcases hfp_in with (hfp_u | hfp_v) | hfp_W
  · rcases hfsp_in with (hfsp_u | hfsp_v) | hfsp_W
    · exact hcontra v hv Cv Cu (Cv ∪ W) hfv Subset.rfl hCu_o (hCv_o.union hW_o)
        (hdisj_uv.union_right hdisj_uW) hcov_u subset_union_left
        hfp_u (fun h => Set.disjoint_left.mp hdisj_uv hfsp_u h)
    · exact hcontra w hw W Cu (Cv ∪ W) hfw hCw_sub_W hCu_o (hCv_o.union hW_o)
        (hdisj_uv.union_right hdisj_uW) hcov_u subset_union_right
        hfp_u (fun h => Set.disjoint_left.mp hdisj_vW hfsp_v h)
    · exact hcontra v hv Cv Cu (Cv ∪ W) hfv Subset.rfl hCu_o (hCv_o.union hW_o)
        (hdisj_uv.union_right hdisj_uW) hcov_u subset_union_left
        hfp_u (fun h => Set.disjoint_left.mp hdisj_vW h hfsp_W)
  · rcases hfsp_in with (hfsp_u | hfsp_v) | hfsp_W
    · exact hcontra w hw W Cv (Cu ∪ W) hfw hCw_sub_W hCv_o (hCu_o.union hW_o)
        (hdisj_uv.symm.union_right hdisj_vW) hcov_v subset_union_right
        hfp_v (fun h => Set.disjoint_left.mp hdisj_uW hfsp_u h)
    · exact hcontra u hu Cu Cv (Cu ∪ W) hfu Subset.rfl hCv_o (hCu_o.union hW_o)
        (hdisj_uv.symm.union_right hdisj_vW) hcov_v subset_union_left
        hfp_v (fun h => Set.disjoint_left.mp hdisj_uv h hfsp_v)
    · exact hcontra u hu Cu Cv (Cu ∪ W) hfu Subset.rfl hCv_o (hCu_o.union hW_o)
        (hdisj_uv.symm.union_right hdisj_vW) hcov_v subset_union_left
        hfp_v (fun h => Set.disjoint_left.mp hdisj_uW h hfsp_W)
  · rcases hfsp_in with (hfsp_u | hfsp_v) | hfsp_W
    · exact hcontra v hv Cv W (Cu ∪ Cv) hfv Subset.rfl hW_o (hCu_o.union hCv_o)
        (hdisj_uW.symm.union_right hdisj_vW.symm) hcov_W subset_union_right
        hfp_W (fun h => Set.disjoint_left.mp hdisj_uv hfsp_u h)
    · exact hcontra u hu Cu W (Cu ∪ Cv) hfu Subset.rfl hW_o (hCu_o.union hCv_o)
        (hdisj_uW.symm.union_right hdisj_vW.symm) hcov_W subset_union_left
        hfp_W (fun h => Set.disjoint_left.mp hdisj_uv h hfsp_v)
    · exact hcontra u hu Cu W (Cu ∪ Cv) hfu Subset.rfl hW_o (hCu_o.union hCv_o)
        (hdisj_uW.symm.union_right hdisj_vW.symm) hcov_W subset_union_left
        hfp_W (fun h => Set.disjoint_left.mp hdisj_uW h hfsp_W)

end AtMostTwoComponents

/-! ### Step 5: 2-homogeneity and main theorem -/

/-- Every connected Hausdorff countably dense homogeneous space is 2-homogeneous on unordered
pairs. -/
public theorem proved :
    ∀ (X : Type) [TopologicalSpace X],
      T2Space X → ConnectedSpace X → IsCountablyDenseHomogeneous X →
      ∀ a₁ a₂ b₁ b₂ : X, a₁ ≠ a₂ → b₁ ≠ b₂ →
        ∃ h : X ≃ₜ X, h '' ({a₁, a₂} : Set X) = ({b₁, b₂} : Set X) := by
  intro X _ hT2 hConn hCDH a₁ a₂ b₁ b₂ ha hb
  classical
  have : Nontrivial X := ⟨⟨a₁, a₂, ha⟩⟩
  -- First send `a₁` to `b₁` via homogeneity.
  obtain ⟨h₁, hh₁⟩ := exists_homeomorph_apply hCDH a₁ b₁
  set c : X := h₁ a₂
  have hc_ne_b₁ : c ≠ b₁ := fun h => ha (h₁.injective (h.trans hh₁.symm)).symm
  -- It suffices to find `k : X ≃ₜ X` with `k '' {b₁, c} = {b₁, b₂}`.
  suffices hk : ∃ k : X ≃ₜ X, k '' ({b₁, c} : Set X) = ({b₁, b₂} : Set X) by
    obtain ⟨k, hk⟩ := hk
    refine ⟨h₁.trans k, ?_⟩
    have hcomp : (h₁.trans k) '' ({a₁, a₂} : Set X) = k '' (h₁ '' ({a₁, a₂} : Set X)) := by
      ext z
      simp only [mem_image, Homeomorph.trans_apply]
      constructor
      · rintro ⟨w, hw, rfl⟩
        exact ⟨h₁ w, ⟨w, hw, rfl⟩, rfl⟩
      · rintro ⟨_, ⟨w, hw, rfl⟩, rfl⟩
        exact ⟨w, hw, rfl⟩
    have hh₁img : h₁ '' ({a₁, a₂} : Set X) = ({b₁, c} : Set X) := by
      simp [hh₁, c]
    rw [hcomp, hh₁img, hk]
  let Kc : Set X := connectedComponentIn ({b₁}ᶜ : Set X) c
  let K₂ : Set X := connectedComponentIn ({b₁}ᶜ : Set X) b₂
  have hc_in : c ∈ ({b₁}ᶜ : Set X) := hc_ne_b₁
  have hb₂_in : b₂ ∈ ({b₁}ᶜ : Set X) := hb.symm
  by_cases hsame : Kc = K₂
  · -- Case A: `c` and `b₂` lie in the same component of `{b₁}ᶜ`.
    have hb₂_Kc : b₂ ∈ Kc := hsame ▸ mem_connectedComponentIn hb₂_in
    obtain ⟨g, hgfix, hgc⟩ := exists_homeomorph_fixing_of_mem_preconnected hCDH {b₁}
      isPreconnected_connectedComponentIn
      (by simpa using connectedComponentIn_subset ({b₁}ᶜ : Set X) c)
      (mem_connectedComponentIn hc_in) hb₂_Kc
    refine ⟨g, ?_⟩
    have hgb₁ : g b₁ = b₁ := hgfix b₁ (by simp)
    simp [hgb₁, hgc]
  · -- Case B: `Kc` and `K₂` are the two distinct components of `{b₁}ᶜ`.
    have hdisj_K : Disjoint Kc K₂ := by
      rw [Set.disjoint_left]
      intro z hzc hz₂
      exact hsame ((connectedComponentIn_eq hzc).trans (connectedComponentIn_eq hz₂).symm)
    have hcov_b₁ : ({b₁}ᶜ : Set X) = Kc ∪ K₂ := by
      ext z
      constructor
      · intro hz
        rcases connectedComponentIn_compl_singleton_eq_or hCDH b₁ hc_in hb₂_in hz with
          h1 | h2 | h3
        · exact (hsame h1).elim
        · exact Or.inl (by dsimp only [Kc]; rw [h2]; exact mem_connectedComponentIn hz)
        · exact Or.inr (by dsimp only [K₂]; rw [h3]; exact mem_connectedComponentIn hz)
      · rintro (hzc | hz₂)
        · exact connectedComponentIn_subset _ _ hzc
        · exact connectedComponentIn_subset _ _ hz₂
    -- `{b₁}ᶜ` is disconnected, so by homogeneity `{c}ᶜ` is also disconnected.
    have hb₁_disc : ¬ IsPreconnected ({b₁}ᶜ : Set X) := by
      intro hpre
      have hKc_o : IsOpen Kc := isOpen_connectedComponentIn_compl_singleton hCDH b₁ hc_in
      have hK₂_o : IsOpen K₂ := isOpen_connectedComponentIn_compl_singleton hCDH b₁ hb₂_in
      obtain ⟨z, -, hzc, hz₂⟩ := hpre Kc K₂ hKc_o hK₂_o (by rw [hcov_b₁])
        ⟨c, hc_in, mem_connectedComponentIn hc_in⟩ ⟨b₂, hb₂_in, mem_connectedComponentIn hb₂_in⟩
      exact Set.disjoint_left.mp hdisj_K hzc hz₂
    have hc_disc : ¬ IsPreconnected ({c}ᶜ : Set X) := by
      intro hpre
      obtain ⟨g, hgb₁⟩ := exists_homeomorph_apply hCDH b₁ c
      apply hb₁_disc
      have himg : g.symm '' ({c}ᶜ : Set X) = ({b₁}ᶜ : Set X) := by
        ext z
        simp only [mem_image, mem_compl_iff, mem_singleton_iff]
        constructor
        · rintro ⟨w, hwc, rfl⟩ hzb₁
          exact hwc (by rw [← hgb₁, ← hzb₁, g.apply_symm_apply])
        · intro hzb₁
          exact ⟨g z, fun hgz => hzb₁ (g.injective (hgz.trans hgb₁.symm)), g.symm_apply_apply z⟩
      rw [← himg]
      exact hpre.image g.symm g.symm.continuous.continuousOn
    have hb₁_in_c : b₁ ∈ ({c}ᶜ : Set X) := hc_ne_b₁.symm
    let P : Set X := connectedComponentIn ({c}ᶜ : Set X) b₁
    have hs_ex : ∃ s ∈ ({c}ᶜ : Set X), s ∉ P := by
      by_contra hnot
      push Not at hnot
      have hPeq : P = ({c}ᶜ : Set X) :=
        Subset.antisymm (connectedComponentIn_subset _ _) hnot
      exact hc_disc (hPeq ▸ isPreconnected_connectedComponentIn)
    obtain ⟨s, hs_in_c, hs_notP⟩ := hs_ex
    let Q : Set X := connectedComponentIn ({c}ᶜ : Set X) s
    have hPQ_ne : P ≠ Q := fun h => hs_notP (h ▸ mem_connectedComponentIn hs_in_c)
    have hdisj_PQ : Disjoint P Q := by
      rw [Set.disjoint_left]
      intro z hzP hzQ
      exact hPQ_ne ((connectedComponentIn_eq hzP).trans (connectedComponentIn_eq hzQ).symm)
    have hcov_c : ({c}ᶜ : Set X) = P ∪ Q := by
      ext z
      constructor
      · intro hz
        rcases connectedComponentIn_compl_singleton_eq_or hCDH c hb₁_in_c hs_in_c hz with
          h1 | h2 | h3
        · exact (hPQ_ne h1).elim
        · exact Or.inl (by dsimp only [P]; rw [h2]; exact mem_connectedComponentIn hz)
        · exact Or.inr (by dsimp only [Q]; rw [h3]; exact mem_connectedComponentIn hz)
      · rintro (hzP | hzQ)
        · exact connectedComponentIn_subset _ _ hzP
        · exact connectedComponentIn_subset _ _ hzQ
    have hb₁_ne_s : b₁ ≠ s := fun h => hs_notP (h ▸ mem_connectedComponentIn hb₁_in_c)
    -- Subclaim 5a: `c` and `b₁` lie in the same component `B` of `{s}ᶜ`.
    let B : Set X := connectedComponentIn ({s}ᶜ : Set X) b₁
    have hc_in_B : c ∈ B := by
      by_contra hc_notB
      have hBs_pre : IsPreconnected (B ∪ {s}) :=
        isPreconnected_connectedComponentIn_union_singleton hCDH s hb₁_ne_s
      have hBs_sub : B ∪ {s} ⊆ P ∪ Q := by
        rw [← hcov_c]
        rintro z (hzB | rfl) hzc
        · exact hc_notB (hzc ▸ hzB)
        · exact hs_in_c hzc
      have hPo : IsOpen P := isOpen_connectedComponentIn_compl_singleton hCDH c hb₁_in_c
      have hQo : IsOpen Q := isOpen_connectedComponentIn_compl_singleton hCDH c hs_in_c
      obtain ⟨z, -, hzP, hzQ⟩ := hBs_pre P Q hPo hQo hBs_sub
        ⟨b₁, Or.inl (mem_connectedComponentIn hb₁_ne_s), mem_connectedComponentIn hb₁_in_c⟩
        ⟨s, Or.inr rfl, mem_connectedComponentIn hs_in_c⟩
      exact Set.disjoint_left.mp hdisj_PQ hzP hzQ
    -- Subclaim 5b: pick `f` fixing `s` with `f c = b₁`.
    obtain ⟨f, hffix, hfc⟩ := exists_homeomorph_fixing_of_mem_preconnected hCDH {s}
      isPreconnected_connectedComponentIn
      (by simpa using connectedComponentIn_subset ({s}ᶜ : Set X) b₁)
      hc_in_B (mem_connectedComponentIn hb₁_ne_s)
    have hfs : f s = s := hffix s (by simp)
    -- Subclaim 5c: `s ∈ Kc` (since `Q ∪ {c}` is connected and avoids `b₁`).
    have hs_in_Kc : s ∈ Kc := by
      have hQc_pre : IsPreconnected (Q ∪ {c}) :=
        isPreconnected_connectedComponentIn_union_singleton hCDH c hs_in_c
      have hQc_sub : Q ∪ {c} ⊆ ({b₁}ᶜ : Set X) := by
        rintro z (hzQ | rfl) hzb₁
        · exact Set.disjoint_left.mp hdisj_PQ (hzb₁ ▸ mem_connectedComponentIn hb₁_in_c) hzQ
        · exact hc_ne_b₁ hzb₁
      exact hQc_pre.subset_connectedComponentIn (Or.inr rfl) hQc_sub
        (Or.inl (mem_connectedComponentIn hs_in_c))
    -- Subclaim 5d: `f b₁ ∈ K₂`.
    have hfQ_sub_Kc : f '' Q ⊆ Kc := by
      have hKc_s : Kc = connectedComponentIn ({b₁}ᶜ : Set X) s := connectedComponentIn_eq hs_in_Kc
      rw [hKc_s]
      have hpre : IsPreconnected (f '' Q) :=
        isPreconnected_connectedComponentIn.image f f.continuous.continuousOn
      refine hpre.subset_connectedComponentIn ⟨s, mem_connectedComponentIn hs_in_c, hfs⟩ ?_
      rintro _ ⟨z, hzQ, rfl⟩ hfz
      exact connectedComponentIn_subset _ _ hzQ (f.injective (hfz.trans hfc.symm))
    have hfb₁_in_b₁c : f b₁ ∈ ({b₁}ᶜ : Set X) := fun h =>
      hc_ne_b₁ (f.injective (hfc.trans h.symm))
    have hfb₁_in_K₂ : f b₁ ∈ K₂ := by
      have hmem : f b₁ ∈ Kc ∪ K₂ := hcov_b₁ ▸ hfb₁_in_b₁c
      rcases hmem with hfb₁_Kc | hfb₁_K₂
      · exfalso
        have hfP_sub_Kc : f '' P ⊆ Kc := by
          have hKc_fb₁ : Kc = connectedComponentIn ({b₁}ᶜ : Set X) (f b₁) :=
            connectedComponentIn_eq hfb₁_Kc
          rw [hKc_fb₁]
          have hpre : IsPreconnected (f '' P) :=
            isPreconnected_connectedComponentIn.image f f.continuous.continuousOn
          refine hpre.subset_connectedComponentIn ⟨b₁, mem_connectedComponentIn hb₁_in_c, rfl⟩ ?_
          rintro _ ⟨z, hzP, rfl⟩ hfz
          exact connectedComponentIn_subset _ _ hzP (f.injective (hfz.trans hfc.symm))
        have hb₂_Kc : b₂ ∈ Kc := by
          have hfs_b₂ : f.symm b₂ ∈ ({c}ᶜ : Set X) := fun h =>
            hb.symm (by rw [← hfc, ← h, f.apply_symm_apply])
          have hfs_PQ : f.symm b₂ ∈ P ∪ Q := hcov_c ▸ hfs_b₂
          rcases hfs_PQ with hP | hQ
          · exact hfP_sub_Kc ⟨f.symm b₂, hP, f.apply_symm_apply b₂⟩
          · exact hfQ_sub_Kc ⟨f.symm b₂, hQ, f.apply_symm_apply b₂⟩
        exact Set.disjoint_left.mp hdisj_K hb₂_Kc (mem_connectedComponentIn hb₂_in)
      · exact hfb₁_K₂
    -- Subclaim 5e: pick `g` fixing `b₁` with `g (f b₁) = b₂`.
    obtain ⟨g, hgfix, hgfb₁⟩ := exists_homeomorph_fixing_of_mem_preconnected hCDH {b₁}
      isPreconnected_connectedComponentIn
      (by simpa using connectedComponentIn_subset ({b₁}ᶜ : Set X) b₂)
      hfb₁_in_K₂ (mem_connectedComponentIn hb₂_in)
    have hgb₁ : g b₁ = b₁ := hgfix b₁ (by simp)
    refine ⟨f.trans g, ?_⟩
    ext z
    simp only [image_insert_eq, image_singleton, mem_insert_iff, mem_singleton_iff,
      Homeomorph.trans_apply, hfc, hgb₁, hgfb₁]
    tauto

end TopologyByExample.OpenProblems.Solutions.TbeOp2122
