/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealBounds
public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealSyntax
import Mathlib.Data.Set.Finite.Lattice

/-!
# Interpolation modulo finite sets in a transitive model

A countable family of lower sets, each almost contained in each of
countably many upper sets, has an interpolant in the same model.
Use an injection into the natural numbers on either side and intersect
each lower set with just the upper sets of earlier index.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel CohenSymmetry StationaryIdeal

namespace IdealRead

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B L U X Y S J R T D f g t s r i j k b a p Ω δ α β γ : ZFSet.{u}}

/-- Almost inclusion for arbitrary sets. -/
def AlmostSub (A B : ZFSet.{u}) := Set.Finite {i | i ∈ A ∧ i ∉ B}

/-- The first-order test agrees with external finiteness of the difference. -/
theorem almost_iff (ha : A ∈ V) (hb : B ∈ V) :
    Almost V ZFSet.omega A B ↔ AlmostSub A B := by
  constructor
  · rintro ⟨F, _, hf, h⟩
    exact (IsFiniteIn.finite ((finite_iff _ _).mp hf)).subset fun _ hi ↦ h _ hi.1 hi.2
  intro h
  have hm : ZFSet.sep (fun i ↦ i ∉ B) A ∈ V := sep_mem_of_definable (by zfdef) ha
  exact ⟨_, hm, (finite_iff _ _).mpr (isFiniteIn_of_finite hm (h.subset fun _ hi ↦ ZFSet.mem_sep.mp hi)),
    fun _ hi hn ↦ ZFSet.mem_sep.mpr ⟨hi, hn⟩⟩

/-- Almost inclusion is first order for internal parameters. -/
theorem almost_def : Definable2 V AlmostSub := by
  have h : Definable2 V (fun A B ↦ ∃ F ∈ V, IsFiniteIn V F ∧ ∀ x ∈ A, x ∉ B → x ∈ F) := by
    zfdef [definable1_isFiniteIn (M := V)]
  refine h.of_iff fun ρ hρ ↦ Iff.trans ?_ (almost_iff (hρ 0) (hρ 1))
  exact exists_congr fun F ↦ and_congr_right fun _ ↦ and_congr_left' (finite_iff V F).symm

private theorem finite_nat (hi : i ∈ ZFSet.omega) : Set.Finite {j | j ∈ i} := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  apply ((Set.finite_lt_nat n).image zfNat).subset
  intro x hx
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
  exact ⟨k, zfNat_mem_iff.mp hx, rfl⟩

private theorem initial_finite (hf : IsInjection X ZFSet.omega f) (hi : i ∈ ZFSet.omega) :
    Set.Finite {x | x ∈ X ∧ ∃ j ∈ i, ZFSet.pair x j ∈ f} := by
  apply finite_of_relation (finite_nat hi) (fun j x ↦ ZFSet.pair x j ∈ f)
  · intro j hj x y hx hy
    exact hf.2 x (ZFSet.pair_mem_prod.mp (hf.1.1 hx)).1 y
      (ZFSet.pair_mem_prod.mp (hf.1.1 hy)).1 j (isOrdinal_omega.isTransitive _ hi hj) hx hy
  exact fun _ h ↦ h.2

/-- Countable interpolation with no nonemptiness restrictions on either side. -/
theorem interpolate (hδ : δ ∈ V) (hl : L ∈ V) (hu : U ∈ V)
    (hcl : IsCountableIn V L) (hcu : IsCountableIn V U)
    (hs : ∀ A ∈ L, A ⊆ δ) (h : ∀ A ∈ L, ∀ B ∈ U, AlmostSub A B) :
    ∃ D ∈ V, D ⊆ δ ∧ (∀ i ∈ D, ∃ A ∈ L, i ∈ A) ∧
      (∀ A ∈ L, AlmostSub A D) ∧ ∀ B ∈ U, AlmostSub D B := by
  obtain ⟨f, hf, hfi⟩ := hcl
  obtain ⟨g, hg, hgi⟩ := hcu
  have ho : ZFSet.omega.{u} ∈ V := omega_mem
  let P (i : ZFSet.{u}) := ∃ A ∈ L, i ∈ A ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair A n ∈ f ∧
    ∀ B ∈ U, ∀ m ∈ n, ZFSet.pair B m ∈ g → i ∈ B
  have hm : ZFSet.sep P δ ∈ V := sep_mem_of_definable (by unfold P; zfdef) hδ
  refine ⟨_, hm, ZFSet.sep_subset, fun i hi ↦ ?_, fun A ha ↦ ?_, fun B hb ↦ ?_⟩
  · obtain ⟨-, A, ha, hi, -⟩ := ZFSet.mem_sep.mp hi
    exact ⟨_, ha, hi⟩
  · obtain ⟨n, hn, -⟩ := hfi.1.2 _ ha
    have hn' := (ZFSet.pair_mem_prod.mp (hfi.1.1 hn)).2
    apply ((initial_finite hgi hn').biUnion
      (t := fun B ↦ {i | i ∈ A ∧ i ∉ B}) (fun B hB ↦ h A ha B hB.1)).subset
    rintro i ⟨hi, hi'⟩
    by_contra hno
    apply hi'
    refine ZFSet.mem_sep.mpr ⟨hs _ ha hi, A, ha, hi, n, hn', hn, fun B hb m hm hbm ↦ ?_⟩
    by_contra hn
    exact hno (Set.mem_biUnion (x := B) ⟨hb, m, hm, hbm⟩ ⟨hi, hn⟩)
  obtain ⟨m, hm, -⟩ := hgi.1.2 _ hb
  have hm' := (ZFSet.pair_mem_prod.mp (hgi.1.1 hm)).2
  have hms := isOrdinal_omega.mem hm'
  apply ((initial_finite hfi (isLimitOrdinal_omega.2.2 _ hm')).biUnion
    (t := fun A ↦ {i | i ∈ A ∧ i ∉ B}) (fun A hA ↦ h A hA.1 B hb)).subset
  rintro i ⟨hi, hi'⟩
  obtain ⟨-, A, ha, hi, n, hn, hna, hx⟩ := ZFSet.mem_sep.mp hi
  have hnm : n ∈ insert m m := by
    rcases (isOrdinal_omega.mem hn).mem_trichotomous hms with h | h | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact ZFSet.mem_insert_iff.mpr (.inl h)
    exact (hi' (hx B hb m h hm)).elim
  exact Set.mem_biUnion (x := A) ⟨ha, n, hnm, hna⟩ ⟨hi, hi'⟩

end IdealRead

end TopologyByExample.Forcing.TreePromises
