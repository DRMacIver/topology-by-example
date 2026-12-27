/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Regular
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Cardinals.CountableUnions
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Closure ordinals below a regular cardinal

Let `κ` be a regular cardinal of a model. A definable relation which gives each member of a small
set a value below `κ` has a common bound below `κ`. Let `P` be a definable relation on `κ` which is
unbounded and increasing in its second argument. For each regular `μ < κ` there is a limit `α < κ`
of cofinality `μ` such that each `β < α` lies below some `γ < α` with `P γ α`.

* `MillerReflect.exists_regular_closure`: the statement for `μ`;
* `MillerReflect.exists_closure`: the case `μ = ω₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerReflect

open TransitiveModel

/-! ### Uniform bounds for definable relations and closure ordinals -/

section

variable {N : Set ZFSet.{u}} [TransitiveModel N] {κ μ A : ZFSet.{u}}

/-- Countable subsets of the ordinal in the model admit strict bounds below it. -/
@[expose] def CountablyBounded (N : Set ZFSet.{u}) (κ : ZFSet.{u}) : Prop :=
  ∀ S ∈ N, S ⊆ κ → IsCountableIn N S → ∃ β ∈ κ, S ⊆ β

/-- Bound the witnesses of a definable relation with a small domain
uniformly below a regular cardinal. -/
theorem regular_bound (hk : κ ∈ N) (hr : IsRegularCardinalIn N κ) (hm : μ ∈ κ)
    (ha : A ∈ N) (hs : HasInjectionIn N A μ)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 N P)
    (h : ∀ x ∈ A, ∃ y ∈ κ, P x y) :
    ∃ β ∈ κ, ∀ x ∈ A, ∃ y ∈ β, P x y := by
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨x, hx⟩
  · exact ⟨_, hm, fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
  have hmN := trans hk hm
  obtain ⟨e, he, heh, hes⟩ := hasSurjectionIn_of_hasInjectionIn ha hmN hx hs
  let Q (i y) := ∃ a ∈ A, ZFSet.pair i a ∈ e ∧ P a y
  have hq : Definable2 N Q :=
    DefinablePred.bex_const trans ha
      ((Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable.and
      (hd.reindex (fun | 0 => 0 | _ => 2)))
  have hh (i) (hi : i ∈ μ) : ∃ y ∈ κ, Q i y := by
    have hi' := apply_mem_codomain heh hi
    obtain ⟨y, hy, hh⟩ := h _ hi'
    exact ⟨y, hy, _, hi', pair_apply_mem (isFunction_of_isFunc heh)
      ((dom_eq_of_isFunc heh).symm ▸ hi), hh⟩
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable hmN hk hq hh
  obtain ⟨β, hb, hbound⟩ := hr.2.2 μ hm f hf hff
  refine ⟨β, hb, fun a ha ↦ ?_⟩
  obtain ⟨i, hi, hei⟩ := hes a ha
  obtain ⟨a', -, hei', hp⟩ := hsel i hi
  exact ⟨_, hbound i hi, (isFunction_of_isFunc heh).2 i a' a hei' hei ▸ hp⟩

end

/-! ### Closure stages of prescribed regular cofinality

Let `κ` be a regular cardinal of a model, and let `P` be a definable relation on `κ` which is
unbounded and increasing in its second argument. For each regular `μ < κ` there is a limit
`α < κ` of cofinality `μ` such that each `β < α` lies below some `γ < α` with `P γ α`.

* `MillerReflect.exists_regular_closure`: the statement for `μ`;
* `MillerReflect.exists_closure`: the case `μ = ω₁`. -/

section

variable {N : Set ZFSet.{u}} [TransitiveModel N] {κ μ θ A : ZFSet.{u}}

/-- For cofinality above ω one can bound definable witnesses on any
internally countable domain. -/
theorem CountablyBounded.bound (hc : CountablyBounded N κ) (hk : κ ∈ N)
    (ha : A ∈ N) (hs : IsCountableIn N A)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 N P)
    (h : ∀ x ∈ A, ∃ y ∈ κ, P x y) :
    ∃ β ∈ κ, ∀ x ∈ A, ∃ y ∈ β, P x y := by
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable ha hk hd h
  have hr : HasInjectionIn N (ran f) A := by
    have ht := (isFunction_of_isFunc hff).isFunc_dom_ran
    rw [dom_eq_of_isFunc hff] at ht
    refine hasInjectionIn_of_hasSurjectionIn (ran_mem hf) ha ⟨f, hf, ht, fun y hy ↦ ?_⟩
    obtain ⟨x, he⟩ := mem_ran.mp hy
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hff.1 he)).1, he⟩
  have hsub : ran f ⊆ κ := fun y hy ↦ by
    obtain ⟨x, he⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hff.1 he)).2
  obtain ⟨β, hb, hβ⟩ := hc _ (ran_mem hf) hsub
    (hasInjectionIn_trans (ran_mem hf) ha omega_mem hr hs)
  exact ⟨β, hb, fun x hx ↦ ⟨_, hβ (mem_ran.mpr ⟨x, pair_apply_mem (isFunction_of_isFunc hff)
    ((dom_eq_of_isFunc hff).symm ▸ hx)⟩), hsel x hx⟩⟩

/-- An ordinal whose countable subsets are bounded is a limit ordinal. -/
theorem isLimitOrdinal_of_countablyBounded {N : Set ZFSet.{u}} [TransitiveModel N] {α : ZFSet.{u}}
    (ho : α.IsOrdinal) (hα : α ∈ N) (h : CountablyBounded N α) : IsLimitOrdinal α := by
  refine ⟨ho, ?_, fun β hβ ↦ ?_⟩
  · rintro rfl
    obtain ⟨β, hβ, -⟩ := h ∅ (empty_mem N) (ZFSet.empty_subset _)
      (hasInjectionIn_of_subset (empty_mem N) (ZFSet.empty_subset _))
    exact ZFSet.notMem_empty _ hβ
  · have hβN := trans hα hβ
    obtain ⟨γ, hγ, hs⟩ := h {β} (singleton_mem hβN)
      (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hβ) (isCountableIn_singleton hβN)
    have hβγ := hs (ZFSet.mem_singleton.mpr rfl)
    refine (ZFSet.isOrdinal_succ (ho.mem hβ)).mem_of_subset_of_mem ho (fun x hx ↦ ?_) hγ
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hβγ, (ho.mem hγ).isTransitive _ hβγ hx]

/-- A regular cardinal greater than ω has no countable cofinal subset. -/
theorem countablyBounded_of_regular (hk : κ ∈ N) (hr : IsRegularCardinalIn N κ)
    (hw : ZFSet.omega.{u} ∈ κ) : CountablyBounded N κ := by
  intro A ha hsub hc
  obtain ⟨β, hb, hβ⟩ := regular_bound hk hr hw ha hc
    (P := fun x y ↦ x = y) (PureDelta0.eq 0 1).toDefinablePred
    (fun x hx ↦ ⟨x, hsub hx, rfl⟩)
  refine ⟨β, hb, fun x hx ↦ ?_⟩
  obtain ⟨_, hh, rfl⟩ := hβ x hx
  exact hh

private def Step (κ : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) (ξ r y : ZFSet.{u}) :=
  ∀ j ∈ ξ, ∀ x ∈ κ, ZFSet.pair j x ∈ r → x ∈ y ∧ P x y

private theorem step_def (hk : κ ∈ N) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 N P) : Definable3 N (Step κ P) :=
  DefinablePred.ball trans 0 (DefinablePred.ball_const trans hk
    ((PureDelta0.pair_mem 1 0 3).toDefinablePred.imp
      ((PureDelta0.mem 0 4).toDefinablePred.and (hd.reindex (fun | 0 => 0 | _ => 4)))))

private theorem build (hk : κ ∈ N) (hr : IsRegularCardinalIn N κ)
    (ha : μ ∈ N) (hol : IsLimitOrdinal μ) (hμ : μ ∈ κ)
    {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 N P) (h : ∀ x ∈ κ, ∃ y ∈ κ, x ∈ y ∧ P x y)
    (hm : ∀ x ∈ κ, ∀ y ∈ κ, ∀ z ∈ κ, y ∈ z → P x y → P x z) :
    ∃ f ∈ N, ZFSet.IsFunc μ κ f ∧
      ∀ i ∈ μ, ∀ j ∈ i, apply f j ∈ apply f i ∧ P (apply f j) (apply f i) := by
  have hex (ξ) (hξ : ξ ∈ μ) (r) (hrm : r ∈ N)
      (hf : ZFSet.IsFunc ξ κ r) : ∃ y ∈ κ, Step κ P ξ r y := by
    let R (j y : ZFSet.{u}) := ∀ x ∈ κ, ZFSet.pair j x ∈ r → x ∈ y ∧ P x y
    have hR : Definable2 N R := DefinablePred.ball_const trans hk
      ((Delta0Pred.pair_mem_const trans nonempty hrm 1 0).toDefinable.imp
        ((PureDelta0.mem 0 2).toDefinablePred.and (hd.reindex (fun | 0 => 0 | _ => 2))))
    have hh (j) (hj : j ∈ ξ) : ∃ y ∈ κ, R j y := by
      obtain ⟨y, hy, hh⟩ := h _ (apply_mem_codomain hf hj)
      exact ⟨y, hy, fun x _ hmem ↦ apply_eq_of_mem (isFunction_of_isFunc hf) hmem ▸ hh⟩
    obtain ⟨y, hy, hbound⟩ := regular_bound hk hr (hr.1.1.isTransitive _ hμ hξ)
      (trans ha hξ) (hasInjectionIn_refl (trans ha hξ)) hR hh
    refine ⟨y, hy, fun j hj x hx he ↦ ?_⟩
    obtain ⟨v, hv, hR'⟩ := hbound j hj
    obtain ⟨hxv, hp⟩ := hR' x hx he
    exact ⟨(hr.1.1.mem hy).isTransitive _ hv hxv, hm x hx v
      (hr.1.1.isTransitive _ hy hv) y hy hv hp⟩
  obtain ⟨f, hf, hh⟩ := exists_ord_seq_of_step ha hol.1 hk hμ (step_def hk hd)
    (fun ξ hξ r hr hf _ ↦ hex ξ hξ r hr hf)
  obtain ⟨hfN, hff⟩ := (mem_funsIn ha hk).mp hf
  refine ⟨f, hfN, hff, fun i hi j hj ↦ ?_⟩
  have hj' := hol.1.isTransitive _ hi hj
  exact hh i hi j hj _ (apply_mem_codomain hff hj') (mem_restrict.mpr
    ⟨pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hj'),
      j, hj, _, rfl⟩)

/-- Close an increasing family of tests below a regular cardinal at
a limit stage with no cofinal subset of size at most `θ`. -/
theorem exists_regular_closure (hrμ : IsRegularCardinalIn N μ) (hθ : θ ∈ μ)
    (hk : κ ∈ N) (hr : IsRegularCardinalIn N κ)
    (ha : μ ∈ N) (hol : IsLimitOrdinal μ) (hμ : μ ∈ κ)
    {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 N P) (h : ∀ x ∈ κ, ∃ y ∈ κ, x ∈ y ∧ P x y)
    (hm : ∀ x ∈ κ, ∀ y ∈ κ, ∀ z ∈ κ, y ∈ z → P x y → P x z) :
    ∃ α ∈ κ, IsLimitOrdinal α ∧
      (∀ S ∈ N, HasInjectionIn N S θ → S ⊆ α → ∃ δ ∈ α, S ⊆ δ) ∧
      ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α := by
  obtain ⟨f, hf, hff, hpair⟩ := build hk hr ha hol hμ hd h hm
  let α := ZFSet.sUnion (ran f)
  have hfun := isFunction_of_isFunc hff
  have hmem (y) (hy : y ∈ ran f) : ∃ i ∈ μ, apply f i = y := by
    obtain ⟨i, hi⟩ := mem_ran.mp hy
    exact ⟨i, (ZFSet.pair_mem_prod.mp (hff.1 hi)).1, apply_eq_of_mem hfun hi⟩
  have hα : ZFSet.IsOrdinal α := isOrdinal_sUnion fun y hy ↦ by
    obtain ⟨i, hi, rfl⟩ := hmem y hy
    exact hr.1.1.mem (apply_mem_codomain hff hi)
  have hακ : α ∈ κ := by
    obtain ⟨δ, hδ, hbound⟩ := hr.2.2 _ hμ f hf hff
    have ha : α ⊆ δ := fun z hz ↦ by
      obtain ⟨y, hy, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨i, hi, rfl⟩ := hmem y hy
      exact (hr.1.1.mem hδ).isTransitive _ (hbound i hi) hz
    rcases ZFSet.IsOrdinal.mem_trichotomous hα (hr.1.1.mem hδ) with hl | he | hg
    · exact hr.1.1.isTransitive _ hδ hl
    · exact he.symm ▸ hδ
    · exact (ZFSet.mem_irrefl δ (ha hg)).elim
  have hsucc (i) (hi : i ∈ μ) := hol.2.2 i hi
  have hfa (i) (hi : i ∈ μ) : apply f i ∈ α :=
    ZFSet.mem_sUnion.mpr ⟨apply f (insert i i),
      mem_ran.mpr ⟨_, pair_apply_mem hfun ((dom_eq_of_isFunc hff).symm ▸ hsucc i hi)⟩,
      (hpair _ (hsucc i hi) i (ZFSet.mem_insert _ _)).1⟩
  refine ⟨α, hακ, ⟨hα, ?_, ?_⟩, ?_, fun β hβ ↦ ?_⟩
  · intro he
    exact ZFSet.notMem_empty _ (he ▸ hfa _ hθ)
  · intro β hβ
    obtain ⟨y, hy, hβy⟩ := ZFSet.mem_sUnion.mp hβ
    obtain ⟨i, hi, rfl⟩ := hmem y hy
    have hγ := hα.mem (hfa i hi)
    have hs : insert β β ⊆ apply f i := by
      intro z hz
      exact (ZFSet.mem_insert_iff.mp hz).elim (fun e ↦ e.symm ▸ hβy)
        (fun hz ↦ hγ.isTransitive _ hβy hz)
    rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hα.mem hβ)) hγ with hl | he | hg
    · exact hα.isTransitive _ (hfa i hi) hl
    · exact he.symm ▸ hfa i hi
    · exact (ZFSet.mem_irrefl _ (hs hg)).elim
  · intro S hs hc hsub
    let R z i := ∃ y ∈ κ, ZFSet.pair i y ∈ f ∧ z ∈ y
    have hR : Definable2 N R :=
      DefinablePred.bex_const trans hk
        ((Delta0Pred.pair_mem_const trans nonempty hf 2 0).toDefinable.and
          (PureDelta0.mem 1 0).toDefinablePred)
    have hh (z) (hz : z ∈ S) : ∃ i ∈ μ, R z i := by
      obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp (hsub hz)
      obtain ⟨i, hi⟩ := mem_ran.mp hy
      exact ⟨i, (ZFSet.pair_mem_prod.mp (hff.1 hi)).1, _,
        (ZFSet.pair_mem_prod.mp (hff.1 hi)).2, hi, hzy⟩
    obtain ⟨δ, hδ, hbound⟩ := regular_bound ha hrμ hθ hs hc hR hh
    refine ⟨_, hfa δ hδ, fun z hz ↦ ?_⟩
    obtain ⟨i, hi, y, -, he, hz⟩ := hbound z hz
    rw [← apply_eq_of_mem hfun he] at hz
    exact (hr.1.1.mem (apply_mem_codomain hff hδ)).isTransitive _ (hpair δ hδ i hi).1 hz
  · obtain ⟨y, hy, hβy⟩ := ZFSet.mem_sUnion.mp hβ
    obtain ⟨i, hi, rfl⟩ := hmem y hy
    exact ⟨_, hfa i hi, hβy, hm _ (apply_mem_codomain hff hi) _
      (apply_mem_codomain hff (hsucc i hi)) α hακ (hfa _ (hsucc i hi))
      (hpair _ (hsucc i hi) i (ZFSet.mem_insert _ _)).2⟩

/-- Close an increasing family of tests below a regular cardinal at
a stage of uncountable cofinality. -/
theorem exists_closure (hk : κ ∈ N) (hr : IsRegularCardinalIn N κ)
    (hμ : aleph1In N ∈ κ) {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 N P) (h : ∀ x ∈ κ, ∃ y ∈ κ, x ∈ y ∧ P x y)
    (hm : ∀ x ∈ κ, ∀ y ∈ κ, ∀ z ∈ κ, y ∈ z → P x y → P x z) :
    ∃ α ∈ κ, CountablyBounded N α ∧ ∀ β ∈ α, ∃ γ ∈ α, β ∈ γ ∧ P γ α := by
  obtain ⟨α, hα, -, hc, hs⟩ := exists_regular_closure isRegularCardinalIn_aleph1In
    omega_mem_aleph1In hk hr aleph1In_mem isLimitOrdinal_aleph1In hμ hd h hm
  exact ⟨α, hα, fun S hS hsub hS' ↦ hc S hS hS' hsub, hs⟩

end

end TopologyByExample.Forcing.MillerReflect
