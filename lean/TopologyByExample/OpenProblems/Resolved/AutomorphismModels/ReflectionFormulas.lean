/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Reflect
public import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.GluingNames
public import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.LocalRows
public import TopologyByExample.Forcing.TrivialInPowerRows.Reflect
import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.Unpredictable.Relation
import all TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialityPrinciple
import all TopologyByExample.OpenProblems.Resolved.AutomorphismModels.LocallyInduced

/-!
# First-order formulas for lifted automorphisms

Let the function `Φ` in a transitive model `V` lift an automorphism of the sets of natural numbers
modulo finite sets. The reflection theorem for iterations concerns relations between sets of natural
numbers which are defined by first-order formulas in the model. This file gives such formulas and
their meaning.

* `Pre`: the set `b` has an image under `Φ` which is almost equal to `a`.
* `Good`, `good_iff`: the partial function with the code `a` induces `Φ` at the set `c`.
* `Test`, `inducesOn_iff`: this partial function induces `Φ` at all subsets of its domain, or it
  does not at the set `b`.
* `Lifts`, `lifts_iff`: the function lifts an automorphism.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open OpenProblems.Solutions.OcaTrivial Forcing Forcing.TransitiveModel Forcing.FilterMiller
open Forcing.Unpredictable Forcing.TrivialInPowerRows Forcing.PPointLimit Forcing.MillerReflect
open Forcing.LaverHitting.Successor (stage)
open TrivialAutomorphisms (ReflectsTo below pair_mem_below)

/-! ### The reflected relations -/

/-- The set `b` has an image under `Φ` which is almost equal to `a`. -/
@[expose] def Pre (V : Set ZFSet.{u}) (w a b Φ : ZFSet.{u}) : Prop :=
  ∃ c ∈ V, ZFSet.pair b c ∈ Φ ∧ ∃ k ∈ w, ∀ n ∈ w, k ∈ n → (n ∈ c ↔ n ∈ a)

/-- The partial function with the code `a` induces `Φ` at the set `c`, if `c` is contained in its
domain. The set `J` codes the pairs of natural numbers. -/
@[expose] def Good (V : Set ZFSet.{u}) (w J a c Φ : ZFSet.{u}) : Prop :=
  (∀ l ∈ c, ∃ j ∈ w, ∃ q ∈ a, ∃ t ∈ V, t = ZFSet.pair l j ∧ ZFSet.pair t q ∈ J) →
    ∀ c' ∈ V, ZFSet.pair c c' ∈ Φ → ∃ k ∈ w, ∀ n ∈ w, k ∈ n →
      ((∃ l ∈ c, ∃ q ∈ a, ∃ t ∈ V, t = ZFSet.pair l n ∧ ZFSet.pair t q ∈ J) ↔ n ∈ c')

/-- The partial function with the code `a` induces `Φ` at all sets, or it does not at the set
`b`. -/
@[expose] def Test (V : Set ZFSet.{u}) (a b Φ J : ZFSet.{u}) : Prop :=
  ∃ w ∈ V, w = ZFSet.omega ∧
    ((∀ c ∈ V, c ⊆ w → Good V w J a c Φ) ∨ ¬ Good V w J a b Φ)

theorem pre_def : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    Pre V (ρ 3) (ρ 0) (ρ 1) (ρ 2)) :=
  .ex ((PureDelta0.pair_mem 2 0 3).and (.bex 4 (.ball 5 ((PureDelta0.mem 1 0).imp
    ((PureDelta0.mem 0 2).iff (.mem 0 3)))))).toPureFormula

theorem good_def (w J a c Φ : ℕ) : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    Good V (ρ w) (ρ J) (ρ a) (ρ c) (ρ Φ)) := by
  have hb (i : ℕ) {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) :
      PureFormula (fun V ρ ↦ ∃ x ∈ ρ i, R V fun | 0 => x | n + 1 => ρ n) :=
    .of_iff (.ex (.and (PureDelta0.mem 0 (i + 1)).toPureFormula hR)) fun V hV ρ hρ ↦
      ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, hx, h⟩ ↦ ⟨x, hV (hρ i) hx, hx, h⟩⟩
  have ha (i : ℕ) {R : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hR : PureFormula R) :
      PureFormula (fun V ρ ↦ ∀ x ∈ ρ i, R V fun | 0 => x | n + 1 => ρ n) :=
    .of_iff (.all (.imp (PureDelta0.mem 0 (i + 1)).toPureFormula hR)) fun V hV ρ hρ ↦
      ⟨fun h x hx ↦ h x (hV (hρ i) hx) hx, fun h x _ hx ↦ h x hx⟩
  exact .imp (ha c (hb (w + 1) (hb (a + 2) (.ex ((PureDelta0.isPair 3 2 0).and
    (.pair_mem 0 1 (J + 4))).toPureFormula))))
      (.all (.imp (PureDelta0.pair_mem (c + 1) 0 (Φ + 1)).toPureFormula
        (hb (w + 1) (ha (w + 2) (.imp (PureDelta0.mem 1 0).toPureFormula
          (.iff (hb (c + 3) (hb (a + 4) (.ex ((PureDelta0.isPair 2 3 0).and
            (.pair_mem 0 1 (J + 6))).toPureFormula))) (PureDelta0.mem 0 2).toPureFormula))))))

