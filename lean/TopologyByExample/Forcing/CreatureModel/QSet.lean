/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.QSet
public import TopologyByExample.Forcing.CreatureQSet.AvoidingFamily
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import Mathlib.Order.Filter.Cofinite
import Mathlib.Order.Interval.Finset.Nat

/-!
# A `Q`-set from a family of functions

Let `x` be a sequence of `ω₁` functions which are eventually different from each other. Suppose that
for each set of indices some set contains almost all points of exactly those graphs whose index
belongs to the set. Then there is an uncountable `Q`-set (`IsFamily.existsQSetIn_of_codesAlong`):
the graphs are almost disjoint sets of pairs, and a bijection of the pairs with the natural numbers
gives an almost disjoint family. In particular this holds if every set of indices can be separated
from its complement on the graphs (`IsFamily.existsQSetIn`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

namespace CreatureQSet

open TransitiveModel PartitionForcing BoundedQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x : ZFSet.{u}} {P : ℕ → ℕ}

/-- For the indices `l` in `w`, the set `Δ` contains almost all values at places in `T` of the
function with index `l` if and only if `l ∈ Y`. -/
def CodesAlong (T w x Δ Y : ZFSet.{u}) : Prop :=
  ∀ l ∈ w, l ∈ Y ↔ ∀ᶠ j : ℕ in Filter.atTop, zfNat j ∈ T →
    ∀ a, ZFSet.pair l (ZFSet.pair (zfNat j) a) ∈ x → ZFSet.pair (zfNat j) a ∈ Δ

/-- A family of functions remains one in larger models with the same `ω₁`. -/
theorem IsFamily.extend {W : Set ZFSet.{u}}
    [TransitiveModel W] (hx : IsFamily V P x) (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) :
    IsFamily W P x :=
  ⟨hVW hx.mem, h1.symm ▸ hx.sub, h1.symm ▸ hx.val, h1.symm ▸ hx.diff⟩

