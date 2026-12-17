/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Forcing.Layer009

/-!
# `TopologyByExample.Forcing.Layer011`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Bridge.Universe
section _Consolidated_001

/-!
# The ambient universe as a transitive model

The forcing library states its set-theoretic notions relative to a transitive model
`M : Set ZFSet.{u}`: power sets computed in `M`, injections belonging to `M`, the cardinal
successor computed in `M`, and so on. The whole universe `Set.univ : Set ZFSet.{u}` is such a
model (`instTransitiveModelUniv`). This file computes the relativised notions at `Set.univ` in
terms of Mathlib's `ZFSet`, `Ordinal` and `Cardinal`, and supplies the translations between
von Neumann ordinals and Mathlib's ordinal types that are needed to compare the library's
internal axioms with the Lean-level statements used elsewhere.

## Main results

* `powersetIn_univ`: the power set computed in the universe is `ZFSet.powerset`.
* `hasInjectionIn_univ_iff`: an injection in the universe exists iff `card a ≤ card b`.
* `isCountableIn_univ_iff`: countable in the universe iff `card a ≤ ℵ₀`.
* `cardSuccIn_univ`: the cardinal successor in the universe is the initial ordinal of
  `succ (card a)`.
* `alephNatIn_univ`, `aleph1In_univ`, `aleph2In_univ`, `alephOmegaIn_univ`: the alephs computed
  in the universe are the von Neumann `ω_n`, `ω₁`, `ω₂` and `ω_ω`.
* `card_powerset_omega`: `card 𝒫(ω) = 𝔠`.
* `toZFSetOrderIso`: the order isomorphism between `o.ToType` and the elements of
  `o.toZFSet`; `aleph1InUnivOrderIso` its instance for `ω₁` and `aleph1In Set.univ`.
* `subsetEquivSet`, `setEquivSubset`: `ZFSet` subsets of a set against `Set`s of its elements.
* `funGraph`: the graph of a Lean function on the elements of a set, as a `ZFSet` function.
* `isLimitOrdinal_toZFSet_iff`: the library's limit ordinals are Mathlib's successor limits.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

/-! ### Power sets, injections and countability -/

/-- The power set computed in the universe is the power set. -/
theorem powersetIn_univ (x : ZFSet.{u}) :
    TransitiveModel.powersetIn (Set.univ : Set ZFSet.{u}) x = ZFSet.powerset x := by
  ext y
  rw [TransitiveModel.mem_powersetIn (Set.mem_univ x), ZFSet.mem_powerset]
  exact ⟨fun h => h.2, fun h => ⟨Set.mem_univ y, h⟩⟩

theorem mem_powersetIn_univ {x y : ZFSet.{u}} :
    y ∈ TransitiveModel.powersetIn (Set.univ : Set ZFSet.{u}) x ↔ y ⊆ x := by
  rw [powersetIn_univ, ZFSet.mem_powerset]

/-- An injection coded by a `ZFSet` gives an inequality of cardinals. -/
theorem card_le_of_isInjection {a b f : ZFSet.{u}} (hf : IsInjection a b f) :
    ZFSet.card a ≤ ZFSet.card b := by
  classical
  have hfun := hf.1.2
  let g : a → b := fun x =>
    ⟨Classical.choose (hfun x.val x.property).exists,
      (ZFSet.pair_mem_prod.mp (hf.1.1 (Classical.choose_spec (hfun x.val x.property).exists))).2⟩
  have hg : Function.Injective g := by
    intro x₁ x₂ h
    have h₁ := Classical.choose_spec (hfun x₁.val x₁.property).exists
    have h₂ := Classical.choose_spec (hfun x₂.val x₂.property).exists
    have hv : Classical.choose (hfun x₁.val x₁.property).exists =
        Classical.choose (hfun x₂.val x₂.property).exists := congrArg Subtype.val h
    rw [hv] at h₁
    exact Subtype.ext
      (hf.2 _ x₁.property _ x₂.property _ (ZFSet.pair_mem_prod.mp (hf.1.1 h₂)).2 h₁ h₂)
  have := Cardinal.mk_le_of_injective hg
  rwa [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort, Cardinal.lift_le] at this

/-- An inequality of cardinals gives an injection coded by a `ZFSet`. -/
theorem isInjection_of_card_le {a b : ZFSet.{u}} (h : ZFSet.card a ≤ ZFSet.card b) :
    ∃ f, IsInjection a b f := by
  classical
  have h' : #a ≤ #b := by
    rw [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort, Cardinal.lift_le]; exact h
  obtain ⟨e⟩ := h'
  refine ⟨ZFSet.range (fun x : a => ZFSet.pair x.val (e x).val), ⟨⟨?_, ?_⟩, ?_⟩⟩
  · intro p hp
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨x.property, (e x).property⟩
  · intro z hz
    refine ⟨(e ⟨z, hz⟩).val, ZFSet.mem_range.mpr ⟨⟨z, hz⟩, rfl⟩, ?_⟩
    intro w hw
    obtain ⟨x, hx⟩ := ZFSet.mem_range.mp hw
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hx
    subst h1; rw [← h2]
  · intro x₁ _ x₂ _ y _ h₁ h₂
    obtain ⟨z₁, hz₁⟩ := ZFSet.mem_range.mp h₁
    obtain ⟨z₂, hz₂⟩ := ZFSet.mem_range.mp h₂
    obtain ⟨e₁, f₁⟩ := ZFSet.pair_inj.mp hz₁
    obtain ⟨e₂, f₂⟩ := ZFSet.pair_inj.mp hz₂
    have : z₁ = z₂ := e.injective (Subtype.ext (f₁.trans f₂.symm))
    rw [← e₁, ← e₂, this]

/-- In the universe, `a` injects into `b` iff `card a ≤ card b`. -/
theorem hasInjectionIn_univ_iff {a b : ZFSet.{u}} :
    HasInjectionIn (Set.univ : Set ZFSet.{u}) a b ↔ ZFSet.card a ≤ ZFSet.card b :=
  ⟨fun ⟨_, _, hf⟩ => card_le_of_isInjection hf,
    fun h => let ⟨f, hf⟩ := isInjection_of_card_le h; ⟨f, Set.mem_univ f, hf⟩⟩

/-- The von Neumann `ω` is the `ZFSet` of the ordinal `ω`. Proved here from `zfNat_eq_toZFSet`
to keep this file's imports small (the library also has `omega0_toZFSet_eq_omega`). -/
private theorem omega0_toZFSet' : (ω : Ordinal.{u}).toZFSet = ZFSet.omega.{u} := by
  ext x
  rw [Ordinal.mem_toZFSet_iff, mem_omega_iff]
  constructor
  · rintro ⟨a, ha, rfl⟩
    obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp ha
    exact ⟨n, (zfNat_eq_toZFSet n).symm⟩
  · rintro ⟨n, rfl⟩
    exact ⟨n, Ordinal.natCast_lt_omega0 n, (zfNat_eq_toZFSet n).symm⟩

theorem card_omega : ZFSet.card ZFSet.omega.{u} = ℵ₀ := by
  rw [← omega0_toZFSet', Ordinal.card_toZFSet, Ordinal.card_omega0]

/-- In the universe, `a` is countable iff `card a ≤ ℵ₀`. -/
theorem isCountableIn_univ_iff {a : ZFSet.{u}} :
    IsCountableIn (Set.univ : Set ZFSet.{u}) a ↔ ZFSet.card a ≤ ℵ₀ := by
  rw [IsCountableIn, hasInjectionIn_univ_iff, card_omega]

/-- `card 𝒫(ω) = 𝔠`. -/
theorem card_powerset_omega :
    ZFSet.card (ZFSet.powerset ZFSet.omega.{u}) = Cardinal.continuum.{u} := by
  rw [ZFSet.card_powerset, card_omega, Cardinal.two_power_aleph0]

/-! ### Alephs -/

/-- The cardinal successor computed in the universe is the initial ordinal of `succ (card a)`. -/
theorem cardSuccIn_univ (a : ZFSet.{u}) :
    cardSuccIn (Set.univ : Set ZFSet.{u}) a = (Order.succ (ZFSet.card a)).ord.toZFSet := by
  symm
  refine eq_cardSuccIn_of_char (Set.mem_univ a) (ZFSet.isOrdinal_toZFSet _) ?_ ?_
  · rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Cardinal.card_ord, not_le]
    exact Order.lt_succ _
  · intro α hα
    obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
    rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet]
    exact Order.lt_succ_iff.mp (Cardinal.lt_ord.mp ho)

