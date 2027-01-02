/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.FamilySizes
public import TopologyByExample.Forcing.Internal.Map
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Combinatorics.Scales
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Indexing pointwise dominating families in a transitive model

The least ordinal indexing an eventually dominating family can also index a pointwise
dominating family. For each original function, include copies raised above each
constant. This handles the exceptional finite prefix without increasing the size.
If every reaping family is at least this large, earlier initial segments, even
with countably many copies, are too small to reap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- The least ordinal in the model capable of indexing a dominating family. -/
structure DominatingIndex (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : Prop where
  /-- It belongs to the model. -/
  mem : κ ∈ M
  /-- It is an ordinal. -/
  ord : ZFSet.IsOrdinal κ
  /-- Even a countable family cannot dominate. -/
  omega : ZFSet.omega ∈ κ
  /-- It suffices to index a dominating family. -/
  dom : DominatingLe M κ
  /-- No smaller ordinal suffices. -/
  minimal : ∀ ξ ∈ κ, ¬ DominatingLe M ξ

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ ξ I : ZFSet.{u}}

/-- A copy of Baire space itself supplies a dominating family. -/
theorem DominatingLe.of_injection (hi : HasInjectionIn M (omegaFunsIn M) I) :
    DominatingLe M I :=
  ⟨_, omegaFunsIn_mem, hi, fun _ h ↦ h, fun g hg ↦
    ⟨g, hg, ∅, ZFSet.omega_zero, fun _ _ _ _ hz ↦ hz⟩⟩

private theorem find_index (hκ : κ ∈ M) (ho : ZFSet.IsOrdinal κ) (hd : DominatingLe M κ) :
    ∃ I, DominatingIndex M I := by
  induction κ using ZFSet.inductionOn with | _ κ ih
  by_cases h : ∃ I ∈ κ, DominatingLe M I
  · obtain ⟨I, hi, hd⟩ := h
    exact ih I hi (trans hκ hi) (ho.mem hi) hd
  exact ⟨κ, hκ, ho, (isOrdinal_omega.mem_or_subset ho).resolve_right fun hsub ↦
    not_dominatingLe_omega (hd.mono hκ omega_mem (hasInjectionIn_of_subset hκ hsub)),
    hd, fun I hi hd ↦ h ⟨I, hi, hd⟩⟩