theorem test_def : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦
    Test V (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .ex (.and (PureDelta0.isOmega 0).toPureFormula
    (.or (.all (.imp (PureDelta0.subset 0 1).toPureFormula (good_def 1 5 2 0 4)))
      (.not (good_def 0 4 1 2 3))))

/-- The function lifts an automorphism in the model. -/
@[expose] def Lifts (V : Set ZFSet.{u}) (Φ : ZFSet.{u}) : Prop :=
  ∃ w ∈ V, w = ZFSet.omega ∧ ∃ p ∈ V, (∀ x ∈ V, x ∈ p ↔ x ⊆ w) ∧ ZFSet.IsFunc p p Φ ∧
    LiftsAut p w Φ

theorem lifts_def : PureFormula (fun V : Set ZFSet.{u} ↦ fun ρ ↦ Lifts V (ρ 0)) :=
  .ex (.and (PureDelta0.isOmega 0).toPureFormula (.ex (.and
    (.all (.iff (PureDelta0.mem 0 1).toPureFormula (PureDelta0.subset 0 2).toPureFormula))
      (.and (PureDelta0.isFunc 0 0 2).toPureFormula
        ((liftsAut_def.toPureFormula).reindex (fun | 0 => 2 | 3 => 0 | _ => 1))))))

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem lifts_iff {Φ : ZFSet.{u}} : Lifts V Φ ↔
    ZFSet.IsFunc (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega) Φ ∧
      LiftsAut (powersetIn V ZFSet.omega) ZFSet.omega Φ := by
  constructor
  · rintro ⟨_, -, rfl, p, hp, h1, h2, h3⟩
    obtain rfl : p = powersetIn V ZFSet.omega := ZFSet.ext fun x ↦ by
      rw [mem_powersetIn omega_mem]
      exact ⟨fun h ↦ ⟨trans hp h, (h1 x (trans hp h)).mp h⟩, fun h ↦ (h1 x h.1).mpr h.2⟩
    exact ⟨h2, h3⟩
  · exact fun ⟨h2, h3⟩ ↦ ⟨_, omega_mem, rfl, _, powersetIn_mem omega_mem, fun x hx ↦ by
      rw [mem_powersetIn omega_mem, and_iff_right hx], h2, h3⟩

/-- The coding of the pairs of natural numbers is in each model. -/
theorem exists_pairing (V : Set ZFSet.{u}) [TransitiveModel V] : ∃ J ∈ V,
    ∀ (l j : ℕ) (q : ZFSet.{u}), ZFSet.pair (ZFSet.pair (en l) (en j)) q ∈ J ↔ q = en (l, j) := by
  have h1 : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ ∃ l ∈ (ZFSet.omega : ZFSet.{u}),
      ∃ j ∈ (ZFSet.omega : ZFSet.{u}), ρ 1 = ZFSet.pair l j ∧
        de (ℕ × ℕ) (ρ 0) = (de ℕ l, de ℕ j)) := by
    have v (k : ℕ) : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ k)) := .ofDef (.var k)
    have w (k : ℕ) : Term V (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ) (ρ k)) := .ofDef (.var k)
    have h2 : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ ρ 3 = ZFSet.pair (ρ 1) (ρ 0)) :=
      (PureDelta0.isPair 1 0 3).toDefinablePred
    exact .bex_const trans omega_mem (.bex_const trans omega_mem (h2.and
      (Term.eq (w 2) (.prodMk (v 1) (v 0)))))
  refine ⟨ZFSet.pairSep (fun t q ↦ ∃ l ∈ (ZFSet.omega : ZFSet.{u}),
    ∃ j ∈ (ZFSet.omega : ZFSet.{u}), t = ZFSet.pair l j ∧ de (ℕ × ℕ) q = (de ℕ l, de ℕ j))
      (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega,
    pairSep_mem ((h1.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl)
      (prod_mem omega_mem omega_mem) omega_mem,
    fun l j q ↦ ⟨fun h ↦ ?_, ?_⟩⟩
  · obtain ⟨t, -, q', hq, he, l', hl, j', hj, ht, h2⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ht
    rw [de_en, de_en] at h2
    rw [← h2, en_de hq]
  · rintro rfl
    exact ZFSet.mem_pairSep.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨en_mem_omega l, en_mem_omega j⟩, _,
      en_mem_omega _, rfl, _, en_mem_omega l, _, en_mem_omega j, rfl, by rw [de_en, de_en, de_en]⟩

/-- The meaning of the relation `Good`. -/
theorem good_iff {J Φ : ZFSet.{u}} (hJ : ∀ (l j : ℕ) (q : ZFSet.{u}),
      ZFSet.pair (ZFSet.pair (en l) (en j)) q ∈ J ↔ q = en (l, j))
    (hΦ : ZFSet.IsFunc (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega) Φ)
    {X : Set (ℕ × ℕ)} {c : Set ℕ} (hc : Real V c) :
    Good V ZFSet.omega J (st X) (st c) Φ ↔
      ((∀ l ∈ c, ∃ j, (l, j) ∈ X) → image X c =* mapOf Φ c) := by
  have hm (l j : ℕ) : (∃ q ∈ st X, ∃ t ∈ V, t = ZFSet.pair (en l) (en j) ∧ ZFSet.pair t q ∈ J) ↔
      (l, j) ∈ X := by
    constructor
    · rintro ⟨q, hq, _, -, rfl, h⟩
      rw [hJ] at h
      exact en_mem_st.mp (h ▸ hq)
    · exact fun h ↦ ⟨_, en_mem_st.mpr h, _, TransitiveModel.pair_mem
        (TransitiveModel.trans omega_mem (en_mem_omega l))
        (TransitiveModel.trans omega_mem (en_mem_omega j)), rfl, (hJ _ _ _).mpr rfl⟩
  have hv := TrivialGluing.pair_mem hΦ hc
  have h1 : (∀ l ∈ st c, ∃ j ∈ (ZFSet.omega : ZFSet.{u}), ∃ q ∈ st X, ∃ t ∈ V,
      t = ZFSet.pair l j ∧ ZFSet.pair t q ∈ J) ↔ ∀ l ∈ c, ∃ j, (l, j) ∈ X := by
    constructor
    · intro h l hl
      obtain ⟨j, hj, h⟩ := h _ (en_mem_st.mpr hl)
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      exact ⟨j, (hm l j).mp h⟩
    · intro h l hl
      obtain ⟨l, hl', rfl⟩ := mem_st.mp hl
      obtain ⟨j, h⟩ := h l hl'
      exact ⟨_, en_mem_omega j, (hm l j).mpr h⟩
  have h2 : (∃ k ∈ (ZFSet.omega : ZFSet.{u}), ∀ n ∈ (ZFSet.omega : ZFSet.{u}), k ∈ n →
      ((∃ l ∈ st c, ∃ q ∈ st X, ∃ t ∈ V, t = ZFSet.pair l n ∧ ZFSet.pair t q ∈ J) ↔
        n ∈ apply Φ (st c))) ↔ image X c =* mapOf Φ c := by
    refine eventually_iff_almostEq fun n ↦ iff_congr ⟨?_, ?_⟩ Iff.rfl
    · rintro ⟨l, hl, h⟩
      obtain ⟨l, hl', rfl⟩ := mem_st.mp hl
      exact ⟨l, hl', (hm l n).mp h⟩
    · rintro ⟨l, hl, h⟩
      exact ⟨_, en_mem_st.mpr hl, (hm l n).mpr h⟩
  refine imp_congr h1 ⟨fun h ↦ h2.mp (h _
    ((mem_powersetIn omega_mem).mp (apply_mem hΦ hc)).1 hv), fun h c' _ hc' ↦ ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hΦ) hc']
  exact h2.mpr h

/-- The meaning of the relation `Test`, if its first alternative holds. -/
theorem inducesOn_iff {J Φ : ZFSet.{u}} (hJ : ∀ (l j : ℕ) (q : ZFSet.{u}),
      ZFSet.pair (ZFSet.pair (en l) (en j)) q ∈ J ↔ q = en (l, j))
    (hΦ : ZFSet.IsFunc (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega) Φ)
    {X : Set (ℕ × ℕ)} (hX : PartialInj X) :
    (∀ c ∈ V, c ⊆ ZFSet.omega → Good V ZFSet.omega J (st X) c Φ) ↔ InducesOn V Φ X := by
  refine ⟨fun h ↦ ⟨hX, fun c hc ↦ (good_iff hJ hΦ hc).mp (h _ hc (st_subset c))⟩,
    fun h c hc hcω ↦ ?_⟩
  have h1 := (good_iff (X := X) hJ hΦ (real_rd (α := ℕ) hc)).mpr (h.2 _ (real_rd hc))
  rwa [st_rd hcω] at h1

end TopologyByExample.TrivialGluing
