/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.NameReading
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Examples.NSVGammaNDefs
public import TopologyByExample.Forcing.Layer018
public import TopologyByExample.Forcing.Layer023
public import TopologyByExample.Forcing.Layer028

/-!
# Wide `ω₂` catalog and cofinal calendar bookkeeping

Native, zero-`Tools/` API built on `NameReading.lean` and `FormulaMeta`:

- `wideCatalog`, `wideCatalog_mem`, `size_countable_subsets`, `wideCatalog_size`.
- `wideDecoded`, `mem_wideDecoded`, `wide_catalog_read`, `wideCatalog_support_small`.
- `late_index`, `repetitions`, `WideCalendar`, `wide_calendar`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Boolean.Reading

open TransitiveModel FormulaMeta
open TreePoset (ctbl ctbl_mem mem_ctbl)

/-- All functions assigning to each element of `T` a countable subset of `pool`. -/
def wideCatalog (V : Set ZFSet.{u}) [TransitiveModel V] (pool T : ZFSet.{u}) : ZFSet.{u} :=
  funsIn V T (ctbl V pool)

/-- `wideCatalog` belongs to `V`. -/
theorem wideCatalog_mem {V : Set ZFSet.{u}} [TransitiveModel V] {pool T : ZFSet.{u}}
    (hpool : pool ∈ V) (hT : T ∈ V) : wideCatalog V pool T ∈ V :=
  funsIn_mem hT (ctbl_mem hpool)

/-- Under `CHIn V`, `ctbl V X` injects into `alephNatIn V (n + 1)` whenever `X` does. -/
theorem size_countable_subsets {V : Set ZFSet.{u}} [TransitiveModel V]
    (n : ℕ) (hCH : CHIn V) {X : ZFSet.{u}} (hX : X ∈ V)
    (hx : HasInjectionIn V X (alephNatIn V (n + 1))) :
    HasInjectionIn V (ctbl V X) (alephNatIn V (n + 1)) := by
  have hκ := alephNatIn_mem (M := V) (n + 1)
  have hw := omega_subset_alephNatIn (M := V) (n + 1)
  have hF := funsIn_mem omega_mem hX
  have hFκ := hasInjectionIn_trans hF (funsIn_mem omega_mem hκ) hκ
    (hasInjectionIn_funsIn_of_codomain omega_mem hX hκ hx)
    (hasInjectionIn_funsIn_omega_alephNat_of_ch hCH n)
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 1 = ran (ρ 0) := by uform_auto
  obtain ⟨R, hm, hf, hd, he⟩ := mkFuncIn_mem hF
    (fun _ h ↦ ran_mem (trans hF h)) (uniform_toDefinablePred hu V)
  have hr := ran_mem hm; have h0 := singleton_mem (empty_mem V)
  refine hasInjectionIn_trans (ctbl_mem hX) (union_mem h0 hr) hκ
    (hasInjectionIn_of_subset (ctbl_mem hX) fun A ha ↦ ?_)
    (hasInjectionIn_union_of_card hκ (isCardinalIn_alephNatIn (n + 1)) hw h0 hr
      (hasInjectionIn_of_subset h0 fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hw ZFSet.omega_zero)
      (hasInjectionIn_trans hr hF hκ
        (hd ▸ hasInjectionIn_ran_of_func (dom_mem hm) hm hf.isFunc_dom_ran) hFκ))
  obtain ⟨ham, hs, hc⟩ := (mem_ctbl hX).mp ha
  rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha'⟩
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨f, hf', hrf⟩ := exists_funsIn_ran_eq_of_isCountableIn ham hX hs hc ha'
  exact ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨f, by
    rw [← hrf, ← he f hf']; exact pair_apply_mem hf (by rw [hd]; exact hf')⟩))