/-- Every model has a least ordinal indexing a dominating family. -/
theorem exists_dominatingIndex (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ κ, DominatingIndex M κ := by
  obtain ⟨κ, hκ, ho, hi⟩ := exists_ordinal_hasInjectionIn (omegaFunsIn_mem (M := M))
  exact find_index hκ ho (.of_injection hi)

/-- The initial segment through any given stage is too short to dominate, and
countably many copies of it are too small to reap when `𝔡 ≤ 𝔯`. -/
theorem DominatingIndex.smaller (K : DominatingIndex M κ) (h : DominatingLeReaping M)
    (hξ : ξ ∈ κ) :
    ¬ DominatingLe M (insert ξ ξ) ∧ ¬ ReapingLe M (ZFSet.prod (insert ξ ξ) ZFSet.omega) := by
  have hI := union_mem_of_isOrdinal K.ord hξ K.omega
  have hIM := trans K.mem hI
  have hξM := trans K.mem hξ
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hω : HasInjectionIn M ZFSet.omega (ξ ∪ ZFSet.omega) :=
    hasInjectionIn_of_subset hw fun _ hz ↦ ZFSet.mem_union.mpr (.inr hz)
  have hi := hasInjectionIn_insert_of_infinite hIM hω hξM hξM
    (hasInjectionIn_of_subset hξM fun _ hz ↦ ZFSet.mem_union.mpr (.inl hz))
  have he := insert_mem hξM hξM
  refine ⟨fun hd ↦ K.minimal _ hI (hd.mono he hIM hi), fun hr ↦ ?_⟩
  obtain ⟨B, hB, hi, hb⟩ := hr.mono (prod_mem he hw) hIM
    (hasInjectionIn_prod_of_infinite hIM hω he hw hi hω)
  exact K.minimal _ hI ((h B hB hb).mono hB hIM hi)

/-- A sequence of length `𝔡` dominating every internal function at every coordinate. -/
theorem DominatingIndex.exists_sequence (K : DominatingIndex M κ) :
    ∃ T : Map M κ (omegaFunsIn M), ∀ g ∈ omegaFunsIn M, ∃ ξ ∈ κ,
      ∀ n ∈ ZFSet.omega, apply g n ⊆ apply (apply T.graph ξ) n := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hi := hasInjectionIn_of_subset hw (K.ord.isTransitive _ K.omega)
  obtain ⟨D, hD, hsize, hsub, hdom⟩ := K.dom
  obtain ⟨z, hz⟩ := Scale.exists_mem_omegaFunsIn (N := M)
  obtain ⟨d, hd, -⟩ := hdom z hz
  obtain ⟨Q, hQ, hQf, hQs⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hD hw) K.mem
    (ZFSet.pair_mem_prod.mpr ⟨hd, ZFSet.omega_zero⟩)
    (hasInjectionIn_prod_of_infinite K.mem hi hD hw hsize hi)
  obtain ⟨T, hT⟩ := Map.select K.mem omegaFunsIn_mem
    (P := fun ξ f ↦ ∃ d ∈ D, ∃ m ∈ ZFSet.omega, apply Q ξ = ZFSet.pair d m ∧
      ∀ n ∈ ZFSet.omega, m ⊆ apply f n ∧ apply d n ⊆ apply f n)
    (fun ξ hξ ↦ by
      obtain ⟨d, hd, m, hm, he⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hQf hξ)
      obtain ⟨hdM, hdf⟩ := mem_omegaFunsIn.mp (hsub hd)
      obtain ⟨f, hf⟩ := Map.select hw hw
        (P := fun n k ↦ m ⊆ k ∧ apply d n ⊆ k) (fun n hn ↦ by
          have hv := apply_mem_codomain hdf hn
          rcases (isOrdinal_omega.mem hm).mem_or_subset (isOrdinal_omega.mem hv) with h | h
          · exact ⟨_, hv, (isOrdinal_omega.mem hv).isTransitive _ h, fun _ h ↦ h⟩
          · exact ⟨_, hm, fun _ h ↦ h, h⟩)
      exact ⟨_, mem_omegaFunsIn.mpr ⟨f.mem, f.func⟩, d, hd, m, hm, he, hf⟩)
  refine ⟨T, fun g hg ↦ ?_⟩
  obtain ⟨d, hd, N, hN, hle⟩ := hdom g hg
  have hfin : {n | n ∈ N}.Finite := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    exact finite_zfNat k
  obtain ⟨m, hm, hbound⟩ := exists_omega_bound_finite (hfin.image (apply g)) (by
    rintro _ ⟨n, hn, rfl⟩
    exact apply_mem_codomain (mem_omegaFunsIn.mp hg).2 (isOrdinal_omega.isTransitive _ hN hn))
  obtain ⟨ξ, hξ, hp⟩ := hQs _ (ZFSet.pair_mem_prod.mpr ⟨hd, hm⟩)
  obtain ⟨a, -, b, -, he, ha⟩ := hT ξ hξ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
    (he.symm.trans (apply_eq_of_mem (isFunction_of_isFunc hQf) hp))
  refine ⟨ξ, hξ, fun n hn ↦ ?_⟩
  rcases (isOrdinal_omega.mem hn).mem_or_subset (isOrdinal_omega.mem hN) with h | h
  · exact ((isOrdinal_omega.mem hm).isTransitive _
      (hbound _ (Set.mem_image_of_mem (apply g) h))).trans (ha n hn).1
  · exact (hle n hn h).trans (ha n hn).2

end TopologyByExample.Forcing.Internal
