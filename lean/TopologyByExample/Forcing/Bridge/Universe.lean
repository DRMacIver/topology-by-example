/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Axioms
public import Mathlib.SetTheory.Cardinal.Continuum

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
David R. MacIver, who reviews it and is responsible for it.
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
