/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.ModelTheory.Skolem
public import TopologyByExample.Forcing.Layer003

/-!
# `TopologyByExample.Forcing.Layer004`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Internal.Basic
section _Consolidated_001

/-!
# Basic Set Operations, Relations, and Functions inside Transitive Models

This file develops basic ZFC operations parametrically over any `[TransitiveModel M]`:

* `Delta0Pred` / `DefinablePred` wrappers for subset, ordered pairs, ordinals, and functions.
* Closure of `M` under `∩`, `\`, `⋂₀`, Cartesian products `ZFSet.prod`, `ZFSet.pairSep`,
  and relative function spaces `funsIn M x y`.
* Domain `dom`, range `ran`, function predicate `IsFunction`, evaluation `apply`,
  restriction `restrict`, and definable function construction `mkFuncIn`, all proved closed in `M`
  and `Δ₀`-definable.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### `Delta0Pred` and `DefinablePred` Combinators for Concrete Predicates -/

namespace Delta0Pred

variable {M : Set ZFSet.{u}}

theorem subset (hM : IsTransitiveClass M) (hne : M.Nonempty) (i j : ℕ) :
    Delta0Pred M (fun ρ => ρ i ⊆ ρ j) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.subset (2 * i) (2 * j), fun _ => c, isDelta0_subset _ _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_subset hM (by simpa using hρ i)]
  simp

theorem isEmpty (hM : IsTransitiveClass M) (hne : M.Nonempty) (i : ℕ) :
    Delta0Pred M (fun ρ => ρ i = ∅) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isEmpty (2 * i), fun _ => c, isDelta0_isEmpty _, fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isEmpty hM (by simpa using hρ i)]
  simp

theorem isUPair (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y u : ℕ) :
    Delta0Pred M (fun ρ => ρ u = ({ρ x, ρ y} : ZFSet.{u})) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isUPair (2 * x) (2 * y) (2 * u), fun _ => c, isDelta0_isUPair _ _ _,
    fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isUPair hM (by simpa using hρ u)]
  simp

theorem isPair (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y p : ℕ) :
    Delta0Pred M (fun ρ => ρ p = ZFSet.pair (ρ x) (ρ y)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isPair (2 * x) (2 * y) (2 * p), fun _ => c, isDelta0_isPair _ _ _,
    fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isPair hM (by simpa using hρ p)]
  simp

theorem isSucc (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y : ℕ) :
    Delta0Pred M (fun ρ => ρ y = insert (ρ x) (ρ x)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isSucc (2 * x) (2 * y), fun _ => c, isDelta0_isSucc _ _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_isSucc hM (by simpa using hρ x) (by simpa using hρ y)]
  simp

theorem isTransitive (hM : IsTransitiveClass M) (hne : M.Nonempty) (x : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.IsTransitive (ρ x)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isTransitive (2 * x), fun _ => c, isDelta0_isTransitive _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_isTransitive hM (by simpa using hρ x)]
  simp

theorem isOrdinal (hM : IsTransitiveClass M) (hne : M.Nonempty) (x : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.IsOrdinal (ρ x)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isOrdinal (2 * x), fun _ => c, isDelta0_isOrdinal _, fun _ => hc,
    fun ρ hρ => ?_⟩
  rw [realize_isOrdinal hM (by simpa using hρ x)]
  simp

theorem isFunc (hM : IsTransitiveClass M) (hne : M.Nonempty) (a b f : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.IsFunc (ρ a) (ρ b) (ρ f)) := by
  obtain ⟨c, hc⟩ := hne
  refine ⟨ZFFormula.isFunc (2 * a) (2 * b) (2 * f), fun _ => c, isDelta0_isFunc _ _ _,
    fun _ => hc, fun ρ hρ => ?_⟩
  rw [realize_isFunc hM (by simpa using hρ a) (by simpa using hρ b) (by simpa using hρ f)]
  simp

/-- `ZFSet.pair (ρ x) (ρ y) ∈ ρ r` is `Δ₀`. -/
theorem pair_mem (hM : IsTransitiveClass M) (hne : M.Nonempty) (x y r : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.pair (ρ x) (ρ y) ∈ ρ r) := by
  have h : Delta0Pred M (fun ρ => ∃ p ∈ ρ r, p = ZFSet.pair (ρ x) (ρ y)) :=
    bex hM r (isPair hM hne (x + 1) (y + 1) 0)
  exact h.of_iff fun ρ _ => ⟨fun ⟨p, hp, hpeq⟩ => hpeq ▸ hp, fun hp => ⟨_, hp, rfl⟩⟩

/-- `ZFSet.pair (ρ x) (ρ y) ∈ c` for a fixed constant `c ∈ M` is `Δ₀`. -/
theorem pair_mem_const (hM : IsTransitiveClass M) (hne : M.Nonempty) {c : ZFSet.{u}}
    (hc : c ∈ M) (x y : ℕ) :
    Delta0Pred M (fun ρ => ZFSet.pair (ρ x) (ρ y) ∈ c) := by
  have h : Delta0Pred M (fun ρ => ∃ p ∈ c, p = ZFSet.pair (ρ x) (ρ y)) :=
    bex_const hM hc (isPair hM hne (x + 1) (y + 1) 0)
  exact h.of_iff fun ρ _ => ⟨fun ⟨p, hp, hpeq⟩ => hpeq ▸ hp, fun hp => ⟨_, hp, rfl⟩⟩

end Delta0Pred

/-! ### Closure of Basic Set Operations in `TransitiveModel M` -/

namespace TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem inter_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : x ∩ y ∈ M := by
  rw [← ZFSet.sep_mem]
  exact sep_mem_of_definable (DefinablePred.mem_const hy 0) hx

theorem sdiff_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : x \ y ∈ M := by
  rw [← ZFSet.sep_notMem]
  have hP : Definable1 M (fun z => z ∉ y) := (DefinablePred.mem_const hy 0).not
  exact sep_mem_of_definable hP hx

theorem sInter_mem {x : ZFSet.{u}} (hx : x ∈ M) : ZFSet.sInter x ∈ M := by
  unfold ZFSet.sInter
  have hP : Definable1 M (fun y => ∀ z ∈ x, y ∈ z) :=
    DefinablePred.ball_const TransitiveModel.trans hx
      (DefinablePred.mem TransitiveModel.nonempty 1 0)
  exact sep_mem_of_definable hP (TransitiveModel.sUnion_mem hx)

/-- Cartesian product `ZFSet.prod x y` lies in `M` whenever `x, y ∈ M`. -/
theorem prod_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : ZFSet.prod x y ∈ M := by
  let U := powersetIn M (powersetIn M (x ∪ y))
  have hU : U ∈ M := powersetIn_mem (powersetIn_mem (union_mem hx hy))
  have hP : Definable1 M (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b) :=
    (Delta0Pred.bex_const TransitiveModel.trans hx
      (Delta0Pred.bex_const TransitiveModel.trans hy
        (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2))).toDefinable
  have hsep : ZFSet.sep (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b) U ∈ M :=
    sep_mem_of_definable hP hU
  have heq : ZFSet.prod x y = ZFSet.sep (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b) U := by
    ext z
    rw [ZFSet.mem_prod, ZFSet.mem_sep]
    refine ⟨fun h => ⟨?_, h⟩, And.right⟩
    obtain ⟨a, hax, b, hby, rfl⟩ := h
    have haM : a ∈ M := TransitiveModel.trans hx hax
    have hbM : b ∈ M := TransitiveModel.trans hy hby
    rw [mem_powersetIn (powersetIn_mem (union_mem hx hy))]
    refine ⟨pair_mem haM hbM, fun w hw => ?_⟩
    rw [mem_powersetIn (union_mem hx hy)]
    rw [ZFSet.pair, ZFSet.mem_pair] at hw
    rcases hw with rfl | rfl
    · refine ⟨singleton_mem haM, fun t ht => ?_⟩
      rw [ZFSet.mem_singleton] at ht
      exact ZFSet.mem_union.mpr (Or.inl (ht ▸ hax))
    · refine ⟨TransitiveModel.upair_mem haM hbM, fun t ht => ?_⟩
      rw [ZFSet.mem_pair] at ht
      exact ZFSet.mem_union.mpr (ht.elim (fun h => Or.inl (h ▸ hax)) (fun h => Or.inr (h ▸ hby)))
  exact heq ▸ hsep

/-- `ZFSet.pairSep P x y` lies in `M` for any `Definable2 M` relation `P` and `x, y ∈ M`. -/
theorem pairSep_mem {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : ZFSet.pairSep P x y ∈ M := by
  have hQ : Definable1 M (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b ∧ P a b) := by
    have h1 : DefinablePred M (fun ρ => ρ 2 = ZFSet.pair (ρ 1) (ρ 0) ∧ P (ρ 1) (ρ 0)) :=
      (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2).toDefinable.and
        (hP.reindex (fun | 0 => 1 | 1 => 0 | n => n))
    exact DefinablePred.bex_const TransitiveModel.trans hx
      (DefinablePred.bex_const TransitiveModel.trans hy h1)
  have hsep : ZFSet.sep (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b ∧ P a b)
      (ZFSet.prod x y) ∈ M :=
    sep_mem_of_definable hQ (prod_mem hx hy)
  have heq : ZFSet.pairSep P x y =
      ZFSet.sep (fun z => ∃ a ∈ x, ∃ b ∈ y, z = ZFSet.pair a b ∧ P a b) (ZFSet.prod x y) := by
    ext z
    rw [ZFSet.mem_pairSep, ZFSet.mem_sep, ZFSet.mem_prod]
    exact ⟨fun ⟨a, ha, b, hb, hz, hp⟩ => ⟨⟨a, ha, b, hb, hz⟩, a, ha, b, hb, hz, hp⟩, And.right⟩
  exact heq ▸ hsep

/-- The set of ZFC functions `x → y` belonging to `M`. -/
def funsIn (M : Set ZFSet.{u}) [TransitiveModel M] (x y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (ZFSet.IsFunc x y) (powersetIn M (ZFSet.prod x y))

theorem funsIn_mem {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) : funsIn M x y ∈ M := by
  unfold funsIn
  have hP : Definable1 M (fun f => ZFSet.IsFunc x y f) := by
    have h0 := (Delta0Pred.isFunc (M := M) TransitiveModel.trans TransitiveModel.nonempty
      0 1 2).toDefinable
    exact ((h0.spec hx).spec hy)
  exact sep_mem_of_definable hP (powersetIn_mem (prod_mem hx hy))

theorem mem_funsIn {x y f : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ M) :
    f ∈ funsIn M x y ↔ f ∈ M ∧ ZFSet.IsFunc x y f := by
  unfold funsIn
  rw [ZFSet.mem_sep, mem_powersetIn (prod_mem hx hy)]
  exact ⟨fun ⟨⟨hfM, _⟩, hfunc⟩ => ⟨hfM, hfunc⟩, fun ⟨hfM, hfunc⟩ => ⟨⟨hfM, hfunc.1⟩, hfunc⟩⟩

end TransitiveModel

/-! ### Domain, Range, Functions, Evaluation, and Restriction -/

/-- Domain of a ZFC relation `r`: `{a | ∃ b, pair a b ∈ r}`. -/
def dom (r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a => ∃ b ∈ ZFSet.sUnion (ZFSet.sUnion r), ZFSet.pair a b ∈ r)
    (ZFSet.sUnion (ZFSet.sUnion r))

/-- Range of a ZFC relation `r`: `{b | ∃ a, pair a b ∈ r}`. -/
def ran (r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b => ∃ a ∈ ZFSet.sUnion (ZFSet.sUnion r), ZFSet.pair a b ∈ r)
    (ZFSet.sUnion (ZFSet.sUnion r))

theorem fst_mem_sUnion_sUnion {a b r : ZFSet.{u}} (h : ZFSet.pair a b ∈ r) :
    a ∈ ZFSet.sUnion (ZFSet.sUnion r) := by
  rw [ZFSet.mem_sUnion]
  refine ⟨{a}, ?_, ZFSet.mem_singleton.mpr rfl⟩
  rw [ZFSet.mem_sUnion]
  exact ⟨ZFSet.pair a b, h, ZFSet.mem_pair.mpr (Or.inl rfl)⟩

theorem snd_mem_sUnion_sUnion {a b r : ZFSet.{u}} (h : ZFSet.pair a b ∈ r) :
    b ∈ ZFSet.sUnion (ZFSet.sUnion r) := by
  rw [ZFSet.mem_sUnion]
  refine ⟨{a, b}, ?_, ZFSet.mem_pair.mpr (Or.inr rfl)⟩
  rw [ZFSet.mem_sUnion]
  exact ⟨ZFSet.pair a b, h, ZFSet.mem_pair.mpr (Or.inr rfl)⟩

@[simp]
theorem mem_dom {a r : ZFSet.{u}} : a ∈ dom r ↔ ∃ b, ZFSet.pair a b ∈ r := by
  unfold dom
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, b, _, h⟩
    exact ⟨b, h⟩
  · rintro ⟨b, h⟩
    exact ⟨fst_mem_sUnion_sUnion h, b, snd_mem_sUnion_sUnion h, h⟩

@[simp]
theorem mem_ran {b r : ZFSet.{u}} : b ∈ ran r ↔ ∃ a, ZFSet.pair a b ∈ r := by
  unfold ran
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, a, _, h⟩
    exact ⟨a, h⟩
  · rintro ⟨a, h⟩
    exact ⟨snd_mem_sUnion_sUnion h, a, fst_mem_sUnion_sUnion h, h⟩

theorem dom_mem {M : Set ZFSet.{u}} [TransitiveModel M] {r : ZFSet.{u}} (hr : r ∈ M) :
    dom r ∈ M := by
  unfold dom
  have huu : ZFSet.sUnion (ZFSet.sUnion r) ∈ M :=
    TransitiveModel.sUnion_mem (TransitiveModel.sUnion_mem hr)
  have hP : Definable1 M (fun a => ∃ b ∈ ZFSet.sUnion (ZFSet.sUnion r), ZFSet.pair a b ∈ r) :=
    (Delta0Pred.bex_const TransitiveModel.trans huu
      (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hr 1 0)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP huu

theorem ran_mem {M : Set ZFSet.{u}} [TransitiveModel M] {r : ZFSet.{u}} (hr : r ∈ M) :
    ran r ∈ M := by
  unfold ran
  have huu : ZFSet.sUnion (ZFSet.sUnion r) ∈ M :=
    TransitiveModel.sUnion_mem (TransitiveModel.sUnion_mem hr)
  have hP : Definable1 M (fun b => ∃ a ∈ ZFSet.sUnion (ZFSet.sUnion r), ZFSet.pair a b ∈ r) :=
    (Delta0Pred.bex_const TransitiveModel.trans huu
      (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hr 0 1)).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP huu

/-- A ZFC set `f` is a function (untyped: a set of ordered pairs with unique values). -/
def IsFunction (f : ZFSet.{u}) : Prop :=
  (∀ p ∈ f, ∃ a b, p = ZFSet.pair a b) ∧
  ∀ a b₁ b₂, ZFSet.pair a b₁ ∈ f → ZFSet.pair a b₂ ∈ f → b₁ = b₂

theorem IsFunction.isFunc_dom_ran {f : ZFSet.{u}} (hf : IsFunction f) :
    ZFSet.IsFunc (dom f) (ran f) f := by
  refine ⟨fun p hp => ?_, fun a ha => ?_⟩
  · obtain ⟨a, b, rfl⟩ := hf.1 p hp
    exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hp⟩, mem_ran.mpr ⟨a, hp⟩⟩
  · obtain ⟨b, hb⟩ := mem_dom.mp ha
    exact ⟨b, hb, fun b' hb' => hf.2 a b' b hb' hb⟩

/-- A pair is in a set of pairs given by a relation exactly if its components are in the two sets
and are related. -/
theorem pair_mem_pairSep {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep R A B ↔ a ∈ A ∧ b ∈ B ∧ R a b := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩⟩
  rintro ⟨x, hx, y, hy, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hx, hy, h⟩

theorem isFunction_of_isFunc {x y f : ZFSet.{u}} (hf : ZFSet.IsFunc x y f) : IsFunction f := by
  refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
  · obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ⟨a, b, rfl⟩
  · have ha : a ∈ x := (ZFSet.pair_mem_prod.mp (hf.1 h₁)).1
    obtain ⟨w, _, huniq⟩ := hf.2 a ha
    exact (huniq b₁ h₁).trans (huniq b₂ h₂).symm

theorem dom_eq_of_isFunc {x y f : ZFSet.{u}} (hf : ZFSet.IsFunc x y f) : dom f = x := by
  ext a
  rw [mem_dom]
  constructor
  · rintro ⟨b, h⟩
    exact (ZFSet.pair_mem_prod.mp (hf.1 h)).1
  · intro ha
    obtain ⟨b, hb, _⟩ := hf.2 a ha
    exact ⟨b, hb⟩

/-- Function application `apply f a`: the unique `b` with `pair a b ∈ f`, or `∅` if `a ∉ dom f`. -/
def apply (f a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.sep (fun b => ZFSet.pair a b ∈ f) (ran f))

theorem apply_eq_of_mem {f a b : ZFSet.{u}} (hf : IsFunction f) (h : ZFSet.pair a b ∈ f) :
    apply f a = b := by
  unfold apply
  have heq : ZFSet.sep (fun w => ZFSet.pair a w ∈ f) (ran f) = {b} := by
    ext w
    rw [ZFSet.mem_sep, ZFSet.mem_singleton]
    exact ⟨fun ⟨_, hw⟩ => hf.2 a w b hw h, fun hw => ⟨mem_ran.mpr ⟨a, hw ▸ h⟩, hw ▸ h⟩⟩
  rw [heq, ZFSet.sUnion_singleton]

theorem apply_eq_empty_of_notMem_dom {f a : ZFSet.{u}} (h : a ∉ dom f) :
    apply f a = ∅ := by
  unfold apply
  have heq : ZFSet.sep (fun w => ZFSet.pair a w ∈ f) (ran f) = ∅ := by
    ext w
    simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false, not_and]
    intro _ hw
    exact h (mem_dom.mpr ⟨w, hw⟩)
  rw [heq, ZFSet.sUnion_empty]

theorem pair_apply_mem {f a : ZFSet.{u}} (hf : IsFunction f) (ha : a ∈ dom f) :
    ZFSet.pair a (apply f a) ∈ f := by
  obtain ⟨b, hb⟩ := mem_dom.mp ha
  rwa [apply_eq_of_mem hf hb]

theorem apply_mem {M : Set ZFSet.{u}} [TransitiveModel M] {f a : ZFSet.{u}}
    (hf : f ∈ M) (ha : a ∈ M) : apply f a ∈ M := by
  unfold apply
  have hP : Definable1 M (fun b => ZFSet.pair a b ∈ f) :=
    ((Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hf 0 1).spec
      ha).toDefinable
  exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable hP (ran_mem hf))

/-- Restriction of a ZFC relation/function `f` to a domain `a`. -/
def restrict (f a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ x ∈ a, ∃ y ∈ ran f, p = ZFSet.pair x y) f

theorem mem_restrict {f a p : ZFSet.{u}} :
    p ∈ restrict f a ↔ p ∈ f ∧ ∃ x ∈ a, ∃ y, p = ZFSet.pair x y := by
  unfold restrict
  rw [ZFSet.mem_sep]
  refine and_congr_right fun hp => ?_
  refine exists_congr fun x => and_congr_right fun _ => ?_
  exact ⟨fun ⟨y, _, hy⟩ => ⟨y, hy⟩, fun ⟨y, hy⟩ => ⟨y, mem_ran.mpr ⟨x, hy ▸ hp⟩, hy⟩⟩

theorem pair_mem_restrict {f a x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ restrict f a ↔ ZFSet.pair x y ∈ f ∧ x ∈ a := by
  rw [mem_restrict]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨x', hx', y', hpair⟩
    have ⟨hx, _⟩ := ZFSet.pair_inj.mp hpair
    exact hx ▸ hx'
  · intro hx
    exact ⟨x, hx, y, rfl⟩

theorem restrict_mem {M : Set ZFSet.{u}} [TransitiveModel M] {f a : ZFSet.{u}}
    (hf : f ∈ M) (ha : a ∈ M) : restrict f a ∈ M := by
  unfold restrict
  have hP : Definable1 M (fun p => ∃ x ∈ a, ∃ y ∈ ran f, p = ZFSet.pair x y) :=
    (Delta0Pred.bex_const TransitiveModel.trans ha
      (Delta0Pred.bex_const TransitiveModel.trans (ran_mem hf)
        (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2))).toDefinable
  exact TransitiveModel.sep_mem_of_definable hP hf

theorem isFunction_restrict {f a : ZFSet.{u}} (hf : IsFunction f) :
    IsFunction (restrict f a) := by
  refine ⟨fun p hp => hf.1 p (mem_restrict.mp hp).1, fun x b₁ b₂ h₁ h₂ =>
    hf.2 x b₁ b₂ (pair_mem_restrict.mp h₁).1 (pair_mem_restrict.mp h₂).1⟩

theorem dom_restrict {f a : ZFSet.{u}} : dom (restrict f a) = dom f ∩ a := by
  ext x
  simp [mem_dom, pair_mem_restrict]

theorem apply_restrict {f a x : ZFSet.{u}} (hf : IsFunction f) (hx : x ∈ dom f) (hxa : x ∈ a) :
    apply (restrict f a) x = apply f x :=
  apply_eq_of_mem (isFunction_restrict hf)
    (pair_mem_restrict.mpr ⟨pair_apply_mem hf hx, hxa⟩)

/-! ### `Δ₀` Definability of `dom`, `IsFunction`, `apply`, and `restrict` -/

namespace Delta0Pred

variable {M : Set ZFSet.{u}}

/-- `ρ a ∈ dom (ρ r)` is `Δ₀` (quantifying over `p ∈ ρ r` and `v ∈ p`, `b ∈ v`). -/
theorem mem_dom (hM : IsTransitiveClass M) (hne : M.Nonempty) (a r : ℕ) :
    Delta0Pred M (fun ρ => ρ a ∈ dom (ρ r)) := by
  have h : Delta0Pred M (fun ρ =>
      ∃ p ∈ ρ r, ∃ v ∈ p, ∃ b ∈ v, p = ZFSet.pair (ρ a) b) :=
    bex hM r (bex hM 0 (bex hM 0 (isPair hM hne (a + 3) 0 2)))
  refine h.of_iff fun ρ _ => ?_
  rw [Forcing.mem_dom]
  constructor
  · rintro ⟨p, hpr, _, _, b, _, rfl⟩
    exact ⟨b, hpr⟩
  · rintro ⟨b, hpr⟩
    exact ⟨ZFSet.pair (ρ a) b, hpr, {ρ a, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b,
      ZFSet.mem_pair.mpr (Or.inr rfl), rfl⟩

/-- `ρ d = dom (ρ r)` is `Δ₀`. -/
theorem isDom (hM : IsTransitiveClass M) (hne : M.Nonempty) (r d : ℕ) :
    Delta0Pred M (fun ρ => ρ d = dom (ρ r)) := by
  have h1 : Delta0Pred M (fun ρ => ∀ a ∈ ρ d, a ∈ dom (ρ r)) :=
    ball hM d (mem_dom hM hne 0 (r + 1))
  have h2 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ r, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ b ∈ v, p = ZFSet.pair a b → a ∈ ρ d) :=
    ball hM r (ball hM 0 (ball hM 0 (ball hM 2 (ball hM 0
      ((isPair hM hne 2 0 4).imp (mem hne 2 (d + 5)))))))
  refine (h1.and h2).of_iff fun ρ _ => ?_
  constructor
  · rintro ⟨hsub, hsup⟩
    ext a
    refine ⟨hsub a, fun ha => ?_⟩
    obtain ⟨b, hab⟩ := Forcing.mem_dom.mp ha
    exact hsup (ZFSet.pair a b) hab {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
      (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
      (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
  · intro heq
    refine ⟨fun a ha => heq ▸ ha, fun p hp _ _ a _ _ _ b _ hpeq => ?_⟩
    rw [heq, Forcing.mem_dom]
    exact ⟨b, hpeq ▸ hp⟩

/-- `IsFunction (ρ f)` is `Δ₀`. -/
theorem isFunction (hM : IsTransitiveClass M) (hne : M.Nonempty) (f : ℕ) :
    Delta0Pred M (fun ρ => IsFunction (ρ f)) := by
  have h1 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ f, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ b ∈ v, p = ZFSet.pair a b) :=
    ball hM f (bex hM 0 (bex hM 0 (bex hM 2 (bex hM 0 (isPair hM hne 2 0 4)))))
  have h2 : Delta0Pred M (fun ρ =>
      ∀ p₁ ∈ ρ f, ∀ u₁ ∈ p₁, ∀ a ∈ u₁, ∀ v₁ ∈ p₁, ∀ b₁ ∈ v₁,
        p₁ = ZFSet.pair a b₁ →
        ∀ p₂ ∈ ρ f, ∀ v₂ ∈ p₂, ∀ b₂ ∈ v₂, p₂ = ZFSet.pair a b₂ → b₁ = b₂) :=
    ball hM f (ball hM 0 (ball hM 0 (ball hM 2 (ball hM 0
      ((isPair hM hne 2 0 4).imp
        (ball hM (f + 5) (ball hM 0 (ball hM 0
          ((isPair hM hne 5 0 2).imp (eq hne 3 0))))))))))
  refine (h1.and h2).of_iff fun ρ _ => ?_
  unfold IsFunction
  refine and_congr ?_ ?_
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    constructor
    · rintro ⟨_, _, a, _, _, _, b, _, h⟩; exact ⟨a, b, h⟩
    · rintro ⟨a, b, rfl⟩
      exact ⟨{a}, ZFSet.mem_pair.mpr (Or.inl rfl), a, ZFSet.mem_singleton.mpr rfl,
        {a, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b, ZFSet.mem_pair.mpr (Or.inr rfl), rfl⟩
  · constructor
    · intro h a b₁ b₂ hp₁ hp₂
      exact h (ZFSet.pair a b₁) hp₁ {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
        (ZFSet.mem_singleton.mpr rfl) {a, b₁} (ZFSet.mem_pair.mpr (Or.inr rfl)) b₁
        (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl (ZFSet.pair a b₂) hp₂
        {a, b₂} (ZFSet.mem_pair.mpr (Or.inr rfl)) b₂ (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl
    · intro h p₁ hp₁ _ _ a _ _ _ b₁ _ heq₁ p₂ hp₂ _ _ b₂ _ heq₂
      exact h a b₁ b₂ (heq₁ ▸ hp₁) (heq₂ ▸ hp₂)

/-- `ρ g = restrict (ρ f) (ρ a)` is `Δ₀`. -/
theorem isRestrict (hM : IsTransitiveClass M) (hne : M.Nonempty) (f a g : ℕ) :
    Delta0Pred M (fun ρ => ρ g = restrict (ρ f) (ρ a)) := by
  have h1 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ g, p ∈ ρ f ∧ ∃ x ∈ ρ a, ∃ v ∈ p, ∃ y ∈ v, p = ZFSet.pair x y) :=
    ball hM g ((mem hne 0 (f + 1)).and
      (bex hM (a + 1) (bex hM 1 (bex hM 0 (isPair hM hne 2 0 3)))))
  have h2 : Delta0Pred M (fun ρ =>
      ∀ p ∈ ρ f, (∃ x ∈ ρ a, ∃ v ∈ p, ∃ y ∈ v, p = ZFSet.pair x y) → p ∈ ρ g) :=
    ball hM f ((bex hM (a + 1) (bex hM 1 (bex hM 0 (isPair hM hne 2 0 3)))).imp
      (mem hne 0 (g + 1)))
  refine (h1.and h2).of_iff fun ρ _ => ?_
  have haux : ∀ p, (∃ x ∈ ρ a, ∃ v ∈ p, ∃ y ∈ v, p = ZFSet.pair x y) ↔
      ∃ x ∈ ρ a, ∃ y, p = ZFSet.pair x y := by
    intro p
    refine exists_congr fun x => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, y, _, h⟩ => ⟨y, h⟩, fun ⟨y, h⟩ =>
      ⟨{x, y}, h ▸ ZFSet.mem_pair.mpr (Or.inr rfl), y, ZFSet.mem_pair.mpr (Or.inr rfl), h⟩⟩
  constructor
  · rintro ⟨hfwd, hbwd⟩
    ext p
    rw [mem_restrict, ← haux]
    exact ⟨hfwd p, fun ⟨hpf, hx⟩ => hbwd p hpf hx⟩
  · intro heq
    refine ⟨fun p hp => ?_, fun p hpf hx => ?_⟩
    · rw [heq, mem_restrict] at hp
      exact ⟨hp.1, (haux p).mpr hp.2⟩
    · rw [heq, mem_restrict]
      exact ⟨hpf, (haux p).mp hx⟩

end Delta0Pred

/-! ### Constructing Functions in `M` by Definable Replacement -/

/-- Given a domain `a ∈ M` and a definable class function `F` mapping `a` into `M`,
the graph `{(x, F x) | x ∈ a}` belongs to `M`. -/
theorem mkFuncIn_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {a : ZFSet.{u}} (ha : a ∈ M) {F : ZFSet.{u} → ZFSet.{u}}
    (hFM : ∀ x ∈ a, F x ∈ M)
    (hDef : Definable2 M (fun x y => y = F x)) :
    ∃ f ∈ M, IsFunction f ∧ dom f = a ∧ ∀ x ∈ a, apply f x = F x := by
  let Q : ZFSet.{u} → ZFSet.{u} → Prop :=
    fun x p => ∃ y ∈ M, p = ZFSet.pair x y ∧ y = F x
  have hQDef : Definable2 M Q := by
    have h1 : DefinablePred M (fun ρ =>
        ρ 2 = ZFSet.pair (ρ 1) (ρ 0) ∧ ρ 0 = F (ρ 1)) :=
      (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2).toDefinable.and
        (hDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))
    exact DefinablePred.ex h1
  have hfun : ∀ x ∈ a, ∃! p, p ∈ M ∧ Q x p := by
    intro x hx
    refine ⟨ZFSet.pair x (F x), ⟨TransitiveModel.pair_mem (TransitiveModel.trans ha hx) (hFM x hx),
      F x, hFM x hx, rfl, rfl⟩, ?_⟩
    rintro p ⟨_, y, _, rfl, rfl⟩
    rfl
  obtain ⟨f, hfM, hf⟩ := TransitiveModel.replacement_of_definable hQDef ha hfun
  have hmem : ∀ p, p ∈ f ↔ ∃ x ∈ a, p = ZFSet.pair x (F x) := by
    intro p
    rw [hf]
    constructor
    · rintro ⟨_, x, hx, y, _, rfl, rfl⟩
      exact ⟨x, hx, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨TransitiveModel.pair_mem (TransitiveModel.trans ha hx) (hFM x hx),
        x, hx, F x, hFM x hx, rfl, rfl⟩
  have hIsFunc : IsFunction f := by
    refine ⟨fun p hp => ?_, fun x b₁ b₂ h₁ h₂ => ?_⟩
    · obtain ⟨x, _, rfl⟩ := (hmem p).mp hp
      exact ⟨x, F x, rfl⟩
    · obtain ⟨x₁, _, h1⟩ := (hmem _).mp h₁
      obtain ⟨x₂, _, h2⟩ := (hmem _).mp h₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rfl
  refine ⟨f, hfM, hIsFunc, ?_, fun x hx => apply_eq_of_mem hIsFunc ((hmem _).mpr ⟨x, hx, rfl⟩)⟩
  ext x
  rw [mem_dom]
  constructor
  · rintro ⟨b, hb⟩
    obtain ⟨x', hx', hpair⟩ := (hmem _).mp hb
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpair
    exact hx'
  · intro hx
    exact ⟨F x, (hmem _).mpr ⟨x, hx, rfl⟩⟩

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Mostowski
section _Consolidated_002

/-!
# Mostowski Collapse and Existence of Countable Transitive Models of ZFC

This file constructs a concrete countable transitive model of ZFC (`CTM`) inside `ZFSet.{u}`:

1. Equip `ZFSet.{u}` with a `FirstOrder.Language` structure `setLang` having one binary
   relation `∈`.
2. Translate `ZFFormula` to `setLang.BoundedFormula`, so any `setLang.ElementarySubstructure` of
   `ZFSet.{u}` preserves `Realize` for every `ZFFormula`.
3. Apply Mathlib's Downward Löwenheim–Skolem theorem to get a countable `S ⪯ ZFSet.{u}`.
4. Apply the **Mostowski Collapse** `mostowskiCollapse S` to obtain a countable transitive subset
   `M = mostowskiCollapse S '' S` isomorphic to `(S, ∈)`, and transfer all ZFC axioms to `M`.

This yields `Nonempty CTM.{u}` with no additional axioms beyond Lean's standard foundations.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open FirstOrder FirstOrder.Language ZFFormula
open scoped Cardinal

/-! ### First-order language of set theory in `Mathlib.ModelTheory` -/

/-- The first-order language of set theory: no function symbols and a single binary relation `∈`. -/
def setLang : Language.{0, 0} where
  Functions _ := Empty
  Relations
    | 2 => Unit
    | _ => Empty

/-- The binary membership relation symbol in `setLang`. -/
def setLang.memRel : setLang.Relations 2 := ()

/-- Standard `setLang`-structure on `ZFSet.{u}`, interpreting `memRel` as `∈`. -/
instance instSetLangStructureZFSet : setLang.Structure ZFSet.{u} where
  funMap f := Empty.elim f
  RelMap {n} r xs :=
    match n, r with
    | 2, () => xs 0 ∈ xs 1

theorem setLang_card_le_aleph0 : setLang.card ≤ Cardinal.aleph0 := by
  rw [Language.card]
  have hF : (Σ n, setLang.Functions n) ≃ Empty :=
    ⟨fun ⟨_, f⟩ => Empty.elim f, Empty.elim, fun ⟨_, f⟩ => Empty.elim f, fun e => Empty.elim e⟩
  have hR : (Σ n, setLang.Relations n) ≃ Unit :=
    ⟨fun _ => (), fun _ => ⟨2, ()⟩, fun ⟨n, r⟩ => by
        rcases n with _ | _ | _ | n
        · exact Empty.elim r
        · exact Empty.elim r
        · cases r; rfl
        · exact Empty.elim r,
      fun () => rfl⟩
  have hSym : setLang.Symbols ≃ Unit :=
    (hF.sumCongr hR).trans (Equiv.emptySum Empty Unit)
  rw [Cardinal.mk_congr hSym, Cardinal.mk_punit]
  exact Cardinal.one_le_aleph0

/-! ### Translation from `ZFFormula` to `setLang.BoundedFormula` -/

/-- Convert a de Bruijn index `i` in `ZFFormula` (with `n` bound variables in scope and `m + 1`
free variable slots) into a `setLang.Term (Fin (m + 1) ⊕ Fin n)`. -/
def varTerm (m n i : ℕ) : setLang.Term (Fin (m + 1) ⊕ Fin n) :=
  if h : i < n then
    Term.var (Sum.inr ⟨n - 1 - i, by omega⟩)
  else if h' : i - n < m + 1 then
    Term.var (Sum.inl ⟨i - n, h'⟩)
  else
    Term.var (Sum.inl ⟨0, Nat.zero_lt_succ m⟩)

/-- Translate a `ZFFormula` into a `setLang.BoundedFormula (Fin (m + 1)) n`. -/
def toBoundedFormula (m : ℕ) : ∀ (n : ℕ), ZFFormula → setLang.BoundedFormula (Fin (m + 1)) n
  | n, .mem i j =>
      setLang.memRel.boundedFormula ![varTerm m n i, varTerm m n j]
  | n, .eq i j =>
      (varTerm m n i).bdEqual (varTerm m n j)
  | n, .not φ => (toBoundedFormula m n φ).not
  | n, .and φ ψ => (toBoundedFormula m n φ) ⊓ (toBoundedFormula m n ψ)
  | n, .ex φ => ∃' (toBoundedFormula m (n + 1) φ)

private theorem realize_varTerm_substructure {S : setLang.Substructure ZFSet.{u}}
    {m n i : ℕ} (hi : i < m + 1 + n)
    {v : Fin (m + 1) → S} {xs : Fin n → S} {ρ : ℕ → ZFSet.{u}}
    (hxs : ∀ j (hj : j < n), ρ j = (xs ⟨n - 1 - j, by omega⟩).val)
    (hv : ∀ j (hj₁ : n ≤ j) (hj₂ : j < m + 1 + n), ρ j = (v ⟨j - n, by omega⟩).val) :
    ((varTerm m n i).realize (Sum.elim v xs)).val = ρ i := by
  unfold varTerm
  split_ifs with h₁ h₂
  · simp only [Term.realize_var, Sum.elim_inr]
    exact (hxs i h₁).symm
  · simp only [Term.realize_var, Sum.elim_inl]
    exact (hv i (by omega) hi).symm
  · omega

private theorem realize_toBoundedFormula_substructure {S : setLang.Substructure ZFSet.{u}}
    {m : ℕ} :
    ∀ {n : ℕ} (φ : ZFFormula), φ.freeBound ≤ m + 1 + n →
      ∀ {v : Fin (m + 1) → S} {xs : Fin n → S} {ρ : ℕ → ZFSet.{u}},
      (∀ j (hj : j < n), ρ j = (xs ⟨n - 1 - j, by omega⟩).val) →
      (∀ j (hj₁ : n ≤ j) (hj₂ : j < m + 1 + n), ρ j = (v ⟨j - n, by omega⟩).val) →
      ((toBoundedFormula m n φ).Realize v xs ↔ Realize (S : Set ZFSet.{u}) φ ρ)
  | n, .mem i j, hbd, v, xs, ρ, hxs, hv => by
    have hi : i < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self i)
      ((le_max_left _ _).trans hbd)
    have hj : j < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self j)
      ((le_max_right _ _).trans hbd)
    simp only [toBoundedFormula, BoundedFormula.realize_rel, realize_mem]
    change (((varTerm m n i).realize (Sum.elim v xs)).val ∈
      ((varTerm m n j).realize (Sum.elim v xs)).val) ↔ ρ i ∈ ρ j
    rw [realize_varTerm_substructure hi hxs hv, realize_varTerm_substructure hj hxs hv]
  | n, .eq i j, hbd, v, xs, ρ, hxs, hv => by
    have hi : i < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self i)
      ((le_max_left _ _).trans hbd)
    have hj : j < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self j)
      ((le_max_right _ _).trans hbd)
    simp only [toBoundedFormula, BoundedFormula.realize_bdEqual, realize_eq]
    rw [Subtype.ext_iff, realize_varTerm_substructure hi hxs hv,
      realize_varTerm_substructure hj hxs hv]
  | n, .not φ, hbd, _, _, _, hxs, hv => by
    simp only [toBoundedFormula, BoundedFormula.realize_not, realize_not]
    exact not_congr (realize_toBoundedFormula_substructure φ hbd hxs hv)
  | n, .and φ ψ, hbd, _, _, _, hxs, hv => by
    simp only [toBoundedFormula, BoundedFormula.realize_inf, realize_and]
    exact and_congr
      (realize_toBoundedFormula_substructure φ ((le_max_left _ _).trans hbd) hxs hv)
      (realize_toBoundedFormula_substructure ψ ((le_max_right _ _).trans hbd) hxs hv)
  | n, .ex φ, hbd, v, xs, ρ, hxs, hv => by
    have hbd' : φ.freeBound ≤ m + 1 + (n + 1) := by
      simp only [freeBound] at hbd
      omega
    simp only [toBoundedFormula, BoundedFormula.realize_ex, realize_ex]
    constructor
    · rintro ⟨a, ha⟩
      refine ⟨a.val, a.property, ?_⟩
      refine (realize_toBoundedFormula_substructure φ hbd' (v := v) (xs := Fin.snoc xs a)
        (ρ := envCons a.val ρ) ?_ ?_).mp ha
      · intro j hj
        cases j with
        | zero =>
          have hidx : (⟨n + 1 - 1 - 0, by omega⟩ : Fin (n + 1)) = Fin.last n := by
            ext; simp
          rw [hidx, Fin.snoc_last]; rfl
        | succ j =>
          have hidx : (⟨n + 1 - 1 - (j + 1), by omega⟩ : Fin (n + 1)) =
              Fin.castSucc ⟨n - 1 - j, by omega⟩ := by
            ext; simp; omega
          rw [hidx, Fin.snoc_castSucc, envCons_succ]
          exact hxs j (by omega)
      · intro j hj₁ hj₂
        cases j with
        | zero => omega
        | succ j =>
          have hidx : (⟨j + 1 - (n + 1), by omega⟩ : Fin (m + 1)) = ⟨j - n, by omega⟩ := by
            ext; simp
          rw [hidx, envCons_succ]
          exact hv j (by omega) (by omega)
    · rintro ⟨x, hxS, hx⟩
      refine ⟨⟨x, hxS⟩, ?_⟩
      refine (realize_toBoundedFormula_substructure φ hbd' (v := v) (xs := Fin.snoc xs ⟨x, hxS⟩)
        (ρ := envCons x ρ) ?_ ?_).mpr hx
      · intro j hj
        cases j with
        | zero =>
          have hidx : (⟨n + 1 - 1 - 0, by omega⟩ : Fin (n + 1)) = Fin.last n := by
            ext; simp
          rw [hidx, Fin.snoc_last]; rfl
        | succ j =>
          have hidx : (⟨n + 1 - 1 - (j + 1), by omega⟩ : Fin (n + 1)) =
              Fin.castSucc ⟨n - 1 - j, by omega⟩ := by
            ext; simp; omega
          rw [hidx, Fin.snoc_castSucc, envCons_succ]
          exact hxs j (by omega)
      · intro j hj₁ hj₂
        cases j with
        | zero => omega
        | succ j =>
          have hidx : (⟨j + 1 - (n + 1), by omega⟩ : Fin (m + 1)) = ⟨j - n, by omega⟩ := by
            ext; simp
          rw [hidx, envCons_succ]
          exact hv j (by omega) (by omega)

/-- An elementary `setLang`-substructure `S ⪯ ZFSet.{u}` preserves `Realize` for every
`ZFFormula` on assignments taking values in `S`. -/
theorem realize_elementarySubstructure_iff
    (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ (S : Set ZFSet.{u})) :
    Realize (S : Set ZFSet.{u}) φ ρ ↔ Realize Set.univ φ ρ := by
  let m := φ.freeBound
  let vS : Fin (m + 1) → S := fun i => ⟨ρ i.val, hρ i.val⟩
  let vTop : Fin (m + 1) → (⊤ : setLang.Substructure ZFSet.{u}) :=
    fun i => ⟨ρ i.val, Set.mem_univ _⟩
  have hS : (toBoundedFormula m 0 φ).Realize vS Fin.elim0 ↔ Realize (S : Set ZFSet.{u}) φ ρ :=
    realize_toBoundedFormula_substructure (S := (S : setLang.Substructure ZFSet.{u}))
      φ (by omega) (fun _ hj => (Nat.not_lt_zero _ hj).elim) (fun j _ _ => rfl)
  have hTop : (toBoundedFormula m 0 φ).Realize vTop Fin.elim0 ↔ Realize Set.univ φ ρ :=
    realize_toBoundedFormula_substructure (S := (⊤ : setLang.Substructure ZFSet.{u}))
      φ (by omega) (fun _ hj => (Nat.not_lt_zero _ hj).elim) (fun j _ _ => rfl)
  have hTop_eq : (toBoundedFormula m 0 φ).Realize (Subtype.val ∘ vS) Fin.elim0 ↔
      (toBoundedFormula m 0 φ).Realize vTop Fin.elim0 := by
    change Formula.Realize (toBoundedFormula m 0 φ) (Subtype.val ∘ vS) ↔
      Formula.Realize (toBoundedFormula m 0 φ) vTop
    have h := Substructure.realize_formula_top (L := setLang) (M := ZFSet.{u})
      (φ := toBoundedFormula m 0 φ) (v := vTop)
    exact h.symm
  have hElem : (toBoundedFormula m 0 φ).Realize (Subtype.val ∘ vS) Fin.elim0 ↔
      (toBoundedFormula m 0 φ).Realize vS Fin.elim0 :=
    S.isElementary (toBoundedFormula m 0 φ) vS
  rw [← hS, ← hElem, hTop_eq, hTop]

/-! ### Mostowski Collapse -/

/-- A subset `S ⊆ ZFSet.{u}` is extensional if distinct elements of `S` differ on some
element of `S`. -/
def IsExtensionalIn (S : Set ZFSet.{u}) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, (∀ z ∈ S, z ∈ x ↔ z ∈ y) → x = y

/-- Auxiliary `Small` instance for the subset of elements of `x` belonging to `S`. -/
instance small_mem_and (S : Set ZFSet.{u}) (x : ZFSet.{u}) :
    Small.{u} { y : ZFSet.{u} // y ∈ x ∧ y ∈ S } :=
  small_of_injective (f := fun y : { y : ZFSet.{u} // y ∈ x ∧ y ∈ S } =>
    (⟨y.val, y.property.1⟩ : x)) (fun _ _ h => Subtype.ext (Subtype.mk.inj h))

/-- The Mostowski collapse of `x` relative to a class `S ⊆ ZFSet.{u}`:
`π(x) = { π(y) | y ∈ x ∧ y ∈ S }`. -/
def mostowskiCollapse (S : Set ZFSet.{u}) (x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun y : { y : ZFSet.{u} // y ∈ x ∧ y ∈ S } => mostowskiCollapse S y.val)
termination_by x
decreasing_by exact y.property.1

theorem mem_mostowskiCollapse {S : Set ZFSet.{u}} {x z : ZFSet.{u}} :
    z ∈ mostowskiCollapse S x ↔ ∃ y ∈ S, y ∈ x ∧ mostowskiCollapse S y = z := by
  rw [mostowskiCollapse, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨y, hyx, hyS⟩, rfl⟩
    exact ⟨y, hyS, hyx, rfl⟩
  · rintro ⟨y, hyS, hyx, rfl⟩
    exact ⟨⟨y, hyx, hyS⟩, rfl⟩

/-- On an extensional class `S`, the Mostowski collapse is injective. -/
theorem mostowskiCollapse_injOn {S : Set ZFSet.{u}} (hS : IsExtensionalIn S) :
    Set.InjOn (mostowskiCollapse S) S := by
  intro x hxS
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro y hyS heq
    apply hS x hxS y hyS
    intro z hzS
    constructor
    · intro hzx
      have hmem : mostowskiCollapse S z ∈ mostowskiCollapse S y := by
        rw [← heq, mem_mostowskiCollapse]
        exact ⟨z, hzS, hzx, rfl⟩
      rw [mem_mostowskiCollapse] at hmem
      obtain ⟨w, hwS, hwy, hwz⟩ := hmem
      have hzw : z = w := ih z hzx hzS hwS hwz.symm
      exact hzw ▸ hwy
    · intro hzy
      have hmem : mostowskiCollapse S z ∈ mostowskiCollapse S x := by
        rw [heq, mem_mostowskiCollapse]
        exact ⟨z, hzS, hzy, rfl⟩
      rw [mem_mostowskiCollapse] at hmem
      obtain ⟨w, hwS, hwx, hwz⟩ := hmem
      have hwz' : w = z := ih w hwx hwS hzS hwz
      exact hwz' ▸ hwx

/-- On an extensional class `S`, the Mostowski collapse is an `∈`-isomorphism. -/
theorem mostowskiCollapse_mem_iff {S : Set ZFSet.{u}} (hS : IsExtensionalIn S)
    {x y : ZFSet.{u}} (hx : x ∈ S) :
    mostowskiCollapse S x ∈ mostowskiCollapse S y ↔ x ∈ y := by
  rw [mem_mostowskiCollapse]
  constructor
  · rintro ⟨w, hwS, hwy, hwx⟩
    have heq : w = x := mostowskiCollapse_injOn hS hwS hx hwx
    exact heq ▸ hwy
  · intro hxy
    exact ⟨x, hx, hxy, rfl⟩

/-- The image of any class under its Mostowski collapse is transitive. -/
theorem isTransitiveClass_mostowskiCollapse_image (S : Set ZFSet.{u}) :
    IsTransitiveClass (mostowskiCollapse S '' S) := by
  rintro u v ⟨x, _, rfl⟩ hvu
  rw [mem_mostowskiCollapse] at hvu
  obtain ⟨y, hyS, _, rfl⟩ := hvu
  exact ⟨y, hyS, rfl⟩

/-- The Mostowski collapse of an extensional class preserves satisfaction of every `ZFFormula`. -/
theorem realize_mostowskiCollapse_image {S : Set ZFSet.{u}} (hS : IsExtensionalIn S)
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ S) :
    Realize (mostowskiCollapse S '' S) φ (mostowskiCollapse S ∘ ρ) ↔ Realize S φ ρ := by
  induction φ generalizing ρ with
  | mem i j =>
    exact mostowskiCollapse_mem_iff hS (hρ i)
  | eq i j =>
    exact (mostowskiCollapse_injOn hS).eq_iff (hρ i) (hρ j)
  | not φ ih =>
    exact not_congr (ih ρ hρ)
  | and φ ψ ih₁ ih₂ =>
    exact and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
  | ex φ ih =>
    simp only [realize_ex]
    constructor
    · rintro ⟨u, ⟨x, hxS, rfl⟩, hu⟩
      refine ⟨x, hxS, ?_⟩
      have hcomp : envCons (mostowskiCollapse S x) (mostowskiCollapse S ∘ ρ) =
          mostowskiCollapse S ∘ envCons x ρ := by
        funext i; cases i <;> rfl
      rw [hcomp] at hu
      exact (ih (envCons x ρ) (fun i => by
        cases i with | zero => exact hxS | succ i => exact hρ i)).mp hu
    · rintro ⟨x, hxS, hx⟩
      refine ⟨mostowskiCollapse S x, ⟨x, hxS, rfl⟩, ?_⟩
      have hcomp : envCons (mostowskiCollapse S x) (mostowskiCollapse S ∘ ρ) =
          mostowskiCollapse S ∘ envCons x ρ := by
        funext i; cases i <;> rfl
      rw [hcomp]
      exact (ih (envCons x ρ) (fun i => by
        cases i with | zero => exact hxS | succ i => exact hρ i)).mpr hx

/-! ### Characterizing `ω` by a `Δ₀` Formula -/

/-- `Δ₀` formula characterizing the von Neumann ordinal `ω`: an ordinal containing `∅`, closed
under successor, every element of which is either `∅` or a successor. -/
def ZFFormula.isOmega (w : ℕ) : ZFFormula :=
  .and (isOrdinal w)
    (.and (bex w (isEmpty 0))
      (.and (ball w (bex (w + 1) (isSucc 1 0)))
        (ball w ((isEmpty 0).or (bex (w + 1) (isSucc 0 1))))))

theorem ZFFormula.isDelta0_isOmega (w : ℕ) : IsDelta0Formula (isOmega w) :=
  .and (isDelta0_isOrdinal w)
    (.and (.bex w (isDelta0_isEmpty 0))
      (.and (.ball w (.bex _ (isDelta0_isSucc 1 0)))
        (.ball w (.or (isDelta0_isEmpty 0) (.bex _ (isDelta0_isSucc 0 1))))))

/-- The `n`-th finite von Neumann ordinal as a `ZFSet.{u}`. -/
def natToZF : ℕ → ZFSet.{u}
  | 0 => ∅
  | n + 1 => insert (natToZF n) (natToZF n)

private theorem natToZF_eq_ofNat (n : ℕ) : natToZF.{u} n = ZFSet.mk (PSet.ofNat n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [natToZF, ih, PSet.ofNat]
    rfl

private theorem mem_omega_iff_exists_natToZF {x : ZFSet.{u}} :
    x ∈ ZFSet.omega ↔ ∃ n : ℕ, x = natToZF n := by
  induction x using Quotient.inductionOn with
  | _ x =>
    constructor
    · rintro ⟨⟨n⟩, h⟩
      exact ⟨n, (ZFSet.sound h).trans (natToZF_eq_ofNat n).symm⟩
    · rintro ⟨n, h⟩
      rw [h, natToZF_eq_ofNat]
      exact ⟨⟨n⟩, PSet.Equiv.rfl⟩

private theorem isOrdinal_natToZF (n : ℕ) : ZFSet.IsOrdinal (natToZF.{u} n) := by
  induction n with
  | zero => exact ZFSet.isOrdinal_empty
  | succ n ih => exact ZFSet.isOrdinal_succ ih

theorem isOrdinal_omega : ZFSet.IsOrdinal (ZFSet.omega.{u}) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨fun y hy => ?_, fun y hy => ?_⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff_exists_natToZF.mp hy
    clear hy
    induction n with
    | zero => exact ZFSet.empty_subset _
    | succ n ih =>
      intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzn
      · exact mem_omega_iff_exists_natToZF.mpr ⟨n, rfl⟩
      · exact ih hzn
  · obtain ⟨n, rfl⟩ := mem_omega_iff_exists_natToZF.mp hy
    exact isOrdinal_natToZF n

theorem realize_isOmega_iff {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {w : ℕ} {ρ : ℕ → ZFSet.{u}} (hw : ρ w ∈ M) :
    Realize M (isOmega w) ρ ↔ ρ w = ZFSet.omega := by
  rw [isOmega, realize_and, realize_and, realize_and,
    realize_isOrdinal hM hw,
    realize_bex_of_transitive hM hw,
    realize_ball_of_transitive hM hw,
    realize_ball_of_transitive hM hw]
  constructor
  · rintro ⟨_, ⟨z, hzw, hz0⟩, hsucc, hcases⟩
    rw [realize_isEmpty hM (hM hw hzw)] at hz0
    simp only [envCons_zero] at hz0
    have h0 : (∅ : ZFSet.{u}) ∈ ρ w := hz0 ▸ hzw
    have hsub : ZFSet.omega ⊆ ρ w := by
      intro x hx
      obtain ⟨n, rfl⟩ := mem_omega_iff_exists_natToZF.mp hx
      clear hx
      induction n with
      | zero => exact h0
      | succ n ih =>
        have hstep := hsucc (natToZF n) ih
        rw [realize_bex_of_transitive hM (by simpa using hw)] at hstep
        obtain ⟨s, hsw, hs⟩ := hstep
        rw [realize_isSucc hM (x := 1) (y := 0) (by simpa using hM hw ih) (hM hw hsw)] at hs
        simp only [envCons_zero, envCons_succ] at hs
        change insert (natToZF n) (natToZF n) ∈ ρ w
        exact hs ▸ hsw
    have hsup : ρ w ⊆ ZFSet.omega := by
      intro x hx
      induction x using ZFSet.inductionOn with
      | h x ih =>
        have hc := hcases x hx
        rw [realize_or, realize_isEmpty hM (hM hw hx),
          realize_bex_of_transitive hM (by simpa using hw)] at hc
        simp only [envCons_zero] at hc
        rcases hc with rfl | ⟨k, hkw, hk⟩
        · exact ZFSet.omega_zero
        · rw [realize_isSucc hM (x := 0) (y := 1) (hM hw hkw) (by simpa using hM hw hx)] at hk
          simp only [envCons_zero, envCons_succ] at hk
          have hkx : k ∈ x := by rw [hk]; exact ZFSet.mem_insert k k
          rw [hk]
          exact ZFSet.omega_succ (ih k hkx hkw)
    exact le_antisymm hsup hsub
  · intro heq
    refine ⟨heq ▸ isOrdinal_omega, ⟨∅, heq ▸ ZFSet.omega_zero, ?_⟩, ?_, ?_⟩
    · rw [realize_isEmpty hM (hM hw (heq ▸ ZFSet.omega_zero))]
      rfl
    · intro n hn
      rw [realize_bex_of_transitive hM (by simpa using hw)]
      have hns : insert n n ∈ ρ w := heq ▸ ZFSet.omega_succ (heq ▸ hn)
      refine ⟨insert n n, hns, ?_⟩
      rw [realize_isSucc hM (x := 1) (y := 0) (by simpa using hM hw hn) (hM hw hns)]
      rfl
    · intro n hn
      rw [realize_or, realize_isEmpty hM (hM hw hn),
        realize_bex_of_transitive hM (by simpa using hw)]
      obtain ⟨k, rfl⟩ := mem_omega_iff_exists_natToZF.mp (heq ▸ hn)
      cases k with
      | zero => exact Or.inl rfl
      | succ k =>
        right
        have hkw : natToZF k ∈ ρ w := heq ▸ mem_omega_iff_exists_natToZF.mpr ⟨k, rfl⟩
        refine ⟨natToZF k, hkw, ?_⟩
        rw [realize_isSucc hM (x := 0) (y := 1) (hM hw hkw) (by simpa using hM hw hn)]
        rfl

/-! ### Transfer of ZFC Axioms to the Mostowski Collapse of an Elementary Substructure -/

/-- An elementary substructure `S ⪯ ZFSet.{u}` is extensional. -/
theorem isExtensionalIn_elementarySubstructure
    (S : setLang.ElementarySubstructure ZFSet.{u}) :
    IsExtensionalIn (S : Set ZFSet.{u}) := by
  intro x hx y hy hxy
  let extF : ZFFormula :=
    (ZFFormula.all ((ZFFormula.mem 0 1).iff (ZFFormula.mem 0 2))).imp (.eq 0 1)
  have hρ : ∀ i, envOfList [x, y] i ∈ (S : Set ZFSet.{u}) := by
    intro i
    rcases i with _ | _ | i
    · exact hx
    · exact hy
    · have h0 : Realize Set.univ (.ex (isEmpty 0)) (fun _ => x) :=
        ⟨∅, trivial, (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
      rw [← realize_elementarySubstructure_iff S _ _ (fun _ => hx)] at h0
      obtain ⟨e, heS, he0⟩ := h0
      have he_eq : e = ∅ := by
        have h' := (realize_elementarySubstructure_iff S (isEmpty 0) (envCons e (fun _ => x))
          (fun i => by cases i <;> assumption)).mp he0
        exact (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mp h'
      change ∅ ∈ (S : Set ZFSet.{u})
      rw [← he_eq]
      exact heS
  have huniv : Realize Set.univ extF (envOfList [x, y]) := by
    simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
      envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    intro h
    exact ZFSet.ext fun z => h z trivial
  rw [← realize_elementarySubstructure_iff S extF (envOfList [x, y]) hρ] at huniv
  simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
    envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ] at huniv
  exact huniv hxy

private theorem mostowski_transfer
    (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ ρ' : ℕ → ZFSet.{u},
      (∀ i, ρ' i ∈ (S : Set ZFSet.{u})) ∧
      (∀ i, mostowskiCollapse (S : Set ZFSet.{u}) (ρ' i) = ρ i) ∧
      (Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ ρ ↔
        Realize Set.univ φ ρ') := by
  let Sc : Set ZFSet.{u} := (S : Set ZFSet.{u})
  let π := mostowskiCollapse Sc
  have hExt : IsExtensionalIn Sc := isExtensionalIn_elementarySubstructure S
  let ρ' : ℕ → ZFSet.{u} := fun i => Classical.choose (hρ i)
  have hρ'S : ∀ i, ρ' i ∈ Sc := fun i => (Classical.choose_spec (hρ i)).1
  have hρ'eq : ∀ i, π (ρ' i) = ρ i := fun i => (Classical.choose_spec (hρ i)).2
  have hcomp : π ∘ ρ' = ρ := funext hρ'eq
  refine ⟨ρ', hρ'S, hρ'eq, ?_⟩
  rw [← hcomp, realize_mostowskiCollapse_image hExt φ ρ' hρ'S,
    realize_elementarySubstructure_iff S φ ρ' hρ'S]

private theorem mostowski_separation (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (a : ZFSet.{u}) (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ b ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ∀ x : ZFSet.{u}, x ∈ b ↔
        x ∈ a ∧ Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
          (envCons x ρ) := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let sepF : ZFFormula :=
    .ex (.all ((ZFFormula.mem 0 1).iff
      (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | n + 1 => n + 3)))))
  have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by
    cases i with | zero => exact ha | succ i => exact hρ i
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S sepF (envCons a ρ) hρa
  have huniv : Realize Set.univ sepF ρ' := by
    refine ⟨ZFSet.sep (fun x => Realize Set.univ φ (envCons x (fun i => ρ' (i + 1))))
      (ρ' 0), trivial, ?_⟩
    rw [realize_all]
    intro x _
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    refine and_congr_right fun _ => ?_
    refine realize_congr fun i _ => ?_
    cases i <;> rfl
  obtain ⟨b, hbM, hb⟩ := hiff.mpr huniv
  rw [realize_all] at hb
  refine ⟨b, hbM, fun x => ?_⟩
  constructor
  · intro hxb
    have hxM : x ∈ M := hTrans hbM hxb
    have hx := hb x hxM
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
    have hcongr : Realize M φ (envCons x (envCons b (envCons a ρ)) ∘
        fun | 0 => 0 | n + 1 => n + 3) ↔ Realize M φ (envCons x ρ) :=
      realize_congr fun i _ => by cases i <;> rfl
    rw [hcongr] at hx
    exact hx.mp hxb
  · rintro ⟨hxa, hφx⟩
    have hxM : x ∈ M := hTrans ha hxa
    have hx := hb x hxM
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
    have hcongr : Realize M φ (envCons x (envCons b (envCons a ρ)) ∘
        fun | 0 => 0 | n + 1 => n + 3) ↔ Realize M φ (envCons x ρ) :=
      realize_congr fun i _ => by cases i <;> rfl
    rw [hcongr] at hx
    exact hx.mpr ⟨hxa, hφx⟩

private theorem mostowski_collection (S : setLang.ElementarySubstructure ZFSet.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (a : ZFSet.{u}) (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    (hex : ∀ x ∈ a, ∃ y ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
        (envCons x (envCons y ρ))) :
    ∃ b ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ∀ x ∈ a, ∃ y ∈ b,
        Realize (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) φ
          (envCons x (envCons y ρ)) := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let antF : ZFFormula :=
    ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 3)))
  let consF : ZFFormula :=
    .ex (ball 1 (bex 1 (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4))))
  have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by
    cases i with | zero => exact ha | succ i => exact hρ i
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (antF.imp consF) (envCons a ρ) hρa
  have huniv : Realize Set.univ (antF.imp consF) ρ' := by
    rw [realize_imp]
    intro hant
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial] at hant
    have hex' : ∀ x ∈ ρ' 0, ∃ y ∈ (Set.univ : Set ZFSet.{u}),
        Realize Set.univ φ (envCons x (envCons y (fun i => ρ' (i + 1)))) := by
      intro x hx
      obtain ⟨y, _, hy⟩ := hant x hx
      rw [realize_reindex] at hy
      refine ⟨y, trivial, (realize_congr fun i _ => ?_).mp hy⟩
      rcases i with _ | _ | i <;> rfl
    obtain ⟨b, _, hb⟩ := TransitiveModel.collection (M := Set.univ) φ
      (fun i => ρ' (i + 1)) (fun _ => trivial) (ρ' 0) trivial hex'
    refine ⟨b, trivial, ?_⟩
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
    intro x hx
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    obtain ⟨y, hyb, hxy⟩ := hb x hx
    refine ⟨y, hyb, ?_⟩
    rw [realize_reindex]
    exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
  have hMimp := hiff.mpr huniv
  rw [realize_imp] at hMimp
  have hMant : Realize M antF (envCons a ρ) := by
    rw [realize_ball_of_transitive hTrans ha]
    intro x hx
    obtain ⟨y, hyM, hxy⟩ := hex x hx
    refine ⟨y, hyM, ?_⟩
    rw [realize_reindex]
    exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy
  obtain ⟨b, hbM, hb⟩ := hMimp hMant
  rw [realize_ball_of_transitive hTrans ha] at hb
  refine ⟨b, hbM, fun x hx => ?_⟩
  have hbx := hb x hx
  rw [realize_bex_of_transitive hTrans hbM] at hbx
  obtain ⟨y, hyb, hxy⟩ := hbx
  rw [realize_reindex] at hxy
  exact ⟨y, hyb, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hxy⟩

private theorem mostowski_choice (S : setLang.ElementarySubstructure ZFSet.{u})
    (hEmpty_M : (∅ : ZFSet.{u}) ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}))
    {a : ZFSet.{u}} (ha : a ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :
    ∃ α ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
      ZFSet.IsOrdinal α ∧
      ∃ f ∈ mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}),
        ZFSet.IsFunc α a f ∧ ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f := by
  set M := mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image _
  let choiceF : ZFFormula :=
    .ex (.and (isOrdinal 0)
      (.ex (.and (isFunc 1 2 0)
        (ball 2 (bex 2 (bex 2 (isPair 1 2 0)))))))
  let ρ : ℕ → ZFSet.{u} := envCons a (fun _ => ∅)
  have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
  obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S choiceF ρ hρ
  have huniv : Realize Set.univ choiceF ρ' := by
    obtain ⟨α, _, hord, f, _, hfunc, hsurj⟩ :=
      TransitiveModel.choice (M := Set.univ) (a := ρ' 0) trivial
    refine ⟨α, trivial, (realize_isOrdinal (fun _ _ _ _ => trivial) trivial).mpr hord,
      f, trivial, (realize_isFunc (fun _ _ _ _ => trivial) trivial trivial trivial).mpr hfunc, ?_⟩
    rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
    intro y hy
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    obtain ⟨ξ, hξα, hξy⟩ := hsurj y hy
    refine ⟨ξ, hξα, ?_⟩
    rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
    exact ⟨ZFSet.pair ξ y, hξy, (realize_isPair (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
  obtain ⟨α, hαM, hord, f, hfM, hfunc, hsurj⟩ := hiff.mpr huniv
  rw [realize_isOrdinal hTrans hαM] at hord
  rw [realize_isFunc hTrans hαM ha hfM] at hfunc
  rw [realize_ball_of_transitive hTrans ha] at hsurj
  refine ⟨α, hαM, hord, f, hfM, hfunc, fun y hy => ?_⟩
  have hy' := hsurj y hy
  rw [realize_bex_of_transitive hTrans hαM] at hy'
  obtain ⟨ξ, hξα, hξ'⟩ := hy'
  rw [realize_bex_of_transitive hTrans hfM] at hξ'
  obtain ⟨p, hpf, hp⟩ := hξ'
  rw [realize_isPair hTrans (hTrans hfM hpf)] at hp
  simp only [envCons_zero, envCons_succ] at hp
  rw [hp] at hpf
  exact ⟨ξ, hξα, hpf⟩

/-- The Mostowski collapse of any elementary substructure `S ⪯ ZFSet.{u}` is a transitive
model of all of ZFC. -/
theorem transitiveModel_mostowskiCollapse_elementarySubstructure
    (S : setLang.ElementarySubstructure ZFSet.{u}) :
    TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) := by
  set Sc : Set ZFSet.{u} := (S : Set ZFSet.{u})
  set π := mostowskiCollapse Sc
  set M := π '' Sc
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image Sc
  have hS_ne : Sc.Nonempty := by
    have : Nonempty S := inferInstance
    exact ⟨(Classical.arbitrary S).val, (Classical.arbitrary S).property⟩
  have hEmpty_M : (∅ : ZFSet.{u}) ∈ M := by
    obtain ⟨c, hcS⟩ := hS_ne
    have hρ : ∀ _ : ℕ, π c ∈ M := fun _ => ⟨c, hcS, rfl⟩
    obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (.ex (isEmpty 0)) (fun _ => π c) hρ
    have huniv : Realize Set.univ (.ex (isEmpty 0)) ρ' :=
      ⟨∅, trivial, (realize_isEmpty (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
    obtain ⟨e, heM, he0⟩ := hiff.mpr huniv
    rw [realize_isEmpty hTrans heM] at he0
    exact he0 ▸ heM
  refine
    { trans := hTrans
      nonempty := ⟨∅, hEmpty_M⟩
      upair_mem := fun x y hx hy => by
        let ρ : ℕ → ZFSet.{u} := envCons x (envCons y (fun _ => ∅))
        have hρ : ∀ i, ρ i ∈ M := fun i => by
          rcases i with _ | _ | i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S (.ex (isUPair 1 2 0)) ρ hρ
        have huniv : Realize Set.univ (.ex (isUPair 1 2 0)) ρ' :=
          ⟨{ρ' 0, ρ' 1}, trivial, (realize_isUPair (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
        obtain ⟨u, huM, hu⟩ := hiff.mpr huniv
        rw [realize_isUPair hTrans huM] at hu
        simpa [ρ] using hu ▸ huM
      sUnion_mem := fun x hx => by
        let sUnionF : ZFFormula :=
          .ex (.and (ball 1 (ball 0 (.mem 0 2))) (ball 0 (bex 2 (.mem 1 0))))
        let ρ : ℕ → ZFSet.{u} := envCons x (fun _ => ∅)
        have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S sUnionF ρ hρ
        have huniv : Realize Set.univ sUnionF ρ' := by
          refine ⟨ZFSet.sUnion (ρ' 0), trivial, ?_⟩
          rw [realize_and,
            realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial,
            realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
          refine ⟨fun w hw => ?_, fun z hz => ?_⟩
          · rw [realize_ball_of_transitive (fun _ _ _ _ => trivial) trivial]
            intro z hz
            exact ZFSet.mem_sUnion.mpr ⟨w, hw, hz⟩
          · rw [realize_bex_of_transitive (fun _ _ _ _ => trivial) trivial]
            obtain ⟨w, hw, hzw⟩ := ZFSet.mem_sUnion.mp hz
            exact ⟨w, hw, hzw⟩
        obtain ⟨u, huM, hu⟩ := hiff.mpr huniv
        rw [realize_and, realize_ball_of_transitive hTrans hx,
          realize_ball_of_transitive hTrans huM] at hu
        have heq : u = ZFSet.sUnion x := by
          ext z
          rw [ZFSet.mem_sUnion]
          constructor
          · intro hzu
            have h2 := hu.2 z hzu
            rw [realize_bex_of_transitive hTrans hx] at h2
            exact h2
          · rintro ⟨w, hwx, hzw⟩
            have h1 := hu.1 w hwx
            rw [realize_ball_of_transitive hTrans (hTrans hx hwx)] at h1
            exact h1 z hzw
        exact heq ▸ huM
      omega_mem := by
        obtain ⟨ρ', _, _, hiff⟩ :=
          mostowski_transfer S (.ex (isOmega 0)) (fun _ => ∅) (fun _ => hEmpty_M)
        have huniv : Realize Set.univ (.ex (isOmega 0)) ρ' :=
          ⟨ZFSet.omega, trivial, (realize_isOmega_iff (fun _ _ _ _ => trivial) trivial).mpr rfl⟩
        obtain ⟨w, hwM, hw⟩ := hiff.mpr huniv
        rw [realize_isOmega_iff hTrans hwM] at hw
        exact hw ▸ hwM
      powerset := fun x hx => by
        let powF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff (subset 0 2)))
        let ρ : ℕ → ZFSet.{u} := envCons x (fun _ => ∅)
        have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> assumption
        obtain ⟨ρ', _, _, hiff⟩ := mostowski_transfer S powF ρ hρ
        have huniv : Realize Set.univ powF ρ' := by
          refine ⟨(ρ' 0).powerset, trivial, ?_⟩
          rw [realize_all]
          intro y _
          rw [realize_iff, realize_mem,
            realize_subset (fun _ _ _ _ => trivial) trivial]
          exact ZFSet.mem_powerset
        obtain ⟨p, hpM, hp⟩ := hiff.mpr huniv
        rw [realize_all] at hp
        refine ⟨p, hpM, fun y => ?_⟩
        constructor
        · intro hyp
          have hyM : y ∈ M := hTrans hpM hyp
          have hy := hp y hyM
          rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
          exact ⟨hyM, hy.mp hyp⟩
        · rintro ⟨hyM, hsub⟩
          have hy := hp y hyM
          rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
          exact hy.mpr hsub
      separation := mostowski_separation S
      collection := mostowski_collection S
      choice := fun _ ha => mostowski_choice S hEmpty_M ha }

/-! ### Existence of a Countable Transitive Model of ZFC -/

theorem natToZF_injective : Function.Injective natToZF.{u} := by
  intro m n h
  have hr : (natToZF.{u} m).rank = (natToZF.{u} n).rank := congrArg ZFSet.rank h
  have hrank : ∀ k : ℕ, (natToZF.{u} k).rank = (k : Ordinal.{u}) := by
    intro k
    induction k with
    | zero => simp [natToZF]
    | succ k ih =>
      simp only [natToZF, ZFSet.rank_insert, ih, Order.succ_eq_add_one, Nat.cast_add, Nat.cast_one]
      exact max_eq_left le_self_add
  rw [hrank m, hrank n] at hr
  exact Nat.cast_injective hr

/-- There exists a countable transitive model of ZFC inside `ZFSet.{u}`. -/
theorem exists_ctm : Nonempty CTM.{u} := by
  have hinf : Infinite ZFSet.{u} := Infinite.of_injective natToZF.{u} natToZF_injective
  have h1 : Cardinal.aleph0 ≤ (Cardinal.aleph0 : Cardinal.{0}) := le_rfl
  have h2 : Cardinal.lift.{0} #(∅ : Set ZFSet.{u}) ≤
      Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) := by
    simp
  have h3 : Cardinal.lift.{0} setLang.card ≤
      Cardinal.lift.{0} (Cardinal.aleph0 : Cardinal.{0}) := by
    simpa using setLang_card_le_aleph0
  have h4 : Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) ≤
      Cardinal.lift.{0} #ZFSet.{u} := by
    simp
  obtain ⟨S, -, hcard⟩ :=
    FirstOrder.Language.exists_elementarySubstructure_card_eq
      (L := setLang) (M := ZFSet.{u}) ∅ Cardinal.aleph0 h1 h2 h3 h4
  have hS_cnt : (S : Set ZFSet.{u}).Countable := by
    rw [Set.countable_iff_exists_injective]
    have hmk : #S = Cardinal.aleph0 := by
      simpa using hcard
    exact Cardinal.le_aleph0_iff_set_countable.mp hmk.le |> fun h =>
      Set.countable_iff_exists_injective.mp (by simpa using h)
  have : TransitiveModel (mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u})) :=
    transitiveModel_mostowskiCollapse_elementarySubstructure S
  exact ⟨⟨mostowskiCollapse (S : Set ZFSet.{u}) '' (S : Set ZFSet.{u}), hS_cnt.image _⟩⟩

end TopologyByExample.Forcing

end
end _Consolidated_002
