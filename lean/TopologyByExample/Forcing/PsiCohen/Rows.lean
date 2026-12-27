/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.CohenSymmetry.Twins
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countably many rows and an omitted petal

From a large ground family of twin rows choose countably many. Outside
these rows, some petal misses any prescribed countable ground support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {J D F R S B W : ZFSet.{u}}

/-- Choose a countably infinite set of indices in the ground model. -/
theorem Large.countably_infinite (h : Large M J) :
    ∃ B ∈ M, B ⊆ J ∧ IsCountableIn M B ∧ {i | i ∈ B}.Infinite := by
  have hk : aleph2In M ∈ M := aleph2In_mem
  have hs : ZFSet.omega.{u} ⊆ aleph2In M := fun _ hi ↦
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In (omega_subset_aleph1In hi)
  obtain ⟨f, hfm, hf⟩ := hasInjectionIn_trans omega_mem hk h.mem
    (hasInjectionIn_of_subset omega_mem hs)
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h.mem aleph1In_mem h.big)
  refine ⟨ran f, ran_mem hfm, ?_, hasInjectionIn_ran_of_func omega_mem hfm hf.1, ?_⟩
  · intro i hi
    obtain ⟨n, hn, rfl⟩ := (range_iff hf.1).mp hi
    exact apply_mem_codomain hf.1 hn
  have hi : Function.Injective (fun n ↦ apply f (zfNat n)) := by
    intro k n he
    change apply f (zfNat k) = apply f (zfNat n) at he
    apply zfNat_injective
    exact hf.2 _ (zfNat_mem_omega k) _ (zfNat_mem_omega n) _
      (apply_mem_codomain hf.1 (zfNat_mem_omega n))
      (he ▸ pair_apply_mem_of_isFunc hf.1 (zfNat_mem_omega k))
      (pair_apply_mem_of_isFunc hf.1 (zfNat_mem_omega n))
  refine (Set.infinite_range_of_injective hi).mono ?_
  rintro _ ⟨n, rfl⟩
  exact (range_iff hf.1).mpr ⟨_, zfNat_mem_omega n, rfl⟩

private theorem support_member (hf : F ∈ M) (hd : D ∈ M) :
    Definable2 M (fun i y ↦ y ∈ support (row F D i)) := by
  have h := internal_support hf hd
  have d : DefinablePred M (fun ρ ↦
      ∃ z ∈ M, z = support (row F D (ρ 0)) ∧ ρ 1 ∈ z) :=
    DefinablePred.ex ((h.definable.reindex (fun | 0 => 1 | _ => 0)).and
      (DefinablePred.mem nonempty 2 0))
  exact d.of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, rfl, hy⟩ ↦ hy, fun hy ↦ ⟨_, h.mem _ (hρ 0), rfl, hy⟩⟩

/-- Given countably many rows and coordinates, find another row whose support
meets those coordinates only in the root. -/
theorem Twins.omitted (h : Twins M D F J R S) (hb : B ∈ M) (hs : B ⊆ J)
    (hc : IsCountableIn M B) (hw : W ∈ M) (hcw : IsCountableIn M W) :
    ∃ j ∈ J, j ∉ B ∧ ∀ y ∈ W, y ∈ support (row F D j) → y ∈ R := by
  have he := empty_mem M
  have hi := insert_mem he hw
  have hsmall := smallIn_of_isCountableIn hi (isCountableIn_insert he hw hcw)
  let T (i y : ZFSet.{u}) := i ∈ B ∨ (y ∉ R ∧ y ∈ support (row F D i))
  have hd : Definable2 M T := (DefinablePred.mem_const hb 0).or
    ((DefinablePred.mem_const h.root 1).not.and (support_member h.ground h.columns))
  by_contra hno
  obtain ⟨K, hkj, hk, y, _, hy⟩ := h.large.thin hi hsmall hd (by
    intro i hij
    by_cases hib : i ∈ B
    · exact ⟨∅, by simp, Or.inl hib⟩
    have hbad : ¬ ∀ y ∈ W, y ∈ support (row F D i) → y ∈ R :=
      fun ha ↦ hno ⟨_, hij, hib, ha⟩
    push Not at hbad
    obtain ⟨y, hy, hys, hyn⟩ := hbad
    exact ⟨y, by simp [hy], .inr ⟨hyn, hys⟩⟩)
  obtain ⟨β, hβ, hbound⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hb
    (fun _ hi ↦ h.large.sub (hs hi)) (smallIn_of_isCountableIn hb hc)
  have hoff : ∀ i ∈ K, β ∈ i → i ∉ B := fun i hki hbi hib ↦ ZFSet.mem_irrefl i
    ((isOrdinal_aleph2In.mem (hk.sub hki)).isTransitive _ hbi (hbound hib))
  obtain ⟨i, hi, hbi⟩ := hk.above hβ
  obtain ⟨j, hj, hij⟩ := hk.above (hk.sub hi)
  have hbj := (isOrdinal_aleph2In.mem (hk.sub hj)).isTransitive _ hij hbi
  obtain ⟨hyn, hyi⟩ := (hy i hi).resolve_left (hoff _ hi hbi)
  obtain ⟨_, hyj⟩ := (hy j hj).resolve_left (hoff _ hj hbj)
  have hne : i ≠ j := fun he ↦ ZFSet.mem_irrefl i (he ▸ hij)
  exact hyn (h.delta _ (hkj hi) _ (hkj hj) hne ▸ ZFSet.mem_inter.mpr ⟨hyi, hyj⟩)

end TopologyByExample.Forcing.CohenSymmetry
