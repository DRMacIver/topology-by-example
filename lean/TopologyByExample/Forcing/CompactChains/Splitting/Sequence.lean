/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Splitting.Cluster
import TopologyByExample.Forcing.Model.ChoiceRecursion

/-!
# Closing a list under cluster points

Begin with the principal ultrafilters. At each later ordinal take a
cluster point of the nominated sequence of previous terms, whenever
all its indices are available.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Splitting

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {b α r z : ZFSet.{u}}

/-- The requirements on the next member of the list. -/
@[expose] def Next (V : Set ZFSet.{u}) [TransitiveModel V] (b α r z : ZFSet.{u}) : Prop :=
  (∅ ∉ z ∧ (∀ A ∈ z, ∀ B ∈ z, A ∩ B ∈ z) ∧ ∀ A ∈ realsIn V, A ∈ z ∨ co A ∈ z) ∧
    (α ∈ ZFSet.omega → ∀ A ∈ z, α ∈ A) ∧
    (α ∉ ZFSet.omega → (∀ n ∈ ZFSet.omega, apply (apply b α) n ∈ α) →
      Clusters r (apply b α) z)

theorem Next.isUltra (h : Next V b α r z) (hz : z ∈ powersetIn V (realsIn V)) :
    Joint.IsUltra V z :=
  ⟨((mem_powersetIn realsIn_mem).mp hz).2, h.1.1, h.1.2.1, h.1.2.2⟩

private theorem definable_next (hb : b ∈ V) : Definable3 V (Next V b) := by
  have hp := realsIn_mem (V := V)
  have h0 := empty_mem V
  unfold Next Clusters
  zfdef [definable_co]
  exact fun _ h ↦ sdiff_mem omega_mem h

private theorem exists_next (hCH : CHIn V) (hb : b ∈ V) (hα : α ∈ aleph1In V)
    (hr : r ∈ V) (hrf : ZFSet.IsFunc α (powersetIn V (realsIn V)) r)
    (hp : ∀ β ∈ α, Next V b β (restrict r β) (apply r β)) :
    ∃ z ∈ powersetIn V (realsIn V), Next V b α r z := by
  have key (y) (hy : y ∈ V) (hu : Joint.IsUltra V y)
      (ha : α ∈ ZFSet.omega → ∀ A ∈ y, α ∈ A)
      (hc : α ∉ ZFSet.omega → (∀ n ∈ ZFSet.omega, apply (apply b α) n ∈ α) →
        Clusters r (apply b α) y) : ∃ z ∈ powersetIn V (realsIn V), Next V b α r z :=
    ⟨y, (mem_powersetIn realsIn_mem).mpr ⟨hy, hu.sub⟩, ⟨hu.empty, hu.inter, hu.ultra⟩, ha, hc⟩
  by_cases hn : α ∈ ZFSet.omega
  · obtain ⟨y, hy, hu, ha⟩ := principal (V := V) hn
    exact key y hy hu (fun _ ↦ ha) (fun h ↦ (h hn).elim)
  by_cases h : ∀ n ∈ ZFSet.omega, apply (apply b α) n ∈ α
  · obtain ⟨y, hy, hu, hc⟩ := exists_clusters hCH hr (apply_mem hb (trans aleph1In_mem hα))
      fun n hm ↦ (hp _ (h n hm)).isUltra (apply_mem_codomain hrf (h n hm))
    exact key y hy hu (fun h ↦ (hn h).elim) (fun _ _ ↦ hc)
  obtain ⟨y, hy, hu, -⟩ := principal (V := V) ZFSet.omega_zero
  exact key y hy hu (fun h ↦ (hn h).elim) (fun _ he ↦ (h he).elim)

/-- A sequence of ultrafilters in which the listed cluster requirements hold. -/
theorem exists_sequence (hCH : CHIn V) (hb : b ∈ V) :
    ∃ r ∈ V, (∀ α ∈ aleph1In V, Joint.IsUltra V (apply r α)) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ apply r n, n ∈ A) ∧
      ∀ α ∈ aleph1In V, α ∉ ZFSet.omega → (∀ n ∈ ZFSet.omega, apply (apply b α) n ∈ α) →
        Clusters r (apply b α) (apply r α) := by
  have hz : (∅ : ZFSet.{u}) ∈ powersetIn V (realsIn V) :=
    (mem_powersetIn realsIn_mem).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩
  obtain ⟨r, hr, hstep⟩ := exists_ord_seq_of_step aleph1In_mem isOrdinal_aleph1In
    (powersetIn_mem realsIn_mem) hz (definable_next hb)
    fun _ hα _ hr ↦ exists_next hCH hb hα hr
  obtain ⟨hr, hrf⟩ := (mem_funsIn aleph1In_mem (powersetIn_mem realsIn_mem)).mp hr
  refine ⟨r, hr, fun α hα ↦ (hstep α hα).isUltra (apply_mem_codomain hrf hα),
    fun n hn ↦ (hstep n (omega_subset_aleph1In hn)).2.1 hn,
    fun α hα hn hf A hA m hm ↦ ?_⟩
  obtain ⟨i, hi, hmi, ha⟩ := (hstep α hα).2.2 hn hf A hA m hm
  rw [apply_restrict (isFunction_of_isFunc hrf)
    ((dom_eq_of_isFunc hrf).symm ▸ isOrdinal_aleph1In.isTransitive _ hα (hf _ hi))
    (hf _ hi)] at ha
  exact ⟨i, hi, hmi, ha⟩

end TopologyByExample.Forcing.CompactPoints.Cells.Splitting
