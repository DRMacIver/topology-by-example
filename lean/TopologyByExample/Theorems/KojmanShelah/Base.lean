/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.SetTheory.Cardinal.Cofinality.Enum
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.FundamentalSequence

/-!
# Ordinal products and normalized scales

The initial ordinals of the finite successor alephs form the coordinate bounds. The
initial ordinal of `ℵ_(ω+1)` indexes the functions. We prove strict directedness modulo
finite sets for families of size at most `ℵ_ω` and specify the increasing chains and
scales used in the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal Filter Order Set
open scoped Ordinal

namespace TopologyByExample.KojmanShelah

/-- Small well-order of type the initial ordinal of a successor aleph. -/
abbrev Level (o : Ordinal.{0}) : Type := (Ordinal.omega (o + 1)).ToType

/-- The order indexing the scale. -/
abbrev Rank : Type := Level ω

/-- The singular cardinal below the length of the scale. -/
noncomputable def mu : Cardinal.{0} := ℵ_ ω

/-- The endpoint of the `n`th coordinate in Rudin's indexing. -/
noncomputable def endpoint (n : ℕ) : Ordinal.{0} := Ordinal.omega (n + 1)

/-- Membership in the product of the open coordinate intervals. -/
def InProduct (f : ℕ → Ordinal.{0}) : Prop := ∀ n, f n < endpoint n

scoped instance (o : Ordinal.{0}) : Nonempty (Level o) :=
  Ordinal.nonempty_toType_iff.2 (Ordinal.omega_pos _).ne'

scoped instance (o : Ordinal.{0}) : NoMaxOrder (Level o) := by
  apply Ordinal.isSuccPrelimit_type_lt_iff.1
  simpa only [Level, Ordinal.type_toType] using (isSuccLimit_omega (o + 1)).isSuccPrelimit

scoped instance (o : Ordinal.{0}) : IsRegularCardinalOrder (Level o) := by
  constructor
  simp only [Level, Ordinal.cof_toType, cof_omega_add_one, ord_aleph, Ordinal.type_toType]
  exact le_rfl

/-- Cardinality of each of our well-orders. -/
theorem mk_level (o : Ordinal.{0}) : #(Level o) = ℵ_ (o + 1) := by
  simp only [Level, mk_toType, Ordinal.card_omega]

/-- Cofinality of each of our well-orders. -/
theorem cof_level (o : Ordinal.{0}) : cof (Level o) = ℵ_ (o + 1) := by
  rw [cof_eq_cardinalMk, mk_level]

/-- Size of a proper initial segment. -/
theorem mk_initial_lt {o : Ordinal.{0}} (x : Level o) : #(Iio x) < ℵ_ (o + 1) := by
  rw [← mk_level]
  exact mk_Iio_lt x ord_cardinalMk

/-- All initial segments of the rank order have cardinality at most `ℵ_ω`. -/
theorem mk_initial_rank (x : Rank) : #(Iio x) ≤ mu := by
  apply lt_succ_iff.mp
  rw [mu, succ_aleph]
  exact mk_initial_lt x

/-- Each finite successor aleph is strictly below the first singular cardinal. -/
theorem aleph_lt_mu (n : ℕ) : ℵ_ (n + 1 : Ordinal) < mu := by
  apply aleph.strictMono
  exact_mod_cast Ordinal.natCast_lt_omega0 (n + 1)

/-- Strict inequality between the singular cardinal and its successor. -/
theorem mu_lt_rank : mu < #Rank := by
  rw [mk_level]
  exact aleph.strictMono (lt_add_one _)

/-- Every ordinal below the initial ordinal of `ℵ_ω` is below some finite initial ordinal. -/
theorem eventually_lt_omega {x : Ordinal.{0}} (hx : x < mu.ord) :
    ∀ᶠ n : ℕ in atTop, x < Ordinal.omega n := by
  obtain ⟨o, ho, hxo⟩ :=
    (isNormal_aleph.lt_iff_exists_lt Ordinal.isSuccLimit_omega0).1 (lt_ord.1 hx)
  obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.1 ho
  refine eventually_atTop.2 ⟨k, fun n hn ↦ ?_⟩
  rw [← ord_aleph]
  exact lt_ord.2 (hxo.trans_le (aleph.monotone (by exact_mod_cast hn)))