/-- `ℵ_n` computed in the universe is the von Neumann `ω_n`. -/
theorem alephNatIn_univ (n : ℕ) :
    alephNatIn (Set.univ : Set ZFSet.{u}) n = (ω_ (n : Ordinal.{u})).toZFSet := by
  induction n with
  | zero => rw [alephNatIn_zero, Nat.cast_zero, Ordinal.omega_zero, omega0_toZFSet']
  | succ n ih =>
    rw [alephNatIn, ih, cardSuccIn_univ, Ordinal.card_toZFSet, Ordinal.card_omega,
      Cardinal.succ_aleph, Cardinal.ord_aleph, Nat.cast_succ]

theorem card_alephNatIn_univ (n : ℕ) :
    ZFSet.card (alephNatIn (Set.univ : Set ZFSet.{u}) n) = ℵ_ (n : Ordinal.{u}) := by
  rw [alephNatIn_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

/-- `ω₁` computed in the universe is the von Neumann `ω₁`. -/
theorem aleph1In_univ :
    aleph1In (Set.univ : Set ZFSet.{u}) = (Ordinal.omega.{u} 1).toZFSet := by
  rw [← alephNatIn_one, alephNatIn_univ, Nat.cast_one]

/-- `ω₂` computed in the universe is the von Neumann `ω₂`. -/
theorem aleph2In_univ :
    aleph2In (Set.univ : Set ZFSet.{u}) = (Ordinal.omega.{u} 2).toZFSet := by
  rw [← alephNatIn_two, alephNatIn_univ, Nat.cast_ofNat]

theorem card_aleph1In_univ :
    ZFSet.card (aleph1In (Set.univ : Set ZFSet.{u})) = Cardinal.aleph 1 := by
  rw [aleph1In_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

theorem card_aleph2In_univ :
    ZFSet.card (aleph2In (Set.univ : Set ZFSet.{u})) = Cardinal.aleph 2 := by
  rw [aleph2In_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

/-- `ℵ_ω` computed in the universe is the von Neumann `ω_ω`. -/
theorem alephOmegaIn_univ :
    alephOmegaIn (Set.univ : Set ZFSet.{u}) = (ω_ (ω : Ordinal.{u})).toZFSet := by
  ext x
  rw [mem_alephOmegaIn_iff, Ordinal.mem_toZFSet_iff,
    ← Ordinal.apply_omega0_of_isNormal Ordinal.isNormal_omega]
  simp_rw [alephNatIn_univ, Ordinal.mem_toZFSet_iff]
  constructor
  · rintro ⟨n, a, ha, rfl⟩
    exact ⟨a, ha.trans_le (Ordinal.le_iSup (fun n : ℕ => ω_ (n : Ordinal.{u})) n), rfl⟩
  · rintro ⟨a, ha, rfl⟩
    obtain ⟨n, hn⟩ := Ordinal.lt_iSup_iff.mp ha
    exact ⟨n, a, hn, rfl⟩

theorem card_alephOmegaIn_univ :
    ZFSet.card (alephOmegaIn (Set.univ : Set ZFSet.{u})) = ℵ_ (ω : Ordinal.{u}) := by
  rw [alephOmegaIn_univ, Ordinal.card_toZFSet, Ordinal.card_omega]

/-! ### Ordinal types and von Neumann ordinals -/

/-- The elements of the von Neumann ordinal `o.toZFSet`, ordered by `⊆`, are order isomorphic to
`o.ToType`: the element `a` corresponds to the von Neumann ordinal of its position. -/
def toZFSetOrderIso (o : Ordinal.{u}) : o.ToType ≃o {x : ZFSet.{u} // x ∈ o.toZFSet} :=
  Ordinal.ToType.mk.symm.trans
    { toFun b := ⟨(b : Ordinal.{u}).toZFSet, Ordinal.toZFSet_mem_toZFSet_iff.2 b.property⟩
      invFun x := ⟨x.val.rank, by
        obtain ⟨a, ha, h⟩ := Ordinal.mem_toZFSet_iff.mp x.property
        rw [← h, Ordinal.rank_toZFSet]
        exact ha⟩
      left_inv b := Subtype.ext (Ordinal.rank_toZFSet _)
      right_inv x := by
        obtain ⟨a, _, h⟩ := Ordinal.mem_toZFSet_iff.mp x.property
        exact Subtype.ext (by simp only [← h, Ordinal.rank_toZFSet])
      map_rel_iff' {b c} := by
        change (b : Ordinal.{u}).toZFSet ⊆ (c : Ordinal.{u}).toZFSet ↔ b ≤ c
        rw [Ordinal.toZFSet_subset_toZFSet_iff]
        rfl }

theorem coe_toZFSetOrderIso (o : Ordinal.{u}) (a : o.ToType) :
    (toZFSetOrderIso o a : ZFSet.{u}) = (Ordinal.ToType.mk.symm a : Ordinal.{u}).toZFSet :=
  rfl

theorem coe_toZFSetOrderIso_mk (o : Ordinal.{u}) (b : Set.Iio o) :
    (toZFSetOrderIso o (Ordinal.ToType.mk b) : ZFSet.{u}) = (b : Ordinal.{u}).toZFSet := by
  rw [coe_toZFSetOrderIso, OrderIso.symm_apply_apply]

/-- The order of `o.ToType` is membership of the corresponding von Neumann ordinals. -/
theorem toZFSetOrderIso_mem_iff {o : Ordinal.{u}} {a b : o.ToType} :
    (toZFSetOrderIso o a : ZFSet.{u}) ∈ (toZFSetOrderIso o b : ZFSet.{u}) ↔ a < b := by
  rw [coe_toZFSetOrderIso, coe_toZFSetOrderIso, Ordinal.toZFSet_mem_toZFSet_iff,
    Subtype.coe_lt_coe, OrderIso.lt_iff_lt]

theorem toZFSetOrderIso_subset_iff {o : Ordinal.{u}} {a b : o.ToType} :
    (toZFSetOrderIso o a : ZFSet.{u}) ⊆ (toZFSetOrderIso o b : ZFSet.{u}) ↔ a ≤ b := by
  rw [coe_toZFSetOrderIso, coe_toZFSetOrderIso, Ordinal.toZFSet_subset_toZFSet_iff,
    Subtype.coe_le_coe, OrderIso.le_iff_le]

theorem toZFSetOrderIso_injective {o : Ordinal.{u}} {a b : o.ToType}
    (h : (toZFSetOrderIso o a : ZFSet.{u}) = (toZFSetOrderIso o b : ZFSet.{u})) : a = b :=
  (toZFSetOrderIso o).injective (Subtype.ext h)

theorem exists_toZFSetOrderIso_eq {o : Ordinal.{u}} {x : ZFSet.{u}} (hx : x ∈ o.toZFSet) :
    ∃ a : o.ToType, (toZFSetOrderIso o a : ZFSet.{u}) = x :=
  ⟨(toZFSetOrderIso o).symm ⟨x, hx⟩, by simp only [OrderIso.apply_symm_apply]⟩

/-- `toZFSetOrderIso` with its target rewritten along an equation `X = o.toZFSet`. -/
def toZFSetOrderIsoOfEq {o : Ordinal.{u}} {X : ZFSet.{u}} (h : X = o.toZFSet) :
    o.ToType ≃o {x : ZFSet.{u} // x ∈ X} :=
  h ▸ toZFSetOrderIso o

@[simp]
theorem coe_toZFSetOrderIsoOfEq {o : Ordinal.{u}} {X : ZFSet.{u}} (h : X = o.toZFSet)
    (a : o.ToType) : (toZFSetOrderIsoOfEq h a : ZFSet.{u}) = toZFSetOrderIso o a := by
  subst h; rfl

/-- The elements of `ω₁` computed in the universe, ordered by `⊆` (equivalently by `∈`), are
order isomorphic to `(ω₁).ToType`. -/
def aleph1InUnivOrderIso :
    (Ordinal.omega.{u} 1).ToType ≃o {x : ZFSet.{u} // x ∈ aleph1In (Set.univ : Set ZFSet.{u})} :=
  toZFSetOrderIsoOfEq aleph1In_univ

theorem coe_aleph1InUnivOrderIso (a : (Ordinal.omega.{u} 1).ToType) :
    (aleph1InUnivOrderIso a : ZFSet.{u}) = toZFSetOrderIso _ a :=
  coe_toZFSetOrderIsoOfEq _ a

theorem aleph1InUnivOrderIso_mem_iff {a b : (Ordinal.omega.{u} 1).ToType} :
    (aleph1InUnivOrderIso a : ZFSet.{u}) ∈ (aleph1InUnivOrderIso b : ZFSet.{u}) ↔ a < b := by
  rw [coe_aleph1InUnivOrderIso, coe_aleph1InUnivOrderIso, toZFSetOrderIso_mem_iff]

/-! ### Subsets -/

/-- The `ZFSet` subsets of `x` correspond to the `Set`s of elements of `x`. -/
def subsetEquivSet (x : ZFSet.{u}) :
    {A : ZFSet.{u} // A ⊆ x} ≃ Set {y : ZFSet.{u} // y ∈ x} where
  toFun A := {y | y.val ∈ A.val}
  invFun S := ⟨ZFSet.sep (fun y => ∃ h : y ∈ x, (⟨y, h⟩ : {y : ZFSet.{u} // y ∈ x}) ∈ S) x,
    ZFSet.sep_subset⟩
  left_inv A := by
    refine Subtype.ext (ZFSet.ext fun y => ?_)
    simp only [ZFSet.mem_sep, Set.mem_ofPred_eq]
    exact ⟨fun ⟨_, _, h⟩ => h, fun h => ⟨A.property h, A.property h, h⟩⟩
  right_inv S := by
    ext y
    simp only [ZFSet.mem_sep, Set.mem_ofPred_eq]
    exact ⟨fun ⟨_, _, h⟩ => h, fun h => ⟨y.property, y.property, h⟩⟩

@[simp]
theorem mem_subsetEquivSet {x : ZFSet.{u}} {A : {A : ZFSet.{u} // A ⊆ x}}
    {y : {y : ZFSet.{u} // y ∈ x}} : y ∈ subsetEquivSet x A ↔ y.val ∈ A.val :=
  Iff.rfl

@[simp]
theorem mem_subsetEquivSet_symm {x : ZFSet.{u}} {S : Set {y : ZFSet.{u} // y ∈ x}}
    {y : ZFSet.{u}} : y ∈ ((subsetEquivSet x).symm S : ZFSet.{u}) ↔ ∃ h : y ∈ x, ⟨y, h⟩ ∈ S := by
  simp only [subsetEquivSet, Equiv.coe_fn_symm_mk, ZFSet.mem_sep]
  exact ⟨fun ⟨_, h⟩ => h, fun ⟨hx, h⟩ => ⟨hx, hx, h⟩⟩

/-- Subsets of `o.ToType` correspond to `ZFSet` subsets of the von Neumann ordinal `o.toZFSet`,
along `toZFSetOrderIso`. -/
def setEquivSubset (o : Ordinal.{u}) : Set o.ToType ≃ {A : ZFSet.{u} // A ⊆ o.toZFSet} :=
  (Equiv.setCongr (toZFSetOrderIso o).toEquiv).trans (subsetEquivSet o.toZFSet).symm

theorem mem_setEquivSubset {o : Ordinal.{u}} {A : Set o.ToType} {y : ZFSet.{u}} :
    y ∈ (setEquivSubset o A : ZFSet.{u}) ↔ ∃ a ∈ A, (toZFSetOrderIso o a : ZFSet.{u}) = y := by
  simp only [setEquivSubset, Equiv.trans_apply, mem_subsetEquivSet_symm, Equiv.setCongr_apply,
    Set.mem_image]
  constructor
  · rintro ⟨_, a, ha, he⟩
    exact ⟨a, ha, congrArg Subtype.val he⟩
  · rintro ⟨a, ha, rfl⟩
    exact ⟨(toZFSetOrderIso o a).property, a, ha, rfl⟩

@[simp]
theorem toZFSetOrderIso_mem_setEquivSubset_iff {o : Ordinal.{u}} {A : Set o.ToType}
    {a : o.ToType} :
    (toZFSetOrderIso o a : ZFSet.{u}) ∈ (setEquivSubset o A : ZFSet.{u}) ↔ a ∈ A := by
  rw [mem_setEquivSubset]
  exact ⟨fun ⟨b, hb, he⟩ => toZFSetOrderIso_injective he ▸ hb, fun h => ⟨a, h, rfl⟩⟩

@[simp]
theorem mem_setEquivSubset_symm {o : Ordinal.{u}} {B : {A : ZFSet.{u} // A ⊆ o.toZFSet}}
    {a : o.ToType} :
    a ∈ (setEquivSubset o).symm B ↔ (toZFSetOrderIso o a : ZFSet.{u}) ∈ (B : ZFSet.{u}) := by
  conv_rhs => rw [← (setEquivSubset o).apply_symm_apply B]
  rw [toZFSetOrderIso_mem_setEquivSubset_iff]

theorem coe_setEquivSubset (o : Ordinal.{u}) (A : Set o.ToType) :
    ((setEquivSubset o A : ZFSet.{u}) : Set ZFSet.{u}) =
      (fun a => (toZFSetOrderIso o a : ZFSet.{u})) '' A := by
  ext y
  rw [SetLike.mem_coe, mem_setEquivSubset, Set.mem_image]

/-- Intersecting with an initial segment corresponds to intersecting with the von Neumann
ordinal. -/
theorem setEquivSubset_inter_Iio (o : Ordinal.{u}) (A : Set o.ToType) (a : o.ToType) :
    (setEquivSubset o (A ∩ Set.Iio a) : ZFSet.{u}) =
      (setEquivSubset o A : ZFSet.{u}) ∩ (toZFSetOrderIso o a : ZFSet.{u}) := by
  ext y
  rw [ZFSet.mem_inter]
  constructor
  · intro hy
    obtain ⟨b, ⟨hbA, hba⟩, rfl⟩ := mem_setEquivSubset.mp hy
    exact ⟨toZFSetOrderIso_mem_setEquivSubset_iff.2 hbA, toZFSetOrderIso_mem_iff.2 hba⟩
  · rintro ⟨hy, hya⟩
    obtain ⟨b, hbA, rfl⟩ := mem_setEquivSubset.mp hy
    exact toZFSetOrderIso_mem_setEquivSubset_iff.2 ⟨hbA, toZFSetOrderIso_mem_iff.1 hya⟩

/-- The `ZFSet` corresponding to `A` has the cardinality of `A`. -/
theorem card_setEquivSubset (o : Ordinal.{u}) (A : Set o.ToType) :
    ZFSet.card (setEquivSubset o A : ZFSet.{u}) = #A := by
  have hinj : Function.Injective fun a : o.ToType => (toZFSetOrderIso o a : ZFSet.{u}) :=
    fun _ _ h => toZFSetOrderIso_injective h
  have h1 := Cardinal.mk_image_eq_lift _ A hinj
  rw [← coe_setEquivSubset] at h1
  have h2 : #((setEquivSubset o A : ZFSet.{u}) : Set ZFSet.{u}) =
      Cardinal.lift.{u + 1, u} (ZFSet.card (setEquivSubset o A : ZFSet.{u})) :=
    ZFSet.cardinalMk_coe_sort
  rw [h2, Cardinal.lift_lift] at h1
  exact Cardinal.lift_inj.mp h1

/-! ### Graphs of functions -/

/-- The graph `{(x, f x) | x ∈ a}` of a Lean function on the elements of `a`, as a `ZFSet`. -/
def funGraph (a : ZFSet.{u}) (f : a → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun x : a => ZFSet.pair x.val (f x)

theorem pair_mem_funGraph {a : ZFSet.{u}} {f : a → ZFSet.{u}} {x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ funGraph a f ↔ ∃ h : x ∈ a, f ⟨x, h⟩ = y := by
  rw [funGraph, ZFSet.mem_range]
  constructor
  · rintro ⟨z, hz⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
    exact ⟨z.property, rfl⟩
  · rintro ⟨h, rfl⟩
    exact ⟨⟨x, h⟩, rfl⟩

theorem isFunc_funGraph {a b : ZFSet.{u}} {f : a → ZFSet.{u}} (hf : ∀ x, f x ∈ b) :
    ZFSet.IsFunc a b (funGraph a f) := by
  refine ⟨fun p hp => ?_, fun x hx => ⟨f ⟨x, hx⟩, pair_mem_funGraph.2 ⟨hx, rfl⟩, ?_⟩⟩
  · obtain ⟨z, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨z.property, hf z⟩
  · intro y hy
    obtain ⟨_, rfl⟩ := pair_mem_funGraph.1 hy
    rfl

theorem isFunction_funGraph {a : ZFSet.{u}} (f : a → ZFSet.{u}) : IsFunction (funGraph a f) := by
  refine ⟨fun p hp => ?_, fun x y₁ y₂ h₁ h₂ => ?_⟩
  · obtain ⟨z, rfl⟩ := ZFSet.mem_range.mp hp
    exact ⟨_, _, rfl⟩
  · obtain ⟨_, rfl⟩ := pair_mem_funGraph.1 h₁
    obtain ⟨_, rfl⟩ := pair_mem_funGraph.1 h₂
    rfl

theorem apply_funGraph {a : ZFSet.{u}} (f : a → ZFSet.{u}) {x : ZFSet.{u}} (hx : x ∈ a) :
    apply (funGraph a f) x = f ⟨x, hx⟩ :=
  apply_eq_of_mem (isFunction_funGraph f) (pair_mem_funGraph.2 ⟨hx, rfl⟩)

/-- Every `ZFSet` function on `a` is the graph of its values. -/
theorem funGraph_apply_eq {a b F : ZFSet.{u}} (hF : ZFSet.IsFunc a b F) :
    funGraph a (fun x => apply F x.val) = F := by
  have hFun := isFunction_of_isFunc hF
  ext p
  constructor
  · intro hp
    obtain ⟨⟨x, hx⟩, rfl⟩ := ZFSet.mem_range.mp hp
    obtain ⟨y, hy, _⟩ := hF.2 x hx
    change ZFSet.pair x (apply F x) ∈ F
    rw [apply_eq_of_mem hFun hy]
    exact hy
  · intro hp
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hp)
    exact pair_mem_funGraph.2 ⟨hx, apply_eq_of_mem hFun hp⟩

/-! ### Limit ordinals -/

/-- The library's limit ordinals (nonzero and closed under successor) are Mathlib's successor
limits. -/
theorem isLimitOrdinal_toZFSet_iff {o : Ordinal.{u}} :
    IsLimitOrdinal o.toZFSet ↔ Order.IsSuccLimit o := by
  rw [Ordinal.isSuccLimit_iff, Order.isSuccPrelimit_iff_succ_lt, IsLimitOrdinal]
  refine ⟨fun ⟨_, h0, hs⟩ => ⟨fun ho => h0 (by rw [ho, Ordinal.toZFSet_zero]), fun b hb => ?_⟩,
    fun ⟨h0, hs⟩ => ⟨ZFSet.isOrdinal_toZFSet o, fun he => h0 ?_, fun β hβ => ?_⟩⟩
  · have := hs _ (Ordinal.toZFSet_mem_toZFSet_iff.2 hb)
    rwa [← Ordinal.toZFSet_add_one, Ordinal.toZFSet_mem_toZFSet_iff,
      ← Order.succ_eq_add_one] at this
  · exact Ordinal.toZFSet_injective (he.trans Ordinal.toZFSet_zero.symm)
  · obtain ⟨b, hb, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hβ
    rw [← Ordinal.toZFSet_add_one, Ordinal.toZFSet_mem_toZFSet_iff, ← Order.succ_eq_add_one]
    exact hs b hb

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Relation
section _Consolidated_002

/-!
# Kunen's Weak Forcing Relation and the Definability Lemma

This file defines Kunen's weak forcing relation `Forces poset φ p ρ` (`p ⊩* φ(ρ)`):

1. **Atomic equality forcing** `ForcesEq poset p σ τ`, defined by well-founded recursion on
   `σ.rank` (using the symmetric density formulation where both halves recurse strictly on
   `π ∈ dom σ` and `ρ ∈ dom τ`).
2. **Atomic membership forcing** `ForcesMem poset p σ τ`, defined directly from `ForcesEq`.
3. **Internal definability of `ForcesEq` and `ForcesMem`** inside `M` via approximation tables
   `IsForcesEqApprox`, proved by strong induction on `σ.rank` and Collection in `M`.
4. **Compound forcing** `Forces poset φ p ρ` by structural recursion on `φ : ZFFormula`, together
   with the **Extension/Monotonicity Lemma**, **Density Lemma**, and **Definability Lemma**.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Atomic Weak Forcing: `ForcesEq` and `ForcesMem` -/

/-- Kunen's weak forcing relation for atomic equality `p ⊩* σ = τ`, defined by well-founded
recursion on `σ.rank`. Both halves recurse strictly on pairs `(π, ρ)` with `π ∈ dom σ` and
`ρ ∈ dom τ`. -/
def ForcesEq (poset : ForcingPoset M) (p σ τ : ZFSet.{u}) : Prop :=
  p ∈ poset.P ∧
  (∀ π : dom σ, ∀ s ∈ poset.P, ZFSet.pair π.val s ∈ σ →
    ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
      ∃ r ∈ poset.P, poset.Le r q ∧ ∃ ρ : dom τ, ∃ t ∈ poset.P,
        ZFSet.pair ρ.val t ∈ τ ∧ poset.Le r t ∧ ForcesEq poset r π.val ρ.val) ∧
  (∀ ρ : dom τ, ∀ t ∈ poset.P, ZFSet.pair ρ.val t ∈ τ →
    ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
      ∃ r ∈ poset.P, poset.Le r q ∧ ∃ π : dom σ, ∃ s ∈ poset.P,
        ZFSet.pair π.val s ∈ σ ∧ poset.Le r s ∧ ForcesEq poset r π.val ρ.val)
termination_by σ.rank
decreasing_by all_goals exact rank_lt_of_mem_dom π.property

theorem forcesEq_iff (poset : ForcingPoset M) {p σ τ : ZFSet.{u}} :
    ForcesEq poset p σ τ ↔
      p ∈ poset.P ∧
      (∀ π s, ZFSet.pair π s ∈ σ → s ∈ poset.P →
        ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
          ∃ r ∈ poset.P, poset.Le r q ∧ ∃ ρ t, ZFSet.pair ρ t ∈ τ ∧ t ∈ poset.P ∧
            poset.Le r t ∧ ForcesEq poset r π ρ) ∧
      (∀ ρ t, ZFSet.pair ρ t ∈ τ → t ∈ poset.P →
        ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
          ∃ r ∈ poset.P, poset.Le r q ∧ ∃ π s, ZFSet.pair π s ∈ σ ∧ s ∈ poset.P ∧
            poset.Le r s ∧ ForcesEq poset r π ρ) := by
  rw [ForcesEq]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · constructor
    · intro h π s hπs hs q hq hqp hqs
      obtain ⟨r, hr, hrq, ⟨ρ, _⟩, t, ht, hρt, hrt, hfeq⟩ :=
        h ⟨π, mem_dom.mpr ⟨s, hπs⟩⟩ s hs hπs q hq hqp hqs
      exact ⟨r, hr, hrq, ρ, t, hρt, ht, hrt, hfeq⟩
    · intro h ⟨π, _⟩ s hs hπs q hq hqp hqs
      obtain ⟨r, hr, hrq, ρ, t, hρt, ht, hrt, hfeq⟩ := h π s hπs hs q hq hqp hqs
      exact ⟨r, hr, hrq, ⟨ρ, mem_dom.mpr ⟨t, hρt⟩⟩, t, ht, hρt, hrt, hfeq⟩
  · constructor
    · intro h ρ t hρt ht q hq hqp hqt
      obtain ⟨r, hr, hrq, ⟨π, _⟩, s, hs, hπs, hrs, hfeq⟩ :=
        h ⟨ρ, mem_dom.mpr ⟨t, hρt⟩⟩ t ht hρt q hq hqp hqt
      exact ⟨r, hr, hrq, π, s, hπs, hs, hrs, hfeq⟩
    · intro h ⟨ρ, _⟩ t ht hρt q hq hqp hqt
      obtain ⟨r, hr, hrq, π, s, hπs, hs, hrs, hfeq⟩ := h ρ t hρt ht q hq hqp hqt
      exact ⟨r, hr, hrq, ⟨π, mem_dom.mpr ⟨s, hπs⟩⟩, s, hs, hπs, hrs, hfeq⟩

theorem ForcesEq.mem_P {poset : ForcingPoset M} {p σ τ : ZFSet.{u}}
    (h : ForcesEq poset p σ τ) : p ∈ poset.P :=
  (forcesEq_iff poset).mp h |>.1

theorem ForcesEq.mono {poset : ForcingPoset M} {p q σ τ : ZFSet.{u}}
    (h : ForcesEq poset p σ τ) (hqp : poset.Le q p) : ForcesEq poset q σ τ := by
  rw [forcesEq_iff] at h ⊢
  refine ⟨hqp.mem_left, fun π s hπs hs u hu huq hus => h.2.1 π s hπs hs u hu (huq.trans hqp) hus,
    fun ρ t hρt ht u hu huq hut => h.2.2 ρ t hρt ht u hu (huq.trans hqp) hut⟩

theorem ForcesEq.of_dense {poset : ForcingPoset M} {p σ τ : ZFSet.{u}} (hp : p ∈ poset.P)
    (hdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ ForcesEq poset r σ τ) :
    ForcesEq poset p σ τ := by
  rw [forcesEq_iff]
  refine ⟨hp, fun π s hπs hs q hq hqp hqs => ?_, fun ρ t hρt ht q hq hqp hqt => ?_⟩
  · obtain ⟨u, hu, huq, huF⟩ := hdense q hq hqp
    obtain ⟨r, hr, hru, rest⟩ := ((forcesEq_iff poset).mp huF).2.1 π s hπs hs u hu
      (poset.le_refl u hu) (huq.trans hqs)
    exact ⟨r, hr, hru.trans huq, rest⟩
  · obtain ⟨u, hu, huq, huF⟩ := hdense q hq hqp
    obtain ⟨r, hr, hru, rest⟩ := ((forcesEq_iff poset).mp huF).2.2 ρ t hρt ht u hu
      (poset.le_refl u hu) (huq.trans hqt)
    exact ⟨r, hr, hru.trans huq, rest⟩

/-- Kunen's weak forcing relation for atomic membership `p ⊩* σ ∈ τ`. -/
def ForcesMem (poset : ForcingPoset M) (p σ τ : ZFSet.{u}) : Prop :=
  p ∈ poset.P ∧
  ∀ q ∈ poset.P, poset.Le q p →
    ∃ r ∈ poset.P, poset.Le r q ∧ ∃ ρ t, ZFSet.pair ρ t ∈ τ ∧ t ∈ poset.P ∧
      poset.Le r t ∧ ForcesEq poset r σ ρ

theorem ForcesMem.mem_P {poset : ForcingPoset M} {p σ τ : ZFSet.{u}}
    (h : ForcesMem poset p σ τ) : p ∈ poset.P := h.1

theorem ForcesMem.mono {poset : ForcingPoset M} {p q σ τ : ZFSet.{u}}
    (h : ForcesMem poset p σ τ) (hqp : poset.Le q p) : ForcesMem poset q σ τ :=
  ⟨hqp.mem_left, fun u hu huq => h.2 u hu (huq.trans hqp)⟩

theorem ForcesMem.of_dense {poset : ForcingPoset M} {p σ τ : ZFSet.{u}} (hp : p ∈ poset.P)
    (hdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ ForcesMem poset r σ τ) :
    ForcesMem poset p σ τ := by
  refine ⟨hp, fun q hq hqp => ?_⟩
  obtain ⟨u, hu, huq, huF⟩ := hdense q hq hqp
  obtain ⟨r, hr, hru, rest⟩ := huF.2 u hu (poset.le_refl u hu)
  exact ⟨r, hr, hru.trans huq, rest⟩

/-! ### Internal Definability of `ForcesEq` and `ForcesMem` inside `M` -/

/-- One step of the `ForcesEq` recurrence evaluated using an approximation table `F`. -/
def ForcesEqStep (poset : ForcingPoset M) (F a b p : ZFSet.{u}) : Prop :=
  p ∈ poset.P ∧
  (∀ π ∈ dom a, ∀ s ∈ poset.P, ZFSet.pair π s ∈ a →
    ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
      ∃ r ∈ poset.P, poset.Le r q ∧ ∃ ρ ∈ dom b, ∃ t ∈ poset.P,
        ZFSet.pair ρ t ∈ b ∧ poset.Le r t ∧ r ∈ apply F (ZFSet.pair π ρ)) ∧
  (∀ ρ ∈ dom b, ∀ t ∈ poset.P, ZFSet.pair ρ t ∈ b →
    ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
      ∃ r ∈ poset.P, poset.Le r q ∧ ∃ π ∈ dom a, ∃ s ∈ poset.P,
        ZFSet.pair π s ∈ a ∧ poset.Le r s ∧ r ∈ apply F (ZFSet.pair π ρ))

/-- An approximation table `F` for `ForcesEq`: a function on a `dom × dom`-closed set of pairs
`⟨a, b⟩` assigning to each `⟨a, b⟩` the set of conditions `p ∈ P` satisfying `ForcesEqStep`. -/
def IsForcesEqApprox (poset : ForcingPoset M) (F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ z ∈ dom F, ∃ a b, z = ZFSet.pair a b) ∧
  (∀ a b, ZFSet.pair a b ∈ dom F →
    (∀ π ∈ dom a, ∀ ρ ∈ dom b, ZFSet.pair π ρ ∈ dom F) ∧
    ∀ p, p ∈ apply F (ZFSet.pair a b) ↔ ForcesEqStep poset F a b p)

/-- Uniqueness of `ForcesEq` approximation tables: for every `⟨a, b⟩ ∈ dom F`,
`p ∈ apply F ⟨a, b⟩ ↔ ForcesEq poset p a b`. -/
theorem IsForcesEqApprox.mem_apply_iff {poset : ForcingPoset M} {F : ZFSet.{u}}
    (hF : IsForcesEqApprox poset F) {a b p : ZFSet.{u}} (hab : ZFSet.pair a b ∈ dom F) :
    p ∈ apply F (ZFSet.pair a b) ↔ ForcesEq poset p a b := by
  induction hr : a.rank using WellFoundedLT.induction generalizing a b p with
  | ind α ih =>
    obtain ⟨hclosed, hstep⟩ := hF.2.2 a b hab
    rw [hstep p, forcesEq_iff]
    unfold ForcesEqStep
    refine and_congr_right fun _ => and_congr ?_ ?_
    · constructor
      · intro h π s hπs hs q hq hqp hqs
        have hπdom : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
        obtain ⟨r, hrP, hrq, ρ, hρdom, t, htP, hρt, hrt, hrF⟩ :=
          h π hπdom s hs hπs q hq hqp hqs
        have hih := ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) (p := r)
          (hclosed π hπdom ρ hρdom) rfl
        exact ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, hih.mp hrF⟩
      · intro h π hπdom s hs hπs q hq hqp hqs
        obtain ⟨r, hrP, hrq, ρ, t, hρt, htP, hrt, hfeq⟩ := h π s hπs hs q hq hqp hqs
        have hρdom : ρ ∈ dom b := mem_dom.mpr ⟨t, hρt⟩
        have hih := ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) (p := r)
          (hclosed π hπdom ρ hρdom) rfl
        exact ⟨r, hrP, hrq, ρ, hρdom, t, htP, hρt, hrt, hih.mpr hfeq⟩
    · constructor
      · intro h ρ t hρt ht q hq hqp hqt
        have hρdom : ρ ∈ dom b := mem_dom.mpr ⟨t, hρt⟩
        obtain ⟨r, hrP, hrq, π, hπdom, s, hsP, hπs, hrs, hrF⟩ :=
          h ρ hρdom t ht hρt q hq hqp hqt
        have hih := ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) (p := r)
          (hclosed π hπdom ρ hρdom) rfl
        exact ⟨r, hrP, hrq, π, s, hπs, hsP, hrs, hih.mp hrF⟩
      · intro h ρ hρdom t ht hρt q hq hqp hqt
        obtain ⟨r, hrP, hrq, π, s, hπs, hsP, hrs, hfeq⟩ := h ρ t hρt ht q hq hqp hqt
        have hπdom : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
        have hih := ih π.rank (hr ▸ rank_lt_of_mem_dom hπdom) (p := r)
          (hclosed π hπdom ρ hρdom) rfl
        exact ⟨r, hrP, hrq, π, hπdom, s, hsP, hπs, hrs, hih.mpr hfeq⟩

theorem IsForcesEqApprox.agree {poset : ForcingPoset M} {F₁ F₂ : ZFSet.{u}}
    (h₁ : IsForcesEqApprox poset F₁) (h₂ : IsForcesEqApprox poset F₂) {z : ZFSet.{u}}
    (hz₁ : z ∈ dom F₁) (hz₂ : z ∈ dom F₂) : apply F₁ z = apply F₂ z := by
  obtain ⟨a, b, rfl⟩ := h₁.2.1 z hz₁
  ext p
  rw [h₁.mem_apply_iff hz₁, h₂.mem_apply_iff hz₂]

/-- `ForcesEqStep poset F a b p` is definable in `M` (as a 4-ary predicate on `(F, a, b, p)`). -/
theorem definable_forcesEqStep (poset : ForcingPoset M) :
    DefinablePred M (fun ρ => ForcesEqStep poset (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  -- Helper: `r ∈ apply F (pair π η)` for any `F ∈ M`.
  -- By definition of `apply = ⋃₀ sep`, `r ∈ apply F (pair π η)` is equivalent to
  -- `∃ c ∈ M, c = pair π η ∧ ∃ w ∈ M, pair c w ∈ F ∧ r ∈ w`.
  have hMemApply : DefinablePred M (fun ρ =>
      ρ 0 ∈ apply (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) := by
    have h1 : DefinablePred M (fun ρ =>
        ∃ c ∈ M, c = ZFSet.pair (ρ 2) (ρ 3) ∧
          ∃ w ∈ M, ZFSet.pair c w ∈ ρ 1 ∧ ρ 0 ∈ w) :=
      DefinablePred.ex
        ((Delta0Pred.isPair hTrans hNe 3 4 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.pair_mem hTrans hNe 1 0 3).toDefinable.and
              (DefinablePred.mem hNe 2 0))))
    refine h1.of_iff fun ρ hρ => ?_
    unfold apply
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨c, _, rfl, w, _, hwF, hrw⟩
      exact ⟨w, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hwF⟩, hwF⟩, hrw⟩
    · rintro ⟨w, hwsep, hrw⟩
      obtain ⟨_, hwF⟩ := ZFSet.mem_sep.mp hwsep
      have hFM : ρ 1 ∈ M := hρ 1
      have hwM : w ∈ M := hTrans (ran_mem hFM) (mem_ran.mpr ⟨_, hwF⟩)
      exact ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, w, hwM, hwF, hrw⟩
  -- Build Half 1 on `(F, a, b, p)`:
  -- `∀ z ∈ a, ∀ π ∈ M, ∀ s ∈ P, z = pair π s → ∀ q ∈ P, q ≤ p → q ≤ s →
  --   ∃ r ∈ P, r ≤ q ∧ ∃ w ∈ b, ∃ η ∈ M, ∃ t ∈ P, w = pair η t ∧ r ≤ t ∧ r ∈ apply F (pair π η)`
  -- Even simpler: quantify `π ∈ dom a` via `∃ da ∈ M, da = dom a ∧ ∀ π ∈ da, ...`!
  have hHalf : DefinablePred M (fun ρ =>
      ∀ π ∈ dom (ρ 1), ∀ s ∈ poset.P, ZFSet.pair π s ∈ ρ 1 →
        ∀ q ∈ poset.P, poset.Le q (ρ 3) → poset.Le q s →
          ∃ r ∈ poset.P, poset.Le r q ∧ ∃ η ∈ dom (ρ 2), ∃ t ∈ poset.P,
            ZFSet.pair η t ∈ ρ 2 ∧ poset.Le r t ∧ r ∈ apply (ρ 0) (ZFSet.pair π η)) := by
    -- Under `∃ da ∈ M, da = dom (ρ 1) ∧ ∃ db ∈ M, db = dom (ρ 2) ∧ ...`:
    -- At level (db=0, da=1, F=2, a=3, b=4, p=5):
    --   `∀ π ∈ 1` (π=0, db=1, da=2, F=3, a=4, b=5, p=6):
    --   `∀ s ∈ P` (s=0, π=1, db=2, da=3, F=4, a=5, b=6, p=7):
    --   `pair π s ∈ a →`
    --   `∀ q ∈ P` (q=0, s=1, π=2, db=3, da=4, F=5, a=6, b=7, p=8):
    --   `q ≤ p → q ≤ s →`
    --   `∃ r ∈ P` (r=0, q=1, s=2, π=3, db=4, da=5, F=6, a=7, b=8, p=9):
    --   `r ≤ q ∧`
    --   `∃ η ∈ 4` (η=0, r=1, q=2, s=3, π=4, db=5, da=6, F=7, a=8, b=9, p=10):
    --   `∃ t ∈ P` (t=0, η=1, r=2, q=3, s=4, π=5, db=6, da=7, F=8, a=9, b=10, p=11):
    --   `pair η t ∈ b ∧ r ≤ t ∧ r ∈ apply F (pair π η)`
    have hCore : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 10 ∧ poset.Le (ρ 2) (ρ 0) ∧
          ρ 2 ∈ apply (ρ 8) (ZFSet.pair (ρ 5) (ρ 1))) :=
      (Delta0Pred.pair_mem hTrans hNe 1 0 10).toDefinable.and
        ((poset.delta0_le 2 0).toDefinable.and
          (hMemApply.reindex (fun | 0 => 2 | 1 => 8 | 2 => 5 | 3 => 1 | n => n)))
    have hR : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) ∧
          ∃ η ∈ ρ 4, ∃ t ∈ poset.P,
            ZFSet.pair η t ∈ ρ 8 ∧ poset.Le (ρ 0) t ∧ ρ 0 ∈ apply (ρ 6) (ZFSet.pair (ρ 3) η)) :=
      (poset.delta0_le 0 1).toDefinable.and
        (DefinablePred.bex hTrans 4 (DefinablePred.bex_const hTrans poset.P_mem hCore))
    have hQ : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 8) → poset.Le (ρ 0) (ρ 1) →
          ∃ r ∈ poset.P, poset.Le r (ρ 0) ∧
            ∃ η ∈ ρ 3, ∃ t ∈ poset.P,
              ZFSet.pair η t ∈ ρ 7 ∧ poset.Le r t ∧ r ∈ apply (ρ 5) (ZFSet.pair (ρ 2) η)) :=
      (poset.delta0_le 0 8).toDefinable.imp
        ((poset.delta0_le 0 1).toDefinable.imp
          (DefinablePred.bex_const hTrans poset.P_mem hR))
    have hS : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 5 →
          ∀ q ∈ poset.P, poset.Le q (ρ 7) → poset.Le q (ρ 0) →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ η ∈ ρ 2, ∃ t ∈ poset.P,
                ZFSet.pair η t ∈ ρ 6 ∧ poset.Le r t ∧ r ∈ apply (ρ 4) (ZFSet.pair (ρ 1) η)) :=
      (Delta0Pred.pair_mem hTrans hNe 1 0 5).toDefinable.imp
        (DefinablePred.ball_const hTrans poset.P_mem hQ)
    have hBody : DefinablePred M (fun ρ =>
        ∀ π ∈ ρ 1, ∀ s ∈ poset.P, ZFSet.pair π s ∈ ρ 3 →
          ∀ q ∈ poset.P, poset.Le q (ρ 5) → poset.Le q s →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ η ∈ ρ 0, ∃ t ∈ poset.P,
                ZFSet.pair η t ∈ ρ 4 ∧ poset.Le r t ∧ r ∈ apply (ρ 2) (ZFSet.pair π η)) :=
      DefinablePred.ball hTrans 1 (DefinablePred.ball_const hTrans poset.P_mem hS)
    have hWrapped : DefinablePred M (fun ρ =>
        ∃ da ∈ M, da = dom (ρ 1) ∧ ∃ db ∈ M, db = dom (ρ 2) ∧
          ∀ π ∈ da, ∀ s ∈ poset.P, ZFSet.pair π s ∈ ρ 1 →
            ∀ q ∈ poset.P, poset.Le q (ρ 3) → poset.Le q s →
              ∃ r ∈ poset.P, poset.Le r q ∧ ∃ η ∈ db, ∃ t ∈ poset.P,
                ZFSet.pair η t ∈ ρ 2 ∧ poset.Le r t ∧ r ∈ apply (ρ 0) (ZFSet.pair π η)) :=
      DefinablePred.ex
        ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.isDom hTrans hNe 4 0).toDefinable.and hBody)))
    refine hWrapped.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨da, _, rfl, db, _, rfl, h⟩
      exact h
    · intro h
      exact ⟨dom (ρ 1), dom_mem (hρ 1), rfl, dom (ρ 2), dom_mem (hρ 2), rfl, h⟩
  -- Half 2 is obtained symmetrically!
  have hHalf2 : DefinablePred M (fun ρ =>
      ∀ η ∈ dom (ρ 2), ∀ t ∈ poset.P, ZFSet.pair η t ∈ ρ 2 →
        ∀ q ∈ poset.P, poset.Le q (ρ 3) → poset.Le q t →
          ∃ r ∈ poset.P, poset.Le r q ∧ ∃ π ∈ dom (ρ 1), ∃ s ∈ poset.P,
            ZFSet.pair π s ∈ ρ 1 ∧ poset.Le r s ∧ r ∈ apply (ρ 0) (ZFSet.pair π η)) := by
    have hCore : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 9 ∧ poset.Le (ρ 2) (ρ 0) ∧
          ρ 2 ∈ apply (ρ 8) (ZFSet.pair (ρ 1) (ρ 5))) :=
      (Delta0Pred.pair_mem hTrans hNe 1 0 9).toDefinable.and
        ((poset.delta0_le 2 0).toDefinable.and
          (hMemApply.reindex (fun | 0 => 2 | 1 => 8 | 2 => 1 | 3 => 5 | n => n)))
    have hR : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) ∧
          ∃ π ∈ ρ 5, ∃ s ∈ poset.P,
            ZFSet.pair π s ∈ ρ 7 ∧ poset.Le (ρ 0) s ∧ ρ 0 ∈ apply (ρ 6) (ZFSet.pair π (ρ 3))) :=
      (poset.delta0_le 0 1).toDefinable.and
        (DefinablePred.bex hTrans 5 (DefinablePred.bex_const hTrans poset.P_mem hCore))
    have hQ : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 8) → poset.Le (ρ 0) (ρ 1) →
          ∃ r ∈ poset.P, poset.Le r (ρ 0) ∧
            ∃ π ∈ ρ 4, ∃ s ∈ poset.P,
              ZFSet.pair π s ∈ ρ 6 ∧ poset.Le r s ∧ r ∈ apply (ρ 5) (ZFSet.pair π (ρ 2))) :=
      (poset.delta0_le 0 8).toDefinable.imp
        ((poset.delta0_le 0 1).toDefinable.imp
          (DefinablePred.bex_const hTrans poset.P_mem hR))
    have hT : DefinablePred M (fun ρ =>
        ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 6 →
          ∀ q ∈ poset.P, poset.Le q (ρ 7) → poset.Le q (ρ 0) →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ π ∈ ρ 3, ∃ s ∈ poset.P,
                ZFSet.pair π s ∈ ρ 5 ∧ poset.Le r s ∧ r ∈ apply (ρ 4) (ZFSet.pair π (ρ 1))) :=
      (Delta0Pred.pair_mem hTrans hNe 1 0 6).toDefinable.imp
        (DefinablePred.ball_const hTrans poset.P_mem hQ)
    have hBody : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, ∀ t ∈ poset.P, ZFSet.pair η t ∈ ρ 4 →
          ∀ q ∈ poset.P, poset.Le q (ρ 5) → poset.Le q t →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ π ∈ ρ 1, ∃ s ∈ poset.P,
                ZFSet.pair π s ∈ ρ 3 ∧ poset.Le r s ∧ r ∈ apply (ρ 2) (ZFSet.pair π η)) :=
      DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans poset.P_mem hT)
    have hWrapped : DefinablePred M (fun ρ =>
        ∃ da ∈ M, da = dom (ρ 1) ∧ ∃ db ∈ M, db = dom (ρ 2) ∧
          ∀ η ∈ db, ∀ t ∈ poset.P, ZFSet.pair η t ∈ ρ 2 →
            ∀ q ∈ poset.P, poset.Le q (ρ 3) → poset.Le q t →
              ∃ r ∈ poset.P, poset.Le r q ∧ ∃ π ∈ da, ∃ s ∈ poset.P,
                ZFSet.pair π s ∈ ρ 1 ∧ poset.Le r s ∧ r ∈ apply (ρ 0) (ZFSet.pair π η)) :=
      DefinablePred.ex
        ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
          (DefinablePred.ex
            ((Delta0Pred.isDom hTrans hNe 4 0).toDefinable.and hBody)))
    refine hWrapped.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨da, _, rfl, db, _, rfl, h⟩
      exact h
    · intro h
      exact ⟨dom (ρ 1), dom_mem (hρ 1), rfl, dom (ρ 2), dom_mem (hρ 2), rfl, h⟩
  exact (DefinablePred.mem_const poset.P_mem 3).and (hHalf.and hHalf2)

theorem definable1_isForcesEqApprox (poset : ForcingPoset M) :
    Definable1 M (IsForcesEqApprox poset) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hStepDef := definable_forcesEqStep poset
  -- Express `IsForcesEqApprox poset F` for `F ∈ M`:
  -- `IsFunction F ∧ ∃ d ∈ M, d = dom F ∧
  --   ∀ z ∈ d, ∃ a ∈ M, ∃ b ∈ M, z = pair a b ∧
  --     (∃ da ∈ M, da = dom a ∧ ∃ db ∈ M, db = dom b ∧ ∀ π ∈ da, ∀ ρ ∈ db, pair π ρ ∈ d) ∧
  --     ∃ w ∈ M, pair z w ∈ F ∧ ∀ p ∈ M, (p ∈ w ↔ ForcesEqStep poset F a b p)`
  have hClosure : DefinablePred M (fun ρ =>
      ∃ da ∈ M, da = dom (ρ 1) ∧ ∃ db ∈ M, db = dom (ρ 0) ∧
        ∀ π ∈ da, ∀ η ∈ db, ZFSet.pair π η ∈ ρ 3) :=
    DefinablePred.ex
      ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
        (DefinablePred.ex
          ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and
            (DefinablePred.ball hTrans 1
              (DefinablePred.ball hTrans 1
                (Delta0Pred.pair_mem hTrans hNe 1 0 7).toDefinable)))))
  have hValIff : DefinablePred M (fun ρ =>
      ∃ w ∈ M, ZFSet.pair (ρ 2) w ∈ ρ 4 ∧
        ∀ p ∈ M, p ∈ w ↔ ForcesEqStep poset (ρ 4) (ρ 1) (ρ 0) p) :=
    DefinablePred.ex
      ((Delta0Pred.pair_mem hTrans hNe 3 0 5).toDefinable.and
        (DefinablePred.all
          ((DefinablePred.mem hNe 0 1).iff
            (hStepDef.reindex (fun | 0 => 6 | 1 => 3 | 2 => 2 | 3 => 0 | n => n)))))
  have hPairSpec : DefinablePred M (fun ρ =>
      ∃ a ∈ M, ∃ b ∈ M, ρ 0 = ZFSet.pair a b ∧
        (∃ da ∈ M, da = dom a ∧ ∃ db ∈ M, db = dom b ∧
          ∀ π ∈ da, ∀ η ∈ db, ZFSet.pair π η ∈ ρ 1) ∧
        ∃ w ∈ M, ZFSet.pair (ρ 0) w ∈ ρ 2 ∧
          ∀ p ∈ M, p ∈ w ↔ ForcesEqStep poset (ρ 2) a b p) :=
    DefinablePred.ex
      (DefinablePred.ex
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and (hClosure.and hValIff)))
  have hFull : DefinablePred M (fun ρ =>
      IsFunction (ρ 0) ∧
      ∃ d ∈ M, d = dom (ρ 0) ∧ ∀ z ∈ d,
        ∃ a ∈ M, ∃ b ∈ M, z = ZFSet.pair a b ∧
          (∃ da ∈ M, da = dom a ∧ ∃ db ∈ M, db = dom b ∧
            ∀ π ∈ da, ∀ η ∈ db, ZFSet.pair π η ∈ d) ∧
          ∃ w ∈ M, ZFSet.pair z w ∈ ρ 0 ∧
            ∀ p ∈ M, p ∈ w ↔ ForcesEqStep poset (ρ 0) a b p) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex
        ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
          (DefinablePred.ball hTrans 0 hPairSpec)))
  refine hFull.of_iff fun ρ hρ => ?_
  have hFM : ρ 0 ∈ M := hρ 0
  unfold IsForcesEqApprox
  refine and_congr_right fun hfunc => ?_
  constructor
  · rintro ⟨d, _, rfl, hall⟩
    refine ⟨fun z hz => ?_, fun a b hab => ?_⟩
    · obtain ⟨a, _, b, _, rfl, _, _⟩ := hall z hz
      exact ⟨a, b, rfl⟩
    · obtain ⟨a', _, b', _, hpair, ⟨da, _, rfl, db, _, rfl, hcl⟩, w, _, hwF, hwiff⟩ :=
        hall (ZFSet.pair a b) hab
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hweq : apply (ρ 0) (ZFSet.pair a b) = w := apply_eq_of_mem hfunc hwF
      refine ⟨hcl, fun p => ?_⟩
      rw [hweq]
      constructor
      · intro hpw
        exact (hwiff p (hTrans (hTrans (ran_mem hFM) (mem_ran.mpr ⟨_, hwF⟩)) hpw)).mp hpw
      · intro hst
        exact (hwiff p (hTrans poset.P_mem hst.1)).mpr hst
  · rintro ⟨hpairs, hdom⟩
    refine ⟨dom (ρ 0), dom_mem hFM, rfl, fun z hz => ?_⟩
    obtain ⟨a, b, rfl⟩ := hpairs z hz
    have habM : ZFSet.pair a b ∈ M := hTrans (dom_mem hFM) hz
    have haM : a ∈ M := hTrans (hTrans habM (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
    have hbM : b ∈ M := hTrans (hTrans habM (ZFSet.mem_pair.mpr (Or.inr rfl)))
      (ZFSet.mem_pair.mpr (Or.inr rfl))
    obtain ⟨hcl, hiff⟩ := hdom a b hz
    refine ⟨a, haM, b, hbM, rfl, ⟨dom a, dom_mem haM, rfl, dom b, dom_mem hbM, rfl, hcl⟩,
      apply (ρ 0) (ZFSet.pair a b), apply_mem hFM habM, pair_apply_mem hfunc hz,
      fun p _ => hiff p⟩

/-- For every `a, b ∈ M`, there exists a `ForcesEq` approximation table `F ∈ M` containing
`⟨a, b⟩` in its domain. -/
theorem exists_forcesEqApprox_mem (poset : ForcingPoset M) {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) :
    ∃ F ∈ M, IsForcesEqApprox poset F ∧ ZFSet.pair a b ∈ dom F := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hApproxDef := definable1_isForcesEqApprox poset
  induction hr : a.rank using WellFoundedLT.induction generalizing a b with
  | ind α ih =>
    let D := ZFSet.prod (dom a) (dom b)
    have hDM : D ∈ M := TransitiveModel.prod_mem (dom_mem ha) (dom_mem hb)
    have hPDef : Definable2 M (fun z F => IsForcesEqApprox poset F ∧ z ∈ dom F) :=
      (hApproxDef.reindex (fun | 0 => 1 | n => n)).and
        (Delta0Pred.mem_dom hTrans hNe 0 1).toDefinable
    have hex : ∀ z ∈ D, ∃ F ∈ M, IsForcesEqApprox poset F ∧ z ∈ dom F := by
      intro z hz
      obtain ⟨π, hπ, ρ, hρ, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ih π.rank (hr ▸ rank_lt_of_mem_dom hπ) (hTrans (dom_mem ha) hπ)
        (hTrans (dom_mem hb) hρ) rfl
    obtain ⟨B, hBM, hB⟩ := TransitiveModel.collection_of_definable hPDef hDM hex
    let B' := ZFSet.sep (IsForcesEqApprox poset) B
    have hB'M : B' ∈ M := TransitiveModel.sep_mem_of_definable hApproxDef hBM
    let F₀ := ZFSet.sUnion B'
    have hF₀M : F₀ ∈ M := TransitiveModel.sUnion_mem hB'M
    have hF₀_func : IsFunction F₀ := by
      refine ⟨fun p hp => ?_, fun z w₁ w₂ h₁ h₂ => ?_⟩
      · obtain ⟨F, hFB', hpF⟩ := ZFSet.mem_sUnion.mp hp
        exact (ZFSet.mem_sep.mp hFB').2.1.1 p hpF
      · obtain ⟨F₁, hF₁B', hp₁⟩ := ZFSet.mem_sUnion.mp h₁
        obtain ⟨F₂, hF₂B', hp₂⟩ := ZFSet.mem_sUnion.mp h₂
        have ha₁ := (ZFSet.mem_sep.mp hF₁B').2
        have ha₂ := (ZFSet.mem_sep.mp hF₂B').2
        rw [← apply_eq_of_mem ha₁.1 hp₁, ← apply_eq_of_mem ha₂.1 hp₂]
        exact ha₁.agree ha₂ (mem_dom.mpr ⟨w₁, hp₁⟩) (mem_dom.mpr ⟨w₂, hp₂⟩)
    have hdom_F₀ : ∀ z, z ∈ dom F₀ ↔ ∃ F ∈ B', z ∈ dom F := by
      intro z
      simp only [mem_dom, F₀, ZFSet.mem_sUnion]
      exact ⟨fun ⟨w, F, hFB', hwF⟩ => ⟨F, hFB', w, hwF⟩,
        fun ⟨F, hFB', w, hwF⟩ => ⟨w, F, hFB', hwF⟩⟩
    have hF₀_approx : IsForcesEqApprox poset F₀ := by
      refine ⟨hF₀_func, fun z hz => ?_, fun x y hxy => ?_⟩
      · obtain ⟨F, hFB', hzF⟩ := (hdom_F₀ z).mp hz
        exact (ZFSet.mem_sep.mp hFB').2.2.1 z hzF
      · obtain ⟨F, hFB', hxyF⟩ := (hdom_F₀ _).mp hxy
        have haF := (ZFSet.mem_sep.mp hFB').2
        have hFsub : F ⊆ F₀ := fun p hp => ZFSet.mem_sUnion.mpr ⟨F, hFB', hp⟩
        obtain ⟨hcl, hiff⟩ := haF.2.2 x y hxyF
        have happ : ∀ z ∈ dom F, apply F₀ z = apply F z := fun z hz =>
          apply_eq_of_mem hF₀_func (hFsub (pair_apply_mem haF.1 hz))
        refine ⟨fun π hπ ρ hρ => (hdom_F₀ _).mpr ⟨F, hFB', hcl π hπ ρ hρ⟩, fun p => ?_⟩
        rw [happ _ hxyF, hiff p]
        unfold ForcesEqStep
        refine and_congr_right fun _ => and_congr ?_ ?_
        · refine forall_congr' fun π => imp_congr_right fun hπ =>
            forall_congr' fun s => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
            imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
            and_congr_right fun _ => exists_congr fun ρ => and_congr_right fun hρ =>
            exists_congr fun t => and_congr_right fun _ => and_congr_right fun _ =>
            and_congr_right fun _ => ?_
          rw [happ _ (hcl π hπ ρ hρ)]
        · refine forall_congr' fun ρ => imp_congr_right fun hρ =>
            forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
            imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
            and_congr_right fun _ => exists_congr fun π => and_congr_right fun hπ =>
            exists_congr fun s => and_congr_right fun _ => and_congr_right fun _ =>
            and_congr_right fun _ => ?_
          rw [happ _ (hcl π hπ ρ hρ)]
    have hD_sub : D ⊆ dom F₀ := by
      intro z hz
      obtain ⟨F, hFB, haF, hzF⟩ := hB z hz
      exact (hdom_F₀ z).mpr ⟨F, ZFSet.mem_sep.mpr ⟨hFB, haF⟩, hzF⟩
    by_cases habdom : ZFSet.pair a b ∈ dom F₀
    · exact ⟨F₀, hF₀M, hF₀_approx, habdom⟩
    · have hStepDef1 : Definable1 M (fun p => ForcesEqStep poset F₀ a b p) := by
        have h0 := definable_forcesEqStep poset
        exact ((h0.spec hF₀M).spec ha).spec hb
      let val_ab := ZFSet.sep (fun p => ForcesEqStep poset F₀ a b p) poset.P
      have hvalM : val_ab ∈ M := TransitiveModel.sep_mem_of_definable hStepDef1 poset.P_mem
      let F₁ := insert (ZFSet.pair (ZFSet.pair a b) val_ab) F₀
      have hF₁M : F₁ ∈ M := TransitiveModel.insert_mem
        (TransitiveModel.pair_mem (TransitiveModel.pair_mem ha hb) hvalM) hF₀M
      have hF₁_func : IsFunction F₁ := by
        refine ⟨fun p hp => ?_, fun z w₁ w₂ h₁ h₂ => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hp with rfl | hp₀
          · exact ⟨ZFSet.pair a b, val_ab, rfl⟩
          · exact hF₀_func.1 p hp₀
        · rcases ZFSet.mem_insert_iff.mp h₁ with h1 | h1 <;>
            rcases ZFSet.mem_insert_iff.mp h₂ with h2 | h2
          · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1
            exact (habdom (mem_dom.mpr ⟨w₂, h2⟩)).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
            exact (habdom (mem_dom.mpr ⟨w₁, h1⟩)).elim
          · exact hF₀_func.2 z w₁ w₂ h1 h2
      have hdom_F₁ : dom F₁ = insert (ZFSet.pair a b) (dom F₀) := by
        ext z
        simp only [mem_dom, F₁, ZFSet.mem_insert_iff, ZFSet.pair_inj]
        constructor
        · rintro ⟨w, ⟨rfl, _⟩ | hw⟩
          · exact Or.inl rfl
          · exact Or.inr ⟨w, hw⟩
        · rintro (rfl | ⟨w, hw⟩)
          · exact ⟨val_ab, Or.inl ⟨rfl, rfl⟩⟩
          · exact ⟨w, Or.inr hw⟩
      have happ_old : ∀ z ∈ dom F₀, apply F₁ z = apply F₀ z := fun z hz =>
        apply_eq_of_mem hF₁_func (ZFSet.mem_insert_of_mem _ (pair_apply_mem hF₀_func hz))
      have hF₁_approx : IsForcesEqApprox poset F₁ := by
        refine ⟨hF₁_func, fun z hz => ?_, fun x y hxy => ?_⟩
        · rw [hdom_F₁] at hz
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hz₀
          · exact ⟨a, b, rfl⟩
          · exact hF₀_approx.2.1 z hz₀
        · rw [hdom_F₁] at hxy
          rcases ZFSet.mem_insert_iff.mp hxy with heq | hxy₀
          · obtain ⟨hxa, hyb⟩ := ZFSet.pair_inj.mp heq
            rw [hxa, hyb]
            have hcl : ∀ π ∈ dom a, ∀ ρ ∈ dom b, ZFSet.pair π ρ ∈ dom F₁ := fun π hπ ρ hρ =>
              hdom_F₁ ▸ ZFSet.mem_insert_of_mem _ (hD_sub (ZFSet.pair_mem_prod.mpr ⟨hπ, hρ⟩))
            refine ⟨hcl, fun p => ?_⟩
            rw [apply_eq_of_mem hF₁_func (ZFSet.mem_insert _ _), ZFSet.mem_sep]
            have hstep_eq : ForcesEqStep poset F₀ a b p ↔ ForcesEqStep poset F₁ a b p := by
              unfold ForcesEqStep
              refine and_congr_right fun _ => and_congr ?_ ?_
              · refine forall_congr' fun π => imp_congr_right fun hπ =>
                  forall_congr' fun s => imp_congr_right fun _ => imp_congr_right fun _ =>
                  forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
                  imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
                  and_congr_right fun _ => exists_congr fun ρ => and_congr_right fun hρ =>
                  exists_congr fun t => and_congr_right fun _ => and_congr_right fun _ =>
                  and_congr_right fun _ => ?_
                rw [happ_old _ (hD_sub (ZFSet.pair_mem_prod.mpr ⟨hπ, hρ⟩))]
              · refine forall_congr' fun ρ => imp_congr_right fun hρ =>
                  forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
                  forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
                  imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
                  and_congr_right fun _ => exists_congr fun π => and_congr_right fun hπ =>
                  exists_congr fun s => and_congr_right fun _ => and_congr_right fun _ =>
                  and_congr_right fun _ => ?_
                rw [happ_old _ (hD_sub (ZFSet.pair_mem_prod.mpr ⟨hπ, hρ⟩))]
            rw [← hstep_eq]
            exact ⟨And.right, fun h => ⟨h.1, h⟩⟩
          · obtain ⟨hcl, hiff⟩ := hF₀_approx.2.2 x y hxy₀
            refine ⟨fun π hπ ρ hρ => hdom_F₁ ▸ ZFSet.mem_insert_of_mem _ (hcl π hπ ρ hρ),
              fun p => ?_⟩
            rw [happ_old _ hxy₀, hiff p]
            unfold ForcesEqStep
            refine and_congr_right fun _ => and_congr ?_ ?_
            · refine forall_congr' fun π => imp_congr_right fun hπ =>
                forall_congr' fun s => imp_congr_right fun _ => imp_congr_right fun _ =>
                forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
                imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
                and_congr_right fun _ => exists_congr fun ρ => and_congr_right fun hρ =>
                exists_congr fun t => and_congr_right fun _ => and_congr_right fun _ =>
                and_congr_right fun _ => ?_
              rw [happ_old _ (hcl π hπ ρ hρ)]
            · refine forall_congr' fun ρ => imp_congr_right fun hρ =>
                forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
                forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
                imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
                and_congr_right fun _ => exists_congr fun π => and_congr_right fun hπ =>
                exists_congr fun s => and_congr_right fun _ => and_congr_right fun _ =>
                and_congr_right fun _ => ?_
              rw [happ_old _ (hcl π hπ ρ hρ)]
      exact ⟨F₁, hF₁M, hF₁_approx, hdom_F₁ ▸ ZFSet.mem_insert _ _⟩

/-- **Definability of atomic equality forcing:** `ForcesEq poset p σ τ` is `Definable3 M`. -/
theorem definable3_forcesEq (poset : ForcingPoset M) :
    Definable3 M (fun p σ τ => ForcesEq poset p σ τ) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hApproxDef := definable1_isForcesEqApprox poset
  -- `ForcesEq poset p σ τ ↔ ∃ F ∈ M, IsForcesEqApprox poset F ∧
  --   ∃ c ∈ M, c = pair σ τ ∧ ∃ w ∈ M, pair c w ∈ F ∧ p ∈ w`
  have hEx : DefinablePred M (fun ρ =>
      ∃ F ∈ M, IsForcesEqApprox poset F ∧
        ∃ c ∈ M, c = ZFSet.pair (ρ 1) (ρ 2) ∧
          ∃ w ∈ M, ZFSet.pair c w ∈ F ∧ ρ 0 ∈ w) :=
    DefinablePred.ex
      (hApproxDef.and
        (DefinablePred.ex
          ((Delta0Pred.isPair hTrans hNe 3 4 0).toDefinable.and
            (DefinablePred.ex
              ((Delta0Pred.pair_mem hTrans hNe 1 0 2).toDefinable.and
                (DefinablePred.mem hNe 3 0))))))
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨F, _, hF, c, _, rfl, w, _, hwF, hpw⟩
    have hdom : ZFSet.pair (ρ 1) (ρ 2) ∈ dom F := mem_dom.mpr ⟨w, hwF⟩
    rw [← apply_eq_of_mem hF.1 hwF] at hpw
    exact (hF.mem_apply_iff hdom).mp hpw
  · intro hfeq
    obtain ⟨F, hFM, hF, hdom⟩ := exists_forcesEqApprox_mem poset (hρ 1) (hρ 2)
    have hcM : ZFSet.pair (ρ 1) (ρ 2) ∈ M := TransitiveModel.pair_mem (hρ 1) (hρ 2)
    refine ⟨F, hFM, hF, ZFSet.pair (ρ 1) (ρ 2), hcM, rfl,
      apply F (ZFSet.pair (ρ 1) (ρ 2)), apply_mem hFM hcM, pair_apply_mem hF.1 hdom,
      (hF.mem_apply_iff hdom).mpr hfeq⟩

/-- **Definability of atomic membership forcing:** `ForcesMem poset p σ τ` is `Definable3 M`. -/
theorem definable3_forcesMem (poset : ForcingPoset M) :
    Definable3 M (fun p σ τ => ForcesMem poset p σ τ) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hEqDef := definable3_forcesEq poset
  -- Express `∃ ρ t, pair ρ t ∈ τ ∧ t ∈ P ∧ r ≤ t ∧ ForcesEq poset r σ ρ`
  -- using `∃ dτ ∈ M, dτ = dom τ ∧ ...`
  have hInner : DefinablePred M (fun ρ =>
      ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 7 ∧ poset.Le (ρ 2) (ρ 0) ∧
        ForcesEq poset (ρ 2) (ρ 6) (ρ 1)) :=
    (Delta0Pred.pair_mem hTrans hNe 1 0 7).toDefinable.and
      ((poset.delta0_le 2 0).toDefinable.and
        (hEqDef.reindex (fun | 0 => 2 | 1 => 6 | 2 => 1 | n => n)))
  have hR : DefinablePred M (fun ρ =>
      poset.Le (ρ 0) (ρ 1) ∧
        ∃ η ∈ ρ 2, ∃ t ∈ poset.P,
          ZFSet.pair η t ∈ ρ 5 ∧ poset.Le (ρ 0) t ∧ ForcesEq poset (ρ 0) (ρ 4) η) :=
    (poset.delta0_le 0 1).toDefinable.and
      (DefinablePred.bex hTrans 2 (DefinablePred.bex_const hTrans poset.P_mem hInner))
  have hQ : DefinablePred M (fun ρ =>
      poset.Le (ρ 0) (ρ 2) →
        ∃ r ∈ poset.P, poset.Le r (ρ 0) ∧
          ∃ η ∈ ρ 1, ∃ t ∈ poset.P,
            ZFSet.pair η t ∈ ρ 4 ∧ poset.Le r t ∧ ForcesEq poset r (ρ 3) η) :=
    (poset.delta0_le 0 2).toDefinable.imp (DefinablePred.bex_const hTrans poset.P_mem hR)
  have hWrapped : DefinablePred M (fun ρ =>
      ρ 0 ∈ poset.P ∧
      ∃ dτ ∈ M, dτ = dom (ρ 2) ∧
        ∀ q ∈ poset.P, poset.Le q (ρ 0) →
          ∃ r ∈ poset.P, poset.Le r q ∧
            ∃ η ∈ dτ, ∃ t ∈ poset.P,
              ZFSet.pair η t ∈ ρ 2 ∧ poset.Le r t ∧ ForcesEq poset r (ρ 1) η) :=
    (DefinablePred.mem_const poset.P_mem 0).and
      (DefinablePred.ex
        ((Delta0Pred.isDom hTrans hNe 3 0).toDefinable.and
          (DefinablePred.ball_const hTrans poset.P_mem hQ)))
  refine hWrapped.of_iff fun ρ hρ => ?_
  unfold ForcesMem
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨dτ, _, rfl, hall⟩ q hq hqp
    obtain ⟨r, hrP, hrq, η, _, t, htP, hηt, hrt, hfeq⟩ := hall q hq hqp
    exact ⟨r, hrP, hrq, η, t, hηt, htP, hrt, hfeq⟩
  · intro hall
    refine ⟨dom (ρ 2), dom_mem (hρ 2), rfl, fun q hq hqp => ?_⟩
    obtain ⟨r, hrP, hrq, η, t, hηt, htP, hrt, hfeq⟩ := hall q hq hqp
    exact ⟨r, hrP, hrq, η, mem_dom.mpr ⟨t, hηt⟩, t, htP, hηt, hrt, hfeq⟩

/-! ### Compound Weak Forcing `Forces` and the Definability Lemma -/

/-- Kunen's weak forcing relation `Forces poset φ p ρ` (`p ⊩* φ(ρ)`), defined by structural
recursion on `φ : ZFFormula`. -/
def Forces (poset : ForcingPoset M) : ZFFormula → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, p, ρ => ForcesMem poset p (ρ i) (ρ j)
  | .eq i j, p, ρ => ForcesEq poset p (ρ i) (ρ j)
  | .not φ, p, ρ => p ∈ poset.P ∧ ∀ q ∈ poset.P, poset.Le q p → ¬ Forces poset φ q ρ
  | .and φ ψ, p, ρ => Forces poset φ p ρ ∧ Forces poset ψ p ρ
  | .ex φ, p, ρ =>
      p ∈ poset.P ∧ ∀ q ∈ poset.P, poset.Le q p →
        ∃ r ∈ poset.P, poset.Le r q ∧ ∃ τ ∈ M, IsName poset.P τ ∧
          Forces poset φ r (envCons τ ρ)

theorem Forces.mem_P {poset : ForcingPoset M} {φ : ZFFormula} {p : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (h : Forces poset φ p ρ) : p ∈ poset.P := by
  induction φ generalizing p ρ with
  | mem _ _ => exact ForcesMem.mem_P h
  | eq _ _ => exact ForcesEq.mem_P h
  | not _ _ => exact h.1
  | and _ _ ih₁ _ => exact ih₁ h.1
  | ex _ _ => exact h.1

/-- **Extension (Monotonicity) Lemma:** stronger conditions force everything weaker conditions
force. -/
theorem Forces.mono {poset : ForcingPoset M} {φ : ZFFormula} {p q : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (h : Forces poset φ p ρ) (hqp : poset.Le q p) :
    Forces poset φ q ρ := by
  induction φ generalizing p q ρ with
  | mem i j => exact ForcesMem.mono h hqp
  | eq i j => exact ForcesEq.mono h hqp
  | not φ _ =>
    exact ⟨hqp.mem_left, fun r hr hrq => h.2 r hr (hrq.trans hqp)⟩
  | and φ ψ ih₁ ih₂ =>
    exact ⟨ih₁ h.1 hqp, ih₂ h.2 hqp⟩
  | ex φ _ =>
    exact ⟨hqp.mem_left, fun r hr hrq => h.2 r hr (hrq.trans hqp)⟩

/-- **Density Lemma:** if the conditions forcing `φ` are dense below `p`, then `p` already
forces `φ`. -/
theorem Forces.of_dense {poset : ForcingPoset M} {φ : ZFFormula} {p : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (hp : p ∈ poset.P)
    (hdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ Forces poset φ r ρ) :
    Forces poset φ p ρ := by
  induction φ generalizing p ρ with
  | mem i j => exact ForcesMem.of_dense hp hdense
  | eq i j => exact ForcesEq.of_dense hp hdense
  | not φ _ =>
    refine ⟨hp, fun q hq hqp hqφ => ?_⟩
    obtain ⟨r, hr, hrq, hrn⟩ := hdense q hq hqp
    exact hrn.2 r hr (poset.le_refl r hr) (hqφ.mono hrq)
  | and φ ψ ih₁ ih₂ =>
    refine ⟨ih₁ hp fun q hq hqp => ?_, ih₂ hp fun q hq hqp => ?_⟩
    · obtain ⟨r, hr, hrq, hrφ, _⟩ := hdense q hq hqp
      exact ⟨r, hr, hrq, hrφ⟩
    · obtain ⟨r, hr, hrq, _, hrψ⟩ := hdense q hq hqp
      exact ⟨r, hr, hrq, hrψ⟩
  | ex φ _ =>
    refine ⟨hp, fun q hq hqp => ?_⟩
    obtain ⟨u, hu, huq, huEx⟩ := hdense q hq hqp
    obtain ⟨r, hr, hru, rest⟩ := huEx.2 u hu (poset.le_refl u hu)
    exact ⟨r, hr, hru.trans huq, rest⟩

/-- **Definability Lemma:** for every formula `φ : ZFFormula`, the forcing relation
`Forces poset φ (ρ 0) (fun i => ρ (i + 1))` is definable in `M`. -/
theorem definable_forces (poset : ForcingPoset M) (φ : ZFFormula) :
    DefinablePred M (fun ρ => Forces poset φ (ρ 0) (fun i => ρ (i + 1))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNameDef := definable1_isName poset.P_mem
  induction φ with
  | mem i j =>
    exact (definable3_forcesMem poset).reindex (fun | 0 => 0 | 1 => i + 1 | 2 => j + 1 | n => n)
  | eq i j =>
    exact (definable3_forcesEq poset).reindex (fun | 0 => 0 | 1 => i + 1 | 2 => j + 1 | n => n)
  | not φ ih =>
    have h1 : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) → ¬ Forces poset φ (ρ 0) (fun i => ρ (i + 2))) :=
      (poset.delta0_le 0 1).toDefinable.imp
        (ih.reindex (fun | 0 => 0 | n + 1 => n + 2)).not
    exact (DefinablePred.mem_const poset.P_mem 0).and
      (DefinablePred.ball_const hTrans poset.P_mem h1)
  | and φ ψ ih₁ ih₂ =>
    exact ih₁.and ih₂
  | ex φ ih =>
    -- At level `∃ τ ∈ M` (0=τ, 1=r, 2=q, 3=p, n+4=ρ_n):
    -- `ih` expects `(0=r, 1=τ, n+2=ρ_n)` → reindex `0 ↦ 1, 1 ↦ 0, n+2 ↦ n+4`!
    have hTau : DefinablePred M (fun ρ =>
        IsName poset.P (ρ 0) ∧
          Forces poset φ (ρ 1) (envCons (ρ 0) (fun i => ρ (i + 4)))) := by
      have h2 := ih.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4)
      refine hNameDef.and (h2.of_iff fun ρ _ => ?_)
      have heq : (fun i => (ρ ∘ fun | 0 => 1 | 1 => 0 | n + 2 => n + 4) (i + 1)) =
          envCons (ρ 0) (fun i => ρ (i + 4)) := by
        funext i; cases i <;> rfl
      change Forces poset φ (ρ 1) (fun i => (ρ ∘ fun | 0 => 1 | 1 => 0 | n + 2 => n + 4) (i + 1)) ↔
        Forces poset φ (ρ 1) (envCons (ρ 0) (fun i => ρ (i + 4)))
      rw [heq]
    have hR : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) ∧
          ∃ τ ∈ M, IsName poset.P τ ∧
            Forces poset φ (ρ 0) (envCons τ (fun i => ρ (i + 3)))) :=
      (poset.delta0_le 0 1).toDefinable.and (DefinablePred.ex hTau)
    have hQ : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) →
          ∃ r ∈ poset.P, poset.Le r (ρ 0) ∧
            ∃ τ ∈ M, IsName poset.P τ ∧
              Forces poset φ r (envCons τ (fun i => ρ (i + 2)))) :=
      (poset.delta0_le 0 1).toDefinable.imp (DefinablePred.bex_const hTrans poset.P_mem hR)
    exact (DefinablePred.mem_const poset.P_mem 0).and
      (DefinablePred.ball_const hTrans poset.P_mem hQ)

/-- Definability of `fun p => Forces poset φ p ρ` as a unary predicate on `p` for fixed
parameters `ρ` in `M`. -/
theorem definable1_forces (poset : ForcingPoset M) (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) :
    Definable1 M (fun p => Forces poset φ p ρ) := by
  obtain ⟨ψ, σ, hσ, hψ⟩ := definable_forces poset φ
  -- Pull back `interleave (envCons p ρ) σ` using a single parameter sequence `interleave ρ σ`!
  -- Specifically, `ρ' := fun i => p` at 0 and `ρ (i - 1)` at `i ≥ 1` has parameters `ρ` and `σ`.
  refine ⟨ψ.reindex (fun n => if n = 0 then 0 else if n % 2 = 0 then 2 * (2 * (n / 2 - 1)) + 1
    else 2 * (2 * (n / 2) + 1) + 1), interleave ρ σ, interleave_mem hρ hσ, fun η hη => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave η (interleave ρ σ) ∘
      (fun n => if n = 0 then 0 else if n % 2 = 0 then 2 * (2 * (n / 2 - 1)) + 1
        else 2 * (2 * (n / 2) + 1) + 1) =
      interleave (envCons (η 0) ρ) σ := by
    funext n
    cases n with
    | zero => simp [interleave]
    | succ m =>
      simp only [Function.comp_apply, Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte]
      by_cases hpar : (m + 1) % 2 = 0
      · have hk : (m + 1) / 2 = ((m + 1) / 2 - 1) + 1 := by omega
        simp only [hpar, ↓reduceIte, interleave_odd, interleave_even]
        unfold interleave
        simp only [hpar, ↓reduceIte]
        conv_rhs => rw [hk]
        rfl
      · simp only [hpar, ↓reduceIte, interleave_odd]
        unfold interleave
        simp [hpar]
  rw [hcomp]
  have harg : ∀ i, envCons (η 0) ρ i ∈ M := fun i => by
    cases i with | zero => exact hη 0 | succ i => exact hρ i
  simpa using hψ (envCons (η 0) ρ) harg

end TopologyByExample.Forcing

end
end _Consolidated_002
