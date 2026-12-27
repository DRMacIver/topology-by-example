/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.RandomSplitting.Table
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# The tables of the iteration

There are two tables. The first is the order of the finite partial functions from `ω₁` to `2`. The
second is the almost disjoint coding: a condition consists of a finite set `a` of natural numbers
and of a finite set `E` of countable ordinals, and in a stronger condition no new number belongs to
a member of the almost disjoint family with index in `E`. In both cases the label of a condition is
the union of the members of the almost disjoint family with indices in the condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel CccPrecaliber

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x i B s P C o ξ η β n p q : ZFSet.{u}}

/-! ### Tables from partial orders of size `ℵ₁` -/

/-- The relation on `ω₁` which is given by a relation on the coded conditions. -/
noncomputable def codeRel (O s : ZFSet.{u}) (Le : ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ η ↦ Le (apply s ξ) (apply s η)) O O

/-- The supports of the coded conditions. -/
noncomputable def codeSupp (O s : ZFSet.{u}) (Su : ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ β ↦ Su (apply s ξ) β) O O

/-- A partial order with supports, colours and labels in which finite sets of conditions of one
colour with suitable labels have common extensions gives a table. -/
theorem exists_isOrderTable {Le Su Lb Co : ZFSet.{u} → ZFSet.{u} → Prop} (hP : P ∈ V) (hs : s ∈ V)
    (hsf : ZFSet.IsFunc (aleph1In V) P s) (hss : ∀ p ∈ P, ∃ ξ ∈ aleph1In V, ZFSet.pair ξ p ∈ s)
    (h0 : ZFSet.pair ∅ o ∈ s) (hLe : Definable2 V Le) (hSu : Definable2 V Su)
    (hLb : Definable2 V Lb) (hCo : Definable2 V Co) (hrefl : ∀ p ∈ P, Le p p)
    (htop : ∀ p ∈ P, Le p o) (htrans : ∀ p ∈ P, ∀ q ∈ P, ∀ r ∈ P, Le p q → Le q r → Le p r)
    (hzero : ∀ β, ¬ Su o β) (hC : C ∈ V) (hCc : IsCountableIn V C)
    (hcol : ∀ p ∈ P, ∃ k ∈ C, Co p k)
    (hjoint : ∀ p ∈ P, ∀ q ∈ P, Le p q → ∀ k ∈ C, Co q k →
      ∃ Q ∈ finSubsetsIn V ZFSet.omega, (∀ m ∈ Q, ¬ Lb q m) ∧ ∀ A : Set ZFSet.{u}, A.Finite →
        (∀ r ∈ A, r ∈ P ∧ Co r k ∧ ∀ m ∈ Q, ¬ Lb r m) → ∃ t ∈ P, Le t p ∧ (∀ r ∈ A, Le t r) ∧
          ∀ β, Su t β → Su p β ∨ ∃ r ∈ A, Su r β) :
    ∃ c z, IsOrderTable V (codeRel (aleph1In V) s Le) (codeSupp (aleph1In V) s Su) c z ∧
      ∃ j, IsInjection C ZFSet.omega j ∧ ∀ ξ ∈ aleph1In V, ∀ n, ZFSet.pair ξ n ∈ c →
        ∃ k ∈ C, ZFSet.pair k n ∈ j ∧ Co (apply s ξ) k := by
  have hO := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have hPw := powersetIn_mem hw
  have hsF := isFunction_of_isFunc hsf
  have hsp {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ (apply s ξ) ∈ s :=
    pair_apply_mem_of_isFunc hsf hξ
  have hsm {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : apply s ξ ∈ P := apply_mem_codomain hsf hξ
  have hse {ξ p : ZFSet.{u}} (h : ZFSet.pair ξ p ∈ s) : apply s ξ = p := apply_eq_of_mem hsF h
  have hz : (∅ : ZFSet.{u}) ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  have hdef {Q : ZFSet.{u} → ZFSet.{u} → Prop} (ξ : ZFSet.{u}) (hξ : ξ ∈ aleph1In V)
      (a : ZFSet.{u}) : Q (apply s ξ) a ↔ ∃ p ∈ P, ZFSet.pair ξ p ∈ s ∧ Q p a :=
    ⟨fun h ↦ ⟨_, hsm hξ, hsp hξ, h⟩, fun ⟨p, _, h1, h2⟩ ↦ hse h1 ▸ h2⟩
  obtain ⟨j, hj, hji⟩ := hCc
  obtain ⟨c, hc, hcf, hcs⟩ := exists_selector_of_definable (M := V) hO hw (P := fun ξ n ↦
    ∃ p ∈ P, ZFSet.pair ξ p ∈ s ∧ ∃ k ∈ C, ZFSet.pair k n ∈ j ∧ Co p k) (by tvdef [hCo])
      fun ξ hξ ↦ by
        obtain ⟨k, hk, h1⟩ := hcol _ (hsm hξ)
        exact ⟨_, apply_mem_codomain hji.1 hk, _, hsm hξ, hsp hξ, k, hk,
          pair_apply_mem_of_isFunc hji.1 hk, h1⟩
  obtain ⟨z, hz', hzf, hzs⟩ := exists_selector_of_definable (M := V) hO hPw (P := fun ξ v ↦
    ∃ p ∈ P, ZFSet.pair ξ p ∈ s ∧ ∀ m ∈ ZFSet.omega.{u}, m ∈ v ↔ Lb p m) (by tvdef [hLb])
      fun ξ hξ ↦ by
        have hpN := trans hP (hsm hξ)
        have hsp' := hsp hξ
        refine ⟨ZFSet.sep (fun m ↦ Lb (apply s ξ) m) ZFSet.omega, (mem_powersetIn hw).mpr
          ⟨sep_mem_of_definable ?_ hw, ZFSet.sep_subset⟩, _, hsm hξ, hsp', fun m hm ↦
            ZFSet.mem_sep.trans (and_iff_right hm)⟩
        generalize apply s ξ = p at *
        tvdef [hLb]
  have hcF := isFunction_of_isFunc hcf
  have hzF := isFunction_of_isFunc hzf
  have hcm {ξ n : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) (h : ZFSet.pair ξ n ∈ c) :
      ∃ k ∈ C, ZFSet.pair k n ∈ j ∧ Co (apply s ξ) k := by
    obtain ⟨p, -, h1, h2⟩ := hcs ξ hξ
    rw [apply_eq_of_mem hcF h] at h2
    exact hse h1 ▸ h2
  have hzm {ξ v : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) (h : ZFSet.pair ξ v ∈ z)
      {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) : m ∈ v ↔ Lb (apply s ξ) m := by
    obtain ⟨p, -, h1, h2⟩ := hzs ξ hξ
    rw [apply_eq_of_mem hzF h] at h2
    exact hse h1 ▸ h2 m hm
  have hL {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) (hη : η ∈ aleph1In V) :
      ZFSet.pair ξ η ∈ codeRel (aleph1In V) s Le ↔ Le (apply s ξ) (apply s η) :=
    pair_mem_pairSep.trans (by simp only [hξ, hη, true_and])
  have hD {ξ β : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) :
      ZFSet.pair ξ β ∈ codeSupp (aleph1In V) s Su ↔ β ∈ aleph1In V ∧ Su (apply s ξ) β :=
    pair_mem_pairSep.trans (by simp only [hξ, true_and])
  refine ⟨c, z, {
    L_mem := ?_
    D_mem := ?_
    c_mem := hc
    z_mem := hz'
    refl := fun ξ hξ ↦ (hL hξ hξ).mpr (hrefl _ (hsm hξ))
    top := fun ξ hξ ↦ (hL hξ hz).mpr (hse h0 ▸ htop _ (hsm hξ))
    trans := fun ξ hξ η hη ζ hζ h1 h2 ↦ (hL hξ hζ).mpr (htrans _ (hsm hξ) _ (hsm hη) _ (hsm hζ)
      ((hL hξ hη).mp h1) ((hL hη hζ).mp h2))
    zero := fun β h ↦ hzero β (hse h0 ▸ ((hD hz).mp h).2)
    colour := hcf
    label := hzf
    joint := fun ζ hζ η hη hle n hn v hv ↦ ?_ }, j, hji, fun ξ hξ n h ↦ hcm hξ h⟩
  · have : codeRel (aleph1In V) s Le = ZFSet.pairSep (fun ξ η ↦ ∃ p ∈ P, ZFSet.pair ξ p ∈ s ∧
        ∃ q ∈ P, ZFSet.pair η q ∈ s ∧ Le p q) (aleph1In V) (aleph1In V) := by
      ext y
      rw [codeRel, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
      refine exists_congr fun ξ ↦ and_congr_right fun hξ ↦ exists_congr fun η ↦ and_congr_right
        fun hη ↦ and_congr_right fun _ ↦ ?_
      exact ⟨fun h ↦ ⟨_, hsm hξ, hsp hξ, _, hsm hη, hsp hη, h⟩, fun ⟨p, _, h1, q, _, h2, h3⟩ ↦
        hse h1 ▸ hse h2 ▸ h3⟩
    rw [this]
    exact pairSep_mem (by tvdef [hLe]) hO hO
  · have : codeSupp (aleph1In V) s Su = ZFSet.pairSep (fun ξ β ↦ ∃ p ∈ P, ZFSet.pair ξ p ∈ s ∧
        Su p β) (aleph1In V) (aleph1In V) := by
      ext y
      rw [codeSupp, ZFSet.mem_pairSep, ZFSet.mem_pairSep]
      exact exists_congr fun ξ ↦ and_congr_right fun hξ ↦ exists_congr fun β ↦ and_congr_right
        fun _ ↦ and_congr_right fun _ ↦ hdef ξ hξ β
    rw [this]
    exact pairSep_mem (by tvdef [hSu]) hO hO
  · obtain ⟨k, hk, hkn, hck⟩ := hcm hη hn
    obtain ⟨Q, hQ, h1, h2⟩ := hjoint _ (hsm hζ) _ (hsm hη) ((hL hζ hη).mp hle) k hk hck
    have hQw {m : ZFSet.{u}} (hm : m ∈ Q) : m ∈ ZFSet.omega.{u} :=
      subset_of_mem_finSubsetsIn hw hQ hm
    refine ⟨Q, hQ, fun m hm h ↦ h1 m hm ((hzm hη hv (hQw hm)).mp h), fun A hA hAs ↦ ?_⟩
    obtain ⟨t, ht, h3, h4, h5⟩ := h2 (apply s '' A) (hA.image _) (by
      rintro _ ⟨ξ, hξ, rfl⟩
      obtain ⟨h3, h4, v', h5, h6⟩ := hAs ξ hξ
      obtain ⟨k', hk', hkn', hck'⟩ := hcm h3 h4
      obtain rfl := hji.2 k hk k' hk' n (ZFSet.pair_mem_prod.mp (hji.1.1 hkn)).2 hkn hkn'
      exact ⟨hsm h3, hck', fun m hm h ↦ h6 m hm ((hzm h3 h5 (hQw hm)).mpr h)⟩)
    obtain ⟨σ, hσ, h6⟩ := hss t ht
    obtain rfl := hse h6
    refine ⟨σ, hσ, (hL hσ hζ).mpr h3, fun ξ hξ ↦ (hL hσ (hAs ξ hξ).1).mpr (h4 _ ⟨ξ, hξ, rfl⟩),
      fun β hβ ↦ ?_⟩
    obtain ⟨hβO, h7⟩ := (hD hσ).mp hβ
    rcases h5 β h7 with h8 | ⟨_, ⟨ξ, hξ, rfl⟩, h8⟩
    · exact .inl ((hD hζ).mpr ⟨hβO, h8⟩)
    · exact .inr ⟨ξ, hξ, (hD (hAs ξ hξ).1).mpr ⟨hβO, h8⟩⟩

/-! ### Finite partial functions -/

/-- The label of a finite partial function. -/
def CohenLabel (V : Set ZFSet.{u}) [TransitiveModel V] (B p m : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ aleph1In V, (ZFSet.pair ξ ∅ ∈ p ∨ ZFSet.pair ξ {∅} ∈ p) ∧ ZFSet.pair ξ m ∈ B

/-- A member of the almost disjoint family has a number which is in no member of a finite set of
other members. -/
theorem exists_new_number (h : Avoid.Codes V x i B) (hξ : ξ ∈ aleph1In V) {Z : Set ZFSet.{u}}
    (hZ : Z.Finite) (hZO : ∀ η ∈ Z, η ∈ aleph1In V ∧ η ≠ ξ) {m : ZFSet.{u}}
    (hm : m ∈ ZFSet.omega.{u}) :
    ∃ k ∈ ZFSet.omega.{u}, m ∈ k ∧ ZFSet.pair ξ k ∈ B ∧ ∀ η ∈ Z, ZFSet.pair η k ∉ B := by
  by_contra hno
  push Not at hno
  suffices ∀ Z : Set ZFSet.{u}, Z.Finite → (∀ η ∈ Z, η ∈ aleph1In V ∧ η ≠ ξ) →
      ¬ Hechler.Often fun k ↦ ZFSet.pair ξ k ∈ B ∧ ∃ η ∈ Z, ZFSet.pair η k ∈ B by
    refine this _ hZ hZO fun l hl ↦ ?_
    obtain ⟨k, hk, hlk, h1⟩ := h.often hξ _ (Hechler.omega_union hm hl)
    have hmk := Hechler.mem_of_subset_of_mem hm hk (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hlk
    exact ⟨k, hk, Hechler.mem_of_subset_of_mem hl hk (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hlk,
      h1, hno k hk hmk h1⟩
  intro Z hZ
  induction Z, hZ using Set.Finite.induction_on with
  | empty =>
    intro _ ho
    obtain ⟨k, _, _, _, η, hη, _⟩ := ho _ ZFSet.omega_zero
    exact hη
  | @insert η Z _ _ ih =>
    intro hZp ho
    have : Hechler.Often fun k ↦ (ZFSet.pair ξ k ∈ B ∧ ZFSet.pair η k ∈ B) ∨
        (ZFSet.pair ξ k ∈ B ∧ ∃ η ∈ Z, ZFSet.pair η k ∈ B) := ho.mono fun k _ ⟨h1, ζ, h2, h3⟩ ↦ by
      rcases h2 with rfl | h2
      exacts [.inl ⟨h1, h3⟩, .inr ⟨h1, ζ, h2, h3⟩]
    rcases Avoid.often_or this with h1 | h1
    · exact h.almost_disjoint hξ (hZp η (.inl rfl)).1 (hZp η (.inl rfl)).2.symm h1
    · exact ih (fun ζ hζ ↦ hZp ζ (.inr hζ)) h1

private theorem union_cohen {A : Set ZFSet.{u}} (hA : A.Finite) (hp : p ∈ cohen V)
    (h : ∀ r ∈ A, r ∈ cohen V) (hc : ∀ r ∈ A, ∀ r' ∈ A, ∀ ξ, ZFSet.pair ξ ∅ ∈ r →
      ZFSet.pair ξ {∅} ∉ r') (hc' : ∀ r ∈ A, ∀ ξ, (ZFSet.pair ξ ∅ ∈ r → ZFSet.pair ξ {∅} ∉ p) ∧
        (ZFSet.pair ξ {∅} ∈ r → ZFSet.pair ξ ∅ ∉ p)) :
    ∃ t ∈ cohen V, p ⊆ t ∧ ∀ r ∈ A, r ⊆ t := by
  suffices ∃ t ∈ cohen V, ∀ y, y ∈ t ↔ y ∈ p ∨ ∃ r ∈ A, y ∈ r by
    obtain ⟨t, ht, h1⟩ := this
    exact ⟨t, ht, fun y hy ↦ (h1 y).mpr (.inl hy), fun r hr y hy ↦ (h1 y).mpr (.inr ⟨r, hr, hy⟩)⟩
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, fun y ↦ by simp⟩
  | @insert a A _ _ ih =>
    obtain ⟨t, ht, h1⟩ := ih (fun r hr ↦ h r (.inr hr)) (fun r hr r' hr' ↦
      hc r (.inr hr) r' (.inr hr')) fun r hr ↦ hc' r (.inr hr)
    refine ⟨a ∪ t, union_mem_cohen (h a (.inl rfl)) ht fun ζ j hj l hl h2 h3 ↦ ?_, fun y ↦ ?_⟩
    · rcases mem_two.mp hj with rfl | rfl <;> rcases mem_two.mp hl with rfl | rfl
      · rfl
      · rcases (h1 _).mp h3 with h3 | ⟨r, hr, h3⟩
        exacts [((hc' a (.inl rfl) ζ).1 h2 h3).elim, (hc a (.inl rfl) r (.inr hr) ζ h2 h3).elim]
      · rcases (h1 _).mp h3 with h3 | ⟨r, hr, h3⟩
        exacts [((hc' a (.inl rfl) ζ).2 h2 h3).elim, (hc r (.inr hr) a (.inl rfl) ζ h3 h2).elim]
      · rfl
    · rw [ZFSet.mem_union, h1]
      constructor
      · rintro (h2 | h2 | ⟨r, hr, h2⟩)
        exacts [.inr ⟨a, .inl rfl, h2⟩, .inl h2, .inr ⟨r, .inr hr, h2⟩]
      · rintro (h2 | ⟨r, rfl | hr, h2⟩)
        exacts [.inr (.inl h2), .inl h2, .inr (.inr ⟨r, hr, h2⟩)]

/-- The table of the finite partial functions. -/
theorem exists_cohenTable (h : Avoid.Codes V x i B) (hs : s ∈ V)
    (hsf : ZFSet.IsFunc (aleph1In V) (cohen V) s)
    (hss : ∀ p ∈ cohen V, ∃ ξ ∈ aleph1In V, ZFSet.pair ξ p ∈ s) (h0 : ZFSet.pair ∅ ∅ ∈ s) :
    ∃ c z, IsOrderTable V (codeRel (aleph1In V) s fun p q ↦ q ⊆ p)
      (codeSupp (aleph1In V) s fun _ _ ↦ False) c z := by
  have hB := h.B_mem
  have hO := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have h0V := empty_mem V
  have h1V := one_mem V
  have hS : Definable2 V (fun p A ↦ Sep V B A p) := by
    unfold Sep
    generalize aleph1In V = O, ({∅} : ZFSet.{u}) = o at *
    tvdef
  have hLb : Definable2 V (CohenLabel V B) := by
    unfold CohenLabel
    generalize aleph1In V = O, ({∅} : ZFSet.{u}) = o at *
    tvdef
  obtain ⟨c, z, h1, -⟩ := exists_isOrderTable (V := V) (P := cohen V) (o := ∅)
    (Le := fun p q ↦ q ⊆ p) (Su := fun _ _ ↦ False) (Lb := CohenLabel V B)
    (Co := fun p A ↦ Sep V B A p) (C := finSubsetsIn V ZFSet.omega) cohen_mem hs hsf hss h0
    (by tvdef) (((PureDelta0.mem 0 0).toDefinable2 (M := V) [] (by simp)).of_iff fun _ _ ↦
      iff_of_false (ZFSet.mem_irrefl _) id) hLb hS (fun _ _ _ h ↦ h)
    (fun _ _ ↦ ZFSet.empty_subset _) (fun _ _ _ _ _ _ h1 h2 _ h ↦ h1 (h2 h)) (fun _ h ↦ h)
    (finSubsetsIn_mem hw) (hasInjectionIn_finSubsetsIn hw hw (isCardinalIn_alephNatIn 0)
      (fun _ h ↦ h) isCountableIn_omega) (fun p hp ↦ exists_sep h hp) fun p hp q hq hqp k _ hk ↦ by
      -- the new places of `p`
      let X := {ξ | (ZFSet.pair ξ ∅ ∈ p ∨ ZFSet.pair ξ {∅} ∈ p) ∧ ZFSet.pair ξ ∅ ∉ q ∧
        ZFSet.pair ξ {∅} ∉ q}
      let Y := {ξ | ZFSet.pair ξ ∅ ∈ q ∨ ZFSet.pair ξ {∅} ∈ q}
      have hfin {p : ZFSet.{u}} (hp : p ∈ cohen V) :
          {ξ | ZFSet.pair ξ ∅ ∈ p ∨ ZFSet.pair ξ {∅} ∈ p}.Finite := by
        have hf := (mem_cohen.mp hp).1
        exact (hf.preimage (f := fun ξ ↦ ZFSet.pair ξ ∅) fun a _ b _ h ↦
          (ZFSet.pair_inj.mp h).1).union (hf.preimage (f := fun ξ ↦ ZFSet.pair ξ {∅})
            fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).1)
      have hsub {p ξ : ZFSet.{u}} (hp : p ∈ cohen V)
          (hξ : ZFSet.pair ξ ∅ ∈ p ∨ ZFSet.pair ξ {∅} ∈ p) : ξ ∈ aleph1In V := by
        have hs := (mem_cohen.mp hp).2.1
        exact hξ.elim (fun h ↦ (ZFSet.pair_mem_prod.mp (hs h)).1) fun h ↦
          (ZFSet.pair_mem_prod.mp (hs h)).1
      have hX : X.Finite := (hfin hp).subset fun _ h ↦ h.1
      have key (ξ : ZFSet.{u}) (hξ : ξ ∈ X) : ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair ξ m ∈ B ∧
          ∀ η ∈ Y, ZFSet.pair η m ∉ B := by
        obtain ⟨m, hm, -, h1, h2⟩ := exists_new_number h (hsub hp hξ.1) (Z := Y) (hfin hq)
          (fun η hη ↦ ⟨hsub hq hη, by
            rintro rfl
            exact hη.elim hξ.2.1 hξ.2.2⟩) ZFSet.omega_zero
        exact ⟨m, hm, h1, h2⟩
      choose! m hm hm1 hm2 using key
      obtain ⟨Q, hQ, hQm⟩ := exists_mem_finSubsetsIn (M := V) hw (hX.image m) (by
        rintro _ ⟨ξ, hξ, rfl⟩
        exact hm ξ hξ)
      refine ⟨Q, hQ, fun l hl ↦ ?_, fun A hA hAs ↦ ?_⟩
      · obtain ⟨ξ, hξ, rfl⟩ := (hQm l).mp hl
        rintro ⟨η, -, h1, h2⟩
        exact hm2 ξ hξ η h1 h2
      have hcol {r r' ξ : ZFSet.{u}} (hr : r ∈ cohen V) (h1 : Sep V B k r) (h2 : Sep V B k r')
          (h3 : ZFSet.pair ξ ∅ ∈ r) : ZFSet.pair ξ {∅} ∉ r' := fun h4 ↦ by
        have hξ := hsub hr (.inl h3)
        obtain ⟨l, hl, h5⟩ := (h2 ξ hξ).1 h4
        exact (h1 ξ hξ).2 h3 l hl h5
      have hnew {r ξ : ZFSet.{u}} (hr : r ∈ A) (h1 : ZFSet.pair ξ ∅ ∈ r ∨ ZFSet.pair ξ {∅} ∈ r)
          (h2 : ZFSet.pair ξ ∅ ∈ p ∨ ZFSet.pair ξ {∅} ∈ p) : ZFSet.pair ξ ∅ ∈ q ∨
            ZFSet.pair ξ {∅} ∈ q := by
        by_contra h3
        push Not at h3
        have hξ : ξ ∈ X := ⟨h2, h3⟩
        obtain ⟨h4, -, h5⟩ := hAs r hr
        exact h5 _ ((hQm _).mpr ⟨ξ, hξ, rfl⟩) ⟨ξ, hsub h4 h1, h1, hm1 ξ hξ⟩
      have hpc := (mem_cohen.mp hp).2.2
      have hc' (r : ZFSet.{u}) (hr : r ∈ A) (ξ : ZFSet.{u}) :
          (ZFSet.pair ξ ∅ ∈ r → ZFSet.pair ξ {∅} ∉ p) ∧
            (ZFSet.pair ξ {∅} ∈ r → ZFSet.pair ξ ∅ ∉ p) := by
        refine ⟨fun h1 h2 ↦ ?_, fun h1 h2 ↦ ?_⟩
        · rcases hnew hr (.inl h1) (.inr h2) with h3 | h3
          · exact hpc ξ (hqp h3) h2
          · exact hcol (hAs r hr).1 (hAs r hr).2.1 hk h1 h3
        · rcases hnew hr (.inr h1) (.inl h2) with h3 | h3
          · exact hcol hq hk (hAs r hr).2.1 h3 h1
          · exact hpc ξ h2 (hqp h3)
      obtain ⟨t, ht, h1, h2⟩ := union_cohen hA hp (fun r hr ↦ (hAs r hr).1) (fun r hr r' hr' ξ h1 ↦
        hcol (hAs r hr).1 (hAs r hr).2.1 (hAs r' hr').2.1 h1) hc'
      exact ⟨t, ht, h1, h2, fun _ h ↦ h.elim⟩
  exact ⟨c, z, h1⟩

/-! ### Almost disjoint coding -/

/-- The order of the almost disjoint coding. -/
def CodingLe (V : Set ZFSet.{u}) [TransitiveModel V] (B p q : ZFSet.{u}) : Prop :=
  ∃ b ∈ finSubsetsIn V ZFSet.omega, ∃ D ∈ finSubsetsIn V (aleph1In V),
    ∃ a ∈ finSubsetsIn V ZFSet.omega, ∃ E ∈ finSubsetsIn V (aleph1In V),
      p = ZFSet.pair b D ∧ q = ZFSet.pair a E ∧ a ⊆ b ∧ E ⊆ D ∧
        ∀ k ∈ b, k ∉ a → ∀ θ ∈ E, ZFSet.pair θ k ∉ B

/-- The support of a condition of the almost disjoint coding. -/
def CodingSupp (V : Set ZFSet.{u}) [TransitiveModel V] (p β : ZFSet.{u}) : Prop :=
  ∃ a ∈ finSubsetsIn V ZFSet.omega, ∃ E ∈ finSubsetsIn V (aleph1In V),
    p = ZFSet.pair a E ∧ β ∈ E

/-- The label of a condition of the almost disjoint coding. -/
def CodingLabel (V : Set ZFSet.{u}) [TransitiveModel V] (B p m : ZFSet.{u}) : Prop :=
  ∃ a ∈ finSubsetsIn V ZFSet.omega, ∃ E ∈ finSubsetsIn V (aleph1In V),
    p = ZFSet.pair a E ∧ ∃ θ ∈ E, ZFSet.pair θ m ∈ B

/-- The conditions of the almost disjoint coding. -/
noncomputable abbrev coding (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.prod (finSubsetsIn V ZFSet.omega) (finSubsetsIn V (aleph1In V))

section Pairs

variable {a b D E : ZFSet.{u}} (ha : a ∈ finSubsetsIn V ZFSet.omega)
  (hE : E ∈ finSubsetsIn V (aleph1In V))
include ha hE

theorem codingLe_iff (hb : b ∈ finSubsetsIn V ZFSet.omega)
    (hD : D ∈ finSubsetsIn V (aleph1In V)) :
    CodingLe V B (ZFSet.pair b D) (ZFSet.pair a E) ↔ a ⊆ b ∧ E ⊆ D ∧
      ∀ k ∈ b, k ∉ a → ∀ θ ∈ E, ZFSet.pair θ k ∉ B := by
  constructor
  · rintro ⟨b', -, D', -, a', -, E', -, h1, h2, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · exact fun h ↦ ⟨b, hb, D, hD, a, ha, E, hE, rfl, rfl, h⟩

theorem codingSupp_iff : CodingSupp V (ZFSet.pair a E) β ↔ β ∈ E := by
  constructor
  · rintro ⟨a', -, E', -, h1, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact h
  · exact fun h ↦ ⟨a, ha, E, hE, rfl, h⟩

theorem codingLabel_iff : CodingLabel V B (ZFSet.pair a E) β ↔ ∃ θ ∈ E, ZFSet.pair θ β ∈ B := by
  constructor
  · rintro ⟨a', -, E', -, h1, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact h
  · exact fun h ↦ ⟨a, ha, E, hE, rfl, h⟩

end Pairs

theorem definable_codingLe (hB : B ∈ V) : Definable2 V (CodingLe V B) := by
  have h1 := finSubsetsIn_mem (omega_mem (M := V))
  have h2 := finSubsetsIn_mem (aleph1In_mem (M := V))
  unfold CodingLe
  generalize finSubsetsIn V ZFSet.omega = P, finSubsetsIn V (aleph1In V) = Q at *
  tvdef

theorem definable_codingSupp : Definable2 V (CodingSupp V) := by
  have h1 := finSubsetsIn_mem (omega_mem (M := V))
  have h2 := finSubsetsIn_mem (aleph1In_mem (M := V))
  unfold CodingSupp
  generalize finSubsetsIn V ZFSet.omega = P, finSubsetsIn V (aleph1In V) = Q at *
  tvdef

theorem definable_codingLabel (hB : B ∈ V) : Definable2 V (CodingLabel V B) := by
  have h1 := finSubsetsIn_mem (omega_mem (M := V))
  have h2 := finSubsetsIn_mem (aleph1In_mem (M := V))
  unfold CodingLabel
  generalize finSubsetsIn V ZFSet.omega = P, finSubsetsIn V (aleph1In V) = Q at *
  tvdef

/-- Finitely many finite sets of countable ordinals have a finite union. -/
private theorem exists_union {A : Set ZFSet.{u}} (hA : A.Finite) {D : ZFSet.{u}}
    (hD : D ∈ finSubsetsIn V (aleph1In V))
    (h : ∀ E ∈ A, E ∈ finSubsetsIn V (aleph1In V)) :
    ∃ U ∈ finSubsetsIn V (aleph1In V), ∀ y, y ∈ U ↔ y ∈ D ∨ ∃ E ∈ A, y ∈ E := by
  have hO := aleph1In_mem (M := V)
  have hf : ({y | y ∈ D} ∪ ⋃ E ∈ A, {y | y ∈ E}).Finite :=
    (finite_of_mem_finSubsetsIn hO hD).union (hA.biUnion fun E hE ↦
      finite_of_mem_finSubsetsIn hO (h E hE))
  obtain ⟨U, hU, h1⟩ := exists_mem_finSubsetsIn (M := V) hO hf (by
    rintro y (hy | hy)
    · exact subset_of_mem_finSubsetsIn hO hD hy
    · obtain ⟨E, hE, hy⟩ := Set.mem_iUnion₂.mp hy
      exact subset_of_mem_finSubsetsIn hO (h E hE) hy)
  exact ⟨U, hU, fun y ↦ (h1 y).trans (by simp)⟩

/-- The table of the almost disjoint coding. -/
theorem exists_codingTable (hB : B ∈ V) (hs : s ∈ V)
    (hsf : ZFSet.IsFunc (aleph1In V) (coding V) s)
    (hss : ∀ p ∈ coding V, ∃ ξ ∈ aleph1In V, ZFSet.pair ξ p ∈ s)
    (h0 : ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ s) :
    ∃ c z, IsOrderTable V (codeRel (aleph1In V) s (CodingLe V B))
      (codeSupp (aleph1In V) s (CodingSupp V)) c z ∧
        IsDirectedTable V (codeRel (aleph1In V) s (CodingLe V B))
          (codeSupp (aleph1In V) s (CodingSupp V)) c := by
  have hO := aleph1In_mem (M := V)
  have hw := omega_mem (M := V)
  have hF := finSubsetsIn_mem hw
  have hF' := finSubsetsIn_mem hO
  have he {A : ZFSet.{u}} (hA : A ∈ V) : ∅ ∈ finSubsetsIn V A := empty_mem_finSubsetsIn hA
  have hCo : Definable2 V (fun p a ↦ ∃ E ∈ finSubsetsIn V (aleph1In V), p = ZFSet.pair a E) := by
    generalize finSubsetsIn V (aleph1In V) = Q at *
    tvdef
  obtain ⟨c, z, h1, j, hj, h2⟩ := exists_isOrderTable (V := V) (P := coding V)
    (o := ZFSet.pair ∅ ∅) (Le := CodingLe V B) (Su := CodingSupp V) (Lb := CodingLabel V B)
    (Co := fun p a ↦ ∃ E ∈ finSubsetsIn V (aleph1In V), p = ZFSet.pair a E)
    (C := finSubsetsIn V ZFSet.omega) (prod_mem hF hF') hs hsf hss h0 (definable_codingLe hB)
    definable_codingSupp (definable_codingLabel hB) hCo (fun p hp ↦ by
      obtain ⟨a, ha, E, hE, rfl⟩ := ZFSet.mem_prod.mp hp
      exact (codingLe_iff ha hE ha hE).mpr ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h h' ↦ (h' h).elim⟩)
    (fun p hp ↦ by
      obtain ⟨a, ha, E, hE, rfl⟩ := ZFSet.mem_prod.mp hp
      exact (codingLe_iff (he hw) (he hO) ha hE).mpr ⟨ZFSet.empty_subset _, ZFSet.empty_subset _,
        fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)
    (fun p hp q hq r hr ↦ by
      obtain ⟨a₁, ha₁, E₁, hE₁, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨a₂, ha₂, E₂, hE₂, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨a₃, ha₃, E₃, hE₃, rfl⟩ := ZFSet.mem_prod.mp hr
      rw [codingLe_iff ha₂ hE₂ ha₁ hE₁, codingLe_iff ha₃ hE₃ ha₂ hE₂, codingLe_iff ha₃ hE₃ ha₁ hE₁]
      rintro ⟨h1, h2, h3⟩ ⟨h4, h5, h6⟩
      refine ⟨fun _ h ↦ h1 (h4 h), fun _ h ↦ h2 (h5 h), fun k hk hk' θ hθ ↦ ?_⟩
      by_cases h7 : k ∈ a₂
      exacts [h6 k h7 hk' θ hθ, h3 k hk h7 θ (h5 hθ)])
    (fun β h ↦ ZFSet.notMem_empty _ ((codingSupp_iff (he hw) (he hO)).mp h)) hF
    (hasInjectionIn_finSubsetsIn hw hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega) (fun p hp ↦ by
        obtain ⟨a, ha, E, hE, rfl⟩ := ZFSet.mem_prod.mp hp
        exact ⟨a, ha, E, hE, rfl⟩) fun p hp q hq hpq k _ hk ↦ by
      obtain ⟨b, hb, D, hD, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨a, ha, E, hE, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨E', -, h1⟩ := hk
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨hab, hED, hnew⟩ := (codingLe_iff ha hE hb hD).mp hpq
      obtain ⟨Q, hQ, hQm⟩ := exists_mem_finSubsetsIn (M := V) (S := {k | k ∈ b ∧ k ∉ a}) hw
        ((finite_of_mem_finSubsetsIn hw hb).subset fun _ h ↦ h.1) fun k hk ↦
        subset_of_mem_finSubsetsIn hw hb hk.1
      refine ⟨Q, hQ, fun m hm h ↦ ?_, fun A hA hAs ↦ ?_⟩
      · obtain ⟨θ, hθ, h2⟩ := (codingLabel_iff ha hE).mp h
        obtain ⟨h3, h4⟩ := (hQm m).mp hm
        exact hnew m h3 h4 θ hθ h2
      have hAE (r : ZFSet.{u}) (hr : r ∈ A) : ∃ E₁ ∈ finSubsetsIn V (aleph1In V),
          r = ZFSet.pair a E₁ := (hAs r hr).2.1
      choose! ε hε hrε using hAE
      obtain ⟨U, hU, hUm⟩ := exists_union (hA.image ε) hD (by
        rintro _ ⟨r, hr, rfl⟩
        exact hε r hr)
      refine ⟨ZFSet.pair b U, ZFSet.pair_mem_prod.mpr ⟨hb, hU⟩,
        (codingLe_iff hb hD hb hU).mpr ⟨fun _ h ↦ h, fun y hy ↦ (hUm y).mpr (.inl hy),
          fun _ h h' ↦ (h' h).elim⟩, fun r hr ↦ ?_, fun β hβ ↦ ?_⟩
      · rw [hrε r hr]
        refine (codingLe_iff ha (hε r hr) hb hU).mpr ⟨hab, fun y hy ↦
          (hUm y).mpr (.inr ⟨_, ⟨r, hr, rfl⟩, hy⟩), fun k hk hk' θ hθ h2 ↦ ?_⟩
        refine (hAs r hr).2.2 k ((hQm k).mpr ⟨hk, hk'⟩) ?_
        rw [hrε r hr]
        exact (codingLabel_iff ha (hε r hr)).mpr ⟨θ, hθ, h2⟩
      · rcases (hUm β).mp ((codingSupp_iff hb hU).mp hβ) with h2 | ⟨_, ⟨r, hr, rfl⟩, h2⟩
        · exact .inl ((codingSupp_iff hb hD).mpr h2)
        · refine .inr ⟨r, hr, ?_⟩
          rw [hrε r hr]
          exact (codingSupp_iff ha (hε r hr)).mpr h2
  refine ⟨c, z, h1, fun ξ hξ η hη n hn hn' ↦ ?_⟩
  obtain ⟨a, ha, han, E, hE, hξE⟩ := h2 ξ hξ n hn
  obtain ⟨a', ha', han', E', hE', hηE⟩ := h2 η hη n hn'
  have hnw := (ZFSet.pair_mem_prod.mp (hj.1.1 han)).2
  obtain rfl := hj.2 a ha a' ha' n hnw han han'
  obtain ⟨U, hU, hUm⟩ := exists_union (Set.finite_singleton E') hE (by
    rintro _ rfl
    exact hE')
  have hUm (y : ZFSet.{u}) : y ∈ U ↔ y ∈ E ∨ y ∈ E' := (hUm y).trans (by simp)
  obtain ⟨ζ, hζ, h3⟩ := hss (ZFSet.pair a U) (ZFSet.pair_mem_prod.mpr ⟨ha, hU⟩)
  have h3 := apply_eq_of_mem (isFunction_of_isFunc hsf) h3
  obtain ⟨m, hm, -⟩ := h1.colour.2 ζ hζ
  obtain ⟨a', ha', ham, E'', -, h4⟩ := h2 ζ hζ m hm
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (h3.symm.trans h4)
  obtain rfl : m = n := (apply_eq_of_mem (isFunction_of_isFunc hj.1) ham).symm.trans
    (apply_eq_of_mem (isFunction_of_isFunc hj.1) han)
  refine ⟨ζ, hζ, hm, pair_mem_pairSep.mpr ⟨hζ, hξ, ?_⟩,
    pair_mem_pairSep.mpr ⟨hζ, hη, ?_⟩, fun β hβ ↦ ?_⟩
  · rw [h3, hξE]
    exact (codingLe_iff ha hE ha hU).mpr ⟨fun _ h ↦ h, fun y hy ↦ (hUm y).mpr (.inl hy),
      fun _ h h' ↦ (h' h).elim⟩
  · rw [h3, hηE]
    exact (codingLe_iff ha hE' ha hU).mpr ⟨fun _ h ↦ h, fun y hy ↦ (hUm y).mpr (.inr hy),
      fun _ h h' ↦ (h' h).elim⟩
  · obtain ⟨-, hβO, h5⟩ := pair_mem_pairSep.mp hβ
    rw [h3] at h5
    refine ((hUm β).mp ((codingSupp_iff ha hU).mp h5)).imp (fun h ↦ ?_) fun h ↦ ?_
    · refine pair_mem_pairSep.mpr ⟨hξ, hβO, ?_⟩
      rw [hξE]
      exact (codingSupp_iff ha hE).mpr h
    · refine pair_mem_pairSep.mpr ⟨hη, hβO, ?_⟩
      rw [hηE]
      exact (codingSupp_iff ha hE').mpr h

end TopologyByExample.IndependentSplitting
