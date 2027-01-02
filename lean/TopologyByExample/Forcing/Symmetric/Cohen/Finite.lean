/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Symmetric.Cohen.Rows
public import TopologyByExample.Forcing.Symmetric.Rows.Finite
public import TopologyByExample.Forcing.Symmetric.Values
public import TopologyByExample.Forcing.Extension.Model

/-!
# An infinite Dedekind-finite set of reals

Internally, even a function from an arbitrary ground set can hit only
finitely many of the Cohen reals. Externally the canonical enumeration
is one-to-one. The two facts are compatible precisely because the
enumeration itself does not belong to the symmetric extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.Cohen

open TransitiveModel PosetAutomorphism

variable {M : Set ZFSet.{u}} [TransitiveZF M] {G : Set ZFSet.{u}}
  {i j n p : ZFSet.{u}}
  {D f B : ZFSet.{u}}

theorem finiteSupports : (matrix M).FiniteSupports :=
  RowForcing.finiteSupports_of_finite rfl

/-- Every symmetric function on a ground domain hits only finitely many rows. -/
theorem hits_finite (hM : M.Countable) (hG : IsGeneric (forcing M) G)
    (hf : f ∈ (system M).extension G) (hg : IsFunction f) :
    {y | y ∈ reals G ∧ ∃ x ∈ M, ZFSet.pair x y ∈ f}.Finite :=
  finiteSupports.hits_finite hM hG hf hg

theorem range_finite (hM : M.Countable) (hG : IsGeneric (forcing M) G)
    (hd : D ∈ M) (hf : f ∈ (system M).extension G) (hfn : ZFSet.IsFunc D (reals G) f) :
    {y | y ∈ ran f}.Finite :=
  finiteSupports.range_finite hM hG hd hf hfn

/-- This holds for *internal* countability, witnessed by an internal injection. -/
theorem countable_finite (hM : M.Countable) (hG : IsGeneric (forcing M) G)
    (hb : B ∈ (system M).extension G) (hs : B ⊆ reals G)
    (hc : IsCountableIn ((system M).extension G) B) : {y | y ∈ B}.Finite :=
  finiteSupports.countable_finite hM hG hb hs hc

theorem infinite_reals (hG : IsGeneric (forcing M) G) :
    {y | y ∈ reals G}.Infinite := by
  have hinj : Function.Injective (fun n : ℕ ↦ val G (row (zfNat.{u} n))) := by
    intro m n h
    by_contra hne
    exact row_ne hG (zfNat_mem_omega m) (zfNat_mem_omega n)
      (fun e ↦ hne (zfNat_injective e)) h
  refine (Set.infinite_range_of_injective hinj).mono ?_
  rintro _ ⟨n, rfl⟩
  exact mem_reals.mpr ⟨_, zfNat_mem_omega n, rfl⟩

theorem dedekind_finite (hM : M.Countable) (hG : IsGeneric (forcing M) G) :
    ¬ HasInjectionIn ((system M).extension G) ZFSet.omega (reals G) := by
  rintro ⟨f, hf, hinj⟩
  have hr := range_finite hM hG omega_mem hf hinj.1
  have hi : Function.Injective (fun n : ℕ ↦ apply f (zfNat n)) :=
    fun m n he ↦ zfNat_injective (hinj.apply_inj (zfNat_mem_omega m) (zfNat_mem_omega n) he)
  refine Set.infinite_range_of_injective hi (hr.subset ?_)
  rintro _ ⟨n, rfl⟩
  exact mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hinj.1)
    ((dom_eq_of_isFunc hinj.1).symm ▸ zfNat_mem_omega n)⟩

/-- No ordinal enumerates the family inside this model. -/
theorem no_choice (hM : M.Countable) (hG : IsGeneric (forcing M) G) :
    ¬ ChoiceIn ((system M).extension G) :=
  (matrix M).no_choice hM hG

end TopologyByExample.Forcing.Symmetric.Cohen
