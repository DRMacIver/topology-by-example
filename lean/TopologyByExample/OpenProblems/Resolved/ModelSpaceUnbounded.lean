/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceClauses
public import TopologyByExample.OpenProblems.Resolved.ModelSpaceFrame
public import TopologyByExample.OpenProblems.Resolved.ModelSpaceReflect
public import TopologyByExample.OpenProblems.Resolved.ModelSpaceUpper

/-!
# Generic sequences meet one set unboundedly often

A generic sequence of points either lies from some place on in finitely many of the generic sets,
or there is a point `δ` whose generic set contains unboundedly many terms of the sequence. With the
other properties of the conditions this gives an order with the properties collected in `IsFrame`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

section

variable {K Ω J : Type*} [LinearOrder K] [LinearOrder Ω] [OrderBot Ω] [LinearOrder J]

/-- If all terms from some place on lie in finitely many sets, then one of the sets contains
unboundedly many terms, or the sequence has no terms from some place on. -/
theorem Cond.exists_pigeon (hΩ : ∀ ν : Ω, ∃ μ, ν < μ) (R : Cond K Ω → J → K → Prop)
    (hR : ∀ p q ζ α, p.Ext q → R p ζ α → R q ζ α) {D : Set K} (hD : D.Finite) :
    ∀ (p : Cond K Ω) (ζ : J), (∀ t, p.Ext t → ∀ ζ', ζ ≤ ζ' → ∀ α ∈ t.u.a, R t ζ' α →
      ∃ d ∈ D, t.T d 0 α) → ∃ q, p.Ext q ∧ ((∃ β, ∀ r, q.Ext r → ∀ ζ, ∃ r', r.Ext r' ∧
        ∃ ζ', ζ ≤ ζ' ∧ ∃ α, R r' ζ' α ∧ r'.T β 0 α) ∨
          ∃ ζ, ∀ ζ', ζ ≤ ζ' → ∀ r, q.Ext r → ∀ α, ¬R r ζ' α) := by
  induction D, hD using Set.Finite.induction_on with
  | empty =>
    intro p ζ h
    refine ⟨p, .refl _, .inr ⟨ζ, fun ζ' hζ r hr α hα ↦ ?_⟩⟩
    obtain ⟨t, ht, hαt, -⟩ := r.exists_grow hΩ (Set.finite_singleton α) 0
    obtain ⟨d, hd, -⟩ := h t (hr.trans ht) ζ' hζ α (hαt rfl) (hR _ _ _ _ ht hα)
    exact hd
  | @insert d D _ _ ih =>
    intro p ζ h
    by_cases hd : ∃ q, p.Ext q ∧ ∀ r, q.Ext r → ∀ ζ, ∃ r', r.Ext r' ∧
        ∃ ζ', ζ ≤ ζ' ∧ ∃ α, R r' ζ' α ∧ r'.T d 0 α
    · obtain ⟨q, hq, h'⟩ := hd
      exact ⟨q, hq, .inl ⟨d, h'⟩⟩
    · push Not at hd
      obtain ⟨r, hr, ζ₁, h₁⟩ := hd p (.refl _)
      obtain ⟨q, hq, h'⟩ := ih r (max ζ ζ₁) fun t ht ζ' hζ α hα hRα ↦ by
        obtain ⟨d', hd' | hd', hT⟩ := h t (hr.trans ht) ζ' ((le_max_left _ _).trans hζ) α hα hRα
        · exact (h₁ t ht ζ' ((le_max_right _ _).trans hζ) α hRα (hd' ▸ hT)).elim
        · exact ⟨d', hd', hT⟩
      exact ⟨q, hr.trans hq, h'⟩

end

variable {K Ω : Type} [LinearOrder K] [LinearOrder Ω] [OrderBot Ω]

/-- A generic sequence meets one set unboundedly often. -/
theorem Cond.exists_unb [WellFoundedLT K] [WellFoundedLT Ω]
    (hI : ∀ x : K, #(Set.Iio x) ≤ 𝔠) (hK : ∀ S : Set K, #S ≤ 𝔠 → ∃ x, ∀ y ∈ S, y < x)
    (hΩc : #Ω ≤ 𝔠) (hΩ : ∀ C : Set Ω, C.Countable → ∃ ν, ∀ c ∈ C, c < ν)
    {J : Type} [LinearOrder J] (hJ : #J ≤ 𝔠) (R : Cond K Ω → J → K → Prop)
    (hR : ∀ p q ζ α, p.Ext q → R p ζ α → R q ζ α) (p : Cond K Ω) :
    ∃ q, p.Ext q ∧ ((∃ β, ∀ r, q.Ext r → ∀ ζ, ∃ r', r.Ext r' ∧
      ∃ ζ', ζ ≤ ζ' ∧ ∃ α, R r' ζ' α ∧ r'.T β 0 α) ∨
        ∃ ζ, ∀ ζ', ζ ≤ ζ' → ∀ r, q.Ext r → ∀ α, ¬R r ζ' α) := by
  have hΩ₁ (ν : Ω) : ∃ μ, ν < μ := by simpa using hΩ {ν} (Set.countable_singleton ν)
  by_cases hfin : ∃ p', p.Ext p' ∧ ∃ D : Set K, D.Finite ∧ ∃ ζ, ∀ t, p'.Ext t → ∀ ζ', ζ ≤ ζ' →
      ∀ α ∈ t.u.a, R t ζ' α → ∃ d ∈ D, t.T d 0 α
  · obtain ⟨p', hp, D, hD, ζ, h⟩ := hfin
    obtain ⟨q, hq, h'⟩ := Cond.exists_pigeon hΩ₁ R hR hD p' ζ h
    exact ⟨q, hp.trans hq, h'⟩
  push Not at hfin
  obtain ⟨δ, hpδ, hcof, hcl⟩ := exists_closed_point hI hK hΩc hΩ hJ
    (fun _ D ζ t ↦ ∃ ζ', ζ ≤ ζ' ∧ ∃ α ∈ t.u.a, R t ζ' α ∧ ∀ d ∈ D, ¬t.T d 0 α) p
    fun p' hp D hD ζ ↦ hfin p' hp D hD ζ
  obtain ⟨q, hpq, hδ, -⟩ := p.exists_grow hΩ₁ (Set.finite_singleton δ) 0
  replace hδ : δ ∈ q.u.a := hδ rfl
  refine ⟨q, hpq, .inl ⟨δ, fun r hqr ζ ↦ ?_⟩⟩
  have hδu : δ ∈ r.u.a := hqr.2.sub hδ
  have hpr := hpq.trans hqr
  -- copies of the upper part of `r`
  let B := {g // g ∈ r.s.A ∧ δ ≤ g}
  have : Countable B :=
    (r.s.countable.mono (s₁ := {g | g ∈ r.s.A ∧ δ ≤ g}) fun _ h ↦ h.1).to_subtype
  have : Countable (ℕ ×ₗ B) := inferInstanceAs (Countable (ℕ × B))
  obtain ⟨f, hf, hf'⟩ := exists_embedding (W := ℕ ×ₗ B) hcof
    (A := {x | x ∈ r.s.A ∧ x < δ}) (r.s.countable.mono fun _ h ↦ h.1)
    (fun x (hx : x ∈ r.s.A ∧ x < δ) ↦ hx.2)
  classical
  let e (m : ℕ) (g : K) : K := if h : g ∈ r.s.A ∧ δ ≤ g then f (toLex (m, ⟨g, h⟩)) else g
  have he {m : ℕ} {g : K} (hg : g ∈ r.s.A) (hδg : δ ≤ g) :
      e m g = f (toLex (m, ⟨g, hg, hδg⟩)) := by
    simp only [e, hg, hδg, and_self, dite_true]
  have hsh : Shift r.s δ e := by
    refine ⟨r.ok.sub hδu, fun m g hg hδg ↦ ?_, fun x hx hxδ m g hg hδg ↦ ?_,
      fun m g hg g' hg' hδg hlt ↦ ?_, fun m m' g hg g' hg' hδg hδg' hm ↦ ?_⟩
    · rw [he hg hδg]
      exact (hf' _).1
    · rw [he hg hδg]
      exact (hf' _).2 x ⟨hx, hxδ⟩
    · rw [he hg hδg, he hg' (hδg.trans hlt.le)]
      exact hf (Prod.Lex.toLex_lt_toLex.mpr (.inr ⟨rfl, hlt⟩))
    · rw [he hg hδg, he hg' hδg']
      exact hf (Prod.Lex.toLex_lt_toLex.mpr (.inl hm))
  obtain ⟨c, hc⟩ := hsh.exists_copy hΩ₁
  obtain ⟨v, hvc, hv, hv₀⟩ := hsh.exists_lift hc r.ok
  let p' : Cond K Ω := ⟨c, v, hvc⟩
  have hpp' : p.Ext p' :=
    ⟨hc.ext hsh hpr.1 hpδ, hv₀ p.u hpr.2 fun x hx ↦ hpδ x (p.ok.sub hx)⟩
  have hcδ : ∀ x ∈ p'.s.A, x < δ := fun x hx ↦ by
    rcases (hc.A x).mp hx with h | ⟨m, g, hg, hδg, rfl⟩
    · exact h.2
    · exact hsh.lt m g hg hδg
  obtain ⟨t, hp't, htδ, ζ', hζ, α, hα, hRα, hαD⟩ := hcl p' hpp' hcδ (lift δ e '' r.u.a)
    (r.u.fin.image _) (by
      rintro _ ⟨y, hy, rfl⟩
      exact hsh.lift_lt (r.ok.sub hy)) ζ
  obtain ⟨s', hts, hrs, h₁, h₂⟩ := hc.exists_glue hΩ₁ hsh hp't.1 htδ
  obtain ⟨g, hg, hrg, htg, hgδ⟩ := Setup.exists_glue (u := r.u) (v := v) (w := t.u)
    ⟨hsh, hc, r.ok, hδu, hv, hp't.1, htδ, hp't.2, t.ok, hts, hrs, h₁, h₂⟩
  refine ⟨⟨s', g, hg⟩, ⟨hrs, hrg⟩, ζ', hζ, α, hR t _ _ _ ⟨hts, htg⟩ hRα, ?_⟩
  exact hgδ α hα fun y hy ↦ hαD _ ⟨y, hy, rfl⟩

/-- There is a well-ordered set without a largest element for which the conditions approximate the
sets of a space. -/
theorem exists_frame : ∃ (P K : Type) (_ : LinearOrder K) (_ : WellFoundedLT K)
    (E : P → P → Prop) (T : P → K → ℕ → K → Prop), (∀ x : K, ∃ y, x < y) ∧
      (∃ o, ∀ p, E o p) ∧ IsFrame E T := by
  let K := (Order.succ 𝔠).ord.ToType
  let Ω := (ℵ₁).ord.ToType
  have hKc : #K = Order.succ 𝔠 := mk_ord_toType _
  have hΩm : #Ω = ℵ₁ := mk_ord_toType _
  have hI (x : K) : #(Set.Iio x) ≤ 𝔠 := by
    refine Order.lt_succ_iff.mp ((mk_Iio_lt x ?_).trans_eq hKc)
    rw [hKc, Ordinal.type_toType]
  have hreg {c : Cardinal.{0}} (hc : c.IsRegular) (S : Set c.ord.ToType) (hS : #S < c) :
      ∃ x, ∀ y ∈ S, y < x := by
    by_contra! h
    have hcof : IsCofinal S := fun x ↦ h x
    have h₁ := Order.cof_le hcof
    rw [Ordinal.cof_toType, hc.cof_ord] at h₁
    exact h₁.not_gt hS
  have hK (S : Set K) (hS : #S ≤ 𝔠) : ∃ x, ∀ y ∈ S, y < x :=
    hreg (isRegular_succ aleph0_le_continuum) S (Order.lt_succ_iff.mpr hS)
  have hΩ (C : Set Ω) (hC : C.Countable) : ∃ ν, ∀ c ∈ C, c < ν :=
    hreg isRegular_aleph_one C ((le_aleph0_iff_set_countable.mpr hC).trans_lt aleph0_lt_aleph_one)
  have hΩc : #Ω ≤ 𝔠 := hΩm.trans_le aleph_one_le_continuum
  have hne : Nonempty Ω := (hΩ ∅ Set.countable_empty).nonempty
  let _ : OrderBot Ω := WellFoundedLT.toOrderBot Ω
  have hΩ₁ (ν : Ω) : ∃ μ, ν < μ := by simpa using hΩ {ν} (Set.countable_singleton ν)
  let s : Side K Ω := .of ∅ ⊥ (fun _ _ ↦ ⊥) Set.countable_empty
    ⟨fun _ h ↦ h.elim, fun _ h ↦ h.elim, fun _ h ↦ h.elim⟩
  let u : Fp K := ⟨∅, 1, fun _ _ _ ↦ False, fun _ _ _ _ ↦ False, Set.finite_empty, one_pos,
    fun h ↦ h.elim, fun h ↦ h.elim, fun h ↦ h.elim, fun h ↦ h.elim, fun h ↦ h.elim⟩
  have hp : ∃ o : Cond K Ω, ∀ p, o.Ext p := ⟨⟨s, u, ⟨Set.empty_subset _, fun h ↦ h.elim⟩⟩,
    fun p ↦ ⟨⟨Set.empty_subset _, bot_le, fun _ h ↦ h.elim, fun _ _ _ _ h ↦ h.elim,
      fun _ _ _ ↦ ⟨∅, Set.finite_empty, subset_rfl, fun _ h ↦ h.elim⟩⟩,
      ⟨Set.empty_subset _, p.u.pos, fun h ↦ h.elim, fun h ↦ h.elim⟩⟩⟩
  obtain ⟨ι, hι⟩ : ∃ ι : K, ¬(Set.Iio ι).Countable := by
    obtain ⟨S, hS⟩ : ∃ S : Set K, #S = ℵ₁ := le_mk_iff_exists_set.mp
      ((aleph_one_le_continuum.trans (Order.le_succ _)).trans hKc.ge)
    obtain ⟨x, hx⟩ := hK S (hS.trans_le aleph_one_le_continuum)
    refine ⟨x, fun h ↦ ?_⟩
    have h₁ := le_aleph0_iff_set_countable.mpr (h.mono (s₁ := S) fun y hy ↦ hx y hy)
    exact (hS ▸ h₁).not_gt aleph0_lt_aleph_one
  refine ⟨Cond K Ω, K, inferInstance, inferInstance, Cond.Ext, Cond.T, fun x ↦ ?_, hp,
    ⟨Cond.Ext.refl, fun _ _ _ h h' ↦ h.trans h', fun _ _ _ _ _ h h' ↦ Cond.T_mono h h',
      fun p _ _ _ h ↦ (p.u.h_dom h).2.2.2, fun p _ _ _ h ↦ p.u.h_zero h, Cond.exists_self hΩ₁,
      Cond.exists_fin hΩ₁, Cond.exists_base hΩ, fun ι R hR p ↦ ?_,
      ι, fun R hR p ↦ Cond.exists_unc hΩ hι R hR p⟩⟩
  · simpa using hK {x} ((le_aleph0_iff_set_countable.mpr (Set.countable_singleton x)).trans
      aleph0_le_continuum)
  · obtain ⟨q, hq, h⟩ := Cond.exists_unb hI hK hΩc hΩ (J := Set.Iio ι) (hI ι)
      (fun p ζ α ↦ R p ζ.val α) (fun p q ζ α ↦ hR p q ζ.val α) p
    refine ⟨q, hq, h.imp ?_ ?_⟩
    · rintro ⟨β, h⟩
      refine ⟨β, fun r hr ζ hζ ↦ ?_⟩
      obtain ⟨r', hr', ζ', hζ', h'⟩ := h r hr ⟨ζ, hζ⟩
      exact ⟨r', hr', ζ'.val, hζ', ζ'.property, h'⟩
    · rintro ⟨ζ, h⟩
      exact ⟨ζ.val, ζ.property, fun ζ' h₁ h₂ ↦ h ⟨ζ', h₂⟩ h₁⟩

end TopologyByExample.OpenProblems.Resolved.GenericSpace
