/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.LinearAlgebra.AffineSpace.AffineEquiv
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Cofinite
import Mathlib.Order.Filter.AtTopBot.Finite
import Mathlib.LinearAlgebra.Transvection.Basic
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Choose
import Mathlib.Basic.Countable.Basic

/-!
# Affine motions with finitely many basis displacements

Use affine equivalences on a direct sum of copies of a field.
Only finitely many different displacement vectors are allowed on the standard
basis, and the linear part fixes a filter-large family of basis vectors.
The countable case takes the filter of late even directions. Transvections give double transitivity.
Binary choices on the odd
directions give uncountably many transformations.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Filter Set

namespace TopologyByExample.OpenProblems.Resolved.Motion

/-- The direct sum of the coordinate lines indexed by I. -/
abbrev V (I K : Type) [Field K] := I →₀ K

/-- The countable-dimensional coordinate space. -/
abbrev X (K : Type) [Field K] := V ℕ K

/-- The filter along the increasing sequence of even basis indices. -/
def evens : Filter ℕ := map (fun n : ℕ ↦ 2 * n) atTop

theorem evens_le : evens ≤ cofinite := by
  intro U hu
  exact (show ∀ᶠ n : ℕ in atTop, 2 * n ∈ U by
    obtain ⟨m, hm⟩ := eventually_atTop.1 (show U ∈ (atTop : Filter ℕ)
      from Nat.cofinite_eq_atTop ▸ hu)
    filter_upwards [eventually_ge_atTop m] with n hn
    exact hm _ (by omega))

variable {I : Type} {p : Filter I}

variable {K : Type} [Field K]

/-- Standard coordinate vector. -/
def basis (K : Type) [Field K] (i : I) : V I K := Finsupp.single i 1