/-- Under CH and `2^ℵ₁ = ℵ₂`, `wideCatalog` injects into `ℵ₂`. -/
theorem wideCatalog_size {V : Set ZFSet.{u}} [TransitiveModel V] {pool T : ZFSet.{u}}
    (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (hpool : pool ∈ V) (hpsize : HasInjectionIn V pool (aleph2In V))
    (hT : T ∈ V) (hTsize : HasInjectionIn V T (aleph1In V)) :
    HasInjectionIn V (wideCatalog V pool T) (aleph2In V) :=
  hasInjectionIn_trans (wideCatalog_mem hpool hT) (funsIn_mem hT aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain hT (ctbl_mem hpool) aleph2In_mem
      (size_countable_subsets 1 hCH hpool hpsize))
    (hasInjectionIn_trans (funsIn_mem hT aleph2In_mem) (funsIn_mem aleph1In_mem aleph2In_mem)
      aleph2In_mem (hasInjectionIn_funsIn_of_domain_inj hT aleph1In_mem aleph2In_mem
        (omega_subset_alephNatIn 2 ZFSet.omega_zero) hTsize)
      (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hp))

/-- Evaluate a `wideCatalog` code against a generic filter `G`. -/
abbrev wideDecoded (T a : ZFSet.{u}) (G : Set ZFSet.{u}) : ZFSet.{u} := readCoded T a G

/-- Membership in `wideDecoded`. -/
theorem mem_wideDecoded {T a : ZFSet.{u}} {G : Set ZFSet.{u}} {t : ZFSet.{u}} :
    t ∈ wideDecoded T a G ↔ t ∈ T ∧ ∃ p ∈ G, p ∈ apply a t := mem_readCoded

/-- Every `A ⊆ T` in a ccc generic extension is decoded from `wideCatalog M.carrier P.P T`. -/
theorem wide_catalog_read {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {T A : ZFSet.{u}} (hT : T ∈ M.carrier) (hA : A ∈ (M.extend P hG).carrier) (hs : A ⊆ T) :
    ∃ a ∈ wideCatalog M.carrier P.P T, A = wideDecoded T a G := by
  obtain ⟨a, ha, -, heq⟩ := exists_nice_subset_rel hc hG hT hA hs
  exact ⟨a, ha, heq⟩

/-- Every code in `wideCatalog V pool T` has an `ℵ₁`-sized support in `pool`. -/
theorem wideCatalog_support_small {V : Set ZFSet.{u}} [TransitiveModel V]
    {pool T a : ZFSet.{u}} (hpool : pool ∈ V) (hT : T ∈ V)
    (hTsize : HasInjectionIn V T (aleph1In V)) (ha : a ∈ wideCatalog V pool T) :
    HasInjectionIn V (ZFSet.sUnion (ran a)) (aleph1In V) := by
  obtain ⟨ham, hf⟩ := (mem_funsIn hT (ctbl_mem hpool)).mp ha
  have he : ∀ C ∈ ran a, C ∈ ctbl V pool := fun _ hC ↦
    (ZFSet.pair_mem_prod.mp (hf.1 (mem_ran.mp hC).choose_spec)).2
  exact hasInjectionIn_sUnion_of_aleph1 (ran_mem ham)
    (hasInjectionIn_trans (ran_mem ham) hT aleph1In_mem
      (hasInjectionIn_ran_of_func hT ham hf) hTsize)
    fun C hC ↦ hasInjectionIn_trans (trans (ctbl_mem hpool) (he C hC)) omega_mem aleph1In_mem
      ((mem_ctbl hpool).mp (he C hC)).2.2 (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- Every vertical slice of an injection `A × ω₂ ↪ ω₂` is unbounded in `ω₂`. -/
theorem late_index {V : Set ZFSet.{u}} [TransitiveModel V] {A e a i : ZFSet.{u}}
    (hA : A ∈ V) (he : e ∈ V)
    (hin : IsInjection (ZFSet.prod A (aleph2In V)) (aleph2In V) e)
    (ha : a ∈ A) (hi : i ∈ aleph2In V) :
    ∃ k ∈ aleph2In V, i ⊆ apply e (ZFSet.pair a k) := by
  by_contra! h
  have hi' := trans aleph2In_mem hi
  have hu : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 1 = apply (ρ 2) (ZFSet.pair (ρ 3) (ρ 0)) := by
    uform_auto
  obtain ⟨d, hd, hf, hu'⟩ := exists_selector_of_definable aleph2In_mem hi'
    ((((uniform_toDefinablePred hu V).reindex fun | 0 => 2 | 1 => 3 | 2 => 0 | _ => 1).spec
      he).spec (trans hA ha) |>.of_iff fun _ _ ↦ by
        simp only [Function.comp_def, envCons_zero, envCons_succ, eq_comm])
    fun k hk ↦ ⟨_, ((isOrdinal_aleph2In.mem (apply_mem_codomain hin.1
      (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩))).mem_or_subset
      (isOrdinal_aleph2In.mem hi)).resolve_right (h k hk), rfl⟩
  exact not_hasInjectionIn_aleph2In_aleph1In (M := V)
    (hasInjectionIn_trans aleph2In_mem hi' aleph1In_mem
      ⟨d, hd, isInjection_of_apply_inj hf fun k hk l hl heq ↦
        (ZFSet.pair_inj.mp (hin.apply_inj (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
          (ZFSet.pair_mem_prod.mpr ⟨ha, hl⟩) (by rw [hu' k hk, hu' l hl, heq]))).2⟩
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hi))

/-- A cofinal `ω₂`-timetable hitting every element of an `ℵ₂`-sized set `A`. -/
theorem repetitions {V : Set ZFSet.{u}} [TransitiveModel V] {A : ZFSet.{u}}
    (hA : A ∈ V) (hsize : HasInjectionIn V A (aleph2In V)) :
    ∃ b ∈ V, ∀ a ∈ A, ∀ i ∈ aleph2In V, ∃ j ∈ aleph2In V, i ⊆ j ∧ apply b j = a := by
  have h₂ := aleph2In_mem (M := V)
  obtain ⟨e, he, hin⟩ := hasInjectionIn_trans (prod_mem hA h₂) (prod_mem h₂ h₂) h₂
    (hasInjectionIn_prod_map hA h₂ h₂ h₂ hsize (hasInjectionIn_of_subset h₂ fun _ h ↦ h))
    (hasInjectionIn_card_prod_self h₂ (isCardinalIn_alephNatIn 2) (omega_subset_alephNatIn 2))
  have hu : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∃ k ∈ aleph2In V, apply (ρ 2) (ZFSet.pair (ρ 1) k) = ρ 0 := by uform_auto
  let R (j a : ZFSet.{u}) := ∃ k ∈ aleph2In V, apply e (ZFSet.pair a k) = j
  let b := ZFSet.pairSep R (aleph2In V) A
  have hb : IsFunction b :=
    ⟨fun _ hz ↦ by obtain ⟨j, _, a, _, rfl, -⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨j, a, rfl⟩,
     fun _ _ _ ha hc ↦ by
      obtain ⟨_, -, _, ha, he1, k, hk, h₁⟩ := ZFSet.mem_pairSep.mp ha
      obtain ⟨_, -, _, hc, he2, l, hl, h₂⟩ := ZFSet.mem_pairSep.mp hc
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      exact (ZFSet.pair_inj.mp (hin.apply_inj (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
        (ZFSet.pair_mem_prod.mpr ⟨hc, hl⟩) (h₁.trans h₂.symm))).1⟩
  refine ⟨b, pairSep_mem
    (((uniform_toDefinablePred hu V).reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec he |>.of_iff
      fun _ _ ↦ by simp only [Function.comp_def, envCons_zero, envCons_succ, R]) h₂ hA,
    fun a ha i hi ↦ ?_⟩
  obtain ⟨k, hk, hij⟩ := late_index hA he hin ha hi
  have hj := apply_mem_codomain hin.1 (ZFSet.pair_mem_prod.mpr ⟨ha, hk⟩)
  exact ⟨_, hj, hij, apply_eq_of_mem hb (ZFSet.mem_pairSep.mpr ⟨_, hj, a, ha, rfl, k, hk, rfl⟩)⟩

/-- A cofinal timetable of length `ω₂` hitting every code in `wideCatalog V pool T`. -/
structure WideCalendar (V : Set ZFSet.{u}) [TransitiveModel V] (pool T b : ZFSet.{u}) : Prop where
  /-- The domain belongs to `V`. -/
  domain_mem : T ∈ V
  /-- The domain injects into `ℵ₁`. -/
  domain_small : HasInjectionIn V T (aleph1In V)
  /-- The timetable function belongs to `V`. -/
  book_mem : b ∈ V
  /-- Every code in `wideCatalog V pool T` recurs cofinally below `ω₂`. -/
  hits : ∀ a ∈ wideCatalog V pool T, ∀ i ∈ aleph2In V,
    ∃ j ∈ aleph2In V, i ⊆ j ∧ apply b j = a

/-- Existence of a cofinal `WideCalendar` under CH and `2^ℵ₁ = ℵ₂`. -/
theorem wide_calendar {V : Set ZFSet.{u}} [TransitiveModel V] {pool T : ZFSet.{u}}
    (hCH : CHIn V)
    (hp : HasInjectionIn V (powersetIn V (aleph1In V)) (aleph2In V))
    (hpool : pool ∈ V) (hpsize : HasInjectionIn V pool (aleph2In V))
    (hT : T ∈ V) (hTsize : HasInjectionIn V T (aleph1In V)) :
    ∃ b, WideCalendar V pool T b :=
  let ⟨b, hb, hh⟩ := repetitions (wideCatalog_mem hpool hT)
    (wideCatalog_size hCH hp hpool hpsize hT hTsize)
  ⟨b, hT, hTsize, hb, hh⟩

end TopologyByExample.Forcing.Boolean.Reading
