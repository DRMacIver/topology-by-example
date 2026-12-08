/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Absoluteness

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