/-- A subgroup, containing the translations and the elementary shears. -/
def actionOn (p : Filter I) (K : Type) [Field K] : Subgroup (V I K ≃ᵃ[K] V I K) where
  carrier := {g | (range fun i ↦ g.linear (basis K i) - basis K i).Finite ∧
    ∀ᶠ n in p, g.linear (basis K n) = basis K n}
  one_mem' := by
    refine ⟨?_, Eventually.of_forall fun _ ↦ rfl⟩
    refine (finite_singleton (0 : V I K)).subset ?_
    rintro _ ⟨i, rfl⟩
    exact sub_self (basis K i)
  mul_mem' := by
    rintro f g ⟨hf, hf'⟩ ⟨hg, hg'⟩
    constructor
    · refine ((hg.prod hf).image (fun p ↦ f.linear p.1 + p.2)).subset ?_
      rintro _ ⟨i, rfl⟩
      refine ⟨(_, _), ⟨mem_range_self i, mem_range_self i⟩, ?_⟩
      change f.linear (g.linear (basis K i) - basis K i) +
        (f.linear (basis K i) - basis K i) = f.linear (g.linear (basis K i)) - basis K i
      rw [map_sub]
      abel
    · filter_upwards [hf', hg'] with n hn hm
      change f.linear (g.linear _) = _
      rw [hm, hn]
  inv_mem' := by
    rintro g ⟨hg, hg'⟩
    constructor
    · refine (hg.image (fun x ↦ -g.linear.symm x)).subset ?_
      rintro _ ⟨i, rfl⟩
      refine ⟨_, mem_range_self i, ?_⟩
      change -g.linear.symm (g.linear (basis K i) - basis K i) =
        g.linear.symm (basis K i) - basis K i
      rw [map_sub, LinearEquiv.symm_apply_apply, neg_sub]
    · filter_upwards [hg'] with n hn
      exact g.linear.symm_apply_eq.mpr hn.symm

instance : MulAction (actionOn p K) (V I K) where
  smul g x := g.val x
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

theorem faithful {g h : actionOn p K} (he : ∀ x : V I K, g • x = h • x) : g = h :=
  Subtype.ext (AffineEquiv.ext he)

/-- The linear part of a motion minus the identity. -/
def delta (g : actionOn p K) : V I K →ₗ[K] V I K :=
  g.val.linear.toLinearMap - LinearMap.id

theorem delta_apply (g : actionOn p K) (x : V I K) : delta g x = g.val.linear x - x := rfl

theorem delta_finite (g : actionOn p K) : (range fun i ↦ delta g (basis K i)).Finite :=
  g.property.1

theorem motion (g : actionOn p K) (x : V I K) :
    g • x = x + delta g x + g • (0 : V I K) := by
  rw [delta_apply, show x + (g.val.linear x - x) = g.val.linear x by abel]
  have he : g.val (x + 0) = g.val.linear x + g.val 0 := g.val.map_vadd 0 x
  rw [add_zero] at he
  exact he

theorem fixed_basis (g : actionOn p K) :
    ∀ᶠ n in p, ∀ x : V I K, g • (x + basis K n) = g • x + basis K n := by
  filter_upwards [g.property.2] with n hn x
  rw [add_comm, add_comm (g • x)]
  exact (g.val.map_vadd x (basis K n)).trans (congrArg (· + g.val x) hn)

/-- Translation by a vector, viewed as an allowed motion. -/
def translation (p : Filter I) (v : V I K) : actionOn p K :=
  ⟨AffineEquiv.constVAdd K (V I K) v, by
    refine ⟨?_, Eventually.of_forall fun _ ↦ rfl⟩
    refine (finite_singleton (0 : V I K)).subset ?_
    rintro _ ⟨i, rfl⟩
    exact sub_self (basis K i)⟩

theorem translation_apply (v x : V I K) : translation p v • x = v + x := rfl

theorem shear_on (f : V I K →ₗ[K] K) (v : V I K) (h : f v = 0)
    (hf : (range fun i ↦ f (basis K i)).Finite)
    (he : ∀ᶠ n in p, f (basis K n) = 0) :
    ∃ g : actionOn p K, ∀ x : V I K, g • x = x + f x • v := by
  refine ⟨⟨(LinearEquiv.transvection h).toAffineEquiv, ?_⟩, fun _ ↦ rfl⟩
  constructor
  · refine (hf.image fun a ↦ a • v).subset ?_
    rintro _ ⟨i, rfl⟩
    refine ⟨_, mem_range_self i, ?_⟩
    change f (basis K i) • v = basis K i + f (basis K i) • v - basis K i
    abel
  · filter_upwards [he] with n hn
    change basis K n + f (basis K n) • v = _
    rw [hn, zero_smul, add_zero]

theorem coord_shear_on (hp : p ≤ cofinite) (i : I) (v : V I K) (hv : v i = 0) :
    ∃ g : actionOn p K, ∀ x : V I K, g • x = x + x i • v := by
  refine shear_on (Finsupp.lapply i) v hv ?_ ?_
  · refine (finite_singleton (1 : K) |>.insert 0).subset ?_
    rintro _ ⟨j, rfl⟩
    by_cases e : j = i <;> simp [basis, e]
  · filter_upwards [hp (finite_singleton i).compl_mem_cofinite] with n hn
    exact Finsupp.single_eq_of_ne (fun h ↦ hn h.symm : i ≠ n)

theorem normalize_on (hp : p ≤ cofinite) (x : V I K) (hx : x ≠ 0) (m : I) (hm : x m = 0) :
    ∃ g : actionOn p K, g • x = basis K m ∧ g • (0 : V I K) = 0 := by
  obtain ⟨i, hi⟩ : ∃ i, x i ≠ 0 := by
    by_contra! h
    exact hx (Finsupp.ext h)
  have hmi : m ≠ i := fun h ↦ hi (h ▸ hm)
  obtain ⟨g, hg⟩ := coord_shear_on hp i ((x i)⁻¹ • basis K m)
    (by simp [basis, Finsupp.single_eq_of_ne hmi.symm])
  obtain ⟨h, hh⟩ := coord_shear_on hp m (-x) (by simp [hm])
  refine ⟨h * g, ?_, ?_⟩
  · rw [mul_smul, hg, smul_inv_smul₀ hi, hh]
    simp only [Finsupp.add_apply, hm, basis, Finsupp.single_eq_same, zero_add, one_smul]
    abel
  · simp only [mul_smul, hg, hh, Finsupp.zero_apply, zero_smul, add_zero]

theorem two_on [Infinite I] (hp : p ≤ cofinite) (x y u v : V I K) (hxy : x ≠ y) (huv : u ≠ v) :
    ∃ g : actionOn p K, g • x = u ∧ g • y = v := by
  classical
  obtain ⟨m, hm⟩ := ((y - x).support ∪ (v - u).support).finite_toSet.exists_notMem
  have hx : (y - x) m = 0 := Finsupp.notMem_support_iff.mp fun h ↦
    hm (Finset.mem_union_left _ h)
  have hu : (v - u) m = 0 := Finsupp.notMem_support_iff.mp fun h ↦
    hm (Finset.mem_union_right _ h)
  obtain ⟨g, hg, hg'⟩ := normalize_on hp (y - x) (sub_ne_zero.mpr hxy.symm) m hx
  obtain ⟨h, hh, hh'⟩ := normalize_on hp (v - u) (sub_ne_zero.mpr huv.symm) m hu
  refine ⟨translation p u * h⁻¹ * g * translation p (-x), ?_, ?_⟩
  · rw [mul_smul, mul_smul, mul_smul, translation_apply (-x), neg_add_cancel, hg', ← hh',
      inv_smul_smul, translation_apply, add_zero]
  · rw [mul_smul, mul_smul, mul_smul, translation_apply (-x), neg_add_eq_sub, hg, ← hh,
      inv_smul_smul, translation_apply]
    abel

/-- Motions fixing all sufficiently late even directions. -/
abbrev action (K : Type) [Field K] := actionOn evens K

theorem even (g : action K) :
    ∀ᶠ n in atTop, ∀ x : X K, g • (x + basis K (2 * n)) = g • x + basis K (2 * n) :=
  fixed_basis g

/-- Translation in the countable-dimensional space. -/
abbrev shift (v : X K) := translation evens v

theorem shift_apply (v x : X K) : shift v • x = v + x := rfl

theorem shear (f : X K →ₗ[K] K) (v : X K) (h : f v = 0)
    (hf : (range fun i ↦ f (basis K i)).Finite)
    (he : ∀ᶠ n in atTop, f (basis K (2 * n)) = 0) :
    ∃ g : action K, ∀ x : X K, g • x = x + f x • v :=
  shear_on f v h hf he

theorem coord_shear (i : ℕ) (v : X K) (hv : v i = 0) :
    ∃ g : action K, ∀ x : X K, g • x = x + x i • v :=
  coord_shear_on evens_le i v hv

theorem normalize (x : X K) (hx : x ≠ 0) (m : ℕ) (hm : x m = 0) :
    ∃ g : action K, g • x = basis K m ∧ g • (0 : X K) = 0 :=
  normalize_on evens_le x hx m hm

theorem two (x y u v : X K) (hxy : x ≠ y) (huv : u ≠ v) :
    ∃ g : action K, g • x = u ∧ g • y = v :=
  two_on evens_le x y u v hxy huv

theorem uncountable_stabilizer (K : Type) [Field K] :
    ¬ Countable {g : action K // g • (0 : X K) = 0} := by
  classical
  let code (A : Set ℕ) (i : ℕ) : K := if i % 2 = 1 ∧ i / 2 ∈ A then 1 else 0
  let f (A : Set ℕ) := Finsupp.linearCombination K (code A)
  have val (A : Set ℕ) (i : ℕ) : f A (basis K i) = code A i := by simp [f, basis]
  have exists_g (A : Set ℕ) : ∃ g : action K, ∀ x : X K,
      g • x = x + f A x • basis K 0 := by
    refine shear (f A) (basis K 0) (by simp [val, code]) ?_ ?_
    · refine (finite_singleton (1 : K) |>.insert 0).subset ?_
      rintro _ ⟨i, rfl⟩
      dsimp only
      rw [val]
      unfold code
      split <;> simp
    · exact Eventually.of_forall fun n ↦ by simp [val, code]
  choose g hg using exists_g
  have hinj : Function.Injective g := by
    intro A B he
    ext i
    have e := congrArg (fun a : action K ↦ a • basis K (2 * i + 1)) he
    simp only [hg, val, add_right_inj] at e
    have h := congrArg (fun v : X K ↦ v 0) e
    by_cases ha : i ∈ A <;> by_cases hb : i ∈ B <;>
      simp [code, basis, ha, hb, show (2 * i + 1) / 2 = i by omega] at h ⊢
  intro h
  let k (A : Set ℕ) : {g : action K // g • (0 : X K) = 0} :=
    ⟨g A, by simp [hg]⟩
  have hi : Function.Injective k := fun A B e ↦ hinj (congrArg Subtype.val e)
  have : Countable (Set ℕ) := hi.countable
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat (Set ℕ)
  exact Function.cantor_injective f hf

theorem uncountable (K : Type) [Field K] : ¬ Countable (action K) := by
  intro h
  exact uncountable_stabilizer K inferInstance

end TopologyByExample.OpenProblems.Resolved.Motion
