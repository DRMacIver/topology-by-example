/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.Poset.Meets

/-!
# Orders with countable traces and a ccc product with a Souslin tree

Fix a Souslin tree `S`. A preorder on `ω₁` with greatest element `∅` is admissible if its product
with `S` is ccc and it has countable traces. The chain condition is stated for indexed families, so
that admissibility is a first-order property which passes to smaller models with the same `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CoherentTree

namespace HechlerSouslin

/-- In each family of pairs of a member of `O` and a node of `S` whose index set is unbounded in `O`
there are pairs with different indices and a common extension. -/
@[expose] def Linked (T : Set ZFSet.{u}) (S O R : ZFSet.{u}) : Prop :=
  ∀ W ∈ T, (∀ γ ∈ O, ∃ ξ ∈ O, γ ∈ ξ ∧ ∃ η ∈ O, ∃ s ∈ S,
      ZFSet.pair ξ (ZFSet.pair η s) ∈ W) →
    ∃ ξ ∈ O, ∃ ξ' ∈ O, ξ ≠ ξ' ∧ ∃ η ∈ O, ∃ η' ∈ O, ∃ s ∈ S, ∃ s' ∈ S,
      ZFSet.pair ξ (ZFSet.pair η s) ∈ W ∧ ZFSet.pair ξ' (ZFSet.pair η' s') ∈ W ∧
        Meets O R η η' ∧ ∃ t ∈ S, s ⊆ t ∧ s' ⊆ t

/-- A preorder on `O` with greatest element `∅`, countable traces, and a ccc product with `S`. -/
structure Admissible (T : Set ZFSet.{u}) (S O R : ZFSet.{u}) : Prop where
  nonempty : ∃ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  top : ∀ ξ ∈ O, ∀ e ∈ O, e = ∅ → ZFSet.pair ξ e ∈ R
  trans : ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
    ZFSet.pair ξ ζ ∈ R
  linked : Linked T S O R
  traces : CountableTraces O R

/-- Admissibility as a property of assignments: the relation, its field, and the tree. -/
@[expose] def Adm (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  Admissible T (ρ 2) (ρ 1) (ρ 0)

/-- Admissibility is a first-order property. -/
theorem pureFormula_adm : PureFormula (Adm.{u}) := by
  have htriple (i x p e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ x) (ZFSet.pair (ρ p) (ρ e)) ∈ ρ i) :=
    (PureDelta0.bex_ran i ((PureDelta0.isPair (p + 1) (e + 1) 0).and
      (PureDelta0.pair_mem (x + 1) 0 (i + 1)))).of_iff fun ρ ↦
        ⟨fun ⟨q, _, he, h⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at he h
          rwa [he] at h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  have h1 := PureDelta0.bex.{u} 1 (PureDelta0.pair_mem 0 0 1)
  have h2 := PureDelta0.ball.{u} 1 (PureDelta0.pair_mem 0 0 1)
  have h3 := PureDelta0.ball.{u} 1 (PureDelta0.ball 2 ((PureDelta0.isEmpty 0).imp
    (PureDelta0.pair_mem 1 0 2)))
  have h4 := PureDelta0.ball.{u} 1 (PureDelta0.ball 2 (PureDelta0.ball 3
    ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 1 0 3).imp
      (PureDelta0.pair_mem 2 0 3)))))
  -- `W` is `0`, then `R, O, S`
  have h5 := (PureDelta0.ball 2 (PureDelta0.bex 3 ((PureDelta0.mem 1 0).and (PureDelta0.bex 4
    (PureDelta0.bex 6 (htriple 4 2 1 0)))))).imp (PureDelta0.bex 2 (PureDelta0.bex 3
      ((PureDelta0.eq 1 0).not.and (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7
        (PureDelta0.bex 8 ((htriple 6 5 3 1).and ((htriple 6 4 2 0).and
          ((pureDelta0_meets 8 7 3 2).and (PureDelta0.bex 9 ((PureDelta0.subset 2 0).and
            (PureDelta0.subset 1 0)))))))))))))
  exact (h1.toPureFormula.and (h2.toPureFormula.and (h3.toPureFormula.and (h4.toPureFormula.and
    (h5.toPureFormula.all.and (pureDelta0_countableTraces 1 0).toPureFormula))))).of_iff
      fun _ _ _ _ ↦ ⟨fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, e, f⟩,
        fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, e, f⟩⟩

/-- Admissibility passes to smaller models. -/
theorem Admissible.anti {T T' : Set ZFSet.{u}} (hs : T ⊆ T') {S O R : ZFSet.{u}}
    (h : Admissible T' S O R) : Admissible T S O R :=
  ⟨h.nonempty, h.refl, h.top, h.trans, fun W hW ↦ h.linked W (hs hW), h.traces⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}} {hS : S ∈ N}
  {hT : IsBinarySouslinTreeIn N S}

theorem tree_compat {s s' : ZFSet.{u}} (hs : s ∈ S) (hs' : s' ∈ S) :
    (souslinTreePoset S hS hT).Compat s s' ↔ ∃ t ∈ S, s ⊆ t ∧ s' ⊆ t := by
  have hle := @souslinTreePoset_le_iff N _ S hS hT
  exact ⟨fun ⟨t, _, h, h'⟩ ↦ ⟨t, (hle.mp h).1, (hle.mp h).2.2, (hle.mp h').2.2⟩,
    fun ⟨t, ht, h, h'⟩ ↦ ⟨t, ht, hle.mpr ⟨ht, hs, h⟩, hle.mpr ⟨ht, hs', h'⟩⟩⟩

/-- An order on `ω₁` which is linked to the tree has a ccc product with it. -/
theorem Linked.prod_hasCCC {Q T : ForcingPoset N} (hQP : Q.P = aleph1In N) (hTP : T.P = S)
    (hTc : ∀ s ∈ S, ∀ s' ∈ S, (∃ t ∈ S, s ⊆ t ∧ s' ⊆ t) → T.Compat s s')
    (h : Linked N S (aleph1In N) Q.le) : HasCCC N (prodPoset Q T) := by
  intro A hA hAa
  by_contra hu
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  have hAs {a : ZFSet.{u}} (ha : a ∈ A) : ∃ η ∈ aleph1In N, ∃ s ∈ S, a = ZFSet.pair η s := by
    have := ZFSet.mem_prod.mp (show a ∈ ZFSet.prod Q.P T.P from hAa.1 ha)
    rwa [hQP, hTP] at this
  obtain ⟨ξ, hξ, ξ', hξ', hne, η, hη, η', hη', s, hs, s', hs', h1, h2, ⟨ρ, hρ, h3, h4⟩, ht⟩ :=
    h i hi fun γ hγ ↦ by
      have hs := isLimitOrdinal_aleph1In.2.2 γ hγ
      obtain ⟨a, ha, -⟩ := hif.2 _ hs
      obtain ⟨η, hη, s, hs', rfl⟩ := hAs (ZFSet.pair_mem_prod.mp (hif.1 ha)).2
      exact ⟨_, hs, ZFSet.mem_insert _ _, η, hη, s, hs', ha⟩
  obtain ⟨t, htP, h5, h6⟩ := hTc s hs s' hs' ht
  have ha := (ZFSet.pair_mem_prod.mp (hif.1 h1)).2
  have ha' := (ZFSet.pair_mem_prod.mp (hif.1 h2)).2
  refine hAa.2 _ ha _ ha' (fun he ↦ hne (hii ξ hξ ξ' hξ' _ ha h1 (he ▸ h2))) ?_
  exact ⟨ZFSet.pair ρ t, ZFSet.pair_mem_prod.mpr ⟨hQP ▸ hρ, htP⟩,
    prodPoset_le_iff_mem.mpr ⟨hQP ▸ hρ, htP, hQP ▸ hη, hTP ▸ hs, h3, h5⟩,
    prodPoset_le_iff_mem.mpr ⟨hQP ▸ hρ, htP, hQP ▸ hη', hTP ▸ hs', h4, h6⟩⟩

/-- The order on `ω₁` induced by a map onto a poset with a ccc product with the tree is linked to
the tree. -/
theorem linked_of_prod_hasCCC {Q : ForcingPoset N}
    (hQ : HasCCC N (prodPoset Q (souslinTreePoset S hS hT))) {π l : ZFSet.{u}} (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc (aleph1In N) Q.P π) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    Linked N S (aleph1In N) l := by
  intro W hW hu
  by_contra hno
  have h1 := aleph1In_mem (M := N)
  have hπi := isFunction_of_isFunc hπf
  let P := prodPoset Q (souslinTreePoset S hS hT)
  let Z := ZFSet.prod (aleph1In N) S
  have hZ : Z ∈ N := prod_mem h1 hS
  let U := ZFSet.sep (fun ξ ↦ ∃ z ∈ Z, ZFSet.pair ξ z ∈ W) (aleph1In N)
  have hU : U ∈ N := sep_mem_of_definable ((Delta0Pred.bex_const TransitiveModel.trans hZ
    (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hW 1 0)).toDefinable
      |>.of_iff fun _ _ ↦ Iff.rfl) h1
  let R (ξ a : ZFSet.{u}) := ∃ η ∈ aleph1In N, ∃ s ∈ S, ∃ z ∈ Z, z = ZFSet.pair η s ∧
    ZFSet.pair ξ z ∈ W ∧ ∃ p ∈ Q.P, ZFSet.pair η p ∈ π ∧ a = ZFSet.pair p s
  have hR : Definable2 N R := ((PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6
    ((PureDelta0.isPair 2 1 0).and ((PureDelta0.pair_mem 3 0 8).and (PureDelta0.bex 9
      ((PureDelta0.pair_mem 3 0 11).and (PureDelta0.isPair 0 2 5)))))))).toDefinable2 (M := N)
        [aleph1In N, S, Z, W, Q.P, π] (by simp [h1, hS, hZ, hW, Q.P_mem, hπ])).of_iff
          fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hU P.P_mem hR fun ξ hξ ↦ by
    obtain ⟨hξ, z, hz, h⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨η, hη, s, hs, rfl⟩ := ZFSet.mem_prod.mp hz
    have hp := apply_mem_codomain hπf hη
    exact ⟨ZFSet.pair (apply π η) s, ZFSet.pair_mem_prod.mpr ⟨hp, hs⟩, η, hη, s, hs, _, hz, rfl, h,
      _, hp, pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hη), rfl⟩
  have hfi := isFunction_of_isFunc hff
  have hfa {ξ : ZFSet.{u}} (hξ : ξ ∈ U) : ZFSet.pair ξ (apply f ξ) ∈ f :=
    pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hξ)
  -- values with different indices are incompatible
  have hinc {ξ ξ' : ZFSet.{u}} (hξ : ξ ∈ U) (hξ' : ξ' ∈ U) (hne : ξ ≠ ξ') :
      ¬ P.Compat (apply f ξ) (apply f ξ') := by
    rintro ⟨w, hw, h2, h3⟩
    obtain ⟨η, hη, s, hs, _, -, rfl, hWη, p, hp, hηp, he⟩ := hfs ξ hξ
    obtain ⟨η', hη', s', hs', _, -, rfl, hWη', p', hp', hηp', he'⟩ := hfs ξ' hξ'
    obtain ⟨r, hr, t, ht, rfl⟩ := ZFSet.mem_prod.mp (show w ∈ ZFSet.prod Q.P S from hw)
    rw [he] at h2
    rw [he'] at h3
    obtain ⟨-, -, -, -, h4, h5⟩ := prodPoset_le_iff_mem.mp h2
    obtain ⟨-, -, -, -, h6, h7⟩ := prodPoset_le_iff_mem.mp h3
    obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
    refine hno ⟨ξ, (ZFSet.mem_sep.mp hξ).1, ξ', (ZFSet.mem_sep.mp hξ').1, hne, η, hη, η', hη',
      s, hs, s', hs', hWη, hWη', ⟨ρ, hρ, (hl ρ hρ η hη).mpr ?_, (hl ρ hρ η' hη').mpr ?_⟩,
        (tree_compat hs hs').mp ⟨t, ht, h5, h7⟩⟩
    · rwa [apply_eq_of_mem hπi hηp]
    · rwa [apply_eq_of_mem hπi hηp']
  have hA : ran f ∈ N := ran_mem hf
  have hUc : ¬ IsCountableIn N U := fun hc ↦ by
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hU ZFSet.sep_subset hc
    obtain ⟨ξ, hξ, hβξ, η, hη, s, hs, h⟩ := hu β hβ
    exact ZFSet.mem_asymm hβξ (hb ξ (ZFSet.mem_sep.mpr
      ⟨hξ, _, ZFSet.pair_mem_prod.mpr ⟨hη, hs⟩, h⟩))
  refine hUc (isCountableIn_of_hasInjectionIn hU hA ⟨f, hf, ⟨fun z hz ↦ ?_, hff.2⟩,
    fun ξ hξ ξ' hξ' a _ h h' ↦ ?_⟩ (hQ (ran f) hA ⟨fun a ha ↦ ?_, fun a ha a' ha' hne hcomp ↦ ?_⟩))
  · obtain ⟨x, hx, a, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
  · by_contra hne
    have haP : apply f ξ ∈ P.P := apply_mem_codomain hff hξ
    refine hinc hξ hξ' hne ⟨apply f ξ, haP, P.le_refl _ haP, ?_⟩
    rw [apply_eq_of_mem hfi h', apply_eq_of_mem hfi h]
    exact P.le_refl _ (apply_eq_of_mem hfi h ▸ haP)
  · obtain ⟨x, hx⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
  · obtain ⟨x, hx⟩ := mem_ran.mp ha
    obtain ⟨x', hx'⟩ := mem_ran.mp ha'
    have hxU := (ZFSet.pair_mem_prod.mp (hff.1 hx)).1
    have hxU' := (ZFSet.pair_mem_prod.mp (hff.1 hx')).1
    refine hinc hxU hxU' (fun he ↦ hne ?_) ?_
    · subst he
      exact hfi.2 _ _ _ hx hx'
    · rwa [apply_eq_of_mem hfi hx, apply_eq_of_mem hfi hx']

/-- The order on `ω₁` induced by a map onto a poset with countable traces and a ccc product with
the tree is admissible. -/
theorem admissible_of_poset {Q : ForcingPoset N}
    (hQ : HasCCC N (prodPoset Q (souslinTreePoset S hS hT))) (hQt : HasCountableTraces N Q)
    {π l : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    Admissible N S (aleph1In N) l := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hr (ξ) (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ ξ ∈ l :=
    (hl ξ hξ ξ hξ).mpr (Q.le_refl _ (apply_mem_codomain hπf hξ))
  refine ⟨⟨∅, h0, hr ∅ h0⟩, hr, fun ξ hξ e _ he ↦ ?_, fun ξ hξ η hη ζ hζ h h' ↦
    (hl ξ hξ ζ hζ).mpr (Q.le_trans ((hl ξ hξ η hη).mp h) ((hl η hη ζ hζ).mp h')),
      linked_of_prod_hasCCC hQ hπ hπf hπs hl, hQt.pullback hπ hπf hπs hl⟩
  subst he
  exact (hl ξ hξ ∅ h0).mpr (hπ0 ▸ Q.le_one _ (apply_mem_codomain hπf hξ))

/-- The full relation is admissible. -/
theorem admissible_full (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S) :
    Admissible N S (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) := by
  have h1 := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  let w := aleph1In N
  let Q : ForcingPoset N := {
    P := w
    le := ZFSet.prod w w
    one := ∅
    P_mem := h1
    le_mem := prod_mem h1 h1
    one_mem := empty_mem N
    one_mem_P := h0
    le_subset := fun _ h ↦ h
    le_refl := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h⟩
    le_trans := fun _ _ _ h h' ↦ ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h).1, (ZFSet.pair_mem_prod.mp h').2⟩
    le_one := fun _ h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h0⟩ }
  have hQ : IsSigmaCentredIn N Q := by
    refine ⟨{w}, singleton_mem h1, isCountableIn_singleton h1, fun C hC ↦ ?_, fun p hp ↦
      ⟨w, ZFSet.mem_singleton.mpr rfl, hp⟩⟩
    rw [ZFSet.mem_singleton.mp hC]
    exact ⟨fun _ h ↦ h, fun F _ hF _ ↦ ⟨∅, h0, fun p hp ↦ ZFSet.pair_mem_prod.mpr ⟨h0, hF hp⟩⟩⟩
  let e := ZFSet.pairSep (fun x y ↦ y = x) w w
  have he : e ∈ N := pairSep_mem ((PureDelta0.eq 1 0).toDefinablePred.of_iff
    fun _ _ ↦ Iff.rfl) h1 h1
  have hef : ZFSet.IsFunc w w e := by
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨ξ, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, ξ, hξ, rfl, rfl⟩,
      fun y hy ↦ ?_⟩⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨a, -, b, -, he, rfl⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
  have hea (ξ) (hξ : ξ ∈ w) : apply e ξ = ξ :=
    apply_eq_of_mem (isFunction_of_isFunc hef) (ZFSet.mem_pairSep.mpr ⟨ξ, hξ, ξ, hξ, rfl, rfl⟩)
  have hlink : Linked N S w (ZFSet.prod w w) :=
    linked_of_prod_hasCCC (Q := Q) (hS := hS) (hT := hT)
      (prod_hasCCC_of_sigmaCentred Q _ hQ (souslinTreePoset_hasCCC S hS hT)) he hef
        (fun ξ hξ ↦ ⟨ξ, hξ, hea ξ hξ⟩) fun ξ hξ η hη ↦ by rw [hea ξ hξ, hea η hη]; exact Iff.rfl
  exact ⟨⟨∅, h0, ZFSet.pair_mem_prod.mpr ⟨h0, h0⟩⟩, fun ξ hξ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
    fun ξ hξ e he _ ↦ ZFSet.pair_mem_prod.mpr ⟨hξ, he⟩, fun ξ hξ η _ ζ hζ _ _ ↦
      ZFSet.pair_mem_prod.mpr ⟨hξ, hζ⟩, hlink, countableTraces_full⟩

/-- Linked sets are described by a formula. -/
theorem pureFormula_linked : PureFormula.{u} (fun N ρ ↦ Linked N (ρ 2) (ρ 1) (ρ 0)) := by
  have htriple (i x p e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ZFSet.pair (ρ x) (ZFSet.pair (ρ p) (ρ e)) ∈ ρ i) :=
    (PureDelta0.bex_ran i ((PureDelta0.isPair (p + 1) (e + 1) 0).and
      (PureDelta0.pair_mem (x + 1) 0 (i + 1)))).of_iff fun ρ ↦
        ⟨fun ⟨q, _, he, h⟩ ↦ by
          simp only [envCons_zero, envCons_succ] at he h
          rwa [he] at h, fun h ↦ ⟨_, mem_ran.mpr ⟨_, h⟩, rfl, h⟩⟩
  have h := (PureDelta0.ball 2 (PureDelta0.bex 3 ((PureDelta0.mem 1 0).and (PureDelta0.bex 4
    (PureDelta0.bex 6 (htriple 4 2 1 0)))))).imp (PureDelta0.bex 2 (PureDelta0.bex 3
      ((PureDelta0.eq 1 0).not.and (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7
        (PureDelta0.bex 8 ((htriple 6 5 3 1).and ((htriple 6 4 2 0).and
          ((pureDelta0_meets 8 7 3 2).and (PureDelta0.bex 9 ((PureDelta0.subset 2 0).and
            (PureDelta0.subset 1 0)))))))))))))
  exact h.toPureFormula.all

end HechlerSouslin

end TopologyByExample.Forcing
