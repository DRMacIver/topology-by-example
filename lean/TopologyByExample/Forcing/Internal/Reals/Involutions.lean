/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.AtOmega
public import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.RandomExtension.Splitting

/-!
# Involutions inside a model

Complete a symmetric partial matching of natural numbers by fixing the unmatched
points. In particular, inside every infinite subset we can exchange infinitely many
pairs while leaving infinitely many points fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Tr

open Filter TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {r : ZFSet.{u}}

/-- Complete a definable symmetric partial matching in a model. -/
theorem complete_matching {E : ZFSet.{u} → ZFSet.{u} → Prop} (hE : Definable2 M E)
    (hs : ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, E i j → E j i)
    (hu : ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, E i j → E i k → j = k) :
    ∃ p ∈ omegaFunsIn M, Involution p ∧
      (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, E i j → apply p i = j) ∧
      ∀ i ∈ ZFSet.omega, (∀ j ∈ ZFSet.omega, ¬ E i j) → apply p i = i := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨p, hp, hpf, hp'⟩ := exists_selector_of_definable hw hw
    (P := fun i j ↦ E i j ∨ (j = i ∧ ∀ k ∈ ZFSet.omega, ¬ E i k))
    (by zfdef [hE]) fun i hi ↦ by
      by_cases h : ∃ j ∈ ZFSet.omega, E i j
      · obtain ⟨j, hj, h⟩ := h
        exact ⟨j, hj, .inl h⟩
      · exact ⟨i, hi, .inr ⟨rfl, fun j hj h' ↦ h ⟨j, hj, h'⟩⟩⟩
  have he (i) (hi : i ∈ ZFSet.omega) (j) (hj : j ∈ ZFSet.omega) (h : E i j) :
      apply p i = j := hu i hi _ (apply_mem_codomain hpf hi) j hj
    ((hp' i hi).resolve_right fun h' ↦ h'.2 _ hj h) h
  refine ⟨p, mem_omegaFunsIn.mpr ⟨hp, hpf⟩, fun i hi ↦ ?_, he,
    fun i hi h ↦ ((hp' i hi).resolve_left (h _ (apply_mem_codomain hpf hi))).1⟩
  rcases hp' i hi with h | ⟨h, -⟩
  · exact he _ (apply_mem_codomain hpf hi) i hi (hs i hi _ (apply_mem_codomain hpf hi) h)
  · rw [h, h]

/-- A permutation supported on an infinite set which fixes infinitely many of
its points and moves infinitely many others. -/
theorem exists_involution (hr : r ∈ M) (hi : IsInfiniteSubOmega r) :
    ∃ p ∈ omegaFunsIn M, Involution p ∧
      (∀ i ∈ ZFSet.omega, i ∉ r → apply p i = i) ∧
      (∃ᶠ i in atOmega, i ∈ r ∧ apply p i = i) ∧ ∃ᶠ i in atOmega, i ∈ r ∧ apply p i ≠ i := by
  obtain ⟨A, hA, B, hB, hAr, hBr, hAB, hAi, hBi⟩ := exists_disjoint_infinite_split hr hi
  obtain ⟨D, hD, F, -, hDA, hFA, hDF, hDi, hFi⟩ := exists_disjoint_infinite_split hA hAi
  obtain ⟨g, hg, hgi⟩ := hasInjectionIn_omega_of_infinite hB hBi
  have hne {i} (hd : i ∈ D) (hb : i ∈ B) : False :=
    ZFSet.notMem_empty _ (hAB ▸ ZFSet.mem_inter.mpr ⟨hDA hd, hb⟩)
  have hgb {i} (hd : i ∈ D) := apply_mem_codomain hgi.1 (hDi.1 hd)
  let E := fun i j ↦ (i ∈ D ∧ apply g i = j) ∨ (j ∈ D ∧ apply g j = i)
  obtain ⟨p, hp, hinv, he, he'⟩ := complete_matching (M := M) (E := E)
    (by unfold E; zfdef) (fun _ _ _ _ h ↦ h.symm) (by
      rintro i hi j hj k hk (⟨h, rfl⟩ | ⟨h, rfl⟩) (⟨h', he'⟩ | ⟨h', he'⟩)
      · exact he'
      · exact (hne h (he' ▸ hgb h')).elim
      · exact (hne h' (hgb h)).elim
      · exact hgi.apply_inj (hDi.1 h) (hDi.1 h') he'.symm)
  refine ⟨p, hp, hinv, fun i hi hn ↦ he' i hi ?_, frequently_atOmega.mpr ?_,
    frequently_atOmega.mpr ?_⟩
  · rintro j hj (⟨hd, -⟩ | ⟨hd, rfl⟩)
    · exact hn (hAr (hDA hd))
    · exact hn (hBr (hgb hd))
  · intro k hk
    obtain ⟨i, hi, hki⟩ := hFi.2 k hk
    refine ⟨i, hFi.1 hi, hki, hAr (hFA hi), he' _ (hFi.1 hi) ?_⟩
    rintro j hj (⟨hd, -⟩ | ⟨hd, rfl⟩)
    · exact ZFSet.notMem_empty _ (hDF ▸ ZFSet.mem_inter.mpr ⟨hd, hi⟩)
    · exact ZFSet.notMem_empty _ (hAB ▸ ZFSet.mem_inter.mpr ⟨hFA hi, hgb hd⟩)
  · intro k hk
    obtain ⟨i, hi, hki⟩ := hDi.2 k hk
    refine ⟨i, hDi.1 hi, hki, hAr (hDA hi), fun h ↦ hne hi ?_⟩
    exact ((he i (hDi.1 hi) _ (hBi.1 (hgb hi)) (.inl ⟨hi, rfl⟩)).symm.trans h) ▸ hgb hi

end TopologyByExample.Forcing.Internal.Tr
