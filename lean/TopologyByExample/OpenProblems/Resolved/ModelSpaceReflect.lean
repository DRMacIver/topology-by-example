/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceFin

/-!
# Closed initial segments

Let `K` be a well-ordered set in which the proper initial segments have at most `𝔠` elements and
the subsets with at most `𝔠` elements are bounded. There are at most `𝔠` conditions with side
conditions below a given point. If every condition has an extension with some property, then there
is a point `δ` such that the conditions below `δ` have such extensions below `δ`, and every
countable set below `δ` is bounded below `δ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

theorem mk_prod_le {X Y : Type} {S : Set X} {T : Set Y} (hS : #S ≤ 𝔠) (hT : #T ≤ 𝔠) :
    #(S ×ˢ T : Set (X × Y)) ≤ 𝔠 := by
  rw [Cardinal.mk_setProd]
  exact (mul_le_mul' hS hT).trans continuum_mul_self.le

theorem mk_countable_subsets_le {X : Type} {S : Set X} (hS : #S ≤ 𝔠) :
    #{t : Set X | t ⊆ S ∧ t.Countable} ≤ 𝔠 := by
  have h := Cardinal.mk_bounded_subset_le S ℵ₀
  have he : {t : Set X | t ⊆ S ∧ t.Countable} = {t : Set X | t ⊆ S ∧ #t ≤ ℵ₀} := by
    ext t
    simp only [Set.mem_ofPred_eq, le_aleph0_iff_set_countable]
  rw [he]
  refine h.trans ?_
  calc max #S ℵ₀ ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := power_le_power_right (max_le hS aleph0_le_continuum)
    _ = 𝔠 := continuum_power_aleph0

variable {K Ω : Type} [LinearOrder K] [LinearOrder Ω] [OrderBot Ω]

/-- There are at most `𝔠` conditions below a point. -/
theorem mk_cond_le (hI : ∀ x : K, #(Set.Iio x) ≤ 𝔠) (hΩc : #Ω ≤ 𝔠) (γ : K) :
    #{p : Cond K Ω | p.s.A ⊆ Set.Iio γ} ≤ 𝔠 := by
  let B : Set K := Set.Iio γ
  have hB : #B ≤ 𝔠 := hI γ
  have hU : #(Set.univ : Set Ω) ≤ 𝔠 := by rwa [mk_univ]
  have hN : #(Set.univ : Set ℕ) ≤ 𝔠 := by
    rw [mk_univ, mk_nat]
    exact aleph0_le_continuum
  let f (p : Cond K Ω) : Set K × Ω × Set (K × K × Ω) × Set K × ℕ × Set (K × ℕ × K) ×
      Set (K × K × ℕ × K) := (p.s.A, p.s.top,
    {z | z.1 ∈ p.s.A ∧ z.2.1 ∈ p.s.A ∧ p.s.ρ z.1 z.2.1 = z.2.2}, p.u.a, p.u.n,
    {z | p.u.h z.1 z.2.1 z.2.2}, {z | p.u.i z.1 z.2.1 z.2.2.1 z.2.2.2})
  have hf : Function.Injective f := by
    rintro ⟨⟨A, top, ρ, hA, hl, hj⟩, u, hu⟩ ⟨⟨A', top', ρ', hA', hl', hj'⟩, u', hu'⟩ h
    simp only [f, Prod.mk.injEq, Set.ext_iff, Set.mem_ofPred_eq, Prod.forall] at h
    obtain ⟨h₁, rfl, h₃, h₄, h₅, h₆, h₇⟩ := h
    obtain rfl : A = A' := Set.ext h₁
    obtain rfl : u = u' := Fp.ext (Set.ext h₄) h₅ (funext₃ fun x j y ↦ propext (h₆ x j y))
      (funext₃ fun x y j ↦ funext fun z ↦ propext (h₇ x y j z))
    obtain rfl : ρ = ρ' := by
      funext x y
      by_cases hxy : x ∈ A ∧ y ∈ A
      · exact (((h₃ x y (ρ x y)).mp ⟨hxy.1, hxy.2, rfl⟩).2.2).symm
      · rw [hj x y fun h ↦ hxy ⟨h.1, h.2.1⟩, hj' x y fun h ↦ hxy ⟨h.1, h.2.1⟩]
    rfl
  let T : Set (Set K × Ω × Set (K × K × Ω) × Set K × ℕ × Set (K × ℕ × K) ×
      Set (K × K × ℕ × K)) := {t | t ⊆ B ∧ t.Countable} ×ˢ Set.univ ×ˢ
    {t | t ⊆ B ×ˢ B ×ˢ Set.univ ∧ t.Countable} ×ˢ {t | t ⊆ B ∧ t.Countable} ×ˢ Set.univ ×ˢ
      {t | t ⊆ B ×ˢ Set.univ ×ˢ B ∧ t.Countable} ×ˢ
        {t | t ⊆ B ×ˢ B ×ˢ Set.univ ×ˢ B ∧ t.Countable}
  have hT : #T ≤ 𝔠 := mk_prod_le (mk_countable_subsets_le hB) (mk_prod_le hU
    (mk_prod_le (mk_countable_subsets_le (mk_prod_le hB (mk_prod_le hB hU)))
      (mk_prod_le (mk_countable_subsets_le hB) (mk_prod_le hN
        (mk_prod_le (mk_countable_subsets_le (mk_prod_le hB (mk_prod_le hN hB)))
          (mk_countable_subsets_le (mk_prod_le hB (mk_prod_le hB (mk_prod_le hN hB)))))))))
  have hmaps : f '' {p : Cond K Ω | p.s.A ⊆ Set.Iio γ} ⊆ T := by
    rintro _ ⟨p, hp, rfl⟩
    have hua : p.u.a ⊆ B := p.ok.sub.trans hp
    have hcA := p.s.countable
    have hcu := p.u.fin.countable
    refine ⟨⟨hp, hcA⟩, trivial, ⟨fun z hz ↦ ⟨hp hz.1, hp hz.2.1, trivial⟩, ?_⟩, ⟨hua, hcu⟩, trivial,
      ⟨fun z hz ↦ ⟨hua (p.u.h_dom hz).1, trivial, hua (p.u.h_dom hz).2.2.1⟩, ?_⟩,
      fun z hz ↦ ⟨hua (p.u.i_dom hz).1, hua (p.u.i_dom hz).2.1, trivial,
        hua (p.u.i_dom hz).2.2.2.2.1⟩, ?_⟩
    · refine ((hcA.prod hcA).image fun z ↦ (z.1, z.2, p.s.ρ z.1 z.2)).mono ?_
      rintro ⟨x, y, o⟩ ⟨hx, hy, ho⟩
      exact ⟨(x, y), ⟨hx, hy⟩, by simpa using ho⟩
    · refine (hcu.prod ((Set.countable_univ (α := ℕ)).prod hcu)).mono fun z hz ↦ ?_
      exact ⟨(p.u.h_dom hz).1, trivial, (p.u.h_dom hz).2.2.1⟩
    · refine (hcu.prod (hcu.prod ((Set.countable_univ (α := ℕ)).prod hcu))).mono fun z hz ↦ ?_
      exact ⟨(p.u.i_dom hz).1, (p.u.i_dom hz).2.1, trivial, (p.u.i_dom hz).2.2.2.2.1⟩
  exact (mk_image_eq hf ▸ mk_le_mk_of_subset hmaps).trans hT

/-- There is a point `δ` such that the conditions below `δ` have extensions of a given kind below
`δ`, and the countable sets below `δ` are bounded below `δ`. -/
theorem exists_closed_point [WellFoundedLT K] [WellFoundedLT Ω]
    (hI : ∀ x : K, #(Set.Iio x) ≤ 𝔠) (hK : ∀ S : Set K, #S ≤ 𝔠 → ∃ x, ∀ y ∈ S, y < x)
    (hΩc : #Ω ≤ 𝔠) (hΩ : ∀ C : Set Ω, C.Countable → ∃ ν, ∀ c ∈ C, c < ν)
    {J : Type} (hJ : #J ≤ 𝔠) (Good : Cond K Ω → Set K → J → Cond K Ω → Prop) (p₀ : Cond K Ω)
    (hG : ∀ p, p₀.Ext p → ∀ D : Set K, D.Finite → ∀ j, ∃ t, p.Ext t ∧ Good p D j t) :
    ∃ δ : K, (∀ x ∈ p₀.s.A, x < δ) ∧
      (∀ C : Set K, C.Countable → (∀ x ∈ C, x < δ) → ∃ y < δ, ∀ x ∈ C, x < y) ∧
      ∀ p, p₀.Ext p → (∀ x ∈ p.s.A, x < δ) → ∀ D : Set K, D.Finite → (∀ x ∈ D, x < δ) → ∀ j,
        ∃ t, p.Ext t ∧ (∀ x ∈ t.s.A, x < δ) ∧ Good p D j t := by
  classical
  have hcle {X : Type} {C : Set X} (hC : C.Countable) : #C ≤ 𝔠 :=
    (le_aleph0_iff_set_countable.mpr hC).trans aleph0_le_continuum
  choose! g hg hg' using hG
  -- the extensions chosen for the conditions below `γ` are bounded
  have hstep (γ : K) : ∃ x, γ < x ∧ ∀ p, p₀.Ext p → p.s.A ⊆ Set.Iio γ → ∀ D : Set K, D.Finite →
      D ⊆ Set.Iio γ → ∀ j, ∀ y ∈ (g p D j).s.A, y < x := by
    let T : Set (Cond K Ω × Set K × J) := {p : Cond K Ω | p.s.A ⊆ Set.Iio γ} ×ˢ
      {D : Set K | D ⊆ Set.Iio γ ∧ D.Countable} ×ˢ Set.univ
    have hT : #T ≤ 𝔠 := mk_prod_le (mk_cond_le hI hΩc γ)
      (mk_prod_le (mk_countable_subsets_le (hI γ)) (by rwa [mk_univ]))
    have hS : #(⋃ z ∈ T, (g z.1 z.2.1 z.2.2).s.A ∪ {γ} : Set K) ≤ 𝔠 := by
      refine (mk_biUnion_le _ T).trans ?_
      have h : ⨆ z : T, #((g z.val.1 z.val.2.1 z.val.2.2).s.A ∪ {γ} : Set K) ≤ 𝔠 :=
        ciSup_le' fun z ↦ hcle ((g z.val.1 z.val.2.1 z.val.2.2).s.countable.union
          (Set.countable_singleton γ))
      exact (mul_le_mul' hT h).trans continuum_mul_self.le
    obtain ⟨x, hx⟩ := hK _ hS
    obtain ⟨x', hx'⟩ := hK {x, γ} (hcle (Set.to_countable _))
    refine ⟨x', hx' γ (.inr rfl), fun p _ hpγ D hD hDγ j y hy ↦ (hx y ?_).trans (hx' x (.inl rfl))⟩
    exact Set.mem_iUnion₂.mpr ⟨(p, D, j), ⟨hpγ, ⟨hDγ, hD.countable⟩, trivial⟩, .inl hy⟩
  choose B hB hB' using hstep
  obtain ⟨γ₀, hγ₀⟩ := hK _ (hcle p₀.s.countable)
  -- iterate along `Ω`
  have hnext (S : Set K) : ∃ x, #S ≤ 𝔠 → ∀ y ∈ S, y < x := by
    by_cases h : #S ≤ 𝔠
    · exact (hK S h).imp fun x hx _ ↦ hx
    · exact ⟨γ₀, fun h' ↦ (h h').elim⟩
  choose nx hnx using hnext
  let d : Ω → K := WellFounded.fix (wellFounded_lt (α := Ω)) fun η ih ↦
    nx ({γ₀} ∪ {y | ∃ ξ, ∃ h : ξ < η, y = B (ih ξ h)})
  have hd (η : Ω) : d η = nx ({γ₀} ∪ {y | ∃ ξ, ∃ _ : ξ < η, y = B (d ξ)}) :=
    WellFounded.fix_eq _ _ η
  have hrange (f : Ω → K) : #(Set.range f) ≤ 𝔠 := mk_range_le.trans hΩc
  have hlt (η : Ω) : ∀ y ∈ ({γ₀} ∪ {y | ∃ ξ, ∃ _ : ξ < η, y = B (d ξ)} : Set K), y < d η := by
    rw [hd η]
    refine hnx _ ((mk_union_le _ _).trans ?_)
    have h₁ : #({y | ∃ ξ, ∃ _ : ξ < η, y = B (d ξ)} : Set K) ≤ 𝔠 :=
      (mk_le_mk_of_subset (by
        rintro _ ⟨ξ, -, rfl⟩
        exact ⟨ξ, rfl⟩)).trans (hrange fun ξ ↦ B (d ξ))
    exact (add_le_add (hcle (Set.countable_singleton γ₀)) h₁).trans continuum_add_self.le
  have hd₀ (η : Ω) : γ₀ < d η := hlt η _ (.inl rfl)
  have hdB {ξ η : Ω} (h : ξ < η) : B (d ξ) < d η := hlt η _ (.inr ⟨ξ, h, rfl⟩)
  obtain ⟨b, hb⟩ := hK _ (hrange d)
  let δ : K := (wellFounded_lt (α := K)).min {x | ∀ η, d η < x} ⟨b, fun η ↦ hb _ ⟨η, rfl⟩⟩
  have hδ (η : Ω) : d η < δ := (wellFounded_lt (α := K)).min_mem {x | ∀ η, d η < x} _ η
  have hδ' {y : K} (hy : y < δ) : ∃ η, y ≤ d η := by
    by_contra! h
    exact (wellFounded_lt (α := K)).not_lt_min {x | ∀ η, d η < x} h hy
  have hC (C : Set K) (hC : C.Countable) (hCδ : ∀ x ∈ C, x < δ) : ∃ η, ∀ x ∈ C, x < d η := by
    have hex : ∀ x ∈ C, ∃ η, x ≤ d η := fun x hx ↦ hδ' (hCδ x hx)
    choose! f hf using hex
    obtain ⟨η, hη⟩ := hΩ _ (hC.image f)
    exact ⟨η, fun x hx ↦ (hf x hx).trans_lt ((hB _).trans (hdB (hη _ ⟨x, hx, rfl⟩)))⟩
  obtain ⟨o, -⟩ := hΩ ∅ Set.countable_empty
  refine ⟨δ, fun x hx ↦ (hγ₀ x hx).trans ((hd₀ o).trans (hδ o)), fun C h h' ↦ ?_,
    fun p hp hpδ D hD hDδ j ↦ ?_⟩
  · obtain ⟨η, hη⟩ := hC C h h'
    exact ⟨d η, hδ η, hη⟩
  · obtain ⟨η, hη⟩ := hC (p.s.A ∪ D) (p.s.countable.union hD.countable)
      fun x hx ↦ hx.elim (hpδ x) (hDδ x)
    obtain ⟨θ, hθ⟩ := hΩ {η} (Set.countable_singleton η)
    exact ⟨g p D j, hg p hp D hD j, fun x hx ↦ (hB' (d η) p hp (fun y hy ↦ hη y (.inl hy)) D hD
      (fun y hy ↦ hη y (.inr hy)) j x hx).trans ((hdB (hθ η rfl)).trans (hδ θ)), hg' p hp D hD j⟩

/-- A countable well-ordered set can be embedded between a countable set below `δ` and `δ`. -/
theorem exists_embedding {W : Type} [LinearOrder W] [WellFoundedLT W] [Countable W] {δ : K}
    (hδ : ∀ C : Set K, C.Countable → (∀ x ∈ C, x < δ) → ∃ y < δ, ∀ x ∈ C, x < y) {A : Set K}
    (hA : A.Countable) (hAδ : ∀ x ∈ A, x < δ) :
    ∃ f : W → K, StrictMono f ∧ ∀ w, f w < δ ∧ ∀ x ∈ A, x < f w := by
  have hnext (C : Set K) : ∃ y, C.Countable → (∀ x ∈ C, x < δ) → y < δ ∧ ∀ x ∈ C, x < y := by
    by_cases h : C.Countable ∧ ∀ x ∈ C, x < δ
    · exact (hδ C h.1 h.2).imp fun y hy _ _ ↦ hy
    · exact ⟨δ, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩
  choose nx hnx using hnext
  let f : W → K := WellFounded.fix (wellFounded_lt (α := W)) fun w ih ↦
    nx (A ∪ {y | ∃ w', ∃ h : w' < w, y = ih w' h})
  have hf (w : W) : f w = nx (A ∪ {y | ∃ w', ∃ _ : w' < w, y = f w'}) :=
    WellFounded.fix_eq _ _ w
  have key (w : W) : f w < δ ∧ ∀ x ∈ A ∪ {y | ∃ w', ∃ _ : w' < w, y = f w'}, x < f w := by
    induction w using WellFoundedLT.induction with
    | ind w ih =>
      rw [hf w]
      refine hnx _ (hA.union ((Set.countable_range f).mono ?_)) ?_
      · rintro _ ⟨w', -, rfl⟩
        exact ⟨w', rfl⟩
      · rintro x (hx | ⟨w', h, rfl⟩)
        · exact hAδ x hx
        · exact (ih w' h).1
  exact ⟨f, fun w' w h ↦ (key w).2 _ (.inr ⟨w', h, rfl⟩),
    fun w ↦ ⟨(key w).1, fun x hx ↦ (key w).2 x (.inl hx)⟩⟩

end TopologyByExample.OpenProblems.Resolved.GenericSpace
