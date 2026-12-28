/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Thinning.Size
public import TopologyByExample.Forcing.Cichon.Preparation.Names
public import TopologyByExample.Forcing.Cichon.Preparation.Layout
public import TopologyByExample.Forcing.Boolean.CCC

/-!
# Bookkeeping for a finite-support forcing

An index set of size `2 ^ θ` accommodates the finite assignments, all the
Boolean values and names over a ccc forcing of that size, and all families
of names of size below `θ`. The counting argument for Boolean values uses
the countable chain condition only to extract countable sets of generators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Cardinal Set

namespace TopologyByExample.Forcing.Thinning

open Preparation

variable {θ δ : Cardinal.{u}} {P I L X : Type u}

/-- A power set of infinite exponent `θ` absorbs families of up to `θ` entries. -/
theorem two_power_power_le (hθ : ℵ₀ ≤ θ) (hδ : δ ≤ θ) :
    (2 ^ θ : Cardinal.{u}) ^ δ ≤ 2 ^ θ := by
  rw [← Cardinal.power_mul]
  exact power_le_power_left two_ne_zero (mul_le_of_le hθ le_rfl hδ)

/-- Count the subsets of an arbitrary type of size below a specified threshold. -/
theorem mk_families_le (hθ : ℵ₀ ≤ θ) (hX : #X ≤ 2 ^ θ) (hδ : δ ≤ θ) :
    #{s : Set X // #s < δ} ≤ 2 ^ θ := by
  have hκ := hθ.trans (cantor θ).le
  have hpow : (2 ^ θ : Cardinal.{u}) ^< δ ≤ 2 ^ θ :=
    powerlt_le.mpr fun _ hk ↦ two_power_power_le hθ (hk.le.trans hδ)
  have hsize : #(Set.univ : Set X) ≤ 2 ^ θ := mk_univ.le.trans hX
  have h := Size.smallSubsets hκ (hδ.trans (cantor θ).le) hpow hsize
  change (#{s : Set X | #s < δ}) ≤ 2 ^ θ
  simpa only [subset_univ, true_and] using h

/-- The completion of a ccc poset of size at most `2 ^ θ` still has that bound. -/
theorem mk_ro_le [Preorder P] (hθ : ℵ₀ < θ) (hccc : BooleanCCC (RO P)) (hP : #P ≤ 2 ^ θ) :
    #(RO P) ≤ 2 ^ θ := by
  let A : Set (RO P) := range RO.principal
  have hsmall : #A ≤ 2 ^ θ := mk_range_le.trans hP
  have hω : ℵ₁ ≤ θ := by rw [← succ_aleph0]; exact Order.succ_le_of_lt hθ
  have hpow : (2 ^ θ : Cardinal.{u}) ^< ℵ₁ ≤ 2 ^ θ :=
    powerlt_le.mpr fun _ hk ↦ two_power_power_le hθ.le (hk.le.trans hω)
  let T := {s : Set (RO P) | s ⊆ A ∧ #s < ℵ₁}
  have hT : #T ≤ 2 ^ θ :=
    Size.smallSubsets (hθ.le.trans (cantor θ).le) (hω.trans (cantor θ).le) hpow hsmall
  refine (mk_le_of_surjective (f := fun s : T ↦ sSup s.val) ?_).trans hT
  intro a
  have hsup : sSup (A ∩ Iic a) = a := by
    refine le_antisymm ?_ ?_
    · exact sSup_le fun _ hb ↦ hb.2
    conv_lhs => rw [← RO.iSup_principal a]
    exact iSup_le fun p ↦ iSup_le fun hp ↦
      le_sSup ⟨mem_range_self p, RO.principal_le_iff.mpr hp⟩
  obtain ⟨s, hs, hct, he⟩ := hccc.countable_sSup (A ∩ Iic a)
  refine ⟨⟨s, hs.trans inter_subset_left, ?_⟩, he.symm.trans hsup⟩
  rw [← succ_aleph0]
  exact hct.le_aleph0.trans_lt (Order.lt_succ _)

private theorem mk_seq_le (hθ : ℵ₀ ≤ θ) (hX : #X ≤ 2 ^ θ) : #(ℕ → X) ≤ 2 ^ θ := by
  rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
  exact (power_le_power_right hX).trans (two_power_power_le hθ hθ)

/-- Count Boolean names for reals using their countably many truth values. -/
theorem mk_realName_le [Preorder P] (hθ : ℵ₀ < θ)
    (hccc : BooleanCCC (RO P)) (hP : #P ≤ 2 ^ θ) :
    #(RealName (RO P)) ≤ 2 ^ θ := by
  apply mk_seq_le hθ.le
  have hi : Function.Injective (NatName.val (B := RO P)) :=
    fun _ _ h ↦ NatName.ext h
  exact (mk_le_of_injective hi).trans (mk_seq_le hθ.le (mk_ro_le hθ hccc hP))

/-- All families of fewer than `δ` names fit into the same bookkeeping. -/
theorem mk_realName_families_le [Preorder P] (hθ : ℵ₀ < θ)
    (hccc : BooleanCCC (RO P)) (hP : #P ≤ 2 ^ θ) (hδ : δ ≤ θ) :
    #{s : Set (RealName (RO P)) // #s < δ} ≤ 2 ^ θ :=
  mk_families_le hθ.le (mk_realName_le hθ hccc hP) hδ

/-- Finite assignments fit by recording their nonzero fibres as a finite graph. -/
theorem mk_assignment_le [Zero L] (hθ : ℵ₀ < θ) (hI : #I ≤ 2 ^ θ) (hL : #L ≤ 2 ^ θ) :
    #(Assignment I L) ≤ 2 ^ θ := by
  have hprod : #(I × L) ≤ 2 ^ θ := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le (hθ.le.trans (cantor θ).le) hI hL
  let graph (p : Assignment I L) := (fun i ↦ (i, p i)) '' p.supp
  have cmp (p q : Assignment I L) (he : graph p = graph q) (i : I)
      (hp : p i ≠ 0) : p i = q i := by
    have hm : (i, p i) ∈ graph q := he ▸ mem_image_of_mem _ hp
    obtain ⟨j, _, hpair⟩ := hm
    have he' := congrArg Prod.fst hpair
    change j = i at he'
    subst j
    exact (congrArg Prod.snd hpair).symm
  let f (p : Assignment I L) : {s : Set (I × L) // #s < ℵ₀} :=
    ⟨graph p, (p.supp_finite.image _).lt_aleph0⟩
  refine (mk_le_of_injective (f := f) ?_).trans (mk_families_le hθ.le hprod hθ.le)
  intro p q h
  have he : graph p = graph q := congrArg Subtype.val h
  apply Assignment.ext
  funext i
  by_cases a : p i = 0
  · by_cases b : q i = 0
    · exact a.trans b.symm
    · exact (cmp q p he.symm i b).symm
  · exact cmp p q he i a

open Classical in
/-- Bookkeeping at a stage can be defined before proving the relevant size bound. -/
noncomputable def enumerator (I : Type u) (x : X) : I → X :=
  if h : ∃ f : I → X, Function.Surjective f then h.choose else fun _ ↦ x

/-- Once the size bound is known, the bookkeeping covers all possible entries. -/
theorem enumerator_surjective (x : X) (h : #X ≤ #I) : Function.Surjective (enumerator I x) := by
  let _ : Nonempty X := ⟨x⟩
  obtain ⟨e⟩ := (Cardinal.le_def X I).mp h
  have he : ∃ f : I → X, Function.Surjective f :=
    ⟨Function.invFun e, Function.invFun_surjective e.injective⟩
  unfold enumerator
  rw [dite_eq_left he]
  exact he.choose_spec

end TopologyByExample.Forcing.Thinning