/-- **A `Q`-set from one-sided codes.** If every set of indices is coded by a set which contains
almost all points of exactly the graphs with index in it, then there is an uncountable `Q`-set. -/
theorem IsFamily.existsQSetIn_of_codesAlong (hx : IsFamily V P x)
    (hsep : ∀ Z ∈ V, Z ⊆ aleph1In V → ∃ Δ ∈ V,
      CodesAlong ZFSet.omega (aleph1In V) x Δ Z) : ExistsQSetIn V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 := aleph1In_mem (M := V)
  have hxV := hx.mem
  obtain ⟨c, hcV, hc⟩ := hasInjectionIn_omega_prod_omega (M := V)
  let A := ZFSet.pairSep (fun l k ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    ZFSet.pair l (ZFSet.pair j a) ∈ x ∧ ZFSet.pair (ZFSet.pair j a) k ∈ c) (aleph1In V) ZFSet.omega
  have hA : A ∈ V := pairSep_mem (by zfdef) h1 hω
  have hAi {l k : ZFSet.{u}} : ZFSet.pair l k ∈ A ↔ l ∈ aleph1In V ∧ k ∈ ZFSet.omega ∧
      ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair l (ZFSet.pair j a) ∈ x ∧
        ZFSet.pair (ZFSet.pair j a) k ∈ c := Filling.pair_mem_pairSep
  -- The number of the pair which the function with index `l` has at `j`.
  have hv (l : ZFSet.{u}) (hl : l ∈ aleph1In V) (j : ℕ) : ∃ a k : ℕ,
      (∀ b, ZFSet.pair l (ZFSet.pair (zfNat j) b) ∈ x ↔ b = zfNat a) ∧
        ZFSet.pair (ZFSet.pair (zfNat j) (zfNat a)) (zfNat k) ∈ c := by
    obtain ⟨a, -, ha⟩ := hx.val l hl j
    obtain ⟨k, hk, -⟩ := hc.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega a⟩)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hc.1.1 hk)).2
    exact ⟨a, k, ha, hk⟩
  choose! a k ha hk using hv
  have hcf := isFunction_of_isFunc hc.1
  have hAk {l i : ZFSet.{u}} (hl : l ∈ aleph1In V) :
      ZFSet.pair l i ∈ A ↔ ∃ j, i = zfNat (k l j) := by
    refine hAi.trans ⟨?_, ?_⟩
    · rintro ⟨-, -, j, hj, b, -, hb, hi⟩
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain rfl := (ha l hl j b).mp hb
      exact ⟨j, hcf.2 _ _ _ hi (hk l hl j)⟩
    · rintro ⟨j, rfl⟩
      exact ⟨hl, zfNat_mem_omega _, _, zfNat_mem_omega j, _, zfNat_mem_omega _,
        (ha l hl j _).mpr rfl, hk l hl j⟩
  -- Pairs with the same number are equal.
  have hcode {l l' : ZFSet.{u}} (hl : l ∈ aleph1In V) (hl' : l' ∈ aleph1In V) {j j' : ℕ}
      (h : k l j = k l' j') : j = j' ∧ a l j = a l' j' := by
    have := hc.2 _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega (a l j)⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j', zfNat_mem_omega (a l' j')⟩) _
      (zfNat_mem_omega _) (hk l hl j) (h ▸ hk l' hl' j')
    exact ⟨zfNat_injective (ZFSet.pair_inj.mp this).1, zfNat_injective (ZFSet.pair_inj.mp this).2⟩
  have hinj {l : ZFSet.{u}} (hl : l ∈ aleph1In V) : Function.Injective (k l) :=
    fun _ _ h ↦ (hcode hl hl h).1
  -- Almost all numbers of the row belong to almost all places.
  have hev {l : ZFSet.{u}} (hl : l ∈ aleph1In V) {Φ : ℕ → Prop} :
      (∀ᶠ i : ℕ in Filter.atTop, ZFSet.pair l (zfNat i) ∈ A → Φ i) ↔
        ∀ᶠ j : ℕ in Filter.atTop, Φ (k l j) := by
    constructor
    · intro h
      exact ((hinj hl).nat_tendsto_atTop.eventually h).mono fun j hj ↦ hj ((hAk hl).mpr ⟨j, rfl⟩)
    · intro h
      obtain ⟨n, hn⟩ := Filter.eventually_atTop.mp h
      obtain ⟨m, hm⟩ := ((Set.finite_Iio n).image (k l)).bddAbove
      filter_upwards [Filter.eventually_gt_atTop m] with i hi hiA
      obtain ⟨j, hj⟩ := (hAk hl).mp hiA
      obtain rfl := zfNat_injective hj
      refine hn j ?_
      by_contra hlt
      have := hm ⟨j, not_le.mp hlt, rfl⟩
      omega
  have hAD : IsAlmostDisjoint V A := by
    refine ⟨hA, fun l hl n ↦ ?_, ?_⟩
    · obtain ⟨_, ⟨j, rfl⟩, hj⟩ := (Set.infinite_range_of_injective (hinj hl)).exists_gt n
      exact ⟨k l j, hj.le, (hAk hl).mpr ⟨j, rfl⟩⟩
    · have key {l l' : ZFSet.{u}} (hl : l ∈ aleph1In V) (hl' : l' ∈ l) :
          ∀ᶠ i : ℕ in Filter.atTop, ZFSet.pair l (zfNat i) ∈ A → ZFSet.pair l' (zfNat i) ∉ A := by
        refine (hev hl).mpr ((hx.diff l hl l' hl').mono fun j hj h ↦ ?_)
        have hl1 := isOrdinal_aleph1In.isTransitive.mem_trans hl' hl
        obtain ⟨j', hj'⟩ := (hAk hl1).mp h
        obtain ⟨rfl, he⟩ := hcode hl hl1 (zfNat_injective hj')
        exact hj _ ((ha l hl j _).mpr rfl) ((ha l' hl1 j _).mpr (congrArg zfNat he))
      intro l hl l' hl' hne
      have ho := isOrdinal_aleph1In (M := V)
      rcases (ho.mem hl).mem_trichotomous (ho.mem hl') with h | h | h
      · exact (key hl' h).mono fun _ h h₁ h₂ ↦ h h₂ h₁
      · exact (hne h).elim
      · exact key hl h
  refine hAD.existsQSetIn_of_codes fun Z hZ hZs ↦ ?_
  obtain ⟨Δ, hΔ, h⟩ := hsep Z hZ hZs
  let Δ' := ZFSet.sep (fun i ↦ ∃ z ∈ Δ, ZFSet.pair z i ∈ c) ZFSet.omega
  refine ⟨Δ', sep_mem_of_definable (by zfdef) hω, fun l hl ↦ (h l hl).trans ?_⟩
  rw [hev hl]
  refine Filter.eventually_congr (.of_forall fun j ↦ ?_)
  constructor
  · exact fun h ↦ ZFSet.mem_sep.mpr ⟨zfNat_mem_omega _, _,
      h (zfNat_mem_omega j) _ ((ha l hl j _).mpr rfl), hk l hl j⟩
  · intro h _ b hb
    obtain rfl := (ha l hl j b).mp hb
    obtain ⟨-, z, hz, hi⟩ := ZFSet.mem_sep.mp h
    exact hc.2 _ (ZFSet.pair_mem_prod.mp (hc.1.1 hi)).1 _
      (ZFSet.pair_mem_prod.mp (hc.1.1 (hk l hl j))).1 _ (zfNat_mem_omega _) hi (hk l hl j) ▸ hz

end CreatureQSet

namespace CreatureModel

open TransitiveModel PartitionForcing CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {x : ZFSet.{u}} {P : ℕ → ℕ}

/-- The set `D` contains almost all pairs in the graph of the function with index `l` if `l ∈ Y`,
and almost none if `l ∉ Y`, for each `l ∈ w`. -/
def Splits (w x D Y : ZFSet.{u}) : Prop :=
  ∀ l ∈ w, ∀ᶠ j : ℕ in Filter.atTop, ∀ a, ZFSet.pair l (ZFSet.pair (zfNat j) a) ∈ x →
    (ZFSet.pair (zfNat j) a ∈ D ↔ l ∈ Y)

/-- **A `Q`-set from separation.** If every set of indices is separated from its complement on the
graphs of the functions, then there is an uncountable `Q`-set. -/
theorem _root_.TopologyByExample.Forcing.CreatureQSet.IsFamily.existsQSetIn (hx : IsFamily V P x)
    (hsep : ∀ Z ∈ V, Z ⊆ aleph1In V → ∃ D ∈ V, Splits (aleph1In V) x D Z) : ExistsQSetIn V := by
  refine hx.existsQSetIn_of_codesAlong fun Z hZ hZs ↦ ?_
  obtain ⟨D, hD, h⟩ := hsep Z hZ hZs
  refine ⟨D, hD, fun l hl ↦ ⟨fun hlZ ↦ (h l hl).mono fun j hj _ a ha ↦ (hj a ha).mpr hlZ,
    fun h' ↦ ?_⟩⟩
  obtain ⟨j, hj, hj'⟩ := ((h l hl).and h').exists
  obtain ⟨a, -, ha⟩ := hx.val l hl j
  have := (ha _).mpr rfl
  exact (hj _ this).mp (hj' (zfNat_mem_omega j) _ this)

end CreatureModel

end TopologyByExample.Forcing
