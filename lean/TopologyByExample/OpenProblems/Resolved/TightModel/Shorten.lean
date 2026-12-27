/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.OpenProblems.Resolved.TightModel.IndexSets
public import TopologyByExample.OpenProblems.Resolved.TightModel.PointPaste
public import TopologyByExample.OpenProblems.Resolved.TightModel.SequenceSyntax
import all TopologyByExample.OpenProblems.Resolved.TightModel.Interpolate

/-!
# Subsequences as sets of indices

An enumeration of an infinite set may skip values. Requiring the
nth selected number to exceed n is enough. The image of a
strictly increasing subsequence is still infinite and throwing
away finitely many terms leaves a tail of the image.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead

namespace Indices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y L U W T R I f g a b x y z k m n p q r s t α β δ θ K : ZFSet.{u}}

open SmallCompact CohenSymmetry

/-- Each infinite set of indices supplies a string picking indices above n. -/
theorem pick (ha : A ∈ pool V) : ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega A g ∧
    ∀ n ∈ ZFSet.omega, n ∈ apply g n := by
  obtain ⟨hv, _, h⟩ := mem_pool.mp ha
  obtain ⟨g, hg, hf, hh⟩ := Singular.select_rel omega_mem hv
    (R := fun n m ↦ n ∈ m) (by zfdef) h
  exact ⟨_, hg, hf, fun _ hn ↦ hh _ _ (graph hf hn)⟩

/-- An increasing self-map of the natural numbers dominates the identity. -/
theorem increasing (hr : ZFSet.IsFunc ZFSet.omega ZFSet.omega r)
    (hs : IncreasingAt ZFSet.omega r) (hn : n ∈ ZFSet.omega) : n ⊆ apply r n := by
  choose a ha using fun k ↦ mem_omega_iff.mp (apply_mem_codomain hr (zfNat_mem_omega k))
  have h : StrictMono a := by
    intro u v huv
    exact zfNat_mem_iff.mp (by
      rw [← ha, ← ha]
      exact hs _ (zfNat_mem_omega _) _ (zfNat_mem_omega _) (zfNat_mem_iff.mpr huv)
        _ (apply_mem_codomain hr (zfNat_mem_omega _)) (graph hr (zfNat_mem_omega _))
        _ (apply_mem_codomain hr (zfNat_mem_omega _)) (graph hr (zfNat_mem_omega _)))
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  rw [ha]
  intro x hx
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hx)
  exact zfNat_mem_iff.mpr ((zfNat_mem_iff.mp hx).trans_le (h.id_le k))

/-- Range of a subsequence, retaining internal membership and the tail property. -/
theorem reindex (ha : A ∈ pool V) (hg : g ∈ V) (hf : ZFSet.IsFunc ZFSet.omega A g)
    (hu : ∀ n ∈ ZFSet.omega, n ∈ apply g n) (hr : r ∈ V)
    (hR : ZFSet.IsFunc ZFSet.omega ZFSet.omega r) (hs : IncreasingAt ZFSet.omega r) :
    ∃ B ∈ pool V, B ⊆ A ∧ ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      ∀ k ∈ B, n ∈ k → ∃ i ∈ ZFSet.omega, m ∈ i ∧ apply g (apply r i) = k := by
  obtain ⟨hv, hl⟩ := mem_pool.mp ha
  let f := compFunc ZFSet.omega ZFSet.omega A r g
  have hm : f ∈ V := compFunc_mem omega_mem omega_mem hv hr hg
  let b (i : ZFSet.{u}) := apply g (apply r i)
  have hb (i) (hi : i ∈ ZFSet.omega) : b i ∈ A :=
    apply_mem_codomain hf (apply_mem_codomain hR hi)
  have he (k) : k ∈ ran f ↔ ∃ i ∈ ZFSet.omega, b i = k := by
    rw [mem_ran]
    constructor
    · rintro ⟨i, h⟩
      obtain ⟨hi, _, j, _, hj, hk⟩ := pair_mem_compFunc.mp h
      exact ⟨i, hi, by unfold b; rw [apply_eq_of_mem (isFunction_of_isFunc hR) hj,
        apply_eq_of_mem (isFunction_of_isFunc hf) hk]⟩
    rintro ⟨i, hi, rfl⟩
    exact ⟨i, pair_mem_compFunc.mpr ⟨hi, hb _ hi, _, apply_mem_codomain hR hi, graph hR hi,
      graph hf (apply_mem_codomain hR hi)⟩⟩
  have hsub : ran f ⊆ A := by
    intro i hi
    obtain ⟨n, hn, rfl⟩ := (he i).mp hi
    exact hb _ hn
  refine ⟨_, mem_pool.mpr ⟨ran_mem hm, fun _ h ↦ hl.1 (hsub h), ?_⟩, hsub, ?_⟩
  · intro n hn
    exact ⟨_, (he _).mpr ⟨n, hn, rfl⟩, (isOrdinal_omega.mem hn).mem_of_subset_of_mem
      (isOrdinal_omega.mem (hl.1 (hb n hn))) (increasing hR hs hn)
      (hu _ (apply_mem_codomain hR hn))⟩
  intro m hm
  have hm' := isLimitOrdinal_omega.2.2 _ hm
  obtain ⟨n, hn, hn'⟩ := finite_bound ((IdealRead.finite_nat hm').image b)
    (fun _ ⟨i, hi, he⟩ ↦ he ▸ hl.1 (hb _ (isOrdinal_omega.isTransitive _ hm' hi)))
  refine ⟨n, hn, fun k hk hnk ↦ ?_⟩
  obtain ⟨i, hi, rfl⟩ := (he k).mp hk
  refine ⟨i, hi, ?_, rfl⟩
  by_contra h
  have him : i ∈ insert m m := by
    rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hm) with h | h' | h'
    · exact ZFSet.mem_insert_of_mem _ h
    · exact ZFSet.mem_insert_iff.mpr (.inl h')
    exact (h h').elim
  exact ZFSet.mem_irrefl _ ((isOrdinal_omega.mem hn).isTransitive _ (hn' _ ⟨i, him, rfl⟩) hnk)

end Indices

end TopologyByExample.Forcing.LevelSelection