/-- The product is strictly directed modulo finite sets for families of size at most `ℵ_ω`.
At coordinate `n`, only the first `ℵ_n` members in a fixed enumeration need to be bounded. -/
theorem product_bound {ι : Type} (hι : #ι ≤ mu)
    (F : ι → ℕ → Ordinal.{0}) (hF : ∀ i, InProduct (F i)) :
    ∃ g, InProduct g ∧ ∀ i, ∀ᶠ n in atTop, F i n < g n := by
  have hle : #ι ≤ #(mu.ord.ToType) := by simpa using hι
  obtain ⟨e⟩ := hle
  let small (n : ℕ) := {i // (e i).toOrd.val < Ordinal.omega n}
  have hs (n : ℕ) : #(small n) < (endpoint n).cof := by
    rw [endpoint, cof_omega_add_one]
    calc
      #(small n) ≤ #(Ordinal.omega n).ToType := by
        refine mk_le_of_injective
          (f := fun i ↦ Ordinal.ToType.mk ⟨(e i.val).toOrd.val, i.property⟩) ?_
        intro i j hij
        have he := congrArg Subtype.val (Ordinal.ToType.mk.injective hij)
        exact Subtype.ext (e.injective (Ordinal.ToType.mk.symm.injective (Subtype.ext he)))
      _ = ℵ_ (n : Ordinal) := by rw [mk_toType, Ordinal.card_omega]
      _ < ℵ_ (n + 1 : Ordinal) := aleph.strictMono (lt_add_one _)
  let g (n : ℕ) := ⨆ i : small n, F i.val n + 1
  refine ⟨g, fun n ↦ Ordinal.iSup_add_one_lt_of_lt_cof (hs n) (fun i ↦ hF i.val n), ?_⟩
  intro i
  filter_upwards [eventually_lt_omega (e i).toOrd.property] with n hn
  exact (lt_add_one _).trans_le
    (le_ciSup (f := fun j : small n ↦ F j.val n + 1) Ordinal.bddAbove_of_small ⟨i, hn⟩)

end TopologyByExample.KojmanShelah

end

/-! ## Cardinal bounds and special chains -/

open Cardinal Filter Order Set

namespace TopologyByExample.KojmanShelah

/-- Families smaller than the cofinality admit a strict upper bound. -/
public theorem exists_above {A B : Type} [LinearOrder B] (h : #A < cof B) (f : A → B) :
    ∃ b, ∀ a, f a < b := by
  by_contra! H
  have hc : IsCofinal (range f) := by
    intro x
    obtain ⟨a, ha⟩ := H x
    exact ⟨_, ⟨a, rfl⟩, ha⟩
  exact (cof_le hc).not_gt (mk_range_le.trans_lt h)

/-- A strictly increasing sequence has all its terms strictly below its supremum. -/
public theorem lt_of_strictMono_lub {A B : Type} [LinearOrder A] [NoMaxOrder A]
    [LinearOrder B] {f : A → B} {δ : B} (hf : StrictMono f) (hδ : IsLUB (range f) δ)
    (a : A) : f a < δ := by
  obtain ⟨b, hb⟩ := exists_gt a
  exact (hf hb).trans_le (hδ.1 (mem_range_self b))

end TopologyByExample.KojmanShelah

namespace TopologyByExample.KojmanShelah

/-- A chain admitting arbitrarily fast subsequences that increase on a fixed tail. -/
public structure FastChain where
  /-- Elements of the chain. -/
  val : Rank → ℕ → Ordinal.{0}
  /-- All coordinates obey the prescribed bounds. -/
  mem : ∀ α, InProduct (val α)
  /-- Strict increase modulo finite sets. -/
  step : ∀ {α β}, α < β → ∀ᶠ n in atTop, val α n < val β n
  /-- The additional condition ensuring stabilization after rounding. -/
  long : ∀ (m : ℕ) (b : Rank → Rank), ∃ a : Level m → Rank, StrictMono a ∧
    ∀ i j, i < j → b (a i) < a j ∧ ∀ n, m < n → val (a i) n < val (a j) n

end TopologyByExample.KojmanShelah

/-! ## The retained coordinates and the scale -/

open scoped Filter

namespace TopologyByExample.KojmanShelah

/-- The indices retained in the product, using the convention that coordinate `n`
has endpoint `ω_(n+1)`. -/
public structure Coordinates where
  /-- Retained indices. -/
  support : Set ℕ
  /-- The endpoints at retained indices are strictly larger than `ω₁`. -/
  pos : ∀ n ∈ support, 0 < n
  /-- There are arbitrarily large retained indices. -/
  unbounded : ∀ N, ∃ n ∈ support, N ≤ n

/-- The cofinite filter on the retained indices, viewed as a filter on `ℕ`. -/
@[expose] public def Coordinates.tail (D : Coordinates) : Filter ℕ :=
  atTop ⊓ 𝓟 D.support

/-- Eventual membership on the retained indices. -/
public theorem Coordinates.eventually_tail {D : Coordinates} {p : ℕ → Prop} :
    (∀ᶠ n in D.tail, p n) ↔ ∃ N, ∀ n, N ≤ n → n ∈ D.support → p n := by
  rw [tail, eventually_inf_principal, eventually_atTop]

public instance (D : Coordinates) : D.tail.NeBot := by
  rw [Coordinates.tail, inf_principal_neBot_iff]
  intro U hU
  obtain ⟨N, hN⟩ := mem_atTop_sets.1 hU
  obtain ⟨n, hn, h⟩ := D.unbounded N
  exact ⟨n, hN n h, hn⟩

/-- The selected indices form a large set in their tail filter. -/
public theorem Coordinates.eventually_mem (D : Coordinates) : ∀ᶠ n in D.tail, n ∈ D.support :=
  eventually_tail.2 ⟨0, fun _ _ h ↦ h⟩

/-- Any event holding eventually on all indices also holds on the selected tail. -/
public theorem Coordinates.eventually_of_atTop (D : Coordinates) {p : ℕ → Prop}
    (h : ∀ᶠ n in atTop, p n) : ∀ᶠ n in D.tail, p n :=
  h.filter_mono inf_le_left

end TopologyByExample.KojmanShelah

namespace TopologyByExample.KojmanShelah

/-- There is no largest rank below `δ`. -/
@[expose] public def LimitStage (δ : Rank) : Prop :=
  ∀ β < δ, ∃ γ, β < γ ∧ γ < δ

/-- A strict upper bound modulo finite sets for a family of functions. -/
@[expose] public def Upper {ι : Type} (D : Coordinates) (p : ι → ℕ → Ordinal.{0})
    (x : ℕ → Ordinal.{0}) : Prop :=
  ∀ i, ∀ᶠ n in D.tail, p i n < x n

/-- A least strict upper bound modulo finite sets. When the family is strictly
increasing with no final member, every upper bound is strict. -/
@[expose] public def LeastUpper {ι : Type} (D : Coordinates) (p : ι → ℕ → Ordinal.{0})
    (x : ℕ → Ordinal.{0}) : Prop :=
  Upper D p x ∧ ∀ y, Upper D p y → ∀ᶠ n in D.tail, x n ≤ y n

/-- A normalized scale on an unbounded subset of the finite successor alephs. -/
public structure Scale where
  /-- Retained indices. -/
  D : Coordinates
  /-- The function at each rank. -/
  val : Rank → ℕ → Ordinal.{0}
  /-- Membership in the product. -/
  mem : ∀ α, InProduct (val α)
  /-- Strict increase on the retained tail. -/
  step : ∀ {α β}, α < β → ∀ᶠ n in D.tail, val α n < val β n
  /-- Cofinality can already be witnessed by values of uniform cofinality `ℵ₁`. -/
  cofinal : ∀ x, InProduct x → ∃ α, (∀ᶠ n in D.tail, x n < val α n) ∧
    ∀ n ∈ D.support, (val α n).cof = ℵ₁
  /-- At limit stages use a least upper bound whenever possible. -/
  normalized : ∀ {δ}, LimitStage δ → ∀ x, InProduct x →
    LeastUpper D (fun β : Iio δ ↦ val β.val) x → ∀ᶠ n in D.tail, val δ n = x n

end TopologyByExample.KojmanShelah
